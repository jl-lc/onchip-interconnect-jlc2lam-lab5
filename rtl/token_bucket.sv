`timescale 1ns/1ps

module token_bucket #(
    parameter SIGMA = 3,  // max burst length, (token bucket depth)
	parameter RATE  = 5  // one packet every RATE CYCLES
) (
    input  logic clk,
    input  logic rst,
    input  logic consume,

    output logic token_available
);

    reg [$clog2(SIGMA)-1:0] number_tokens;
    reg [$clog2(RATE)-1:0] rate_counter;

    // your Lab4 code here
    logic [$clog2(RATE)-1:0] one;
    assign one = {{$clog2(RATE)-1{1'b0}}, 1'b1};

    logic inc_token;
    logic dec_token;
    assign inc_token = rate_counter + one == RATE[$clog2(RATE)-1:0] && (number_tokens != SIGMA[$clog2(SIGMA)-1:0] || number_tokens == SIGMA[$clog2(SIGMA)-1:0] && consume);

    always_ff @(posedge clk) begin
      if (rst) begin
        number_tokens <= SIGMA[$clog2(SIGMA)-1:0];
        rate_counter <= 0;
      end else begin
        // Write your code here
        rate_counter <= rate_counter + one;
        unique case ({inc_token, consume})
          2'b10: number_tokens <= number_tokens + 1;
          2'b01: number_tokens <= number_tokens - 1;
          default: number_tokens <= number_tokens;
        endcase
      end
    end

    assign token_available = |number_tokens;

    //ASSERTIONS, DO NOT REMOVE
    always @(posedge clk) begin
        if(!rst & (consume & !token_available)) begin
            $display("Client attempted to consume from empty token bucket");
            $fatal();
        end
    end
endmodule
