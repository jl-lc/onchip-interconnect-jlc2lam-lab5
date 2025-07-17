module torus_bp #(
  parameter SIGMA = 3,   // max burst length, (token bucket depth)
  parameter RATE  = 20,  // one packet every RATE CYCLES
  parameter VC_W  = 1,
  parameter X_W   = 2,
  parameter Y_W   = 2,
  parameter D_W   = 256,
  parameter N_PACKETS = 128,
  // NoC Size
  parameter X_MAX		  = 1<<X_W,
  parameter Y_MAX		  = 1<<Y_W
) (
  input  logic clk,
  input  logic rst,
  output logic out_v,
  output logic [D_W-1:0] out,
  output done
);

    `define Msg_W (X_W+Y_W+D_W+1)
    `define Msg [`Msg_W-1:0]

    `define x_addr [X_W+Y_W+D_W-1:Y_W+D_W]
    `define y_addr [Y_W+D_W-1:D_W]
    `define vcvec  [VC_W-1:0]
    `define data   [D_W-1:0]
    `define valid  [X_W+Y_W+D_W]

    // XY + PE connections
    logic `Msg i [X_MAX][Y_MAX];
    logic `Msg e [X_MAX][Y_MAX];
    logic `Msg s [X_MAX][Y_MAX];
    logic `Msg w [X_MAX][Y_MAX];
    logic `Msg n [X_MAX][Y_MAX];

    // tx outputs
    logic `Msg e_tx [X_MAX][Y_MAX];
    logic `Msg s_tx [X_MAX][Y_MAX];

    // back pressures
    logic e_b [X_MAX][Y_MAX];
    logic w_b [X_MAX][Y_MAX];
    logic s_b [X_MAX][Y_MAX];
    logic n_b [X_MAX][Y_MAX];
    logic [VC_W-1:0] client_b [X_MAX][Y_MAX];
    logic w_b_tx [X_MAX][Y_MAX];
    logic n_b_tx [X_MAX][Y_MAX];

    // PE interface
    logic o_v [X_MAX][Y_MAX];
    logic i_ack [X_MAX][Y_MAX];

    // i_vc
    (* keep="soft" *)
    logic [VC_W-1:0] i_vc [X_MAX][Y_MAX];

    // done signals
    logic done_pe [X_MAX][Y_MAX];
    logic done_switch [X_MAX][Y_MAX];

    genvar x, y, j;
    generate for (y = 0; y < Y_MAX; y = y + 1) begin : ys
        for (x = 0; x < X_MAX; x = x + 1) begin : xs
          // your switch and client instantiations go here.
        end
    end endgenerate

    assign out_v = o_v[0][0];
    assign out = s[0][0][D_W-1:0];

    logic done_all_pe;
    logic done_all_switch;
    integer xx, yy;
    // reduction tree
    always_comb begin
        done_all_pe = 1'b1;
        done_all_switch = 1'b1;
        for (xx = 0; xx < X_MAX; xx = xx + 1) begin : xred
            for (yy = 0; yy < Y_MAX; yy = yy + 1) begin : xred
                done_all_pe &= done_pe[xx][yy];
                done_all_switch &= done_switch[xx][yy];
            end
        end
    end

    assign done = done_all_pe & done_all_switch;
endmodule


