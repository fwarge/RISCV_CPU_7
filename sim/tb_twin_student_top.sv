`timescale 1ns / 1ps

module tb_twin_student_top;
    logic        clk;
    logic        rst;
    logic [2:0]  virtual_key;
    logic [31:0] virtual_sw;
    logic [31:0] virtual_led;
    logic [39:0] virtual_seg;

    student_top dut (
        .w_clk_50Mhz (clk),
        .w_clk_rst   (rst),
        .virtual_key (virtual_key),
        .virtual_sw  (virtual_sw),
        .virtual_led (virtual_led),
        .virtual_seg (virtual_seg)
    );

    always #10 clk = ~clk;

    task automatic check_led(
        input logic [31:0] expected,
        input string       mode_name
    );
        begin
            #1;
            if (virtual_led !== expected)
                $fatal(1, "%s: expected LED=%08h, got %08h", mode_name, expected, virtual_led);
            $display("PASS: %s LED=%08h", mode_name, virtual_led);
        end
    endtask

    initial begin
        clk         = 1'b0;
        rst         = 1'b1;
        virtual_key = 3'b000;
        virtual_sw  = 32'h00000000;

        repeat (4) @(posedge clk);
        rst = 1'b0;
        repeat (20) @(posedge clk);

        if (dut.fault !== 1'b0)
            $fatal(1, "CPU fault asserted after program completion");
        if (dut.cpu_soc.Mem_DRAM.mem[2] !== 32'h00000013)
            $fatal(1, "Expected DMEM[2]=00000013, got %08h", dut.cpu_soc.Mem_DRAM.mem[2]);

        virtual_key[2:1] = 2'b00;
        check_led(32'h00000024, "PC mode");

        virtual_key[2:1] = 2'b01;
        check_led(32'h0000000F, "last writeback mode");

        virtual_key[2:1] = 2'b10;
        check_led(32'h00000046, "CPU status mode");

        virtual_sw       = 32'hA5A55A5B;
        virtual_key[2:1] = 2'b11;
        check_led(32'hA5A55A5B, "switch mirror mode");

        virtual_key = 3'b001;
        repeat (3) @(posedge clk);
        #1;
        if (dut.cpu_rst !== 1'b1)
            $fatal(1, "KEY0 did not assert CPU reset");

        virtual_key = 3'b000;
        repeat (20) @(posedge clk);
        check_led(32'h00000024, "PC mode after KEY0 reset");

        if (dut.fault !== 1'b0)
            $fatal(1, "CPU fault asserted after KEY0 reset");

        $display("TWIN STUDENT TOP TEST PASSED");
        $finish;
    end
endmodule
