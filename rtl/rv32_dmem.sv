`timescale 1ns / 1ps

module rv32_dmem #(
    parameter integer MEM_WORDS = 1024,
    parameter         INIT_FILE = ""
)(
    input  logic        clk,
    input  logic        read_enable,
    input  logic        write_enable,
    input  logic [31:0] word_address,
    input  logic [31:0] write_data,
    output logic [31:0] read_data
);

    logic [31:0] mem [0:MEM_WORDS-1];
    integer i;

    initial begin
        for (i = 0; i < MEM_WORDS; i = i + 1)
            mem[i] = 32'b0;
        if (INIT_FILE != "")
            $readmemh(INIT_FILE, mem);
    end

    always_comb begin
        if (read_enable && (word_address < MEM_WORDS))
            read_data = mem[word_address];
        else
            read_data = 32'b0;
    end

    always_ff @(posedge clk) begin
        if (write_enable && (word_address < MEM_WORDS))
            mem[word_address] <= write_data;
    end

endmodule
