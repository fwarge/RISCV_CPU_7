`timescale 1ns / 1ps

module tb_post_impl_timesim #(
    parameter bit FULL_PROTOCOL = 1'b0
);
    localparam integer BIT_NS = 104160;

    logic        clk;
    logic        uart_rx;
    wire         uart_tx;
    wire         working_led;
    wire [31:0]  virtual_led;
    wire [39:0]  virtual_seg;

    reg [143:0] status_frame;
    reg [31:0]  sw_pattern;
    reg [7:0]   received_byte;
    integer     i;

    top dut (
        .CLK_50M    (clk),
        .UART_RX    (uart_rx),
        .UART_TX    (uart_tx),
        .working_led(working_led),
        .virtual_led(virtual_led),
        .virtual_seg(virtual_seg)
    );

    always #10 clk = ~clk;

    task automatic uart_send_byte(input logic [7:0] value);
        integer bit_index;
        begin
            uart_rx = 1'b0;
            #(BIT_NS);
            for (bit_index = 0; bit_index < 8; bit_index = bit_index + 1) begin
                uart_rx = value[bit_index];
                #(BIT_NS);
            end
            uart_rx = 1'b1;
            #(BIT_NS);
        end
    endtask

    task automatic uart_receive_byte(output logic [7:0] value);
        integer bit_index;
        begin
            @(negedge uart_tx);
            #(BIT_NS / 2);
            if (uart_tx !== 1'b0)
                $fatal(1, "UART start bit was not low");
            for (bit_index = 0; bit_index < 8; bit_index = bit_index + 1) begin
                #(BIT_NS);
                value[bit_index] = uart_tx;
            end
            #(BIT_NS);
            if (uart_tx !== 1'b1)
                $fatal(1, "UART stop bit was not high");
        end
    endtask

    task automatic read_status(output logic [143:0] frame);
        integer byte_index;
        begin
            uart_send_byte(8'h80);
            for (byte_index = 0; byte_index < 18; byte_index = byte_index + 1) begin
                uart_receive_byte(received_byte);
                frame[byte_index * 8 +: 8] = received_byte;
            end
        end
    endtask

    task automatic check_led(input logic [31:0] expected, input string label);
        begin
            repeat (4) @(posedge clk);
            if (virtual_led !== expected)
                $fatal(1, "%s: expected LED=%08h, got %08h", label, expected, virtual_led);
            $display("PASS: %s LED=%08h", label, virtual_led);
        end
    endtask

    initial begin
        clk        = 1'b0;
        uart_rx    = 1'b1;
        sw_pattern = 32'hA5A55A5B;

        repeat (400) @(posedge clk);
        check_led(32'h00000024, "initial PC mode");

        uart_send_byte(8'hC2);
        check_led(32'h0000000F, "last writeback mode");

        uart_send_byte(8'h42);
        uart_send_byte(8'hC3);
        check_led(32'h00000046, "CPU status mode");

        if (!FULL_PROTOCOL) begin
            $display("PASS: bounded SDF timing smoke test completed");
            $display("POST-IMPLEMENTATION TIMING SIMULATION PASSED");
            $finish;
        end

        uart_send_byte(8'hC1);
        repeat (8) @(posedge clk);
        if (virtual_seg[17] !== 1'b1)
            $fatal(1, "KEY0 did not assert CPU reset");

        uart_send_byte(8'hC2);
        for (i = 0; i < 32; i = i + 1)
            if (sw_pattern[i])
                uart_send_byte(8'h80 | (i + 1));

        check_led(32'hA5A55A5B, "switch mirror mode");
        read_status(status_frame);
        if (status_frame[5 * 8 +: 8] !== 8'h07)
            $fatal(1, "UART status KEY mismatch: %02h", status_frame[5 * 8 +: 8]);
        if (status_frame[6 * 8 +: 32] !== sw_pattern)
            $fatal(1, "UART status SW mismatch: %08h", status_frame[6 * 8 +: 32]);
        if (status_frame[14 * 8 +: 32] !== sw_pattern)
            $fatal(1, "UART status LED mismatch: %08h", status_frame[14 * 8 +: 32]);
        $display("PASS: UART status frame carries KEY, SW and LED");

        uart_send_byte(8'h41);
        uart_send_byte(8'h42);
        uart_send_byte(8'h43);
        check_led(32'h00000024, "PC mode after KEY0 reset");
        $display("POST-IMPLEMENTATION TIMING SIMULATION PASSED");
        $finish;
    end
endmodule
