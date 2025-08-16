`timescale 1ns/1ps

//pure hoplite_bp with no fifo from W->S

module torus_switch_credit #(
    parameter VC_W  = 3,                // Virtual Channel Width
    parameter X_W	= 2,	            // X address width
    parameter Y_W	= 2,	            // Y address width
    parameter D_W	= 32,	            // data width
    parameter X_MAX	= 1<<X_W,
    parameter Y_MAX	= 1<<Y_W,
    parameter X	= 2,	                // X address of this node
    parameter Y	= 2,		                // Y address of this node
    parameter DEPTH = 32
) (
    input  logic clk,		            // clock
    input  logic rst,		            // reset

    input  logic i_v,	                // in valid
    input  logic [X_W-1:0] i_x,	        // in x
    input  logic [Y_W-1:0] i_y,	        // in y
    input  logic [D_W-1:0] i_data,	    // in data
    input  logic [VC_W-1:0] i_vc,        // one hot vc encoding
    input  logic [VC_W-1:0] i_b,         // client backpressure

    output logic i_ack,		            // input accepted this cycle
    output logic o_v,
    output logic [X_W-1:0] o_out_x,
    output logic [Y_W-1:0] o_out_y,
    output logic [D_W-1:0] o_out_data,

    noc_if.transmitter to_east_rx,
    noc_if.receiver from_west_tx,

    noc_if.transmitter to_south_rx,
    noc_if.receiver from_north_tx,

    output logic done
);

// Your lab3 code here
`define v    [X_W+Y_W+D_W+VC_W-1 : X_W+Y_W+D_W]
`define xv	      [X_W+Y_W+D_W-1 :           0]
`define x		      [X_W+Y_W+D_W-1 :     Y_W+D_W]
`define y		      [    Y_W+D_W-1 :         D_W]
`define d		      [        D_W-1 :           0]
`define addr      [X_W+Y_W+D_W-1 :         D_W]
`define Msg_W (X_W+Y_W+D_W+VC_W)

// fpga
// 𓅬 gold_lut=225, synth_lut=254
// 𓅬 gold_ff=116, synth_ff=108
// 𓅬 diff_lut=12, diff_ff=-6
// 𓅮 timing_met=0, slack=-0.580

// asic
// 𓅬 gold_area=14690.880, par_area=15191.640
// 𓅬 diff_area=3.4086453636541871
// 𓅮 timing_met=1, slack=4.847

// internal signals
logic [`Msg_W-1:0] n;
logic [`Msg_W-1:0] w;
logic [`Msg_W-1:0] i;
logic [`Msg_W-1:0] s;
logic [`Msg_W-1:0] e;

logic              n_b;
logic              w_b;
logic   [VC_W-1:0] s_b;
logic   [VC_W-1:0] e_b;
logic   [VC_W-1:0] client_b;

logic n2s;
logic w2s;
logic w2e;

assign i        = {i_vc, i_x, i_y, i_data};
assign client_b = i_vc & i_b;

// credit rx
credit_bp_rx #(
  .VC_W   (VC_W         ),
  .D_W    (D_W          ),
  .X_W    (X_W          ),
  .Y_W    (Y_W          ),
  .A_W    (X_W+Y_W      ),
  .DEPTH  (DEPTH        )
) 
north_conn_rx (
  .clk    (clk          ),
  .rst    (rst          ),
  .from_tx(from_north_tx),
  .o_v    (n`v          ),
  .o_x    (n`x          ),
  .o_y    (n`y          ),
  .o_d    (n`d          ),
  .i_b    (n_b          )
);

credit_bp_rx #(
  .VC_W   (VC_W         ),
  .D_W    (D_W          ),
  .X_W    (X_W          ),
  .Y_W    (Y_W          ),
  .A_W    (X_W+Y_W      ),
  .DEPTH  (DEPTH        )
) 
west_conn_rx (
  .clk    (clk          ),
  .rst    (rst          ),
  .from_tx(from_west_tx ),
  .o_v    (w`v          ),
  .o_x    (w`x          ),
  .o_y    (w`y          ),
  .o_d    (w`d          ),
  .i_b    (w_b          )
);

// instantiate dor_credit logic
dor_credit #(
  .VC_W     (VC_W     ),
  .X_W      (X_W      ),
  .Y_W      (Y_W      ),
  .D_W      (D_W      ),
  .X        (X        ),
  .Y        (Y        )
) 
u_dor_credit (
  .n_x      (n`x      ),
  .n_y      (n`y      ),
  .n_v      (n`v      ),
  .w_x      (w`x      ),
  .w_y      (w`y      ),
  .w_v      (w`v      ),
  .i_x      (i`x      ),
  .i_y      (i`y      ),
  .i_v      (i_v      ),
  .i_vc     (i`v      ),
  .e_b      (e_b      ),
  .s_b      (s_b      ),
  .client_b (client_b ),
  .w_b      (w_b      ),
  .n_b      (n_b      ),
  .e_v      (e`v      ),
  .s_v      (s`v      ),
  .o_v      (o_v      ),
  .n2s      (n2s      ),
  .w2s      (w2s      ),
  .w2e      (w2e      ),
  .i_ack    (i_ack    )  
);

// xbar
for (genvar ii = 0; ii < `Msg_W-VC_W; ii++) begin
  localparam [$clog2(`Msg_W-VC_W)-1:0] I = ii[$clog2(`Msg_W-VC_W)-1:0];
  torus_xbar_1b u_torus_xbar_1b (
    .w2e  (w2e  ),
    .w2s  (w2s  ),
    .n2s  (n2s  ),
    .p2s  (     ),
    .p2e  (     ),
    .ni   (n[I] ),
    .wi   (w[I] ),
    .pi   (i[I] ),
    .so   (s[I] ),
    .eo   (e[I] )
  );
end

// credit tx
credit_bp_tx #(
  .VC_W   (VC_W       ),
  .D_W    (D_W        ),
  .X_W    (X_W        ),
  .Y_W    (Y_W        ),
  .A_W    (X_W+Y_W    ),
  .DEPTH  (DEPTH      )
) 
south_conn_tx (
  .clk    (clk        ),
  .rst    (rst        ),
  .to_rx  (to_south_rx),
  .i_v    (s`v        ),
  .i_x    (s`x        ),
  .i_y    (s`y        ),
  .i_d    (s`d        ),
  .o_b    (s_b        )
);

credit_bp_tx #(
  .VC_W   (VC_W       ),
  .D_W    (D_W        ),
  .X_W    (X_W        ),
  .Y_W    (Y_W        ),
  .A_W    (X_W+Y_W    ),
  .DEPTH  (DEPTH      )
) 
east_conn_tx (
  .clk    (clk        ),
  .rst    (rst        ),
  .to_rx  (to_east_rx ),
  .i_v    (e`v        ),
  .i_x    (e`x        ),
  .i_y    (e`y        ),
  .i_d    (e`d        ),
  .o_b    (e_b        )
);

// PE output
assign {o_out_x, o_out_y, o_out_data} = s`xv;
  
assign done = !(o_v | i_v | (|e`v) | (|w`v) | (|from_west_tx.vc_target) | (|s`v) | (|n`v) | (|from_north_tx.vc_target));

endmodule

`undef Msg_W
`undef v
`undef xv
`undef x
`undef y
`undef d
`undef addr
