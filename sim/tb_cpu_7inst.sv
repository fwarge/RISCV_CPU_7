`timescale 1ns / 1ps

module tb_cpu_7inst;

    localparam integer MEM_WORDS = 1024;
    logic fpga_clk = 1'b0;
    logic fpga_rst = 1'b1;
    wire debug_wb_have_inst;
    wire [31:0] debug_wb_pc;
    wire debug_wb_ena;
    wire [4:0] debug_wb_reg;
    wire [31:0] debug_wb_value;
    wire fault;

    miniRV_SoC #(
        .MEM_WORDS     (MEM_WORDS),
        .IMEM_INIT_FILE(""),
        .DMEM_INIT_FILE("")
    ) dut (
        .fpga_clk(fpga_clk),
        .fpga_rst(fpga_rst),
        .debug_wb_have_inst(debug_wb_have_inst),
        .debug_wb_pc(debug_wb_pc),
        .debug_wb_ena(debug_wb_ena),
        .debug_wb_reg(debug_wb_reg),
        .debug_wb_value(debug_wb_value),
        .fault(fault)
    );

    // 参考模型直接解释指令编码，独立保存寄存器和数据存储器。
    logic [31:0] ref_regs [0:31];
    logic [31:0] ref_mem [0:MEM_WORDS-1];
    logic [31:0] ref_pc;
    integer program_words;
    integer count_add = 0;
    integer count_sub = 0;
    integer count_and = 0;
    integer count_or = 0;
    integer count_lw = 0;
    integer count_sw = 0;
    integer count_beq = 0;
    integer count_taken = 0;
    integer count_not_taken = 0;
    integer count_negative_branch = 0;
    integer count_negative_memory = 0;
    integer count_x0_write = 0;
    integer count_lw_x0 = 0;
    integer checked_instructions = 0;
    integer fault_cases = 0;
    integer idx;
    integer random_index;
    integer random_rd;
    integer random_rs1;
    integer random_rs2;
    integer loop_word;
    integer terminal_word;
    logic [31:0] random_state;

    always #5 fpga_clk = ~fpga_clk;

    // 固定种子保证每次测试生成相同的程序。
    function automatic logic [31:0] next_random(input logic [31:0] value);
        logic [31:0] temp;
        begin
            temp = value ^ (value << 13);
            temp = temp ^ (temp >> 17);
            next_random = temp ^ (temp << 5);
        end
    endfunction

    function automatic logic [31:0] enc_r(
        input logic [6:0] f7,
        input integer rs2,
        input integer rs1,
        input logic [2:0] f3,
        input integer rd
    );
        enc_r = {f7, rs2[4:0], rs1[4:0], f3, rd[4:0], 7'b0110011};
    endfunction

    function automatic logic [31:0] enc_lw(
        input integer imm,
        input integer rs1,
        input integer rd
    );
        enc_lw = {imm[11:0], rs1[4:0], 3'b010, rd[4:0], 7'b0000011};
    endfunction

    function automatic logic [31:0] enc_sw(
        input integer imm,
        input integer rs2,
        input integer rs1
    );
        enc_sw = {imm[11:5], rs2[4:0], rs1[4:0], 3'b010,
                  imm[4:0], 7'b0100011};
    endfunction

    function automatic logic [31:0] enc_beq(
        input integer imm,
        input integer rs2,
        input integer rs1
    );
        enc_beq = {imm[12], imm[10:5], rs2[4:0], rs1[4:0], 3'b000,
                   imm[4:1], imm[11], 7'b1100011};
    endfunction

    task automatic emit(input logic [31:0] instruction);
        begin
            if (program_words >= MEM_WORDS)
                $fatal(1, "Test program exceeds instruction memory");
            dut.Mem_IROM.mem[program_words] = instruction;
            program_words = program_words + 1;
        end
    endtask

    task automatic put_data(input integer word_index, input logic [31:0] value);
        begin
            dut.Mem_DRAM.mem[word_index] = value;
            ref_mem[word_index] = value;
        end
    endtask

    // 所有激励在下降沿修改，复位期间不允许指令提交或数据写入。
    task automatic prepare_case;
        integer k;
        begin
            @(negedge fpga_clk);
            fpga_rst = 1'b1;
            for (k = 0; k < MEM_WORDS; k = k + 1) begin
                dut.Mem_IROM.mem[k] = enc_beq(0, 0, 0);
                dut.Mem_DRAM.mem[k] = 32'b0;
                ref_mem[k] = 32'b0;
            end
            for (k = 0; k < 32; k = k + 1)
                ref_regs[k] = 32'b0;
            ref_pc = 32'b0;
            program_words = 0;
        end
    endtask

    task automatic release_reset;
        integer k;
        begin
            repeat (2) begin
                @(posedge fpga_clk);
                if (debug_wb_have_inst !== 1'b0 || debug_wb_ena !== 1'b0)
                    $fatal(1, "Instruction committed during reset");
                #1;
                if (debug_wb_pc !== 32'b0)
                    $fatal(1, "Reset did not clear PC");
                for (k = 0; k < 32; k = k + 1)
                    if (dut.Core_cpu.u_rf.regs[k] !== 32'b0)
                        $fatal(1, "Reset did not clear x%0d", k);
            end
            @(negedge fpga_clk);
            fpga_rst = 1'b0;
        end
    endtask

    // 上升沿先检查待提交信息，等待非阻塞赋值完成后检查实际状态。
    task automatic step_reference;
        logic [31:0] inst;
        logic [31:0] lhs;
        logic [31:0] rhs;
        logic [31:0] result;
        logic [31:0] immediate;
        logic [31:0] address;
        logic [31:0] next_pc;
        logic expected_we;
        logic expected_store;
        integer rs1;
        integer rs2;
        integer rd;
        integer k;
        integer word_address;
        begin
            @(posedge fpga_clk);
            inst = dut.Mem_IROM.mem[ref_pc >> 2];
            rs1 = int'(inst[19:15]);
            rs2 = int'(inst[24:20]);
            rd = int'(inst[11:7]);
            lhs = ref_regs[rs1];
            rhs = ref_regs[rs2];
            result = 32'b0;
            immediate = 32'b0;
            address = 32'b0;
            word_address = 0;
            next_pc = ref_pc + 32'd4;
            expected_we = 1'b0;
            expected_store = 1'b0;

            case (inst[6:0])
                7'b0110011: begin
                    expected_we = (rd != 0);
                    case ({inst[31:25], inst[14:12]})
                        10'b0000000_000: begin
                            result = lhs + rhs;
                            count_add = count_add + 1;
                        end
                        10'b0100000_000: begin
                            result = lhs - rhs;
                            count_sub = count_sub + 1;
                        end
                        10'b0000000_111: begin
                            result = lhs & rhs;
                            count_and = count_and + 1;
                        end
                        10'b0000000_110: begin
                            result = lhs | rhs;
                            count_or = count_or + 1;
                        end
                        default: $fatal(1, "Invalid R instruction in reference test");
                    endcase
                    if (rd == 0)
                        count_x0_write = count_x0_write + 1;
                end
                7'b0000011: begin
                    if (inst[14:12] != 3'b010)
                        $fatal(1, "Invalid load in reference test");
                    immediate = {{20{inst[31]}}, inst[31:20]};
                    address = lhs + immediate;
                    if (address[1:0] != 0 || (address >> 2) >= MEM_WORDS)
                        $fatal(1, "Reference load address invalid: %h", address);
                    word_address = int'(address >> 2);
                    result = ref_mem[word_address];
                    expected_we = (rd != 0);
                    count_lw = count_lw + 1;
                    if (inst[31])
                        count_negative_memory = count_negative_memory + 1;
                    if (rd == 0) begin
                        count_x0_write = count_x0_write + 1;
                        count_lw_x0 = count_lw_x0 + 1;
                    end
                end
                7'b0100011: begin
                    if (inst[14:12] != 3'b010)
                        $fatal(1, "Invalid store in reference test");
                    immediate = {{20{inst[31]}}, inst[31:25], inst[11:7]};
                    address = lhs + immediate;
                    if (address[1:0] != 0 || (address >> 2) >= MEM_WORDS)
                        $fatal(1, "Reference store address invalid: %h", address);
                    word_address = int'(address >> 2);
                    expected_store = 1'b1;
                    count_sw = count_sw + 1;
                    if (inst[31])
                        count_negative_memory = count_negative_memory + 1;
                end
                7'b1100011: begin
                    if (inst[14:12] != 3'b000)
                        $fatal(1, "Invalid branch in reference test");
                    immediate = {{19{inst[31]}}, inst[31], inst[7],
                                 inst[30:25], inst[11:8], 1'b0};
                    count_beq = count_beq + 1;
                    if (lhs == rhs) begin
                        next_pc = ref_pc + immediate;
                        count_taken = count_taken + 1;
                        if (inst[31])
                            count_negative_branch = count_negative_branch + 1;
                    end
                    else
                        count_not_taken = count_not_taken + 1;
                end
                default: $fatal(1, "Invalid opcode in reference test: %h", inst);
            endcase

            if (fault !== 1'b0)
                $fatal(1, "Unexpected fault at PC=%h instruction=%h", ref_pc, inst);
            if (debug_wb_have_inst !== 1'b1)
                $fatal(1, "Missing instruction commit at PC=%h", ref_pc);
            if (debug_wb_pc !== ref_pc)
                $fatal(1, "PC mismatch: actual=%h expected=%h", debug_wb_pc, ref_pc);
            if (debug_wb_ena !== expected_we)
                $fatal(1, "Write enable mismatch at PC=%h", ref_pc);
            if (expected_we) begin
                if (debug_wb_reg !== rd[4:0] || debug_wb_value !== result)
                    $fatal(1, "Writeback PC=%h actual=x%0d:%h expected=x%0d:%h",
                           ref_pc, debug_wb_reg, debug_wb_value, rd, result);
                ref_regs[rd] = result;
            end
            if (expected_store)
                ref_mem[word_address] = rhs;
            ref_regs[0] = 32'b0;
            ref_pc = next_pc;
            checked_instructions = checked_instructions + 1;
            #1;
            if (debug_wb_pc !== ref_pc)
                $fatal(1, "Next PC mismatch: actual=%h expected=%h", debug_wb_pc, ref_pc);
            for (k = 0; k < 32; k = k + 1)
                if (dut.Core_cpu.u_rf.regs[k] !== ref_regs[k])
                    $fatal(1, "Register x%0d mismatch: actual=%h expected=%h",
                           k, dut.Core_cpu.u_rf.regs[k], ref_regs[k]);
            for (k = 0; k < MEM_WORDS; k = k + 1)
                if (dut.Mem_DRAM.mem[k] !== ref_mem[k])
                    $fatal(1, "Memory word %0d mismatch: actual=%h expected=%h",
                           k, dut.Mem_DRAM.mem[k], ref_mem[k]);
        end
    endtask

    task automatic test_fault(input logic [31:0] bad_instruction, input integer case_id);
        integer cycle_index;
        integer k;
        begin
            prepare_case();
            emit(bad_instruction);
            put_data(0, 32'hcafe1234);
            release_reset();
            #1;
            if (fault !== 1'b1)
                $fatal(1, "Fault case %0d was not detected combinationally", case_id);
            for (cycle_index = 0; cycle_index < 3; cycle_index = cycle_index + 1) begin
                @(posedge fpga_clk);
                if (fault !== 1'b1 || debug_wb_have_inst !== 1'b0 || debug_wb_ena !== 1'b0)
                    $fatal(1, "Fault case %0d allowed instruction commit", case_id);
                #1;
                if (debug_wb_pc !== 32'b0)
                    $fatal(1, "Fault case %0d did not stop PC", case_id);
                for (k = 0; k < 32; k = k + 1)
                    if (dut.Core_cpu.u_rf.regs[k] !== 32'b0)
                        $fatal(1, "Fault case %0d modified x%0d", case_id, k);
                for (k = 0; k < MEM_WORDS; k = k + 1)
                    if (dut.Mem_DRAM.mem[k] !== ref_mem[k])
                        $fatal(1, "Fault case %0d modified memory word %0d", case_id, k);
                @(negedge fpga_clk);
                // 更换为合法指令后仍须停机，证明错误已锁存。
                dut.Mem_IROM.mem[0] = enc_r(7'b0000000, 0, 0, 3'b000, 1);
            end
            fault_cases = fault_cases + 1;
            $display("PASS: fault scenario %0d", case_id);
        end
    endtask

    initial begin
        // 复位时当前位置为 SW，检查复位是否真正阻止存储器副作用。
        prepare_case();
        emit(enc_sw(0, 0, 0));
        put_data(0, 32'hdeadbeef);
        release_reset();
        #1;
        if (dut.Mem_DRAM.mem[0] !== 32'hdeadbeef)
            $fatal(1, "Reset allowed a store side effect");
        $display("PASS: reset suppresses commit and stores");

        prepare_case();
        put_data(0, 32'd15);
        put_data(1, 32'd4);
        put_data(2, 32'hfffffff8);
        put_data(3, 32'h80000000);
        put_data(4, 32'h7fffffff);
        put_data(5, 32'd1);
        put_data(6, 32'haaaaaaaa);
        put_data(7, 32'h55555555);
        put_data(8, 32'd256);
        put_data(9, 32'd4);
        for (idx = 0; idx < 10; idx = idx + 1)
            emit(enc_lw(idx * 4, 0, idx + 1));
        emit(enc_lw(0, 0, 0));
        emit(enc_r(7'b0000000, 2, 1, 3'b000, 11));
        emit(enc_r(7'b0100000, 2, 1, 3'b000, 12));
        emit(enc_r(7'b0000000, 8, 7, 3'b111, 13));
        emit(enc_r(7'b0000000, 8, 7, 3'b110, 14));
        emit(enc_r(7'b0000000, 6, 5, 3'b000, 15));
        emit(enc_r(7'b0000000, 4, 4, 3'b000, 16));
        emit(enc_r(7'b0100000, 6, 4, 3'b000, 17));
        emit(enc_r(7'b0000000, 12, 11, 3'b000, 18));
        emit(enc_r(7'b0000000, 2, 1, 3'b000, 0));
        emit(enc_sw(-4, 18, 9));
        emit(enc_lw(-4, 9, 19));
        emit(enc_sw(4, 3, 9));
        emit(enc_lw(4, 9, 20));
        emit(enc_beq(8, 18, 19));
        emit(enc_sw(0, 0, 0));
        emit(enc_beq(8, 2, 1));
        emit(enc_r(7'b0000000, 2, 1, 3'b000, 21));
        loop_word = program_words;
        emit(enc_r(7'b0100000, 6, 10, 3'b000, 10));
        emit(enc_beq(8, 0, 10));
        emit(enc_beq(-8, 0, 0));
        // 未采取的分支即便编码偏移为 2，也不能产生跳转对齐错误。
        emit(enc_beq(2, 2, 1));

        random_state = 32'h13579bdf;
        for (random_index = 0; random_index < 96; random_index = random_index + 1) begin
            random_state = next_random(random_state);
            random_rd = int'(random_state[4:0]);
            random_rs1 = int'(random_state[9:5]);
            random_rs2 = int'(random_state[14:10]);
            case (random_index % 4)
                0: emit(enc_r(7'b0000000, random_rs2, random_rs1, 3'b000, random_rd));
                1: emit(enc_r(7'b0100000, random_rs2, random_rs1, 3'b000, random_rd));
                2: emit(enc_r(7'b0000000, random_rs2, random_rs1, 3'b111, random_rd));
                3: emit(enc_r(7'b0000000, random_rs2, random_rs1, 3'b110, random_rd));
            endcase
        end
        terminal_word = program_words;
        emit(enc_beq(0, 0, 0));
        release_reset();
        while (ref_pc != terminal_word * 4) begin
            if (checked_instructions > 500)
                $fatal(1, "Program failed to reach terminal loop");
            step_reference();
        end
        step_reference();
        if (count_add < 24 || count_sub < 24 || count_and < 24 || count_or < 24 ||
            count_lw < 13 || count_sw < 2 || count_beq < 10 ||
            count_taken < 2 || count_not_taken < 2 || count_negative_branch != 3 ||
            count_negative_memory < 2 || count_x0_write < 2 || count_lw_x0 < 1)
            $fatal(1, "Required instruction/edge-case coverage was not reached");
        if (dut.Mem_DRAM.mem[0] !== 32'd15 ||
            dut.Mem_DRAM.mem[63] !== 32'd30 ||
            dut.Mem_DRAM.mem[65] !== 32'hfffffff8)
            $fatal(1, "Directed program memory signature mismatch");
        $display("PASS: reference model checked %0d instruction commits", checked_instructions);
        $display("Coverage ADD=%0d SUB=%0d AND=%0d OR=%0d LW=%0d SW=%0d BEQ=%0d",
                 count_add, count_sub, count_and, count_or, count_lw, count_sw, count_beq);
        $display("Coverage BEQ_taken=%0d BEQ_not_taken=%0d negative_branch=%0d negative_memory=%0d x0_discard=%0d LW_x0=%0d",
                 count_taken, count_not_taken, count_negative_branch,
                 count_negative_memory, count_x0_write, count_lw_x0);

        test_fault(32'hffffffff, 1);
        test_fault(enc_lw(2, 0, 1), 2);
        test_fault(enc_sw(2, 0, 0), 3);
        test_fault(enc_beq(2, 0, 0), 4);

        // 复位后运行有效程序，验证错误锁存可以清除。
        prepare_case();
        put_data(0, 32'h87654321);
        emit(enc_lw(0, 0, 1));
        emit(enc_beq(0, 0, 0));
        release_reset();
        step_reference();
        step_reference();
        if (fault !== 1'b0 || dut.Core_cpu.u_rf.regs[1] !== 32'h87654321)
            $fatal(1, "Reset did not recover from fault");
        $display("PASS: reset recovers normal execution after fault");
        if (fault_cases != 4)
            $fatal(1, "Missing fault scenarios");
        $display("Checked commits=%0d; random R instructions=96; fault scenarios=%0d",
                 checked_instructions, fault_cases);
        $display("ALL TESTS PASSED");
        $finish;
    end

    initial begin
        #100000;
        $fatal(1, "Global simulation timeout");
    end

endmodule
