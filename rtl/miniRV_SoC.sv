`timescale 1ns / 1ps

module miniRV_SoC #(
    parameter integer MEM_WORDS = 1024,
    parameter         IMEM_INIT_FILE = "program.mem",
    parameter         DMEM_INIT_FILE = "data.mem"
)(
    input  logic        fpga_rst,
    input  logic        fpga_clk,
    output logic        debug_wb_have_inst,
    output logic [31:0] debug_wb_pc,
    output logic        debug_wb_ena,
    output logic [4:0]  debug_wb_reg,
    output logic [31:0] debug_wb_value,
    output logic        fault
);

    logic [31:0] pc;
    logic [31:0] instruction;
    logic [31:0] data_address;
    logic [31:0] data_write;
    logic [31:0] data_read;
    logic        data_write_enable;
    logic        data_read_enable;

    rv32_imem #(
        .MEM_WORDS (MEM_WORDS),
        .INIT_FILE (IMEM_INIT_FILE)
    ) Mem_IROM (
        .word_address ({2'b0, pc[31:2]}),
        .read_data    (instruction)
    );

    rv32_dmem #(
        .MEM_WORDS (MEM_WORDS),
        .INIT_FILE (DMEM_INIT_FILE)
    ) Mem_DRAM (
        .clk          (fpga_clk),
        .read_enable  (data_read_enable),
        .write_enable (data_write_enable),
        .word_address ({2'b0, data_address[31:2]}),
        .write_data   (data_write),
        .read_data    (data_read)
    );

    myCPU Core_cpu (
        .cpu_rst            (fpga_rst),
        .cpu_clk            (fpga_clk),
        .pc                 (pc),
        .instruction        (instruction),
        .Result             (data_address),
        .MemWrite           (data_write_enable),
        .MemRead            (data_read_enable),
        .rR2_data           (data_write),
        .dout               (data_read),
        .debug_wb_have_inst (debug_wb_have_inst),
        .debug_wb_pc        (debug_wb_pc),
        .debug_wb_ena       (debug_wb_ena),
        .debug_wb_reg       (debug_wb_reg),
        .debug_wb_value     (debug_wb_value),
        .fault              (fault)
    );

endmodule
