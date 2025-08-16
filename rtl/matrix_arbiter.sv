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
logic [REQUEST_LINES-1:0] high_bit;

always_comb begin
  high_bit = '0;
  for (int ii = REQUEST_LINES-1; ii >= 0; ii--) begin
    if (~en & req[ii]) begin
      high_bit[ii] = 1'b1;
      break;
    end
  end
end

always_ff @(posedge clk) begin
  grant <= rst ? '0 : high_bit;
end

endmodule : matrix_arbiter
