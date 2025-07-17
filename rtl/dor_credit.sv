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

endmodule
