`timescale 1ns / 1ps

module rv32_decoder (
    input  logic [31:0] instruction,
    output logic        valid,
    output logic        reg_write,
    output logic        mem_read,
    output logic        mem_write,
    output logic        alu_src_imm,
    output logic        branch_eq,
    output logic [1:0]  alu_operation,
    output logic [1:0]  imm_source
);

    // 不属于七条指令的编码保持valid=0，由CPU统一阻止副作用。
    always_comb begin
        valid         = 1'b0;
        reg_write     = 1'b0;
        mem_read      = 1'b0;
        mem_write     = 1'b0;
        alu_src_imm   = 1'b0;
        branch_eq     = 1'b0;
        alu_operation = 2'b00;
        imm_source    = 2'b00;

        case (instruction[6:0])
            7'b0110011: begin
                case ({instruction[31:25], instruction[14:12]})
                    10'b0000000_000: begin
                        valid = 1'b1;
                        reg_write = 1'b1;
                        alu_operation = 2'b00;
                    end
                    10'b0100000_000: begin
                        valid = 1'b1;
                        reg_write = 1'b1;
                        alu_operation = 2'b01;
                    end
                    10'b0000000_111: begin
                        valid = 1'b1;
                        reg_write = 1'b1;
                        alu_operation = 2'b10;
                    end
                    10'b0000000_110: begin
                        valid = 1'b1;
                        reg_write = 1'b1;
                        alu_operation = 2'b11;
                    end
                    default: begin
                    end
                endcase
            end

            7'b0000011: begin
                if (instruction[14:12] == 3'b010) begin
                    valid = 1'b1;
                    reg_write = 1'b1;
                    mem_read = 1'b1;
                    alu_src_imm = 1'b1;
                    imm_source = 2'b00;
                end
            end

            7'b0100011: begin
                if (instruction[14:12] == 3'b010) begin
                    valid = 1'b1;
                    mem_write = 1'b1;
                    alu_src_imm = 1'b1;
                    imm_source = 2'b01;
                end
            end

            7'b1100011: begin
                if (instruction[14:12] == 3'b000) begin
                    valid = 1'b1;
                    branch_eq = 1'b1;
                    alu_operation = 2'b01;
                    imm_source = 2'b10;
                end
            end

            default: begin
            end
        endcase
    end

endmodule
