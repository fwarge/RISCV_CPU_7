`timescale 1ns / 1ps

module rv32_regfile (
    input  logic        clk,
    input  logic        rst,
    input  logic        write_enable,
    input  logic [4:0]  read_address1,
    input  logic [4:0]  read_address2,
    input  logic [4:0]  write_address,
    input  logic [31:0] write_data,
    output logic [31:0] read_data1,
    output logic [31:0] read_data2
);

    logic [31:0] regs [0:31];
    integer i;

    // 双异步读、上升沿写；复位清零，x0始终读零且禁止写入。
    assign read_data1 = (read_address1 == 5'd0) ? 32'b0 : regs[read_address1];
    assign read_data2 = (read_address2 == 5'd0) ? 32'b0 : regs[read_address2];

    always_ff @(posedge clk) begin
        if (rst) begin
            for (i = 0; i < 32; i = i + 1)
                regs[i] <= 32'b0;
        end
        else if (write_enable && (write_address != 5'd0)) begin
            regs[write_address] <= write_data;
        end
    end

endmodule
