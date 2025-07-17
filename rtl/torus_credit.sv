module torus_credit #(
    parameter SIGMA = 3,   // max burst length, (token bucket depth)
	parameter RATE  = 20,  // one packet every RATE CYCLES
	parameter VC_W  = 3,
	parameter X_W   = 2,
	parameter Y_W   = 2,
	parameter D_W   = 32,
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
    `define data   [D_W-1:0]
    `define valid  [X_W+Y_W+D_W]
    `define x1 ((x+X_MAX-1)%X_MAX)
    `define xp1 ((x+1)%X_MAX)
    `define y1 ((y+Y_MAX-1)%Y_MAX)
    `define yp1 ((y+1)%Y_MAX)

    // XY + PE connections
    logic `Msg i [X_MAX][Y_MAX];
    logic `Msg s [X_MAX][Y_MAX];
    logic `Msg o_out [X_MAX][Y_MAX];
    logic `Msg n [X_MAX][Y_MAX];

    // PE interface
    logic o_v [X_MAX][Y_MAX];
    logic i_ack [X_MAX][Y_MAX];
    logic [VC_W-1:0] client_b [X_MAX][Y_MAX];

    logic _nc;

    // i_vc
    (* keep="soft" *)
    logic [VC_W-1:0] i_vc [X_MAX][Y_MAX];

    // done signals
    logic done_pe [X_MAX][Y_MAX];
    logic done_switch [X_MAX][Y_MAX];

    genvar x, y, j;
    generate for (y = 0; y < Y_MAX; y = y + 1) begin : yss
      for (x = 0; x < X_MAX; x = x + 1) begin : xss
        noc_if #(.D_W(D_W), .X_W(X_W), .Y_W(Y_W), .VC_W(VC_W))
        conn_if (.clk(clk), .rst(rst));

        noc_if #(.D_W(D_W), .X_W(X_W), .Y_W(Y_W), .VC_W(VC_W))
        conn_if_ns (.clk(clk), .rst(rst));
      end
    end endgenerate

    generate for (y = 0; y < Y_MAX; y = y + 1) begin : ys
        for (x = 0; x < X_MAX; x = x + 1) begin : xs
          // your switch and client code here
          
            for (j = 0; j < VC_W; j = j + 1) begin : conns_vc_info
              // your EW and NS low swing instances here
            end

            for (j = 0; j < D_W; j = j + 1) begin : conns_data
              // your EW and NS low swing instances here
            end

            for (j = 0; j < X_W+Y_W; j = j + 1) begin : conns_addr
              // your EW and NS low swing instances here
            end

            for (j = 0; j < `Msg_W; j = j + 1) begin : js
              // your EW and NS low swing instances here
            end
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

