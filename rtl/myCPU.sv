`timescale 1ns / 1ps

module myCPU (
    input  logic        cpu_rst,
    input  logic        cpu_clk,
    output logic [31:0] pc,
    input  logic [31:0] instruction,
    output logic [31:0] Result,
    output logic        MemWrite,
    output logic        MemRead,
    output logic [31:0] rR2_data,
    input  logic [31:0] dout,
    output logic        debug_wb_have_inst,
    output logic [31:0] debug_wb_pc,
    output logic        debug_wb_ena,
    output logic [4:0]  debug_wb_reg,
    output logic [31:0] debug_wb_value,
    output logic        fault
);

    logic        valid;
    logic        decode_reg_write;
    logic        decode_mem_read;
    logic        decode_mem_write;
    logic        alu_src_imm;
    logic        branch_eq;
    logic [1:0]  alu_operation;
    logic [1:0]  imm_source;
    logic [31:0] immediate;
    logic [31:0] rs1_data;
    logic [31:0] alu_b;
    logic        alu_zero;
    logic        branch_taken;
    logic [31:0] branch_target;
    logic [31:0] next_pc;
    logic [31:0] writeback_data;
    logic        writeback_enable;
    logic        fault_detected;
    logic        fault_latched;
    logic        active;

    rv32_decoder u_decoder (
        .instruction   (instruction),
        .valid         (valid),
        .reg_write     (decode_reg_write),
        .mem_read      (decode_mem_read),
        .mem_write     (decode_mem_write),
        .alu_src_imm   (alu_src_imm),
        .branch_eq     (branch_eq),
        .alu_operation (alu_operation),
        .imm_source    (imm_source)
    );

    rv32_immgen u_immgen (
        .instruction (instruction),
        .source      (imm_source),
        .immediate   (immediate)
    );

    rv32_regfile u_rf (
        .clk            (cpu_clk),
        .rst            (cpu_rst),
        .write_enable   (writeback_enable),
        .read_address1  (instruction[19:15]),
        .read_address2  (instruction[24:20]),
        .write_address  (instruction[11:7]),
        .write_data     (writeback_data),
        .read_data1     (rs1_data),
        .read_data2     (rR2_data)
    );

    assign alu_b = alu_src_imm ? immediate : rR2_data;

    rv32_alu u_alu (
        .a         (rs1_data),
        .b         (alu_b),
        .operation (alu_operation),
        .result    (Result),
        .zero      (alu_zero)
    );

    assign branch_taken = branch_eq && alu_zero;
    assign branch_target = pc + immediate;
    assign next_pc = branch_taken ? branch_target : pc + 32'd4;

    // 不实现异常处理器；非法指令及非对齐访问使CPU停住，直到复位。
    assign fault_detected = !valid || (pc[1:0] != 2'b00) ||
        ((decode_mem_read || decode_mem_write) && (Result[1:0] != 2'b00)) ||
        (branch_taken && (branch_target[1:0] != 2'b00));

    always_ff @(posedge cpu_clk) begin
        if (cpu_rst)
            fault_latched <= 1'b0;
        else if (fault_detected)
            fault_latched <= 1'b1;
    end

    assign fault = !cpu_rst && (fault_latched || fault_detected);
    assign active = !cpu_rst && !fault;

    rv32_pc u_pc (
        .clk     (cpu_clk),
        .rst     (cpu_rst),
        .enable  (active),
        .next_pc (next_pc),
        .pc      (pc)
    );

    assign writeback_data = decode_mem_read ? dout : Result;
    assign writeback_enable = active && decode_reg_write &&
        (instruction[11:7] != 5'd0);
    assign MemWrite = active && decode_mem_write;
    assign MemRead = active && decode_mem_read;

    // 调试信号对应当前周期待提交指令，测试平台应在上升沿更新前采样。
    assign debug_wb_have_inst = active && valid;
    assign debug_wb_pc = pc;
    assign debug_wb_ena = writeback_enable;
    assign debug_wb_reg = instruction[11:7];
    assign debug_wb_value = writeback_data;

endmodule
