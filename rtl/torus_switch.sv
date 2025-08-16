`timescale 1ns/1ps

//assuming we want similar interface to that of switch... otherwise we can
//revert back to previous implementation
module torus_switch #(
  parameter X_W	= 2,	// X address width
  parameter Y_W	= 2,	// Y address width
  parameter D_W	= 32,	// data width
  parameter X = 2,
  parameter Y = 2
) (
	input  logic clk,		// clock
	input  logic rst,		// reset

	input  logic n_in_v,	        // north in valid
	input  logic [X_W-1:0] n_in_x,	// north in x
	input  logic [Y_W-1:0] n_in_y,	// north in y
	input  logic [D_W-1:0] n_in_data,	// north in data

	input  logic w_in_v,	        // west in valid
	input  logic [X_W-1:0] w_in_x,	// west in x
	input  logic [Y_W-1:0] w_in_y,	// west in y
	input  logic [D_W-1:0] w_in_data,	// west in data

	input  logic i_v,	        // in valid
	input  logic [X_W-1:0] i_x,	    // in x
	input  logic [Y_W-1:0] i_y,	    // in y
	input  logic [D_W-1:0] i_data,	// in data

	output logic i_ack,		// input accepted this cycle
	output logic o_v,		// s_out is valid output message for this node

	output logic s_out_v,
	output logic [X_W-1:0] s_out_x,	// north in x
	output logic [Y_W-1:0] s_out_y,	// north in y
	output logic [D_W-1:0] s_out_data,	// north in data

	output  logic      e_out_v,
	output  logic [X_W-1:0] e_out_x,
	output  logic [Y_W-1:0] e_out_y,
	output  logic [D_W-1:0] e_out_data,

	output logic done
);

// your lab3 code here
`define v		[X_W+Y_W+D_W]
`define xv	[X_W+Y_W+D_W-1 : 0]
`define x		[X_W+Y_W+D_W-1 : Y_W+D_W]
`define y		[    Y_W+D_W-1 :     D_W]
`define d		[        D_W-1 :       0]
`define msg_w   (X_W+Y_W+D_W+1)

// fpga
// 𓅬 gold_lut=17, synth_lut=15
// 𓅬 gold_ff=25, synth_ff=25
// 𓅬 diff_lut=-11, diff_ff=0
// 𓅮 timing_met=1, slack=

// asic
// 𓅬 gold_area=266.040, par_area=286.920
// 𓅬 diff_area=7.848443843031121
// 𓅮 timing_met=1, slack=5.337

logic [`msg_w-1:0] n;
logic [`msg_w-1:0] w;
logic [`msg_w-1:0] i;

logic n2s;
logic w2s;
logic w2e;
logic o_v_c;

logic [`msg_w-1:0] s;
logic [`msg_w-1:0] e;

// pipeline inputs (except PE)
always_ff @(posedge clk) begin : input_reg
  n <= rst ? '0 : {n_in_v, n_in_x, n_in_y, n_in_data};
  w <= rst ? '0 : {w_in_v, w_in_x, w_in_y, w_in_data};
end

assign i = {i_v, i_x, i_y, i_data};

// instantiate DOR
dor #(
  .X_W    (X_W  ),  
  .Y_W    (Y_W  ),  
  .X      (X    ),
  .Y      (Y    )
) 
u_dor (
  .n_x    (n`x  ),
  .n_y    (n`y  ),
  .n_v    (n`v  ),
  .w_x    (w`x  ),
  .w_y    (w`y  ),
  .w_v    (w`v  ),
  .i_x    (i`x  ),
  .i_y    (i`y  ),
  .i_v    (i`v  ),
  .e_v    (e`v  ),
  .s_v    (s`v  ),
  .o_v    (o_v_c),
  .n2s    (n2s  ),
  .w2s    (w2s  ),
  .w2e    (w2e  ),
  .i_ack  (i_ack)
);

// Replaced lab1 multiplexer msg_w number of times. control signals come from
// DOR.
for (genvar ii = 0; ii < `msg_w-1; ii++) begin
  localparam [$clog2(`msg_w-1)-1:0] I = ii[$clog2(`msg_w-1)-1:0];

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

// pipeline outputs
always_ff @(posedge clk) begin : output_reg
  {s_out_v, s_out_x, s_out_y, s_out_data} <= rst ? '0 : s;
  {e_out_v, e_out_x, e_out_y, e_out_data} <= rst ? '0 : e;
  o_v                                     <= rst ? '0 : o_v_c;
end

assign done = !(o_v_c | e`v | s`v | o_v | s_out_v | e_out_v | n`v | w`v | i_v | n_in_v | w_in_v);

endmodule
