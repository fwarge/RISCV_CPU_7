`timescale 1ns / 1ps

module rv32_imem #(
    parameter integer MEM_WORDS = 1024,
    parameter         INIT_FILE = ""
)(
    input  logic [31:0] word_address,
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
        if (word_address < MEM_WORDS)
            read_data = mem[word_address];
        else
            read_data = 32'b0;
    end

endmodule
