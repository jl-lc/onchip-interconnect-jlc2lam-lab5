`timescale 1ns/1ps

// DOR routing but for BP
// Routing decision and backpressure based off the following rules:
// No backpressure signal along North to South -> NS priority
//      if there is a north input that wants to go south, it goes south
// If west wants to turn south, but north to south is used, then bp on west
// If PE wants to go south but N->S or W->S used, no ack
// If PE wants to go west but BP, no ack
// If West wants to go East but BP, propagate BP

module dor_bp #(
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

    input  logic e_b,        // backpressure signals
    input  logic client_b,
    input  logic s_b,

    output logic n_b,
    output logic w_b,

    output logic e_v,
    output logic s_v,
    output logic o_v,

    output logic n2s,
    output logic w2s,
    output logic w2e,
    output logic i_ack
);

// Your lab3 code here
localparam [X_W-1:0] XX = X[X_W-1:0];
localparam [Y_W-1:0] YY = Y[Y_W-1:0];

logic n_dest, w_dest, i_dest; 
logic c_n2s, c_w2s, c_w2e, c_i2s, c_i2e; // control signals
logic cs_b;

assign n_dest = n_x == XX & n_y == YY;
assign w_dest = w_x == XX & w_y == YY;
assign i_dest = i_x == XX & i_y == YY;

assign c_w2e = w_x != XX;
assign c_i2e = i_x != XX;

assign cs_b = client_b | s_b; // cannot differentiate the south port bp

always_comb begin
  e_v   = 0;
  s_v   = 0;
  o_v   = 0;
  n2s   = 0;
  w2s   = 0;
  w2e   = 0;
  i_ack = 0;  
  w_b   = 0;
  n_b   = 0;

  unique case (1'b1)
    n_v: begin
      if (cs_b)
        n_b = 1;
      else begin
        s_v = ~n_dest;
        o_v =  n_dest;
        n2s = 1;
      end

      if (w_v) begin
        if (e_b & c_w2e | ~c_w2e)
          w_b = 1;
        else begin
          e_v = c_w2e;
          w2e = c_w2e;
        end
        
        if (i_v) begin
          if (~e_b & c_i2e) begin
            e_v = 1;
            i_ack = ~c_w2e;
          end
        end
      end
      else if (i_v) begin
        if (~(e_b & c_i2e | ~c_i2e)) begin
          i_ack = 1;
          e_v   = 1; // only if PE goes east
        end
      end
    end

    w_v: begin
      if (e_b & c_w2e | cs_b & ~c_w2e)
        w_b = 1;
      else if (c_w2e) begin
        e_v = 1;
        w2e = 1;
      end
      else if (~c_w2e) begin
        s_v = ~w_dest;
        o_v =  w_dest;
        w2s = 1;
      end

      if (i_v) begin
        if (c_w2e & ~cs_b & ~c_i2e) begin
          i_ack = 1;
          s_v   = ~i_dest;
          o_v   = i_dest;
        end
        else if (~c_w2e & ~e_b & c_i2e) begin
          i_ack = 1;
          e_v   = 1;
        end
      end
    end

    i_v: begin
      if (~(e_b & c_i2e | cs_b & ~c_i2e)) begin
        e_v   =  c_i2e;
        s_v   = ~c_i2e & ~i_dest;
        o_v   = ~c_i2e &  i_dest;
        i_ack = 1;
      end
    end
  endcase
end

endmodule

