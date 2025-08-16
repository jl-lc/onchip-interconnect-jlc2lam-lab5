`timescale 1ns/1ps

// simple exact same thing as dor_bp but with
// multiple virtual channels, w_b acts as ack
// i_vc and w_v are source vc for i input and w input respectively

module dor_credit #(
  parameter VC_W  = 3,
  parameter X_W	= 2,	// X address width
  parameter Y_W	= 2,	// Y address width
  parameter D_W	= 32,
  parameter X = 0,
  parameter Y = 0
  ) (
    input  logic [X_W-1:0] n_x,
    input  logic [Y_W-1:0] n_y,
    input  logic [VC_W-1:0] n_v,

    input  logic [X_W-1:0] w_x,
    input  logic [Y_W-1:0] w_y,
    input  logic [VC_W-1:0]  w_v,

    input  logic [X_W-1:0] i_x,
    input  logic [Y_W-1:0] i_y,
    input  logic i_v,
    input  logic [VC_W-1:0] i_vc,

    input  logic [VC_W-1:0] e_b,        // backpressure signal
    input  logic [VC_W-1:0] client_b,
    input  logic [VC_W-1:0] s_b,

    output logic n_b,
    output logic [VC_W-1:0] e_v,         // east
    output logic w_b,

    output logic [VC_W-1:0] s_v,
    output logic o_v,

    output logic n2s,
    output logic w2s,
    output logic w2e,
    output logic i_ack
);

// Your code here
logic [X_W-1:0] XX = X[X_W-1:0];
logic [Y_W-1:0] YY = Y[Y_W-1:0];

logic n_valid, w_valid;
assign n_valid = |n_v;
assign w_valid = |w_v;

function bit eq (
  input logic [VC_W-1:0] bp,
  input logic [VC_W-1:0] _v
);
  return |(bp & _v);
endfunction

logic n2s_conflict;
logic n2i_conflict;
assign n2s_conflict = eq(s_b, n_v);
assign n2i_conflict = eq(client_b, n_v);

logic w2s_conflict;
logic w2i_conflict;
logic w2e_conflict;
assign w2s_conflict = eq(s_b, w_v);
assign w2i_conflict = eq(client_b, w_v);
assign w2e_conflict = eq(e_b, w_v);

logic i2s_conflict;
logic i2i_conflict;
logic i2e_conflict;
assign i2s_conflict = eq(s_b, i_vc);
assign i2i_conflict = eq(client_b, i_vc);
assign i2e_conflict = eq(e_b, i_vc);

logic c_i2e  = i_x != XX; // this helps with asic synth a lot
logic c_i2s  = i_x == XX && i_y != YY;
logic i_dest = i_x == XX && i_y == YY;

logic c_w2e  = w_x != XX;
logic c_w2s  = w_x == XX && w_y != YY;
logic w_dest = w_x == XX && w_y == YY;

logic c_n2s  = n_y != YY;
logic n_dest = n_y == YY;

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
    n_valid: begin
      if (n_dest) begin
        if(~n2i_conflict) begin
          o_v =  1; 
          n2s =  1; 
        end else begin
          n_b = 1; 
        end
      end
      else if (c_n2s) begin
        if (~n2s_conflict) begin
          s_v =  n_v; 
          n2s =  1; 
        end else begin
          n_b = 1; 
        end
      end
    end
  endcase

  unique case (1'b1)
    w_valid: begin
      if (w_dest) begin 
        if (~n2s && ~w2i_conflict && ~o_v) begin
          o_v =  1; 
          w2s =  1; 
        end else begin
          w_b = 1; 
        end
      end
      else if (c_w2s) begin 
        if (n2s) begin
          w_b = 1;
        end
        else if (~w2s_conflict) begin
          s_v = w_v; 
          w2s = 1; 
        end else begin
          w_b = 1; 
        end
      end
      else if (c_w2e) begin 
        if (~w2e_conflict) begin
          e_v  = w_v; 
          w2e  = 1;
        end else begin
          w_b = 1;
        end
      end
    end
  endcase

  unique case (1'b1)
    i_v: begin
      if (i_dest) begin 
        if (~n2s && ~w2s && ~i2i_conflict && ~o_v) begin
          o_v =  1; 
          i_ack= 1;
        end
      end
      else if (c_i2s) begin 
        if (n2s || w2s) begin
          i_ack = 0;
        end
        else if (i2s_conflict) begin
          i_ack = 0;
        end else begin
          s_v = i_vc; 
          i_ack = 1; 
        end
      end
      else if (c_i2e) begin 
        if (w2e) begin
          i_ack = 0;
        end
        else if (i2e_conflict) begin
          i_ack = 0;
        end else begin
          e_v = i_vc; 
          i_ack = 1; 
        end
      end
    end
  endcase

end

endmodule
