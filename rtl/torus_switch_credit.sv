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
  
    assign done = !(o_v_c | o_v | i_v | (|e_v) | (|w_in_v) | (|from_west_tx.vc_target) | (|s_v) | (|n_in_v) | (|from_north_tx.vc_target));
endmodule
