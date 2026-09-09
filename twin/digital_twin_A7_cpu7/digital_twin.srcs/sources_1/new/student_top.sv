`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/16/2025 06:21:13 PM
// Design Name: 
// Module Name: student_top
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


module student_top#(
    parameter                           P_SW_CNT            = 32,
    parameter                           P_LED_CNT           = 32,
    parameter                           P_SEG_CNT           = 40,
    parameter                           P_KEY_CNT           = 3
) (
    input                                       w_clk_50Mhz   ,
    input                                       w_clk_rst     ,
    input  [P_KEY_CNT - 1:0]                    virtual_key   ,
    input  [P_SW_CNT  - 1:0]                    virtual_sw    ,

    output [P_LED_CNT - 1:0]                    virtual_led   ,
    output [P_SEG_CNT - 1:0]                    virtual_seg   
);
    logic        cpu_rst = 1'b1;
    logic        debug_wb_have_inst;
    logic [31:0] debug_wb_pc;
    logic        debug_wb_ena;
    logic [4:0]  debug_wb_reg;
    logic [31:0] debug_wb_value;
    logic        fault;
    logic [4:0]  last_wb_reg;
    logic [31:0] last_wb_value;
    logic [31:0] selected_value;

     // You can revise the design below to finish your design. Let's go.
    // assign virtual_led = virtual_sw;

    // If you want to know more about the function of the virtual_seg driver
    // please read Appendix 4: https://jyq2umyqyt.feishu.cn/docx/Fdkod8H4folLbexKQSCcwXbMnKc

    always_ff @(posedge w_clk_50Mhz) begin
        cpu_rst <= w_clk_rst | virtual_key[0];
    end

    miniRV_SoC #(
        .MEM_WORDS      (1024),
        .IMEM_INIT_FILE ("program.mem"),
        .DMEM_INIT_FILE ("data.mem")
    ) cpu_soc (
        .fpga_rst           (cpu_rst),
        .fpga_clk           (w_clk_50Mhz),
        .debug_wb_have_inst (debug_wb_have_inst),
        .debug_wb_pc        (debug_wb_pc),
        .debug_wb_ena       (debug_wb_ena),
        .debug_wb_reg       (debug_wb_reg),
        .debug_wb_value     (debug_wb_value),
        .fault              (fault)
    );

    always_ff @(posedge w_clk_50Mhz) begin
        if (cpu_rst) begin
            last_wb_reg   <= 5'b0;
            last_wb_value <= 32'b0;
        end else if (debug_wb_ena) begin
            last_wb_reg   <= debug_wb_reg;
            last_wb_value <= debug_wb_value;
        end
    end

    always_comb begin
        case (virtual_key[2:1])
            2'b00: selected_value = debug_wb_pc;
            2'b01: selected_value = last_wb_value;
            2'b10: selected_value = {
                24'b0,
                fault,
                debug_wb_have_inst,
                debug_wb_ena,
                last_wb_reg
            };
            default: selected_value = virtual_sw[31:0];
        endcase
    end

    assign virtual_led = selected_value;
 
    display_seg seg_driver (
        .clk    (w_clk_50Mhz),
        .rst    (cpu_rst),
        .s      (selected_value),
        .seg1   (virtual_seg[6:0]),
        .seg2   (virtual_seg[16:10]),
        .seg3   (virtual_seg[26:20]),
        .seg4   (virtual_seg[36:30]),
        .ans    ({virtual_seg[39:38], virtual_seg[29:28], virtual_seg[19:18], virtual_seg[9:8]})
    ); 

    assign virtual_seg[7]  = fault;
    assign virtual_seg[17] = cpu_rst;
    assign virtual_seg[27] = debug_wb_have_inst;
    assign virtual_seg[37] = debug_wb_ena;

endmodule
