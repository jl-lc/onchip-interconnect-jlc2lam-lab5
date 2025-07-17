`timescale 1ns/1ps

/* ------------------------------------------------------------------------------------------------
 * Module Definition
 * --------------------------------------------------------------------------------------------- */

module matrix_arbiter #(
    parameter REQUEST_LINES = 4
) (
    input logic rst,
    input logic clk,
    input logic en,                           // should a request be processed
    input logic [REQUEST_LINES-1:0]     req,  // 1 to make requests
    output logic [REQUEST_LINES-1:0]    grant // asserts 1 to grant
);

// your matrix arbiter here

endmodule : matrix_arbiter
