`timescale 1ns / 1ps

module rv32_alu (
    input  logic [31:0] a,
    input  logic [31:0] b,
    input  logic [1:0]  operation,
    output logic [31:0] result,
    output logic        zero
);

    // 00加法，01减法，10按位与，11按位或。
    always_comb begin
        case (operation)
            2'b00: result = a + b;
            2'b01: result = a - b;
            2'b10: result = a & b;
            2'b11: result = a | b;
            default: result = 32'b0;
        endcase
    end

    assign zero = (result == 32'b0);

endmodule
