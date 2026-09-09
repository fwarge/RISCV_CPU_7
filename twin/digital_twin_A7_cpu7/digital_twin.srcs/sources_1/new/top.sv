`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/16/2025 06:21:44 PM
// Design Name: 
// Module Name: top
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module top(
    input  wire CLK_50M             ,
    input  wire UART_RX             ,
    output wire UART_TX             ,

    output wire working_led         ,
    output wire [31:0] virtual_led  ,
    output wire [39:0] virtual_seg
);

    wire w_clk_50Mhz;
    wire w_clk_rst;

    wire [2:0] virtual_key;
    wire [31:0] virtual_sw;

    wire [7:0] rx_data;
    wire rx_ready;
    wire tx_start;
    wire [7:0] tx_data;
    wire tx_busy;

    localparam integer CLK_FREQ_HZ = 50000000;

    assign w_clk_50Mhz = CLK_50M;

    reg [7:0] rst_shift = 8'd0;

    always @(posedge w_clk_50Mhz) begin
        if(!w_clk_rst)
            rst_shift <= rst_shift + 1'b1;
    end

    assign w_clk_rst = &rst_shift;

    localparam integer WORKING_LED_CNT_MAX = CLK_FREQ_HZ - 1;

    reg [25:0] working_led_cnt = 26'd0;
    reg        working_led_r = 1'b0;

    always @(posedge w_clk_50Mhz or negedge w_clk_rst) begin
        if(!w_clk_rst) begin
            working_led_cnt <= 26'd0;
            working_led_r   <= 1'b0;
        end else if(working_led_cnt == WORKING_LED_CNT_MAX[25:0]) begin
            working_led_cnt <= 26'd0;
            working_led_r   <= ~working_led_r;
        end else begin
            working_led_cnt <= working_led_cnt + 1'b1;
        end
    end

    assign working_led = working_led_r;

    uart #(
        .CLK_FREQ(CLK_FREQ_HZ),
        .BAUD_RATE(9600)
    ) uart_inst(
        .clk(w_clk_50Mhz),
        .rst_n(w_clk_rst),
        .rx(UART_RX),
        .rx_data(rx_data),
        .rx_ready(rx_ready),
        .tx(UART_TX),
        .tx_data(tx_data),
        .tx_start(tx_start),
        .tx_busy(tx_busy)
    );

    twin_controller twin_controller_inst(
        .clk(w_clk_50Mhz),
        .rst_n(w_clk_rst),
        .rx_ready(rx_ready),
        .rx_data(rx_data),
        .tx_start(tx_start),
        .tx_data(tx_data),
        .tx_busy(tx_busy),
        .sw(virtual_sw),
        .key(virtual_key),
        .seg(virtual_seg),
        .led(virtual_led)
    );

    student_top student_top_inst(
        .w_clk_50Mhz(w_clk_50Mhz),
        .w_clk_rst(~w_clk_rst),
        .virtual_key(virtual_key),
        .virtual_sw(virtual_sw),
        .virtual_led(virtual_led),
        .virtual_seg(virtual_seg)
    );

endmodule
