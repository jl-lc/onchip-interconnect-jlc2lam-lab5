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

endmodule
