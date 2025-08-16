`timescale 1ns/1ps

///////////////////////////////////////////////////////////////////////////////
// DOR -- dimension ordered routing function
//
module dor #(
	parameter X_W	= 2,	// X address width
	parameter Y_W	= 2,	// Y address width
    parameter X = 0,
    parameter Y = 0
) (
    input  logic [X_W-1:0] n_x,
    input  logic [Y_W-1:0] n_y,
    input  logic n_v,

    input  logic [X_W-1:0] w_x,
    input  logic [Y_W-1:0] w_y,
    input  logic w_v,

    input  logic [X_W-1:0] i_x,
    input  logic [Y_W-1:0] i_y,
    input  logic i_v,

    output logic e_v,
    output logic s_v,
    output logic o_v,
    output logic n2s,
    output logic w2s,
    output logic w2e,
    output logic i_ack
);

// Lab3 code here
localparam [X_W-1:0] XX = X[X_W-1:0];
localparam [Y_W-1:0] YY = Y[Y_W-1:0];

logic n_dest;
logic w_dest;
logic i_dest;
assign n_dest = n_x == XX & n_y == YY;
assign w_dest = w_x == XX & w_y == YY;
assign i_dest = i_x == XX & i_y == YY;

logic c_n2s;
logic c_w2s;
logic c_w2e;
logic c_i2s;
logic c_i2e;
assign c_n2s = n_v;
assign c_w2s = w_v;
assign c_w2e = w_x != XX;
assign c_i2s = i_v;
assign c_i2e = i_x != XX;

always_comb begin
  e_v   = 0;
  s_v   = 0;
  o_v   = 0;
  n2s   = 0;
  w2s   = 0;
  w2e   = 0;
  i_ack = 0;  
  
  unique case (1'b1)
    c_n2s: begin
      s_v   = ~n_dest;
      o_v   =  n_dest;
      n2s   = 1;
      // for fpga
      unique case (1'b1)
        c_w2s: begin
          e_v   = 1;
          w2e   = 1;
        end
        c_i2s & c_i2e: begin
          e_v   = 1;
          i_ack = 1;
        end
      endcase
      // for asic
      // if (c_w2s) begin
      //   e_v   = 1;
      //   w2e   = 1;
      // end
      // else if (c_i2s & c_i2e) begin
      //   e_v   = 1;
      //   i_ack = 1;
      // end
    end
    c_w2s: begin
      if (c_w2e) begin
        e_v = 1;
        w2e = 1;
        if (c_i2s) begin
          s_v   = ~i_dest & ~c_i2e;
          o_v   =  i_dest;
          i_ack = ~c_i2e;
        end
      end
      else begin
        s_v = ~w_dest;
        o_v =  w_dest;
        w2s = 1;
        if (c_i2s & c_i2e) begin
          e_v   = 1;
          i_ack = 1;
        end
      end
    end
    c_i2s: begin
      i_ack = 1;  
      if (c_i2e)
        e_v = 1;
      else begin 
        s_v = ~i_dest;
        o_v =  i_dest;
      end
    end
    // default: begin end // I am writing verilog beyond my comprehension
  endcase

end

endmodule
