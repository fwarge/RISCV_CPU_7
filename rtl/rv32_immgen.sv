`timescale 1ns / 1ps

module rv32_immgen (
    input  logic [31:0] instruction,
    input  logic [1:0]  source,
    output logic [31:0] immediate
);

    // I、S、B型立即数均按32位符号扩展，分支偏移单位为字节。
    always_comb begin
        case (source)
            2'b00: immediate = {
                {20{instruction[31]}}, instruction[31:20]
            };
            2'b01: immediate = {
                {20{instruction[31]}}, instruction[31:25], instruction[11:7]
            };
            2'b10: immediate = {
                {19{instruction[31]}}, instruction[31], instruction[7],
                instruction[30:25], instruction[11:8], 1'b0
            };
            default: immediate = 32'b0;
        endcase
    end

endmodule
