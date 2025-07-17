`timescale 1ns/1ps

//pure hoplite_bp with no fifo from W->S
module torus_switch_bp #(
	parameter X_W	= 2,	            // X address width
	parameter Y_W	= 2,	            // Y address width
	parameter D_W	= 32,	    // data width parameter X_MAX	= 1<<X_W,
	parameter VC_W= 1,	    // not really needed, but have to keep intgerface consistent
	parameter X	= 2,	                // X address of this node
  parameter Y	= 2,		            // Y address of this node
  parameter IN_PIPELINE_STAGES = 0
) (
	input  logic clk,		            // clock
	input  logic rst,		            // reset

	input  logic n_in_v,	                // north in valid
	input  logic [X_W-1:0] n_in_x,	    // north in x
	input  logic [Y_W-1:0] n_in_y,	    // north in y
	input  logic [D_W-1:0] n_in_data,	// north in data

	input  logic w_in_v,	                // west in valid
	input  logic [X_W-1:0] w_in_x,	    // west in x
	input  logic [Y_W-1:0] w_in_y,	    // west in y
	input  logic [D_W-1:0] w_in_data,	// west in data

	input  logic i_v,	                // in valid
	input  logic [X_W-1:0] i_x,	        // in x
	input  logic [Y_W-1:0] i_y,	        // in y
	input  logic [D_W-1:0] i_data,	    // in data

  input  logic e_b,                    // east backpressure in
  input  logic [VC_W-1:0] client_b,               // client backpressure in
  input  logic s_b,                    // south backpressure in
  output logic w_b,                    // generated west backpressure
  output logic n_b,                    // generateed north backpressure

	output logic i_ack,		            // input accepted this cycle
	output logic o_v,		            // s_out is valid output message for this node

  output logic s_out_v,
	output logic [X_W-1:0] s_out_x,	    // north in x
	output logic [Y_W-1:0] s_out_y,	    // north in y
	output logic [D_W-1:0] s_out_data,	// north in data

	output logic e_out_v,
	output logic [X_W-1:0] e_out_x,
	output logic [Y_W-1:0] e_out_y,
	output logic [D_W-1:0] e_out_data,

  output logic done
);

// Your lab3 code here

  assign done         = !(o_v | s_out_v | e_out_v | e_out_c`v | s_out_c`v | o_v_c | n_in_v | w_in_v | i_v | w_v_c | n_v_c);
endmodule

