`timescale 1ns / 1ps

module rv32_pc (
    input  logic        clk,
    input  logic        rst,
    input  logic        enable,
    input  logic [31:0] next_pc,
    output logic [31:0] pc
);

    // 高有效同步复位，故障时关闭enable以停留在出错指令。
    always_ff @(posedge clk) begin
        if (rst)
            pc <= 32'b0;
        else if (enable)
            pc <= next_pc;
    end

endmodule
