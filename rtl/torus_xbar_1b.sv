`timescale 1ns/1ps

module torus_xbar_1b
(
	input logic w2e,
	input logic w2s,
	input logic n2s,
	input logic p2s, // ignore in standard-cell/FPGA flow but keep for custom cell compatibility
	input logic p2e, // ignore in standard-cell/FPGA flow but keep for custom cell compatibility
	input logic ni,
	input logic wi,
	input logic pi,
	output logic so,
	output logic eo
);

// Your Lab1 code here
assign eo = w2e ? wi : pi;
assign so = n2s ? ni : w2s ? wi : pi;

endmodule
