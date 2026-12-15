// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (win64) Build 4029153 Fri Oct 13 20:14:34 MDT 2023
// Date        : Thu Sep 10 12:41:42 2026
// Host        : farmerbee running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode timesim -sdf_anno false
//               D:/desktop/FPGA/Xilinx/RISCV_CPU_7/build/post_impl_sim/top_post_impl_timesim.v
// Design      : top
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7a35tfgg484-2
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

module RAM256X1S_UNIQ_BASE_
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000001),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD1
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD10
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD100
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD101
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD102
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD103
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD104
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD105
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD106
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD107
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD108
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD109
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD11
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000001),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD110
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD111
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD112
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD113
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD114
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD115
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD116
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD117
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD118
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD119
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD12
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD120
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD121
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD122
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD123
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD124
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD125
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD126
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD127
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD13
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD14
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD15
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD16
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD17
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD18
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD19
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD2
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD20
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD21
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD22
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000003),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD23
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD24
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD25
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000001),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD26
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD27
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD28
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD29
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD3
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD30
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD31
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD32
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD33
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD34
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD35
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD36
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD37
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD38
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD39
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD4
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD40
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD41
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD42
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD43
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD44
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD45
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD46
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD47
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD48
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD49
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD5
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD50
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD51
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD52
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD53
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD54
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD55
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD56
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD57
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD58
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD59
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD6
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD60
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD61
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD62
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD63
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD64
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD65
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD66
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD67
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD68
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD69
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD7
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD70
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD71
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD72
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD73
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD74
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD75
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD76
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD77
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD78
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD79
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD8
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD80
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD81
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD82
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD83
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD84
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD85
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD86
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD87
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD88
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD89
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD9
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD90
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD91
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD92
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD93
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD94
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD95
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD96
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD97
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD98
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module RAM256X1S_HD99
   (O,
    A,
    D,
    WCLK,
    WE);
  output O;
  input [7:0]A;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire A7;
  wire D;
  wire O;
  wire O0;
  wire O1;
  wire OA;
  wire OB;
  wire OC;
  wire OD;
  wire WCLK;
  wire WE;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign A7 = A[7];
  MUXF7 \F7.A 
       (.I0(OB),
        .I1(OA),
        .O(O1),
        .S(A6));
  MUXF7 \F7.B 
       (.I0(OD),
        .I1(OC),
        .O(O0),
        .S(A6));
  MUXF8 F8
       (.I0(O0),
        .I1(O1),
        .O(O),
        .S(A7));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b11)) 
    RAMS64E_A
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OA),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b10)) 
    RAMS64E_B
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OB),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b01)) 
    RAMS64E_C
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OC),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b00),
    .RAM_ADDRESS_SPACE(2'b00)) 
    RAMS64E_D
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(OD),
        .WADR6(A6),
        .WADR7(A7),
        .WE(WE));
endmodule

module display_seg
   (virtual_seg_OBUF,
    digit1__3,
    \last_wb_value_reg[1] ,
    \last_wb_value_reg[2] ,
    \last_wb_value_reg[3] ,
    \status_buffer_reg[0][0] ,
    virtual_sw,
    \status_buffer_reg[0][0]_0 ,
    virtual_key,
    Q,
    \virtual_seg_OBUF[36]_inst_i_5_0 ,
    \virtual_seg_OBUF[16]_inst_i_2_0 ,
    \virtual_seg_OBUF[16]_inst_i_5_0 ,
    \virtual_seg_OBUF[16]_inst_i_3_0 ,
    \virtual_seg_OBUF[16]_inst_i_4_0 ,
    \virtual_seg_OBUF[26]_inst_i_2_0 ,
    \virtual_seg_OBUF[26]_inst_i_5_0 ,
    \virtual_seg_OBUF[26]_inst_i_3_0 ,
    \virtual_seg_OBUF[26]_inst_i_4_0 ,
    \virtual_seg_OBUF[36]_inst_i_3_0 ,
    \virtual_seg_OBUF[36]_inst_i_2_0 ,
    \virtual_seg_OBUF[36]_inst_i_4_0 ,
    \virtual_seg_OBUF[36]_inst_i_5_1 ,
    \virtual_seg_OBUF[6]_inst_i_5 ,
    CLK_50M_IBUF_BUFG,
    AR);
  output [22:0]virtual_seg_OBUF;
  output [0:0]digit1__3;
  output \last_wb_value_reg[1] ;
  output \last_wb_value_reg[2] ;
  output \last_wb_value_reg[3] ;
  input \status_buffer_reg[0][0] ;
  input [13:0]virtual_sw;
  input \status_buffer_reg[0][0]_0 ;
  input [1:0]virtual_key;
  input [27:0]Q;
  input [11:0]\virtual_seg_OBUF[36]_inst_i_5_0 ;
  input \virtual_seg_OBUF[16]_inst_i_2_0 ;
  input \virtual_seg_OBUF[16]_inst_i_5_0 ;
  input \virtual_seg_OBUF[16]_inst_i_3_0 ;
  input \virtual_seg_OBUF[16]_inst_i_4_0 ;
  input \virtual_seg_OBUF[26]_inst_i_2_0 ;
  input \virtual_seg_OBUF[26]_inst_i_5_0 ;
  input \virtual_seg_OBUF[26]_inst_i_3_0 ;
  input \virtual_seg_OBUF[26]_inst_i_4_0 ;
  input \virtual_seg_OBUF[36]_inst_i_3_0 ;
  input \virtual_seg_OBUF[36]_inst_i_2_0 ;
  input \virtual_seg_OBUF[36]_inst_i_4_0 ;
  input \virtual_seg_OBUF[36]_inst_i_5_1 ;
  input [3:0]\virtual_seg_OBUF[6]_inst_i_5 ;
  input CLK_50M_IBUF_BUFG;
  input [0:0]AR;

  wire [0:0]AR;
  wire CLK_50M_IBUF_BUFG;
  wire [27:0]Q;
  wire \count_reg_n_0_[0] ;
  wire \count_reg_n_0_[1] ;
  wire \count_reg_n_0_[2] ;
  wire \count_reg_n_0_[3] ;
  wire [0:0]digit1__3;
  wire [3:0]digit2__3;
  wire [3:0]digit3__3;
  wire [3:0]digit4__3;
  wire \last_wb_value_reg[1] ;
  wire \last_wb_value_reg[2] ;
  wire \last_wb_value_reg[3] ;
  wire [4:0]p_0_in;
  wire \status_buffer_reg[0][0] ;
  wire \status_buffer_reg[0][0]_0 ;
  wire [1:0]virtual_key;
  wire [22:0]virtual_seg_OBUF;
  wire \virtual_seg_OBUF[16]_inst_i_2_0 ;
  wire \virtual_seg_OBUF[16]_inst_i_3_0 ;
  wire \virtual_seg_OBUF[16]_inst_i_4_0 ;
  wire \virtual_seg_OBUF[16]_inst_i_5_0 ;
  wire \virtual_seg_OBUF[16]_inst_i_6_n_0 ;
  wire \virtual_seg_OBUF[16]_inst_i_7_n_0 ;
  wire \virtual_seg_OBUF[16]_inst_i_8_n_0 ;
  wire \virtual_seg_OBUF[16]_inst_i_9_n_0 ;
  wire \virtual_seg_OBUF[26]_inst_i_2_0 ;
  wire \virtual_seg_OBUF[26]_inst_i_3_0 ;
  wire \virtual_seg_OBUF[26]_inst_i_4_0 ;
  wire \virtual_seg_OBUF[26]_inst_i_5_0 ;
  wire \virtual_seg_OBUF[26]_inst_i_6_n_0 ;
  wire \virtual_seg_OBUF[26]_inst_i_7_n_0 ;
  wire \virtual_seg_OBUF[26]_inst_i_8_n_0 ;
  wire \virtual_seg_OBUF[26]_inst_i_9_n_0 ;
  wire \virtual_seg_OBUF[36]_inst_i_2_0 ;
  wire \virtual_seg_OBUF[36]_inst_i_3_0 ;
  wire \virtual_seg_OBUF[36]_inst_i_4_0 ;
  wire [11:0]\virtual_seg_OBUF[36]_inst_i_5_0 ;
  wire \virtual_seg_OBUF[36]_inst_i_5_1 ;
  wire \virtual_seg_OBUF[36]_inst_i_6_n_0 ;
  wire \virtual_seg_OBUF[36]_inst_i_7_n_0 ;
  wire \virtual_seg_OBUF[36]_inst_i_8_n_0 ;
  wire \virtual_seg_OBUF[36]_inst_i_9_n_0 ;
  wire \virtual_seg_OBUF[6]_inst_i_13_n_0 ;
  wire [3:0]\virtual_seg_OBUF[6]_inst_i_5 ;
  wire [13:0]virtual_sw;

  LUT1 #(
    .INIT(2'h1)) 
    \count[0]_i_1 
       (.I0(\count_reg_n_0_[0] ),
        .O(p_0_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \count[1]_i_1 
       (.I0(\count_reg_n_0_[0] ),
        .I1(\count_reg_n_0_[1] ),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \count[2]_i_1 
       (.I0(\count_reg_n_0_[0] ),
        .I1(\count_reg_n_0_[1] ),
        .I2(\count_reg_n_0_[2] ),
        .O(p_0_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \count[3]_i_1 
       (.I0(\count_reg_n_0_[2] ),
        .I1(\count_reg_n_0_[1] ),
        .I2(\count_reg_n_0_[0] ),
        .I3(\count_reg_n_0_[3] ),
        .O(p_0_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count[4]_i_1 
       (.I0(\count_reg_n_0_[3] ),
        .I1(\count_reg_n_0_[0] ),
        .I2(\count_reg_n_0_[1] ),
        .I3(\count_reg_n_0_[2] ),
        .I4(virtual_seg_OBUF[0]),
        .O(p_0_in[4]));
  FDCE #(
    .INIT(1'b0)) 
    \count_reg[0] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(AR),
        .D(p_0_in[0]),
        .Q(\count_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \count_reg[1] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(AR),
        .D(p_0_in[1]),
        .Q(\count_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \count_reg[2] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(AR),
        .D(p_0_in[2]),
        .Q(\count_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \count_reg[3] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(AR),
        .D(p_0_in[3]),
        .Q(\count_reg_n_0_[3] ));
  FDCE #(
    .INIT(1'b0)) 
    \count_reg[4] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(AR),
        .D(p_0_in[4]),
        .Q(virtual_seg_OBUF[0]));
  LUT4 #(
    .INIT(16'hBE7B)) 
    \virtual_seg_OBUF[10]_inst_i_1 
       (.I0(digit2__3[1]),
        .I1(digit2__3[0]),
        .I2(digit2__3[3]),
        .I3(digit2__3[2]),
        .O(virtual_seg_OBUF[2]));
  LUT4 #(
    .INIT(16'h35D7)) 
    \virtual_seg_OBUF[11]_inst_i_1 
       (.I0(digit2__3[2]),
        .I1(digit2__3[1]),
        .I2(digit2__3[0]),
        .I3(digit2__3[3]),
        .O(virtual_seg_OBUF[3]));
  LUT4 #(
    .INIT(16'h7F67)) 
    \virtual_seg_OBUF[12]_inst_i_1 
       (.I0(digit2__3[2]),
        .I1(digit2__3[3]),
        .I2(digit2__3[1]),
        .I3(digit2__3[0]),
        .O(virtual_seg_OBUF[4]));
  LUT4 #(
    .INIT(16'h3EE7)) 
    \virtual_seg_OBUF[13]_inst_i_1 
       (.I0(digit2__3[3]),
        .I1(digit2__3[1]),
        .I2(digit2__3[2]),
        .I3(digit2__3[0]),
        .O(virtual_seg_OBUF[5]));
  LUT4 #(
    .INIT(16'hF4D5)) 
    \virtual_seg_OBUF[14]_inst_i_1 
       (.I0(digit2__3[0]),
        .I1(digit2__3[1]),
        .I2(digit2__3[3]),
        .I3(digit2__3[2]),
        .O(virtual_seg_OBUF[6]));
  LUT4 #(
    .INIT(16'hD7CD)) 
    \virtual_seg_OBUF[15]_inst_i_1 
       (.I0(digit2__3[0]),
        .I1(digit2__3[3]),
        .I2(digit2__3[1]),
        .I3(digit2__3[2]),
        .O(virtual_seg_OBUF[7]));
  LUT4 #(
    .INIT(16'hFB7C)) 
    \virtual_seg_OBUF[16]_inst_i_1 
       (.I0(digit2__3[0]),
        .I1(digit2__3[2]),
        .I2(digit2__3[1]),
        .I3(digit2__3[3]),
        .O(virtual_seg_OBUF[8]));
  LUT6 #(
    .INIT(64'hEAEAAAEAEAAAAAAA)) 
    \virtual_seg_OBUF[16]_inst_i_2 
       (.I0(\virtual_seg_OBUF[16]_inst_i_6_n_0 ),
        .I1(virtual_seg_OBUF[0]),
        .I2(virtual_key[0]),
        .I3(virtual_key[1]),
        .I4(virtual_sw[2]),
        .I5(Q[4]),
        .O(digit2__3[0]));
  LUT6 #(
    .INIT(64'hEAEAAAEAEAAAAAAA)) 
    \virtual_seg_OBUF[16]_inst_i_3 
       (.I0(\virtual_seg_OBUF[16]_inst_i_7_n_0 ),
        .I1(virtual_seg_OBUF[0]),
        .I2(virtual_key[0]),
        .I3(virtual_key[1]),
        .I4(virtual_sw[4]),
        .I5(Q[6]),
        .O(digit2__3[2]));
  LUT6 #(
    .INIT(64'hEAEAAAEAEAAAAAAA)) 
    \virtual_seg_OBUF[16]_inst_i_4 
       (.I0(\virtual_seg_OBUF[16]_inst_i_8_n_0 ),
        .I1(virtual_seg_OBUF[0]),
        .I2(virtual_key[0]),
        .I3(virtual_key[1]),
        .I4(virtual_sw[3]),
        .I5(Q[5]),
        .O(digit2__3[1]));
  LUT6 #(
    .INIT(64'hEAEAAAEAEAAAAAAA)) 
    \virtual_seg_OBUF[16]_inst_i_5 
       (.I0(\virtual_seg_OBUF[16]_inst_i_9_n_0 ),
        .I1(virtual_seg_OBUF[0]),
        .I2(virtual_key[0]),
        .I3(virtual_key[1]),
        .I4(virtual_sw[5]),
        .I5(Q[7]),
        .O(digit2__3[3]));
  LUT6 #(
    .INIT(64'hFFFFFFFF05010400)) 
    \virtual_seg_OBUF[16]_inst_i_6 
       (.I0(virtual_seg_OBUF[0]),
        .I1(virtual_key[0]),
        .I2(virtual_key[1]),
        .I3(Q[8]),
        .I4(\virtual_seg_OBUF[36]_inst_i_5_0 [0]),
        .I5(\virtual_seg_OBUF[16]_inst_i_2_0 ),
        .O(\virtual_seg_OBUF[16]_inst_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF05010400)) 
    \virtual_seg_OBUF[16]_inst_i_7 
       (.I0(virtual_seg_OBUF[0]),
        .I1(virtual_key[0]),
        .I2(virtual_key[1]),
        .I3(Q[10]),
        .I4(\virtual_seg_OBUF[36]_inst_i_5_0 [2]),
        .I5(\virtual_seg_OBUF[16]_inst_i_3_0 ),
        .O(\virtual_seg_OBUF[16]_inst_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF05010400)) 
    \virtual_seg_OBUF[16]_inst_i_8 
       (.I0(virtual_seg_OBUF[0]),
        .I1(virtual_key[0]),
        .I2(virtual_key[1]),
        .I3(Q[9]),
        .I4(\virtual_seg_OBUF[36]_inst_i_5_0 [1]),
        .I5(\virtual_seg_OBUF[16]_inst_i_4_0 ),
        .O(\virtual_seg_OBUF[16]_inst_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF05010400)) 
    \virtual_seg_OBUF[16]_inst_i_9 
       (.I0(virtual_seg_OBUF[0]),
        .I1(virtual_key[0]),
        .I2(virtual_key[1]),
        .I3(Q[11]),
        .I4(\virtual_seg_OBUF[36]_inst_i_5_0 [3]),
        .I5(\virtual_seg_OBUF[16]_inst_i_5_0 ),
        .O(\virtual_seg_OBUF[16]_inst_i_9_n_0 ));
  LUT4 #(
    .INIT(16'hBE7B)) 
    \virtual_seg_OBUF[20]_inst_i_1 
       (.I0(digit3__3[1]),
        .I1(digit3__3[0]),
        .I2(digit3__3[3]),
        .I3(digit3__3[2]),
        .O(virtual_seg_OBUF[9]));
  LUT4 #(
    .INIT(16'h35D7)) 
    \virtual_seg_OBUF[21]_inst_i_1 
       (.I0(digit3__3[2]),
        .I1(digit3__3[1]),
        .I2(digit3__3[0]),
        .I3(digit3__3[3]),
        .O(virtual_seg_OBUF[10]));
  LUT4 #(
    .INIT(16'h7F67)) 
    \virtual_seg_OBUF[22]_inst_i_1 
       (.I0(digit3__3[2]),
        .I1(digit3__3[3]),
        .I2(digit3__3[1]),
        .I3(digit3__3[0]),
        .O(virtual_seg_OBUF[11]));
  LUT4 #(
    .INIT(16'h3EE7)) 
    \virtual_seg_OBUF[23]_inst_i_1 
       (.I0(digit3__3[3]),
        .I1(digit3__3[1]),
        .I2(digit3__3[2]),
        .I3(digit3__3[0]),
        .O(virtual_seg_OBUF[12]));
  LUT4 #(
    .INIT(16'hF4D5)) 
    \virtual_seg_OBUF[24]_inst_i_1 
       (.I0(digit3__3[0]),
        .I1(digit3__3[1]),
        .I2(digit3__3[3]),
        .I3(digit3__3[2]),
        .O(virtual_seg_OBUF[13]));
  LUT4 #(
    .INIT(16'hD7CD)) 
    \virtual_seg_OBUF[25]_inst_i_1 
       (.I0(digit3__3[0]),
        .I1(digit3__3[3]),
        .I2(digit3__3[1]),
        .I3(digit3__3[2]),
        .O(virtual_seg_OBUF[14]));
  LUT4 #(
    .INIT(16'hFB7C)) 
    \virtual_seg_OBUF[26]_inst_i_1 
       (.I0(digit3__3[0]),
        .I1(digit3__3[2]),
        .I2(digit3__3[1]),
        .I3(digit3__3[3]),
        .O(virtual_seg_OBUF[15]));
  LUT6 #(
    .INIT(64'hEAEAAAEAEAAAAAAA)) 
    \virtual_seg_OBUF[26]_inst_i_2 
       (.I0(\virtual_seg_OBUF[26]_inst_i_6_n_0 ),
        .I1(virtual_seg_OBUF[0]),
        .I2(virtual_key[0]),
        .I3(virtual_key[1]),
        .I4(virtual_sw[6]),
        .I5(Q[12]),
        .O(digit3__3[0]));
  LUT6 #(
    .INIT(64'hEAEAAAEAEAAAAAAA)) 
    \virtual_seg_OBUF[26]_inst_i_3 
       (.I0(\virtual_seg_OBUF[26]_inst_i_7_n_0 ),
        .I1(virtual_seg_OBUF[0]),
        .I2(virtual_key[0]),
        .I3(virtual_key[1]),
        .I4(virtual_sw[8]),
        .I5(Q[14]),
        .O(digit3__3[2]));
  LUT6 #(
    .INIT(64'hEAEAAAEAEAAAAAAA)) 
    \virtual_seg_OBUF[26]_inst_i_4 
       (.I0(\virtual_seg_OBUF[26]_inst_i_8_n_0 ),
        .I1(virtual_seg_OBUF[0]),
        .I2(virtual_key[0]),
        .I3(virtual_key[1]),
        .I4(virtual_sw[7]),
        .I5(Q[13]),
        .O(digit3__3[1]));
  LUT6 #(
    .INIT(64'hEAEAAAEAEAAAAAAA)) 
    \virtual_seg_OBUF[26]_inst_i_5 
       (.I0(\virtual_seg_OBUF[26]_inst_i_9_n_0 ),
        .I1(virtual_seg_OBUF[0]),
        .I2(virtual_key[0]),
        .I3(virtual_key[1]),
        .I4(virtual_sw[9]),
        .I5(Q[15]),
        .O(digit3__3[3]));
  LUT6 #(
    .INIT(64'hFFFFFFFF05010400)) 
    \virtual_seg_OBUF[26]_inst_i_6 
       (.I0(virtual_seg_OBUF[0]),
        .I1(virtual_key[0]),
        .I2(virtual_key[1]),
        .I3(Q[16]),
        .I4(\virtual_seg_OBUF[36]_inst_i_5_0 [4]),
        .I5(\virtual_seg_OBUF[26]_inst_i_2_0 ),
        .O(\virtual_seg_OBUF[26]_inst_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF05010400)) 
    \virtual_seg_OBUF[26]_inst_i_7 
       (.I0(virtual_seg_OBUF[0]),
        .I1(virtual_key[0]),
        .I2(virtual_key[1]),
        .I3(Q[18]),
        .I4(\virtual_seg_OBUF[36]_inst_i_5_0 [6]),
        .I5(\virtual_seg_OBUF[26]_inst_i_3_0 ),
        .O(\virtual_seg_OBUF[26]_inst_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF05010400)) 
    \virtual_seg_OBUF[26]_inst_i_8 
       (.I0(virtual_seg_OBUF[0]),
        .I1(virtual_key[0]),
        .I2(virtual_key[1]),
        .I3(Q[17]),
        .I4(\virtual_seg_OBUF[36]_inst_i_5_0 [5]),
        .I5(\virtual_seg_OBUF[26]_inst_i_4_0 ),
        .O(\virtual_seg_OBUF[26]_inst_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF05010400)) 
    \virtual_seg_OBUF[26]_inst_i_9 
       (.I0(virtual_seg_OBUF[0]),
        .I1(virtual_key[0]),
        .I2(virtual_key[1]),
        .I3(Q[19]),
        .I4(\virtual_seg_OBUF[36]_inst_i_5_0 [7]),
        .I5(\virtual_seg_OBUF[26]_inst_i_5_0 ),
        .O(\virtual_seg_OBUF[26]_inst_i_9_n_0 ));
  LUT4 #(
    .INIT(16'hBE7B)) 
    \virtual_seg_OBUF[30]_inst_i_1 
       (.I0(digit4__3[1]),
        .I1(digit4__3[0]),
        .I2(digit4__3[3]),
        .I3(digit4__3[2]),
        .O(virtual_seg_OBUF[16]));
  LUT4 #(
    .INIT(16'h35D7)) 
    \virtual_seg_OBUF[31]_inst_i_1 
       (.I0(digit4__3[2]),
        .I1(digit4__3[1]),
        .I2(digit4__3[0]),
        .I3(digit4__3[3]),
        .O(virtual_seg_OBUF[17]));
  LUT4 #(
    .INIT(16'h7F67)) 
    \virtual_seg_OBUF[32]_inst_i_1 
       (.I0(digit4__3[2]),
        .I1(digit4__3[3]),
        .I2(digit4__3[1]),
        .I3(digit4__3[0]),
        .O(virtual_seg_OBUF[18]));
  LUT4 #(
    .INIT(16'h3EE7)) 
    \virtual_seg_OBUF[33]_inst_i_1 
       (.I0(digit4__3[3]),
        .I1(digit4__3[1]),
        .I2(digit4__3[2]),
        .I3(digit4__3[0]),
        .O(virtual_seg_OBUF[19]));
  LUT4 #(
    .INIT(16'hF4D5)) 
    \virtual_seg_OBUF[34]_inst_i_1 
       (.I0(digit4__3[0]),
        .I1(digit4__3[1]),
        .I2(digit4__3[3]),
        .I3(digit4__3[2]),
        .O(virtual_seg_OBUF[20]));
  LUT4 #(
    .INIT(16'hD7CD)) 
    \virtual_seg_OBUF[35]_inst_i_1 
       (.I0(digit4__3[0]),
        .I1(digit4__3[3]),
        .I2(digit4__3[1]),
        .I3(digit4__3[2]),
        .O(virtual_seg_OBUF[21]));
  LUT4 #(
    .INIT(16'hFB7C)) 
    \virtual_seg_OBUF[36]_inst_i_1 
       (.I0(digit4__3[0]),
        .I1(digit4__3[2]),
        .I2(digit4__3[1]),
        .I3(digit4__3[3]),
        .O(virtual_seg_OBUF[22]));
  LUT6 #(
    .INIT(64'hEAEAAAEAEAAAAAAA)) 
    \virtual_seg_OBUF[36]_inst_i_2 
       (.I0(\virtual_seg_OBUF[36]_inst_i_6_n_0 ),
        .I1(virtual_seg_OBUF[0]),
        .I2(virtual_key[0]),
        .I3(virtual_key[1]),
        .I4(virtual_sw[10]),
        .I5(Q[20]),
        .O(digit4__3[0]));
  LUT6 #(
    .INIT(64'hEAEAAAEAEAAAAAAA)) 
    \virtual_seg_OBUF[36]_inst_i_3 
       (.I0(\virtual_seg_OBUF[36]_inst_i_7_n_0 ),
        .I1(virtual_seg_OBUF[0]),
        .I2(virtual_key[0]),
        .I3(virtual_key[1]),
        .I4(virtual_sw[12]),
        .I5(Q[22]),
        .O(digit4__3[2]));
  LUT6 #(
    .INIT(64'hEAEAAAEAEAAAAAAA)) 
    \virtual_seg_OBUF[36]_inst_i_4 
       (.I0(\virtual_seg_OBUF[36]_inst_i_8_n_0 ),
        .I1(virtual_seg_OBUF[0]),
        .I2(virtual_key[0]),
        .I3(virtual_key[1]),
        .I4(virtual_sw[11]),
        .I5(Q[21]),
        .O(digit4__3[1]));
  LUT6 #(
    .INIT(64'hEAEAAAEAEAAAAAAA)) 
    \virtual_seg_OBUF[36]_inst_i_5 
       (.I0(\virtual_seg_OBUF[36]_inst_i_9_n_0 ),
        .I1(virtual_seg_OBUF[0]),
        .I2(virtual_key[0]),
        .I3(virtual_key[1]),
        .I4(virtual_sw[13]),
        .I5(Q[23]),
        .O(digit4__3[3]));
  LUT6 #(
    .INIT(64'hFFFFFFFF05010400)) 
    \virtual_seg_OBUF[36]_inst_i_6 
       (.I0(virtual_seg_OBUF[0]),
        .I1(virtual_key[0]),
        .I2(virtual_key[1]),
        .I3(Q[24]),
        .I4(\virtual_seg_OBUF[36]_inst_i_5_0 [8]),
        .I5(\virtual_seg_OBUF[36]_inst_i_2_0 ),
        .O(\virtual_seg_OBUF[36]_inst_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF05010400)) 
    \virtual_seg_OBUF[36]_inst_i_7 
       (.I0(virtual_seg_OBUF[0]),
        .I1(virtual_key[0]),
        .I2(virtual_key[1]),
        .I3(Q[26]),
        .I4(\virtual_seg_OBUF[36]_inst_i_5_0 [10]),
        .I5(\virtual_seg_OBUF[36]_inst_i_3_0 ),
        .O(\virtual_seg_OBUF[36]_inst_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF05010400)) 
    \virtual_seg_OBUF[36]_inst_i_8 
       (.I0(virtual_seg_OBUF[0]),
        .I1(virtual_key[0]),
        .I2(virtual_key[1]),
        .I3(Q[25]),
        .I4(\virtual_seg_OBUF[36]_inst_i_5_0 [9]),
        .I5(\virtual_seg_OBUF[36]_inst_i_4_0 ),
        .O(\virtual_seg_OBUF[36]_inst_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF05010400)) 
    \virtual_seg_OBUF[36]_inst_i_9 
       (.I0(virtual_seg_OBUF[0]),
        .I1(virtual_key[0]),
        .I2(virtual_key[1]),
        .I3(Q[27]),
        .I4(\virtual_seg_OBUF[36]_inst_i_5_0 [11]),
        .I5(\virtual_seg_OBUF[36]_inst_i_5_1 ),
        .O(\virtual_seg_OBUF[36]_inst_i_9_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \virtual_seg_OBUF[39]_inst_i_1 
       (.I0(virtual_seg_OBUF[0]),
        .O(virtual_seg_OBUF[1]));
  LUT5 #(
    .INIT(32'h0CA00000)) 
    \virtual_seg_OBUF[6]_inst_i_10 
       (.I0(Q[1]),
        .I1(\virtual_seg_OBUF[6]_inst_i_5 [1]),
        .I2(virtual_key[0]),
        .I3(virtual_key[1]),
        .I4(virtual_seg_OBUF[0]),
        .O(\last_wb_value_reg[1] ));
  LUT5 #(
    .INIT(32'h0CA00000)) 
    \virtual_seg_OBUF[6]_inst_i_13 
       (.I0(Q[0]),
        .I1(\virtual_seg_OBUF[6]_inst_i_5 [0]),
        .I2(virtual_key[0]),
        .I3(virtual_key[1]),
        .I4(virtual_seg_OBUF[0]),
        .O(\virtual_seg_OBUF[6]_inst_i_13_n_0 ));
  LUT5 #(
    .INIT(32'h0CA00000)) 
    \virtual_seg_OBUF[6]_inst_i_15 
       (.I0(Q[3]),
        .I1(\virtual_seg_OBUF[6]_inst_i_5 [3]),
        .I2(virtual_key[0]),
        .I3(virtual_key[1]),
        .I4(virtual_seg_OBUF[0]),
        .O(\last_wb_value_reg[3] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFAAAEEAA)) 
    \virtual_seg_OBUF[6]_inst_i_4 
       (.I0(\status_buffer_reg[0][0] ),
        .I1(virtual_sw[1]),
        .I2(virtual_sw[0]),
        .I3(\status_buffer_reg[0][0]_0 ),
        .I4(virtual_seg_OBUF[0]),
        .I5(\virtual_seg_OBUF[6]_inst_i_13_n_0 ),
        .O(digit1__3));
  LUT5 #(
    .INIT(32'h0CA00000)) 
    \virtual_seg_OBUF[6]_inst_i_7 
       (.I0(Q[2]),
        .I1(\virtual_seg_OBUF[6]_inst_i_5 [2]),
        .I2(virtual_key[0]),
        .I3(virtual_key[1]),
        .I4(virtual_seg_OBUF[0]),
        .O(\last_wb_value_reg[2] ));
endmodule

module miniRV_SoC
   (fault_latched_reg,
    DI,
    S,
    \pc_reg[11] ,
    \pc_reg[15] ,
    \pc_reg[19] ,
    \pc_reg[23] ,
    \pc_reg[27] ,
    \pc_reg[30] ,
    \pc_reg[31] ,
    cpu_rst_reg,
    E,
    D,
    virtual_seg_OBUF,
    \regs_reg[31][31]_i_4 ,
    debug_wb_reg,
    \regs_reg[31][31]_i_4_0 ,
    sel0,
    \count_reg[4] ,
    ADDRARDADDR,
    fault_latched_reg_0,
    AR,
    CLK_50M_IBUF_BUFG,
    DOADO,
    DOPADOP,
    virtual_key,
    virtual_sw,
    Q,
    \status_buffer_reg[14][4] ,
    \virtual_seg_OBUF[6]_inst_i_4 );
  output fault_latched_reg;
  output [2:0]DI;
  output [3:0]S;
  output [2:0]\pc_reg[11] ;
  output [3:0]\pc_reg[15] ;
  output [3:0]\pc_reg[19] ;
  output [3:0]\pc_reg[23] ;
  output [3:0]\pc_reg[27] ;
  output [2:0]\pc_reg[30] ;
  output \pc_reg[31] ;
  output cpu_rst_reg;
  output [0:0]E;
  output [6:0]D;
  output [1:0]virtual_seg_OBUF;
  output \regs_reg[31][31]_i_4 ;
  output [2:0]debug_wb_reg;
  output \regs_reg[31][31]_i_4_0 ;
  output [0:0]sel0;
  output \count_reg[4] ;
  output [9:0]ADDRARDADDR;
  output [31:0]fault_latched_reg_0;
  input [0:0]AR;
  input CLK_50M_IBUF_BUFG;
  input [15:0]DOADO;
  input [0:0]DOPADOP;
  input [1:0]virtual_key;
  input [6:0]virtual_sw;
  input [6:0]Q;
  input [4:0]\status_buffer_reg[14][4] ;
  input [0:0]\virtual_seg_OBUF[6]_inst_i_4 ;

  wire [9:0]ADDRARDADDR;
  wire [0:0]AR;
  wire CLK_50M_IBUF_BUFG;
  wire Core_cpu_n_100;
  wire Core_cpu_n_101;
  wire Core_cpu_n_102;
  wire Core_cpu_n_103;
  wire Core_cpu_n_104;
  wire Core_cpu_n_105;
  wire Core_cpu_n_148;
  wire Core_cpu_n_149;
  wire Core_cpu_n_150;
  wire Core_cpu_n_151;
  wire Core_cpu_n_90;
  wire Core_cpu_n_91;
  wire Core_cpu_n_92;
  wire Core_cpu_n_93;
  wire Core_cpu_n_94;
  wire Core_cpu_n_95;
  wire Core_cpu_n_96;
  wire Core_cpu_n_98;
  wire Core_cpu_n_99;
  wire [6:0]D;
  wire [2:0]DI;
  wire [15:0]DOADO;
  wire [0:0]DOPADOP;
  wire [0:0]E;
  wire [6:0]Q;
  wire [3:0]S;
  wire \count_reg[4] ;
  wire cpu_rst_reg;
  wire [2:0]debug_wb_reg;
  wire fault_latched_reg;
  wire [31:0]fault_latched_reg_0;
  wire [2:0]\pc_reg[11] ;
  wire [3:0]\pc_reg[15] ;
  wire [3:0]\pc_reg[19] ;
  wire [3:0]\pc_reg[23] ;
  wire [3:0]\pc_reg[27] ;
  wire [2:0]\pc_reg[30] ;
  wire \pc_reg[31] ;
  wire [31:0]read_data0;
  wire \regs_reg[31][31]_i_4 ;
  wire \regs_reg[31][31]_i_4_0 ;
  wire [0:0]sel0;
  wire [4:0]\status_buffer_reg[14][4] ;
  wire [1:0]virtual_key;
  wire [1:0]virtual_seg_OBUF;
  wire [0:0]\virtual_seg_OBUF[6]_inst_i_4 ;
  wire [6:0]virtual_sw;
  wire [9:0]word_address;
  wire [31:0]write_data;

  myCPU Core_cpu
       (.A({Core_cpu_n_90,Core_cpu_n_91,Core_cpu_n_92,Core_cpu_n_93,Core_cpu_n_94,Core_cpu_n_95,Core_cpu_n_96}),
        .ADDRARDADDR(ADDRARDADDR),
        .AR(AR),
        .CLK_50M_IBUF_BUFG(CLK_50M_IBUF_BUFG),
        .D(D),
        .DOADO(DOADO),
        .DOPADOP(DOPADOP),
        .Q(Q),
        .S(S[3:1]),
        .\count_reg[4] (\count_reg[4] ),
        .cpu_rst_reg(cpu_rst_reg),
        .cpu_rst_reg_0(E),
        .debug_wb_reg(debug_wb_reg[2:1]),
        .fault_latched_reg_0(fault_latched_reg),
        .fault_latched_reg_1(fault_latched_reg_0),
        .mem_reg_0_255_0_0_i_17(Core_cpu_n_149),
        .mem_reg_0_255_0_0_i_17_0(Core_cpu_n_150),
        .\pc_reg[11] (\pc_reg[11] ),
        .\pc_reg[12] (\pc_reg[15] [0]),
        .\pc_reg[13] (\pc_reg[15] [1]),
        .\pc_reg[14] (\pc_reg[15] [2]),
        .\pc_reg[15] (\pc_reg[15] [3]),
        .\pc_reg[16] (\pc_reg[19] [0]),
        .\pc_reg[17] (\pc_reg[19] [1]),
        .\pc_reg[18] (\pc_reg[19] [2]),
        .\pc_reg[19] (\pc_reg[19] [3]),
        .\pc_reg[1] (DI[0]),
        .\pc_reg[20] (\pc_reg[23] [0]),
        .\pc_reg[21] (\pc_reg[23] [1]),
        .\pc_reg[22] (\pc_reg[23] [2]),
        .\pc_reg[23] (\pc_reg[23] [3]),
        .\pc_reg[24] (\pc_reg[27] [0]),
        .\pc_reg[25] (\pc_reg[27] [1]),
        .\pc_reg[26] (\pc_reg[27] [2]),
        .\pc_reg[27] (\pc_reg[27] [3]),
        .\pc_reg[28] (\pc_reg[30] [0]),
        .\pc_reg[29] (\pc_reg[30] [1]),
        .\pc_reg[2] (DI[1]),
        .\pc_reg[30] (\pc_reg[30] [2]),
        .\pc_reg[31] (\pc_reg[31] ),
        .\pc_reg[3] (DI[2]),
        .\pc_reg[5] (S[0]),
        .read_data0(read_data0),
        .\regs[31][11]_i_3 (Core_cpu_n_148),
        .\regs[31][11]_i_3_0 (Core_cpu_n_151),
        .\regs_reg[1][7] (Core_cpu_n_105),
        .\regs_reg[1][9] ({Core_cpu_n_98,Core_cpu_n_99,Core_cpu_n_100,Core_cpu_n_101,Core_cpu_n_102,Core_cpu_n_103,Core_cpu_n_104}),
        .\regs_reg[31][31]_i_4 (\regs_reg[31][31]_i_4 ),
        .\regs_reg[31][31]_i_4_0 (debug_wb_reg[0]),
        .\regs_reg[31][31]_i_4_1 (\regs_reg[31][31]_i_4_0 ),
        .\regs_reg[31][31]_i_4_2 (sel0),
        .\status_buffer_reg[14][4] (\status_buffer_reg[14][4] ),
        .virtual_key(virtual_key),
        .virtual_seg_OBUF(virtual_seg_OBUF),
        .\virtual_seg_OBUF[6]_inst_i_4 (\virtual_seg_OBUF[6]_inst_i_4 ),
        .virtual_sw(virtual_sw),
        .word_address(word_address),
        .write_data(write_data));
  rv32_dmem Mem_DRAM
       (.A({Core_cpu_n_90,Core_cpu_n_91,Core_cpu_n_105,Core_cpu_n_93,Core_cpu_n_94,Core_cpu_n_95,word_address[1],Core_cpu_n_96}),
        .CLK_50M_IBUF_BUFG(CLK_50M_IBUF_BUFG),
        .read_data0(read_data0),
        .\regs[31][10]_i_2_0 ({Core_cpu_n_98,Core_cpu_n_99,Core_cpu_n_100,Core_cpu_n_101,Core_cpu_n_102,Core_cpu_n_103,Core_cpu_n_104}),
        .\regs[31][31]_i_9_0 (Core_cpu_n_148),
        .\regs[31][31]_i_9_1 (Core_cpu_n_149),
        .\regs[31][31]_i_9_2 (Core_cpu_n_150),
        .\regs[31][31]_i_9_3 (Core_cpu_n_151),
        .\regs[31][7]_i_2_0 (Core_cpu_n_92),
        .word_address({word_address[9:2],word_address[0]}),
        .write_data(write_data));
endmodule

module myCPU
   (fault_latched_reg_0,
    \pc_reg[1] ,
    \pc_reg[2] ,
    \pc_reg[3] ,
    \pc_reg[5] ,
    S,
    \pc_reg[11] ,
    \pc_reg[12] ,
    \pc_reg[13] ,
    \pc_reg[14] ,
    \pc_reg[15] ,
    \pc_reg[16] ,
    \pc_reg[17] ,
    \pc_reg[18] ,
    \pc_reg[19] ,
    \pc_reg[20] ,
    \pc_reg[21] ,
    \pc_reg[22] ,
    \pc_reg[23] ,
    \pc_reg[24] ,
    \pc_reg[25] ,
    \pc_reg[26] ,
    \pc_reg[27] ,
    \pc_reg[28] ,
    \pc_reg[29] ,
    \pc_reg[30] ,
    \pc_reg[31] ,
    cpu_rst_reg,
    cpu_rst_reg_0,
    D,
    virtual_seg_OBUF,
    \regs_reg[31][31]_i_4 ,
    word_address,
    write_data,
    \regs_reg[31][31]_i_4_0 ,
    \regs_reg[31][31]_i_4_1 ,
    \regs_reg[31][31]_i_4_2 ,
    debug_wb_reg,
    A,
    \count_reg[4] ,
    \regs_reg[1][9] ,
    \regs_reg[1][7] ,
    ADDRARDADDR,
    fault_latched_reg_1,
    \regs[31][11]_i_3 ,
    mem_reg_0_255_0_0_i_17,
    mem_reg_0_255_0_0_i_17_0,
    \regs[31][11]_i_3_0 ,
    AR,
    CLK_50M_IBUF_BUFG,
    DOADO,
    DOPADOP,
    virtual_key,
    virtual_sw,
    Q,
    \status_buffer_reg[14][4] ,
    \virtual_seg_OBUF[6]_inst_i_4 ,
    read_data0);
  output fault_latched_reg_0;
  output \pc_reg[1] ;
  output \pc_reg[2] ;
  output \pc_reg[3] ;
  output \pc_reg[5] ;
  output [2:0]S;
  output [2:0]\pc_reg[11] ;
  output \pc_reg[12] ;
  output \pc_reg[13] ;
  output \pc_reg[14] ;
  output \pc_reg[15] ;
  output \pc_reg[16] ;
  output \pc_reg[17] ;
  output \pc_reg[18] ;
  output \pc_reg[19] ;
  output \pc_reg[20] ;
  output \pc_reg[21] ;
  output \pc_reg[22] ;
  output \pc_reg[23] ;
  output \pc_reg[24] ;
  output \pc_reg[25] ;
  output \pc_reg[26] ;
  output \pc_reg[27] ;
  output \pc_reg[28] ;
  output \pc_reg[29] ;
  output \pc_reg[30] ;
  output \pc_reg[31] ;
  output cpu_rst_reg;
  output cpu_rst_reg_0;
  output [6:0]D;
  output [1:0]virtual_seg_OBUF;
  output \regs_reg[31][31]_i_4 ;
  output [9:0]word_address;
  output [31:0]write_data;
  output \regs_reg[31][31]_i_4_0 ;
  output \regs_reg[31][31]_i_4_1 ;
  output \regs_reg[31][31]_i_4_2 ;
  output [1:0]debug_wb_reg;
  output [6:0]A;
  output \count_reg[4] ;
  output [6:0]\regs_reg[1][9] ;
  output [0:0]\regs_reg[1][7] ;
  output [9:0]ADDRARDADDR;
  output [31:0]fault_latched_reg_1;
  output \regs[31][11]_i_3 ;
  output mem_reg_0_255_0_0_i_17;
  output mem_reg_0_255_0_0_i_17_0;
  output \regs[31][11]_i_3_0 ;
  input [0:0]AR;
  input CLK_50M_IBUF_BUFG;
  input [15:0]DOADO;
  input [0:0]DOPADOP;
  input [1:0]virtual_key;
  input [6:0]virtual_sw;
  input [6:0]Q;
  input [4:0]\status_buffer_reg[14][4] ;
  input [0:0]\virtual_seg_OBUF[6]_inst_i_4 ;
  input [31:0]read_data0;

  wire [6:0]A;
  wire [9:0]ADDRARDADDR;
  wire [0:0]AR;
  wire CLK_50M_IBUF_BUFG;
  wire [6:0]D;
  wire [15:0]DOADO;
  wire [0:0]DOPADOP;
  wire [6:0]Q;
  wire [2:0]S;
  wire branch_target_carry__0_n_0;
  wire branch_target_carry__0_n_4;
  wire branch_target_carry__0_n_5;
  wire branch_target_carry__0_n_6;
  wire branch_target_carry__0_n_7;
  wire branch_target_carry__1_n_0;
  wire branch_target_carry__1_n_4;
  wire branch_target_carry__1_n_5;
  wire branch_target_carry__1_n_6;
  wire branch_target_carry__1_n_7;
  wire branch_target_carry__2_n_0;
  wire branch_target_carry__2_n_4;
  wire branch_target_carry__2_n_5;
  wire branch_target_carry__2_n_6;
  wire branch_target_carry__2_n_7;
  wire branch_target_carry__3_n_0;
  wire branch_target_carry__3_n_4;
  wire branch_target_carry__3_n_5;
  wire branch_target_carry__3_n_6;
  wire branch_target_carry__3_n_7;
  wire branch_target_carry__4_n_0;
  wire branch_target_carry__4_n_4;
  wire branch_target_carry__4_n_5;
  wire branch_target_carry__4_n_6;
  wire branch_target_carry__4_n_7;
  wire branch_target_carry__5_n_0;
  wire branch_target_carry__5_n_4;
  wire branch_target_carry__5_n_5;
  wire branch_target_carry__5_n_6;
  wire branch_target_carry__5_n_7;
  wire branch_target_carry__6_n_4;
  wire branch_target_carry__6_n_5;
  wire branch_target_carry__6_n_6;
  wire branch_target_carry__6_n_7;
  wire branch_target_carry_n_0;
  wire branch_target_carry_n_4;
  wire branch_target_carry_n_5;
  wire branch_target_carry_n_6;
  wire branch_target_carry_n_7;
  wire \count_reg[4] ;
  wire cpu_rst_reg;
  wire cpu_rst_reg_0;
  wire [0:0]debug_wb_pc;
  wire [1:0]debug_wb_reg;
  wire fault_latched;
  wire fault_latched_reg_0;
  wire [31:0]fault_latched_reg_1;
  wire mem_reg_0_255_0_0_i_17;
  wire mem_reg_0_255_0_0_i_17_0;
  wire [11:2]next_pc0;
  wire next_pc0_carry__0_n_0;
  wire next_pc0_carry_n_0;
  wire [4:4]pc_reg;
  wire [2:0]\pc_reg[11] ;
  wire \pc_reg[12] ;
  wire \pc_reg[13] ;
  wire \pc_reg[14] ;
  wire \pc_reg[15] ;
  wire \pc_reg[16] ;
  wire \pc_reg[17] ;
  wire \pc_reg[18] ;
  wire \pc_reg[19] ;
  wire \pc_reg[1] ;
  wire \pc_reg[20] ;
  wire \pc_reg[21] ;
  wire \pc_reg[22] ;
  wire \pc_reg[23] ;
  wire \pc_reg[24] ;
  wire \pc_reg[25] ;
  wire \pc_reg[26] ;
  wire \pc_reg[27] ;
  wire \pc_reg[28] ;
  wire \pc_reg[29] ;
  wire \pc_reg[2] ;
  wire \pc_reg[30] ;
  wire \pc_reg[31] ;
  wire \pc_reg[3] ;
  wire \pc_reg[5] ;
  wire [31:0]read_data0;
  wire read_data1;
  wire \regs[31][11]_i_3 ;
  wire \regs[31][11]_i_3_0 ;
  wire [0:0]\regs_reg[1][7] ;
  wire [6:0]\regs_reg[1][9] ;
  wire [30:0]\regs_reg[1]_14 ;
  wire [30:0]\regs_reg[24]_7 ;
  wire [31:0]\regs_reg[26]_5 ;
  wire [31:12]\regs_reg[27]_4 ;
  wire [10:0]\regs_reg[28]_3 ;
  wire [31:5]\regs_reg[29]_2 ;
  wire [31:0]\regs_reg[30]_1 ;
  wire \regs_reg[31][31]_i_4 ;
  wire \regs_reg[31][31]_i_4_0 ;
  wire \regs_reg[31][31]_i_4_1 ;
  wire \regs_reg[31][31]_i_4_2 ;
  wire [31:0]\regs_reg[31]_0 ;
  wire [30:0]\regs_reg[3]_12 ;
  wire [31:0]\regs_reg[5]_10 ;
  wire [31:0]\regs_reg[6]_9 ;
  wire [30:0]\regs_reg[7]_8 ;
  wire [30:0]rs1_data;
  wire [31:31]rs1_data__0;
  wire [4:0]\status_buffer_reg[14][4] ;
  wire u_alu_n_0;
  wire u_alu_n_1;
  wire u_alu_n_10;
  wire u_alu_n_11;
  wire u_alu_n_12;
  wire u_alu_n_13;
  wire u_alu_n_14;
  wire u_alu_n_15;
  wire u_alu_n_16;
  wire u_alu_n_17;
  wire u_alu_n_18;
  wire u_alu_n_19;
  wire u_alu_n_2;
  wire u_alu_n_20;
  wire u_alu_n_21;
  wire u_alu_n_22;
  wire u_alu_n_23;
  wire u_alu_n_24;
  wire u_alu_n_25;
  wire u_alu_n_26;
  wire u_alu_n_27;
  wire u_alu_n_28;
  wire u_alu_n_29;
  wire u_alu_n_3;
  wire u_alu_n_30;
  wire u_alu_n_31;
  wire u_alu_n_4;
  wire u_alu_n_5;
  wire u_alu_n_6;
  wire u_alu_n_7;
  wire u_alu_n_8;
  wire u_alu_n_9;
  wire [0:0]\u_decoder/alu_operation ;
  wire u_pc_n_100;
  wire u_pc_n_101;
  wire u_pc_n_102;
  wire u_pc_n_103;
  wire u_pc_n_104;
  wire u_pc_n_105;
  wire u_pc_n_106;
  wire u_pc_n_107;
  wire u_pc_n_108;
  wire u_pc_n_109;
  wire u_pc_n_110;
  wire u_pc_n_111;
  wire u_pc_n_112;
  wire u_pc_n_113;
  wire u_pc_n_114;
  wire u_pc_n_115;
  wire u_pc_n_116;
  wire u_pc_n_117;
  wire u_pc_n_118;
  wire u_pc_n_119;
  wire u_pc_n_120;
  wire u_pc_n_121;
  wire u_pc_n_122;
  wire u_pc_n_123;
  wire u_pc_n_124;
  wire u_pc_n_125;
  wire u_pc_n_126;
  wire u_pc_n_127;
  wire u_pc_n_128;
  wire u_pc_n_129;
  wire u_pc_n_130;
  wire u_pc_n_131;
  wire u_pc_n_132;
  wire u_pc_n_133;
  wire u_pc_n_134;
  wire u_pc_n_135;
  wire u_pc_n_136;
  wire u_pc_n_137;
  wire u_pc_n_138;
  wire u_pc_n_139;
  wire u_pc_n_140;
  wire u_pc_n_141;
  wire u_pc_n_142;
  wire u_pc_n_143;
  wire u_pc_n_144;
  wire u_pc_n_145;
  wire u_pc_n_146;
  wire u_pc_n_147;
  wire u_pc_n_148;
  wire u_pc_n_149;
  wire u_pc_n_150;
  wire u_pc_n_151;
  wire u_pc_n_152;
  wire u_pc_n_153;
  wire u_pc_n_154;
  wire u_pc_n_155;
  wire u_pc_n_156;
  wire u_pc_n_157;
  wire u_pc_n_158;
  wire u_pc_n_159;
  wire u_pc_n_160;
  wire u_pc_n_161;
  wire u_pc_n_162;
  wire u_pc_n_163;
  wire u_pc_n_164;
  wire u_pc_n_165;
  wire u_pc_n_166;
  wire u_pc_n_167;
  wire u_pc_n_168;
  wire u_pc_n_169;
  wire u_pc_n_170;
  wire u_pc_n_171;
  wire u_pc_n_172;
  wire u_pc_n_173;
  wire u_pc_n_174;
  wire u_pc_n_175;
  wire u_pc_n_176;
  wire u_pc_n_177;
  wire u_pc_n_178;
  wire u_pc_n_179;
  wire u_pc_n_180;
  wire u_pc_n_181;
  wire u_pc_n_182;
  wire u_pc_n_183;
  wire u_pc_n_184;
  wire u_pc_n_185;
  wire u_pc_n_186;
  wire u_pc_n_187;
  wire u_pc_n_188;
  wire u_pc_n_189;
  wire u_pc_n_190;
  wire u_pc_n_191;
  wire u_pc_n_192;
  wire u_pc_n_193;
  wire u_pc_n_194;
  wire u_pc_n_195;
  wire u_pc_n_196;
  wire u_pc_n_197;
  wire u_pc_n_198;
  wire u_pc_n_199;
  wire u_pc_n_200;
  wire u_pc_n_201;
  wire u_pc_n_202;
  wire u_pc_n_203;
  wire u_pc_n_204;
  wire u_pc_n_205;
  wire u_pc_n_206;
  wire u_pc_n_207;
  wire u_pc_n_208;
  wire u_pc_n_209;
  wire u_pc_n_210;
  wire u_pc_n_211;
  wire u_pc_n_212;
  wire u_pc_n_213;
  wire u_pc_n_214;
  wire u_pc_n_215;
  wire u_pc_n_216;
  wire u_pc_n_217;
  wire u_pc_n_219;
  wire u_pc_n_220;
  wire u_pc_n_221;
  wire u_pc_n_222;
  wire u_pc_n_223;
  wire u_pc_n_224;
  wire u_pc_n_233;
  wire u_pc_n_234;
  wire u_pc_n_235;
  wire u_pc_n_236;
  wire u_pc_n_237;
  wire u_pc_n_238;
  wire u_pc_n_239;
  wire u_pc_n_240;
  wire u_pc_n_241;
  wire u_pc_n_242;
  wire u_pc_n_243;
  wire u_pc_n_244;
  wire u_pc_n_245;
  wire u_pc_n_246;
  wire u_pc_n_247;
  wire u_pc_n_248;
  wire u_pc_n_249;
  wire u_pc_n_250;
  wire u_pc_n_251;
  wire u_pc_n_252;
  wire u_pc_n_253;
  wire u_pc_n_254;
  wire u_pc_n_255;
  wire u_pc_n_256;
  wire u_pc_n_257;
  wire u_pc_n_258;
  wire u_pc_n_259;
  wire u_pc_n_260;
  wire u_pc_n_261;
  wire u_pc_n_262;
  wire u_pc_n_263;
  wire u_pc_n_264;
  wire u_pc_n_265;
  wire u_pc_n_266;
  wire u_pc_n_267;
  wire u_pc_n_268;
  wire u_pc_n_269;
  wire u_pc_n_270;
  wire u_pc_n_271;
  wire u_pc_n_272;
  wire u_pc_n_273;
  wire u_pc_n_316;
  wire u_pc_n_317;
  wire u_pc_n_318;
  wire u_pc_n_319;
  wire u_pc_n_320;
  wire u_pc_n_321;
  wire u_pc_n_322;
  wire u_pc_n_323;
  wire u_pc_n_324;
  wire u_pc_n_325;
  wire u_pc_n_326;
  wire u_pc_n_327;
  wire u_pc_n_328;
  wire u_pc_n_329;
  wire u_pc_n_330;
  wire u_pc_n_331;
  wire u_pc_n_332;
  wire u_pc_n_333;
  wire u_pc_n_334;
  wire u_pc_n_335;
  wire u_pc_n_336;
  wire u_pc_n_337;
  wire u_pc_n_338;
  wire u_pc_n_339;
  wire u_pc_n_35;
  wire u_pc_n_37;
  wire u_pc_n_38;
  wire u_pc_n_39;
  wire u_pc_n_4;
  wire u_pc_n_40;
  wire u_pc_n_41;
  wire u_pc_n_42;
  wire u_pc_n_44;
  wire u_pc_n_45;
  wire u_pc_n_46;
  wire u_pc_n_47;
  wire u_pc_n_48;
  wire u_pc_n_49;
  wire u_pc_n_50;
  wire u_pc_n_51;
  wire u_pc_n_85;
  wire u_pc_n_86;
  wire u_pc_n_87;
  wire u_pc_n_88;
  wire u_pc_n_89;
  wire u_pc_n_90;
  wire u_pc_n_91;
  wire u_pc_n_92;
  wire u_pc_n_93;
  wire u_pc_n_94;
  wire u_pc_n_95;
  wire u_pc_n_96;
  wire u_pc_n_97;
  wire u_pc_n_98;
  wire u_pc_n_99;
  wire [1:0]virtual_key;
  wire [1:0]virtual_seg_OBUF;
  wire [0:0]\virtual_seg_OBUF[6]_inst_i_4 ;
  wire [6:0]virtual_sw;
  wire [9:0]word_address;
  wire [31:0]write_data;
  wire [2:0]NLW_branch_target_carry_CO_UNCONNECTED;
  wire [2:0]NLW_branch_target_carry__0_CO_UNCONNECTED;
  wire [2:0]NLW_branch_target_carry__1_CO_UNCONNECTED;
  wire [2:0]NLW_branch_target_carry__2_CO_UNCONNECTED;
  wire [2:0]NLW_branch_target_carry__3_CO_UNCONNECTED;
  wire [2:0]NLW_branch_target_carry__4_CO_UNCONNECTED;
  wire [2:0]NLW_branch_target_carry__5_CO_UNCONNECTED;
  wire [3:0]NLW_branch_target_carry__6_CO_UNCONNECTED;
  wire [2:0]NLW_next_pc0_carry_CO_UNCONNECTED;
  wire [0:0]NLW_next_pc0_carry_O_UNCONNECTED;
  wire [2:0]NLW_next_pc0_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_next_pc0_carry__1_CO_UNCONNECTED;
  wire [3:3]NLW_next_pc0_carry__1_O_UNCONNECTED;

  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 branch_target_carry
       (.CI(1'b0),
        .CO({branch_target_carry_n_0,NLW_branch_target_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({\pc_reg[3] ,\pc_reg[2] ,\pc_reg[1] ,debug_wb_pc}),
        .O({branch_target_carry_n_4,branch_target_carry_n_5,branch_target_carry_n_6,branch_target_carry_n_7}),
        .S({u_pc_n_237,u_pc_n_238,u_pc_n_239,u_pc_n_240}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 branch_target_carry__0
       (.CI(branch_target_carry_n_0),
        .CO({branch_target_carry__0_n_0,NLW_branch_target_carry__0_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({S[1:0],\pc_reg[5] ,pc_reg}),
        .O({branch_target_carry__0_n_4,branch_target_carry__0_n_5,branch_target_carry__0_n_6,branch_target_carry__0_n_7}),
        .S({u_pc_n_241,u_pc_n_242,u_pc_n_243,u_pc_n_244}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 branch_target_carry__1
       (.CI(branch_target_carry__0_n_0),
        .CO({branch_target_carry__1_n_0,NLW_branch_target_carry__1_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({\pc_reg[11] ,S[2]}),
        .O({branch_target_carry__1_n_4,branch_target_carry__1_n_5,branch_target_carry__1_n_6,branch_target_carry__1_n_7}),
        .S({u_pc_n_245,u_pc_n_246,u_pc_n_247,u_pc_n_248}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 branch_target_carry__2
       (.CI(branch_target_carry__1_n_0),
        .CO({branch_target_carry__2_n_0,NLW_branch_target_carry__2_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({\pc_reg[15] ,\pc_reg[14] ,\pc_reg[13] ,\pc_reg[12] }),
        .O({branch_target_carry__2_n_4,branch_target_carry__2_n_5,branch_target_carry__2_n_6,branch_target_carry__2_n_7}),
        .S({u_pc_n_249,u_pc_n_250,u_pc_n_251,u_pc_n_252}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 branch_target_carry__3
       (.CI(branch_target_carry__2_n_0),
        .CO({branch_target_carry__3_n_0,NLW_branch_target_carry__3_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({\pc_reg[19] ,\pc_reg[18] ,\pc_reg[17] ,\pc_reg[16] }),
        .O({branch_target_carry__3_n_4,branch_target_carry__3_n_5,branch_target_carry__3_n_6,branch_target_carry__3_n_7}),
        .S({u_pc_n_253,u_pc_n_254,u_pc_n_255,u_pc_n_256}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 branch_target_carry__4
       (.CI(branch_target_carry__3_n_0),
        .CO({branch_target_carry__4_n_0,NLW_branch_target_carry__4_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({\pc_reg[23] ,\pc_reg[22] ,\pc_reg[21] ,\pc_reg[20] }),
        .O({branch_target_carry__4_n_4,branch_target_carry__4_n_5,branch_target_carry__4_n_6,branch_target_carry__4_n_7}),
        .S({u_pc_n_257,u_pc_n_258,u_pc_n_259,u_pc_n_260}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 branch_target_carry__5
       (.CI(branch_target_carry__4_n_0),
        .CO({branch_target_carry__5_n_0,NLW_branch_target_carry__5_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({\pc_reg[27] ,\pc_reg[26] ,\pc_reg[25] ,\pc_reg[24] }),
        .O({branch_target_carry__5_n_4,branch_target_carry__5_n_5,branch_target_carry__5_n_6,branch_target_carry__5_n_7}),
        .S({u_pc_n_261,u_pc_n_262,u_pc_n_263,u_pc_n_264}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 branch_target_carry__6
       (.CI(branch_target_carry__5_n_0),
        .CO(NLW_branch_target_carry__6_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,\pc_reg[30] ,\pc_reg[29] ,\pc_reg[28] }),
        .O({branch_target_carry__6_n_4,branch_target_carry__6_n_5,branch_target_carry__6_n_6,branch_target_carry__6_n_7}),
        .S({u_pc_n_233,u_pc_n_234,u_pc_n_235,u_pc_n_236}));
  FDRE #(
    .INIT(1'b0)) 
    fault_latched_reg
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .D(u_pc_n_273),
        .Q(fault_latched),
        .R(1'b0));
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 next_pc0_carry
       (.CI(1'b0),
        .CO({next_pc0_carry_n_0,NLW_next_pc0_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\pc_reg[2] ,1'b0}),
        .O({next_pc0[4:2],NLW_next_pc0_carry_O_UNCONNECTED[0]}),
        .S({pc_reg,\pc_reg[3] ,u_pc_n_4,\pc_reg[1] }));
  CARRY4 next_pc0_carry__0
       (.CI(next_pc0_carry_n_0),
        .CO({next_pc0_carry__0_n_0,NLW_next_pc0_carry__0_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(next_pc0[8:5]),
        .S({S,\pc_reg[5] }));
  CARRY4 next_pc0_carry__1
       (.CI(next_pc0_carry__0_n_0),
        .CO(NLW_next_pc0_carry__1_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_next_pc0_carry__1_O_UNCONNECTED[3],next_pc0[11:9]}),
        .S({1'b0,\pc_reg[11] }));
  rv32_alu u_alu
       (.O({u_alu_n_0,u_alu_n_1,u_alu_n_2,u_alu_n_3}),
        .S({u_pc_n_265,u_pc_n_266,u_pc_n_267,u_pc_n_268}),
        .alu_operation(\u_decoder/alu_operation ),
        .mem_reg_0_255_0_0_i_22({u_pc_n_269,u_pc_n_270,u_pc_n_271,u_pc_n_272}),
        .mem_reg_0_255_0_0_i_29({u_pc_n_336,u_pc_n_337,u_pc_n_338,u_pc_n_339}),
        .\regs[31][16]_i_4 ({u_pc_n_328,u_pc_n_329,u_pc_n_330,u_pc_n_331}),
        .\regs[31][20]_i_4 ({u_pc_n_324,u_pc_n_325,u_pc_n_326,u_pc_n_327}),
        .\regs[31][24]_i_4 ({u_pc_n_320,u_pc_n_321,u_pc_n_322,u_pc_n_323}),
        .\regs[31][28]_i_4 ({u_pc_n_316,u_pc_n_317,u_pc_n_318,u_pc_n_319}),
        .\regs[31][31]_i_27 ({u_pc_n_332,u_pc_n_333,u_pc_n_334,u_pc_n_335}),
        .\regs_reg[1][11] ({u_alu_n_8,u_alu_n_9,u_alu_n_10,u_alu_n_11}),
        .\regs_reg[1][15] ({u_alu_n_12,u_alu_n_13,u_alu_n_14,u_alu_n_15}),
        .\regs_reg[1][19] ({u_alu_n_16,u_alu_n_17,u_alu_n_18,u_alu_n_19}),
        .\regs_reg[1][23] ({u_alu_n_20,u_alu_n_21,u_alu_n_22,u_alu_n_23}),
        .\regs_reg[1][27] ({u_alu_n_24,u_alu_n_25,u_alu_n_26,u_alu_n_27}),
        .\regs_reg[1][30] ({u_alu_n_28,u_alu_n_29,u_alu_n_30,u_alu_n_31}),
        .\regs_reg[1][7] ({u_alu_n_4,u_alu_n_5,u_alu_n_6,u_alu_n_7}),
        .rs1_data(rs1_data));
  rv32_pc u_pc
       (.A(A),
        .ADDRARDADDR(ADDRARDADDR),
        .AR(AR),
        .CLK_50M_IBUF_BUFG(CLK_50M_IBUF_BUFG),
        .D(D),
        .DI(\pc_reg[2] ),
        .DOADO(DOADO),
        .DOPADOP(DOPADOP),
        .E(u_pc_n_35),
        .O({branch_target_carry_n_4,branch_target_carry_n_5,branch_target_carry_n_6,branch_target_carry_n_7}),
        .Q(Q),
        .S({pc_reg,\pc_reg[3] ,u_pc_n_4,\pc_reg[1] }),
        .alu_operation(\u_decoder/alu_operation ),
        .\count_reg[4] (\count_reg[4] ),
        .cpu_rst_reg(cpu_rst_reg),
        .cpu_rst_reg_0(cpu_rst_reg_0),
        .debug_wb_pc(debug_wb_pc),
        .debug_wb_reg(debug_wb_reg),
        .fault_latched(fault_latched),
        .fault_latched_reg(fault_latched_reg_0),
        .fault_latched_reg_0(u_pc_n_273),
        .fault_latched_reg_1(fault_latched_reg_1),
        .i__carry__1_i_2({\regs_reg[28]_3 [10],\regs_reg[28]_3 [4:0]}),
        .i__carry__6_i_14(\regs_reg[31]_0 ),
        .i__carry__6_i_14_0(\regs_reg[30]_1 ),
        .i__carry__6_i_14_1({\regs_reg[29]_2 [31:11],\regs_reg[29]_2 [9:5]}),
        .mem_reg_0_255_0_0_i_17_0(mem_reg_0_255_0_0_i_17),
        .mem_reg_0_255_0_0_i_17_1(mem_reg_0_255_0_0_i_17_0),
        .mem_reg_0_255_0_0_i_32_0(word_address[1]),
        .mem_reg_0_255_0_0_i_9_0({u_alu_n_0,u_alu_n_1,u_alu_n_2,u_alu_n_3}),
        .mem_reg_0_255_17_17_i_2_0({u_alu_n_4,u_alu_n_5,u_alu_n_6,u_alu_n_7}),
        .mem_reg_0_255_30_30_i_1({\regs_reg[3]_12 [30:27],\regs_reg[3]_12 [25:23],\regs_reg[3]_12 [21:18],\regs_reg[3]_12 [16:13],\regs_reg[3]_12 [11:0]}),
        .mem_reg_0_255_30_30_i_1_0({\regs_reg[1]_14 [30:27],\regs_reg[1]_14 [25:23],\regs_reg[1]_14 [21:18],\regs_reg[1]_14 [16:13],\regs_reg[1]_14 [11:0]}),
        .mem_reg_0_255_30_30_i_6_0({\regs_reg[24]_7 [30:27],\regs_reg[24]_7 [25:23],\regs_reg[24]_7 [21:18],\regs_reg[24]_7 [16:13],\regs_reg[24]_7 [11:0]}),
        .mem_reg_0_255_30_30_i_6_1({\regs_reg[7]_8 [30:27],\regs_reg[7]_8 [25:23],\regs_reg[7]_8 [21:18],\regs_reg[7]_8 [16:13],\regs_reg[7]_8 [11:0]}),
        .mem_reg_0_255_31_31_i_1({\regs_reg[27]_4 [31],\regs_reg[27]_4 [26],\regs_reg[27]_4 [22],\regs_reg[27]_4 [17],\regs_reg[27]_4 [12]}),
        .mem_reg_0_255_31_31_i_2_0(\regs_reg[26]_5 ),
        .mem_reg_0_255_31_31_i_2_1(\regs_reg[6]_9 ),
        .mem_reg_0_255_31_31_i_2_2(\regs_reg[5]_10 ),
        .next_pc0(next_pc0),
        .\pc_reg[11]_0 (\pc_reg[11] ),
        .\pc_reg[11]_1 ({u_pc_n_245,u_pc_n_246,u_pc_n_247,u_pc_n_248}),
        .\pc_reg[15]_0 ({\pc_reg[15] ,\pc_reg[14] ,\pc_reg[13] ,\pc_reg[12] }),
        .\pc_reg[15]_1 ({u_pc_n_249,u_pc_n_250,u_pc_n_251,u_pc_n_252}),
        .\pc_reg[16]_0 ({branch_target_carry__2_n_4,branch_target_carry__2_n_5,branch_target_carry__2_n_6,branch_target_carry__2_n_7}),
        .\pc_reg[19]_0 ({\pc_reg[19] ,\pc_reg[18] ,\pc_reg[17] ,\pc_reg[16] }),
        .\pc_reg[19]_1 ({u_pc_n_253,u_pc_n_254,u_pc_n_255,u_pc_n_256}),
        .\pc_reg[20]_0 ({branch_target_carry__3_n_4,branch_target_carry__3_n_5,branch_target_carry__3_n_6,branch_target_carry__3_n_7}),
        .\pc_reg[23]_0 ({\pc_reg[23] ,\pc_reg[22] ,\pc_reg[21] ,\pc_reg[20] }),
        .\pc_reg[23]_1 ({u_pc_n_257,u_pc_n_258,u_pc_n_259,u_pc_n_260}),
        .\pc_reg[24]_0 ({branch_target_carry__4_n_4,branch_target_carry__4_n_5,branch_target_carry__4_n_6,branch_target_carry__4_n_7}),
        .\pc_reg[27]_0 ({\pc_reg[27] ,\pc_reg[26] ,\pc_reg[25] ,\pc_reg[24] }),
        .\pc_reg[27]_1 ({u_pc_n_261,u_pc_n_262,u_pc_n_263,u_pc_n_264}),
        .\pc_reg[28]_0 ({branch_target_carry__5_n_4,branch_target_carry__5_n_5,branch_target_carry__5_n_6,branch_target_carry__5_n_7}),
        .\pc_reg[30]_0 ({\pc_reg[30] ,\pc_reg[29] ,\pc_reg[28] }),
        .\pc_reg[31]_0 (\pc_reg[31] ),
        .\pc_reg[31]_1 ({u_pc_n_233,u_pc_n_234,u_pc_n_235,u_pc_n_236}),
        .\pc_reg[31]_2 ({branch_target_carry__6_n_4,branch_target_carry__6_n_5,branch_target_carry__6_n_6,branch_target_carry__6_n_7}),
        .\pc_reg[3]_0 ({u_pc_n_237,u_pc_n_238,u_pc_n_239,u_pc_n_240}),
        .\pc_reg[7]_0 ({u_pc_n_241,u_pc_n_242,u_pc_n_243,u_pc_n_244}),
        .\pc_reg[8]_0 ({S,\pc_reg[5] }),
        .read_data0(read_data0),
        .read_data1(read_data1),
        .\regs[31][11]_i_3_0 (\regs[31][11]_i_3 ),
        .\regs[31][11]_i_3_1 (\regs[31][11]_i_3_0 ),
        .\regs[31][15]_i_3_0 ({u_alu_n_12,u_alu_n_13,u_alu_n_14,u_alu_n_15}),
        .\regs[31][19]_i_3_0 ({u_alu_n_16,u_alu_n_17,u_alu_n_18,u_alu_n_19}),
        .\regs[31][23]_i_3_0 ({u_alu_n_20,u_alu_n_21,u_alu_n_22,u_alu_n_23}),
        .\regs[31][27]_i_3_0 ({u_alu_n_24,u_alu_n_25,u_alu_n_26,u_alu_n_27}),
        .\regs[31][31]_i_10_0 ({u_alu_n_28,u_alu_n_29,u_alu_n_30,u_alu_n_31}),
        .\regs_reg[1][7] (\regs_reg[1][7] ),
        .\regs_reg[1][9] (\regs_reg[1][9] ),
        .\regs_reg[26][0] (u_pc_n_94),
        .\regs_reg[26][10] (u_pc_n_87),
        .\regs_reg[26][11] (u_pc_n_93),
        .\regs_reg[26][13] (u_pc_n_111),
        .\regs_reg[26][14] (u_pc_n_108),
        .\regs_reg[26][15] (u_pc_n_109),
        .\regs_reg[26][16] (u_pc_n_101),
        .\regs_reg[26][18] (u_pc_n_107),
        .\regs_reg[26][19] (u_pc_n_100),
        .\regs_reg[26][1] (u_pc_n_95),
        .\regs_reg[26][20] (u_pc_n_113),
        .\regs_reg[26][21] (u_pc_n_106),
        .\regs_reg[26][23] (u_pc_n_112),
        .\regs_reg[26][24] (u_pc_n_117),
        .\regs_reg[26][25] (u_pc_n_114),
        .\regs_reg[26][27] (u_pc_n_116),
        .\regs_reg[26][28] (u_pc_n_105),
        .\regs_reg[26][29] (u_pc_n_102),
        .\regs_reg[26][2] (u_pc_n_96),
        .\regs_reg[26][30] (u_pc_n_104),
        .\regs_reg[26][3] (u_pc_n_92),
        .\regs_reg[26][4] (u_pc_n_85),
        .\regs_reg[26][5] (u_pc_n_90),
        .\regs_reg[26][6] (u_pc_n_91),
        .\regs_reg[26][7] (u_pc_n_86),
        .\regs_reg[26][8] (u_pc_n_88),
        .\regs_reg[26][9] (u_pc_n_89),
        .\regs_reg[30][0] (u_pc_n_130),
        .\regs_reg[30][10] (u_pc_n_123),
        .\regs_reg[30][11] (u_pc_n_129),
        .\regs_reg[30][11]_0 (u_pc_n_189),
        .\regs_reg[30][12] (u_pc_n_190),
        .\regs_reg[30][13] (u_pc_n_142),
        .\regs_reg[30][13]_0 (u_pc_n_202),
        .\regs_reg[30][14] (u_pc_n_140),
        .\regs_reg[30][14]_0 (u_pc_n_199),
        .\regs_reg[30][15] (u_pc_n_141),
        .\regs_reg[30][15]_0 (u_pc_n_200),
        .\regs_reg[30][16] (u_pc_n_134),
        .\regs_reg[30][16]_0 (u_pc_n_192),
        .\regs_reg[30][17] (u_pc_n_201),
        .\regs_reg[30][18] (u_pc_n_139),
        .\regs_reg[30][18]_0 (u_pc_n_198),
        .\regs_reg[30][19] (u_pc_n_133),
        .\regs_reg[30][19]_0 (u_pc_n_191),
        .\regs_reg[30][1] (u_pc_n_131),
        .\regs_reg[30][20] (u_pc_n_144),
        .\regs_reg[30][20]_0 (u_pc_n_204),
        .\regs_reg[30][21] (u_pc_n_138),
        .\regs_reg[30][21]_0 (u_pc_n_197),
        .\regs_reg[30][22] (u_pc_n_206),
        .\regs_reg[30][23] (u_pc_n_143),
        .\regs_reg[30][23]_0 (u_pc_n_203),
        .\regs_reg[30][24] (u_pc_n_147),
        .\regs_reg[30][24]_0 (u_pc_n_208),
        .\regs_reg[30][25] (u_pc_n_145),
        .\regs_reg[30][25]_0 (u_pc_n_205),
        .\regs_reg[30][26] (u_pc_n_194),
        .\regs_reg[30][27] (u_pc_n_146),
        .\regs_reg[30][27]_0 (u_pc_n_207),
        .\regs_reg[30][28] (u_pc_n_137),
        .\regs_reg[30][28]_0 (u_pc_n_196),
        .\regs_reg[30][29] (u_pc_n_135),
        .\regs_reg[30][29]_0 (u_pc_n_193),
        .\regs_reg[30][2] (u_pc_n_132),
        .\regs_reg[30][30] (u_pc_n_136),
        .\regs_reg[30][30]_0 (u_pc_n_195),
        .\regs_reg[30][31] (u_pc_n_209),
        .\regs_reg[30][31]_0 ({u_pc_n_316,u_pc_n_317,u_pc_n_318,u_pc_n_319}),
        .\regs_reg[30][3] (u_pc_n_128),
        .\regs_reg[30][4] (u_pc_n_120),
        .\regs_reg[30][5] (u_pc_n_126),
        .\regs_reg[30][5]_0 (u_pc_n_187),
        .\regs_reg[30][6] (u_pc_n_127),
        .\regs_reg[30][6]_0 (u_pc_n_188),
        .\regs_reg[30][7] (u_pc_n_122),
        .\regs_reg[30][7]_0 (u_pc_n_184),
        .\regs_reg[30][8] (u_pc_n_124),
        .\regs_reg[30][8]_0 (u_pc_n_185),
        .\regs_reg[30][9] (u_pc_n_125),
        .\regs_reg[30][9]_0 (u_pc_n_186),
        .\regs_reg[31][11] ({u_alu_n_8,u_alu_n_9,u_alu_n_10,u_alu_n_11}),
        .\regs_reg[31][12] (u_pc_n_97),
        .\regs_reg[31][17] (u_pc_n_110),
        .\regs_reg[31][22] (u_pc_n_115),
        .\regs_reg[31][26] (u_pc_n_103),
        .\regs_reg[31][31] (u_pc_n_118),
        .\regs_reg[31][31]_i_4 (u_pc_n_37),
        .\regs_reg[31][31]_i_4_0 (u_pc_n_38),
        .\regs_reg[31][31]_i_4_1 (u_pc_n_39),
        .\regs_reg[31][31]_i_4_10 (u_pc_n_49),
        .\regs_reg[31][31]_i_4_11 (u_pc_n_50),
        .\regs_reg[31][31]_i_4_12 (u_pc_n_51),
        .\regs_reg[31][31]_i_4_13 (\regs_reg[31][31]_i_4 ),
        .\regs_reg[31][31]_i_4_14 (word_address[9]),
        .\regs_reg[31][31]_i_4_15 (\regs_reg[31][31]_i_4_0 ),
        .\regs_reg[31][31]_i_4_16 (\regs_reg[31][31]_i_4_1 ),
        .\regs_reg[31][31]_i_4_17 (\regs_reg[31][31]_i_4_2 ),
        .\regs_reg[31][31]_i_4_18 (u_pc_n_98),
        .\regs_reg[31][31]_i_4_19 (u_pc_n_99),
        .\regs_reg[31][31]_i_4_2 (u_pc_n_40),
        .\regs_reg[31][31]_i_4_20 (u_pc_n_119),
        .\regs_reg[31][31]_i_4_21 (u_pc_n_121),
        .\regs_reg[31][31]_i_4_22 (u_pc_n_149),
        .\regs_reg[31][31]_i_4_23 (u_pc_n_150),
        .\regs_reg[31][31]_i_4_24 (u_pc_n_177),
        .\regs_reg[31][31]_i_4_25 (u_pc_n_178),
        .\regs_reg[31][31]_i_4_26 (u_pc_n_179),
        .\regs_reg[31][31]_i_4_27 (u_pc_n_180),
        .\regs_reg[31][31]_i_4_28 (u_pc_n_181),
        .\regs_reg[31][31]_i_4_29 (u_pc_n_182),
        .\regs_reg[31][31]_i_4_3 (u_pc_n_41),
        .\regs_reg[31][31]_i_4_30 (u_pc_n_183),
        .\regs_reg[31][31]_i_4_31 (u_pc_n_210),
        .\regs_reg[31][31]_i_4_32 (u_pc_n_211),
        .\regs_reg[31][31]_i_4_33 (u_pc_n_212),
        .\regs_reg[31][31]_i_4_34 (u_pc_n_213),
        .\regs_reg[31][31]_i_4_35 (u_pc_n_214),
        .\regs_reg[31][31]_i_4_36 (u_pc_n_215),
        .\regs_reg[31][31]_i_4_37 (u_pc_n_216),
        .\regs_reg[31][31]_i_4_38 (u_pc_n_217),
        .\regs_reg[31][31]_i_4_39 (u_pc_n_219),
        .\regs_reg[31][31]_i_4_4 (u_pc_n_42),
        .\regs_reg[31][31]_i_4_40 (u_pc_n_220),
        .\regs_reg[31][31]_i_4_41 (u_pc_n_221),
        .\regs_reg[31][31]_i_4_42 (u_pc_n_222),
        .\regs_reg[31][31]_i_4_43 (u_pc_n_223),
        .\regs_reg[31][31]_i_4_44 (u_pc_n_224),
        .\regs_reg[31][31]_i_4_45 ({u_pc_n_265,u_pc_n_266,u_pc_n_267,u_pc_n_268}),
        .\regs_reg[31][31]_i_4_46 ({u_pc_n_269,u_pc_n_270,u_pc_n_271,u_pc_n_272}),
        .\regs_reg[31][31]_i_4_47 ({u_pc_n_320,u_pc_n_321,u_pc_n_322,u_pc_n_323}),
        .\regs_reg[31][31]_i_4_48 ({u_pc_n_324,u_pc_n_325,u_pc_n_326,u_pc_n_327}),
        .\regs_reg[31][31]_i_4_49 ({u_pc_n_328,u_pc_n_329,u_pc_n_330,u_pc_n_331}),
        .\regs_reg[31][31]_i_4_5 (u_pc_n_44),
        .\regs_reg[31][31]_i_4_50 ({u_pc_n_332,u_pc_n_333,u_pc_n_334,u_pc_n_335}),
        .\regs_reg[31][31]_i_4_51 ({u_pc_n_336,u_pc_n_337,u_pc_n_338,u_pc_n_339}),
        .\regs_reg[31][31]_i_4_52 ({branch_target_carry__1_n_4,branch_target_carry__1_n_5,branch_target_carry__1_n_6,branch_target_carry__1_n_7}),
        .\regs_reg[31][31]_i_4_53 ({branch_target_carry__0_n_4,branch_target_carry__0_n_5,branch_target_carry__0_n_6,branch_target_carry__0_n_7}),
        .\regs_reg[31][31]_i_4_6 (u_pc_n_45),
        .\regs_reg[31][31]_i_4_7 (u_pc_n_46),
        .\regs_reg[31][31]_i_4_8 (u_pc_n_47),
        .\regs_reg[31][31]_i_4_9 (u_pc_n_48),
        .\regs_reg[3][0] (u_pc_n_159),
        .\regs_reg[3][10] (u_pc_n_152),
        .\regs_reg[3][11] (u_pc_n_158),
        .\regs_reg[3][13] (u_pc_n_171),
        .\regs_reg[3][14] (u_pc_n_169),
        .\regs_reg[3][15] (u_pc_n_170),
        .\regs_reg[3][16] (u_pc_n_163),
        .\regs_reg[3][18] (u_pc_n_168),
        .\regs_reg[3][19] (u_pc_n_162),
        .\regs_reg[3][1] (u_pc_n_160),
        .\regs_reg[3][20] (u_pc_n_173),
        .\regs_reg[3][21] (u_pc_n_167),
        .\regs_reg[3][23] (u_pc_n_172),
        .\regs_reg[3][24] (u_pc_n_176),
        .\regs_reg[3][25] (u_pc_n_174),
        .\regs_reg[3][27] (u_pc_n_175),
        .\regs_reg[3][28] (u_pc_n_166),
        .\regs_reg[3][29] (u_pc_n_164),
        .\regs_reg[3][2] (u_pc_n_161),
        .\regs_reg[3][30] (u_pc_n_165),
        .\regs_reg[3][3] (u_pc_n_157),
        .\regs_reg[3][4] (u_pc_n_148),
        .\regs_reg[3][5] (u_pc_n_155),
        .\regs_reg[3][6] (u_pc_n_156),
        .\regs_reg[3][7] (u_pc_n_151),
        .\regs_reg[3][8] (u_pc_n_153),
        .\regs_reg[3][9] (u_pc_n_154),
        .rs1_data(rs1_data),
        .rs1_data__0(rs1_data__0),
        .\status_buffer_reg[14][4] (\status_buffer_reg[14][4] ),
        .virtual_key(virtual_key),
        .virtual_seg_OBUF(virtual_seg_OBUF),
        .\virtual_seg_OBUF[6]_inst_i_4 (\virtual_seg_OBUF[6]_inst_i_4 ),
        .virtual_sw(virtual_sw),
        .word_address({word_address[8:2],word_address[0]}),
        .write_data(write_data));
  rv32_regfile u_rf
       (.AR(AR),
        .CLK_50M_IBUF_BUFG(CLK_50M_IBUF_BUFG),
        .D(fault_latched_reg_1),
        .DOADO(DOADO[11:10]),
        .DOPADOP(DOPADOP),
        .E(u_pc_n_45),
        .Q(\regs_reg[30]_1 ),
        .\_inferred__1/i__carry (u_pc_n_222),
        .\_inferred__1/i__carry_0 (u_pc_n_214),
        .\_inferred__1/i__carry_1 (u_pc_n_219),
        .\_inferred__1/i__carry_2 (u_pc_n_215),
        .\_inferred__1/i__carry_3 (u_pc_n_220),
        .\_inferred__1/i__carry_4 (u_pc_n_216),
        .\_inferred__1/i__carry_5 (u_pc_n_221),
        .\_inferred__1/i__carry_6 (u_pc_n_217),
        .\_inferred__1/i__carry__0 (u_pc_n_223),
        .\_inferred__1/i__carry__0_0 (u_pc_n_212),
        .\_inferred__1/i__carry__0_1 (u_pc_n_184),
        .\_inferred__1/i__carry__0_2 (u_pc_n_187),
        .\_inferred__1/i__carry__0_3 (u_pc_n_188),
        .\_inferred__1/i__carry__1 (u_pc_n_224),
        .\_inferred__1/i__carry__1_0 (u_pc_n_213),
        .\_inferred__1/i__carry__1_1 (u_pc_n_185),
        .\_inferred__1/i__carry__1_2 (u_pc_n_186),
        .\_inferred__1/i__carry__1_3 (u_pc_n_189),
        .\_inferred__1/i__carry__2 (u_pc_n_190),
        .\_inferred__1/i__carry__2_0 (u_pc_n_199),
        .\_inferred__1/i__carry__2_1 (u_pc_n_200),
        .\_inferred__1/i__carry__2_2 (u_pc_n_202),
        .\_inferred__1/i__carry__3 (u_pc_n_191),
        .\_inferred__1/i__carry__3_0 (u_pc_n_192),
        .\_inferred__1/i__carry__3_1 (u_pc_n_198),
        .\_inferred__1/i__carry__3_2 (u_pc_n_201),
        .\_inferred__1/i__carry__4 (u_pc_n_197),
        .\_inferred__1/i__carry__4_0 (u_pc_n_203),
        .\_inferred__1/i__carry__4_1 (u_pc_n_204),
        .\_inferred__1/i__carry__4_2 (u_pc_n_206),
        .\_inferred__1/i__carry__5 (u_pc_n_194),
        .\_inferred__1/i__carry__5_0 (u_pc_n_205),
        .\_inferred__1/i__carry__5_1 (u_pc_n_207),
        .\_inferred__1/i__carry__5_2 (u_pc_n_208),
        .\_inferred__1/i__carry__6 (u_pc_n_193),
        .\_inferred__1/i__carry__6_0 (u_pc_n_195),
        .\_inferred__1/i__carry__6_1 (u_pc_n_196),
        .i__carry__6_i_14_0(\regs_reg[31][31]_i_4_2 ),
        .i__carry__6_i_14_1(u_pc_n_211),
        .i__carry__6_i_14_2(u_pc_n_182),
        .mem_reg_0_255_0_0(u_pc_n_94),
        .mem_reg_0_255_0_0_0(u_pc_n_130),
        .mem_reg_0_255_0_0_1(u_pc_n_159),
        .mem_reg_0_255_10_10(u_pc_n_87),
        .mem_reg_0_255_10_10_0(u_pc_n_123),
        .mem_reg_0_255_10_10_1(u_pc_n_152),
        .mem_reg_0_255_11_11(u_pc_n_93),
        .mem_reg_0_255_11_11_0(u_pc_n_129),
        .mem_reg_0_255_11_11_1(u_pc_n_158),
        .mem_reg_0_255_12_12(u_pc_n_97),
        .mem_reg_0_255_13_13(u_pc_n_111),
        .mem_reg_0_255_13_13_0(u_pc_n_142),
        .mem_reg_0_255_13_13_1(u_pc_n_171),
        .mem_reg_0_255_14_14(u_pc_n_108),
        .mem_reg_0_255_14_14_0(u_pc_n_140),
        .mem_reg_0_255_14_14_1(u_pc_n_169),
        .mem_reg_0_255_15_15(u_pc_n_109),
        .mem_reg_0_255_15_15_0(u_pc_n_141),
        .mem_reg_0_255_15_15_1(u_pc_n_170),
        .mem_reg_0_255_16_16(u_pc_n_101),
        .mem_reg_0_255_16_16_0(u_pc_n_134),
        .mem_reg_0_255_16_16_1(u_pc_n_163),
        .mem_reg_0_255_17_17(u_pc_n_110),
        .mem_reg_0_255_18_18(u_pc_n_107),
        .mem_reg_0_255_18_18_0(u_pc_n_139),
        .mem_reg_0_255_18_18_1(u_pc_n_168),
        .mem_reg_0_255_19_19(u_pc_n_100),
        .mem_reg_0_255_19_19_0(u_pc_n_133),
        .mem_reg_0_255_19_19_1(u_pc_n_162),
        .mem_reg_0_255_1_1(u_pc_n_95),
        .mem_reg_0_255_1_1_0(u_pc_n_131),
        .mem_reg_0_255_1_1_1(u_pc_n_160),
        .mem_reg_0_255_20_20(u_pc_n_113),
        .mem_reg_0_255_20_20_0(u_pc_n_144),
        .mem_reg_0_255_20_20_1(u_pc_n_173),
        .mem_reg_0_255_21_21(u_pc_n_106),
        .mem_reg_0_255_21_21_0(u_pc_n_138),
        .mem_reg_0_255_21_21_1(u_pc_n_167),
        .mem_reg_0_255_22_22(u_pc_n_115),
        .mem_reg_0_255_23_23(u_pc_n_112),
        .mem_reg_0_255_23_23_0(u_pc_n_143),
        .mem_reg_0_255_23_23_1(u_pc_n_172),
        .mem_reg_0_255_24_24(u_pc_n_117),
        .mem_reg_0_255_24_24_0(u_pc_n_147),
        .mem_reg_0_255_24_24_1(u_pc_n_176),
        .mem_reg_0_255_24_24_i_1_0(u_pc_n_99),
        .mem_reg_0_255_24_24_i_1_1(u_pc_n_98),
        .mem_reg_0_255_25_25(u_pc_n_114),
        .mem_reg_0_255_25_25_0(u_pc_n_145),
        .mem_reg_0_255_25_25_1(u_pc_n_174),
        .mem_reg_0_255_26_26(u_pc_n_103),
        .mem_reg_0_255_27_27(u_pc_n_116),
        .mem_reg_0_255_27_27_0(u_pc_n_146),
        .mem_reg_0_255_27_27_1(u_pc_n_175),
        .mem_reg_0_255_28_28(u_pc_n_105),
        .mem_reg_0_255_28_28_0(u_pc_n_137),
        .mem_reg_0_255_28_28_1(u_pc_n_166),
        .mem_reg_0_255_29_29(u_pc_n_102),
        .mem_reg_0_255_29_29_0(u_pc_n_135),
        .mem_reg_0_255_29_29_1(u_pc_n_164),
        .mem_reg_0_255_2_2(u_pc_n_96),
        .mem_reg_0_255_2_2_0(u_pc_n_132),
        .mem_reg_0_255_2_2_1(u_pc_n_161),
        .mem_reg_0_255_30_30(u_pc_n_104),
        .mem_reg_0_255_30_30_0(u_pc_n_136),
        .mem_reg_0_255_30_30_1(u_pc_n_165),
        .mem_reg_0_255_31_31(u_pc_n_121),
        .mem_reg_0_255_31_31_0(u_pc_n_118),
        .mem_reg_0_255_31_31_i_1_0(u_pc_n_177),
        .mem_reg_0_255_31_31_i_1_1(u_pc_n_119),
        .mem_reg_0_255_31_31_i_1_2(u_pc_n_150),
        .mem_reg_0_255_31_31_i_1_3(u_pc_n_149),
        .mem_reg_0_255_31_31_i_3_0(u_pc_n_178),
        .mem_reg_0_255_31_31_i_3_1(u_pc_n_179),
        .mem_reg_0_255_31_31_i_3_2(u_pc_n_180),
        .mem_reg_0_255_31_31_i_3_3(u_pc_n_181),
        .mem_reg_0_255_3_3(u_pc_n_92),
        .mem_reg_0_255_3_3_0(u_pc_n_128),
        .mem_reg_0_255_3_3_1(u_pc_n_157),
        .mem_reg_0_255_4_4(u_pc_n_85),
        .mem_reg_0_255_4_4_0(u_pc_n_120),
        .mem_reg_0_255_4_4_1(u_pc_n_148),
        .mem_reg_0_255_5_5(u_pc_n_90),
        .mem_reg_0_255_5_5_0(u_pc_n_126),
        .mem_reg_0_255_5_5_1(u_pc_n_155),
        .mem_reg_0_255_6_6(u_pc_n_91),
        .mem_reg_0_255_6_6_0(u_pc_n_127),
        .mem_reg_0_255_6_6_1(u_pc_n_156),
        .mem_reg_0_255_7_7(u_pc_n_86),
        .mem_reg_0_255_7_7_0(u_pc_n_122),
        .mem_reg_0_255_7_7_1(u_pc_n_151),
        .mem_reg_0_255_8_8(u_pc_n_88),
        .mem_reg_0_255_8_8_0(u_pc_n_124),
        .mem_reg_0_255_8_8_1(u_pc_n_153),
        .mem_reg_0_255_9_9(u_pc_n_89),
        .mem_reg_0_255_9_9_0(u_pc_n_125),
        .mem_reg_0_255_9_9_1(u_pc_n_154),
        .read_data1(read_data1),
        .\regs[31][31]_i_30 (u_pc_n_183),
        .\regs[31][31]_i_30_0 (u_pc_n_210),
        .\regs[31][31]_i_30_1 (u_pc_n_209),
        .\regs_reg[1][30]_0 ({\regs_reg[1]_14 [30:27],\regs_reg[1]_14 [25:23],\regs_reg[1]_14 [21:18],\regs_reg[1]_14 [16:13],\regs_reg[1]_14 [11:0]}),
        .\regs_reg[1][31]_0 (u_pc_n_42),
        .\regs_reg[24][30]_0 ({\regs_reg[24]_7 [30:27],\regs_reg[24]_7 [25:23],\regs_reg[24]_7 [21:18],\regs_reg[24]_7 [16:13],\regs_reg[24]_7 [11:0]}),
        .\regs_reg[24][31]_0 (u_pc_n_35),
        .\regs_reg[25][31]_0 (u_pc_n_41),
        .\regs_reg[26][31]_0 (\regs_reg[26]_5 ),
        .\regs_reg[26][31]_1 (u_pc_n_39),
        .\regs_reg[27][31]_0 ({\regs_reg[27]_4 [31],\regs_reg[27]_4 [26],\regs_reg[27]_4 [22],\regs_reg[27]_4 [17],\regs_reg[27]_4 [12]}),
        .\regs_reg[27][31]_1 (u_pc_n_37),
        .\regs_reg[28][10]_0 ({\regs_reg[28]_3 [10],\regs_reg[28]_3 [4:0]}),
        .\regs_reg[28][31]_0 (u_pc_n_44),
        .\regs_reg[29][31]_0 ({\regs_reg[29]_2 [31:11],\regs_reg[29]_2 [9:5]}),
        .\regs_reg[29][31]_1 (u_pc_n_49),
        .\regs_reg[2][31]_0 (u_pc_n_40),
        .\regs_reg[30][31]_0 (u_pc_n_47),
        .\regs_reg[31][31]_0 (\regs_reg[31]_0 ),
        .\regs_reg[3][30]_0 ({\regs_reg[3]_12 [30:27],\regs_reg[3]_12 [25:23],\regs_reg[3]_12 [21:18],\regs_reg[3]_12 [16:13],\regs_reg[3]_12 [11:0]}),
        .\regs_reg[3][31]_0 (u_pc_n_38),
        .\regs_reg[4][31]_0 (u_pc_n_51),
        .\regs_reg[5][31]_0 (\regs_reg[5]_10 ),
        .\regs_reg[5][31]_1 (u_pc_n_50),
        .\regs_reg[6][31]_0 (\regs_reg[6]_9 ),
        .\regs_reg[6][31]_1 (u_pc_n_48),
        .\regs_reg[7][30]_0 ({\regs_reg[7]_8 [30:27],\regs_reg[7]_8 [25:23],\regs_reg[7]_8 [21:18],\regs_reg[7]_8 [16:13],\regs_reg[7]_8 [11:0]}),
        .\regs_reg[7][31]_0 (u_pc_n_46),
        .rs1_data(rs1_data),
        .rs1_data__0(rs1_data__0),
        .write_data(write_data));
endmodule

module rv32_alu
   (O,
    \regs_reg[1][7] ,
    \regs_reg[1][11] ,
    \regs_reg[1][15] ,
    \regs_reg[1][19] ,
    \regs_reg[1][23] ,
    \regs_reg[1][27] ,
    \regs_reg[1][30] ,
    rs1_data,
    alu_operation,
    S,
    mem_reg_0_255_0_0_i_29,
    mem_reg_0_255_0_0_i_22,
    \regs[31][31]_i_27 ,
    \regs[31][16]_i_4 ,
    \regs[31][20]_i_4 ,
    \regs[31][24]_i_4 ,
    \regs[31][28]_i_4 );
  output [3:0]O;
  output [3:0]\regs_reg[1][7] ;
  output [3:0]\regs_reg[1][11] ;
  output [3:0]\regs_reg[1][15] ;
  output [3:0]\regs_reg[1][19] ;
  output [3:0]\regs_reg[1][23] ;
  output [3:0]\regs_reg[1][27] ;
  output [3:0]\regs_reg[1][30] ;
  input [30:0]rs1_data;
  input [0:0]alu_operation;
  input [3:0]S;
  input [3:0]mem_reg_0_255_0_0_i_29;
  input [3:0]mem_reg_0_255_0_0_i_22;
  input [3:0]\regs[31][31]_i_27 ;
  input [3:0]\regs[31][16]_i_4 ;
  input [3:0]\regs[31][20]_i_4 ;
  input [3:0]\regs[31][24]_i_4 ;
  input [3:0]\regs[31][28]_i_4 ;

  wire [3:0]O;
  wire [3:0]S;
  wire \_inferred__1/i__carry__0_n_0 ;
  wire \_inferred__1/i__carry__1_n_0 ;
  wire \_inferred__1/i__carry__2_n_0 ;
  wire \_inferred__1/i__carry__3_n_0 ;
  wire \_inferred__1/i__carry__4_n_0 ;
  wire \_inferred__1/i__carry__5_n_0 ;
  wire \_inferred__1/i__carry_n_0 ;
  wire [0:0]alu_operation;
  wire [3:0]mem_reg_0_255_0_0_i_22;
  wire [3:0]mem_reg_0_255_0_0_i_29;
  wire [3:0]\regs[31][16]_i_4 ;
  wire [3:0]\regs[31][20]_i_4 ;
  wire [3:0]\regs[31][24]_i_4 ;
  wire [3:0]\regs[31][28]_i_4 ;
  wire [3:0]\regs[31][31]_i_27 ;
  wire [3:0]\regs_reg[1][11] ;
  wire [3:0]\regs_reg[1][15] ;
  wire [3:0]\regs_reg[1][19] ;
  wire [3:0]\regs_reg[1][23] ;
  wire [3:0]\regs_reg[1][27] ;
  wire [3:0]\regs_reg[1][30] ;
  wire [3:0]\regs_reg[1][7] ;
  wire [30:0]rs1_data;
  wire [2:0]\NLW__inferred__1/i__carry_CO_UNCONNECTED ;
  wire [2:0]\NLW__inferred__1/i__carry__0_CO_UNCONNECTED ;
  wire [2:0]\NLW__inferred__1/i__carry__1_CO_UNCONNECTED ;
  wire [2:0]\NLW__inferred__1/i__carry__2_CO_UNCONNECTED ;
  wire [2:0]\NLW__inferred__1/i__carry__3_CO_UNCONNECTED ;
  wire [2:0]\NLW__inferred__1/i__carry__4_CO_UNCONNECTED ;
  wire [2:0]\NLW__inferred__1/i__carry__5_CO_UNCONNECTED ;
  wire [3:0]\NLW__inferred__1/i__carry__6_CO_UNCONNECTED ;

  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \_inferred__1/i__carry 
       (.CI(1'b0),
        .CO({\_inferred__1/i__carry_n_0 ,\NLW__inferred__1/i__carry_CO_UNCONNECTED [2:0]}),
        .CYINIT(rs1_data[0]),
        .DI({rs1_data[3:1],alu_operation}),
        .O(O),
        .S(S));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \_inferred__1/i__carry__0 
       (.CI(\_inferred__1/i__carry_n_0 ),
        .CO({\_inferred__1/i__carry__0_n_0 ,\NLW__inferred__1/i__carry__0_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(rs1_data[7:4]),
        .O(\regs_reg[1][7] ),
        .S(mem_reg_0_255_0_0_i_29));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \_inferred__1/i__carry__1 
       (.CI(\_inferred__1/i__carry__0_n_0 ),
        .CO({\_inferred__1/i__carry__1_n_0 ,\NLW__inferred__1/i__carry__1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(rs1_data[11:8]),
        .O(\regs_reg[1][11] ),
        .S(mem_reg_0_255_0_0_i_22));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \_inferred__1/i__carry__2 
       (.CI(\_inferred__1/i__carry__1_n_0 ),
        .CO({\_inferred__1/i__carry__2_n_0 ,\NLW__inferred__1/i__carry__2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(rs1_data[15:12]),
        .O(\regs_reg[1][15] ),
        .S(\regs[31][31]_i_27 ));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \_inferred__1/i__carry__3 
       (.CI(\_inferred__1/i__carry__2_n_0 ),
        .CO({\_inferred__1/i__carry__3_n_0 ,\NLW__inferred__1/i__carry__3_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(rs1_data[19:16]),
        .O(\regs_reg[1][19] ),
        .S(\regs[31][16]_i_4 ));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \_inferred__1/i__carry__4 
       (.CI(\_inferred__1/i__carry__3_n_0 ),
        .CO({\_inferred__1/i__carry__4_n_0 ,\NLW__inferred__1/i__carry__4_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(rs1_data[23:20]),
        .O(\regs_reg[1][23] ),
        .S(\regs[31][20]_i_4 ));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \_inferred__1/i__carry__5 
       (.CI(\_inferred__1/i__carry__4_n_0 ),
        .CO({\_inferred__1/i__carry__5_n_0 ,\NLW__inferred__1/i__carry__5_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(rs1_data[27:24]),
        .O(\regs_reg[1][27] ),
        .S(\regs[31][24]_i_4 ));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-8 {cell *THIS*}}" *) 
  CARRY4 \_inferred__1/i__carry__6 
       (.CI(\_inferred__1/i__carry__5_n_0 ),
        .CO(\NLW__inferred__1/i__carry__6_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,rs1_data[30:28]}),
        .O(\regs_reg[1][30] ),
        .S(\regs[31][28]_i_4 ));
endmodule

module rv32_dmem
   (read_data0,
    CLK_50M_IBUF_BUFG,
    write_data,
    \regs[31][31]_i_9_0 ,
    A,
    \regs[31][31]_i_9_1 ,
    \regs[31][31]_i_9_2 ,
    \regs[31][31]_i_9_3 ,
    \regs[31][7]_i_2_0 ,
    \regs[31][10]_i_2_0 ,
    word_address);
  output [31:0]read_data0;
  input CLK_50M_IBUF_BUFG;
  input [31:0]write_data;
  input \regs[31][31]_i_9_0 ;
  input [7:0]A;
  input \regs[31][31]_i_9_1 ;
  input \regs[31][31]_i_9_2 ;
  input \regs[31][31]_i_9_3 ;
  input [0:0]\regs[31][7]_i_2_0 ;
  input [6:0]\regs[31][10]_i_2_0 ;
  input [8:0]word_address;

  wire [7:0]A;
  wire CLK_50M_IBUF_BUFG;
  wire mem_reg_0_255_0_0_n_0;
  wire mem_reg_0_255_10_10_n_0;
  wire mem_reg_0_255_11_11_n_0;
  wire mem_reg_0_255_12_12_n_0;
  wire mem_reg_0_255_13_13_n_0;
  wire mem_reg_0_255_14_14_n_0;
  wire mem_reg_0_255_15_15_n_0;
  wire mem_reg_0_255_16_16_n_0;
  wire mem_reg_0_255_17_17_n_0;
  wire mem_reg_0_255_18_18_n_0;
  wire mem_reg_0_255_19_19_n_0;
  wire mem_reg_0_255_1_1_n_0;
  wire mem_reg_0_255_20_20_n_0;
  wire mem_reg_0_255_21_21_n_0;
  wire mem_reg_0_255_22_22_n_0;
  wire mem_reg_0_255_23_23_n_0;
  wire mem_reg_0_255_24_24_n_0;
  wire mem_reg_0_255_25_25_n_0;
  wire mem_reg_0_255_26_26_n_0;
  wire mem_reg_0_255_27_27_n_0;
  wire mem_reg_0_255_28_28_n_0;
  wire mem_reg_0_255_29_29_n_0;
  wire mem_reg_0_255_2_2_n_0;
  wire mem_reg_0_255_30_30_n_0;
  wire mem_reg_0_255_31_31_n_0;
  wire mem_reg_0_255_3_3_n_0;
  wire mem_reg_0_255_4_4_n_0;
  wire mem_reg_0_255_5_5_n_0;
  wire mem_reg_0_255_6_6_n_0;
  wire mem_reg_0_255_7_7_n_0;
  wire mem_reg_0_255_8_8_n_0;
  wire mem_reg_0_255_9_9_n_0;
  wire mem_reg_256_511_0_0_n_0;
  wire mem_reg_256_511_10_10_n_0;
  wire mem_reg_256_511_11_11_n_0;
  wire mem_reg_256_511_12_12_n_0;
  wire mem_reg_256_511_13_13_n_0;
  wire mem_reg_256_511_14_14_n_0;
  wire mem_reg_256_511_15_15_n_0;
  wire mem_reg_256_511_16_16_n_0;
  wire mem_reg_256_511_17_17_n_0;
  wire mem_reg_256_511_18_18_n_0;
  wire mem_reg_256_511_19_19_n_0;
  wire mem_reg_256_511_1_1_n_0;
  wire mem_reg_256_511_20_20_n_0;
  wire mem_reg_256_511_21_21_n_0;
  wire mem_reg_256_511_22_22_n_0;
  wire mem_reg_256_511_23_23_n_0;
  wire mem_reg_256_511_24_24_n_0;
  wire mem_reg_256_511_25_25_n_0;
  wire mem_reg_256_511_26_26_n_0;
  wire mem_reg_256_511_27_27_n_0;
  wire mem_reg_256_511_28_28_n_0;
  wire mem_reg_256_511_29_29_n_0;
  wire mem_reg_256_511_2_2_n_0;
  wire mem_reg_256_511_30_30_n_0;
  wire mem_reg_256_511_31_31_n_0;
  wire mem_reg_256_511_3_3_n_0;
  wire mem_reg_256_511_4_4_n_0;
  wire mem_reg_256_511_5_5_n_0;
  wire mem_reg_256_511_6_6_n_0;
  wire mem_reg_256_511_7_7_n_0;
  wire mem_reg_256_511_8_8_n_0;
  wire mem_reg_256_511_9_9_n_0;
  wire mem_reg_512_767_0_0_n_0;
  wire mem_reg_512_767_10_10_n_0;
  wire mem_reg_512_767_11_11_n_0;
  wire mem_reg_512_767_12_12_n_0;
  wire mem_reg_512_767_13_13_n_0;
  wire mem_reg_512_767_14_14_n_0;
  wire mem_reg_512_767_15_15_n_0;
  wire mem_reg_512_767_16_16_n_0;
  wire mem_reg_512_767_17_17_n_0;
  wire mem_reg_512_767_18_18_n_0;
  wire mem_reg_512_767_19_19_n_0;
  wire mem_reg_512_767_1_1_n_0;
  wire mem_reg_512_767_20_20_n_0;
  wire mem_reg_512_767_21_21_n_0;
  wire mem_reg_512_767_22_22_n_0;
  wire mem_reg_512_767_23_23_n_0;
  wire mem_reg_512_767_24_24_n_0;
  wire mem_reg_512_767_25_25_n_0;
  wire mem_reg_512_767_26_26_n_0;
  wire mem_reg_512_767_27_27_n_0;
  wire mem_reg_512_767_28_28_n_0;
  wire mem_reg_512_767_29_29_n_0;
  wire mem_reg_512_767_2_2_n_0;
  wire mem_reg_512_767_30_30_n_0;
  wire mem_reg_512_767_31_31_n_0;
  wire mem_reg_512_767_3_3_n_0;
  wire mem_reg_512_767_4_4_n_0;
  wire mem_reg_512_767_5_5_n_0;
  wire mem_reg_512_767_6_6_n_0;
  wire mem_reg_512_767_7_7_n_0;
  wire mem_reg_512_767_8_8_n_0;
  wire mem_reg_512_767_9_9_n_0;
  wire mem_reg_768_1023_0_0_n_0;
  wire mem_reg_768_1023_10_10_n_0;
  wire mem_reg_768_1023_11_11_n_0;
  wire mem_reg_768_1023_12_12_n_0;
  wire mem_reg_768_1023_13_13_n_0;
  wire mem_reg_768_1023_14_14_n_0;
  wire mem_reg_768_1023_15_15_n_0;
  wire mem_reg_768_1023_16_16_n_0;
  wire mem_reg_768_1023_17_17_n_0;
  wire mem_reg_768_1023_18_18_n_0;
  wire mem_reg_768_1023_19_19_n_0;
  wire mem_reg_768_1023_1_1_n_0;
  wire mem_reg_768_1023_20_20_n_0;
  wire mem_reg_768_1023_21_21_n_0;
  wire mem_reg_768_1023_22_22_n_0;
  wire mem_reg_768_1023_23_23_n_0;
  wire mem_reg_768_1023_24_24_n_0;
  wire mem_reg_768_1023_25_25_n_0;
  wire mem_reg_768_1023_26_26_n_0;
  wire mem_reg_768_1023_27_27_n_0;
  wire mem_reg_768_1023_28_28_n_0;
  wire mem_reg_768_1023_29_29_n_0;
  wire mem_reg_768_1023_2_2_n_0;
  wire mem_reg_768_1023_30_30_n_0;
  wire mem_reg_768_1023_31_31_n_0;
  wire mem_reg_768_1023_3_3_n_0;
  wire mem_reg_768_1023_4_4_n_0;
  wire mem_reg_768_1023_5_5_n_0;
  wire mem_reg_768_1023_6_6_n_0;
  wire mem_reg_768_1023_7_7_n_0;
  wire mem_reg_768_1023_8_8_n_0;
  wire mem_reg_768_1023_9_9_n_0;
  wire [31:0]read_data0;
  wire [6:0]\regs[31][10]_i_2_0 ;
  wire \regs[31][31]_i_9_0 ;
  wire \regs[31][31]_i_9_1 ;
  wire \regs[31][31]_i_9_2 ;
  wire \regs[31][31]_i_9_3 ;
  wire [0:0]\regs[31][7]_i_2_0 ;
  wire [8:0]word_address;
  wire [31:0]write_data;

  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000001" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "0" *) 
  RAM256X1S_UNIQ_BASE_ mem_reg_0_255_0_0
       (.A(A),
        .D(write_data[0]),
        .O(mem_reg_0_255_0_0_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "10" *) 
  (* ram_slice_end = "10" *) 
  RAM256X1S_HD1 mem_reg_0_255_10_10
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[10]),
        .O(mem_reg_0_255_10_10_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "11" *) 
  (* ram_slice_end = "11" *) 
  RAM256X1S_HD2 mem_reg_0_255_11_11
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[11]),
        .O(mem_reg_0_255_11_11_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "12" *) 
  (* ram_slice_end = "12" *) 
  RAM256X1S_HD3 mem_reg_0_255_12_12
       (.A({\regs[31][10]_i_2_0 [6:5],A[5],\regs[31][10]_i_2_0 [3:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[12]),
        .O(mem_reg_0_255_12_12_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "13" *) 
  (* ram_slice_end = "13" *) 
  RAM256X1S_HD4 mem_reg_0_255_13_13
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[13]),
        .O(mem_reg_0_255_13_13_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "14" *) 
  (* ram_slice_end = "14" *) 
  RAM256X1S_HD5 mem_reg_0_255_14_14
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[14]),
        .O(mem_reg_0_255_14_14_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "15" *) 
  (* ram_slice_end = "15" *) 
  RAM256X1S_HD6 mem_reg_0_255_15_15
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[15]),
        .O(mem_reg_0_255_15_15_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "16" *) 
  (* ram_slice_end = "16" *) 
  RAM256X1S_HD7 mem_reg_0_255_16_16
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[16]),
        .O(mem_reg_0_255_16_16_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "17" *) 
  (* ram_slice_end = "17" *) 
  RAM256X1S_HD8 mem_reg_0_255_17_17
       (.A({\regs[31][10]_i_2_0 [6:5],word_address[4],\regs[31][10]_i_2_0 [3:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[17]),
        .O(mem_reg_0_255_17_17_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "18" *) 
  (* ram_slice_end = "18" *) 
  RAM256X1S_HD9 mem_reg_0_255_18_18
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[18]),
        .O(mem_reg_0_255_18_18_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "19" *) 
  (* ram_slice_end = "19" *) 
  RAM256X1S_HD10 mem_reg_0_255_19_19
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[19]),
        .O(mem_reg_0_255_19_19_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000001" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "1" *) 
  (* ram_slice_end = "1" *) 
  RAM256X1S_HD11 mem_reg_0_255_1_1
       (.A(A),
        .D(write_data[1]),
        .O(mem_reg_0_255_1_1_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "20" *) 
  (* ram_slice_end = "20" *) 
  RAM256X1S_HD12 mem_reg_0_255_20_20
       (.A({\regs[31][10]_i_2_0 [6:5],\regs[31][7]_i_2_0 ,\regs[31][10]_i_2_0 [3:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[20]),
        .O(mem_reg_0_255_20_20_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "21" *) 
  (* ram_slice_end = "21" *) 
  RAM256X1S_HD13 mem_reg_0_255_21_21
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[21]),
        .O(mem_reg_0_255_21_21_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "22" *) 
  (* ram_slice_end = "22" *) 
  RAM256X1S_HD14 mem_reg_0_255_22_22
       (.A({word_address[6:5],A[5],word_address[3:1],A[1],word_address[0]}),
        .D(write_data[22]),
        .O(mem_reg_0_255_22_22_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "23" *) 
  (* ram_slice_end = "23" *) 
  RAM256X1S_HD15 mem_reg_0_255_23_23
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[23]),
        .O(mem_reg_0_255_23_23_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "24" *) 
  (* ram_slice_end = "24" *) 
  RAM256X1S_HD16 mem_reg_0_255_24_24
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[24]),
        .O(mem_reg_0_255_24_24_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "25" *) 
  (* ram_slice_end = "25" *) 
  RAM256X1S_HD17 mem_reg_0_255_25_25
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[25]),
        .O(mem_reg_0_255_25_25_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "26" *) 
  (* ram_slice_end = "26" *) 
  RAM256X1S_HD18 mem_reg_0_255_26_26
       (.A({word_address[6:1],A[1],word_address[0]}),
        .D(write_data[26]),
        .O(mem_reg_0_255_26_26_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "27" *) 
  (* ram_slice_end = "27" *) 
  RAM256X1S_HD19 mem_reg_0_255_27_27
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[27]),
        .O(mem_reg_0_255_27_27_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "28" *) 
  (* ram_slice_end = "28" *) 
  RAM256X1S_HD20 mem_reg_0_255_28_28
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[28]),
        .O(mem_reg_0_255_28_28_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "29" *) 
  (* ram_slice_end = "29" *) 
  RAM256X1S_HD21 mem_reg_0_255_29_29
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[29]),
        .O(mem_reg_0_255_29_29_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000003" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "2" *) 
  (* ram_slice_end = "2" *) 
  RAM256X1S_HD22 mem_reg_0_255_2_2
       (.A(A),
        .D(write_data[2]),
        .O(mem_reg_0_255_2_2_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "30" *) 
  (* ram_slice_end = "30" *) 
  RAM256X1S_HD23 mem_reg_0_255_30_30
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[30]),
        .O(mem_reg_0_255_30_30_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "31" *) 
  (* ram_slice_end = "31" *) 
  RAM256X1S_HD24 mem_reg_0_255_31_31
       (.A({word_address[6:5],A[5],word_address[3:1],A[1],word_address[0]}),
        .D(write_data[31]),
        .O(mem_reg_0_255_31_31_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000001" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "3" *) 
  RAM256X1S_HD25 mem_reg_0_255_3_3
       (.A(A),
        .D(write_data[3]),
        .O(mem_reg_0_255_3_3_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "4" *) 
  (* ram_slice_end = "4" *) 
  RAM256X1S_HD26 mem_reg_0_255_4_4
       (.A(A),
        .D(write_data[4]),
        .O(mem_reg_0_255_4_4_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "5" *) 
  (* ram_slice_end = "5" *) 
  RAM256X1S_HD27 mem_reg_0_255_5_5
       (.A(A),
        .D(write_data[5]),
        .O(mem_reg_0_255_5_5_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "6" *) 
  RAM256X1S_HD28 mem_reg_0_255_6_6
       (.A(A),
        .D(write_data[6]),
        .O(mem_reg_0_255_6_6_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "7" *) 
  (* ram_slice_end = "7" *) 
  RAM256X1S_HD29 mem_reg_0_255_7_7
       (.A({A[7:6],\regs[31][7]_i_2_0 ,A[4:0]}),
        .D(write_data[7]),
        .O(mem_reg_0_255_7_7_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "8" *) 
  (* ram_slice_end = "8" *) 
  RAM256X1S_HD30 mem_reg_0_255_8_8
       (.A({A[7:6],\regs[31][10]_i_2_0 [4],A[4:0]}),
        .D(write_data[8]),
        .O(mem_reg_0_255_8_8_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "255" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "9" *) 
  (* ram_slice_end = "9" *) 
  RAM256X1S_HD31 mem_reg_0_255_9_9
       (.A({A[7:6],\regs[31][10]_i_2_0 [4],A[4:0]}),
        .D(write_data[9]),
        .O(mem_reg_0_255_9_9_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_0 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "0" *) 
  RAM256X1S_HD32 mem_reg_256_511_0_0
       (.A(A),
        .D(write_data[0]),
        .O(mem_reg_256_511_0_0_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "10" *) 
  (* ram_slice_end = "10" *) 
  RAM256X1S_HD33 mem_reg_256_511_10_10
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[10]),
        .O(mem_reg_256_511_10_10_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "11" *) 
  (* ram_slice_end = "11" *) 
  RAM256X1S_HD34 mem_reg_256_511_11_11
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[11]),
        .O(mem_reg_256_511_11_11_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "12" *) 
  (* ram_slice_end = "12" *) 
  RAM256X1S_HD35 mem_reg_256_511_12_12
       (.A({\regs[31][10]_i_2_0 [6:5],A[5],\regs[31][10]_i_2_0 [3:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[12]),
        .O(mem_reg_256_511_12_12_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "13" *) 
  (* ram_slice_end = "13" *) 
  RAM256X1S_HD36 mem_reg_256_511_13_13
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[13]),
        .O(mem_reg_256_511_13_13_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "14" *) 
  (* ram_slice_end = "14" *) 
  RAM256X1S_HD37 mem_reg_256_511_14_14
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[14]),
        .O(mem_reg_256_511_14_14_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "15" *) 
  (* ram_slice_end = "15" *) 
  RAM256X1S_HD38 mem_reg_256_511_15_15
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[15]),
        .O(mem_reg_256_511_15_15_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "16" *) 
  (* ram_slice_end = "16" *) 
  RAM256X1S_HD39 mem_reg_256_511_16_16
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[16]),
        .O(mem_reg_256_511_16_16_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "17" *) 
  (* ram_slice_end = "17" *) 
  RAM256X1S_HD40 mem_reg_256_511_17_17
       (.A({\regs[31][10]_i_2_0 [6:5],word_address[4],\regs[31][10]_i_2_0 [3:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[17]),
        .O(mem_reg_256_511_17_17_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "18" *) 
  (* ram_slice_end = "18" *) 
  RAM256X1S_HD41 mem_reg_256_511_18_18
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[18]),
        .O(mem_reg_256_511_18_18_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "19" *) 
  (* ram_slice_end = "19" *) 
  RAM256X1S_HD42 mem_reg_256_511_19_19
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[19]),
        .O(mem_reg_256_511_19_19_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "1" *) 
  (* ram_slice_end = "1" *) 
  RAM256X1S_HD43 mem_reg_256_511_1_1
       (.A(A),
        .D(write_data[1]),
        .O(mem_reg_256_511_1_1_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "20" *) 
  (* ram_slice_end = "20" *) 
  RAM256X1S_HD44 mem_reg_256_511_20_20
       (.A({\regs[31][10]_i_2_0 [6:5],\regs[31][7]_i_2_0 ,\regs[31][10]_i_2_0 [3:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[20]),
        .O(mem_reg_256_511_20_20_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "21" *) 
  (* ram_slice_end = "21" *) 
  RAM256X1S_HD45 mem_reg_256_511_21_21
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[21]),
        .O(mem_reg_256_511_21_21_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "22" *) 
  (* ram_slice_end = "22" *) 
  RAM256X1S_HD46 mem_reg_256_511_22_22
       (.A({word_address[6:5],A[5],word_address[3:1],A[1],word_address[0]}),
        .D(write_data[22]),
        .O(mem_reg_256_511_22_22_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "23" *) 
  (* ram_slice_end = "23" *) 
  RAM256X1S_HD47 mem_reg_256_511_23_23
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[23]),
        .O(mem_reg_256_511_23_23_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "24" *) 
  (* ram_slice_end = "24" *) 
  RAM256X1S_HD48 mem_reg_256_511_24_24
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[24]),
        .O(mem_reg_256_511_24_24_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "25" *) 
  (* ram_slice_end = "25" *) 
  RAM256X1S_HD49 mem_reg_256_511_25_25
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[25]),
        .O(mem_reg_256_511_25_25_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "26" *) 
  (* ram_slice_end = "26" *) 
  RAM256X1S_HD50 mem_reg_256_511_26_26
       (.A({word_address[6:1],A[1],word_address[0]}),
        .D(write_data[26]),
        .O(mem_reg_256_511_26_26_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "27" *) 
  (* ram_slice_end = "27" *) 
  RAM256X1S_HD51 mem_reg_256_511_27_27
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[27]),
        .O(mem_reg_256_511_27_27_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "28" *) 
  (* ram_slice_end = "28" *) 
  RAM256X1S_HD52 mem_reg_256_511_28_28
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[28]),
        .O(mem_reg_256_511_28_28_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "29" *) 
  (* ram_slice_end = "29" *) 
  RAM256X1S_HD53 mem_reg_256_511_29_29
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[29]),
        .O(mem_reg_256_511_29_29_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "2" *) 
  (* ram_slice_end = "2" *) 
  RAM256X1S_HD54 mem_reg_256_511_2_2
       (.A(A),
        .D(write_data[2]),
        .O(mem_reg_256_511_2_2_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "30" *) 
  (* ram_slice_end = "30" *) 
  RAM256X1S_HD55 mem_reg_256_511_30_30
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[30]),
        .O(mem_reg_256_511_30_30_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "31" *) 
  (* ram_slice_end = "31" *) 
  RAM256X1S_HD56 mem_reg_256_511_31_31
       (.A({word_address[6:5],A[5],word_address[3:1],A[1],word_address[0]}),
        .D(write_data[31]),
        .O(mem_reg_256_511_31_31_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "3" *) 
  RAM256X1S_HD57 mem_reg_256_511_3_3
       (.A(A),
        .D(write_data[3]),
        .O(mem_reg_256_511_3_3_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "4" *) 
  (* ram_slice_end = "4" *) 
  RAM256X1S_HD58 mem_reg_256_511_4_4
       (.A(A),
        .D(write_data[4]),
        .O(mem_reg_256_511_4_4_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "5" *) 
  (* ram_slice_end = "5" *) 
  RAM256X1S_HD59 mem_reg_256_511_5_5
       (.A(A),
        .D(write_data[5]),
        .O(mem_reg_256_511_5_5_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "6" *) 
  RAM256X1S_HD60 mem_reg_256_511_6_6
       (.A(A),
        .D(write_data[6]),
        .O(mem_reg_256_511_6_6_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "7" *) 
  (* ram_slice_end = "7" *) 
  RAM256X1S_HD61 mem_reg_256_511_7_7
       (.A({A[7:6],\regs[31][7]_i_2_0 ,A[4:0]}),
        .D(write_data[7]),
        .O(mem_reg_256_511_7_7_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "8" *) 
  (* ram_slice_end = "8" *) 
  RAM256X1S_HD62 mem_reg_256_511_8_8
       (.A({A[7:6],\regs[31][10]_i_2_0 [4],A[4:0]}),
        .D(write_data[8]),
        .O(mem_reg_256_511_8_8_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "256" *) 
  (* ram_addr_end = "511" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "9" *) 
  (* ram_slice_end = "9" *) 
  RAM256X1S_HD63 mem_reg_256_511_9_9
       (.A({A[7:6],\regs[31][10]_i_2_0 [4],A[4:0]}),
        .D(write_data[9]),
        .O(mem_reg_256_511_9_9_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_1 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "0" *) 
  RAM256X1S_HD64 mem_reg_512_767_0_0
       (.A(A),
        .D(write_data[0]),
        .O(mem_reg_512_767_0_0_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "10" *) 
  (* ram_slice_end = "10" *) 
  RAM256X1S_HD65 mem_reg_512_767_10_10
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[10]),
        .O(mem_reg_512_767_10_10_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "11" *) 
  (* ram_slice_end = "11" *) 
  RAM256X1S_HD66 mem_reg_512_767_11_11
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[11]),
        .O(mem_reg_512_767_11_11_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "12" *) 
  (* ram_slice_end = "12" *) 
  RAM256X1S_HD67 mem_reg_512_767_12_12
       (.A({\regs[31][10]_i_2_0 [6:5],A[5],\regs[31][10]_i_2_0 [3:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[12]),
        .O(mem_reg_512_767_12_12_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "13" *) 
  (* ram_slice_end = "13" *) 
  RAM256X1S_HD68 mem_reg_512_767_13_13
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[13]),
        .O(mem_reg_512_767_13_13_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "14" *) 
  (* ram_slice_end = "14" *) 
  RAM256X1S_HD69 mem_reg_512_767_14_14
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[14]),
        .O(mem_reg_512_767_14_14_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "15" *) 
  (* ram_slice_end = "15" *) 
  RAM256X1S_HD70 mem_reg_512_767_15_15
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[15]),
        .O(mem_reg_512_767_15_15_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "16" *) 
  (* ram_slice_end = "16" *) 
  RAM256X1S_HD71 mem_reg_512_767_16_16
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[16]),
        .O(mem_reg_512_767_16_16_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "17" *) 
  (* ram_slice_end = "17" *) 
  RAM256X1S_HD72 mem_reg_512_767_17_17
       (.A({\regs[31][10]_i_2_0 [6:5],word_address[4],\regs[31][10]_i_2_0 [3:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[17]),
        .O(mem_reg_512_767_17_17_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "18" *) 
  (* ram_slice_end = "18" *) 
  RAM256X1S_HD73 mem_reg_512_767_18_18
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[18]),
        .O(mem_reg_512_767_18_18_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "19" *) 
  (* ram_slice_end = "19" *) 
  RAM256X1S_HD74 mem_reg_512_767_19_19
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[19]),
        .O(mem_reg_512_767_19_19_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "1" *) 
  (* ram_slice_end = "1" *) 
  RAM256X1S_HD75 mem_reg_512_767_1_1
       (.A(A),
        .D(write_data[1]),
        .O(mem_reg_512_767_1_1_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "20" *) 
  (* ram_slice_end = "20" *) 
  RAM256X1S_HD76 mem_reg_512_767_20_20
       (.A({\regs[31][10]_i_2_0 [6:5],\regs[31][7]_i_2_0 ,\regs[31][10]_i_2_0 [3:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[20]),
        .O(mem_reg_512_767_20_20_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "21" *) 
  (* ram_slice_end = "21" *) 
  RAM256X1S_HD77 mem_reg_512_767_21_21
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[21]),
        .O(mem_reg_512_767_21_21_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "22" *) 
  (* ram_slice_end = "22" *) 
  RAM256X1S_HD78 mem_reg_512_767_22_22
       (.A({word_address[6:5],A[5],word_address[3:1],A[1],word_address[0]}),
        .D(write_data[22]),
        .O(mem_reg_512_767_22_22_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "23" *) 
  (* ram_slice_end = "23" *) 
  RAM256X1S_HD79 mem_reg_512_767_23_23
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[23]),
        .O(mem_reg_512_767_23_23_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "24" *) 
  (* ram_slice_end = "24" *) 
  RAM256X1S_HD80 mem_reg_512_767_24_24
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[24]),
        .O(mem_reg_512_767_24_24_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "25" *) 
  (* ram_slice_end = "25" *) 
  RAM256X1S_HD81 mem_reg_512_767_25_25
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[25]),
        .O(mem_reg_512_767_25_25_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "26" *) 
  (* ram_slice_end = "26" *) 
  RAM256X1S_HD82 mem_reg_512_767_26_26
       (.A({word_address[6:1],A[1],word_address[0]}),
        .D(write_data[26]),
        .O(mem_reg_512_767_26_26_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "27" *) 
  (* ram_slice_end = "27" *) 
  RAM256X1S_HD83 mem_reg_512_767_27_27
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[27]),
        .O(mem_reg_512_767_27_27_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "28" *) 
  (* ram_slice_end = "28" *) 
  RAM256X1S_HD84 mem_reg_512_767_28_28
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[28]),
        .O(mem_reg_512_767_28_28_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "29" *) 
  (* ram_slice_end = "29" *) 
  RAM256X1S_HD85 mem_reg_512_767_29_29
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[29]),
        .O(mem_reg_512_767_29_29_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "2" *) 
  (* ram_slice_end = "2" *) 
  RAM256X1S_HD86 mem_reg_512_767_2_2
       (.A(A),
        .D(write_data[2]),
        .O(mem_reg_512_767_2_2_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "30" *) 
  (* ram_slice_end = "30" *) 
  RAM256X1S_HD87 mem_reg_512_767_30_30
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[30]),
        .O(mem_reg_512_767_30_30_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "31" *) 
  (* ram_slice_end = "31" *) 
  RAM256X1S_HD88 mem_reg_512_767_31_31
       (.A({word_address[6:5],A[5],word_address[3:1],A[1],word_address[0]}),
        .D(write_data[31]),
        .O(mem_reg_512_767_31_31_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "3" *) 
  RAM256X1S_HD89 mem_reg_512_767_3_3
       (.A(A),
        .D(write_data[3]),
        .O(mem_reg_512_767_3_3_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "4" *) 
  (* ram_slice_end = "4" *) 
  RAM256X1S_HD90 mem_reg_512_767_4_4
       (.A(A),
        .D(write_data[4]),
        .O(mem_reg_512_767_4_4_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "5" *) 
  (* ram_slice_end = "5" *) 
  RAM256X1S_HD91 mem_reg_512_767_5_5
       (.A(A),
        .D(write_data[5]),
        .O(mem_reg_512_767_5_5_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "6" *) 
  RAM256X1S_HD92 mem_reg_512_767_6_6
       (.A(A),
        .D(write_data[6]),
        .O(mem_reg_512_767_6_6_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "7" *) 
  (* ram_slice_end = "7" *) 
  RAM256X1S_HD93 mem_reg_512_767_7_7
       (.A({A[7:6],\regs[31][7]_i_2_0 ,A[4:0]}),
        .D(write_data[7]),
        .O(mem_reg_512_767_7_7_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "8" *) 
  (* ram_slice_end = "8" *) 
  RAM256X1S_HD94 mem_reg_512_767_8_8
       (.A({A[7:6],\regs[31][10]_i_2_0 [4],A[4:0]}),
        .D(write_data[8]),
        .O(mem_reg_512_767_8_8_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "512" *) 
  (* ram_addr_end = "767" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "9" *) 
  (* ram_slice_end = "9" *) 
  RAM256X1S_HD95 mem_reg_512_767_9_9
       (.A({A[7:6],\regs[31][10]_i_2_0 [4],A[4:0]}),
        .D(write_data[9]),
        .O(mem_reg_512_767_9_9_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_2 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "0" *) 
  RAM256X1S_HD96 mem_reg_768_1023_0_0
       (.A(A),
        .D(write_data[0]),
        .O(mem_reg_768_1023_0_0_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "10" *) 
  (* ram_slice_end = "10" *) 
  RAM256X1S_HD97 mem_reg_768_1023_10_10
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[10]),
        .O(mem_reg_768_1023_10_10_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "11" *) 
  (* ram_slice_end = "11" *) 
  RAM256X1S_HD98 mem_reg_768_1023_11_11
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[11]),
        .O(mem_reg_768_1023_11_11_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "12" *) 
  (* ram_slice_end = "12" *) 
  RAM256X1S_HD99 mem_reg_768_1023_12_12
       (.A({\regs[31][10]_i_2_0 [6:5],A[5],\regs[31][10]_i_2_0 [3:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[12]),
        .O(mem_reg_768_1023_12_12_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "13" *) 
  (* ram_slice_end = "13" *) 
  RAM256X1S_HD100 mem_reg_768_1023_13_13
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[13]),
        .O(mem_reg_768_1023_13_13_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "14" *) 
  (* ram_slice_end = "14" *) 
  RAM256X1S_HD101 mem_reg_768_1023_14_14
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[14]),
        .O(mem_reg_768_1023_14_14_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "15" *) 
  (* ram_slice_end = "15" *) 
  RAM256X1S_HD102 mem_reg_768_1023_15_15
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[15]),
        .O(mem_reg_768_1023_15_15_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "16" *) 
  (* ram_slice_end = "16" *) 
  RAM256X1S_HD103 mem_reg_768_1023_16_16
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[16]),
        .O(mem_reg_768_1023_16_16_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "17" *) 
  (* ram_slice_end = "17" *) 
  RAM256X1S_HD104 mem_reg_768_1023_17_17
       (.A({\regs[31][10]_i_2_0 [6:5],word_address[4],\regs[31][10]_i_2_0 [3:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[17]),
        .O(mem_reg_768_1023_17_17_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "18" *) 
  (* ram_slice_end = "18" *) 
  RAM256X1S_HD105 mem_reg_768_1023_18_18
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[18]),
        .O(mem_reg_768_1023_18_18_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "19" *) 
  (* ram_slice_end = "19" *) 
  RAM256X1S_HD106 mem_reg_768_1023_19_19
       (.A({\regs[31][10]_i_2_0 [6:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[19]),
        .O(mem_reg_768_1023_19_19_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "1" *) 
  (* ram_slice_end = "1" *) 
  RAM256X1S_HD107 mem_reg_768_1023_1_1
       (.A(A),
        .D(write_data[1]),
        .O(mem_reg_768_1023_1_1_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "20" *) 
  (* ram_slice_end = "20" *) 
  RAM256X1S_HD108 mem_reg_768_1023_20_20
       (.A({\regs[31][10]_i_2_0 [6:5],\regs[31][7]_i_2_0 ,\regs[31][10]_i_2_0 [3:1],A[1],\regs[31][10]_i_2_0 [0]}),
        .D(write_data[20]),
        .O(mem_reg_768_1023_20_20_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "21" *) 
  (* ram_slice_end = "21" *) 
  RAM256X1S_HD109 mem_reg_768_1023_21_21
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[21]),
        .O(mem_reg_768_1023_21_21_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "22" *) 
  (* ram_slice_end = "22" *) 
  RAM256X1S_HD110 mem_reg_768_1023_22_22
       (.A({word_address[6:5],A[5],word_address[3:1],A[1],word_address[0]}),
        .D(write_data[22]),
        .O(mem_reg_768_1023_22_22_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "23" *) 
  (* ram_slice_end = "23" *) 
  RAM256X1S_HD111 mem_reg_768_1023_23_23
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[23]),
        .O(mem_reg_768_1023_23_23_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "24" *) 
  (* ram_slice_end = "24" *) 
  RAM256X1S_HD112 mem_reg_768_1023_24_24
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[24]),
        .O(mem_reg_768_1023_24_24_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "25" *) 
  (* ram_slice_end = "25" *) 
  RAM256X1S_HD113 mem_reg_768_1023_25_25
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[25]),
        .O(mem_reg_768_1023_25_25_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "26" *) 
  (* ram_slice_end = "26" *) 
  RAM256X1S_HD114 mem_reg_768_1023_26_26
       (.A({word_address[6:1],A[1],word_address[0]}),
        .D(write_data[26]),
        .O(mem_reg_768_1023_26_26_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "27" *) 
  (* ram_slice_end = "27" *) 
  RAM256X1S_HD115 mem_reg_768_1023_27_27
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[27]),
        .O(mem_reg_768_1023_27_27_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "28" *) 
  (* ram_slice_end = "28" *) 
  RAM256X1S_HD116 mem_reg_768_1023_28_28
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[28]),
        .O(mem_reg_768_1023_28_28_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "29" *) 
  (* ram_slice_end = "29" *) 
  RAM256X1S_HD117 mem_reg_768_1023_29_29
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[29]),
        .O(mem_reg_768_1023_29_29_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "2" *) 
  (* ram_slice_end = "2" *) 
  RAM256X1S_HD118 mem_reg_768_1023_2_2
       (.A(A),
        .D(write_data[2]),
        .O(mem_reg_768_1023_2_2_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "30" *) 
  (* ram_slice_end = "30" *) 
  RAM256X1S_HD119 mem_reg_768_1023_30_30
       (.A({word_address[6:5],\regs[31][7]_i_2_0 ,word_address[3:1],A[1],word_address[0]}),
        .D(write_data[30]),
        .O(mem_reg_768_1023_30_30_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "31" *) 
  (* ram_slice_end = "31" *) 
  RAM256X1S_HD120 mem_reg_768_1023_31_31
       (.A({word_address[6:5],A[5],word_address[3:1],A[1],word_address[0]}),
        .D(write_data[31]),
        .O(mem_reg_768_1023_31_31_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "3" *) 
  RAM256X1S_HD121 mem_reg_768_1023_3_3
       (.A(A),
        .D(write_data[3]),
        .O(mem_reg_768_1023_3_3_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "4" *) 
  (* ram_slice_end = "4" *) 
  RAM256X1S_HD122 mem_reg_768_1023_4_4
       (.A(A),
        .D(write_data[4]),
        .O(mem_reg_768_1023_4_4_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "5" *) 
  (* ram_slice_end = "5" *) 
  RAM256X1S_HD123 mem_reg_768_1023_5_5
       (.A(A),
        .D(write_data[5]),
        .O(mem_reg_768_1023_5_5_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "6" *) 
  RAM256X1S_HD124 mem_reg_768_1023_6_6
       (.A(A),
        .D(write_data[6]),
        .O(mem_reg_768_1023_6_6_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "7" *) 
  (* ram_slice_end = "7" *) 
  RAM256X1S_HD125 mem_reg_768_1023_7_7
       (.A({A[7:6],\regs[31][7]_i_2_0 ,A[4:0]}),
        .D(write_data[7]),
        .O(mem_reg_768_1023_7_7_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "8" *) 
  (* ram_slice_end = "8" *) 
  RAM256X1S_HD126 mem_reg_768_1023_8_8
       (.A({A[7:6],\regs[31][10]_i_2_0 [4],A[4:0]}),
        .D(write_data[8]),
        .O(mem_reg_768_1023_8_8_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  (* INIT = "256'h0000000000000000000000000000000000000000000000000000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-5 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "32768" *) 
  (* RTL_RAM_NAME = "student_top_inst/cpu_soc/Mem_DRAM/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "768" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "9" *) 
  (* ram_slice_end = "9" *) 
  RAM256X1S_HD127 mem_reg_768_1023_9_9
       (.A({A[7:6],\regs[31][10]_i_2_0 [4],A[4:0]}),
        .D(write_data[9]),
        .O(mem_reg_768_1023_9_9_n_0),
        .WCLK(CLK_50M_IBUF_BUFG),
        .WE(\regs[31][31]_i_9_3 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][0]_i_2 
       (.I0(mem_reg_768_1023_0_0_n_0),
        .I1(mem_reg_512_767_0_0_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_0_0_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_0_0_n_0),
        .O(read_data0[0]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][10]_i_2 
       (.I0(mem_reg_768_1023_10_10_n_0),
        .I1(mem_reg_512_767_10_10_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_10_10_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_10_10_n_0),
        .O(read_data0[10]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][11]_i_2 
       (.I0(mem_reg_768_1023_11_11_n_0),
        .I1(mem_reg_512_767_11_11_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_11_11_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_11_11_n_0),
        .O(read_data0[11]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][12]_i_2 
       (.I0(mem_reg_768_1023_12_12_n_0),
        .I1(mem_reg_512_767_12_12_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_12_12_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_12_12_n_0),
        .O(read_data0[12]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][13]_i_2 
       (.I0(mem_reg_768_1023_13_13_n_0),
        .I1(mem_reg_512_767_13_13_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_13_13_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_13_13_n_0),
        .O(read_data0[13]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][14]_i_2 
       (.I0(mem_reg_768_1023_14_14_n_0),
        .I1(mem_reg_512_767_14_14_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_14_14_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_14_14_n_0),
        .O(read_data0[14]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][15]_i_2 
       (.I0(mem_reg_768_1023_15_15_n_0),
        .I1(mem_reg_512_767_15_15_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_15_15_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_15_15_n_0),
        .O(read_data0[15]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][16]_i_2 
       (.I0(mem_reg_768_1023_16_16_n_0),
        .I1(mem_reg_512_767_16_16_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_16_16_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_16_16_n_0),
        .O(read_data0[16]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][17]_i_2 
       (.I0(mem_reg_768_1023_17_17_n_0),
        .I1(mem_reg_512_767_17_17_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_17_17_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_17_17_n_0),
        .O(read_data0[17]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][18]_i_2 
       (.I0(mem_reg_768_1023_18_18_n_0),
        .I1(mem_reg_512_767_18_18_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_18_18_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_18_18_n_0),
        .O(read_data0[18]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][19]_i_2 
       (.I0(mem_reg_768_1023_19_19_n_0),
        .I1(mem_reg_512_767_19_19_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_19_19_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_19_19_n_0),
        .O(read_data0[19]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][1]_i_2 
       (.I0(mem_reg_768_1023_1_1_n_0),
        .I1(mem_reg_512_767_1_1_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_1_1_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_1_1_n_0),
        .O(read_data0[1]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][20]_i_2 
       (.I0(mem_reg_768_1023_20_20_n_0),
        .I1(mem_reg_512_767_20_20_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_20_20_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_20_20_n_0),
        .O(read_data0[20]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][21]_i_2 
       (.I0(mem_reg_768_1023_21_21_n_0),
        .I1(mem_reg_512_767_21_21_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_21_21_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_21_21_n_0),
        .O(read_data0[21]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][22]_i_2 
       (.I0(mem_reg_768_1023_22_22_n_0),
        .I1(mem_reg_512_767_22_22_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_22_22_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_22_22_n_0),
        .O(read_data0[22]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][23]_i_2 
       (.I0(mem_reg_768_1023_23_23_n_0),
        .I1(mem_reg_512_767_23_23_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_23_23_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_23_23_n_0),
        .O(read_data0[23]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][24]_i_2 
       (.I0(mem_reg_768_1023_24_24_n_0),
        .I1(mem_reg_512_767_24_24_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_24_24_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_24_24_n_0),
        .O(read_data0[24]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][25]_i_2 
       (.I0(mem_reg_768_1023_25_25_n_0),
        .I1(mem_reg_512_767_25_25_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_25_25_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_25_25_n_0),
        .O(read_data0[25]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][26]_i_2 
       (.I0(mem_reg_768_1023_26_26_n_0),
        .I1(mem_reg_512_767_26_26_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_26_26_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_26_26_n_0),
        .O(read_data0[26]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][27]_i_2 
       (.I0(mem_reg_768_1023_27_27_n_0),
        .I1(mem_reg_512_767_27_27_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_27_27_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_27_27_n_0),
        .O(read_data0[27]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][28]_i_2 
       (.I0(mem_reg_768_1023_28_28_n_0),
        .I1(mem_reg_512_767_28_28_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_28_28_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_28_28_n_0),
        .O(read_data0[28]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][29]_i_2 
       (.I0(mem_reg_768_1023_29_29_n_0),
        .I1(mem_reg_512_767_29_29_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_29_29_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_29_29_n_0),
        .O(read_data0[29]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][2]_i_2 
       (.I0(mem_reg_768_1023_2_2_n_0),
        .I1(mem_reg_512_767_2_2_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_2_2_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_2_2_n_0),
        .O(read_data0[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][30]_i_2 
       (.I0(mem_reg_768_1023_30_30_n_0),
        .I1(mem_reg_512_767_30_30_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_30_30_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_30_30_n_0),
        .O(read_data0[30]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][31]_i_9 
       (.I0(mem_reg_768_1023_31_31_n_0),
        .I1(mem_reg_512_767_31_31_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_31_31_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_31_31_n_0),
        .O(read_data0[31]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][3]_i_2 
       (.I0(mem_reg_768_1023_3_3_n_0),
        .I1(mem_reg_512_767_3_3_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_3_3_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_3_3_n_0),
        .O(read_data0[3]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][4]_i_2 
       (.I0(mem_reg_768_1023_4_4_n_0),
        .I1(mem_reg_512_767_4_4_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_4_4_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_4_4_n_0),
        .O(read_data0[4]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][5]_i_2 
       (.I0(mem_reg_768_1023_5_5_n_0),
        .I1(mem_reg_512_767_5_5_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_5_5_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_5_5_n_0),
        .O(read_data0[5]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][6]_i_2 
       (.I0(mem_reg_768_1023_6_6_n_0),
        .I1(mem_reg_512_767_6_6_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_6_6_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_6_6_n_0),
        .O(read_data0[6]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][7]_i_2 
       (.I0(mem_reg_768_1023_7_7_n_0),
        .I1(mem_reg_512_767_7_7_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_7_7_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_7_7_n_0),
        .O(read_data0[7]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][8]_i_2 
       (.I0(mem_reg_768_1023_8_8_n_0),
        .I1(mem_reg_512_767_8_8_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_8_8_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_8_8_n_0),
        .O(read_data0[8]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \regs[31][9]_i_2 
       (.I0(mem_reg_768_1023_9_9_n_0),
        .I1(mem_reg_512_767_9_9_n_0),
        .I2(word_address[8]),
        .I3(mem_reg_256_511_9_9_n_0),
        .I4(word_address[7]),
        .I5(mem_reg_0_255_9_9_n_0),
        .O(read_data0[9]));
endmodule

module rv32_pc
   (debug_wb_pc,
    fault_latched_reg,
    S,
    DI,
    \pc_reg[8]_0 ,
    \pc_reg[11]_0 ,
    \pc_reg[15]_0 ,
    \pc_reg[19]_0 ,
    \pc_reg[23]_0 ,
    \pc_reg[27]_0 ,
    \pc_reg[30]_0 ,
    \pc_reg[31]_0 ,
    cpu_rst_reg,
    E,
    read_data1,
    \regs_reg[31][31]_i_4 ,
    \regs_reg[31][31]_i_4_0 ,
    \regs_reg[31][31]_i_4_1 ,
    \regs_reg[31][31]_i_4_2 ,
    \regs_reg[31][31]_i_4_3 ,
    \regs_reg[31][31]_i_4_4 ,
    cpu_rst_reg_0,
    \regs_reg[31][31]_i_4_5 ,
    \regs_reg[31][31]_i_4_6 ,
    \regs_reg[31][31]_i_4_7 ,
    \regs_reg[31][31]_i_4_8 ,
    \regs_reg[31][31]_i_4_9 ,
    \regs_reg[31][31]_i_4_10 ,
    \regs_reg[31][31]_i_4_11 ,
    \regs_reg[31][31]_i_4_12 ,
    D,
    virtual_seg_OBUF,
    \regs_reg[31][31]_i_4_13 ,
    mem_reg_0_255_0_0_i_32_0,
    \regs_reg[31][31]_i_4_14 ,
    word_address,
    alu_operation,
    \regs_reg[31][31]_i_4_15 ,
    \regs_reg[31][31]_i_4_16 ,
    \regs_reg[31][31]_i_4_17 ,
    debug_wb_reg,
    A,
    \regs_reg[26][4] ,
    \regs_reg[26][7] ,
    \regs_reg[26][10] ,
    \regs_reg[26][8] ,
    \regs_reg[26][9] ,
    \regs_reg[26][5] ,
    \regs_reg[26][6] ,
    \regs_reg[26][3] ,
    \regs_reg[26][11] ,
    \regs_reg[26][0] ,
    \regs_reg[26][1] ,
    \regs_reg[26][2] ,
    \regs_reg[31][12] ,
    \regs_reg[31][31]_i_4_18 ,
    \regs_reg[31][31]_i_4_19 ,
    \regs_reg[26][19] ,
    \regs_reg[26][16] ,
    \regs_reg[26][29] ,
    \regs_reg[31][26] ,
    \regs_reg[26][30] ,
    \regs_reg[26][28] ,
    \regs_reg[26][21] ,
    \regs_reg[26][18] ,
    \regs_reg[26][14] ,
    \regs_reg[26][15] ,
    \regs_reg[31][17] ,
    \regs_reg[26][13] ,
    \regs_reg[26][23] ,
    \regs_reg[26][20] ,
    \regs_reg[26][25] ,
    \regs_reg[31][22] ,
    \regs_reg[26][27] ,
    \regs_reg[26][24] ,
    \regs_reg[31][31] ,
    \regs_reg[31][31]_i_4_20 ,
    \regs_reg[30][4] ,
    \regs_reg[31][31]_i_4_21 ,
    \regs_reg[30][7] ,
    \regs_reg[30][10] ,
    \regs_reg[30][8] ,
    \regs_reg[30][9] ,
    \regs_reg[30][5] ,
    \regs_reg[30][6] ,
    \regs_reg[30][3] ,
    \regs_reg[30][11] ,
    \regs_reg[30][0] ,
    \regs_reg[30][1] ,
    \regs_reg[30][2] ,
    \regs_reg[30][19] ,
    \regs_reg[30][16] ,
    \regs_reg[30][29] ,
    \regs_reg[30][30] ,
    \regs_reg[30][28] ,
    \regs_reg[30][21] ,
    \regs_reg[30][18] ,
    \regs_reg[30][14] ,
    \regs_reg[30][15] ,
    \regs_reg[30][13] ,
    \regs_reg[30][23] ,
    \regs_reg[30][20] ,
    \regs_reg[30][25] ,
    \regs_reg[30][27] ,
    \regs_reg[30][24] ,
    \regs_reg[3][4] ,
    \regs_reg[31][31]_i_4_22 ,
    \regs_reg[31][31]_i_4_23 ,
    \regs_reg[3][7] ,
    \regs_reg[3][10] ,
    \regs_reg[3][8] ,
    \regs_reg[3][9] ,
    \regs_reg[3][5] ,
    \regs_reg[3][6] ,
    \regs_reg[3][3] ,
    \regs_reg[3][11] ,
    \regs_reg[3][0] ,
    \regs_reg[3][1] ,
    \regs_reg[3][2] ,
    \regs_reg[3][19] ,
    \regs_reg[3][16] ,
    \regs_reg[3][29] ,
    \regs_reg[3][30] ,
    \regs_reg[3][28] ,
    \regs_reg[3][21] ,
    \regs_reg[3][18] ,
    \regs_reg[3][14] ,
    \regs_reg[3][15] ,
    \regs_reg[3][13] ,
    \regs_reg[3][23] ,
    \regs_reg[3][20] ,
    \regs_reg[3][25] ,
    \regs_reg[3][27] ,
    \regs_reg[3][24] ,
    \regs_reg[31][31]_i_4_24 ,
    \regs_reg[31][31]_i_4_25 ,
    \regs_reg[31][31]_i_4_26 ,
    \regs_reg[31][31]_i_4_27 ,
    \regs_reg[31][31]_i_4_28 ,
    \regs_reg[31][31]_i_4_29 ,
    \regs_reg[31][31]_i_4_30 ,
    \regs_reg[30][7]_0 ,
    \regs_reg[30][8]_0 ,
    \regs_reg[30][9]_0 ,
    \regs_reg[30][5]_0 ,
    \regs_reg[30][6]_0 ,
    \regs_reg[30][11]_0 ,
    \regs_reg[30][12] ,
    \regs_reg[30][19]_0 ,
    \regs_reg[30][16]_0 ,
    \regs_reg[30][29]_0 ,
    \regs_reg[30][26] ,
    \regs_reg[30][30]_0 ,
    \regs_reg[30][28]_0 ,
    \regs_reg[30][21]_0 ,
    \regs_reg[30][18]_0 ,
    \regs_reg[30][14]_0 ,
    \regs_reg[30][15]_0 ,
    \regs_reg[30][17] ,
    \regs_reg[30][13]_0 ,
    \regs_reg[30][23]_0 ,
    \regs_reg[30][20]_0 ,
    \regs_reg[30][25]_0 ,
    \regs_reg[30][22] ,
    \regs_reg[30][27]_0 ,
    \regs_reg[30][24]_0 ,
    \regs_reg[30][31] ,
    \regs_reg[31][31]_i_4_31 ,
    \regs_reg[31][31]_i_4_32 ,
    \regs_reg[31][31]_i_4_33 ,
    \regs_reg[31][31]_i_4_34 ,
    \regs_reg[31][31]_i_4_35 ,
    \regs_reg[31][31]_i_4_36 ,
    \regs_reg[31][31]_i_4_37 ,
    \regs_reg[31][31]_i_4_38 ,
    \count_reg[4] ,
    \regs_reg[31][31]_i_4_39 ,
    \regs_reg[31][31]_i_4_40 ,
    \regs_reg[31][31]_i_4_41 ,
    \regs_reg[31][31]_i_4_42 ,
    \regs_reg[31][31]_i_4_43 ,
    \regs_reg[31][31]_i_4_44 ,
    \regs_reg[1][9] ,
    \regs_reg[1][7] ,
    \pc_reg[31]_1 ,
    \pc_reg[3]_0 ,
    \pc_reg[7]_0 ,
    \pc_reg[11]_1 ,
    \pc_reg[15]_1 ,
    \pc_reg[19]_1 ,
    \pc_reg[23]_1 ,
    \pc_reg[27]_1 ,
    \regs_reg[31][31]_i_4_45 ,
    \regs_reg[31][31]_i_4_46 ,
    fault_latched_reg_0,
    ADDRARDADDR,
    fault_latched_reg_1,
    \regs_reg[30][31]_0 ,
    \regs_reg[31][31]_i_4_47 ,
    \regs_reg[31][31]_i_4_48 ,
    \regs_reg[31][31]_i_4_49 ,
    \regs_reg[31][31]_i_4_50 ,
    \regs_reg[31][31]_i_4_51 ,
    \regs[31][11]_i_3_0 ,
    mem_reg_0_255_0_0_i_17_0,
    mem_reg_0_255_0_0_i_17_1,
    \regs[31][11]_i_3_1 ,
    AR,
    CLK_50M_IBUF_BUFG,
    DOADO,
    DOPADOP,
    virtual_key,
    virtual_sw,
    Q,
    fault_latched,
    O,
    \pc_reg[31]_2 ,
    \pc_reg[28]_0 ,
    \pc_reg[24]_0 ,
    \pc_reg[20]_0 ,
    \pc_reg[16]_0 ,
    \regs_reg[31][31]_i_4_52 ,
    \regs_reg[31][31]_i_4_53 ,
    mem_reg_0_255_0_0_i_9_0,
    rs1_data,
    write_data,
    \regs_reg[31][11] ,
    mem_reg_0_255_31_31_i_2_0,
    mem_reg_0_255_31_31_i_2_1,
    mem_reg_0_255_31_31_i_2_2,
    i__carry__6_i_14,
    mem_reg_0_255_31_31_i_1,
    i__carry__6_i_14_0,
    mem_reg_0_255_30_30_i_1,
    mem_reg_0_255_30_30_i_1_0,
    mem_reg_0_255_30_30_i_6_0,
    mem_reg_0_255_30_30_i_6_1,
    mem_reg_0_255_17_17_i_2_0,
    \regs[31][19]_i_3_0 ,
    \regs[31][31]_i_10_0 ,
    \regs[31][23]_i_3_0 ,
    \regs[31][15]_i_3_0 ,
    \regs[31][27]_i_3_0 ,
    rs1_data__0,
    i__carry__6_i_14_1,
    \status_buffer_reg[14][4] ,
    \virtual_seg_OBUF[6]_inst_i_4 ,
    i__carry__1_i_2,
    next_pc0,
    read_data0);
  output [0:0]debug_wb_pc;
  output fault_latched_reg;
  output [3:0]S;
  output [0:0]DI;
  output [3:0]\pc_reg[8]_0 ;
  output [2:0]\pc_reg[11]_0 ;
  output [3:0]\pc_reg[15]_0 ;
  output [3:0]\pc_reg[19]_0 ;
  output [3:0]\pc_reg[23]_0 ;
  output [3:0]\pc_reg[27]_0 ;
  output [2:0]\pc_reg[30]_0 ;
  output \pc_reg[31]_0 ;
  output cpu_rst_reg;
  output [0:0]E;
  output read_data1;
  output [0:0]\regs_reg[31][31]_i_4 ;
  output [0:0]\regs_reg[31][31]_i_4_0 ;
  output [0:0]\regs_reg[31][31]_i_4_1 ;
  output [0:0]\regs_reg[31][31]_i_4_2 ;
  output [0:0]\regs_reg[31][31]_i_4_3 ;
  output [0:0]\regs_reg[31][31]_i_4_4 ;
  output cpu_rst_reg_0;
  output [0:0]\regs_reg[31][31]_i_4_5 ;
  output [0:0]\regs_reg[31][31]_i_4_6 ;
  output [0:0]\regs_reg[31][31]_i_4_7 ;
  output [0:0]\regs_reg[31][31]_i_4_8 ;
  output [0:0]\regs_reg[31][31]_i_4_9 ;
  output [0:0]\regs_reg[31][31]_i_4_10 ;
  output [0:0]\regs_reg[31][31]_i_4_11 ;
  output [0:0]\regs_reg[31][31]_i_4_12 ;
  output [6:0]D;
  output [1:0]virtual_seg_OBUF;
  output \regs_reg[31][31]_i_4_13 ;
  output mem_reg_0_255_0_0_i_32_0;
  output \regs_reg[31][31]_i_4_14 ;
  output [7:0]word_address;
  output [0:0]alu_operation;
  output \regs_reg[31][31]_i_4_15 ;
  output \regs_reg[31][31]_i_4_16 ;
  output \regs_reg[31][31]_i_4_17 ;
  output [1:0]debug_wb_reg;
  output [6:0]A;
  output \regs_reg[26][4] ;
  output \regs_reg[26][7] ;
  output \regs_reg[26][10] ;
  output \regs_reg[26][8] ;
  output \regs_reg[26][9] ;
  output \regs_reg[26][5] ;
  output \regs_reg[26][6] ;
  output \regs_reg[26][3] ;
  output \regs_reg[26][11] ;
  output \regs_reg[26][0] ;
  output \regs_reg[26][1] ;
  output \regs_reg[26][2] ;
  output \regs_reg[31][12] ;
  output \regs_reg[31][31]_i_4_18 ;
  output \regs_reg[31][31]_i_4_19 ;
  output \regs_reg[26][19] ;
  output \regs_reg[26][16] ;
  output \regs_reg[26][29] ;
  output \regs_reg[31][26] ;
  output \regs_reg[26][30] ;
  output \regs_reg[26][28] ;
  output \regs_reg[26][21] ;
  output \regs_reg[26][18] ;
  output \regs_reg[26][14] ;
  output \regs_reg[26][15] ;
  output \regs_reg[31][17] ;
  output \regs_reg[26][13] ;
  output \regs_reg[26][23] ;
  output \regs_reg[26][20] ;
  output \regs_reg[26][25] ;
  output \regs_reg[31][22] ;
  output \regs_reg[26][27] ;
  output \regs_reg[26][24] ;
  output \regs_reg[31][31] ;
  output \regs_reg[31][31]_i_4_20 ;
  output \regs_reg[30][4] ;
  output \regs_reg[31][31]_i_4_21 ;
  output \regs_reg[30][7] ;
  output \regs_reg[30][10] ;
  output \regs_reg[30][8] ;
  output \regs_reg[30][9] ;
  output \regs_reg[30][5] ;
  output \regs_reg[30][6] ;
  output \regs_reg[30][3] ;
  output \regs_reg[30][11] ;
  output \regs_reg[30][0] ;
  output \regs_reg[30][1] ;
  output \regs_reg[30][2] ;
  output \regs_reg[30][19] ;
  output \regs_reg[30][16] ;
  output \regs_reg[30][29] ;
  output \regs_reg[30][30] ;
  output \regs_reg[30][28] ;
  output \regs_reg[30][21] ;
  output \regs_reg[30][18] ;
  output \regs_reg[30][14] ;
  output \regs_reg[30][15] ;
  output \regs_reg[30][13] ;
  output \regs_reg[30][23] ;
  output \regs_reg[30][20] ;
  output \regs_reg[30][25] ;
  output \regs_reg[30][27] ;
  output \regs_reg[30][24] ;
  output \regs_reg[3][4] ;
  output \regs_reg[31][31]_i_4_22 ;
  output \regs_reg[31][31]_i_4_23 ;
  output \regs_reg[3][7] ;
  output \regs_reg[3][10] ;
  output \regs_reg[3][8] ;
  output \regs_reg[3][9] ;
  output \regs_reg[3][5] ;
  output \regs_reg[3][6] ;
  output \regs_reg[3][3] ;
  output \regs_reg[3][11] ;
  output \regs_reg[3][0] ;
  output \regs_reg[3][1] ;
  output \regs_reg[3][2] ;
  output \regs_reg[3][19] ;
  output \regs_reg[3][16] ;
  output \regs_reg[3][29] ;
  output \regs_reg[3][30] ;
  output \regs_reg[3][28] ;
  output \regs_reg[3][21] ;
  output \regs_reg[3][18] ;
  output \regs_reg[3][14] ;
  output \regs_reg[3][15] ;
  output \regs_reg[3][13] ;
  output \regs_reg[3][23] ;
  output \regs_reg[3][20] ;
  output \regs_reg[3][25] ;
  output \regs_reg[3][27] ;
  output \regs_reg[3][24] ;
  output \regs_reg[31][31]_i_4_24 ;
  output \regs_reg[31][31]_i_4_25 ;
  output \regs_reg[31][31]_i_4_26 ;
  output \regs_reg[31][31]_i_4_27 ;
  output \regs_reg[31][31]_i_4_28 ;
  output \regs_reg[31][31]_i_4_29 ;
  output \regs_reg[31][31]_i_4_30 ;
  output \regs_reg[30][7]_0 ;
  output \regs_reg[30][8]_0 ;
  output \regs_reg[30][9]_0 ;
  output \regs_reg[30][5]_0 ;
  output \regs_reg[30][6]_0 ;
  output \regs_reg[30][11]_0 ;
  output \regs_reg[30][12] ;
  output \regs_reg[30][19]_0 ;
  output \regs_reg[30][16]_0 ;
  output \regs_reg[30][29]_0 ;
  output \regs_reg[30][26] ;
  output \regs_reg[30][30]_0 ;
  output \regs_reg[30][28]_0 ;
  output \regs_reg[30][21]_0 ;
  output \regs_reg[30][18]_0 ;
  output \regs_reg[30][14]_0 ;
  output \regs_reg[30][15]_0 ;
  output \regs_reg[30][17] ;
  output \regs_reg[30][13]_0 ;
  output \regs_reg[30][23]_0 ;
  output \regs_reg[30][20]_0 ;
  output \regs_reg[30][25]_0 ;
  output \regs_reg[30][22] ;
  output \regs_reg[30][27]_0 ;
  output \regs_reg[30][24]_0 ;
  output \regs_reg[30][31] ;
  output \regs_reg[31][31]_i_4_31 ;
  output \regs_reg[31][31]_i_4_32 ;
  output \regs_reg[31][31]_i_4_33 ;
  output \regs_reg[31][31]_i_4_34 ;
  output \regs_reg[31][31]_i_4_35 ;
  output \regs_reg[31][31]_i_4_36 ;
  output \regs_reg[31][31]_i_4_37 ;
  output \regs_reg[31][31]_i_4_38 ;
  output \count_reg[4] ;
  output \regs_reg[31][31]_i_4_39 ;
  output \regs_reg[31][31]_i_4_40 ;
  output \regs_reg[31][31]_i_4_41 ;
  output \regs_reg[31][31]_i_4_42 ;
  output \regs_reg[31][31]_i_4_43 ;
  output \regs_reg[31][31]_i_4_44 ;
  output [6:0]\regs_reg[1][9] ;
  output [0:0]\regs_reg[1][7] ;
  output [3:0]\pc_reg[31]_1 ;
  output [3:0]\pc_reg[3]_0 ;
  output [3:0]\pc_reg[7]_0 ;
  output [3:0]\pc_reg[11]_1 ;
  output [3:0]\pc_reg[15]_1 ;
  output [3:0]\pc_reg[19]_1 ;
  output [3:0]\pc_reg[23]_1 ;
  output [3:0]\pc_reg[27]_1 ;
  output [3:0]\regs_reg[31][31]_i_4_45 ;
  output [3:0]\regs_reg[31][31]_i_4_46 ;
  output fault_latched_reg_0;
  output [9:0]ADDRARDADDR;
  output [31:0]fault_latched_reg_1;
  output [3:0]\regs_reg[30][31]_0 ;
  output [3:0]\regs_reg[31][31]_i_4_47 ;
  output [3:0]\regs_reg[31][31]_i_4_48 ;
  output [3:0]\regs_reg[31][31]_i_4_49 ;
  output [3:0]\regs_reg[31][31]_i_4_50 ;
  output [3:0]\regs_reg[31][31]_i_4_51 ;
  output \regs[31][11]_i_3_0 ;
  output mem_reg_0_255_0_0_i_17_0;
  output mem_reg_0_255_0_0_i_17_1;
  output \regs[31][11]_i_3_1 ;
  input [0:0]AR;
  input CLK_50M_IBUF_BUFG;
  input [15:0]DOADO;
  input [0:0]DOPADOP;
  input [1:0]virtual_key;
  input [6:0]virtual_sw;
  input [6:0]Q;
  input fault_latched;
  input [3:0]O;
  input [3:0]\pc_reg[31]_2 ;
  input [3:0]\pc_reg[28]_0 ;
  input [3:0]\pc_reg[24]_0 ;
  input [3:0]\pc_reg[20]_0 ;
  input [3:0]\pc_reg[16]_0 ;
  input [3:0]\regs_reg[31][31]_i_4_52 ;
  input [3:0]\regs_reg[31][31]_i_4_53 ;
  input [3:0]mem_reg_0_255_0_0_i_9_0;
  input [30:0]rs1_data;
  input [31:0]write_data;
  input [3:0]\regs_reg[31][11] ;
  input [31:0]mem_reg_0_255_31_31_i_2_0;
  input [31:0]mem_reg_0_255_31_31_i_2_1;
  input [31:0]mem_reg_0_255_31_31_i_2_2;
  input [31:0]i__carry__6_i_14;
  input [4:0]mem_reg_0_255_31_31_i_1;
  input [31:0]i__carry__6_i_14_0;
  input [26:0]mem_reg_0_255_30_30_i_1;
  input [26:0]mem_reg_0_255_30_30_i_1_0;
  input [26:0]mem_reg_0_255_30_30_i_6_0;
  input [26:0]mem_reg_0_255_30_30_i_6_1;
  input [3:0]mem_reg_0_255_17_17_i_2_0;
  input [3:0]\regs[31][19]_i_3_0 ;
  input [3:0]\regs[31][31]_i_10_0 ;
  input [3:0]\regs[31][23]_i_3_0 ;
  input [3:0]\regs[31][15]_i_3_0 ;
  input [3:0]\regs[31][27]_i_3_0 ;
  input [0:0]rs1_data__0;
  input [25:0]i__carry__6_i_14_1;
  input [4:0]\status_buffer_reg[14][4] ;
  input [0:0]\virtual_seg_OBUF[6]_inst_i_4 ;
  input [5:0]i__carry__1_i_2;
  input [9:0]next_pc0;
  input [31:0]read_data0;

  wire [6:0]A;
  wire [9:0]ADDRARDADDR;
  wire [0:0]AR;
  wire CLK_50M_IBUF_BUFG;
  wire [6:0]D;
  wire [0:0]DI;
  wire [15:0]DOADO;
  wire [0:0]DOPADOP;
  wire [0:0]E;
  wire [3:0]O;
  wire [6:0]Q;
  wire [3:0]S;
  wire [11:0]alu_b__0;
  wire [0:0]alu_operation;
  wire alu_src_imm;
  wire branch_target_carry_i_5_n_0;
  wire branch_target_carry_i_6_n_0;
  wire \count_reg[4] ;
  wire cpu_rst_reg;
  wire cpu_rst_reg_0;
  wire [0:0]debug_wb_pc;
  wire [1:0]debug_wb_reg;
  wire decode_mem_read;
  wire fault_latched;
  wire fault_latched_reg;
  wire fault_latched_reg_0;
  wire [31:0]fault_latched_reg_1;
  wire i__carry__0_i_22_n_0;
  wire i__carry__0_i_23_n_0;
  wire i__carry__0_i_24_n_0;
  wire [5:0]i__carry__1_i_2;
  wire [31:0]i__carry__6_i_14;
  wire [31:0]i__carry__6_i_14_0;
  wire [25:0]i__carry__6_i_14_1;
  wire i__carry_i_27_n_0;
  wire i__carry_i_28_n_0;
  wire i__carry_i_29_n_0;
  wire i__carry_i_30_n_0;
  wire i__carry_i_31_n_0;
  wire [9:0]immediate;
  wire mem_reg_0_255_0_0_i_17_0;
  wire mem_reg_0_255_0_0_i_17_1;
  wire mem_reg_0_255_0_0_i_18_n_0;
  wire mem_reg_0_255_0_0_i_19_n_0;
  wire mem_reg_0_255_0_0_i_20_n_0;
  wire mem_reg_0_255_0_0_i_21_n_0;
  wire mem_reg_0_255_0_0_i_22_n_0;
  wire mem_reg_0_255_0_0_i_23_n_0;
  wire mem_reg_0_255_0_0_i_24_n_0;
  wire mem_reg_0_255_0_0_i_25_n_0;
  wire mem_reg_0_255_0_0_i_27_n_0;
  wire mem_reg_0_255_0_0_i_28_n_0;
  wire mem_reg_0_255_0_0_i_29_n_0;
  wire mem_reg_0_255_0_0_i_31_n_0;
  wire mem_reg_0_255_0_0_i_32_0;
  wire mem_reg_0_255_0_0_i_32_n_0;
  wire mem_reg_0_255_0_0_i_34_n_0;
  wire mem_reg_0_255_0_0_i_35_n_0;
  wire mem_reg_0_255_0_0_i_38_n_0;
  wire mem_reg_0_255_0_0_i_39_n_0;
  wire mem_reg_0_255_0_0_i_40_n_0;
  wire mem_reg_0_255_0_0_i_45_n_0;
  wire mem_reg_0_255_0_0_i_46_n_0;
  wire mem_reg_0_255_0_0_i_49_n_0;
  wire mem_reg_0_255_0_0_i_50_n_0;
  wire [3:0]mem_reg_0_255_0_0_i_9_0;
  wire mem_reg_0_255_10_10_i_14_n_0;
  wire mem_reg_0_255_10_10_i_15_n_0;
  wire mem_reg_0_255_11_11_i_8_n_0;
  wire mem_reg_0_255_11_11_i_9_n_0;
  wire mem_reg_0_255_12_12_i_6_n_0;
  wire mem_reg_0_255_13_13_i_8_n_0;
  wire mem_reg_0_255_13_13_i_9_n_0;
  wire mem_reg_0_255_14_14_i_8_n_0;
  wire mem_reg_0_255_14_14_i_9_n_0;
  wire mem_reg_0_255_15_15_i_8_n_0;
  wire mem_reg_0_255_15_15_i_9_n_0;
  wire mem_reg_0_255_16_16_i_8_n_0;
  wire mem_reg_0_255_16_16_i_9_n_0;
  wire [3:0]mem_reg_0_255_17_17_i_2_0;
  wire mem_reg_0_255_17_17_i_6_n_0;
  wire mem_reg_0_255_18_18_i_8_n_0;
  wire mem_reg_0_255_18_18_i_9_n_0;
  wire mem_reg_0_255_19_19_i_8_n_0;
  wire mem_reg_0_255_19_19_i_9_n_0;
  wire mem_reg_0_255_1_1_i_8_n_0;
  wire mem_reg_0_255_1_1_i_9_n_0;
  wire mem_reg_0_255_20_20_i_8_n_0;
  wire mem_reg_0_255_20_20_i_9_n_0;
  wire mem_reg_0_255_21_21_i_14_n_0;
  wire mem_reg_0_255_21_21_i_15_n_0;
  wire mem_reg_0_255_22_22_i_5_n_0;
  wire mem_reg_0_255_23_23_i_8_n_0;
  wire mem_reg_0_255_23_23_i_9_n_0;
  wire mem_reg_0_255_24_24_i_8_n_0;
  wire mem_reg_0_255_24_24_i_9_n_0;
  wire mem_reg_0_255_25_25_i_8_n_0;
  wire mem_reg_0_255_25_25_i_9_n_0;
  wire mem_reg_0_255_26_26_i_5_n_0;
  wire mem_reg_0_255_27_27_i_8_n_0;
  wire mem_reg_0_255_27_27_i_9_n_0;
  wire mem_reg_0_255_28_28_i_8_n_0;
  wire mem_reg_0_255_28_28_i_9_n_0;
  wire mem_reg_0_255_29_29_i_8_n_0;
  wire mem_reg_0_255_29_29_i_9_n_0;
  wire mem_reg_0_255_2_2_i_8_n_0;
  wire mem_reg_0_255_2_2_i_9_n_0;
  wire [26:0]mem_reg_0_255_30_30_i_1;
  wire [26:0]mem_reg_0_255_30_30_i_1_0;
  wire [26:0]mem_reg_0_255_30_30_i_6_0;
  wire [26:0]mem_reg_0_255_30_30_i_6_1;
  wire mem_reg_0_255_30_30_i_8_n_0;
  wire mem_reg_0_255_30_30_i_9_n_0;
  wire [4:0]mem_reg_0_255_31_31_i_1;
  wire [31:0]mem_reg_0_255_31_31_i_2_0;
  wire [31:0]mem_reg_0_255_31_31_i_2_1;
  wire [31:0]mem_reg_0_255_31_31_i_2_2;
  wire mem_reg_0_255_31_31_i_5_n_0;
  wire mem_reg_0_255_3_3_i_8_n_0;
  wire mem_reg_0_255_3_3_i_9_n_0;
  wire mem_reg_0_255_4_4_i_8_n_0;
  wire mem_reg_0_255_4_4_i_9_n_0;
  wire mem_reg_0_255_5_5_i_8_n_0;
  wire mem_reg_0_255_5_5_i_9_n_0;
  wire mem_reg_0_255_6_6_i_8_n_0;
  wire mem_reg_0_255_6_6_i_9_n_0;
  wire mem_reg_0_255_7_7_i_10_n_0;
  wire mem_reg_0_255_7_7_i_9_n_0;
  wire mem_reg_0_255_8_8_i_10_n_0;
  wire mem_reg_0_255_8_8_i_9_n_0;
  wire mem_reg_0_255_9_9_i_8_n_0;
  wire mem_reg_0_255_9_9_i_9_n_0;
  wire [9:0]next_pc0;
  wire p_0_in__0;
  wire p_2_in;
  wire p_4_in;
  wire \pc[0]_i_2_n_0 ;
  wire \pc[13]_i_2_n_0 ;
  wire \pc[13]_i_3_n_0 ;
  wire \pc[13]_i_4_n_0 ;
  wire \pc[13]_i_5_n_0 ;
  wire \pc[17]_i_2_n_0 ;
  wire \pc[17]_i_3_n_0 ;
  wire \pc[17]_i_4_n_0 ;
  wire \pc[17]_i_5_n_0 ;
  wire \pc[1]_i_2_n_0 ;
  wire \pc[1]_i_3_n_0 ;
  wire \pc[1]_i_4_n_0 ;
  wire \pc[1]_i_5_n_0 ;
  wire \pc[1]_i_6_n_0 ;
  wire \pc[21]_i_2_n_0 ;
  wire \pc[21]_i_3_n_0 ;
  wire \pc[21]_i_4_n_0 ;
  wire \pc[21]_i_5_n_0 ;
  wire \pc[25]_i_2_n_0 ;
  wire \pc[25]_i_3_n_0 ;
  wire \pc[25]_i_4_n_0 ;
  wire \pc[25]_i_5_n_0 ;
  wire \pc[29]_i_2_n_0 ;
  wire \pc[29]_i_3_n_0 ;
  wire \pc[29]_i_4_n_0 ;
  wire \pc[5]_i_2_n_0 ;
  wire \pc[5]_i_3_n_0 ;
  wire \pc[5]_i_4_n_0 ;
  wire \pc[5]_i_5_n_0 ;
  wire \pc[9]_i_2_n_0 ;
  wire \pc[9]_i_3_n_0 ;
  wire \pc[9]_i_4_n_0 ;
  wire \pc[9]_i_5_n_0 ;
  wire [2:0]\pc_reg[11]_0 ;
  wire [3:0]\pc_reg[11]_1 ;
  wire \pc_reg[13]_i_1_n_0 ;
  wire \pc_reg[13]_i_1_n_4 ;
  wire \pc_reg[13]_i_1_n_5 ;
  wire \pc_reg[13]_i_1_n_6 ;
  wire \pc_reg[13]_i_1_n_7 ;
  wire [3:0]\pc_reg[15]_0 ;
  wire [3:0]\pc_reg[15]_1 ;
  wire [3:0]\pc_reg[16]_0 ;
  wire \pc_reg[17]_i_1_n_0 ;
  wire \pc_reg[17]_i_1_n_4 ;
  wire \pc_reg[17]_i_1_n_5 ;
  wire \pc_reg[17]_i_1_n_6 ;
  wire \pc_reg[17]_i_1_n_7 ;
  wire [3:0]\pc_reg[19]_0 ;
  wire [3:0]\pc_reg[19]_1 ;
  wire \pc_reg[1]_i_1_n_0 ;
  wire \pc_reg[1]_i_1_n_4 ;
  wire \pc_reg[1]_i_1_n_5 ;
  wire \pc_reg[1]_i_1_n_6 ;
  wire \pc_reg[1]_i_1_n_7 ;
  wire [3:0]\pc_reg[20]_0 ;
  wire \pc_reg[21]_i_1_n_0 ;
  wire \pc_reg[21]_i_1_n_4 ;
  wire \pc_reg[21]_i_1_n_5 ;
  wire \pc_reg[21]_i_1_n_6 ;
  wire \pc_reg[21]_i_1_n_7 ;
  wire [3:0]\pc_reg[23]_0 ;
  wire [3:0]\pc_reg[23]_1 ;
  wire [3:0]\pc_reg[24]_0 ;
  wire \pc_reg[25]_i_1_n_0 ;
  wire \pc_reg[25]_i_1_n_4 ;
  wire \pc_reg[25]_i_1_n_5 ;
  wire \pc_reg[25]_i_1_n_6 ;
  wire \pc_reg[25]_i_1_n_7 ;
  wire [3:0]\pc_reg[27]_0 ;
  wire [3:0]\pc_reg[27]_1 ;
  wire [3:0]\pc_reg[28]_0 ;
  wire \pc_reg[29]_i_1_n_5 ;
  wire \pc_reg[29]_i_1_n_6 ;
  wire \pc_reg[29]_i_1_n_7 ;
  wire [2:0]\pc_reg[30]_0 ;
  wire \pc_reg[31]_0 ;
  wire [3:0]\pc_reg[31]_1 ;
  wire [3:0]\pc_reg[31]_2 ;
  wire [3:0]\pc_reg[3]_0 ;
  wire \pc_reg[5]_i_1_n_0 ;
  wire \pc_reg[5]_i_1_n_4 ;
  wire \pc_reg[5]_i_1_n_5 ;
  wire \pc_reg[5]_i_1_n_6 ;
  wire \pc_reg[5]_i_1_n_7 ;
  wire [3:0]\pc_reg[7]_0 ;
  wire [3:0]\pc_reg[8]_0 ;
  wire \pc_reg[9]_i_1_n_0 ;
  wire \pc_reg[9]_i_1_n_4 ;
  wire \pc_reg[9]_i_1_n_5 ;
  wire \pc_reg[9]_i_1_n_6 ;
  wire \pc_reg[9]_i_1_n_7 ;
  wire [31:0]read_data0;
  wire read_data1;
  wire \regs[27][31]_i_2_n_0 ;
  wire \regs[27][31]_i_3_n_0 ;
  wire \regs[31][0]_i_3_n_0 ;
  wire \regs[31][0]_i_5_n_0 ;
  wire \regs[31][0]_i_6_n_0 ;
  wire \regs[31][10]_i_4_n_0 ;
  wire \regs[31][10]_i_5_n_0 ;
  wire \regs[31][10]_i_6_n_0 ;
  wire \regs[31][11]_i_3_0 ;
  wire \regs[31][11]_i_3_1 ;
  wire \regs[31][11]_i_5_n_0 ;
  wire \regs[31][13]_i_3_n_0 ;
  wire \regs[31][13]_i_4_n_0 ;
  wire \regs[31][14]_i_3_n_0 ;
  wire \regs[31][14]_i_4_n_0 ;
  wire [3:0]\regs[31][15]_i_3_0 ;
  wire \regs[31][15]_i_3_n_0 ;
  wire \regs[31][15]_i_4_n_0 ;
  wire \regs[31][16]_i_3_n_0 ;
  wire \regs[31][16]_i_4_n_0 ;
  wire \regs[31][17]_i_3_n_0 ;
  wire \regs[31][17]_i_4_n_0 ;
  wire \regs[31][18]_i_3_n_0 ;
  wire \regs[31][18]_i_4_n_0 ;
  wire [3:0]\regs[31][19]_i_3_0 ;
  wire \regs[31][19]_i_3_n_0 ;
  wire \regs[31][19]_i_4_n_0 ;
  wire \regs[31][1]_i_3_n_0 ;
  wire \regs[31][1]_i_4_n_0 ;
  wire \regs[31][1]_i_5_n_0 ;
  wire \regs[31][20]_i_3_n_0 ;
  wire \regs[31][20]_i_4_n_0 ;
  wire \regs[31][21]_i_3_n_0 ;
  wire \regs[31][21]_i_4_n_0 ;
  wire \regs[31][22]_i_3_n_0 ;
  wire \regs[31][22]_i_4_n_0 ;
  wire [3:0]\regs[31][23]_i_3_0 ;
  wire \regs[31][23]_i_3_n_0 ;
  wire \regs[31][23]_i_4_n_0 ;
  wire \regs[31][24]_i_3_n_0 ;
  wire \regs[31][24]_i_4_n_0 ;
  wire \regs[31][25]_i_3_n_0 ;
  wire \regs[31][25]_i_4_n_0 ;
  wire \regs[31][26]_i_3_n_0 ;
  wire \regs[31][26]_i_4_n_0 ;
  wire [3:0]\regs[31][27]_i_3_0 ;
  wire \regs[31][27]_i_3_n_0 ;
  wire \regs[31][27]_i_4_n_0 ;
  wire \regs[31][28]_i_3_n_0 ;
  wire \regs[31][28]_i_4_n_0 ;
  wire \regs[31][29]_i_3_n_0 ;
  wire \regs[31][29]_i_4_n_0 ;
  wire \regs[31][30]_i_3_n_0 ;
  wire \regs[31][30]_i_4_n_0 ;
  wire [3:0]\regs[31][31]_i_10_0 ;
  wire \regs[31][31]_i_10_n_0 ;
  wire \regs[31][31]_i_22_n_0 ;
  wire \regs[31][31]_i_23_n_0 ;
  wire \regs[31][31]_i_24_n_0 ;
  wire \regs[31][31]_i_25_n_0 ;
  wire \regs[31][31]_i_26_n_0 ;
  wire \regs[31][31]_i_27_n_0 ;
  wire \regs[31][31]_i_28_n_0 ;
  wire \regs[31][31]_i_29_n_0 ;
  wire \regs[31][31]_i_30_n_0 ;
  wire \regs[31][31]_i_31_n_0 ;
  wire \regs[31][31]_i_3_n_0 ;
  wire \regs[31][31]_i_7_n_0 ;
  wire \regs[31][31]_i_8_n_0 ;
  wire [0:0]\regs_reg[1][7] ;
  wire [6:0]\regs_reg[1][9] ;
  wire \regs_reg[26][0] ;
  wire \regs_reg[26][10] ;
  wire \regs_reg[26][11] ;
  wire \regs_reg[26][13] ;
  wire \regs_reg[26][14] ;
  wire \regs_reg[26][15] ;
  wire \regs_reg[26][16] ;
  wire \regs_reg[26][18] ;
  wire \regs_reg[26][19] ;
  wire \regs_reg[26][1] ;
  wire \regs_reg[26][20] ;
  wire \regs_reg[26][21] ;
  wire \regs_reg[26][23] ;
  wire \regs_reg[26][24] ;
  wire \regs_reg[26][25] ;
  wire \regs_reg[26][27] ;
  wire \regs_reg[26][28] ;
  wire \regs_reg[26][29] ;
  wire \regs_reg[26][2] ;
  wire \regs_reg[26][30] ;
  wire \regs_reg[26][3] ;
  wire \regs_reg[26][4] ;
  wire \regs_reg[26][5] ;
  wire \regs_reg[26][6] ;
  wire \regs_reg[26][7] ;
  wire \regs_reg[26][8] ;
  wire \regs_reg[26][9] ;
  wire \regs_reg[30][0] ;
  wire \regs_reg[30][10] ;
  wire \regs_reg[30][11] ;
  wire \regs_reg[30][11]_0 ;
  wire \regs_reg[30][12] ;
  wire \regs_reg[30][13] ;
  wire \regs_reg[30][13]_0 ;
  wire \regs_reg[30][14] ;
  wire \regs_reg[30][14]_0 ;
  wire \regs_reg[30][15] ;
  wire \regs_reg[30][15]_0 ;
  wire \regs_reg[30][16] ;
  wire \regs_reg[30][16]_0 ;
  wire \regs_reg[30][17] ;
  wire \regs_reg[30][18] ;
  wire \regs_reg[30][18]_0 ;
  wire \regs_reg[30][19] ;
  wire \regs_reg[30][19]_0 ;
  wire \regs_reg[30][1] ;
  wire \regs_reg[30][20] ;
  wire \regs_reg[30][20]_0 ;
  wire \regs_reg[30][21] ;
  wire \regs_reg[30][21]_0 ;
  wire \regs_reg[30][22] ;
  wire \regs_reg[30][23] ;
  wire \regs_reg[30][23]_0 ;
  wire \regs_reg[30][24] ;
  wire \regs_reg[30][24]_0 ;
  wire \regs_reg[30][25] ;
  wire \regs_reg[30][25]_0 ;
  wire \regs_reg[30][26] ;
  wire \regs_reg[30][27] ;
  wire \regs_reg[30][27]_0 ;
  wire \regs_reg[30][28] ;
  wire \regs_reg[30][28]_0 ;
  wire \regs_reg[30][29] ;
  wire \regs_reg[30][29]_0 ;
  wire \regs_reg[30][2] ;
  wire \regs_reg[30][30] ;
  wire \regs_reg[30][30]_0 ;
  wire \regs_reg[30][31] ;
  wire [3:0]\regs_reg[30][31]_0 ;
  wire \regs_reg[30][3] ;
  wire \regs_reg[30][4] ;
  wire \regs_reg[30][5] ;
  wire \regs_reg[30][5]_0 ;
  wire \regs_reg[30][6] ;
  wire \regs_reg[30][6]_0 ;
  wire \regs_reg[30][7] ;
  wire \regs_reg[30][7]_0 ;
  wire \regs_reg[30][8] ;
  wire \regs_reg[30][8]_0 ;
  wire \regs_reg[30][9] ;
  wire \regs_reg[30][9]_0 ;
  wire [3:0]\regs_reg[31][11] ;
  wire \regs_reg[31][12] ;
  wire \regs_reg[31][17] ;
  wire \regs_reg[31][22] ;
  wire \regs_reg[31][26] ;
  wire \regs_reg[31][31] ;
  wire [0:0]\regs_reg[31][31]_i_4 ;
  wire [0:0]\regs_reg[31][31]_i_4_0 ;
  wire [0:0]\regs_reg[31][31]_i_4_1 ;
  wire [0:0]\regs_reg[31][31]_i_4_10 ;
  wire [0:0]\regs_reg[31][31]_i_4_11 ;
  wire [0:0]\regs_reg[31][31]_i_4_12 ;
  wire \regs_reg[31][31]_i_4_13 ;
  wire \regs_reg[31][31]_i_4_14 ;
  wire \regs_reg[31][31]_i_4_15 ;
  wire \regs_reg[31][31]_i_4_16 ;
  wire \regs_reg[31][31]_i_4_17 ;
  wire \regs_reg[31][31]_i_4_18 ;
  wire \regs_reg[31][31]_i_4_19 ;
  wire [0:0]\regs_reg[31][31]_i_4_2 ;
  wire \regs_reg[31][31]_i_4_20 ;
  wire \regs_reg[31][31]_i_4_21 ;
  wire \regs_reg[31][31]_i_4_22 ;
  wire \regs_reg[31][31]_i_4_23 ;
  wire \regs_reg[31][31]_i_4_24 ;
  wire \regs_reg[31][31]_i_4_25 ;
  wire \regs_reg[31][31]_i_4_26 ;
  wire \regs_reg[31][31]_i_4_27 ;
  wire \regs_reg[31][31]_i_4_28 ;
  wire \regs_reg[31][31]_i_4_29 ;
  wire [0:0]\regs_reg[31][31]_i_4_3 ;
  wire \regs_reg[31][31]_i_4_30 ;
  wire \regs_reg[31][31]_i_4_31 ;
  wire \regs_reg[31][31]_i_4_32 ;
  wire \regs_reg[31][31]_i_4_33 ;
  wire \regs_reg[31][31]_i_4_34 ;
  wire \regs_reg[31][31]_i_4_35 ;
  wire \regs_reg[31][31]_i_4_36 ;
  wire \regs_reg[31][31]_i_4_37 ;
  wire \regs_reg[31][31]_i_4_38 ;
  wire \regs_reg[31][31]_i_4_39 ;
  wire [0:0]\regs_reg[31][31]_i_4_4 ;
  wire \regs_reg[31][31]_i_4_40 ;
  wire \regs_reg[31][31]_i_4_41 ;
  wire \regs_reg[31][31]_i_4_42 ;
  wire \regs_reg[31][31]_i_4_43 ;
  wire \regs_reg[31][31]_i_4_44 ;
  wire [3:0]\^regs_reg[31][31]_i_4_45 ;
  wire [3:0]\regs_reg[31][31]_i_4_46 ;
  wire [3:0]\regs_reg[31][31]_i_4_47 ;
  wire [3:0]\regs_reg[31][31]_i_4_48 ;
  wire [3:0]\regs_reg[31][31]_i_4_49 ;
  wire [0:0]\regs_reg[31][31]_i_4_5 ;
  wire [3:0]\regs_reg[31][31]_i_4_50 ;
  wire [3:0]\regs_reg[31][31]_i_4_51 ;
  wire [3:0]\regs_reg[31][31]_i_4_52 ;
  wire [3:0]\regs_reg[31][31]_i_4_53 ;
  wire [0:0]\regs_reg[31][31]_i_4_6 ;
  wire [0:0]\regs_reg[31][31]_i_4_7 ;
  wire [0:0]\regs_reg[31][31]_i_4_8 ;
  wire [0:0]\regs_reg[31][31]_i_4_9 ;
  wire \regs_reg[3][0] ;
  wire \regs_reg[3][10] ;
  wire \regs_reg[3][11] ;
  wire \regs_reg[3][13] ;
  wire \regs_reg[3][14] ;
  wire \regs_reg[3][15] ;
  wire \regs_reg[3][16] ;
  wire \regs_reg[3][18] ;
  wire \regs_reg[3][19] ;
  wire \regs_reg[3][1] ;
  wire \regs_reg[3][20] ;
  wire \regs_reg[3][21] ;
  wire \regs_reg[3][23] ;
  wire \regs_reg[3][24] ;
  wire \regs_reg[3][25] ;
  wire \regs_reg[3][27] ;
  wire \regs_reg[3][28] ;
  wire \regs_reg[3][29] ;
  wire \regs_reg[3][2] ;
  wire \regs_reg[3][30] ;
  wire \regs_reg[3][3] ;
  wire \regs_reg[3][4] ;
  wire \regs_reg[3][5] ;
  wire \regs_reg[3][6] ;
  wire \regs_reg[3][7] ;
  wire \regs_reg[3][8] ;
  wire \regs_reg[3][9] ;
  wire [30:0]rs1_data;
  wire [0:0]rs1_data__0;
  wire [4:0]\status_buffer_reg[14][4] ;
  wire [1:1]\u_decoder/alu_operation__0 ;
  wire [1:0]virtual_key;
  wire \virtual_led_OBUF[6]_inst_i_4_n_0 ;
  wire \virtual_led_OBUF[6]_inst_i_5_n_0 ;
  wire \virtual_led_OBUF[6]_inst_i_6_n_0 ;
  wire \virtual_led_OBUF[6]_inst_i_7_n_0 ;
  wire \virtual_led_OBUF[6]_inst_i_8_n_0 ;
  wire [1:0]virtual_seg_OBUF;
  wire \virtual_seg_OBUF[37]_inst_i_10_n_0 ;
  wire \virtual_seg_OBUF[37]_inst_i_11_n_0 ;
  wire \virtual_seg_OBUF[37]_inst_i_12_n_0 ;
  wire \virtual_seg_OBUF[37]_inst_i_2_n_0 ;
  wire \virtual_seg_OBUF[37]_inst_i_5_n_0 ;
  wire \virtual_seg_OBUF[37]_inst_i_6_n_0 ;
  wire \virtual_seg_OBUF[37]_inst_i_7_n_0 ;
  wire \virtual_seg_OBUF[37]_inst_i_8_n_0 ;
  wire \virtual_seg_OBUF[37]_inst_i_9_n_0 ;
  wire \virtual_seg_OBUF[6]_inst_i_17_n_0 ;
  wire [0:0]\virtual_seg_OBUF[6]_inst_i_4 ;
  wire \virtual_seg_OBUF[7]_inst_i_2_n_0 ;
  wire \virtual_seg_OBUF[7]_inst_i_4_n_0 ;
  wire \virtual_seg_OBUF[7]_inst_i_5_n_0 ;
  wire \virtual_seg_OBUF[7]_inst_i_6_n_0 ;
  wire \virtual_seg_OBUF[7]_inst_i_7_n_0 ;
  wire \virtual_seg_OBUF[7]_inst_i_8_n_0 ;
  wire [6:0]virtual_sw;
  wire [7:0]word_address;
  wire [31:0]write_data;
  wire writeback_enable0;
  wire [2:0]\NLW_pc_reg[13]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_pc_reg[17]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_pc_reg[1]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_pc_reg[21]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_pc_reg[25]_i_1_CO_UNCONNECTED ;
  wire [3:0]\NLW_pc_reg[29]_i_1_CO_UNCONNECTED ;
  wire [3:3]\NLW_pc_reg[29]_i_1_O_UNCONNECTED ;
  wire [2:0]\NLW_pc_reg[5]_i_1_CO_UNCONNECTED ;
  wire [2:0]\NLW_pc_reg[9]_i_1_CO_UNCONNECTED ;

  assign \regs_reg[31][31]_i_4_45 [3:1] = \^regs_reg[31][31]_i_4_45 [3:1];
  assign \regs_reg[31][31]_i_4_45 [0] = alu_b__0[0];
  LUT2 #(
    .INIT(4'h6)) 
    branch_target_carry__0_i_1
       (.I0(\pc_reg[8]_0 [2]),
        .I1(immediate[9]),
        .O(\pc_reg[7]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    branch_target_carry__0_i_2
       (.I0(\pc_reg[8]_0 [1]),
        .I1(immediate[9]),
        .O(\pc_reg[7]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    branch_target_carry__0_i_3
       (.I0(\pc_reg[8]_0 [0]),
        .I1(immediate[9]),
        .O(\pc_reg[7]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    branch_target_carry__0_i_4
       (.I0(S[3]),
        .I1(immediate[9]),
        .O(\pc_reg[7]_0 [0]));
  LUT4 #(
    .INIT(16'h7F00)) 
    branch_target_carry__0_i_5
       (.I0(i__carry_i_27_n_0),
        .I1(i__carry_i_30_n_0),
        .I2(\virtual_led_OBUF[6]_inst_i_6_n_0 ),
        .I3(\regs_reg[31][31]_i_4_17 ),
        .O(immediate[9]));
  LUT5 #(
    .INIT(32'hA656A6A6)) 
    branch_target_carry__1_i_1
       (.I0(\pc_reg[11]_0 [2]),
        .I1(\regs_reg[31][31]_i_4_17 ),
        .I2(branch_target_carry_i_5_n_0),
        .I3(branch_target_carry_i_6_n_0),
        .I4(\regs_reg[31][31]_i_4_15 ),
        .O(\pc_reg[11]_1 [3]));
  LUT3 #(
    .INIT(8'h78)) 
    branch_target_carry__1_i_2
       (.I0(read_data1),
        .I1(DOADO[15]),
        .I2(\pc_reg[11]_0 [1]),
        .O(\pc_reg[11]_1 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    branch_target_carry__1_i_3
       (.I0(\pc_reg[11]_0 [0]),
        .I1(immediate[9]),
        .O(\pc_reg[11]_1 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    branch_target_carry__1_i_4
       (.I0(\pc_reg[8]_0 [3]),
        .I1(immediate[9]),
        .O(\pc_reg[11]_1 [0]));
  LUT2 #(
    .INIT(4'h6)) 
    branch_target_carry__2_i_1
       (.I0(\pc_reg[15]_0 [3]),
        .I1(immediate[9]),
        .O(\pc_reg[15]_1 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    branch_target_carry__2_i_2
       (.I0(\pc_reg[15]_0 [2]),
        .I1(immediate[9]),
        .O(\pc_reg[15]_1 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    branch_target_carry__2_i_3
       (.I0(\pc_reg[15]_0 [1]),
        .I1(immediate[9]),
        .O(\pc_reg[15]_1 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    branch_target_carry__2_i_4
       (.I0(\pc_reg[15]_0 [0]),
        .I1(immediate[9]),
        .O(\pc_reg[15]_1 [0]));
  LUT2 #(
    .INIT(4'h6)) 
    branch_target_carry__3_i_1
       (.I0(\pc_reg[19]_0 [3]),
        .I1(immediate[9]),
        .O(\pc_reg[19]_1 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    branch_target_carry__3_i_2
       (.I0(\pc_reg[19]_0 [2]),
        .I1(immediate[9]),
        .O(\pc_reg[19]_1 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    branch_target_carry__3_i_3
       (.I0(\pc_reg[19]_0 [1]),
        .I1(immediate[9]),
        .O(\pc_reg[19]_1 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    branch_target_carry__3_i_4
       (.I0(\pc_reg[19]_0 [0]),
        .I1(immediate[9]),
        .O(\pc_reg[19]_1 [0]));
  LUT2 #(
    .INIT(4'h6)) 
    branch_target_carry__4_i_1
       (.I0(\pc_reg[23]_0 [3]),
        .I1(immediate[9]),
        .O(\pc_reg[23]_1 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    branch_target_carry__4_i_2
       (.I0(\pc_reg[23]_0 [2]),
        .I1(immediate[9]),
        .O(\pc_reg[23]_1 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    branch_target_carry__4_i_3
       (.I0(\pc_reg[23]_0 [1]),
        .I1(immediate[9]),
        .O(\pc_reg[23]_1 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    branch_target_carry__4_i_4
       (.I0(\pc_reg[23]_0 [0]),
        .I1(immediate[9]),
        .O(\pc_reg[23]_1 [0]));
  LUT2 #(
    .INIT(4'h6)) 
    branch_target_carry__5_i_1
       (.I0(\pc_reg[27]_0 [3]),
        .I1(immediate[9]),
        .O(\pc_reg[27]_1 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    branch_target_carry__5_i_2
       (.I0(\pc_reg[27]_0 [2]),
        .I1(immediate[9]),
        .O(\pc_reg[27]_1 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    branch_target_carry__5_i_3
       (.I0(\pc_reg[27]_0 [1]),
        .I1(immediate[9]),
        .O(\pc_reg[27]_1 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    branch_target_carry__5_i_4
       (.I0(\pc_reg[27]_0 [0]),
        .I1(immediate[9]),
        .O(\pc_reg[27]_1 [0]));
  LUT2 #(
    .INIT(4'h6)) 
    branch_target_carry__6_i_1
       (.I0(\pc_reg[31]_0 ),
        .I1(immediate[9]),
        .O(\pc_reg[31]_1 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    branch_target_carry__6_i_2
       (.I0(\pc_reg[30]_0 [2]),
        .I1(immediate[9]),
        .O(\pc_reg[31]_1 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    branch_target_carry__6_i_3
       (.I0(\pc_reg[30]_0 [1]),
        .I1(immediate[9]),
        .O(\pc_reg[31]_1 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    branch_target_carry__6_i_4
       (.I0(\pc_reg[30]_0 [0]),
        .I1(immediate[9]),
        .O(\pc_reg[31]_1 [0]));
  LUT5 #(
    .INIT(32'h95A996AA)) 
    branch_target_carry_i_1
       (.I0(S[2]),
        .I1(branch_target_carry_i_5_n_0),
        .I2(branch_target_carry_i_6_n_0),
        .I3(\regs_reg[31][31]_i_4_16 ),
        .I4(\regs_reg[31][31]_i_4_17 ),
        .O(\pc_reg[3]_0 [3]));
  LUT6 #(
    .INIT(64'h95A9AAAA96AAAAAA)) 
    branch_target_carry_i_2
       (.I0(DI),
        .I1(branch_target_carry_i_5_n_0),
        .I2(branch_target_carry_i_6_n_0),
        .I3(DOADO[6]),
        .I4(read_data1),
        .I5(DOADO[14]),
        .O(\pc_reg[3]_0 [2]));
  LUT6 #(
    .INIT(64'h95A9AAAA96AAAAAA)) 
    branch_target_carry_i_3
       (.I0(S[0]),
        .I1(branch_target_carry_i_5_n_0),
        .I2(branch_target_carry_i_6_n_0),
        .I3(DOADO[5]),
        .I4(read_data1),
        .I5(DOADO[13]),
        .O(\pc_reg[3]_0 [1]));
  LUT5 #(
    .INIT(32'h999AA9AA)) 
    branch_target_carry_i_4
       (.I0(debug_wb_pc),
        .I1(branch_target_carry_i_5_n_0),
        .I2(branch_target_carry_i_6_n_0),
        .I3(\regs_reg[31][31]_i_4_16 ),
        .I4(\regs_reg[31][31]_i_4_15 ),
        .O(\pc_reg[3]_0 [0]));
  LUT2 #(
    .INIT(4'h8)) 
    branch_target_carry_i_5
       (.I0(i__carry_i_27_n_0),
        .I1(i__carry_i_30_n_0),
        .O(branch_target_carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    branch_target_carry_i_6
       (.I0(i__carry_i_30_n_0),
        .I1(\virtual_led_OBUF[6]_inst_i_6_n_0 ),
        .O(branch_target_carry_i_6_n_0));
  LUT6 #(
    .INIT(64'h00000000FEFEFEEE)) 
    fault_latched_i_1
       (.I0(fault_latched),
        .I1(\virtual_seg_OBUF[7]_inst_i_2_n_0 ),
        .I2(p_4_in),
        .I3(O[0]),
        .I4(O[1]),
        .I5(AR),
        .O(fault_latched_reg_0));
  LUT4 #(
    .INIT(16'h0400)) 
    i__carry__0_i_10
       (.I0(DOADO[11]),
        .I1(DOADO[10]),
        .I2(DOPADOP),
        .I3(read_data1),
        .O(\regs_reg[31][31]_i_4_30 ));
  LUT4 #(
    .INIT(16'h0400)) 
    i__carry__0_i_11
       (.I0(DOADO[10]),
        .I1(DOADO[11]),
        .I2(DOPADOP),
        .I3(read_data1),
        .O(\regs_reg[31][31]_i_4_31 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    i__carry__0_i_12
       (.I0(i__carry__0_i_22_n_0),
        .I1(i__carry__6_i_14_0[7]),
        .I2(i__carry__0_i_23_n_0),
        .I3(i__carry__6_i_14_1[2]),
        .I4(i__carry__6_i_14[7]),
        .I5(i__carry__0_i_24_n_0),
        .O(\regs_reg[30][7]_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    i__carry__0_i_14
       (.I0(i__carry__0_i_22_n_0),
        .I1(i__carry__6_i_14_0[6]),
        .I2(i__carry__0_i_23_n_0),
        .I3(i__carry__6_i_14_1[1]),
        .I4(i__carry__6_i_14[6]),
        .I5(i__carry__0_i_24_n_0),
        .O(\regs_reg[30][6]_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    i__carry__0_i_16
       (.I0(i__carry__0_i_22_n_0),
        .I1(i__carry__6_i_14_0[5]),
        .I2(i__carry__0_i_23_n_0),
        .I3(i__carry__6_i_14_1[0]),
        .I4(i__carry__6_i_14[5]),
        .I5(i__carry__0_i_24_n_0),
        .O(\regs_reg[30][5]_0 ));
  LUT5 #(
    .INIT(32'h10000000)) 
    i__carry__0_i_17
       (.I0(DOADO[10]),
        .I1(DOADO[11]),
        .I2(DOPADOP),
        .I3(read_data1),
        .I4(i__carry__1_i_2[4]),
        .O(\regs_reg[31][31]_i_4_43 ));
  LUT5 #(
    .INIT(32'h80000000)) 
    i__carry__0_i_19
       (.I0(read_data1),
        .I1(DOPADOP),
        .I2(DOADO[10]),
        .I3(DOADO[11]),
        .I4(i__carry__6_i_14[4]),
        .O(\regs_reg[31][31]_i_4_33 ));
  LUT4 #(
    .INIT(16'h1000)) 
    i__carry__0_i_21
       (.I0(DOADO[11]),
        .I1(DOADO[10]),
        .I2(DOPADOP),
        .I3(read_data1),
        .O(\regs_reg[31][31]_i_4_29 ));
  LUT4 #(
    .INIT(16'h4000)) 
    i__carry__0_i_22
       (.I0(DOADO[10]),
        .I1(DOADO[11]),
        .I2(DOPADOP),
        .I3(read_data1),
        .O(i__carry__0_i_22_n_0));
  LUT4 #(
    .INIT(16'h4000)) 
    i__carry__0_i_23
       (.I0(DOADO[11]),
        .I1(DOADO[10]),
        .I2(DOPADOP),
        .I3(read_data1),
        .O(i__carry__0_i_23_n_0));
  LUT4 #(
    .INIT(16'h8000)) 
    i__carry__0_i_24
       (.I0(DOADO[11]),
        .I1(DOADO[10]),
        .I2(DOPADOP),
        .I3(read_data1),
        .O(i__carry__0_i_24_n_0));
  LUT5 #(
    .INIT(32'hA695596A)) 
    i__carry__0_i_5
       (.I0(alu_operation),
        .I1(alu_src_imm),
        .I2(immediate[9]),
        .I3(write_data[7]),
        .I4(rs1_data[7]),
        .O(\regs_reg[31][31]_i_4_51 [3]));
  LUT5 #(
    .INIT(32'hA695596A)) 
    i__carry__0_i_6
       (.I0(alu_operation),
        .I1(alu_src_imm),
        .I2(immediate[9]),
        .I3(write_data[6]),
        .I4(rs1_data[6]),
        .O(\regs_reg[31][31]_i_4_51 [2]));
  LUT5 #(
    .INIT(32'hA695596A)) 
    i__carry__0_i_7
       (.I0(alu_operation),
        .I1(alu_src_imm),
        .I2(immediate[9]),
        .I3(write_data[5]),
        .I4(rs1_data[5]),
        .O(\regs_reg[31][31]_i_4_51 [1]));
  LUT5 #(
    .INIT(32'hB84747B8)) 
    i__carry__0_i_8
       (.I0(\regs_reg[31][31]_i_4_17 ),
        .I1(alu_src_imm),
        .I2(write_data[4]),
        .I3(alu_operation),
        .I4(rs1_data[4]),
        .O(\regs_reg[31][31]_i_4_51 [0]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    i__carry__1_i_10
       (.I0(i__carry__0_i_22_n_0),
        .I1(i__carry__6_i_14_0[11]),
        .I2(i__carry__0_i_23_n_0),
        .I3(i__carry__6_i_14_1[5]),
        .I4(i__carry__6_i_14[11]),
        .I5(i__carry__0_i_24_n_0),
        .O(\regs_reg[30][11]_0 ));
  LUT5 #(
    .INIT(32'h10000000)) 
    i__carry__1_i_11
       (.I0(DOADO[10]),
        .I1(DOADO[11]),
        .I2(DOPADOP),
        .I3(read_data1),
        .I4(i__carry__1_i_2[5]),
        .O(\regs_reg[31][31]_i_4_44 ));
  LUT5 #(
    .INIT(32'h80000000)) 
    i__carry__1_i_13
       (.I0(read_data1),
        .I1(DOPADOP),
        .I2(DOADO[10]),
        .I3(DOADO[11]),
        .I4(i__carry__6_i_14[10]),
        .O(\regs_reg[31][31]_i_4_34 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    i__carry__1_i_16
       (.I0(i__carry__0_i_22_n_0),
        .I1(i__carry__6_i_14_0[9]),
        .I2(i__carry__0_i_23_n_0),
        .I3(i__carry__6_i_14_1[4]),
        .I4(i__carry__6_i_14[9]),
        .I5(i__carry__0_i_24_n_0),
        .O(\regs_reg[30][9]_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    i__carry__1_i_18
       (.I0(i__carry__0_i_22_n_0),
        .I1(i__carry__6_i_14_0[8]),
        .I2(i__carry__0_i_23_n_0),
        .I3(i__carry__6_i_14_1[3]),
        .I4(i__carry__6_i_14[8]),
        .I5(i__carry__0_i_24_n_0),
        .O(\regs_reg[30][8]_0 ));
  LUT6 #(
    .INIT(64'h2F20FFFF2F200000)) 
    i__carry__1_i_19
       (.I0(\regs_reg[31][31]_i_4_15 ),
        .I1(branch_target_carry_i_6_n_0),
        .I2(branch_target_carry_i_5_n_0),
        .I3(\regs_reg[31][31]_i_4_17 ),
        .I4(alu_src_imm),
        .I5(write_data[11]),
        .O(alu_b__0[11]));
  LUT3 #(
    .INIT(8'h96)) 
    i__carry__1_i_5
       (.I0(alu_b__0[11]),
        .I1(alu_operation),
        .I2(rs1_data[11]),
        .O(\regs_reg[31][31]_i_4_46 [3]));
  LUT6 #(
    .INIT(64'h8F80707F707F8F80)) 
    i__carry__1_i_6
       (.I0(read_data1),
        .I1(DOADO[15]),
        .I2(alu_src_imm),
        .I3(write_data[10]),
        .I4(alu_operation),
        .I5(rs1_data[10]),
        .O(\regs_reg[31][31]_i_4_46 [2]));
  LUT5 #(
    .INIT(32'hA695596A)) 
    i__carry__1_i_7
       (.I0(alu_operation),
        .I1(alu_src_imm),
        .I2(immediate[9]),
        .I3(write_data[9]),
        .I4(rs1_data[9]),
        .O(\regs_reg[31][31]_i_4_46 [1]));
  LUT5 #(
    .INIT(32'hA695596A)) 
    i__carry__1_i_8
       (.I0(alu_operation),
        .I1(alu_src_imm),
        .I2(immediate[9]),
        .I3(write_data[8]),
        .I4(rs1_data[8]),
        .O(\regs_reg[31][31]_i_4_46 [0]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    i__carry__2_i_10
       (.I0(i__carry__0_i_22_n_0),
        .I1(i__carry__6_i_14_0[15]),
        .I2(i__carry__0_i_23_n_0),
        .I3(i__carry__6_i_14_1[9]),
        .I4(i__carry__6_i_14[15]),
        .I5(i__carry__0_i_24_n_0),
        .O(\regs_reg[30][15]_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    i__carry__2_i_12
       (.I0(i__carry__0_i_22_n_0),
        .I1(i__carry__6_i_14_0[14]),
        .I2(i__carry__0_i_23_n_0),
        .I3(i__carry__6_i_14_1[8]),
        .I4(i__carry__6_i_14[14]),
        .I5(i__carry__0_i_24_n_0),
        .O(\regs_reg[30][14]_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    i__carry__2_i_14
       (.I0(i__carry__0_i_22_n_0),
        .I1(i__carry__6_i_14_0[13]),
        .I2(i__carry__0_i_23_n_0),
        .I3(i__carry__6_i_14_1[7]),
        .I4(i__carry__6_i_14[13]),
        .I5(i__carry__0_i_24_n_0),
        .O(\regs_reg[30][13]_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    i__carry__2_i_16
       (.I0(i__carry__0_i_22_n_0),
        .I1(i__carry__6_i_14_0[12]),
        .I2(i__carry__0_i_23_n_0),
        .I3(i__carry__6_i_14_1[6]),
        .I4(i__carry__6_i_14[12]),
        .I5(i__carry__0_i_24_n_0),
        .O(\regs_reg[30][12] ));
  LUT5 #(
    .INIT(32'hA695596A)) 
    i__carry__2_i_5
       (.I0(alu_operation),
        .I1(alu_src_imm),
        .I2(immediate[9]),
        .I3(write_data[15]),
        .I4(rs1_data[15]),
        .O(\regs_reg[31][31]_i_4_50 [3]));
  LUT5 #(
    .INIT(32'hA695596A)) 
    i__carry__2_i_6
       (.I0(alu_operation),
        .I1(alu_src_imm),
        .I2(immediate[9]),
        .I3(write_data[14]),
        .I4(rs1_data[14]),
        .O(\regs_reg[31][31]_i_4_50 [2]));
  LUT5 #(
    .INIT(32'hA695596A)) 
    i__carry__2_i_7
       (.I0(alu_operation),
        .I1(alu_src_imm),
        .I2(immediate[9]),
        .I3(write_data[13]),
        .I4(rs1_data[13]),
        .O(\regs_reg[31][31]_i_4_50 [1]));
  LUT5 #(
    .INIT(32'hA695596A)) 
    i__carry__2_i_8
       (.I0(alu_operation),
        .I1(alu_src_imm),
        .I2(immediate[9]),
        .I3(write_data[12]),
        .I4(rs1_data[12]),
        .O(\regs_reg[31][31]_i_4_50 [0]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    i__carry__3_i_10
       (.I0(i__carry__0_i_22_n_0),
        .I1(i__carry__6_i_14_0[19]),
        .I2(i__carry__0_i_23_n_0),
        .I3(i__carry__6_i_14_1[13]),
        .I4(i__carry__6_i_14[19]),
        .I5(i__carry__0_i_24_n_0),
        .O(\regs_reg[30][19]_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    i__carry__3_i_12
       (.I0(i__carry__0_i_22_n_0),
        .I1(i__carry__6_i_14_0[18]),
        .I2(i__carry__0_i_23_n_0),
        .I3(i__carry__6_i_14_1[12]),
        .I4(i__carry__6_i_14[18]),
        .I5(i__carry__0_i_24_n_0),
        .O(\regs_reg[30][18]_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    i__carry__3_i_14
       (.I0(i__carry__0_i_22_n_0),
        .I1(i__carry__6_i_14_0[17]),
        .I2(i__carry__0_i_23_n_0),
        .I3(i__carry__6_i_14_1[11]),
        .I4(i__carry__6_i_14[17]),
        .I5(i__carry__0_i_24_n_0),
        .O(\regs_reg[30][17] ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    i__carry__3_i_16
       (.I0(i__carry__0_i_22_n_0),
        .I1(i__carry__6_i_14_0[16]),
        .I2(i__carry__0_i_23_n_0),
        .I3(i__carry__6_i_14_1[10]),
        .I4(i__carry__6_i_14[16]),
        .I5(i__carry__0_i_24_n_0),
        .O(\regs_reg[30][16]_0 ));
  LUT5 #(
    .INIT(32'hA695596A)) 
    i__carry__3_i_5
       (.I0(alu_operation),
        .I1(alu_src_imm),
        .I2(immediate[9]),
        .I3(write_data[19]),
        .I4(rs1_data[19]),
        .O(\regs_reg[31][31]_i_4_49 [3]));
  LUT5 #(
    .INIT(32'hA695596A)) 
    i__carry__3_i_6
       (.I0(alu_operation),
        .I1(alu_src_imm),
        .I2(immediate[9]),
        .I3(write_data[18]),
        .I4(rs1_data[18]),
        .O(\regs_reg[31][31]_i_4_49 [2]));
  LUT5 #(
    .INIT(32'hA695596A)) 
    i__carry__3_i_7
       (.I0(alu_operation),
        .I1(alu_src_imm),
        .I2(immediate[9]),
        .I3(write_data[17]),
        .I4(rs1_data[17]),
        .O(\regs_reg[31][31]_i_4_49 [1]));
  LUT5 #(
    .INIT(32'hA695596A)) 
    i__carry__3_i_8
       (.I0(alu_operation),
        .I1(alu_src_imm),
        .I2(immediate[9]),
        .I3(write_data[16]),
        .I4(rs1_data[16]),
        .O(\regs_reg[31][31]_i_4_49 [0]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    i__carry__4_i_10
       (.I0(i__carry__0_i_22_n_0),
        .I1(i__carry__6_i_14_0[23]),
        .I2(i__carry__0_i_23_n_0),
        .I3(i__carry__6_i_14_1[17]),
        .I4(i__carry__6_i_14[23]),
        .I5(i__carry__0_i_24_n_0),
        .O(\regs_reg[30][23]_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    i__carry__4_i_12
       (.I0(i__carry__0_i_22_n_0),
        .I1(i__carry__6_i_14_0[22]),
        .I2(i__carry__0_i_23_n_0),
        .I3(i__carry__6_i_14_1[16]),
        .I4(i__carry__6_i_14[22]),
        .I5(i__carry__0_i_24_n_0),
        .O(\regs_reg[30][22] ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    i__carry__4_i_14
       (.I0(i__carry__0_i_22_n_0),
        .I1(i__carry__6_i_14_0[21]),
        .I2(i__carry__0_i_23_n_0),
        .I3(i__carry__6_i_14_1[15]),
        .I4(i__carry__6_i_14[21]),
        .I5(i__carry__0_i_24_n_0),
        .O(\regs_reg[30][21]_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    i__carry__4_i_16
       (.I0(i__carry__0_i_22_n_0),
        .I1(i__carry__6_i_14_0[20]),
        .I2(i__carry__0_i_23_n_0),
        .I3(i__carry__6_i_14_1[14]),
        .I4(i__carry__6_i_14[20]),
        .I5(i__carry__0_i_24_n_0),
        .O(\regs_reg[30][20]_0 ));
  LUT5 #(
    .INIT(32'hA695596A)) 
    i__carry__4_i_5
       (.I0(alu_operation),
        .I1(alu_src_imm),
        .I2(immediate[9]),
        .I3(write_data[23]),
        .I4(rs1_data[23]),
        .O(\regs_reg[31][31]_i_4_48 [3]));
  LUT5 #(
    .INIT(32'hA695596A)) 
    i__carry__4_i_6
       (.I0(alu_operation),
        .I1(alu_src_imm),
        .I2(immediate[9]),
        .I3(write_data[22]),
        .I4(rs1_data[22]),
        .O(\regs_reg[31][31]_i_4_48 [2]));
  LUT5 #(
    .INIT(32'hA695596A)) 
    i__carry__4_i_7
       (.I0(alu_operation),
        .I1(alu_src_imm),
        .I2(immediate[9]),
        .I3(write_data[21]),
        .I4(rs1_data[21]),
        .O(\regs_reg[31][31]_i_4_48 [1]));
  LUT5 #(
    .INIT(32'hA695596A)) 
    i__carry__4_i_8
       (.I0(alu_operation),
        .I1(alu_src_imm),
        .I2(immediate[9]),
        .I3(write_data[20]),
        .I4(rs1_data[20]),
        .O(\regs_reg[31][31]_i_4_48 [0]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    i__carry__5_i_10
       (.I0(i__carry__0_i_22_n_0),
        .I1(i__carry__6_i_14_0[27]),
        .I2(i__carry__0_i_23_n_0),
        .I3(i__carry__6_i_14_1[21]),
        .I4(i__carry__6_i_14[27]),
        .I5(i__carry__0_i_24_n_0),
        .O(\regs_reg[30][27]_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    i__carry__5_i_12
       (.I0(i__carry__0_i_22_n_0),
        .I1(i__carry__6_i_14_0[26]),
        .I2(i__carry__0_i_23_n_0),
        .I3(i__carry__6_i_14_1[20]),
        .I4(i__carry__6_i_14[26]),
        .I5(i__carry__0_i_24_n_0),
        .O(\regs_reg[30][26] ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    i__carry__5_i_14
       (.I0(i__carry__0_i_22_n_0),
        .I1(i__carry__6_i_14_0[25]),
        .I2(i__carry__0_i_23_n_0),
        .I3(i__carry__6_i_14_1[19]),
        .I4(i__carry__6_i_14[25]),
        .I5(i__carry__0_i_24_n_0),
        .O(\regs_reg[30][25]_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    i__carry__5_i_16
       (.I0(i__carry__0_i_22_n_0),
        .I1(i__carry__6_i_14_0[24]),
        .I2(i__carry__0_i_23_n_0),
        .I3(i__carry__6_i_14_1[18]),
        .I4(i__carry__6_i_14[24]),
        .I5(i__carry__0_i_24_n_0),
        .O(\regs_reg[30][24]_0 ));
  LUT5 #(
    .INIT(32'hA695596A)) 
    i__carry__5_i_5
       (.I0(alu_operation),
        .I1(alu_src_imm),
        .I2(immediate[9]),
        .I3(write_data[27]),
        .I4(rs1_data[27]),
        .O(\regs_reg[31][31]_i_4_47 [3]));
  LUT5 #(
    .INIT(32'hA695596A)) 
    i__carry__5_i_6
       (.I0(alu_operation),
        .I1(alu_src_imm),
        .I2(immediate[9]),
        .I3(write_data[26]),
        .I4(rs1_data[26]),
        .O(\regs_reg[31][31]_i_4_47 [2]));
  LUT5 #(
    .INIT(32'hA695596A)) 
    i__carry__5_i_7
       (.I0(alu_operation),
        .I1(alu_src_imm),
        .I2(immediate[9]),
        .I3(write_data[25]),
        .I4(rs1_data[25]),
        .O(\regs_reg[31][31]_i_4_47 [1]));
  LUT5 #(
    .INIT(32'hA695596A)) 
    i__carry__5_i_8
       (.I0(alu_operation),
        .I1(alu_src_imm),
        .I2(immediate[9]),
        .I3(write_data[24]),
        .I4(rs1_data[24]),
        .O(\regs_reg[31][31]_i_4_47 [0]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    i__carry__6_i_11
       (.I0(i__carry__0_i_22_n_0),
        .I1(i__carry__6_i_14_0[29]),
        .I2(i__carry__0_i_23_n_0),
        .I3(i__carry__6_i_14_1[23]),
        .I4(i__carry__6_i_14[29]),
        .I5(i__carry__0_i_24_n_0),
        .O(\regs_reg[30][29]_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    i__carry__6_i_13
       (.I0(i__carry__0_i_22_n_0),
        .I1(i__carry__6_i_14_0[28]),
        .I2(i__carry__0_i_23_n_0),
        .I3(i__carry__6_i_14_1[22]),
        .I4(i__carry__6_i_14[28]),
        .I5(i__carry__0_i_24_n_0),
        .O(\regs_reg[30][28]_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    i__carry__6_i_16
       (.I0(i__carry__0_i_22_n_0),
        .I1(i__carry__6_i_14_0[31]),
        .I2(i__carry__0_i_23_n_0),
        .I3(i__carry__6_i_14_1[25]),
        .I4(i__carry__6_i_14[31]),
        .I5(i__carry__0_i_24_n_0),
        .O(\regs_reg[30][31] ));
  LUT5 #(
    .INIT(32'hCA3535CA)) 
    i__carry__6_i_4
       (.I0(write_data[31]),
        .I1(immediate[9]),
        .I2(alu_src_imm),
        .I3(alu_operation),
        .I4(rs1_data__0),
        .O(\regs_reg[30][31]_0 [3]));
  LUT5 #(
    .INIT(32'hA695596A)) 
    i__carry__6_i_5
       (.I0(alu_operation),
        .I1(alu_src_imm),
        .I2(immediate[9]),
        .I3(write_data[30]),
        .I4(rs1_data[30]),
        .O(\regs_reg[30][31]_0 [2]));
  LUT5 #(
    .INIT(32'hA695596A)) 
    i__carry__6_i_6
       (.I0(alu_operation),
        .I1(alu_src_imm),
        .I2(immediate[9]),
        .I3(write_data[29]),
        .I4(rs1_data[29]),
        .O(\regs_reg[30][31]_0 [1]));
  LUT5 #(
    .INIT(32'hA695596A)) 
    i__carry__6_i_7
       (.I0(alu_operation),
        .I1(alu_src_imm),
        .I2(immediate[9]),
        .I3(write_data[28]),
        .I4(rs1_data[28]),
        .O(\regs_reg[30][31]_0 [0]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    i__carry__6_i_9
       (.I0(i__carry__0_i_22_n_0),
        .I1(i__carry__6_i_14_0[30]),
        .I2(i__carry__0_i_23_n_0),
        .I3(i__carry__6_i_14_1[24]),
        .I4(i__carry__6_i_14[30]),
        .I5(i__carry__0_i_24_n_0),
        .O(\regs_reg[30][30]_0 ));
  LUT4 #(
    .INIT(16'h0800)) 
    i__carry_i_10
       (.I0(DOADO[11]),
        .I1(DOADO[10]),
        .I2(DOPADOP),
        .I3(read_data1),
        .O(\regs_reg[31][31]_i_4_32 ));
  LUT5 #(
    .INIT(32'h10000000)) 
    i__carry_i_11
       (.I0(DOADO[10]),
        .I1(DOADO[11]),
        .I2(DOPADOP),
        .I3(read_data1),
        .I4(i__carry__1_i_2[0]),
        .O(\regs_reg[31][31]_i_4_39 ));
  LUT5 #(
    .INIT(32'h80000000)) 
    i__carry_i_13
       (.I0(read_data1),
        .I1(DOPADOP),
        .I2(DOADO[10]),
        .I3(DOADO[11]),
        .I4(i__carry__6_i_14[0]),
        .O(\regs_reg[31][31]_i_4_36 ));
  LUT5 #(
    .INIT(32'h10000000)) 
    i__carry_i_15
       (.I0(DOADO[10]),
        .I1(DOADO[11]),
        .I2(DOPADOP),
        .I3(read_data1),
        .I4(i__carry__1_i_2[3]),
        .O(\regs_reg[31][31]_i_4_42 ));
  LUT5 #(
    .INIT(32'h80000000)) 
    i__carry_i_17
       (.I0(read_data1),
        .I1(DOPADOP),
        .I2(DOADO[10]),
        .I3(DOADO[11]),
        .I4(i__carry__6_i_14[3]),
        .O(\regs_reg[31][31]_i_4_35 ));
  LUT5 #(
    .INIT(32'h10000000)) 
    i__carry_i_19
       (.I0(DOADO[10]),
        .I1(DOADO[11]),
        .I2(DOPADOP),
        .I3(read_data1),
        .I4(i__carry__1_i_2[2]),
        .O(\regs_reg[31][31]_i_4_41 ));
  LUT5 #(
    .INIT(32'h80000000)) 
    i__carry_i_21
       (.I0(read_data1),
        .I1(DOPADOP),
        .I2(DOADO[10]),
        .I3(DOADO[11]),
        .I4(i__carry__6_i_14[2]),
        .O(\regs_reg[31][31]_i_4_38 ));
  LUT5 #(
    .INIT(32'h10000000)) 
    i__carry_i_23
       (.I0(DOADO[10]),
        .I1(DOADO[11]),
        .I2(DOPADOP),
        .I3(read_data1),
        .I4(i__carry__1_i_2[1]),
        .O(\regs_reg[31][31]_i_4_40 ));
  LUT5 #(
    .INIT(32'h80000000)) 
    i__carry_i_25
       (.I0(read_data1),
        .I1(DOPADOP),
        .I2(DOADO[10]),
        .I3(DOADO[11]),
        .I4(i__carry__6_i_14[1]),
        .O(\regs_reg[31][31]_i_4_37 ));
  LUT6 #(
    .INIT(64'h0000000000000040)) 
    i__carry_i_27
       (.I0(DOADO[1]),
        .I1(DOADO[3]),
        .I2(read_data1),
        .I3(DOADO[8]),
        .I4(DOADO[7]),
        .I5(DOADO[9]),
        .O(i__carry_i_27_n_0));
  LUT5 #(
    .INIT(32'h00400000)) 
    i__carry_i_28
       (.I0(DOADO[15]),
        .I1(DOADO[9]),
        .I2(read_data1),
        .I3(DOADO[3]),
        .I4(DOADO[8]),
        .O(i__carry_i_28_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i__carry_i_29
       (.I0(read_data1),
        .I1(DOADO[1]),
        .O(i__carry_i_29_n_0));
  LUT4 #(
    .INIT(16'h0800)) 
    i__carry_i_30
       (.I0(DOADO[2]),
        .I1(read_data1),
        .I2(DOPADOP),
        .I3(DOADO[0]),
        .O(i__carry_i_30_n_0));
  LUT5 #(
    .INIT(32'h00000400)) 
    i__carry_i_31
       (.I0(DOADO[8]),
        .I1(DOADO[15]),
        .I2(DOADO[9]),
        .I3(read_data1),
        .I4(DOADO[3]),
        .O(i__carry_i_31_n_0));
  LUT6 #(
    .INIT(64'h0CCAFFFF0CCA0000)) 
    i__carry_i_32
       (.I0(\regs_reg[31][31]_i_4_17 ),
        .I1(\regs_reg[31][31]_i_4_16 ),
        .I2(branch_target_carry_i_6_n_0),
        .I3(branch_target_carry_i_5_n_0),
        .I4(alu_src_imm),
        .I5(write_data[3]),
        .O(alu_b__0[3]));
  LUT5 #(
    .INIT(32'h00C0C088)) 
    i__carry_i_33
       (.I0(DOADO[13]),
        .I1(read_data1),
        .I2(DOADO[5]),
        .I3(branch_target_carry_i_6_n_0),
        .I4(branch_target_carry_i_5_n_0),
        .O(immediate[1]));
  LUT6 #(
    .INIT(64'h00ACFFFF00AC0000)) 
    i__carry_i_34
       (.I0(\regs_reg[31][31]_i_4_15 ),
        .I1(\regs_reg[31][31]_i_4_16 ),
        .I2(branch_target_carry_i_6_n_0),
        .I3(branch_target_carry_i_5_n_0),
        .I4(alu_src_imm),
        .I5(write_data[0]),
        .O(alu_b__0[0]));
  LUT6 #(
    .INIT(64'hAFAA0000AEAA0000)) 
    i__carry_i_5
       (.I0(i__carry_i_27_n_0),
        .I1(i__carry_i_28_n_0),
        .I2(DOADO[7]),
        .I3(i__carry_i_29_n_0),
        .I4(i__carry_i_30_n_0),
        .I5(i__carry_i_31_n_0),
        .O(alu_operation));
  LUT3 #(
    .INIT(8'h96)) 
    i__carry_i_6
       (.I0(alu_b__0[3]),
        .I1(alu_operation),
        .I2(rs1_data[3]),
        .O(\^regs_reg[31][31]_i_4_45 [3]));
  LUT5 #(
    .INIT(32'hB84747B8)) 
    i__carry_i_7
       (.I0(immediate[2]),
        .I1(alu_src_imm),
        .I2(write_data[2]),
        .I3(alu_operation),
        .I4(rs1_data[2]),
        .O(\^regs_reg[31][31]_i_4_45 [2]));
  LUT5 #(
    .INIT(32'hB84747B8)) 
    i__carry_i_8
       (.I0(immediate[1]),
        .I1(alu_src_imm),
        .I2(write_data[1]),
        .I3(alu_operation),
        .I4(rs1_data[1]),
        .O(\^regs_reg[31][31]_i_4_45 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    \last_wb_reg[0]_i_1 
       (.I0(read_data1),
        .I1(DOADO[4]),
        .O(\regs_reg[31][31]_i_4_15 ));
  LUT2 #(
    .INIT(4'h8)) 
    \last_wb_reg[1]_i_1 
       (.I0(read_data1),
        .I1(DOADO[5]),
        .O(debug_wb_reg[0]));
  LUT2 #(
    .INIT(4'h8)) 
    \last_wb_reg[2]_i_1 
       (.I0(read_data1),
        .I1(DOADO[6]),
        .O(debug_wb_reg[1]));
  LUT2 #(
    .INIT(4'h8)) 
    \last_wb_reg[3]_i_1 
       (.I0(read_data1),
        .I1(DOADO[12]),
        .O(\regs_reg[31][31]_i_4_16 ));
  LUT2 #(
    .INIT(4'h8)) 
    \last_wb_reg[4]_i_1 
       (.I0(read_data1),
        .I1(DOPADOP),
        .O(\regs_reg[31][31]_i_4_17 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFC0CA808)) 
    mem_reg_0_255_0_0_i_10
       (.I0(mem_reg_0_255_0_0_i_27_n_0),
        .I1(write_data[2]),
        .I2(alu_src_imm),
        .I3(immediate[2]),
        .I4(mem_reg_0_255_0_0_i_34_n_0),
        .I5(mem_reg_0_255_0_0_i_35_n_0),
        .O(A[0]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_0_0_i_12
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[0]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[0]),
        .I4(mem_reg_0_255_31_31_i_2_2[0]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][0] ));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_0_0_i_13
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[0]),
        .O(\regs_reg[30][0] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_0_0_i_15
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[0]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[0]),
        .I4(mem_reg_0_255_0_0_i_45_n_0),
        .I5(mem_reg_0_255_0_0_i_46_n_0),
        .O(\regs_reg[3][0] ));
  LUT5 #(
    .INIT(32'h00000080)) 
    mem_reg_0_255_0_0_i_17
       (.I0(fault_latched_reg),
        .I1(i__carry_i_30_n_0),
        .I2(\virtual_led_OBUF[6]_inst_i_6_n_0 ),
        .I3(\regs[31][31]_i_7_n_0 ),
        .I4(\regs[31][31]_i_8_n_0 ),
        .O(p_0_in__0));
  LUT3 #(
    .INIT(8'h04)) 
    mem_reg_0_255_0_0_i_18
       (.I0(alu_operation),
        .I1(\u_decoder/alu_operation__0 ),
        .I2(alu_src_imm),
        .O(mem_reg_0_255_0_0_i_18_n_0));
  LUT5 #(
    .INIT(32'hCA0A0A0A)) 
    mem_reg_0_255_0_0_i_19
       (.I0(\regs_reg[31][11] [1]),
        .I1(alu_operation),
        .I2(\u_decoder/alu_operation__0 ),
        .I3(alu_src_imm),
        .I4(immediate[9]),
        .O(mem_reg_0_255_0_0_i_19_n_0));
  LUT3 #(
    .INIT(8'h02)) 
    mem_reg_0_255_0_0_i_2
       (.I0(p_0_in__0),
        .I1(word_address[7]),
        .I2(\regs_reg[31][31]_i_4_14 ),
        .O(\regs[31][11]_i_3_0 ));
  LUT4 #(
    .INIT(16'hF080)) 
    mem_reg_0_255_0_0_i_20
       (.I0(alu_src_imm),
        .I1(immediate[9]),
        .I2(\u_decoder/alu_operation__0 ),
        .I3(alu_operation),
        .O(mem_reg_0_255_0_0_i_20_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    mem_reg_0_255_0_0_i_21
       (.I0(mem_reg_0_255_0_0_i_27_n_0),
        .I1(alu_src_imm),
        .O(mem_reg_0_255_0_0_i_21_n_0));
  LUT5 #(
    .INIT(32'hCA0A0A0A)) 
    mem_reg_0_255_0_0_i_22
       (.I0(\regs_reg[31][11] [0]),
        .I1(alu_operation),
        .I2(\u_decoder/alu_operation__0 ),
        .I3(alu_src_imm),
        .I4(immediate[9]),
        .O(mem_reg_0_255_0_0_i_22_n_0));
  LUT5 #(
    .INIT(32'hCA0A0A0A)) 
    mem_reg_0_255_0_0_i_23
       (.I0(mem_reg_0_255_17_17_i_2_0[3]),
        .I1(alu_operation),
        .I2(\u_decoder/alu_operation__0 ),
        .I3(alu_src_imm),
        .I4(immediate[9]),
        .O(mem_reg_0_255_0_0_i_23_n_0));
  LUT5 #(
    .INIT(32'hCA0A0A0A)) 
    mem_reg_0_255_0_0_i_24
       (.I0(mem_reg_0_255_17_17_i_2_0[2]),
        .I1(alu_operation),
        .I2(\u_decoder/alu_operation__0 ),
        .I3(alu_src_imm),
        .I4(immediate[9]),
        .O(mem_reg_0_255_0_0_i_24_n_0));
  LUT5 #(
    .INIT(32'hCA0A0A0A)) 
    mem_reg_0_255_0_0_i_25
       (.I0(mem_reg_0_255_17_17_i_2_0[1]),
        .I1(alu_operation),
        .I2(\u_decoder/alu_operation__0 ),
        .I3(alu_src_imm),
        .I4(immediate[9]),
        .O(mem_reg_0_255_0_0_i_25_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    mem_reg_0_255_0_0_i_26
       (.I0(\virtual_led_OBUF[6]_inst_i_6_n_0 ),
        .I1(\virtual_led_OBUF[6]_inst_i_4_n_0 ),
        .O(alu_src_imm));
  LUT6 #(
    .INIT(64'hFFC8000000000000)) 
    mem_reg_0_255_0_0_i_27
       (.I0(i__carry_i_31_n_0),
        .I1(mem_reg_0_255_0_0_i_49_n_0),
        .I2(i__carry_i_28_n_0),
        .I3(i__carry_i_27_n_0),
        .I4(i__carry_i_30_n_0),
        .I5(mem_reg_0_255_0_0_i_50_n_0),
        .O(mem_reg_0_255_0_0_i_27_n_0));
  LUT3 #(
    .INIT(8'h20)) 
    mem_reg_0_255_0_0_i_28
       (.I0(rs1_data[4]),
        .I1(alu_operation),
        .I2(\u_decoder/alu_operation__0 ),
        .O(mem_reg_0_255_0_0_i_28_n_0));
  LUT4 #(
    .INIT(16'hC0AA)) 
    mem_reg_0_255_0_0_i_29
       (.I0(mem_reg_0_255_17_17_i_2_0[0]),
        .I1(rs1_data[4]),
        .I2(alu_operation),
        .I3(\u_decoder/alu_operation__0 ),
        .O(mem_reg_0_255_0_0_i_29_n_0));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    mem_reg_0_255_0_0_i_3
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(mem_reg_0_255_0_0_i_19_n_0),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[9]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[9]),
        .O(A[6]));
  LUT4 #(
    .INIT(16'h0CCA)) 
    mem_reg_0_255_0_0_i_30
       (.I0(\regs_reg[31][31]_i_4_17 ),
        .I1(\regs_reg[31][31]_i_4_16 ),
        .I2(branch_target_carry_i_6_n_0),
        .I3(branch_target_carry_i_5_n_0),
        .O(immediate[3]));
  LUT3 #(
    .INIT(8'h20)) 
    mem_reg_0_255_0_0_i_31
       (.I0(rs1_data[3]),
        .I1(alu_operation),
        .I2(\u_decoder/alu_operation__0 ),
        .O(mem_reg_0_255_0_0_i_31_n_0));
  LUT4 #(
    .INIT(16'hC0AA)) 
    mem_reg_0_255_0_0_i_32
       (.I0(mem_reg_0_255_0_0_i_9_0[3]),
        .I1(rs1_data[3]),
        .I2(alu_operation),
        .I3(\u_decoder/alu_operation__0 ),
        .O(mem_reg_0_255_0_0_i_32_n_0));
  LUT5 #(
    .INIT(32'h00C0C088)) 
    mem_reg_0_255_0_0_i_33
       (.I0(DOADO[14]),
        .I1(read_data1),
        .I2(DOADO[6]),
        .I3(branch_target_carry_i_6_n_0),
        .I4(branch_target_carry_i_5_n_0),
        .O(immediate[2]));
  LUT3 #(
    .INIT(8'h20)) 
    mem_reg_0_255_0_0_i_34
       (.I0(rs1_data[2]),
        .I1(alu_operation),
        .I2(\u_decoder/alu_operation__0 ),
        .O(mem_reg_0_255_0_0_i_34_n_0));
  LUT4 #(
    .INIT(16'hC0AA)) 
    mem_reg_0_255_0_0_i_35
       (.I0(mem_reg_0_255_0_0_i_9_0[2]),
        .I1(rs1_data[2]),
        .I2(alu_operation),
        .I3(\u_decoder/alu_operation__0 ),
        .O(mem_reg_0_255_0_0_i_35_n_0));
  LUT5 #(
    .INIT(32'h40000000)) 
    mem_reg_0_255_0_0_i_36
       (.I0(DOADO[14]),
        .I1(DOADO[13]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .O(\regs_reg[31][31]_i_4_19 ));
  LUT5 #(
    .INIT(32'h80000000)) 
    mem_reg_0_255_0_0_i_37
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .O(\regs_reg[31][31]_i_4_18 ));
  LUT5 #(
    .INIT(32'h04000000)) 
    mem_reg_0_255_0_0_i_38
       (.I0(DOADO[14]),
        .I1(DOADO[13]),
        .I2(DOADO[12]),
        .I3(DOPADOP),
        .I4(read_data1),
        .O(mem_reg_0_255_0_0_i_38_n_0));
  LUT5 #(
    .INIT(32'h00080000)) 
    mem_reg_0_255_0_0_i_39
       (.I0(DOADO[14]),
        .I1(DOADO[13]),
        .I2(DOADO[12]),
        .I3(DOPADOP),
        .I4(read_data1),
        .O(mem_reg_0_255_0_0_i_39_n_0));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    mem_reg_0_255_0_0_i_4
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(mem_reg_0_255_0_0_i_22_n_0),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[8]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[8]),
        .O(A[5]));
  LUT5 #(
    .INIT(32'h00400000)) 
    mem_reg_0_255_0_0_i_40
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .O(mem_reg_0_255_0_0_i_40_n_0));
  LUT5 #(
    .INIT(32'h40000000)) 
    mem_reg_0_255_0_0_i_41
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .O(\regs_reg[31][31]_i_4_27 ));
  LUT4 #(
    .INIT(16'h0400)) 
    mem_reg_0_255_0_0_i_42
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(DOADO[12]),
        .I3(read_data1),
        .O(\regs_reg[31][31]_i_4_28 ));
  LUT5 #(
    .INIT(32'h00400000)) 
    mem_reg_0_255_0_0_i_43
       (.I0(DOADO[14]),
        .I1(DOADO[13]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .O(\regs_reg[31][31]_i_4_22 ));
  LUT5 #(
    .INIT(32'h00100000)) 
    mem_reg_0_255_0_0_i_44
       (.I0(DOADO[14]),
        .I1(DOADO[13]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .O(\regs_reg[31][31]_i_4_23 ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_0_0_i_45
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[0]),
        .O(mem_reg_0_255_0_0_i_45_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_0_0_i_46
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[0]),
        .O(mem_reg_0_255_0_0_i_46_n_0));
  LUT5 #(
    .INIT(32'h10000000)) 
    mem_reg_0_255_0_0_i_47
       (.I0(DOADO[14]),
        .I1(DOADO[13]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .O(\regs_reg[31][31]_i_4_24 ));
  LUT5 #(
    .INIT(32'h00040000)) 
    mem_reg_0_255_0_0_i_48
       (.I0(DOADO[14]),
        .I1(DOADO[13]),
        .I2(DOADO[12]),
        .I3(DOPADOP),
        .I4(read_data1),
        .O(\regs_reg[31][31]_i_4_20 ));
  LUT6 #(
    .INIT(64'h0040000000000000)) 
    mem_reg_0_255_0_0_i_49
       (.I0(DOADO[7]),
        .I1(DOADO[1]),
        .I2(DOADO[0]),
        .I3(DOPADOP),
        .I4(read_data1),
        .I5(DOADO[2]),
        .O(mem_reg_0_255_0_0_i_49_n_0));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    mem_reg_0_255_0_0_i_5
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(mem_reg_0_255_0_0_i_23_n_0),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[7]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[7]),
        .O(\regs_reg[1][7] ));
  LUT6 #(
    .INIT(64'h0000400000000000)) 
    mem_reg_0_255_0_0_i_50
       (.I0(DOADO[15]),
        .I1(DOADO[1]),
        .I2(DOADO[9]),
        .I3(read_data1),
        .I4(DOADO[3]),
        .I5(DOADO[8]),
        .O(mem_reg_0_255_0_0_i_50_n_0));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    mem_reg_0_255_0_0_i_6
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(mem_reg_0_255_0_0_i_24_n_0),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[6]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[6]),
        .O(A[3]));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    mem_reg_0_255_0_0_i_7
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(mem_reg_0_255_0_0_i_25_n_0),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[5]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[5]),
        .O(A[2]));
  LUT6 #(
    .INIT(64'hFFFFFFFFBB88B080)) 
    mem_reg_0_255_0_0_i_8
       (.I0(\regs_reg[31][31]_i_4_17 ),
        .I1(alu_src_imm),
        .I2(mem_reg_0_255_0_0_i_27_n_0),
        .I3(write_data[4]),
        .I4(mem_reg_0_255_0_0_i_28_n_0),
        .I5(mem_reg_0_255_0_0_i_29_n_0),
        .O(A[1]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFC0CA808)) 
    mem_reg_0_255_0_0_i_9
       (.I0(mem_reg_0_255_0_0_i_27_n_0),
        .I1(write_data[3]),
        .I2(alu_src_imm),
        .I3(immediate[3]),
        .I4(mem_reg_0_255_0_0_i_31_n_0),
        .I5(mem_reg_0_255_0_0_i_32_n_0),
        .O(mem_reg_0_255_0_0_i_32_0));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_10_10_i_10
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[10]),
        .O(\regs_reg[30][10] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_10_10_i_12
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[10]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[10]),
        .I4(mem_reg_0_255_10_10_i_14_n_0),
        .I5(mem_reg_0_255_10_10_i_15_n_0),
        .O(\regs_reg[3][10] ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_10_10_i_14
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[10]),
        .O(mem_reg_0_255_10_10_i_14_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_10_10_i_15
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[10]),
        .O(mem_reg_0_255_10_10_i_15_n_0));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    mem_reg_0_255_10_10_i_2
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(mem_reg_0_255_0_0_i_19_n_0),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[9]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[9]),
        .O(\regs_reg[1][9] [6]));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    mem_reg_0_255_10_10_i_3
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(mem_reg_0_255_0_0_i_22_n_0),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[8]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[8]),
        .O(\regs_reg[1][9] [5]));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    mem_reg_0_255_10_10_i_4
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(mem_reg_0_255_0_0_i_24_n_0),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[6]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[6]),
        .O(\regs_reg[1][9] [3]));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    mem_reg_0_255_10_10_i_5
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(mem_reg_0_255_0_0_i_25_n_0),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[5]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[5]),
        .O(\regs_reg[1][9] [2]));
  LUT6 #(
    .INIT(64'hFFFFFFFFBB88B080)) 
    mem_reg_0_255_10_10_i_6
       (.I0(\regs_reg[31][31]_i_4_17 ),
        .I1(alu_src_imm),
        .I2(mem_reg_0_255_0_0_i_27_n_0),
        .I3(write_data[4]),
        .I4(mem_reg_0_255_0_0_i_28_n_0),
        .I5(mem_reg_0_255_0_0_i_29_n_0),
        .O(\regs_reg[1][9] [1]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFC0CA808)) 
    mem_reg_0_255_10_10_i_7
       (.I0(mem_reg_0_255_0_0_i_27_n_0),
        .I1(write_data[2]),
        .I2(alu_src_imm),
        .I3(immediate[2]),
        .I4(mem_reg_0_255_0_0_i_34_n_0),
        .I5(mem_reg_0_255_0_0_i_35_n_0),
        .O(\regs_reg[1][9] [0]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_10_10_i_9
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[10]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[10]),
        .I4(mem_reg_0_255_31_31_i_2_2[10]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][10] ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_11_11_i_3
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[11]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[11]),
        .I4(mem_reg_0_255_31_31_i_2_2[11]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][11] ));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_11_11_i_4
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[11]),
        .O(\regs_reg[30][11] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_11_11_i_6
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[11]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[11]),
        .I4(mem_reg_0_255_11_11_i_8_n_0),
        .I5(mem_reg_0_255_11_11_i_9_n_0),
        .O(\regs_reg[3][11] ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_11_11_i_8
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[11]),
        .O(mem_reg_0_255_11_11_i_8_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_11_11_i_9
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[11]),
        .O(mem_reg_0_255_11_11_i_9_n_0));
  LUT5 #(
    .INIT(32'h00800000)) 
    mem_reg_0_255_12_12_i_10
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .O(\regs_reg[31][31]_i_4_26 ));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    mem_reg_0_255_12_12_i_2
       (.I0(mem_reg_0_255_12_12_i_6_n_0),
        .I1(\regs_reg[31][31]_i_4_18 ),
        .I2(i__carry__6_i_14[12]),
        .I3(\regs_reg[31][31]_i_4_19 ),
        .I4(mem_reg_0_255_31_31_i_1[0]),
        .O(\regs_reg[31][12] ));
  LUT5 #(
    .INIT(32'h08000000)) 
    mem_reg_0_255_12_12_i_3
       (.I0(DOADO[14]),
        .I1(DOADO[13]),
        .I2(DOADO[12]),
        .I3(DOPADOP),
        .I4(read_data1),
        .O(\regs_reg[31][31]_i_4_21 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_12_12_i_6
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[12]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[12]),
        .I4(mem_reg_0_255_31_31_i_2_2[12]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(mem_reg_0_255_12_12_i_6_n_0));
  LUT5 #(
    .INIT(32'h00000040)) 
    mem_reg_0_255_12_12_i_9
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .O(\regs_reg[31][31]_i_4_25 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_13_13_i_3
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[13]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[13]),
        .I4(mem_reg_0_255_31_31_i_2_2[13]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][13] ));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_13_13_i_4
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[13]),
        .O(\regs_reg[30][13] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_13_13_i_6
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[12]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[12]),
        .I4(mem_reg_0_255_13_13_i_8_n_0),
        .I5(mem_reg_0_255_13_13_i_9_n_0),
        .O(\regs_reg[3][13] ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_13_13_i_8
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[12]),
        .O(mem_reg_0_255_13_13_i_8_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_13_13_i_9
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[12]),
        .O(mem_reg_0_255_13_13_i_9_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_14_14_i_3
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[14]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[14]),
        .I4(mem_reg_0_255_31_31_i_2_2[14]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][14] ));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_14_14_i_4
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[14]),
        .O(\regs_reg[30][14] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_14_14_i_6
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[13]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[13]),
        .I4(mem_reg_0_255_14_14_i_8_n_0),
        .I5(mem_reg_0_255_14_14_i_9_n_0),
        .O(\regs_reg[3][14] ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_14_14_i_8
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[13]),
        .O(mem_reg_0_255_14_14_i_8_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_14_14_i_9
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[13]),
        .O(mem_reg_0_255_14_14_i_9_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_15_15_i_3
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[15]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[15]),
        .I4(mem_reg_0_255_31_31_i_2_2[15]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][15] ));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_15_15_i_4
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[15]),
        .O(\regs_reg[30][15] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_15_15_i_6
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[14]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[14]),
        .I4(mem_reg_0_255_15_15_i_8_n_0),
        .I5(mem_reg_0_255_15_15_i_9_n_0),
        .O(\regs_reg[3][15] ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_15_15_i_8
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[14]),
        .O(mem_reg_0_255_15_15_i_8_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_15_15_i_9
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[14]),
        .O(mem_reg_0_255_15_15_i_9_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_16_16_i_3
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[16]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[16]),
        .I4(mem_reg_0_255_31_31_i_2_2[16]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][16] ));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_16_16_i_4
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[16]),
        .O(\regs_reg[30][16] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_16_16_i_6
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[15]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[15]),
        .I4(mem_reg_0_255_16_16_i_8_n_0),
        .I5(mem_reg_0_255_16_16_i_9_n_0),
        .O(\regs_reg[3][16] ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_16_16_i_8
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[15]),
        .O(mem_reg_0_255_16_16_i_8_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_16_16_i_9
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[15]),
        .O(mem_reg_0_255_16_16_i_9_n_0));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    mem_reg_0_255_17_17_i_2
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(mem_reg_0_255_0_0_i_23_n_0),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[7]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[7]),
        .O(word_address[4]));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    mem_reg_0_255_17_17_i_3
       (.I0(mem_reg_0_255_17_17_i_6_n_0),
        .I1(\regs_reg[31][31]_i_4_18 ),
        .I2(i__carry__6_i_14[17]),
        .I3(\regs_reg[31][31]_i_4_19 ),
        .I4(mem_reg_0_255_31_31_i_1[1]),
        .O(\regs_reg[31][17] ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_17_17_i_6
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[17]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[17]),
        .I4(mem_reg_0_255_31_31_i_2_2[17]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(mem_reg_0_255_17_17_i_6_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_18_18_i_3
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[18]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[18]),
        .I4(mem_reg_0_255_31_31_i_2_2[18]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][18] ));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_18_18_i_4
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[18]),
        .O(\regs_reg[30][18] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_18_18_i_6
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[16]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[16]),
        .I4(mem_reg_0_255_18_18_i_8_n_0),
        .I5(mem_reg_0_255_18_18_i_9_n_0),
        .O(\regs_reg[3][18] ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_18_18_i_8
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[16]),
        .O(mem_reg_0_255_18_18_i_8_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_18_18_i_9
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[16]),
        .O(mem_reg_0_255_18_18_i_9_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_19_19_i_3
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[19]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[19]),
        .I4(mem_reg_0_255_31_31_i_2_2[19]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][19] ));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_19_19_i_4
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[19]),
        .O(\regs_reg[30][19] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_19_19_i_6
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[17]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[17]),
        .I4(mem_reg_0_255_19_19_i_8_n_0),
        .I5(mem_reg_0_255_19_19_i_9_n_0),
        .O(\regs_reg[3][19] ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_19_19_i_8
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[17]),
        .O(mem_reg_0_255_19_19_i_8_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_19_19_i_9
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[17]),
        .O(mem_reg_0_255_19_19_i_9_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_1_1_i_3
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[1]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[1]),
        .I4(mem_reg_0_255_31_31_i_2_2[1]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][1] ));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_1_1_i_4
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[1]),
        .O(\regs_reg[30][1] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_1_1_i_6
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[1]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[1]),
        .I4(mem_reg_0_255_1_1_i_8_n_0),
        .I5(mem_reg_0_255_1_1_i_9_n_0),
        .O(\regs_reg[3][1] ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_1_1_i_8
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[1]),
        .O(mem_reg_0_255_1_1_i_8_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_1_1_i_9
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[1]),
        .O(mem_reg_0_255_1_1_i_9_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_20_20_i_3
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[20]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[20]),
        .I4(mem_reg_0_255_31_31_i_2_2[20]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][20] ));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_20_20_i_4
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[20]),
        .O(\regs_reg[30][20] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_20_20_i_6
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[18]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[18]),
        .I4(mem_reg_0_255_20_20_i_8_n_0),
        .I5(mem_reg_0_255_20_20_i_9_n_0),
        .O(\regs_reg[3][20] ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_20_20_i_8
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[18]),
        .O(mem_reg_0_255_20_20_i_8_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_20_20_i_9
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[18]),
        .O(mem_reg_0_255_20_20_i_9_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_21_21_i_10
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[21]),
        .O(\regs_reg[30][21] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_21_21_i_12
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[19]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[19]),
        .I4(mem_reg_0_255_21_21_i_14_n_0),
        .I5(mem_reg_0_255_21_21_i_15_n_0),
        .O(\regs_reg[3][21] ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_21_21_i_14
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[19]),
        .O(mem_reg_0_255_21_21_i_14_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_21_21_i_15
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[19]),
        .O(mem_reg_0_255_21_21_i_15_n_0));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    mem_reg_0_255_21_21_i_2
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(mem_reg_0_255_0_0_i_19_n_0),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[9]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[9]),
        .O(word_address[6]));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    mem_reg_0_255_21_21_i_3
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(mem_reg_0_255_0_0_i_22_n_0),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[8]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[8]),
        .O(word_address[5]));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    mem_reg_0_255_21_21_i_4
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(mem_reg_0_255_0_0_i_24_n_0),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[6]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[6]),
        .O(word_address[3]));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    mem_reg_0_255_21_21_i_5
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(mem_reg_0_255_0_0_i_25_n_0),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[5]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[5]),
        .O(word_address[2]));
  LUT6 #(
    .INIT(64'hFFFFFFFFBB88B080)) 
    mem_reg_0_255_21_21_i_6
       (.I0(\regs_reg[31][31]_i_4_17 ),
        .I1(alu_src_imm),
        .I2(mem_reg_0_255_0_0_i_27_n_0),
        .I3(write_data[4]),
        .I4(mem_reg_0_255_0_0_i_28_n_0),
        .I5(mem_reg_0_255_0_0_i_29_n_0),
        .O(word_address[1]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFC0CA808)) 
    mem_reg_0_255_21_21_i_7
       (.I0(mem_reg_0_255_0_0_i_27_n_0),
        .I1(write_data[2]),
        .I2(alu_src_imm),
        .I3(immediate[2]),
        .I4(mem_reg_0_255_0_0_i_34_n_0),
        .I5(mem_reg_0_255_0_0_i_35_n_0),
        .O(word_address[0]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_21_21_i_9
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[21]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[21]),
        .I4(mem_reg_0_255_31_31_i_2_2[21]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][21] ));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    mem_reg_0_255_22_22_i_2
       (.I0(mem_reg_0_255_22_22_i_5_n_0),
        .I1(\regs_reg[31][31]_i_4_18 ),
        .I2(i__carry__6_i_14[22]),
        .I3(\regs_reg[31][31]_i_4_19 ),
        .I4(mem_reg_0_255_31_31_i_1[2]),
        .O(\regs_reg[31][22] ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_22_22_i_5
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[22]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[22]),
        .I4(mem_reg_0_255_31_31_i_2_2[22]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(mem_reg_0_255_22_22_i_5_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_23_23_i_3
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[23]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[23]),
        .I4(mem_reg_0_255_31_31_i_2_2[23]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][23] ));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_23_23_i_4
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[23]),
        .O(\regs_reg[30][23] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_23_23_i_6
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[20]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[20]),
        .I4(mem_reg_0_255_23_23_i_8_n_0),
        .I5(mem_reg_0_255_23_23_i_9_n_0),
        .O(\regs_reg[3][23] ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_23_23_i_8
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[20]),
        .O(mem_reg_0_255_23_23_i_8_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_23_23_i_9
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[20]),
        .O(mem_reg_0_255_23_23_i_9_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_24_24_i_3
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[24]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[24]),
        .I4(mem_reg_0_255_31_31_i_2_2[24]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][24] ));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_24_24_i_4
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[24]),
        .O(\regs_reg[30][24] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_24_24_i_6
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[21]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[21]),
        .I4(mem_reg_0_255_24_24_i_8_n_0),
        .I5(mem_reg_0_255_24_24_i_9_n_0),
        .O(\regs_reg[3][24] ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_24_24_i_8
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[21]),
        .O(mem_reg_0_255_24_24_i_8_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_24_24_i_9
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[21]),
        .O(mem_reg_0_255_24_24_i_9_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_25_25_i_3
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[25]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[25]),
        .I4(mem_reg_0_255_31_31_i_2_2[25]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][25] ));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_25_25_i_4
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[25]),
        .O(\regs_reg[30][25] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_25_25_i_6
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[22]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[22]),
        .I4(mem_reg_0_255_25_25_i_8_n_0),
        .I5(mem_reg_0_255_25_25_i_9_n_0),
        .O(\regs_reg[3][25] ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_25_25_i_8
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[22]),
        .O(mem_reg_0_255_25_25_i_8_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_25_25_i_9
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[22]),
        .O(mem_reg_0_255_25_25_i_9_n_0));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    mem_reg_0_255_26_26_i_2
       (.I0(mem_reg_0_255_26_26_i_5_n_0),
        .I1(\regs_reg[31][31]_i_4_18 ),
        .I2(i__carry__6_i_14[26]),
        .I3(\regs_reg[31][31]_i_4_19 ),
        .I4(mem_reg_0_255_31_31_i_1[3]),
        .O(\regs_reg[31][26] ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_26_26_i_5
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[26]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[26]),
        .I4(mem_reg_0_255_31_31_i_2_2[26]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(mem_reg_0_255_26_26_i_5_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_27_27_i_3
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[27]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[27]),
        .I4(mem_reg_0_255_31_31_i_2_2[27]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][27] ));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_27_27_i_4
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[27]),
        .O(\regs_reg[30][27] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_27_27_i_6
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[23]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[23]),
        .I4(mem_reg_0_255_27_27_i_8_n_0),
        .I5(mem_reg_0_255_27_27_i_9_n_0),
        .O(\regs_reg[3][27] ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_27_27_i_8
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[23]),
        .O(mem_reg_0_255_27_27_i_8_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_27_27_i_9
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[23]),
        .O(mem_reg_0_255_27_27_i_9_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_28_28_i_3
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[28]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[28]),
        .I4(mem_reg_0_255_31_31_i_2_2[28]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][28] ));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_28_28_i_4
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[28]),
        .O(\regs_reg[30][28] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_28_28_i_6
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[24]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[24]),
        .I4(mem_reg_0_255_28_28_i_8_n_0),
        .I5(mem_reg_0_255_28_28_i_9_n_0),
        .O(\regs_reg[3][28] ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_28_28_i_8
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[24]),
        .O(mem_reg_0_255_28_28_i_8_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_28_28_i_9
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[24]),
        .O(mem_reg_0_255_28_28_i_9_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_29_29_i_3
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[29]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[29]),
        .I4(mem_reg_0_255_31_31_i_2_2[29]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][29] ));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_29_29_i_4
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[29]),
        .O(\regs_reg[30][29] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_29_29_i_6
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[25]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[25]),
        .I4(mem_reg_0_255_29_29_i_8_n_0),
        .I5(mem_reg_0_255_29_29_i_9_n_0),
        .O(\regs_reg[3][29] ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_29_29_i_8
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[25]),
        .O(mem_reg_0_255_29_29_i_8_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_29_29_i_9
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[25]),
        .O(mem_reg_0_255_29_29_i_9_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_2_2_i_3
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[2]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[2]),
        .I4(mem_reg_0_255_31_31_i_2_2[2]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][2] ));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_2_2_i_4
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[2]),
        .O(\regs_reg[30][2] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_2_2_i_6
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[2]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[2]),
        .I4(mem_reg_0_255_2_2_i_8_n_0),
        .I5(mem_reg_0_255_2_2_i_9_n_0),
        .O(\regs_reg[3][2] ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_2_2_i_8
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[2]),
        .O(mem_reg_0_255_2_2_i_8_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_2_2_i_9
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[2]),
        .O(mem_reg_0_255_2_2_i_9_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_30_30_i_3
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[30]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[30]),
        .I4(mem_reg_0_255_31_31_i_2_2[30]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][30] ));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_30_30_i_4
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[30]),
        .O(\regs_reg[30][30] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_30_30_i_6
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[26]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[26]),
        .I4(mem_reg_0_255_30_30_i_8_n_0),
        .I5(mem_reg_0_255_30_30_i_9_n_0),
        .O(\regs_reg[3][30] ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_30_30_i_8
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[26]),
        .O(mem_reg_0_255_30_30_i_8_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_30_30_i_9
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[26]),
        .O(mem_reg_0_255_30_30_i_9_n_0));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    mem_reg_0_255_31_31_i_2
       (.I0(mem_reg_0_255_31_31_i_5_n_0),
        .I1(\regs_reg[31][31]_i_4_18 ),
        .I2(i__carry__6_i_14[31]),
        .I3(\regs_reg[31][31]_i_4_19 ),
        .I4(mem_reg_0_255_31_31_i_1[4]),
        .O(\regs_reg[31][31] ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_31_31_i_5
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[31]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[31]),
        .I4(mem_reg_0_255_31_31_i_2_2[31]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(mem_reg_0_255_31_31_i_5_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_3_3_i_3
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[3]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[3]),
        .I4(mem_reg_0_255_31_31_i_2_2[3]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][3] ));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_3_3_i_4
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[3]),
        .O(\regs_reg[30][3] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_3_3_i_6
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[3]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[3]),
        .I4(mem_reg_0_255_3_3_i_8_n_0),
        .I5(mem_reg_0_255_3_3_i_9_n_0),
        .O(\regs_reg[3][3] ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_3_3_i_8
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[3]),
        .O(mem_reg_0_255_3_3_i_8_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_3_3_i_9
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[3]),
        .O(mem_reg_0_255_3_3_i_9_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_4_4_i_3
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[4]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[4]),
        .I4(mem_reg_0_255_31_31_i_2_2[4]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][4] ));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_4_4_i_4
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[4]),
        .O(\regs_reg[30][4] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_4_4_i_6
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[4]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[4]),
        .I4(mem_reg_0_255_4_4_i_8_n_0),
        .I5(mem_reg_0_255_4_4_i_9_n_0),
        .O(\regs_reg[3][4] ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_4_4_i_8
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[4]),
        .O(mem_reg_0_255_4_4_i_8_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_4_4_i_9
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[4]),
        .O(mem_reg_0_255_4_4_i_9_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_5_5_i_3
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[5]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[5]),
        .I4(mem_reg_0_255_31_31_i_2_2[5]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][5] ));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_5_5_i_4
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[5]),
        .O(\regs_reg[30][5] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_5_5_i_6
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[5]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[5]),
        .I4(mem_reg_0_255_5_5_i_8_n_0),
        .I5(mem_reg_0_255_5_5_i_9_n_0),
        .O(\regs_reg[3][5] ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_5_5_i_8
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[5]),
        .O(mem_reg_0_255_5_5_i_8_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_5_5_i_9
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[5]),
        .O(mem_reg_0_255_5_5_i_9_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_6_6_i_3
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[6]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[6]),
        .I4(mem_reg_0_255_31_31_i_2_2[6]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][6] ));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_6_6_i_4
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[6]),
        .O(\regs_reg[30][6] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_6_6_i_6
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[6]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[6]),
        .I4(mem_reg_0_255_6_6_i_8_n_0),
        .I5(mem_reg_0_255_6_6_i_9_n_0),
        .O(\regs_reg[3][6] ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_6_6_i_8
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[6]),
        .O(mem_reg_0_255_6_6_i_8_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_6_6_i_9
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[6]),
        .O(mem_reg_0_255_6_6_i_9_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_7_7_i_10
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[7]),
        .O(mem_reg_0_255_7_7_i_10_n_0));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    mem_reg_0_255_7_7_i_2
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(mem_reg_0_255_0_0_i_23_n_0),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[7]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[7]),
        .O(A[4]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_7_7_i_4
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[7]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[7]),
        .I4(mem_reg_0_255_31_31_i_2_2[7]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][7] ));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_7_7_i_5
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[7]),
        .O(\regs_reg[30][7] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_7_7_i_7
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[7]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[7]),
        .I4(mem_reg_0_255_7_7_i_9_n_0),
        .I5(mem_reg_0_255_7_7_i_10_n_0),
        .O(\regs_reg[3][7] ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_7_7_i_9
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[7]),
        .O(mem_reg_0_255_7_7_i_9_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_8_8_i_10
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[8]),
        .O(mem_reg_0_255_8_8_i_10_n_0));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    mem_reg_0_255_8_8_i_2
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(mem_reg_0_255_0_0_i_23_n_0),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[7]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[7]),
        .O(\regs_reg[1][9] [4]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_8_8_i_4
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[8]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[8]),
        .I4(mem_reg_0_255_31_31_i_2_2[8]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][8] ));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_8_8_i_5
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[8]),
        .O(\regs_reg[30][8] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_8_8_i_7
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[8]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[8]),
        .I4(mem_reg_0_255_8_8_i_9_n_0),
        .I5(mem_reg_0_255_8_8_i_10_n_0),
        .O(\regs_reg[3][8] ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_8_8_i_9
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[8]),
        .O(mem_reg_0_255_8_8_i_9_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_0_255_9_9_i_3
       (.I0(mem_reg_0_255_0_0_i_38_n_0),
        .I1(mem_reg_0_255_31_31_i_2_0[9]),
        .I2(mem_reg_0_255_0_0_i_39_n_0),
        .I3(mem_reg_0_255_31_31_i_2_1[9]),
        .I4(mem_reg_0_255_31_31_i_2_2[9]),
        .I5(mem_reg_0_255_0_0_i_40_n_0),
        .O(\regs_reg[26][9] ));
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_0_255_9_9_i_4
       (.I0(\regs_reg[31][31]_i_4_21 ),
        .I1(i__carry__6_i_14_0[9]),
        .O(\regs_reg[30][9] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    mem_reg_0_255_9_9_i_6
       (.I0(\regs_reg[31][31]_i_4_22 ),
        .I1(mem_reg_0_255_30_30_i_1[9]),
        .I2(\regs_reg[31][31]_i_4_23 ),
        .I3(mem_reg_0_255_30_30_i_1_0[9]),
        .I4(mem_reg_0_255_9_9_i_8_n_0),
        .I5(mem_reg_0_255_9_9_i_9_n_0),
        .O(\regs_reg[3][9] ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    mem_reg_0_255_9_9_i_8
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[14]),
        .I4(DOADO[13]),
        .I5(mem_reg_0_255_30_30_i_6_1[9]),
        .O(mem_reg_0_255_9_9_i_8_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    mem_reg_0_255_9_9_i_9
       (.I0(DOADO[13]),
        .I1(DOADO[14]),
        .I2(read_data1),
        .I3(DOPADOP),
        .I4(DOADO[12]),
        .I5(mem_reg_0_255_30_30_i_6_0[9]),
        .O(mem_reg_0_255_9_9_i_9_n_0));
  LUT3 #(
    .INIT(8'h40)) 
    mem_reg_256_511_0_0_i_1
       (.I0(\regs_reg[31][31]_i_4_14 ),
        .I1(word_address[7]),
        .I2(p_0_in__0),
        .O(mem_reg_0_255_0_0_i_17_0));
  LUT3 #(
    .INIT(8'h40)) 
    mem_reg_512_767_0_0_i_1
       (.I0(word_address[7]),
        .I1(\regs_reg[31][31]_i_4_14 ),
        .I2(p_0_in__0),
        .O(mem_reg_0_255_0_0_i_17_1));
  LUT3 #(
    .INIT(8'h80)) 
    mem_reg_768_1023_0_0_i_1
       (.I0(p_0_in__0),
        .I1(word_address[7]),
        .I2(\regs_reg[31][31]_i_4_14 ),
        .O(\regs[31][11]_i_3_1 ));
  LUT1 #(
    .INIT(2'h1)) 
    next_pc0_carry_i_1
       (.I0(DI),
        .O(S[1]));
  LUT6 #(
    .INIT(64'h0000000000000155)) 
    \pc[0]_i_1 
       (.I0(fault_latched),
        .I1(O[1]),
        .I2(O[0]),
        .I3(p_4_in),
        .I4(\virtual_seg_OBUF[7]_inst_i_2_n_0 ),
        .I5(AR),
        .O(fault_latched_reg));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[0]_i_2 
       (.I0(O[0]),
        .I1(p_4_in),
        .I2(debug_wb_pc),
        .O(\pc[0]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[13]_i_2 
       (.I0(\pc_reg[20]_0 [0]),
        .I1(p_4_in),
        .I2(\pc_reg[19]_0 [0]),
        .O(\pc[13]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[13]_i_3 
       (.I0(\pc_reg[16]_0 [3]),
        .I1(p_4_in),
        .I2(\pc_reg[15]_0 [3]),
        .O(\pc[13]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[13]_i_4 
       (.I0(\pc_reg[16]_0 [2]),
        .I1(p_4_in),
        .I2(\pc_reg[15]_0 [2]),
        .O(\pc[13]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[13]_i_5 
       (.I0(\pc_reg[16]_0 [1]),
        .I1(p_4_in),
        .I2(\pc_reg[15]_0 [1]),
        .O(\pc[13]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[17]_i_2 
       (.I0(\pc_reg[24]_0 [0]),
        .I1(p_4_in),
        .I2(\pc_reg[23]_0 [0]),
        .O(\pc[17]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[17]_i_3 
       (.I0(\pc_reg[20]_0 [3]),
        .I1(p_4_in),
        .I2(\pc_reg[19]_0 [3]),
        .O(\pc[17]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[17]_i_4 
       (.I0(\pc_reg[20]_0 [2]),
        .I1(p_4_in),
        .I2(\pc_reg[19]_0 [2]),
        .O(\pc[17]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[17]_i_5 
       (.I0(\pc_reg[20]_0 [1]),
        .I1(p_4_in),
        .I2(\pc_reg[19]_0 [1]),
        .O(\pc[17]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[1]_i_2 
       (.I0(O[2]),
        .I1(p_4_in),
        .I2(DI),
        .O(\pc[1]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[1]_i_3 
       (.I0(\regs_reg[31][31]_i_4_53 [0]),
        .I1(p_4_in),
        .I2(S[3]),
        .O(\pc[1]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[1]_i_4 
       (.I0(O[3]),
        .I1(p_4_in),
        .I2(S[2]),
        .O(\pc[1]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hC5)) 
    \pc[1]_i_5 
       (.I0(DI),
        .I1(O[2]),
        .I2(p_4_in),
        .O(\pc[1]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[1]_i_6 
       (.I0(O[1]),
        .I1(p_4_in),
        .I2(S[0]),
        .O(\pc[1]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[21]_i_2 
       (.I0(\pc_reg[28]_0 [0]),
        .I1(p_4_in),
        .I2(\pc_reg[27]_0 [0]),
        .O(\pc[21]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[21]_i_3 
       (.I0(\pc_reg[24]_0 [3]),
        .I1(p_4_in),
        .I2(\pc_reg[23]_0 [3]),
        .O(\pc[21]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[21]_i_4 
       (.I0(\pc_reg[24]_0 [2]),
        .I1(p_4_in),
        .I2(\pc_reg[23]_0 [2]),
        .O(\pc[21]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[21]_i_5 
       (.I0(\pc_reg[24]_0 [1]),
        .I1(p_4_in),
        .I2(\pc_reg[23]_0 [1]),
        .O(\pc[21]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[25]_i_2 
       (.I0(\pc_reg[31]_2 [0]),
        .I1(p_4_in),
        .I2(\pc_reg[30]_0 [0]),
        .O(\pc[25]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[25]_i_3 
       (.I0(\pc_reg[28]_0 [3]),
        .I1(p_4_in),
        .I2(\pc_reg[27]_0 [3]),
        .O(\pc[25]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[25]_i_4 
       (.I0(\pc_reg[28]_0 [2]),
        .I1(p_4_in),
        .I2(\pc_reg[27]_0 [2]),
        .O(\pc[25]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[25]_i_5 
       (.I0(\pc_reg[28]_0 [1]),
        .I1(p_4_in),
        .I2(\pc_reg[27]_0 [1]),
        .O(\pc[25]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[29]_i_2 
       (.I0(\pc_reg[31]_2 [3]),
        .I1(p_4_in),
        .I2(\pc_reg[31]_0 ),
        .O(\pc[29]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[29]_i_3 
       (.I0(\pc_reg[31]_2 [2]),
        .I1(p_4_in),
        .I2(\pc_reg[30]_0 [2]),
        .O(\pc[29]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[29]_i_4 
       (.I0(\pc_reg[31]_2 [1]),
        .I1(p_4_in),
        .I2(\pc_reg[30]_0 [1]),
        .O(\pc[29]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[5]_i_2 
       (.I0(\regs_reg[31][31]_i_4_52 [0]),
        .I1(p_4_in),
        .I2(\pc_reg[8]_0 [3]),
        .O(\pc[5]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[5]_i_3 
       (.I0(\regs_reg[31][31]_i_4_53 [3]),
        .I1(p_4_in),
        .I2(\pc_reg[8]_0 [2]),
        .O(\pc[5]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[5]_i_4 
       (.I0(\regs_reg[31][31]_i_4_53 [2]),
        .I1(p_4_in),
        .I2(\pc_reg[8]_0 [1]),
        .O(\pc[5]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[5]_i_5 
       (.I0(\regs_reg[31][31]_i_4_53 [1]),
        .I1(p_4_in),
        .I2(\pc_reg[8]_0 [0]),
        .O(\pc[5]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[9]_i_2 
       (.I0(\pc_reg[16]_0 [0]),
        .I1(p_4_in),
        .I2(\pc_reg[15]_0 [0]),
        .O(\pc[9]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[9]_i_3 
       (.I0(\regs_reg[31][31]_i_4_52 [3]),
        .I1(p_4_in),
        .I2(\pc_reg[11]_0 [2]),
        .O(\pc[9]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[9]_i_4 
       (.I0(\regs_reg[31][31]_i_4_52 [2]),
        .I1(p_4_in),
        .I2(\pc_reg[11]_0 [1]),
        .O(\pc[9]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \pc[9]_i_5 
       (.I0(\regs_reg[31][31]_i_4_52 [1]),
        .I1(p_4_in),
        .I2(\pc_reg[11]_0 [0]),
        .O(\pc[9]_i_5_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[0] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc[0]_i_2_n_0 ),
        .Q(debug_wb_pc),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[10] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[9]_i_1_n_6 ),
        .Q(\pc_reg[11]_0 [1]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[11] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[9]_i_1_n_5 ),
        .Q(\pc_reg[11]_0 [2]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[12] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[9]_i_1_n_4 ),
        .Q(\pc_reg[15]_0 [0]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[13] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[13]_i_1_n_7 ),
        .Q(\pc_reg[15]_0 [1]),
        .R(AR));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \pc_reg[13]_i_1 
       (.CI(\pc_reg[9]_i_1_n_0 ),
        .CO({\pc_reg[13]_i_1_n_0 ,\NLW_pc_reg[13]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pc_reg[13]_i_1_n_4 ,\pc_reg[13]_i_1_n_5 ,\pc_reg[13]_i_1_n_6 ,\pc_reg[13]_i_1_n_7 }),
        .S({\pc[13]_i_2_n_0 ,\pc[13]_i_3_n_0 ,\pc[13]_i_4_n_0 ,\pc[13]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[14] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[13]_i_1_n_6 ),
        .Q(\pc_reg[15]_0 [2]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[15] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[13]_i_1_n_5 ),
        .Q(\pc_reg[15]_0 [3]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[16] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[13]_i_1_n_4 ),
        .Q(\pc_reg[19]_0 [0]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[17] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[17]_i_1_n_7 ),
        .Q(\pc_reg[19]_0 [1]),
        .R(AR));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \pc_reg[17]_i_1 
       (.CI(\pc_reg[13]_i_1_n_0 ),
        .CO({\pc_reg[17]_i_1_n_0 ,\NLW_pc_reg[17]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pc_reg[17]_i_1_n_4 ,\pc_reg[17]_i_1_n_5 ,\pc_reg[17]_i_1_n_6 ,\pc_reg[17]_i_1_n_7 }),
        .S({\pc[17]_i_2_n_0 ,\pc[17]_i_3_n_0 ,\pc[17]_i_4_n_0 ,\pc[17]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[18] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[17]_i_1_n_6 ),
        .Q(\pc_reg[19]_0 [2]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[19] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[17]_i_1_n_5 ),
        .Q(\pc_reg[19]_0 [3]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[1] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[1]_i_1_n_7 ),
        .Q(S[0]),
        .R(AR));
  (* ADDER_THRESHOLD = "11" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \pc_reg[1]_i_1 
       (.CI(1'b0),
        .CO({\pc_reg[1]_i_1_n_0 ,\NLW_pc_reg[1]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\pc[1]_i_2_n_0 ,1'b0}),
        .O({\pc_reg[1]_i_1_n_4 ,\pc_reg[1]_i_1_n_5 ,\pc_reg[1]_i_1_n_6 ,\pc_reg[1]_i_1_n_7 }),
        .S({\pc[1]_i_3_n_0 ,\pc[1]_i_4_n_0 ,\pc[1]_i_5_n_0 ,\pc[1]_i_6_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[20] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[17]_i_1_n_4 ),
        .Q(\pc_reg[23]_0 [0]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[21] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[21]_i_1_n_7 ),
        .Q(\pc_reg[23]_0 [1]),
        .R(AR));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \pc_reg[21]_i_1 
       (.CI(\pc_reg[17]_i_1_n_0 ),
        .CO({\pc_reg[21]_i_1_n_0 ,\NLW_pc_reg[21]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pc_reg[21]_i_1_n_4 ,\pc_reg[21]_i_1_n_5 ,\pc_reg[21]_i_1_n_6 ,\pc_reg[21]_i_1_n_7 }),
        .S({\pc[21]_i_2_n_0 ,\pc[21]_i_3_n_0 ,\pc[21]_i_4_n_0 ,\pc[21]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[22] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[21]_i_1_n_6 ),
        .Q(\pc_reg[23]_0 [2]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[23] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[21]_i_1_n_5 ),
        .Q(\pc_reg[23]_0 [3]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[24] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[21]_i_1_n_4 ),
        .Q(\pc_reg[27]_0 [0]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[25] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[25]_i_1_n_7 ),
        .Q(\pc_reg[27]_0 [1]),
        .R(AR));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \pc_reg[25]_i_1 
       (.CI(\pc_reg[21]_i_1_n_0 ),
        .CO({\pc_reg[25]_i_1_n_0 ,\NLW_pc_reg[25]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pc_reg[25]_i_1_n_4 ,\pc_reg[25]_i_1_n_5 ,\pc_reg[25]_i_1_n_6 ,\pc_reg[25]_i_1_n_7 }),
        .S({\pc[25]_i_2_n_0 ,\pc[25]_i_3_n_0 ,\pc[25]_i_4_n_0 ,\pc[25]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[26] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[25]_i_1_n_6 ),
        .Q(\pc_reg[27]_0 [2]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[27] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[25]_i_1_n_5 ),
        .Q(\pc_reg[27]_0 [3]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[28] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[25]_i_1_n_4 ),
        .Q(\pc_reg[30]_0 [0]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[29] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[29]_i_1_n_7 ),
        .Q(\pc_reg[30]_0 [1]),
        .R(AR));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \pc_reg[29]_i_1 
       (.CI(\pc_reg[25]_i_1_n_0 ),
        .CO(\NLW_pc_reg[29]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_pc_reg[29]_i_1_O_UNCONNECTED [3],\pc_reg[29]_i_1_n_5 ,\pc_reg[29]_i_1_n_6 ,\pc_reg[29]_i_1_n_7 }),
        .S({1'b0,\pc[29]_i_2_n_0 ,\pc[29]_i_3_n_0 ,\pc[29]_i_4_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[2] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[1]_i_1_n_6 ),
        .Q(DI),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[30] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[29]_i_1_n_6 ),
        .Q(\pc_reg[30]_0 [2]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[31] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[29]_i_1_n_5 ),
        .Q(\pc_reg[31]_0 ),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[3] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[1]_i_1_n_5 ),
        .Q(S[2]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[4] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[1]_i_1_n_4 ),
        .Q(S[3]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[5] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[5]_i_1_n_7 ),
        .Q(\pc_reg[8]_0 [0]),
        .R(AR));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \pc_reg[5]_i_1 
       (.CI(\pc_reg[1]_i_1_n_0 ),
        .CO({\pc_reg[5]_i_1_n_0 ,\NLW_pc_reg[5]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pc_reg[5]_i_1_n_4 ,\pc_reg[5]_i_1_n_5 ,\pc_reg[5]_i_1_n_6 ,\pc_reg[5]_i_1_n_7 }),
        .S({\pc[5]_i_2_n_0 ,\pc[5]_i_3_n_0 ,\pc[5]_i_4_n_0 ,\pc[5]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[6] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[5]_i_1_n_6 ),
        .Q(\pc_reg[8]_0 [1]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[7] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[5]_i_1_n_5 ),
        .Q(\pc_reg[8]_0 [2]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[8] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[5]_i_1_n_4 ),
        .Q(\pc_reg[8]_0 [3]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[9] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(fault_latched_reg),
        .D(\pc_reg[9]_i_1_n_7 ),
        .Q(\pc_reg[11]_0 [0]),
        .R(AR));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \pc_reg[9]_i_1 
       (.CI(\pc_reg[5]_i_1_n_0 ),
        .CO({\pc_reg[9]_i_1_n_0 ,\NLW_pc_reg[9]_i_1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pc_reg[9]_i_1_n_4 ,\pc_reg[9]_i_1_n_5 ,\pc_reg[9]_i_1_n_6 ,\pc_reg[9]_i_1_n_7 }),
        .S({\pc[9]_i_2_n_0 ,\pc[9]_i_3_n_0 ,\pc[9]_i_4_n_0 ,\pc[9]_i_5_n_0 }));
  LUT6 #(
    .INIT(64'h0000000000000800)) 
    \regs[1][31]_i_1 
       (.I0(\regs[27][31]_i_2_n_0 ),
        .I1(DOADO[4]),
        .I2(DOADO[5]),
        .I3(read_data1),
        .I4(DOPADOP),
        .I5(DOADO[12]),
        .O(\regs_reg[31][31]_i_4_4 ));
  LUT6 #(
    .INIT(64'h1000000000000000)) 
    \regs[24][31]_i_1 
       (.I0(DOADO[4]),
        .I1(DOADO[5]),
        .I2(read_data1),
        .I3(DOADO[12]),
        .I4(DOPADOP),
        .I5(\regs[27][31]_i_2_n_0 ),
        .O(E));
  LUT6 #(
    .INIT(64'h0800000000000000)) 
    \regs[25][31]_i_1 
       (.I0(\regs[27][31]_i_2_n_0 ),
        .I1(DOADO[4]),
        .I2(DOADO[5]),
        .I3(read_data1),
        .I4(DOPADOP),
        .I5(DOADO[12]),
        .O(\regs_reg[31][31]_i_4_3 ));
  LUT6 #(
    .INIT(64'h0800000000000000)) 
    \regs[26][31]_i_1 
       (.I0(\regs[27][31]_i_2_n_0 ),
        .I1(DOADO[5]),
        .I2(DOADO[4]),
        .I3(read_data1),
        .I4(DOPADOP),
        .I5(DOADO[12]),
        .O(\regs_reg[31][31]_i_4_1 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \regs[27][31]_i_1 
       (.I0(\regs[27][31]_i_2_n_0 ),
        .I1(DOADO[4]),
        .I2(DOADO[5]),
        .I3(read_data1),
        .I4(DOPADOP),
        .I5(DOADO[12]),
        .O(\regs_reg[31][31]_i_4 ));
  LUT6 #(
    .INIT(64'h7272727000000000)) 
    \regs[27][31]_i_2 
       (.I0(read_data1),
        .I1(DOADO[6]),
        .I2(\regs[27][31]_i_3_n_0 ),
        .I3(DOADO[5]),
        .I4(DOADO[4]),
        .I5(cpu_rst_reg_0),
        .O(\regs[27][31]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \regs[27][31]_i_3 
       (.I0(\regs_reg[31][31]_i_4_16 ),
        .I1(\regs_reg[31][31]_i_4_17 ),
        .O(\regs[27][31]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h1000000000000000)) 
    \regs[28][31]_i_1 
       (.I0(DOADO[4]),
        .I1(DOADO[5]),
        .I2(read_data1),
        .I3(DOADO[12]),
        .I4(DOPADOP),
        .I5(\regs[31][31]_i_3_n_0 ),
        .O(\regs_reg[31][31]_i_4_5 ));
  LUT6 #(
    .INIT(64'h0800000000000000)) 
    \regs[29][31]_i_1 
       (.I0(\regs[31][31]_i_3_n_0 ),
        .I1(DOADO[4]),
        .I2(DOADO[5]),
        .I3(read_data1),
        .I4(DOPADOP),
        .I5(DOADO[12]),
        .O(\regs_reg[31][31]_i_4_10 ));
  LUT6 #(
    .INIT(64'h0000000000000800)) 
    \regs[2][31]_i_1 
       (.I0(\regs[27][31]_i_2_n_0 ),
        .I1(DOADO[5]),
        .I2(DOADO[4]),
        .I3(read_data1),
        .I4(DOPADOP),
        .I5(DOADO[12]),
        .O(\regs_reg[31][31]_i_4_2 ));
  LUT6 #(
    .INIT(64'h0800000000000000)) 
    \regs[30][31]_i_1 
       (.I0(\regs[31][31]_i_3_n_0 ),
        .I1(DOADO[5]),
        .I2(DOADO[4]),
        .I3(read_data1),
        .I4(DOPADOP),
        .I5(DOADO[12]),
        .O(\regs_reg[31][31]_i_4_8 ));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][0]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[0]),
        .I5(\regs[31][0]_i_3_n_0 ),
        .O(fault_latched_reg_1[0]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFC0CA808)) 
    \regs[31][0]_i_3 
       (.I0(mem_reg_0_255_0_0_i_27_n_0),
        .I1(write_data[0]),
        .I2(alu_src_imm),
        .I3(immediate[0]),
        .I4(\regs[31][0]_i_5_n_0 ),
        .I5(\regs[31][0]_i_6_n_0 ),
        .O(\regs[31][0]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h00AC)) 
    \regs[31][0]_i_4 
       (.I0(\regs_reg[31][31]_i_4_15 ),
        .I1(\regs_reg[31][31]_i_4_16 ),
        .I2(branch_target_carry_i_6_n_0),
        .I3(branch_target_carry_i_5_n_0),
        .O(immediate[0]));
  LUT3 #(
    .INIT(8'h20)) 
    \regs[31][0]_i_5 
       (.I0(rs1_data[0]),
        .I1(alu_operation),
        .I2(\u_decoder/alu_operation__0 ),
        .O(\regs[31][0]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'hC0AA)) 
    \regs[31][0]_i_6 
       (.I0(mem_reg_0_255_0_0_i_9_0[0]),
        .I1(rs1_data[0]),
        .I2(alu_operation),
        .I3(\u_decoder/alu_operation__0 ),
        .O(\regs[31][0]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][10]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[10]),
        .I5(word_address[7]),
        .O(fault_latched_reg_1[10]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFF0CAA08)) 
    \regs[31][10]_i_3 
       (.I0(mem_reg_0_255_0_0_i_27_n_0),
        .I1(write_data[10]),
        .I2(alu_src_imm),
        .I3(\regs[31][10]_i_4_n_0 ),
        .I4(\regs[31][10]_i_5_n_0 ),
        .I5(\regs[31][10]_i_6_n_0 ),
        .O(word_address[7]));
  LUT3 #(
    .INIT(8'h80)) 
    \regs[31][10]_i_4 
       (.I0(read_data1),
        .I1(DOADO[15]),
        .I2(alu_src_imm),
        .O(\regs[31][10]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h20)) 
    \regs[31][10]_i_5 
       (.I0(rs1_data[10]),
        .I1(alu_operation),
        .I2(\u_decoder/alu_operation__0 ),
        .O(\regs[31][10]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'hC0AA)) 
    \regs[31][10]_i_6 
       (.I0(\regs_reg[31][11] [2]),
        .I1(rs1_data[10]),
        .I2(alu_operation),
        .I3(\u_decoder/alu_operation__0 ),
        .O(\regs[31][10]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][11]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[11]),
        .I5(\regs_reg[31][31]_i_4_14 ),
        .O(fault_latched_reg_1[11]));
  LUT5 #(
    .INIT(32'hEEE2E222)) 
    \regs[31][11]_i_3 
       (.I0(\regs_reg[31][11] [3]),
        .I1(\u_decoder/alu_operation__0 ),
        .I2(alu_operation),
        .I3(alu_b__0[11]),
        .I4(rs1_data[11]),
        .O(\regs_reg[31][31]_i_4_14 ));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \regs[31][11]_i_4 
       (.I0(\regs[31][11]_i_5_n_0 ),
        .I1(DOADO[9]),
        .I2(DOADO[1]),
        .I3(DOADO[15]),
        .I4(read_data1),
        .I5(i__carry_i_30_n_0),
        .O(\u_decoder/alu_operation__0 ));
  LUT3 #(
    .INIT(8'h20)) 
    \regs[31][11]_i_5 
       (.I0(DOADO[8]),
        .I1(DOADO[3]),
        .I2(read_data1),
        .O(\regs[31][11]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'h30383030)) 
    \regs[31][12]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[12]),
        .O(fault_latched_reg_1[12]));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][13]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[13]),
        .I5(\regs[31][13]_i_3_n_0 ),
        .O(fault_latched_reg_1[13]));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    \regs[31][13]_i_3 
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(\regs[31][13]_i_4_n_0 ),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[13]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[13]),
        .O(\regs[31][13]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hCA0A0A0A)) 
    \regs[31][13]_i_4 
       (.I0(\regs[31][15]_i_3_0 [1]),
        .I1(alu_operation),
        .I2(\u_decoder/alu_operation__0 ),
        .I3(alu_src_imm),
        .I4(immediate[9]),
        .O(\regs[31][13]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][14]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[14]),
        .I5(\regs[31][14]_i_3_n_0 ),
        .O(fault_latched_reg_1[14]));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    \regs[31][14]_i_3 
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(\regs[31][14]_i_4_n_0 ),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[14]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[14]),
        .O(\regs[31][14]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hCA0A0A0A)) 
    \regs[31][14]_i_4 
       (.I0(\regs[31][15]_i_3_0 [2]),
        .I1(alu_operation),
        .I2(\u_decoder/alu_operation__0 ),
        .I3(alu_src_imm),
        .I4(immediate[9]),
        .O(\regs[31][14]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][15]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[15]),
        .I5(\regs[31][15]_i_3_n_0 ),
        .O(fault_latched_reg_1[15]));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    \regs[31][15]_i_3 
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(\regs[31][15]_i_4_n_0 ),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[15]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[15]),
        .O(\regs[31][15]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hCA0A0A0A)) 
    \regs[31][15]_i_4 
       (.I0(\regs[31][15]_i_3_0 [3]),
        .I1(alu_operation),
        .I2(\u_decoder/alu_operation__0 ),
        .I3(alu_src_imm),
        .I4(immediate[9]),
        .O(\regs[31][15]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][16]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[16]),
        .I5(\regs[31][16]_i_3_n_0 ),
        .O(fault_latched_reg_1[16]));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    \regs[31][16]_i_3 
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(\regs[31][16]_i_4_n_0 ),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[16]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[16]),
        .O(\regs[31][16]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hCA0A0A0A)) 
    \regs[31][16]_i_4 
       (.I0(\regs[31][19]_i_3_0 [0]),
        .I1(alu_operation),
        .I2(\u_decoder/alu_operation__0 ),
        .I3(alu_src_imm),
        .I4(immediate[9]),
        .O(\regs[31][16]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][17]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[17]),
        .I5(\regs[31][17]_i_3_n_0 ),
        .O(fault_latched_reg_1[17]));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    \regs[31][17]_i_3 
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(\regs[31][17]_i_4_n_0 ),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[17]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[17]),
        .O(\regs[31][17]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h80FF8080)) 
    \regs[31][17]_i_4 
       (.I0(immediate[9]),
        .I1(alu_src_imm),
        .I2(mem_reg_0_255_0_0_i_27_n_0),
        .I3(\u_decoder/alu_operation__0 ),
        .I4(\regs[31][19]_i_3_0 [1]),
        .O(\regs[31][17]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][18]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[18]),
        .I5(\regs[31][18]_i_3_n_0 ),
        .O(fault_latched_reg_1[18]));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    \regs[31][18]_i_3 
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(\regs[31][18]_i_4_n_0 ),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[18]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[18]),
        .O(\regs[31][18]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hCA0A0A0A)) 
    \regs[31][18]_i_4 
       (.I0(\regs[31][19]_i_3_0 [2]),
        .I1(alu_operation),
        .I2(\u_decoder/alu_operation__0 ),
        .I3(alu_src_imm),
        .I4(immediate[9]),
        .O(\regs[31][18]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][19]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[19]),
        .I5(\regs[31][19]_i_3_n_0 ),
        .O(fault_latched_reg_1[19]));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    \regs[31][19]_i_3 
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(\regs[31][19]_i_4_n_0 ),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[19]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[19]),
        .O(\regs[31][19]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hCA0A0A0A)) 
    \regs[31][19]_i_4 
       (.I0(\regs[31][19]_i_3_0 [3]),
        .I1(alu_operation),
        .I2(\u_decoder/alu_operation__0 ),
        .I3(alu_src_imm),
        .I4(immediate[9]),
        .O(\regs[31][19]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][1]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[1]),
        .I5(\regs[31][1]_i_3_n_0 ),
        .O(fault_latched_reg_1[1]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFC0CA808)) 
    \regs[31][1]_i_3 
       (.I0(mem_reg_0_255_0_0_i_27_n_0),
        .I1(write_data[1]),
        .I2(alu_src_imm),
        .I3(immediate[1]),
        .I4(\regs[31][1]_i_4_n_0 ),
        .I5(\regs[31][1]_i_5_n_0 ),
        .O(\regs[31][1]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h20)) 
    \regs[31][1]_i_4 
       (.I0(rs1_data[1]),
        .I1(alu_operation),
        .I2(\u_decoder/alu_operation__0 ),
        .O(\regs[31][1]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hC0AA)) 
    \regs[31][1]_i_5 
       (.I0(mem_reg_0_255_0_0_i_9_0[1]),
        .I1(rs1_data[1]),
        .I2(alu_operation),
        .I3(\u_decoder/alu_operation__0 ),
        .O(\regs[31][1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][20]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[20]),
        .I5(\regs[31][20]_i_3_n_0 ),
        .O(fault_latched_reg_1[20]));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    \regs[31][20]_i_3 
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(\regs[31][20]_i_4_n_0 ),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[20]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[20]),
        .O(\regs[31][20]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hCA0A0A0A)) 
    \regs[31][20]_i_4 
       (.I0(\regs[31][23]_i_3_0 [0]),
        .I1(alu_operation),
        .I2(\u_decoder/alu_operation__0 ),
        .I3(alu_src_imm),
        .I4(immediate[9]),
        .O(\regs[31][20]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][21]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[21]),
        .I5(\regs[31][21]_i_3_n_0 ),
        .O(fault_latched_reg_1[21]));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    \regs[31][21]_i_3 
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(\regs[31][21]_i_4_n_0 ),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[21]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[21]),
        .O(\regs[31][21]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hCA0A0A0A)) 
    \regs[31][21]_i_4 
       (.I0(\regs[31][23]_i_3_0 [1]),
        .I1(alu_operation),
        .I2(\u_decoder/alu_operation__0 ),
        .I3(alu_src_imm),
        .I4(immediate[9]),
        .O(\regs[31][21]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][22]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[22]),
        .I5(\regs[31][22]_i_3_n_0 ),
        .O(fault_latched_reg_1[22]));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    \regs[31][22]_i_3 
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(\regs[31][22]_i_4_n_0 ),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[22]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[22]),
        .O(\regs[31][22]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h80FF8080)) 
    \regs[31][22]_i_4 
       (.I0(immediate[9]),
        .I1(alu_src_imm),
        .I2(mem_reg_0_255_0_0_i_27_n_0),
        .I3(\u_decoder/alu_operation__0 ),
        .I4(\regs[31][23]_i_3_0 [2]),
        .O(\regs[31][22]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][23]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[23]),
        .I5(\regs[31][23]_i_3_n_0 ),
        .O(fault_latched_reg_1[23]));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    \regs[31][23]_i_3 
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(\regs[31][23]_i_4_n_0 ),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[23]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[23]),
        .O(\regs[31][23]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hCA0A0A0A)) 
    \regs[31][23]_i_4 
       (.I0(\regs[31][23]_i_3_0 [3]),
        .I1(alu_operation),
        .I2(\u_decoder/alu_operation__0 ),
        .I3(alu_src_imm),
        .I4(immediate[9]),
        .O(\regs[31][23]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][24]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[24]),
        .I5(\regs[31][24]_i_3_n_0 ),
        .O(fault_latched_reg_1[24]));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    \regs[31][24]_i_3 
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(\regs[31][24]_i_4_n_0 ),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[24]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[24]),
        .O(\regs[31][24]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hCA0A0A0A)) 
    \regs[31][24]_i_4 
       (.I0(\regs[31][27]_i_3_0 [0]),
        .I1(alu_operation),
        .I2(\u_decoder/alu_operation__0 ),
        .I3(alu_src_imm),
        .I4(immediate[9]),
        .O(\regs[31][24]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][25]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[25]),
        .I5(\regs[31][25]_i_3_n_0 ),
        .O(fault_latched_reg_1[25]));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    \regs[31][25]_i_3 
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(\regs[31][25]_i_4_n_0 ),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[25]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[25]),
        .O(\regs[31][25]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hCA0A0A0A)) 
    \regs[31][25]_i_4 
       (.I0(\regs[31][27]_i_3_0 [1]),
        .I1(alu_operation),
        .I2(\u_decoder/alu_operation__0 ),
        .I3(alu_src_imm),
        .I4(immediate[9]),
        .O(\regs[31][25]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][26]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[26]),
        .I5(\regs[31][26]_i_3_n_0 ),
        .O(fault_latched_reg_1[26]));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    \regs[31][26]_i_3 
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(\regs[31][26]_i_4_n_0 ),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[26]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[26]),
        .O(\regs[31][26]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h80FF8080)) 
    \regs[31][26]_i_4 
       (.I0(immediate[9]),
        .I1(alu_src_imm),
        .I2(mem_reg_0_255_0_0_i_27_n_0),
        .I3(\u_decoder/alu_operation__0 ),
        .I4(\regs[31][27]_i_3_0 [2]),
        .O(\regs[31][26]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][27]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[27]),
        .I5(\regs[31][27]_i_3_n_0 ),
        .O(fault_latched_reg_1[27]));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    \regs[31][27]_i_3 
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(\regs[31][27]_i_4_n_0 ),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[27]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[27]),
        .O(\regs[31][27]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hCA0A0A0A)) 
    \regs[31][27]_i_4 
       (.I0(\regs[31][27]_i_3_0 [3]),
        .I1(alu_operation),
        .I2(\u_decoder/alu_operation__0 ),
        .I3(alu_src_imm),
        .I4(immediate[9]),
        .O(\regs[31][27]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][28]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[28]),
        .I5(\regs[31][28]_i_3_n_0 ),
        .O(fault_latched_reg_1[28]));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    \regs[31][28]_i_3 
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(\regs[31][28]_i_4_n_0 ),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[28]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[28]),
        .O(\regs[31][28]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hCA0A0A0A)) 
    \regs[31][28]_i_4 
       (.I0(\regs[31][31]_i_10_0 [0]),
        .I1(alu_operation),
        .I2(\u_decoder/alu_operation__0 ),
        .I3(alu_src_imm),
        .I4(immediate[9]),
        .O(\regs[31][28]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][29]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[29]),
        .I5(\regs[31][29]_i_3_n_0 ),
        .O(fault_latched_reg_1[29]));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    \regs[31][29]_i_3 
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(\regs[31][29]_i_4_n_0 ),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[29]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[29]),
        .O(\regs[31][29]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hCA0A0A0A)) 
    \regs[31][29]_i_4 
       (.I0(\regs[31][31]_i_10_0 [1]),
        .I1(alu_operation),
        .I2(\u_decoder/alu_operation__0 ),
        .I3(alu_src_imm),
        .I4(immediate[9]),
        .O(\regs[31][29]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][2]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[2]),
        .I5(A[0]),
        .O(fault_latched_reg_1[2]));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][30]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[30]),
        .I5(\regs[31][30]_i_3_n_0 ),
        .O(fault_latched_reg_1[30]));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    \regs[31][30]_i_3 
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(\regs[31][30]_i_4_n_0 ),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[30]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[30]),
        .O(\regs[31][30]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hCA0A0A0A)) 
    \regs[31][30]_i_4 
       (.I0(\regs[31][31]_i_10_0 [2]),
        .I1(alu_operation),
        .I2(\u_decoder/alu_operation__0 ),
        .I3(alu_src_imm),
        .I4(immediate[9]),
        .O(\regs[31][30]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \regs[31][31]_i_1 
       (.I0(\regs[31][31]_i_3_n_0 ),
        .I1(DOADO[4]),
        .I2(DOADO[5]),
        .I3(read_data1),
        .I4(DOPADOP),
        .I5(DOADO[12]),
        .O(\regs_reg[31][31]_i_4_6 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFF3C0A280)) 
    \regs[31][31]_i_10 
       (.I0(mem_reg_0_255_0_0_i_27_n_0),
        .I1(alu_src_imm),
        .I2(immediate[9]),
        .I3(write_data[31]),
        .I4(\regs[31][31]_i_30_n_0 ),
        .I5(\regs[31][31]_i_31_n_0 ),
        .O(\regs[31][31]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \regs[31][31]_i_11 
       (.I0(AR),
        .I1(fault_latched_reg),
        .O(cpu_rst_reg));
  LUT4 #(
    .INIT(16'h00E2)) 
    \regs[31][31]_i_12 
       (.I0(next_pc0[9]),
        .I1(p_4_in),
        .I2(\regs_reg[31][31]_i_4_52 [3]),
        .I3(AR),
        .O(ADDRARDADDR[9]));
  LUT4 #(
    .INIT(16'h00E2)) 
    \regs[31][31]_i_13 
       (.I0(next_pc0[8]),
        .I1(p_4_in),
        .I2(\regs_reg[31][31]_i_4_52 [2]),
        .I3(AR),
        .O(ADDRARDADDR[8]));
  LUT4 #(
    .INIT(16'h00E2)) 
    \regs[31][31]_i_14 
       (.I0(next_pc0[7]),
        .I1(p_4_in),
        .I2(\regs_reg[31][31]_i_4_52 [1]),
        .I3(AR),
        .O(ADDRARDADDR[7]));
  LUT4 #(
    .INIT(16'h00E2)) 
    \regs[31][31]_i_15 
       (.I0(next_pc0[6]),
        .I1(p_4_in),
        .I2(\regs_reg[31][31]_i_4_52 [0]),
        .I3(AR),
        .O(ADDRARDADDR[6]));
  LUT4 #(
    .INIT(16'h00E2)) 
    \regs[31][31]_i_16 
       (.I0(next_pc0[5]),
        .I1(p_4_in),
        .I2(\regs_reg[31][31]_i_4_53 [3]),
        .I3(AR),
        .O(ADDRARDADDR[5]));
  LUT4 #(
    .INIT(16'h00E2)) 
    \regs[31][31]_i_17 
       (.I0(next_pc0[4]),
        .I1(p_4_in),
        .I2(\regs_reg[31][31]_i_4_53 [2]),
        .I3(AR),
        .O(ADDRARDADDR[4]));
  LUT4 #(
    .INIT(16'h00E2)) 
    \regs[31][31]_i_18 
       (.I0(next_pc0[3]),
        .I1(p_4_in),
        .I2(\regs_reg[31][31]_i_4_53 [1]),
        .I3(AR),
        .O(ADDRARDADDR[3]));
  LUT4 #(
    .INIT(16'h00E2)) 
    \regs[31][31]_i_19 
       (.I0(next_pc0[2]),
        .I1(p_4_in),
        .I2(\regs_reg[31][31]_i_4_53 [0]),
        .I3(AR),
        .O(ADDRARDADDR[2]));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][31]_i_2 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[31]),
        .I5(\regs[31][31]_i_10_n_0 ),
        .O(fault_latched_reg_1[31]));
  LUT4 #(
    .INIT(16'h00E2)) 
    \regs[31][31]_i_20 
       (.I0(next_pc0[1]),
        .I1(p_4_in),
        .I2(O[3]),
        .I3(AR),
        .O(ADDRARDADDR[1]));
  LUT4 #(
    .INIT(16'h00E2)) 
    \regs[31][31]_i_21 
       (.I0(next_pc0[0]),
        .I1(p_4_in),
        .I2(O[2]),
        .I3(AR),
        .O(ADDRARDADDR[0]));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \regs[31][31]_i_22 
       (.I0(\pc_reg[27]_0 [3]),
        .I1(\pc_reg[23]_0 [2]),
        .I2(\pc_reg[30]_0 [1]),
        .I3(\pc_reg[27]_0 [0]),
        .O(\regs[31][31]_i_22_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \regs[31][31]_i_23 
       (.I0(\pc_reg[31]_0 ),
        .I1(\pc_reg[27]_0 [2]),
        .I2(\pc_reg[30]_0 [2]),
        .I3(\pc_reg[30]_0 [0]),
        .O(\regs[31][31]_i_23_n_0 ));
  LUT3 #(
    .INIT(8'hFE)) 
    \regs[31][31]_i_24 
       (.I0(\pc_reg[19]_0 [0]),
        .I1(\pc_reg[19]_0 [3]),
        .I2(\pc_reg[23]_0 [1]),
        .O(\regs[31][31]_i_24_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \regs[31][31]_i_25 
       (.I0(\pc_reg[15]_0 [3]),
        .I1(\pc_reg[15]_0 [2]),
        .I2(\pc_reg[15]_0 [1]),
        .I3(\pc_reg[19]_0 [1]),
        .O(\regs[31][31]_i_25_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \regs[31][31]_i_26 
       (.I0(\pc_reg[23]_0 [3]),
        .I1(\pc_reg[19]_0 [2]),
        .I2(\pc_reg[27]_0 [1]),
        .I3(\pc_reg[23]_0 [0]),
        .O(\regs[31][31]_i_26_n_0 ));
  LUT5 #(
    .INIT(32'h80FF8080)) 
    \regs[31][31]_i_27 
       (.I0(immediate[9]),
        .I1(alu_src_imm),
        .I2(mem_reg_0_255_0_0_i_27_n_0),
        .I3(\u_decoder/alu_operation__0 ),
        .I4(\regs[31][15]_i_3_0 [0]),
        .O(\regs[31][31]_i_27_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFDFF)) 
    \regs[31][31]_i_28 
       (.I0(\virtual_seg_OBUF[37]_inst_i_9_n_0 ),
        .I1(\regs[31][29]_i_3_n_0 ),
        .I2(\regs[31][26]_i_3_n_0 ),
        .I3(\virtual_seg_OBUF[37]_inst_i_10_n_0 ),
        .I4(\regs[31][30]_i_3_n_0 ),
        .I5(\regs[31][28]_i_3_n_0 ),
        .O(\regs[31][31]_i_28_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFEFFFF)) 
    \regs[31][31]_i_29 
       (.I0(\regs[31][23]_i_3_n_0 ),
        .I1(\regs[31][20]_i_3_n_0 ),
        .I2(\regs[31][25]_i_3_n_0 ),
        .I3(\regs[31][22]_i_3_n_0 ),
        .I4(\virtual_seg_OBUF[37]_inst_i_12_n_0 ),
        .I5(\regs[31][31]_i_10_n_0 ),
        .O(\regs[31][31]_i_29_n_0 ));
  LUT3 #(
    .INIT(8'h80)) 
    \regs[31][31]_i_3 
       (.I0(read_data1),
        .I1(DOADO[6]),
        .I2(cpu_rst_reg_0),
        .O(\regs[31][31]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h20)) 
    \regs[31][31]_i_30 
       (.I0(\u_decoder/alu_operation__0 ),
        .I1(alu_operation),
        .I2(rs1_data__0),
        .O(\regs[31][31]_i_30_n_0 ));
  LUT4 #(
    .INIT(16'hC0AA)) 
    \regs[31][31]_i_31 
       (.I0(\regs[31][31]_i_10_0 [3]),
        .I1(rs1_data__0),
        .I2(alu_operation),
        .I3(\u_decoder/alu_operation__0 ),
        .O(\regs[31][31]_i_31_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \regs[31][31]_i_5 
       (.I0(\regs[31][31]_i_22_n_0 ),
        .I1(\regs[31][31]_i_23_n_0 ),
        .I2(\regs[31][31]_i_24_n_0 ),
        .I3(\regs[31][31]_i_25_n_0 ),
        .I4(\regs[31][31]_i_26_n_0 ),
        .I5(\pc_reg[15]_0 [0]),
        .O(read_data1));
  LUT5 #(
    .INIT(32'h00200000)) 
    \regs[31][31]_i_6 
       (.I0(read_data1),
        .I1(DOADO[2]),
        .I2(DOADO[0]),
        .I3(DOPADOP),
        .I4(\virtual_led_OBUF[6]_inst_i_6_n_0 ),
        .O(decode_mem_read));
  LUT6 #(
    .INIT(64'hFFFFFECCFCCCFCCC)) 
    \regs[31][31]_i_7 
       (.I0(mem_reg_0_255_0_0_i_18_n_0),
        .I1(\regs[31][31]_i_27_n_0 ),
        .I2(mem_reg_0_255_0_0_i_20_n_0),
        .I3(rs1_data[12]),
        .I4(mem_reg_0_255_0_0_i_21_n_0),
        .I5(write_data[12]),
        .O(\regs[31][31]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \regs[31][31]_i_8 
       (.I0(\regs[31][14]_i_3_n_0 ),
        .I1(\regs[31][15]_i_3_n_0 ),
        .I2(\regs[31][13]_i_3_n_0 ),
        .I3(\regs[31][17]_i_3_n_0 ),
        .I4(\regs[31][31]_i_28_n_0 ),
        .I5(\regs[31][31]_i_29_n_0 ),
        .O(\regs[31][31]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][3]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[3]),
        .I5(mem_reg_0_255_0_0_i_32_0),
        .O(fault_latched_reg_1[3]));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][4]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[4]),
        .I5(A[1]),
        .O(fault_latched_reg_1[4]));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][5]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[5]),
        .I5(A[2]),
        .O(fault_latched_reg_1[5]));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][6]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[6]),
        .I5(A[3]),
        .O(fault_latched_reg_1[6]));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][7]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[7]),
        .I5(word_address[4]),
        .O(fault_latched_reg_1[7]));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][8]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[8]),
        .I5(A[5]),
        .O(fault_latched_reg_1[8]));
  LUT6 #(
    .INIT(64'h333B333300080000)) 
    \regs[31][9]_i_1 
       (.I0(fault_latched_reg),
        .I1(decode_mem_read),
        .I2(\regs[31][31]_i_7_n_0 ),
        .I3(\regs[31][31]_i_8_n_0 ),
        .I4(read_data0[9]),
        .I5(A[6]),
        .O(fault_latched_reg_1[9]));
  LUT6 #(
    .INIT(64'h0000000000008000)) 
    \regs[3][31]_i_1 
       (.I0(\regs[27][31]_i_2_n_0 ),
        .I1(DOADO[4]),
        .I2(DOADO[5]),
        .I3(read_data1),
        .I4(DOPADOP),
        .I5(DOADO[12]),
        .O(\regs_reg[31][31]_i_4_0 ));
  LUT6 #(
    .INIT(64'h0F0F0F1F00000000)) 
    \regs[4][31]_i_1 
       (.I0(DOADO[12]),
        .I1(DOPADOP),
        .I2(read_data1),
        .I3(DOADO[4]),
        .I4(DOADO[5]),
        .I5(\regs[31][31]_i_3_n_0 ),
        .O(\regs_reg[31][31]_i_4_12 ));
  LUT6 #(
    .INIT(64'h0000000000000800)) 
    \regs[5][31]_i_1 
       (.I0(\regs[31][31]_i_3_n_0 ),
        .I1(DOADO[4]),
        .I2(DOADO[5]),
        .I3(read_data1),
        .I4(DOPADOP),
        .I5(DOADO[12]),
        .O(\regs_reg[31][31]_i_4_11 ));
  LUT6 #(
    .INIT(64'h0000000000000800)) 
    \regs[6][31]_i_1 
       (.I0(\regs[31][31]_i_3_n_0 ),
        .I1(DOADO[5]),
        .I2(DOADO[4]),
        .I3(read_data1),
        .I4(DOPADOP),
        .I5(DOADO[12]),
        .O(\regs_reg[31][31]_i_4_9 ));
  LUT6 #(
    .INIT(64'h0000000000008000)) 
    \regs[7][31]_i_1 
       (.I0(\regs[31][31]_i_3_n_0 ),
        .I1(DOADO[4]),
        .I2(DOADO[5]),
        .I3(read_data1),
        .I4(DOPADOP),
        .I5(DOADO[12]),
        .O(\regs_reg[31][31]_i_4_7 ));
  LUT6 #(
    .INIT(64'hFAFC0AFCFA0C0A0C)) 
    \virtual_led_OBUF[0]_inst_i_1 
       (.I0(Q[0]),
        .I1(debug_wb_pc),
        .I2(virtual_key[1]),
        .I3(virtual_key[0]),
        .I4(virtual_sw[0]),
        .I5(\status_buffer_reg[14][4] [0]),
        .O(D[0]));
  LUT6 #(
    .INIT(64'hFAFC0AFCFA0C0A0C)) 
    \virtual_led_OBUF[1]_inst_i_1 
       (.I0(Q[1]),
        .I1(S[0]),
        .I2(virtual_key[1]),
        .I3(virtual_key[0]),
        .I4(virtual_sw[1]),
        .I5(\status_buffer_reg[14][4] [1]),
        .O(D[1]));
  LUT6 #(
    .INIT(64'hFAFC0AFCFA0C0A0C)) 
    \virtual_led_OBUF[2]_inst_i_1 
       (.I0(Q[2]),
        .I1(DI),
        .I2(virtual_key[1]),
        .I3(virtual_key[0]),
        .I4(virtual_sw[2]),
        .I5(\status_buffer_reg[14][4] [2]),
        .O(D[2]));
  LUT6 #(
    .INIT(64'hFAFC0AFCFA0C0A0C)) 
    \virtual_led_OBUF[3]_inst_i_1 
       (.I0(Q[3]),
        .I1(S[2]),
        .I2(virtual_key[1]),
        .I3(virtual_key[0]),
        .I4(virtual_sw[3]),
        .I5(\status_buffer_reg[14][4] [3]),
        .O(D[3]));
  LUT6 #(
    .INIT(64'hFAFC0AFCFA0C0A0C)) 
    \virtual_led_OBUF[4]_inst_i_1 
       (.I0(Q[4]),
        .I1(S[3]),
        .I2(virtual_key[1]),
        .I3(virtual_key[0]),
        .I4(virtual_sw[4]),
        .I5(\status_buffer_reg[14][4] [4]),
        .O(D[4]));
  LUT6 #(
    .INIT(64'hFFAC0FACF0AC00AC)) 
    \virtual_led_OBUF[5]_inst_i_1 
       (.I0(cpu_rst_reg_0),
        .I1(\pc_reg[8]_0 [0]),
        .I2(virtual_key[1]),
        .I3(virtual_key[0]),
        .I4(virtual_sw[5]),
        .I5(Q[5]),
        .O(D[5]));
  LUT6 #(
    .INIT(64'hF0F0F0F0F0F7F0FF)) 
    \virtual_led_OBUF[6]_inst_i_3 
       (.I0(read_data1),
        .I1(DOADO[2]),
        .I2(\virtual_led_OBUF[6]_inst_i_4_n_0 ),
        .I3(\virtual_led_OBUF[6]_inst_i_5_n_0 ),
        .I4(i__carry_i_27_n_0),
        .I5(\virtual_led_OBUF[6]_inst_i_6_n_0 ),
        .O(\regs_reg[31][31]_i_4_13 ));
  LUT3 #(
    .INIT(8'hDF)) 
    \virtual_led_OBUF[6]_inst_i_4 
       (.I0(DOADO[0]),
        .I1(DOPADOP),
        .I2(read_data1),
        .O(\virtual_led_OBUF[6]_inst_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h0020)) 
    \virtual_led_OBUF[6]_inst_i_5 
       (.I0(read_data1),
        .I1(DOADO[3]),
        .I2(DOADO[1]),
        .I3(\virtual_led_OBUF[6]_inst_i_7_n_0 ),
        .O(\virtual_led_OBUF[6]_inst_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0000010000000000)) 
    \virtual_led_OBUF[6]_inst_i_6 
       (.I0(DOADO[1]),
        .I1(DOADO[7]),
        .I2(DOADO[9]),
        .I3(read_data1),
        .I4(DOADO[3]),
        .I5(DOADO[8]),
        .O(\virtual_led_OBUF[6]_inst_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hEAFAEAFAFAFAFAAA)) 
    \virtual_led_OBUF[6]_inst_i_7 
       (.I0(\virtual_led_OBUF[6]_inst_i_8_n_0 ),
        .I1(DOADO[15]),
        .I2(read_data1),
        .I3(DOADO[9]),
        .I4(DOADO[7]),
        .I5(DOADO[8]),
        .O(\virtual_led_OBUF[6]_inst_i_7_n_0 ));
  LUT3 #(
    .INIT(8'hF7)) 
    \virtual_led_OBUF[6]_inst_i_8 
       (.I0(read_data1),
        .I1(DOADO[2]),
        .I2(\regs_reg[31][31]_i_4_17 ),
        .O(\virtual_led_OBUF[6]_inst_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hFFAC0FACF0AC00AC)) 
    \virtual_led_OBUF[7]_inst_i_1 
       (.I0(virtual_seg_OBUF[0]),
        .I1(\pc_reg[8]_0 [2]),
        .I2(virtual_key[1]),
        .I3(virtual_key[0]),
        .I4(virtual_sw[6]),
        .I5(Q[6]),
        .O(D[6]));
  LUT2 #(
    .INIT(4'h2)) 
    \virtual_seg_OBUF[27]_inst_i_1 
       (.I0(fault_latched_reg),
        .I1(\regs_reg[31][31]_i_4_13 ),
        .O(virtual_seg_OBUF[1]));
  LUT4 #(
    .INIT(16'h0002)) 
    \virtual_seg_OBUF[37]_inst_i_1 
       (.I0(\virtual_seg_OBUF[37]_inst_i_2_n_0 ),
        .I1(AR),
        .I2(p_2_in),
        .I3(fault_latched),
        .O(cpu_rst_reg_0));
  LUT2 #(
    .INIT(4'h1)) 
    \virtual_seg_OBUF[37]_inst_i_10 
       (.I0(\regs[31][21]_i_3_n_0 ),
        .I1(\regs[31][18]_i_3_n_0 ),
        .O(\virtual_seg_OBUF[37]_inst_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h0001)) 
    \virtual_seg_OBUF[37]_inst_i_11 
       (.I0(\regs[31][29]_i_3_n_0 ),
        .I1(\regs[31][28]_i_3_n_0 ),
        .I2(\regs[31][30]_i_3_n_0 ),
        .I3(\regs[31][25]_i_3_n_0 ),
        .O(\virtual_seg_OBUF[37]_inst_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \virtual_seg_OBUF[37]_inst_i_12 
       (.I0(\regs[31][27]_i_3_n_0 ),
        .I1(\regs[31][24]_i_3_n_0 ),
        .O(\virtual_seg_OBUF[37]_inst_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h0F0007000F000000)) 
    \virtual_seg_OBUF[37]_inst_i_2 
       (.I0(read_data1),
        .I1(DOADO[2]),
        .I2(\virtual_led_OBUF[6]_inst_i_4_n_0 ),
        .I3(writeback_enable0),
        .I4(\virtual_led_OBUF[6]_inst_i_5_n_0 ),
        .I5(\virtual_led_OBUF[6]_inst_i_6_n_0 ),
        .O(\virtual_seg_OBUF[37]_inst_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hEAAAEAAAEAAAAAAA)) 
    \virtual_seg_OBUF[37]_inst_i_3 
       (.I0(\virtual_seg_OBUF[7]_inst_i_2_n_0 ),
        .I1(\virtual_seg_OBUF[37]_inst_i_5_n_0 ),
        .I2(\virtual_seg_OBUF[37]_inst_i_6_n_0 ),
        .I3(\virtual_seg_OBUF[37]_inst_i_7_n_0 ),
        .I4(O[0]),
        .I5(O[1]),
        .O(p_2_in));
  LUT6 #(
    .INIT(64'hFF00FF00FF00FE00)) 
    \virtual_seg_OBUF[37]_inst_i_4 
       (.I0(DOADO[6]),
        .I1(DOADO[12]),
        .I2(DOPADOP),
        .I3(read_data1),
        .I4(DOADO[5]),
        .I5(DOADO[4]),
        .O(writeback_enable0));
  LUT6 #(
    .INIT(64'h0000000800000000)) 
    \virtual_seg_OBUF[37]_inst_i_5 
       (.I0(\virtual_seg_OBUF[7]_inst_i_8_n_0 ),
        .I1(\virtual_seg_OBUF[37]_inst_i_8_n_0 ),
        .I2(mem_reg_0_255_0_0_i_32_0),
        .I3(\regs_reg[31][31]_i_4_14 ),
        .I4(\regs[31][31]_i_7_n_0 ),
        .I5(\virtual_seg_OBUF[7]_inst_i_6_n_0 ),
        .O(\virtual_seg_OBUF[37]_inst_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000001000)) 
    \virtual_seg_OBUF[37]_inst_i_6 
       (.I0(\regs[31][23]_i_3_n_0 ),
        .I1(\regs[31][20]_i_3_n_0 ),
        .I2(\virtual_seg_OBUF[37]_inst_i_9_n_0 ),
        .I3(\virtual_seg_OBUF[37]_inst_i_10_n_0 ),
        .I4(\regs[31][22]_i_3_n_0 ),
        .I5(\regs[31][31]_i_10_n_0 ),
        .O(\virtual_seg_OBUF[37]_inst_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h0200)) 
    \virtual_seg_OBUF[37]_inst_i_7 
       (.I0(\virtual_seg_OBUF[37]_inst_i_11_n_0 ),
        .I1(\regs[31][17]_i_3_n_0 ),
        .I2(\regs[31][26]_i_3_n_0 ),
        .I3(\virtual_seg_OBUF[37]_inst_i_12_n_0 ),
        .O(\virtual_seg_OBUF[37]_inst_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h0010)) 
    \virtual_seg_OBUF[37]_inst_i_8 
       (.I0(\regs[31][0]_i_3_n_0 ),
        .I1(\regs[31][1]_i_3_n_0 ),
        .I2(branch_target_carry_i_5_n_0),
        .I3(word_address[0]),
        .O(\virtual_seg_OBUF[37]_inst_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \virtual_seg_OBUF[37]_inst_i_9 
       (.I0(\regs[31][19]_i_3_n_0 ),
        .I1(\regs[31][16]_i_3_n_0 ),
        .O(\virtual_seg_OBUF[37]_inst_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF11100100)) 
    \virtual_seg_OBUF[6]_inst_i_11 
       (.I0(\virtual_seg_OBUF[6]_inst_i_4 ),
        .I1(virtual_key[0]),
        .I2(virtual_key[1]),
        .I3(S[3]),
        .I4(\status_buffer_reg[14][4] [4]),
        .I5(\virtual_seg_OBUF[6]_inst_i_17_n_0 ),
        .O(\count_reg[4] ));
  LUT5 #(
    .INIT(32'h000A0C00)) 
    \virtual_seg_OBUF[6]_inst_i_17 
       (.I0(debug_wb_pc),
        .I1(Q[4]),
        .I2(virtual_key[1]),
        .I3(virtual_key[0]),
        .I4(\virtual_seg_OBUF[6]_inst_i_4 ),
        .O(\virtual_seg_OBUF[6]_inst_i_17_n_0 ));
  LUT6 #(
    .INIT(64'h0000FFFF0000EEEA)) 
    \virtual_seg_OBUF[7]_inst_i_1 
       (.I0(\virtual_seg_OBUF[7]_inst_i_2_n_0 ),
        .I1(p_4_in),
        .I2(O[0]),
        .I3(O[1]),
        .I4(AR),
        .I5(fault_latched),
        .O(virtual_seg_OBUF[0]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFC8)) 
    \virtual_seg_OBUF[7]_inst_i_2 
       (.I0(decode_mem_read),
        .I1(\virtual_seg_OBUF[7]_inst_i_4_n_0 ),
        .I2(\virtual_seg_OBUF[7]_inst_i_5_n_0 ),
        .I3(debug_wb_pc),
        .I4(S[0]),
        .I5(\regs_reg[31][31]_i_4_13 ),
        .O(\virtual_seg_OBUF[7]_inst_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h80000000)) 
    \virtual_seg_OBUF[7]_inst_i_3 
       (.I0(\virtual_seg_OBUF[37]_inst_i_7_n_0 ),
        .I1(\virtual_seg_OBUF[37]_inst_i_6_n_0 ),
        .I2(\virtual_seg_OBUF[7]_inst_i_6_n_0 ),
        .I3(\virtual_seg_OBUF[7]_inst_i_7_n_0 ),
        .I4(\virtual_seg_OBUF[7]_inst_i_8_n_0 ),
        .O(p_4_in));
  LUT6 #(
    .INIT(64'hFFFFFFFFFCAAC0AA)) 
    \virtual_seg_OBUF[7]_inst_i_4 
       (.I0(mem_reg_0_255_0_0_i_9_0[0]),
        .I1(rs1_data[0]),
        .I2(alu_operation),
        .I3(\u_decoder/alu_operation__0 ),
        .I4(alu_b__0[0]),
        .I5(\regs[31][1]_i_3_n_0 ),
        .O(\virtual_seg_OBUF[7]_inst_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h80)) 
    \virtual_seg_OBUF[7]_inst_i_5 
       (.I0(read_data1),
        .I1(DOADO[2]),
        .I2(\virtual_led_OBUF[6]_inst_i_6_n_0 ),
        .O(\virtual_seg_OBUF[7]_inst_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h0001)) 
    \virtual_seg_OBUF[7]_inst_i_6 
       (.I0(word_address[6]),
        .I1(word_address[5]),
        .I2(word_address[3]),
        .I3(word_address[2]),
        .O(\virtual_seg_OBUF[7]_inst_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000004)) 
    \virtual_seg_OBUF[7]_inst_i_7 
       (.I0(\virtual_seg_OBUF[7]_inst_i_4_n_0 ),
        .I1(branch_target_carry_i_5_n_0),
        .I2(word_address[0]),
        .I3(mem_reg_0_255_0_0_i_32_0),
        .I4(\regs_reg[31][31]_i_4_14 ),
        .I5(\regs[31][31]_i_7_n_0 ),
        .O(\virtual_seg_OBUF[7]_inst_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \virtual_seg_OBUF[7]_inst_i_8 
       (.I0(word_address[1]),
        .I1(\regs[31][15]_i_3_n_0 ),
        .I2(\regs[31][14]_i_3_n_0 ),
        .I3(\regs[31][13]_i_3_n_0 ),
        .I4(A[4]),
        .I5(word_address[7]),
        .O(\virtual_seg_OBUF[7]_inst_i_8_n_0 ));
endmodule

module rv32_regfile
   (write_data,
    Q,
    \regs_reg[27][31]_0 ,
    \regs_reg[31][31]_0 ,
    \regs_reg[1][30]_0 ,
    \regs_reg[3][30]_0 ,
    \regs_reg[24][30]_0 ,
    \regs_reg[7][30]_0 ,
    \regs_reg[29][31]_0 ,
    \regs_reg[28][10]_0 ,
    rs1_data,
    rs1_data__0,
    \regs_reg[26][31]_0 ,
    \regs_reg[6][31]_0 ,
    \regs_reg[5][31]_0 ,
    mem_reg_0_255_4_4,
    mem_reg_0_255_4_4_0,
    mem_reg_0_255_4_4_1,
    mem_reg_0_255_7_7,
    mem_reg_0_255_7_7_0,
    mem_reg_0_255_7_7_1,
    mem_reg_0_255_10_10,
    mem_reg_0_255_10_10_0,
    mem_reg_0_255_10_10_1,
    mem_reg_0_255_8_8,
    mem_reg_0_255_8_8_0,
    mem_reg_0_255_8_8_1,
    mem_reg_0_255_9_9,
    mem_reg_0_255_9_9_0,
    mem_reg_0_255_9_9_1,
    mem_reg_0_255_5_5,
    mem_reg_0_255_5_5_0,
    mem_reg_0_255_5_5_1,
    mem_reg_0_255_6_6,
    mem_reg_0_255_6_6_0,
    mem_reg_0_255_6_6_1,
    mem_reg_0_255_3_3,
    mem_reg_0_255_3_3_0,
    mem_reg_0_255_3_3_1,
    mem_reg_0_255_11_11,
    mem_reg_0_255_11_11_0,
    mem_reg_0_255_11_11_1,
    mem_reg_0_255_0_0,
    mem_reg_0_255_0_0_0,
    mem_reg_0_255_0_0_1,
    mem_reg_0_255_1_1,
    mem_reg_0_255_1_1_0,
    mem_reg_0_255_1_1_1,
    mem_reg_0_255_2_2,
    mem_reg_0_255_2_2_0,
    mem_reg_0_255_2_2_1,
    mem_reg_0_255_12_12,
    mem_reg_0_255_31_31,
    mem_reg_0_255_19_19,
    mem_reg_0_255_19_19_0,
    mem_reg_0_255_19_19_1,
    mem_reg_0_255_16_16,
    mem_reg_0_255_16_16_0,
    mem_reg_0_255_16_16_1,
    mem_reg_0_255_29_29,
    mem_reg_0_255_29_29_0,
    mem_reg_0_255_29_29_1,
    mem_reg_0_255_26_26,
    mem_reg_0_255_30_30,
    mem_reg_0_255_30_30_0,
    mem_reg_0_255_30_30_1,
    mem_reg_0_255_28_28,
    mem_reg_0_255_28_28_0,
    mem_reg_0_255_28_28_1,
    mem_reg_0_255_21_21,
    mem_reg_0_255_21_21_0,
    mem_reg_0_255_21_21_1,
    mem_reg_0_255_18_18,
    mem_reg_0_255_18_18_0,
    mem_reg_0_255_18_18_1,
    mem_reg_0_255_14_14,
    mem_reg_0_255_14_14_0,
    mem_reg_0_255_14_14_1,
    mem_reg_0_255_15_15,
    mem_reg_0_255_15_15_0,
    mem_reg_0_255_15_15_1,
    mem_reg_0_255_17_17,
    mem_reg_0_255_13_13,
    mem_reg_0_255_13_13_0,
    mem_reg_0_255_13_13_1,
    mem_reg_0_255_23_23,
    mem_reg_0_255_23_23_0,
    mem_reg_0_255_23_23_1,
    mem_reg_0_255_20_20,
    mem_reg_0_255_20_20_0,
    mem_reg_0_255_20_20_1,
    mem_reg_0_255_25_25,
    mem_reg_0_255_25_25_0,
    mem_reg_0_255_25_25_1,
    mem_reg_0_255_22_22,
    mem_reg_0_255_27_27,
    mem_reg_0_255_27_27_0,
    mem_reg_0_255_27_27_1,
    mem_reg_0_255_24_24,
    mem_reg_0_255_24_24_0,
    mem_reg_0_255_24_24_1,
    mem_reg_0_255_31_31_0,
    mem_reg_0_255_31_31_i_1_0,
    mem_reg_0_255_31_31_i_1_1,
    mem_reg_0_255_24_24_i_1_0,
    mem_reg_0_255_24_24_i_1_1,
    mem_reg_0_255_31_31_i_1_2,
    mem_reg_0_255_31_31_i_1_3,
    mem_reg_0_255_31_31_i_3_0,
    mem_reg_0_255_31_31_i_3_1,
    mem_reg_0_255_31_31_i_3_2,
    i__carry__6_i_14_0,
    mem_reg_0_255_31_31_i_3_3,
    i__carry__6_i_14_1,
    \_inferred__1/i__carry__0 ,
    \_inferred__1/i__carry__0_0 ,
    \regs[31][31]_i_30 ,
    \regs[31][31]_i_30_0 ,
    \_inferred__1/i__carry__0_1 ,
    i__carry__6_i_14_2,
    \_inferred__1/i__carry__1 ,
    \_inferred__1/i__carry__1_0 ,
    \_inferred__1/i__carry__1_1 ,
    \_inferred__1/i__carry__1_2 ,
    \_inferred__1/i__carry__0_2 ,
    \_inferred__1/i__carry__0_3 ,
    \_inferred__1/i__carry ,
    \_inferred__1/i__carry_0 ,
    \_inferred__1/i__carry__1_3 ,
    \_inferred__1/i__carry_1 ,
    \_inferred__1/i__carry_2 ,
    \_inferred__1/i__carry_3 ,
    \_inferred__1/i__carry_4 ,
    \_inferred__1/i__carry_5 ,
    \_inferred__1/i__carry_6 ,
    \_inferred__1/i__carry__2 ,
    \_inferred__1/i__carry__3 ,
    \_inferred__1/i__carry__3_0 ,
    \_inferred__1/i__carry__6 ,
    \_inferred__1/i__carry__5 ,
    \_inferred__1/i__carry__6_0 ,
    \_inferred__1/i__carry__6_1 ,
    \_inferred__1/i__carry__4 ,
    \_inferred__1/i__carry__3_1 ,
    \_inferred__1/i__carry__2_0 ,
    \_inferred__1/i__carry__2_1 ,
    \_inferred__1/i__carry__3_2 ,
    \_inferred__1/i__carry__2_2 ,
    \_inferred__1/i__carry__4_0 ,
    \_inferred__1/i__carry__4_1 ,
    \_inferred__1/i__carry__5_0 ,
    \_inferred__1/i__carry__4_2 ,
    \_inferred__1/i__carry__5_1 ,
    \_inferred__1/i__carry__5_2 ,
    \regs[31][31]_i_30_1 ,
    DOADO,
    DOPADOP,
    read_data1,
    AR,
    E,
    D,
    CLK_50M_IBUF_BUFG,
    \regs_reg[30][31]_0 ,
    \regs_reg[29][31]_1 ,
    \regs_reg[28][31]_0 ,
    \regs_reg[27][31]_1 ,
    \regs_reg[26][31]_1 ,
    \regs_reg[25][31]_0 ,
    \regs_reg[24][31]_0 ,
    \regs_reg[7][31]_0 ,
    \regs_reg[6][31]_1 ,
    \regs_reg[5][31]_1 ,
    \regs_reg[4][31]_0 ,
    \regs_reg[3][31]_0 ,
    \regs_reg[2][31]_0 ,
    \regs_reg[1][31]_0 );
  output [31:0]write_data;
  output [31:0]Q;
  output [4:0]\regs_reg[27][31]_0 ;
  output [31:0]\regs_reg[31][31]_0 ;
  output [26:0]\regs_reg[1][30]_0 ;
  output [26:0]\regs_reg[3][30]_0 ;
  output [26:0]\regs_reg[24][30]_0 ;
  output [26:0]\regs_reg[7][30]_0 ;
  output [25:0]\regs_reg[29][31]_0 ;
  output [5:0]\regs_reg[28][10]_0 ;
  output [30:0]rs1_data;
  output [0:0]rs1_data__0;
  output [31:0]\regs_reg[26][31]_0 ;
  output [31:0]\regs_reg[6][31]_0 ;
  output [31:0]\regs_reg[5][31]_0 ;
  input mem_reg_0_255_4_4;
  input mem_reg_0_255_4_4_0;
  input mem_reg_0_255_4_4_1;
  input mem_reg_0_255_7_7;
  input mem_reg_0_255_7_7_0;
  input mem_reg_0_255_7_7_1;
  input mem_reg_0_255_10_10;
  input mem_reg_0_255_10_10_0;
  input mem_reg_0_255_10_10_1;
  input mem_reg_0_255_8_8;
  input mem_reg_0_255_8_8_0;
  input mem_reg_0_255_8_8_1;
  input mem_reg_0_255_9_9;
  input mem_reg_0_255_9_9_0;
  input mem_reg_0_255_9_9_1;
  input mem_reg_0_255_5_5;
  input mem_reg_0_255_5_5_0;
  input mem_reg_0_255_5_5_1;
  input mem_reg_0_255_6_6;
  input mem_reg_0_255_6_6_0;
  input mem_reg_0_255_6_6_1;
  input mem_reg_0_255_3_3;
  input mem_reg_0_255_3_3_0;
  input mem_reg_0_255_3_3_1;
  input mem_reg_0_255_11_11;
  input mem_reg_0_255_11_11_0;
  input mem_reg_0_255_11_11_1;
  input mem_reg_0_255_0_0;
  input mem_reg_0_255_0_0_0;
  input mem_reg_0_255_0_0_1;
  input mem_reg_0_255_1_1;
  input mem_reg_0_255_1_1_0;
  input mem_reg_0_255_1_1_1;
  input mem_reg_0_255_2_2;
  input mem_reg_0_255_2_2_0;
  input mem_reg_0_255_2_2_1;
  input mem_reg_0_255_12_12;
  input mem_reg_0_255_31_31;
  input mem_reg_0_255_19_19;
  input mem_reg_0_255_19_19_0;
  input mem_reg_0_255_19_19_1;
  input mem_reg_0_255_16_16;
  input mem_reg_0_255_16_16_0;
  input mem_reg_0_255_16_16_1;
  input mem_reg_0_255_29_29;
  input mem_reg_0_255_29_29_0;
  input mem_reg_0_255_29_29_1;
  input mem_reg_0_255_26_26;
  input mem_reg_0_255_30_30;
  input mem_reg_0_255_30_30_0;
  input mem_reg_0_255_30_30_1;
  input mem_reg_0_255_28_28;
  input mem_reg_0_255_28_28_0;
  input mem_reg_0_255_28_28_1;
  input mem_reg_0_255_21_21;
  input mem_reg_0_255_21_21_0;
  input mem_reg_0_255_21_21_1;
  input mem_reg_0_255_18_18;
  input mem_reg_0_255_18_18_0;
  input mem_reg_0_255_18_18_1;
  input mem_reg_0_255_14_14;
  input mem_reg_0_255_14_14_0;
  input mem_reg_0_255_14_14_1;
  input mem_reg_0_255_15_15;
  input mem_reg_0_255_15_15_0;
  input mem_reg_0_255_15_15_1;
  input mem_reg_0_255_17_17;
  input mem_reg_0_255_13_13;
  input mem_reg_0_255_13_13_0;
  input mem_reg_0_255_13_13_1;
  input mem_reg_0_255_23_23;
  input mem_reg_0_255_23_23_0;
  input mem_reg_0_255_23_23_1;
  input mem_reg_0_255_20_20;
  input mem_reg_0_255_20_20_0;
  input mem_reg_0_255_20_20_1;
  input mem_reg_0_255_25_25;
  input mem_reg_0_255_25_25_0;
  input mem_reg_0_255_25_25_1;
  input mem_reg_0_255_22_22;
  input mem_reg_0_255_27_27;
  input mem_reg_0_255_27_27_0;
  input mem_reg_0_255_27_27_1;
  input mem_reg_0_255_24_24;
  input mem_reg_0_255_24_24_0;
  input mem_reg_0_255_24_24_1;
  input mem_reg_0_255_31_31_0;
  input mem_reg_0_255_31_31_i_1_0;
  input mem_reg_0_255_31_31_i_1_1;
  input mem_reg_0_255_24_24_i_1_0;
  input mem_reg_0_255_24_24_i_1_1;
  input mem_reg_0_255_31_31_i_1_2;
  input mem_reg_0_255_31_31_i_1_3;
  input mem_reg_0_255_31_31_i_3_0;
  input mem_reg_0_255_31_31_i_3_1;
  input mem_reg_0_255_31_31_i_3_2;
  input i__carry__6_i_14_0;
  input mem_reg_0_255_31_31_i_3_3;
  input i__carry__6_i_14_1;
  input \_inferred__1/i__carry__0 ;
  input \_inferred__1/i__carry__0_0 ;
  input \regs[31][31]_i_30 ;
  input \regs[31][31]_i_30_0 ;
  input \_inferred__1/i__carry__0_1 ;
  input i__carry__6_i_14_2;
  input \_inferred__1/i__carry__1 ;
  input \_inferred__1/i__carry__1_0 ;
  input \_inferred__1/i__carry__1_1 ;
  input \_inferred__1/i__carry__1_2 ;
  input \_inferred__1/i__carry__0_2 ;
  input \_inferred__1/i__carry__0_3 ;
  input \_inferred__1/i__carry ;
  input \_inferred__1/i__carry_0 ;
  input \_inferred__1/i__carry__1_3 ;
  input \_inferred__1/i__carry_1 ;
  input \_inferred__1/i__carry_2 ;
  input \_inferred__1/i__carry_3 ;
  input \_inferred__1/i__carry_4 ;
  input \_inferred__1/i__carry_5 ;
  input \_inferred__1/i__carry_6 ;
  input \_inferred__1/i__carry__2 ;
  input \_inferred__1/i__carry__3 ;
  input \_inferred__1/i__carry__3_0 ;
  input \_inferred__1/i__carry__6 ;
  input \_inferred__1/i__carry__5 ;
  input \_inferred__1/i__carry__6_0 ;
  input \_inferred__1/i__carry__6_1 ;
  input \_inferred__1/i__carry__4 ;
  input \_inferred__1/i__carry__3_1 ;
  input \_inferred__1/i__carry__2_0 ;
  input \_inferred__1/i__carry__2_1 ;
  input \_inferred__1/i__carry__3_2 ;
  input \_inferred__1/i__carry__2_2 ;
  input \_inferred__1/i__carry__4_0 ;
  input \_inferred__1/i__carry__4_1 ;
  input \_inferred__1/i__carry__5_0 ;
  input \_inferred__1/i__carry__4_2 ;
  input \_inferred__1/i__carry__5_1 ;
  input \_inferred__1/i__carry__5_2 ;
  input \regs[31][31]_i_30_1 ;
  input [1:0]DOADO;
  input [0:0]DOPADOP;
  input read_data1;
  input [0:0]AR;
  input [0:0]E;
  input [31:0]D;
  input CLK_50M_IBUF_BUFG;
  input [0:0]\regs_reg[30][31]_0 ;
  input [0:0]\regs_reg[29][31]_1 ;
  input [0:0]\regs_reg[28][31]_0 ;
  input [0:0]\regs_reg[27][31]_1 ;
  input [0:0]\regs_reg[26][31]_1 ;
  input [0:0]\regs_reg[25][31]_0 ;
  input [0:0]\regs_reg[24][31]_0 ;
  input [0:0]\regs_reg[7][31]_0 ;
  input [0:0]\regs_reg[6][31]_1 ;
  input [0:0]\regs_reg[5][31]_1 ;
  input [0:0]\regs_reg[4][31]_0 ;
  input [0:0]\regs_reg[3][31]_0 ;
  input [0:0]\regs_reg[2][31]_0 ;
  input [0:0]\regs_reg[1][31]_0 ;

  wire [0:0]AR;
  wire CLK_50M_IBUF_BUFG;
  wire [31:0]D;
  wire [1:0]DOADO;
  wire [0:0]DOPADOP;
  wire [0:0]E;
  wire [31:0]Q;
  wire \_inferred__1/i__carry ;
  wire \_inferred__1/i__carry_0 ;
  wire \_inferred__1/i__carry_1 ;
  wire \_inferred__1/i__carry_2 ;
  wire \_inferred__1/i__carry_3 ;
  wire \_inferred__1/i__carry_4 ;
  wire \_inferred__1/i__carry_5 ;
  wire \_inferred__1/i__carry_6 ;
  wire \_inferred__1/i__carry__0 ;
  wire \_inferred__1/i__carry__0_0 ;
  wire \_inferred__1/i__carry__0_1 ;
  wire \_inferred__1/i__carry__0_2 ;
  wire \_inferred__1/i__carry__0_3 ;
  wire \_inferred__1/i__carry__1 ;
  wire \_inferred__1/i__carry__1_0 ;
  wire \_inferred__1/i__carry__1_1 ;
  wire \_inferred__1/i__carry__1_2 ;
  wire \_inferred__1/i__carry__1_3 ;
  wire \_inferred__1/i__carry__2 ;
  wire \_inferred__1/i__carry__2_0 ;
  wire \_inferred__1/i__carry__2_1 ;
  wire \_inferred__1/i__carry__2_2 ;
  wire \_inferred__1/i__carry__3 ;
  wire \_inferred__1/i__carry__3_0 ;
  wire \_inferred__1/i__carry__3_1 ;
  wire \_inferred__1/i__carry__3_2 ;
  wire \_inferred__1/i__carry__4 ;
  wire \_inferred__1/i__carry__4_0 ;
  wire \_inferred__1/i__carry__4_1 ;
  wire \_inferred__1/i__carry__4_2 ;
  wire \_inferred__1/i__carry__5 ;
  wire \_inferred__1/i__carry__5_0 ;
  wire \_inferred__1/i__carry__5_1 ;
  wire \_inferred__1/i__carry__5_2 ;
  wire \_inferred__1/i__carry__6 ;
  wire \_inferred__1/i__carry__6_0 ;
  wire \_inferred__1/i__carry__6_1 ;
  wire i__carry__0_i_13_n_0;
  wire i__carry__0_i_15_n_0;
  wire i__carry__0_i_18_n_0;
  wire i__carry__0_i_20_n_0;
  wire i__carry__0_i_9_n_0;
  wire i__carry__1_i_12_n_0;
  wire i__carry__1_i_14_n_0;
  wire i__carry__1_i_15_n_0;
  wire i__carry__1_i_17_n_0;
  wire i__carry__1_i_9_n_0;
  wire i__carry__2_i_11_n_0;
  wire i__carry__2_i_13_n_0;
  wire i__carry__2_i_15_n_0;
  wire i__carry__2_i_9_n_0;
  wire i__carry__3_i_11_n_0;
  wire i__carry__3_i_13_n_0;
  wire i__carry__3_i_15_n_0;
  wire i__carry__3_i_9_n_0;
  wire i__carry__4_i_11_n_0;
  wire i__carry__4_i_13_n_0;
  wire i__carry__4_i_15_n_0;
  wire i__carry__4_i_9_n_0;
  wire i__carry__5_i_11_n_0;
  wire i__carry__5_i_13_n_0;
  wire i__carry__5_i_15_n_0;
  wire i__carry__5_i_9_n_0;
  wire i__carry__6_i_10_n_0;
  wire i__carry__6_i_12_n_0;
  wire i__carry__6_i_14_0;
  wire i__carry__6_i_14_1;
  wire i__carry__6_i_14_2;
  wire i__carry__6_i_15_n_0;
  wire i__carry__6_i_8_n_0;
  wire i__carry_i_12_n_0;
  wire i__carry_i_14_n_0;
  wire i__carry_i_16_n_0;
  wire i__carry_i_18_n_0;
  wire i__carry_i_20_n_0;
  wire i__carry_i_22_n_0;
  wire i__carry_i_24_n_0;
  wire i__carry_i_26_n_0;
  wire mem_reg_0_255_0_0;
  wire mem_reg_0_255_0_0_0;
  wire mem_reg_0_255_0_0_1;
  wire mem_reg_0_255_0_0_i_11_n_0;
  wire mem_reg_0_255_0_0_i_14_n_0;
  wire mem_reg_0_255_0_0_i_16_n_0;
  wire mem_reg_0_255_10_10;
  wire mem_reg_0_255_10_10_0;
  wire mem_reg_0_255_10_10_1;
  wire mem_reg_0_255_10_10_i_11_n_0;
  wire mem_reg_0_255_10_10_i_13_n_0;
  wire mem_reg_0_255_10_10_i_8_n_0;
  wire mem_reg_0_255_11_11;
  wire mem_reg_0_255_11_11_0;
  wire mem_reg_0_255_11_11_1;
  wire mem_reg_0_255_11_11_i_2_n_0;
  wire mem_reg_0_255_11_11_i_5_n_0;
  wire mem_reg_0_255_11_11_i_7_n_0;
  wire mem_reg_0_255_12_12;
  wire mem_reg_0_255_12_12_i_4_n_0;
  wire mem_reg_0_255_12_12_i_5_n_0;
  wire mem_reg_0_255_12_12_i_7_n_0;
  wire mem_reg_0_255_12_12_i_8_n_0;
  wire mem_reg_0_255_13_13;
  wire mem_reg_0_255_13_13_0;
  wire mem_reg_0_255_13_13_1;
  wire mem_reg_0_255_13_13_i_2_n_0;
  wire mem_reg_0_255_13_13_i_5_n_0;
  wire mem_reg_0_255_13_13_i_7_n_0;
  wire mem_reg_0_255_14_14;
  wire mem_reg_0_255_14_14_0;
  wire mem_reg_0_255_14_14_1;
  wire mem_reg_0_255_14_14_i_2_n_0;
  wire mem_reg_0_255_14_14_i_5_n_0;
  wire mem_reg_0_255_14_14_i_7_n_0;
  wire mem_reg_0_255_15_15;
  wire mem_reg_0_255_15_15_0;
  wire mem_reg_0_255_15_15_1;
  wire mem_reg_0_255_15_15_i_2_n_0;
  wire mem_reg_0_255_15_15_i_5_n_0;
  wire mem_reg_0_255_15_15_i_7_n_0;
  wire mem_reg_0_255_16_16;
  wire mem_reg_0_255_16_16_0;
  wire mem_reg_0_255_16_16_1;
  wire mem_reg_0_255_16_16_i_2_n_0;
  wire mem_reg_0_255_16_16_i_5_n_0;
  wire mem_reg_0_255_16_16_i_7_n_0;
  wire mem_reg_0_255_17_17;
  wire mem_reg_0_255_17_17_i_4_n_0;
  wire mem_reg_0_255_17_17_i_5_n_0;
  wire mem_reg_0_255_17_17_i_7_n_0;
  wire mem_reg_0_255_17_17_i_8_n_0;
  wire mem_reg_0_255_18_18;
  wire mem_reg_0_255_18_18_0;
  wire mem_reg_0_255_18_18_1;
  wire mem_reg_0_255_18_18_i_2_n_0;
  wire mem_reg_0_255_18_18_i_5_n_0;
  wire mem_reg_0_255_18_18_i_7_n_0;
  wire mem_reg_0_255_19_19;
  wire mem_reg_0_255_19_19_0;
  wire mem_reg_0_255_19_19_1;
  wire mem_reg_0_255_19_19_i_2_n_0;
  wire mem_reg_0_255_19_19_i_5_n_0;
  wire mem_reg_0_255_19_19_i_7_n_0;
  wire mem_reg_0_255_1_1;
  wire mem_reg_0_255_1_1_0;
  wire mem_reg_0_255_1_1_1;
  wire mem_reg_0_255_1_1_i_2_n_0;
  wire mem_reg_0_255_1_1_i_5_n_0;
  wire mem_reg_0_255_1_1_i_7_n_0;
  wire mem_reg_0_255_20_20;
  wire mem_reg_0_255_20_20_0;
  wire mem_reg_0_255_20_20_1;
  wire mem_reg_0_255_20_20_i_2_n_0;
  wire mem_reg_0_255_20_20_i_5_n_0;
  wire mem_reg_0_255_20_20_i_7_n_0;
  wire mem_reg_0_255_21_21;
  wire mem_reg_0_255_21_21_0;
  wire mem_reg_0_255_21_21_1;
  wire mem_reg_0_255_21_21_i_11_n_0;
  wire mem_reg_0_255_21_21_i_13_n_0;
  wire mem_reg_0_255_21_21_i_8_n_0;
  wire mem_reg_0_255_22_22;
  wire mem_reg_0_255_22_22_i_3_n_0;
  wire mem_reg_0_255_22_22_i_4_n_0;
  wire mem_reg_0_255_22_22_i_6_n_0;
  wire mem_reg_0_255_22_22_i_7_n_0;
  wire mem_reg_0_255_23_23;
  wire mem_reg_0_255_23_23_0;
  wire mem_reg_0_255_23_23_1;
  wire mem_reg_0_255_23_23_i_2_n_0;
  wire mem_reg_0_255_23_23_i_5_n_0;
  wire mem_reg_0_255_23_23_i_7_n_0;
  wire mem_reg_0_255_24_24;
  wire mem_reg_0_255_24_24_0;
  wire mem_reg_0_255_24_24_1;
  wire mem_reg_0_255_24_24_i_1_0;
  wire mem_reg_0_255_24_24_i_1_1;
  wire mem_reg_0_255_24_24_i_2_n_0;
  wire mem_reg_0_255_24_24_i_5_n_0;
  wire mem_reg_0_255_24_24_i_7_n_0;
  wire mem_reg_0_255_25_25;
  wire mem_reg_0_255_25_25_0;
  wire mem_reg_0_255_25_25_1;
  wire mem_reg_0_255_25_25_i_2_n_0;
  wire mem_reg_0_255_25_25_i_5_n_0;
  wire mem_reg_0_255_25_25_i_7_n_0;
  wire mem_reg_0_255_26_26;
  wire mem_reg_0_255_26_26_i_3_n_0;
  wire mem_reg_0_255_26_26_i_4_n_0;
  wire mem_reg_0_255_26_26_i_6_n_0;
  wire mem_reg_0_255_26_26_i_7_n_0;
  wire mem_reg_0_255_27_27;
  wire mem_reg_0_255_27_27_0;
  wire mem_reg_0_255_27_27_1;
  wire mem_reg_0_255_27_27_i_2_n_0;
  wire mem_reg_0_255_27_27_i_5_n_0;
  wire mem_reg_0_255_27_27_i_7_n_0;
  wire mem_reg_0_255_28_28;
  wire mem_reg_0_255_28_28_0;
  wire mem_reg_0_255_28_28_1;
  wire mem_reg_0_255_28_28_i_2_n_0;
  wire mem_reg_0_255_28_28_i_5_n_0;
  wire mem_reg_0_255_28_28_i_7_n_0;
  wire mem_reg_0_255_29_29;
  wire mem_reg_0_255_29_29_0;
  wire mem_reg_0_255_29_29_1;
  wire mem_reg_0_255_29_29_i_2_n_0;
  wire mem_reg_0_255_29_29_i_5_n_0;
  wire mem_reg_0_255_29_29_i_7_n_0;
  wire mem_reg_0_255_2_2;
  wire mem_reg_0_255_2_2_0;
  wire mem_reg_0_255_2_2_1;
  wire mem_reg_0_255_2_2_i_2_n_0;
  wire mem_reg_0_255_2_2_i_5_n_0;
  wire mem_reg_0_255_2_2_i_7_n_0;
  wire mem_reg_0_255_30_30;
  wire mem_reg_0_255_30_30_0;
  wire mem_reg_0_255_30_30_1;
  wire mem_reg_0_255_30_30_i_2_n_0;
  wire mem_reg_0_255_30_30_i_5_n_0;
  wire mem_reg_0_255_30_30_i_7_n_0;
  wire mem_reg_0_255_31_31;
  wire mem_reg_0_255_31_31_0;
  wire mem_reg_0_255_31_31_i_1_0;
  wire mem_reg_0_255_31_31_i_1_1;
  wire mem_reg_0_255_31_31_i_1_2;
  wire mem_reg_0_255_31_31_i_1_3;
  wire mem_reg_0_255_31_31_i_3_0;
  wire mem_reg_0_255_31_31_i_3_1;
  wire mem_reg_0_255_31_31_i_3_2;
  wire mem_reg_0_255_31_31_i_3_3;
  wire mem_reg_0_255_31_31_i_3_n_0;
  wire mem_reg_0_255_31_31_i_4_n_0;
  wire mem_reg_0_255_31_31_i_6_n_0;
  wire mem_reg_0_255_31_31_i_7_n_0;
  wire mem_reg_0_255_3_3;
  wire mem_reg_0_255_3_3_0;
  wire mem_reg_0_255_3_3_1;
  wire mem_reg_0_255_3_3_i_2_n_0;
  wire mem_reg_0_255_3_3_i_5_n_0;
  wire mem_reg_0_255_3_3_i_7_n_0;
  wire mem_reg_0_255_4_4;
  wire mem_reg_0_255_4_4_0;
  wire mem_reg_0_255_4_4_1;
  wire mem_reg_0_255_4_4_i_2_n_0;
  wire mem_reg_0_255_4_4_i_5_n_0;
  wire mem_reg_0_255_4_4_i_7_n_0;
  wire mem_reg_0_255_5_5;
  wire mem_reg_0_255_5_5_0;
  wire mem_reg_0_255_5_5_1;
  wire mem_reg_0_255_5_5_i_2_n_0;
  wire mem_reg_0_255_5_5_i_5_n_0;
  wire mem_reg_0_255_5_5_i_7_n_0;
  wire mem_reg_0_255_6_6;
  wire mem_reg_0_255_6_6_0;
  wire mem_reg_0_255_6_6_1;
  wire mem_reg_0_255_6_6_i_2_n_0;
  wire mem_reg_0_255_6_6_i_5_n_0;
  wire mem_reg_0_255_6_6_i_7_n_0;
  wire mem_reg_0_255_7_7;
  wire mem_reg_0_255_7_7_0;
  wire mem_reg_0_255_7_7_1;
  wire mem_reg_0_255_7_7_i_3_n_0;
  wire mem_reg_0_255_7_7_i_6_n_0;
  wire mem_reg_0_255_7_7_i_8_n_0;
  wire mem_reg_0_255_8_8;
  wire mem_reg_0_255_8_8_0;
  wire mem_reg_0_255_8_8_1;
  wire mem_reg_0_255_8_8_i_3_n_0;
  wire mem_reg_0_255_8_8_i_6_n_0;
  wire mem_reg_0_255_8_8_i_8_n_0;
  wire mem_reg_0_255_9_9;
  wire mem_reg_0_255_9_9_0;
  wire mem_reg_0_255_9_9_1;
  wire mem_reg_0_255_9_9_i_2_n_0;
  wire mem_reg_0_255_9_9_i_5_n_0;
  wire mem_reg_0_255_9_9_i_7_n_0;
  wire read_data1;
  wire \regs[31][31]_i_30 ;
  wire \regs[31][31]_i_30_0 ;
  wire \regs[31][31]_i_30_1 ;
  wire [26:0]\regs_reg[1][30]_0 ;
  wire [0:0]\regs_reg[1][31]_0 ;
  wire [31:12]\regs_reg[1]_14 ;
  wire [26:0]\regs_reg[24][30]_0 ;
  wire [0:0]\regs_reg[24][31]_0 ;
  wire [31:12]\regs_reg[24]_7 ;
  wire [0:0]\regs_reg[25][31]_0 ;
  wire [31:0]\regs_reg[25]_6 ;
  wire [31:0]\regs_reg[26][31]_0 ;
  wire [0:0]\regs_reg[26][31]_1 ;
  wire [4:0]\regs_reg[27][31]_0 ;
  wire [0:0]\regs_reg[27][31]_1 ;
  wire [30:0]\regs_reg[27]_4 ;
  wire [5:0]\regs_reg[28][10]_0 ;
  wire [0:0]\regs_reg[28][31]_0 ;
  wire [31:5]\regs_reg[28]_3 ;
  wire [25:0]\regs_reg[29][31]_0 ;
  wire [0:0]\regs_reg[29][31]_1 ;
  wire [10:0]\regs_reg[29]_2 ;
  wire [0:0]\regs_reg[2][31]_0 ;
  wire [31:0]\regs_reg[2]_13 ;
  wire [0:0]\regs_reg[30][31]_0 ;
  wire [31:0]\regs_reg[31][31]_0 ;
  wire [26:0]\regs_reg[3][30]_0 ;
  wire [0:0]\regs_reg[3][31]_0 ;
  wire [31:12]\regs_reg[3]_12 ;
  wire [0:0]\regs_reg[4][31]_0 ;
  wire [31:0]\regs_reg[4]_11 ;
  wire [31:0]\regs_reg[5][31]_0 ;
  wire [0:0]\regs_reg[5][31]_1 ;
  wire [31:0]\regs_reg[6][31]_0 ;
  wire [0:0]\regs_reg[6][31]_1 ;
  wire [26:0]\regs_reg[7][30]_0 ;
  wire [0:0]\regs_reg[7][31]_0 ;
  wire [31:12]\regs_reg[7]_8 ;
  wire [30:0]rs1_data;
  wire [0:0]rs1_data__0;
  wire [31:0]write_data;

  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    i__carry__0_i_1
       (.I0(i__carry__0_i_9_n_0),
        .I1(\regs_reg[1][30]_0 [7]),
        .I2(\regs[31][31]_i_30 ),
        .I3(\regs_reg[2]_13 [7]),
        .I4(\regs[31][31]_i_30_0 ),
        .I5(\_inferred__1/i__carry__0_1 ),
        .O(rs1_data[7]));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    i__carry__0_i_13
       (.I0(\regs_reg[3][30]_0 [6]),
        .I1(i__carry__6_i_14_1),
        .I2(\regs_reg[28]_3 [6]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [6]),
        .I5(i__carry__6_i_14_2),
        .O(i__carry__0_i_13_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    i__carry__0_i_15
       (.I0(\regs_reg[3][30]_0 [5]),
        .I1(i__carry__6_i_14_1),
        .I2(\regs_reg[28]_3 [5]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [5]),
        .I5(i__carry__6_i_14_2),
        .O(i__carry__0_i_15_n_0));
  LUT6 #(
    .INIT(64'h00000CA000000000)) 
    i__carry__0_i_18
       (.I0(\regs_reg[1][30]_0 [4]),
        .I1(\regs_reg[2]_13 [4]),
        .I2(DOADO[0]),
        .I3(DOADO[1]),
        .I4(DOPADOP),
        .I5(read_data1),
        .O(i__carry__0_i_18_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    i__carry__0_i_2
       (.I0(i__carry__0_i_13_n_0),
        .I1(\regs_reg[1][30]_0 [6]),
        .I2(\regs[31][31]_i_30 ),
        .I3(\regs_reg[2]_13 [6]),
        .I4(\regs[31][31]_i_30_0 ),
        .I5(\_inferred__1/i__carry__0_3 ),
        .O(rs1_data[6]));
  LUT6 #(
    .INIT(64'h0CA0000000000000)) 
    i__carry__0_i_20
       (.I0(\regs_reg[29]_2 [4]),
        .I1(Q[4]),
        .I2(DOADO[0]),
        .I3(DOADO[1]),
        .I4(DOPADOP),
        .I5(read_data1),
        .O(i__carry__0_i_20_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    i__carry__0_i_3
       (.I0(i__carry__0_i_15_n_0),
        .I1(\regs_reg[1][30]_0 [5]),
        .I2(\regs[31][31]_i_30 ),
        .I3(\regs_reg[2]_13 [5]),
        .I4(\regs[31][31]_i_30_0 ),
        .I5(\_inferred__1/i__carry__0_2 ),
        .O(rs1_data[5]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFF8)) 
    i__carry__0_i_4
       (.I0(\regs_reg[3][30]_0 [4]),
        .I1(i__carry__6_i_14_1),
        .I2(\_inferred__1/i__carry__0 ),
        .I3(i__carry__0_i_18_n_0),
        .I4(\_inferred__1/i__carry__0_0 ),
        .I5(i__carry__0_i_20_n_0),
        .O(rs1_data[4]));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    i__carry__0_i_9
       (.I0(\regs_reg[3][30]_0 [7]),
        .I1(i__carry__6_i_14_1),
        .I2(\regs_reg[28]_3 [7]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [7]),
        .I5(i__carry__6_i_14_2),
        .O(i__carry__0_i_9_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    i__carry__1_i_1
       (.I0(i__carry__1_i_9_n_0),
        .I1(\regs_reg[1][30]_0 [11]),
        .I2(\regs[31][31]_i_30 ),
        .I3(\regs_reg[2]_13 [11]),
        .I4(\regs[31][31]_i_30_0 ),
        .I5(\_inferred__1/i__carry__1_3 ),
        .O(rs1_data[11]));
  LUT6 #(
    .INIT(64'h00000CA000000000)) 
    i__carry__1_i_12
       (.I0(\regs_reg[1][30]_0 [10]),
        .I1(\regs_reg[2]_13 [10]),
        .I2(DOADO[0]),
        .I3(DOADO[1]),
        .I4(DOPADOP),
        .I5(read_data1),
        .O(i__carry__1_i_12_n_0));
  LUT6 #(
    .INIT(64'h0CA0000000000000)) 
    i__carry__1_i_14
       (.I0(\regs_reg[29]_2 [10]),
        .I1(Q[10]),
        .I2(DOADO[0]),
        .I3(DOADO[1]),
        .I4(DOPADOP),
        .I5(read_data1),
        .O(i__carry__1_i_14_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    i__carry__1_i_15
       (.I0(\regs_reg[3][30]_0 [9]),
        .I1(i__carry__6_i_14_1),
        .I2(\regs_reg[28]_3 [9]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [9]),
        .I5(i__carry__6_i_14_2),
        .O(i__carry__1_i_15_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    i__carry__1_i_17
       (.I0(\regs_reg[3][30]_0 [8]),
        .I1(i__carry__6_i_14_1),
        .I2(\regs_reg[28]_3 [8]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [8]),
        .I5(i__carry__6_i_14_2),
        .O(i__carry__1_i_17_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFF8)) 
    i__carry__1_i_2
       (.I0(\regs_reg[3][30]_0 [10]),
        .I1(i__carry__6_i_14_1),
        .I2(\_inferred__1/i__carry__1 ),
        .I3(i__carry__1_i_12_n_0),
        .I4(\_inferred__1/i__carry__1_0 ),
        .I5(i__carry__1_i_14_n_0),
        .O(rs1_data[10]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    i__carry__1_i_3
       (.I0(i__carry__1_i_15_n_0),
        .I1(\regs_reg[1][30]_0 [9]),
        .I2(\regs[31][31]_i_30 ),
        .I3(\regs_reg[2]_13 [9]),
        .I4(\regs[31][31]_i_30_0 ),
        .I5(\_inferred__1/i__carry__1_2 ),
        .O(rs1_data[9]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    i__carry__1_i_4
       (.I0(i__carry__1_i_17_n_0),
        .I1(\regs_reg[1][30]_0 [8]),
        .I2(\regs[31][31]_i_30 ),
        .I3(\regs_reg[2]_13 [8]),
        .I4(\regs[31][31]_i_30_0 ),
        .I5(\_inferred__1/i__carry__1_1 ),
        .O(rs1_data[8]));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    i__carry__1_i_9
       (.I0(\regs_reg[3][30]_0 [11]),
        .I1(i__carry__6_i_14_1),
        .I2(\regs_reg[28]_3 [11]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [11]),
        .I5(i__carry__6_i_14_2),
        .O(i__carry__1_i_9_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    i__carry__2_i_1
       (.I0(i__carry__2_i_9_n_0),
        .I1(\regs_reg[1][30]_0 [14]),
        .I2(\regs[31][31]_i_30 ),
        .I3(\regs_reg[2]_13 [15]),
        .I4(\regs[31][31]_i_30_0 ),
        .I5(\_inferred__1/i__carry__2_1 ),
        .O(rs1_data[15]));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    i__carry__2_i_11
       (.I0(\regs_reg[3][30]_0 [13]),
        .I1(i__carry__6_i_14_1),
        .I2(\regs_reg[28]_3 [14]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [14]),
        .I5(i__carry__6_i_14_2),
        .O(i__carry__2_i_11_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    i__carry__2_i_13
       (.I0(\regs_reg[3][30]_0 [12]),
        .I1(i__carry__6_i_14_1),
        .I2(\regs_reg[28]_3 [13]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [13]),
        .I5(i__carry__6_i_14_2),
        .O(i__carry__2_i_13_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    i__carry__2_i_15
       (.I0(\regs_reg[3]_12 [12]),
        .I1(i__carry__6_i_14_1),
        .I2(\regs_reg[28]_3 [12]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [12]),
        .I5(i__carry__6_i_14_2),
        .O(i__carry__2_i_15_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    i__carry__2_i_2
       (.I0(i__carry__2_i_11_n_0),
        .I1(\regs_reg[1][30]_0 [13]),
        .I2(\regs[31][31]_i_30 ),
        .I3(\regs_reg[2]_13 [14]),
        .I4(\regs[31][31]_i_30_0 ),
        .I5(\_inferred__1/i__carry__2_0 ),
        .O(rs1_data[14]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    i__carry__2_i_3
       (.I0(i__carry__2_i_13_n_0),
        .I1(\regs_reg[1][30]_0 [12]),
        .I2(\regs[31][31]_i_30 ),
        .I3(\regs_reg[2]_13 [13]),
        .I4(\regs[31][31]_i_30_0 ),
        .I5(\_inferred__1/i__carry__2_2 ),
        .O(rs1_data[13]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    i__carry__2_i_4
       (.I0(i__carry__2_i_15_n_0),
        .I1(\regs_reg[1]_14 [12]),
        .I2(\regs[31][31]_i_30 ),
        .I3(\regs_reg[2]_13 [12]),
        .I4(\regs[31][31]_i_30_0 ),
        .I5(\_inferred__1/i__carry__2 ),
        .O(rs1_data[12]));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    i__carry__2_i_9
       (.I0(\regs_reg[3][30]_0 [14]),
        .I1(i__carry__6_i_14_1),
        .I2(\regs_reg[28]_3 [15]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [15]),
        .I5(i__carry__6_i_14_2),
        .O(i__carry__2_i_9_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    i__carry__3_i_1
       (.I0(i__carry__3_i_9_n_0),
        .I1(\regs_reg[1][30]_0 [17]),
        .I2(\regs[31][31]_i_30 ),
        .I3(\regs_reg[2]_13 [19]),
        .I4(\regs[31][31]_i_30_0 ),
        .I5(\_inferred__1/i__carry__3 ),
        .O(rs1_data[19]));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    i__carry__3_i_11
       (.I0(\regs_reg[3][30]_0 [16]),
        .I1(i__carry__6_i_14_1),
        .I2(\regs_reg[28]_3 [18]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [18]),
        .I5(i__carry__6_i_14_2),
        .O(i__carry__3_i_11_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    i__carry__3_i_13
       (.I0(\regs_reg[3]_12 [17]),
        .I1(i__carry__6_i_14_1),
        .I2(\regs_reg[28]_3 [17]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [17]),
        .I5(i__carry__6_i_14_2),
        .O(i__carry__3_i_13_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    i__carry__3_i_15
       (.I0(\regs_reg[3][30]_0 [15]),
        .I1(i__carry__6_i_14_1),
        .I2(\regs_reg[28]_3 [16]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [16]),
        .I5(i__carry__6_i_14_2),
        .O(i__carry__3_i_15_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    i__carry__3_i_2
       (.I0(i__carry__3_i_11_n_0),
        .I1(\regs_reg[1][30]_0 [16]),
        .I2(\regs[31][31]_i_30 ),
        .I3(\regs_reg[2]_13 [18]),
        .I4(\regs[31][31]_i_30_0 ),
        .I5(\_inferred__1/i__carry__3_1 ),
        .O(rs1_data[18]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    i__carry__3_i_3
       (.I0(i__carry__3_i_13_n_0),
        .I1(\regs_reg[1]_14 [17]),
        .I2(\regs[31][31]_i_30 ),
        .I3(\regs_reg[2]_13 [17]),
        .I4(\regs[31][31]_i_30_0 ),
        .I5(\_inferred__1/i__carry__3_2 ),
        .O(rs1_data[17]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    i__carry__3_i_4
       (.I0(i__carry__3_i_15_n_0),
        .I1(\regs_reg[1][30]_0 [15]),
        .I2(\regs[31][31]_i_30 ),
        .I3(\regs_reg[2]_13 [16]),
        .I4(\regs[31][31]_i_30_0 ),
        .I5(\_inferred__1/i__carry__3_0 ),
        .O(rs1_data[16]));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    i__carry__3_i_9
       (.I0(\regs_reg[3][30]_0 [17]),
        .I1(i__carry__6_i_14_1),
        .I2(\regs_reg[28]_3 [19]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [19]),
        .I5(i__carry__6_i_14_2),
        .O(i__carry__3_i_9_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    i__carry__4_i_1
       (.I0(i__carry__4_i_9_n_0),
        .I1(\regs_reg[1][30]_0 [20]),
        .I2(\regs[31][31]_i_30 ),
        .I3(\regs_reg[2]_13 [23]),
        .I4(\regs[31][31]_i_30_0 ),
        .I5(\_inferred__1/i__carry__4_0 ),
        .O(rs1_data[23]));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    i__carry__4_i_11
       (.I0(\regs_reg[3]_12 [22]),
        .I1(i__carry__6_i_14_1),
        .I2(\regs_reg[28]_3 [22]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [22]),
        .I5(i__carry__6_i_14_2),
        .O(i__carry__4_i_11_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    i__carry__4_i_13
       (.I0(\regs_reg[3][30]_0 [19]),
        .I1(i__carry__6_i_14_1),
        .I2(\regs_reg[28]_3 [21]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [21]),
        .I5(i__carry__6_i_14_2),
        .O(i__carry__4_i_13_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    i__carry__4_i_15
       (.I0(\regs_reg[3][30]_0 [18]),
        .I1(i__carry__6_i_14_1),
        .I2(\regs_reg[28]_3 [20]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [20]),
        .I5(i__carry__6_i_14_2),
        .O(i__carry__4_i_15_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    i__carry__4_i_2
       (.I0(i__carry__4_i_11_n_0),
        .I1(\regs_reg[1]_14 [22]),
        .I2(\regs[31][31]_i_30 ),
        .I3(\regs_reg[2]_13 [22]),
        .I4(\regs[31][31]_i_30_0 ),
        .I5(\_inferred__1/i__carry__4_2 ),
        .O(rs1_data[22]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    i__carry__4_i_3
       (.I0(i__carry__4_i_13_n_0),
        .I1(\regs_reg[1][30]_0 [19]),
        .I2(\regs[31][31]_i_30 ),
        .I3(\regs_reg[2]_13 [21]),
        .I4(\regs[31][31]_i_30_0 ),
        .I5(\_inferred__1/i__carry__4 ),
        .O(rs1_data[21]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    i__carry__4_i_4
       (.I0(i__carry__4_i_15_n_0),
        .I1(\regs_reg[1][30]_0 [18]),
        .I2(\regs[31][31]_i_30 ),
        .I3(\regs_reg[2]_13 [20]),
        .I4(\regs[31][31]_i_30_0 ),
        .I5(\_inferred__1/i__carry__4_1 ),
        .O(rs1_data[20]));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    i__carry__4_i_9
       (.I0(\regs_reg[3][30]_0 [20]),
        .I1(i__carry__6_i_14_1),
        .I2(\regs_reg[28]_3 [23]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [23]),
        .I5(i__carry__6_i_14_2),
        .O(i__carry__4_i_9_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    i__carry__5_i_1
       (.I0(i__carry__5_i_9_n_0),
        .I1(\regs_reg[1][30]_0 [23]),
        .I2(\regs[31][31]_i_30 ),
        .I3(\regs_reg[2]_13 [27]),
        .I4(\regs[31][31]_i_30_0 ),
        .I5(\_inferred__1/i__carry__5_1 ),
        .O(rs1_data[27]));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    i__carry__5_i_11
       (.I0(\regs_reg[3]_12 [26]),
        .I1(i__carry__6_i_14_1),
        .I2(\regs_reg[28]_3 [26]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [26]),
        .I5(i__carry__6_i_14_2),
        .O(i__carry__5_i_11_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    i__carry__5_i_13
       (.I0(\regs_reg[3][30]_0 [22]),
        .I1(i__carry__6_i_14_1),
        .I2(\regs_reg[28]_3 [25]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [25]),
        .I5(i__carry__6_i_14_2),
        .O(i__carry__5_i_13_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    i__carry__5_i_15
       (.I0(\regs_reg[3][30]_0 [21]),
        .I1(i__carry__6_i_14_1),
        .I2(\regs_reg[28]_3 [24]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [24]),
        .I5(i__carry__6_i_14_2),
        .O(i__carry__5_i_15_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    i__carry__5_i_2
       (.I0(i__carry__5_i_11_n_0),
        .I1(\regs_reg[1]_14 [26]),
        .I2(\regs[31][31]_i_30 ),
        .I3(\regs_reg[2]_13 [26]),
        .I4(\regs[31][31]_i_30_0 ),
        .I5(\_inferred__1/i__carry__5 ),
        .O(rs1_data[26]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    i__carry__5_i_3
       (.I0(i__carry__5_i_13_n_0),
        .I1(\regs_reg[1][30]_0 [22]),
        .I2(\regs[31][31]_i_30 ),
        .I3(\regs_reg[2]_13 [25]),
        .I4(\regs[31][31]_i_30_0 ),
        .I5(\_inferred__1/i__carry__5_0 ),
        .O(rs1_data[25]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    i__carry__5_i_4
       (.I0(i__carry__5_i_15_n_0),
        .I1(\regs_reg[1][30]_0 [21]),
        .I2(\regs[31][31]_i_30 ),
        .I3(\regs_reg[2]_13 [24]),
        .I4(\regs[31][31]_i_30_0 ),
        .I5(\_inferred__1/i__carry__5_2 ),
        .O(rs1_data[24]));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    i__carry__5_i_9
       (.I0(\regs_reg[3][30]_0 [23]),
        .I1(i__carry__6_i_14_1),
        .I2(\regs_reg[28]_3 [27]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [27]),
        .I5(i__carry__6_i_14_2),
        .O(i__carry__5_i_9_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    i__carry__6_i_1
       (.I0(i__carry__6_i_8_n_0),
        .I1(\regs_reg[1][30]_0 [26]),
        .I2(\regs[31][31]_i_30 ),
        .I3(\regs_reg[2]_13 [30]),
        .I4(\regs[31][31]_i_30_0 ),
        .I5(\_inferred__1/i__carry__6_0 ),
        .O(rs1_data[30]));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    i__carry__6_i_10
       (.I0(\regs_reg[3][30]_0 [25]),
        .I1(i__carry__6_i_14_1),
        .I2(\regs_reg[28]_3 [29]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [29]),
        .I5(i__carry__6_i_14_2),
        .O(i__carry__6_i_10_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    i__carry__6_i_12
       (.I0(\regs_reg[3][30]_0 [24]),
        .I1(i__carry__6_i_14_1),
        .I2(\regs_reg[28]_3 [28]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [28]),
        .I5(i__carry__6_i_14_2),
        .O(i__carry__6_i_12_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    i__carry__6_i_14
       (.I0(i__carry__6_i_15_n_0),
        .I1(\regs_reg[1]_14 [31]),
        .I2(\regs[31][31]_i_30 ),
        .I3(\regs_reg[2]_13 [31]),
        .I4(\regs[31][31]_i_30_0 ),
        .I5(\regs[31][31]_i_30_1 ),
        .O(rs1_data__0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    i__carry__6_i_15
       (.I0(\regs_reg[3]_12 [31]),
        .I1(i__carry__6_i_14_1),
        .I2(\regs_reg[28]_3 [31]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [31]),
        .I5(i__carry__6_i_14_2),
        .O(i__carry__6_i_15_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    i__carry__6_i_2
       (.I0(i__carry__6_i_10_n_0),
        .I1(\regs_reg[1][30]_0 [25]),
        .I2(\regs[31][31]_i_30 ),
        .I3(\regs_reg[2]_13 [29]),
        .I4(\regs[31][31]_i_30_0 ),
        .I5(\_inferred__1/i__carry__6 ),
        .O(rs1_data[29]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    i__carry__6_i_3
       (.I0(i__carry__6_i_12_n_0),
        .I1(\regs_reg[1][30]_0 [24]),
        .I2(\regs[31][31]_i_30 ),
        .I3(\regs_reg[2]_13 [28]),
        .I4(\regs[31][31]_i_30_0 ),
        .I5(\_inferred__1/i__carry__6_1 ),
        .O(rs1_data[28]));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    i__carry__6_i_8
       (.I0(\regs_reg[3][30]_0 [26]),
        .I1(i__carry__6_i_14_1),
        .I2(\regs_reg[28]_3 [30]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [30]),
        .I5(i__carry__6_i_14_2),
        .O(i__carry__6_i_8_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFF8)) 
    i__carry_i_1
       (.I0(\regs_reg[3][30]_0 [0]),
        .I1(i__carry__6_i_14_1),
        .I2(\_inferred__1/i__carry_1 ),
        .I3(i__carry_i_12_n_0),
        .I4(\_inferred__1/i__carry_2 ),
        .I5(i__carry_i_14_n_0),
        .O(rs1_data[0]));
  LUT6 #(
    .INIT(64'h00000CA000000000)) 
    i__carry_i_12
       (.I0(\regs_reg[1][30]_0 [0]),
        .I1(\regs_reg[2]_13 [0]),
        .I2(DOADO[0]),
        .I3(DOADO[1]),
        .I4(DOPADOP),
        .I5(read_data1),
        .O(i__carry_i_12_n_0));
  LUT6 #(
    .INIT(64'h0CA0000000000000)) 
    i__carry_i_14
       (.I0(\regs_reg[29]_2 [0]),
        .I1(Q[0]),
        .I2(DOADO[0]),
        .I3(DOADO[1]),
        .I4(DOPADOP),
        .I5(read_data1),
        .O(i__carry_i_14_n_0));
  LUT6 #(
    .INIT(64'h00000CA000000000)) 
    i__carry_i_16
       (.I0(\regs_reg[1][30]_0 [3]),
        .I1(\regs_reg[2]_13 [3]),
        .I2(DOADO[0]),
        .I3(DOADO[1]),
        .I4(DOPADOP),
        .I5(read_data1),
        .O(i__carry_i_16_n_0));
  LUT6 #(
    .INIT(64'h0CA0000000000000)) 
    i__carry_i_18
       (.I0(\regs_reg[29]_2 [3]),
        .I1(Q[3]),
        .I2(DOADO[0]),
        .I3(DOADO[1]),
        .I4(DOPADOP),
        .I5(read_data1),
        .O(i__carry_i_18_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFF8)) 
    i__carry_i_2
       (.I0(\regs_reg[3][30]_0 [3]),
        .I1(i__carry__6_i_14_1),
        .I2(\_inferred__1/i__carry ),
        .I3(i__carry_i_16_n_0),
        .I4(\_inferred__1/i__carry_0 ),
        .I5(i__carry_i_18_n_0),
        .O(rs1_data[3]));
  LUT6 #(
    .INIT(64'h00000CA000000000)) 
    i__carry_i_20
       (.I0(\regs_reg[1][30]_0 [2]),
        .I1(\regs_reg[2]_13 [2]),
        .I2(DOADO[0]),
        .I3(DOADO[1]),
        .I4(DOPADOP),
        .I5(read_data1),
        .O(i__carry_i_20_n_0));
  LUT6 #(
    .INIT(64'h0CA0000000000000)) 
    i__carry_i_22
       (.I0(\regs_reg[29]_2 [2]),
        .I1(Q[2]),
        .I2(DOADO[0]),
        .I3(DOADO[1]),
        .I4(DOPADOP),
        .I5(read_data1),
        .O(i__carry_i_22_n_0));
  LUT6 #(
    .INIT(64'h00000CA000000000)) 
    i__carry_i_24
       (.I0(\regs_reg[1][30]_0 [1]),
        .I1(\regs_reg[2]_13 [1]),
        .I2(DOADO[0]),
        .I3(DOADO[1]),
        .I4(DOPADOP),
        .I5(read_data1),
        .O(i__carry_i_24_n_0));
  LUT6 #(
    .INIT(64'h0CA0000000000000)) 
    i__carry_i_26
       (.I0(\regs_reg[29]_2 [1]),
        .I1(Q[1]),
        .I2(DOADO[0]),
        .I3(DOADO[1]),
        .I4(DOPADOP),
        .I5(read_data1),
        .O(i__carry_i_26_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFF8)) 
    i__carry_i_3
       (.I0(\regs_reg[3][30]_0 [2]),
        .I1(i__carry__6_i_14_1),
        .I2(\_inferred__1/i__carry_5 ),
        .I3(i__carry_i_20_n_0),
        .I4(\_inferred__1/i__carry_6 ),
        .I5(i__carry_i_22_n_0),
        .O(rs1_data[2]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFF8)) 
    i__carry_i_4
       (.I0(\regs_reg[3][30]_0 [1]),
        .I1(i__carry__6_i_14_1),
        .I2(\_inferred__1/i__carry_3 ),
        .I3(i__carry_i_24_n_0),
        .I4(\_inferred__1/i__carry_4 ),
        .I5(i__carry_i_26_n_0),
        .O(rs1_data[1]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_0_0_i_1
       (.I0(mem_reg_0_255_0_0_i_11_n_0),
        .I1(mem_reg_0_255_0_0),
        .I2(mem_reg_0_255_0_0_0),
        .I3(mem_reg_0_255_0_0_i_14_n_0),
        .I4(mem_reg_0_255_0_0_1),
        .I5(mem_reg_0_255_0_0_i_16_n_0),
        .O(write_data[0]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_0_0_i_11
       (.I0(\regs_reg[27]_4 [0]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [0]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_0_0_i_11_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_0_0_i_14
       (.I0(\regs_reg[29]_2 [0]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28][10]_0 [0]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [0]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_0_0_i_14_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_0_0_i_16
       (.I0(\regs_reg[25]_6 [0]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [0]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_0_0_i_16_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_10_10_i_1
       (.I0(mem_reg_0_255_10_10_i_8_n_0),
        .I1(mem_reg_0_255_10_10),
        .I2(mem_reg_0_255_10_10_0),
        .I3(mem_reg_0_255_10_10_i_11_n_0),
        .I4(mem_reg_0_255_10_10_1),
        .I5(mem_reg_0_255_10_10_i_13_n_0),
        .O(write_data[10]));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_10_10_i_11
       (.I0(\regs_reg[29]_2 [10]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28][10]_0 [5]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [10]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_10_10_i_11_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_10_10_i_13
       (.I0(\regs_reg[25]_6 [10]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [10]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_10_10_i_13_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_10_10_i_8
       (.I0(\regs_reg[27]_4 [10]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [10]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_10_10_i_8_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_11_11_i_1
       (.I0(mem_reg_0_255_11_11_i_2_n_0),
        .I1(mem_reg_0_255_11_11),
        .I2(mem_reg_0_255_11_11_0),
        .I3(mem_reg_0_255_11_11_i_5_n_0),
        .I4(mem_reg_0_255_11_11_1),
        .I5(mem_reg_0_255_11_11_i_7_n_0),
        .O(write_data[11]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_11_11_i_2
       (.I0(\regs_reg[27]_4 [11]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [11]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_11_11_i_2_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_11_11_i_5
       (.I0(\regs_reg[29][31]_0 [5]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28]_3 [11]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [11]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_11_11_i_5_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_11_11_i_7
       (.I0(\regs_reg[25]_6 [11]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [11]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_11_11_i_7_n_0));
  LUT5 #(
    .INIT(32'hFFFFFFEA)) 
    mem_reg_0_255_12_12_i_1
       (.I0(mem_reg_0_255_12_12),
        .I1(Q[12]),
        .I2(mem_reg_0_255_31_31),
        .I3(mem_reg_0_255_12_12_i_4_n_0),
        .I4(mem_reg_0_255_12_12_i_5_n_0),
        .O(write_data[12]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    mem_reg_0_255_12_12_i_4
       (.I0(mem_reg_0_255_12_12_i_7_n_0),
        .I1(\regs_reg[1]_14 [12]),
        .I2(mem_reg_0_255_31_31_i_1_2),
        .I3(\regs_reg[3]_12 [12]),
        .I4(mem_reg_0_255_31_31_i_1_3),
        .I5(mem_reg_0_255_12_12_i_8_n_0),
        .O(mem_reg_0_255_12_12_i_4_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_12_12_i_5
       (.I0(\regs_reg[25]_6 [12]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [12]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_12_12_i_5_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_12_12_i_7
       (.I0(\regs_reg[24]_7 [12]),
        .I1(mem_reg_0_255_31_31_i_3_0),
        .I2(\regs_reg[7]_8 [12]),
        .I3(mem_reg_0_255_31_31_i_3_1),
        .O(mem_reg_0_255_12_12_i_7_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_12_12_i_8
       (.I0(\regs_reg[29][31]_0 [6]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28]_3 [12]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [12]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_12_12_i_8_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_13_13_i_1
       (.I0(mem_reg_0_255_13_13_i_2_n_0),
        .I1(mem_reg_0_255_13_13),
        .I2(mem_reg_0_255_13_13_0),
        .I3(mem_reg_0_255_13_13_i_5_n_0),
        .I4(mem_reg_0_255_13_13_1),
        .I5(mem_reg_0_255_13_13_i_7_n_0),
        .O(write_data[13]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_13_13_i_2
       (.I0(\regs_reg[27]_4 [13]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [13]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_13_13_i_2_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_13_13_i_5
       (.I0(\regs_reg[29][31]_0 [7]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28]_3 [13]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [13]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_13_13_i_5_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_13_13_i_7
       (.I0(\regs_reg[25]_6 [13]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [13]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_13_13_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_14_14_i_1
       (.I0(mem_reg_0_255_14_14_i_2_n_0),
        .I1(mem_reg_0_255_14_14),
        .I2(mem_reg_0_255_14_14_0),
        .I3(mem_reg_0_255_14_14_i_5_n_0),
        .I4(mem_reg_0_255_14_14_1),
        .I5(mem_reg_0_255_14_14_i_7_n_0),
        .O(write_data[14]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_14_14_i_2
       (.I0(\regs_reg[27]_4 [14]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [14]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_14_14_i_2_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_14_14_i_5
       (.I0(\regs_reg[29][31]_0 [8]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28]_3 [14]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [14]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_14_14_i_5_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_14_14_i_7
       (.I0(\regs_reg[25]_6 [14]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [14]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_14_14_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_15_15_i_1
       (.I0(mem_reg_0_255_15_15_i_2_n_0),
        .I1(mem_reg_0_255_15_15),
        .I2(mem_reg_0_255_15_15_0),
        .I3(mem_reg_0_255_15_15_i_5_n_0),
        .I4(mem_reg_0_255_15_15_1),
        .I5(mem_reg_0_255_15_15_i_7_n_0),
        .O(write_data[15]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_15_15_i_2
       (.I0(\regs_reg[27]_4 [15]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [15]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_15_15_i_2_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_15_15_i_5
       (.I0(\regs_reg[29][31]_0 [9]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28]_3 [15]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [15]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_15_15_i_5_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_15_15_i_7
       (.I0(\regs_reg[25]_6 [15]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [15]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_15_15_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_16_16_i_1
       (.I0(mem_reg_0_255_16_16_i_2_n_0),
        .I1(mem_reg_0_255_16_16),
        .I2(mem_reg_0_255_16_16_0),
        .I3(mem_reg_0_255_16_16_i_5_n_0),
        .I4(mem_reg_0_255_16_16_1),
        .I5(mem_reg_0_255_16_16_i_7_n_0),
        .O(write_data[16]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_16_16_i_2
       (.I0(\regs_reg[27]_4 [16]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [16]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_16_16_i_2_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_16_16_i_5
       (.I0(\regs_reg[29][31]_0 [10]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28]_3 [16]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [16]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_16_16_i_5_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_16_16_i_7
       (.I0(\regs_reg[25]_6 [16]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [16]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_16_16_i_7_n_0));
  LUT5 #(
    .INIT(32'hFFFFFFEA)) 
    mem_reg_0_255_17_17_i_1
       (.I0(mem_reg_0_255_17_17),
        .I1(Q[17]),
        .I2(mem_reg_0_255_31_31),
        .I3(mem_reg_0_255_17_17_i_4_n_0),
        .I4(mem_reg_0_255_17_17_i_5_n_0),
        .O(write_data[17]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    mem_reg_0_255_17_17_i_4
       (.I0(mem_reg_0_255_17_17_i_7_n_0),
        .I1(\regs_reg[1]_14 [17]),
        .I2(mem_reg_0_255_31_31_i_1_2),
        .I3(\regs_reg[3]_12 [17]),
        .I4(mem_reg_0_255_31_31_i_1_3),
        .I5(mem_reg_0_255_17_17_i_8_n_0),
        .O(mem_reg_0_255_17_17_i_4_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_17_17_i_5
       (.I0(\regs_reg[25]_6 [17]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [17]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_17_17_i_5_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_17_17_i_7
       (.I0(\regs_reg[24]_7 [17]),
        .I1(mem_reg_0_255_31_31_i_3_0),
        .I2(\regs_reg[7]_8 [17]),
        .I3(mem_reg_0_255_31_31_i_3_1),
        .O(mem_reg_0_255_17_17_i_7_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_17_17_i_8
       (.I0(\regs_reg[29][31]_0 [11]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28]_3 [17]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [17]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_17_17_i_8_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_18_18_i_1
       (.I0(mem_reg_0_255_18_18_i_2_n_0),
        .I1(mem_reg_0_255_18_18),
        .I2(mem_reg_0_255_18_18_0),
        .I3(mem_reg_0_255_18_18_i_5_n_0),
        .I4(mem_reg_0_255_18_18_1),
        .I5(mem_reg_0_255_18_18_i_7_n_0),
        .O(write_data[18]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_18_18_i_2
       (.I0(\regs_reg[27]_4 [18]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [18]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_18_18_i_2_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_18_18_i_5
       (.I0(\regs_reg[29][31]_0 [12]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28]_3 [18]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [18]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_18_18_i_5_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_18_18_i_7
       (.I0(\regs_reg[25]_6 [18]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [18]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_18_18_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_19_19_i_1
       (.I0(mem_reg_0_255_19_19_i_2_n_0),
        .I1(mem_reg_0_255_19_19),
        .I2(mem_reg_0_255_19_19_0),
        .I3(mem_reg_0_255_19_19_i_5_n_0),
        .I4(mem_reg_0_255_19_19_1),
        .I5(mem_reg_0_255_19_19_i_7_n_0),
        .O(write_data[19]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_19_19_i_2
       (.I0(\regs_reg[27]_4 [19]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [19]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_19_19_i_2_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_19_19_i_5
       (.I0(\regs_reg[29][31]_0 [13]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28]_3 [19]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [19]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_19_19_i_5_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_19_19_i_7
       (.I0(\regs_reg[25]_6 [19]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [19]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_19_19_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_1_1_i_1
       (.I0(mem_reg_0_255_1_1_i_2_n_0),
        .I1(mem_reg_0_255_1_1),
        .I2(mem_reg_0_255_1_1_0),
        .I3(mem_reg_0_255_1_1_i_5_n_0),
        .I4(mem_reg_0_255_1_1_1),
        .I5(mem_reg_0_255_1_1_i_7_n_0),
        .O(write_data[1]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_1_1_i_2
       (.I0(\regs_reg[27]_4 [1]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [1]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_1_1_i_2_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_1_1_i_5
       (.I0(\regs_reg[29]_2 [1]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28][10]_0 [1]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [1]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_1_1_i_5_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_1_1_i_7
       (.I0(\regs_reg[25]_6 [1]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [1]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_1_1_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_20_20_i_1
       (.I0(mem_reg_0_255_20_20_i_2_n_0),
        .I1(mem_reg_0_255_20_20),
        .I2(mem_reg_0_255_20_20_0),
        .I3(mem_reg_0_255_20_20_i_5_n_0),
        .I4(mem_reg_0_255_20_20_1),
        .I5(mem_reg_0_255_20_20_i_7_n_0),
        .O(write_data[20]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_20_20_i_2
       (.I0(\regs_reg[27]_4 [20]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [20]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_20_20_i_2_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_20_20_i_5
       (.I0(\regs_reg[29][31]_0 [14]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28]_3 [20]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [20]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_20_20_i_5_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_20_20_i_7
       (.I0(\regs_reg[25]_6 [20]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [20]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_20_20_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_21_21_i_1
       (.I0(mem_reg_0_255_21_21_i_8_n_0),
        .I1(mem_reg_0_255_21_21),
        .I2(mem_reg_0_255_21_21_0),
        .I3(mem_reg_0_255_21_21_i_11_n_0),
        .I4(mem_reg_0_255_21_21_1),
        .I5(mem_reg_0_255_21_21_i_13_n_0),
        .O(write_data[21]));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_21_21_i_11
       (.I0(\regs_reg[29][31]_0 [15]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28]_3 [21]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [21]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_21_21_i_11_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_21_21_i_13
       (.I0(\regs_reg[25]_6 [21]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [21]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_21_21_i_13_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_21_21_i_8
       (.I0(\regs_reg[27]_4 [21]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [21]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_21_21_i_8_n_0));
  LUT5 #(
    .INIT(32'hFFFFFFEA)) 
    mem_reg_0_255_22_22_i_1
       (.I0(mem_reg_0_255_22_22),
        .I1(Q[22]),
        .I2(mem_reg_0_255_31_31),
        .I3(mem_reg_0_255_22_22_i_3_n_0),
        .I4(mem_reg_0_255_22_22_i_4_n_0),
        .O(write_data[22]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    mem_reg_0_255_22_22_i_3
       (.I0(mem_reg_0_255_22_22_i_6_n_0),
        .I1(\regs_reg[1]_14 [22]),
        .I2(mem_reg_0_255_31_31_i_1_2),
        .I3(\regs_reg[3]_12 [22]),
        .I4(mem_reg_0_255_31_31_i_1_3),
        .I5(mem_reg_0_255_22_22_i_7_n_0),
        .O(mem_reg_0_255_22_22_i_3_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_22_22_i_4
       (.I0(\regs_reg[25]_6 [22]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [22]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_22_22_i_4_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_22_22_i_6
       (.I0(\regs_reg[24]_7 [22]),
        .I1(mem_reg_0_255_31_31_i_3_0),
        .I2(\regs_reg[7]_8 [22]),
        .I3(mem_reg_0_255_31_31_i_3_1),
        .O(mem_reg_0_255_22_22_i_6_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_22_22_i_7
       (.I0(\regs_reg[29][31]_0 [16]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28]_3 [22]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [22]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_22_22_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_23_23_i_1
       (.I0(mem_reg_0_255_23_23_i_2_n_0),
        .I1(mem_reg_0_255_23_23),
        .I2(mem_reg_0_255_23_23_0),
        .I3(mem_reg_0_255_23_23_i_5_n_0),
        .I4(mem_reg_0_255_23_23_1),
        .I5(mem_reg_0_255_23_23_i_7_n_0),
        .O(write_data[23]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_23_23_i_2
       (.I0(\regs_reg[27]_4 [23]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [23]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_23_23_i_2_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_23_23_i_5
       (.I0(\regs_reg[29][31]_0 [17]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28]_3 [23]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [23]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_23_23_i_5_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_23_23_i_7
       (.I0(\regs_reg[25]_6 [23]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [23]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_23_23_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_24_24_i_1
       (.I0(mem_reg_0_255_24_24_i_2_n_0),
        .I1(mem_reg_0_255_24_24),
        .I2(mem_reg_0_255_24_24_0),
        .I3(mem_reg_0_255_24_24_i_5_n_0),
        .I4(mem_reg_0_255_24_24_1),
        .I5(mem_reg_0_255_24_24_i_7_n_0),
        .O(write_data[24]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_24_24_i_2
       (.I0(\regs_reg[27]_4 [24]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [24]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_24_24_i_2_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_24_24_i_5
       (.I0(\regs_reg[29][31]_0 [18]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28]_3 [24]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [24]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_24_24_i_5_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_24_24_i_7
       (.I0(\regs_reg[25]_6 [24]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [24]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_24_24_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_25_25_i_1
       (.I0(mem_reg_0_255_25_25_i_2_n_0),
        .I1(mem_reg_0_255_25_25),
        .I2(mem_reg_0_255_25_25_0),
        .I3(mem_reg_0_255_25_25_i_5_n_0),
        .I4(mem_reg_0_255_25_25_1),
        .I5(mem_reg_0_255_25_25_i_7_n_0),
        .O(write_data[25]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_25_25_i_2
       (.I0(\regs_reg[27]_4 [25]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [25]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_25_25_i_2_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_25_25_i_5
       (.I0(\regs_reg[29][31]_0 [19]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28]_3 [25]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [25]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_25_25_i_5_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_25_25_i_7
       (.I0(\regs_reg[25]_6 [25]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [25]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_25_25_i_7_n_0));
  LUT5 #(
    .INIT(32'hFFFFFFEA)) 
    mem_reg_0_255_26_26_i_1
       (.I0(mem_reg_0_255_26_26),
        .I1(Q[26]),
        .I2(mem_reg_0_255_31_31),
        .I3(mem_reg_0_255_26_26_i_3_n_0),
        .I4(mem_reg_0_255_26_26_i_4_n_0),
        .O(write_data[26]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    mem_reg_0_255_26_26_i_3
       (.I0(mem_reg_0_255_26_26_i_6_n_0),
        .I1(\regs_reg[1]_14 [26]),
        .I2(mem_reg_0_255_31_31_i_1_2),
        .I3(\regs_reg[3]_12 [26]),
        .I4(mem_reg_0_255_31_31_i_1_3),
        .I5(mem_reg_0_255_26_26_i_7_n_0),
        .O(mem_reg_0_255_26_26_i_3_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_26_26_i_4
       (.I0(\regs_reg[25]_6 [26]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [26]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_26_26_i_4_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_26_26_i_6
       (.I0(\regs_reg[24]_7 [26]),
        .I1(mem_reg_0_255_31_31_i_3_0),
        .I2(\regs_reg[7]_8 [26]),
        .I3(mem_reg_0_255_31_31_i_3_1),
        .O(mem_reg_0_255_26_26_i_6_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_26_26_i_7
       (.I0(\regs_reg[29][31]_0 [20]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28]_3 [26]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [26]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_26_26_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_27_27_i_1
       (.I0(mem_reg_0_255_27_27_i_2_n_0),
        .I1(mem_reg_0_255_27_27),
        .I2(mem_reg_0_255_27_27_0),
        .I3(mem_reg_0_255_27_27_i_5_n_0),
        .I4(mem_reg_0_255_27_27_1),
        .I5(mem_reg_0_255_27_27_i_7_n_0),
        .O(write_data[27]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_27_27_i_2
       (.I0(\regs_reg[27]_4 [27]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [27]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_27_27_i_2_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_27_27_i_5
       (.I0(\regs_reg[29][31]_0 [21]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28]_3 [27]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [27]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_27_27_i_5_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_27_27_i_7
       (.I0(\regs_reg[25]_6 [27]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [27]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_27_27_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_28_28_i_1
       (.I0(mem_reg_0_255_28_28_i_2_n_0),
        .I1(mem_reg_0_255_28_28),
        .I2(mem_reg_0_255_28_28_0),
        .I3(mem_reg_0_255_28_28_i_5_n_0),
        .I4(mem_reg_0_255_28_28_1),
        .I5(mem_reg_0_255_28_28_i_7_n_0),
        .O(write_data[28]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_28_28_i_2
       (.I0(\regs_reg[27]_4 [28]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [28]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_28_28_i_2_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_28_28_i_5
       (.I0(\regs_reg[29][31]_0 [22]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28]_3 [28]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [28]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_28_28_i_5_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_28_28_i_7
       (.I0(\regs_reg[25]_6 [28]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [28]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_28_28_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_29_29_i_1
       (.I0(mem_reg_0_255_29_29_i_2_n_0),
        .I1(mem_reg_0_255_29_29),
        .I2(mem_reg_0_255_29_29_0),
        .I3(mem_reg_0_255_29_29_i_5_n_0),
        .I4(mem_reg_0_255_29_29_1),
        .I5(mem_reg_0_255_29_29_i_7_n_0),
        .O(write_data[29]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_29_29_i_2
       (.I0(\regs_reg[27]_4 [29]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [29]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_29_29_i_2_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_29_29_i_5
       (.I0(\regs_reg[29][31]_0 [23]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28]_3 [29]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [29]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_29_29_i_5_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_29_29_i_7
       (.I0(\regs_reg[25]_6 [29]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [29]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_29_29_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_2_2_i_1
       (.I0(mem_reg_0_255_2_2_i_2_n_0),
        .I1(mem_reg_0_255_2_2),
        .I2(mem_reg_0_255_2_2_0),
        .I3(mem_reg_0_255_2_2_i_5_n_0),
        .I4(mem_reg_0_255_2_2_1),
        .I5(mem_reg_0_255_2_2_i_7_n_0),
        .O(write_data[2]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_2_2_i_2
       (.I0(\regs_reg[27]_4 [2]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [2]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_2_2_i_2_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_2_2_i_5
       (.I0(\regs_reg[29]_2 [2]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28][10]_0 [2]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [2]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_2_2_i_5_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_2_2_i_7
       (.I0(\regs_reg[25]_6 [2]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [2]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_2_2_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_30_30_i_1
       (.I0(mem_reg_0_255_30_30_i_2_n_0),
        .I1(mem_reg_0_255_30_30),
        .I2(mem_reg_0_255_30_30_0),
        .I3(mem_reg_0_255_30_30_i_5_n_0),
        .I4(mem_reg_0_255_30_30_1),
        .I5(mem_reg_0_255_30_30_i_7_n_0),
        .O(write_data[30]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_30_30_i_2
       (.I0(\regs_reg[27]_4 [30]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [30]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_30_30_i_2_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_30_30_i_5
       (.I0(\regs_reg[29][31]_0 [24]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28]_3 [30]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [30]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_30_30_i_5_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_30_30_i_7
       (.I0(\regs_reg[25]_6 [30]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [30]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_30_30_i_7_n_0));
  LUT5 #(
    .INIT(32'hFFFFFFEA)) 
    mem_reg_0_255_31_31_i_1
       (.I0(mem_reg_0_255_31_31_0),
        .I1(Q[31]),
        .I2(mem_reg_0_255_31_31),
        .I3(mem_reg_0_255_31_31_i_3_n_0),
        .I4(mem_reg_0_255_31_31_i_4_n_0),
        .O(write_data[31]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEAEAEA)) 
    mem_reg_0_255_31_31_i_3
       (.I0(mem_reg_0_255_31_31_i_6_n_0),
        .I1(\regs_reg[1]_14 [31]),
        .I2(mem_reg_0_255_31_31_i_1_2),
        .I3(\regs_reg[3]_12 [31]),
        .I4(mem_reg_0_255_31_31_i_1_3),
        .I5(mem_reg_0_255_31_31_i_7_n_0),
        .O(mem_reg_0_255_31_31_i_3_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_31_31_i_4
       (.I0(\regs_reg[25]_6 [31]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [31]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_31_31_i_4_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_31_31_i_6
       (.I0(\regs_reg[24]_7 [31]),
        .I1(mem_reg_0_255_31_31_i_3_0),
        .I2(\regs_reg[7]_8 [31]),
        .I3(mem_reg_0_255_31_31_i_3_1),
        .O(mem_reg_0_255_31_31_i_6_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_31_31_i_7
       (.I0(\regs_reg[29][31]_0 [25]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28]_3 [31]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [31]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_31_31_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_3_3_i_1
       (.I0(mem_reg_0_255_3_3_i_2_n_0),
        .I1(mem_reg_0_255_3_3),
        .I2(mem_reg_0_255_3_3_0),
        .I3(mem_reg_0_255_3_3_i_5_n_0),
        .I4(mem_reg_0_255_3_3_1),
        .I5(mem_reg_0_255_3_3_i_7_n_0),
        .O(write_data[3]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_3_3_i_2
       (.I0(\regs_reg[27]_4 [3]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [3]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_3_3_i_2_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_3_3_i_5
       (.I0(\regs_reg[29]_2 [3]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28][10]_0 [3]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [3]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_3_3_i_5_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_3_3_i_7
       (.I0(\regs_reg[25]_6 [3]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [3]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_3_3_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_4_4_i_1
       (.I0(mem_reg_0_255_4_4_i_2_n_0),
        .I1(mem_reg_0_255_4_4),
        .I2(mem_reg_0_255_4_4_0),
        .I3(mem_reg_0_255_4_4_i_5_n_0),
        .I4(mem_reg_0_255_4_4_1),
        .I5(mem_reg_0_255_4_4_i_7_n_0),
        .O(write_data[4]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_4_4_i_2
       (.I0(\regs_reg[27]_4 [4]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [4]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_4_4_i_2_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_4_4_i_5
       (.I0(\regs_reg[29]_2 [4]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28][10]_0 [4]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [4]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_4_4_i_5_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_4_4_i_7
       (.I0(\regs_reg[25]_6 [4]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [4]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_4_4_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_5_5_i_1
       (.I0(mem_reg_0_255_5_5_i_2_n_0),
        .I1(mem_reg_0_255_5_5),
        .I2(mem_reg_0_255_5_5_0),
        .I3(mem_reg_0_255_5_5_i_5_n_0),
        .I4(mem_reg_0_255_5_5_1),
        .I5(mem_reg_0_255_5_5_i_7_n_0),
        .O(write_data[5]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_5_5_i_2
       (.I0(\regs_reg[27]_4 [5]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [5]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_5_5_i_2_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_5_5_i_5
       (.I0(\regs_reg[29][31]_0 [0]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28]_3 [5]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [5]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_5_5_i_5_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_5_5_i_7
       (.I0(\regs_reg[25]_6 [5]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [5]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_5_5_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_6_6_i_1
       (.I0(mem_reg_0_255_6_6_i_2_n_0),
        .I1(mem_reg_0_255_6_6),
        .I2(mem_reg_0_255_6_6_0),
        .I3(mem_reg_0_255_6_6_i_5_n_0),
        .I4(mem_reg_0_255_6_6_1),
        .I5(mem_reg_0_255_6_6_i_7_n_0),
        .O(write_data[6]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_6_6_i_2
       (.I0(\regs_reg[27]_4 [6]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [6]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_6_6_i_2_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_6_6_i_5
       (.I0(\regs_reg[29][31]_0 [1]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28]_3 [6]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [6]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_6_6_i_5_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_6_6_i_7
       (.I0(\regs_reg[25]_6 [6]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [6]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_6_6_i_7_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_7_7_i_1
       (.I0(mem_reg_0_255_7_7_i_3_n_0),
        .I1(mem_reg_0_255_7_7),
        .I2(mem_reg_0_255_7_7_0),
        .I3(mem_reg_0_255_7_7_i_6_n_0),
        .I4(mem_reg_0_255_7_7_1),
        .I5(mem_reg_0_255_7_7_i_8_n_0),
        .O(write_data[7]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_7_7_i_3
       (.I0(\regs_reg[27]_4 [7]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [7]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_7_7_i_3_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_7_7_i_6
       (.I0(\regs_reg[29][31]_0 [2]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28]_3 [7]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [7]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_7_7_i_6_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_7_7_i_8
       (.I0(\regs_reg[25]_6 [7]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [7]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_7_7_i_8_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_8_8_i_1
       (.I0(mem_reg_0_255_8_8_i_3_n_0),
        .I1(mem_reg_0_255_8_8),
        .I2(mem_reg_0_255_8_8_0),
        .I3(mem_reg_0_255_8_8_i_6_n_0),
        .I4(mem_reg_0_255_8_8_1),
        .I5(mem_reg_0_255_8_8_i_8_n_0),
        .O(write_data[8]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_8_8_i_3
       (.I0(\regs_reg[27]_4 [8]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [8]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_8_8_i_3_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_8_8_i_6
       (.I0(\regs_reg[29][31]_0 [3]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28]_3 [8]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [8]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_8_8_i_6_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_8_8_i_8
       (.I0(\regs_reg[25]_6 [8]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [8]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_8_8_i_8_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    mem_reg_0_255_9_9_i_1
       (.I0(mem_reg_0_255_9_9_i_2_n_0),
        .I1(mem_reg_0_255_9_9),
        .I2(mem_reg_0_255_9_9_0),
        .I3(mem_reg_0_255_9_9_i_5_n_0),
        .I4(mem_reg_0_255_9_9_1),
        .I5(mem_reg_0_255_9_9_i_7_n_0),
        .O(write_data[9]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_9_9_i_2
       (.I0(\regs_reg[27]_4 [9]),
        .I1(mem_reg_0_255_24_24_i_1_0),
        .I2(\regs_reg[31][31]_0 [9]),
        .I3(mem_reg_0_255_24_24_i_1_1),
        .O(mem_reg_0_255_9_9_i_2_n_0));
  LUT6 #(
    .INIT(64'hF8FFF88888888888)) 
    mem_reg_0_255_9_9_i_5
       (.I0(\regs_reg[29][31]_0 [4]),
        .I1(mem_reg_0_255_31_31_i_3_2),
        .I2(\regs_reg[28]_3 [9]),
        .I3(i__carry__6_i_14_0),
        .I4(\regs_reg[4]_11 [9]),
        .I5(mem_reg_0_255_31_31_i_3_3),
        .O(mem_reg_0_255_9_9_i_5_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_255_9_9_i_7
       (.I0(\regs_reg[25]_6 [9]),
        .I1(mem_reg_0_255_31_31_i_1_0),
        .I2(\regs_reg[2]_13 [9]),
        .I3(mem_reg_0_255_31_31_i_1_1),
        .O(mem_reg_0_255_9_9_i_7_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][0] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[0]),
        .Q(\regs_reg[1][30]_0 [0]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][10] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[10]),
        .Q(\regs_reg[1][30]_0 [10]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][11] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[11]),
        .Q(\regs_reg[1][30]_0 [11]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][12] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[12]),
        .Q(\regs_reg[1]_14 [12]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][13] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[13]),
        .Q(\regs_reg[1][30]_0 [12]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][14] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[14]),
        .Q(\regs_reg[1][30]_0 [13]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][15] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[15]),
        .Q(\regs_reg[1][30]_0 [14]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][16] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[16]),
        .Q(\regs_reg[1][30]_0 [15]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][17] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[17]),
        .Q(\regs_reg[1]_14 [17]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][18] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[18]),
        .Q(\regs_reg[1][30]_0 [16]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][19] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[19]),
        .Q(\regs_reg[1][30]_0 [17]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][1] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[1]),
        .Q(\regs_reg[1][30]_0 [1]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][20] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[20]),
        .Q(\regs_reg[1][30]_0 [18]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][21] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[21]),
        .Q(\regs_reg[1][30]_0 [19]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][22] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[22]),
        .Q(\regs_reg[1]_14 [22]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][23] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[23]),
        .Q(\regs_reg[1][30]_0 [20]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][24] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[24]),
        .Q(\regs_reg[1][30]_0 [21]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][25] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[25]),
        .Q(\regs_reg[1][30]_0 [22]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][26] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[26]),
        .Q(\regs_reg[1]_14 [26]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][27] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[27]),
        .Q(\regs_reg[1][30]_0 [23]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][28] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[28]),
        .Q(\regs_reg[1][30]_0 [24]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][29] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[29]),
        .Q(\regs_reg[1][30]_0 [25]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][2] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[2]),
        .Q(\regs_reg[1][30]_0 [2]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][30] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[30]),
        .Q(\regs_reg[1][30]_0 [26]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][31] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[31]),
        .Q(\regs_reg[1]_14 [31]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][3] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[3]),
        .Q(\regs_reg[1][30]_0 [3]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][4] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[4]),
        .Q(\regs_reg[1][30]_0 [4]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][5] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[5]),
        .Q(\regs_reg[1][30]_0 [5]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][6] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[6]),
        .Q(\regs_reg[1][30]_0 [6]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][7] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[7]),
        .Q(\regs_reg[1][30]_0 [7]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][8] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[8]),
        .Q(\regs_reg[1][30]_0 [8]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[1][9] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[1][31]_0 ),
        .D(D[9]),
        .Q(\regs_reg[1][30]_0 [9]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][0] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[0]),
        .Q(\regs_reg[24][30]_0 [0]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][10] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[10]),
        .Q(\regs_reg[24][30]_0 [10]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][11] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[11]),
        .Q(\regs_reg[24][30]_0 [11]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][12] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[12]),
        .Q(\regs_reg[24]_7 [12]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][13] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[13]),
        .Q(\regs_reg[24][30]_0 [12]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][14] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[14]),
        .Q(\regs_reg[24][30]_0 [13]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][15] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[15]),
        .Q(\regs_reg[24][30]_0 [14]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][16] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[16]),
        .Q(\regs_reg[24][30]_0 [15]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][17] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[17]),
        .Q(\regs_reg[24]_7 [17]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][18] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[18]),
        .Q(\regs_reg[24][30]_0 [16]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][19] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[19]),
        .Q(\regs_reg[24][30]_0 [17]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][1] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[1]),
        .Q(\regs_reg[24][30]_0 [1]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][20] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[20]),
        .Q(\regs_reg[24][30]_0 [18]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][21] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[21]),
        .Q(\regs_reg[24][30]_0 [19]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][22] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[22]),
        .Q(\regs_reg[24]_7 [22]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][23] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[23]),
        .Q(\regs_reg[24][30]_0 [20]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][24] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[24]),
        .Q(\regs_reg[24][30]_0 [21]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][25] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[25]),
        .Q(\regs_reg[24][30]_0 [22]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][26] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[26]),
        .Q(\regs_reg[24]_7 [26]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][27] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[27]),
        .Q(\regs_reg[24][30]_0 [23]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][28] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[28]),
        .Q(\regs_reg[24][30]_0 [24]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][29] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[29]),
        .Q(\regs_reg[24][30]_0 [25]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][2] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[2]),
        .Q(\regs_reg[24][30]_0 [2]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][30] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[30]),
        .Q(\regs_reg[24][30]_0 [26]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][31] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[31]),
        .Q(\regs_reg[24]_7 [31]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][3] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[3]),
        .Q(\regs_reg[24][30]_0 [3]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][4] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[4]),
        .Q(\regs_reg[24][30]_0 [4]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][5] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[5]),
        .Q(\regs_reg[24][30]_0 [5]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][6] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[6]),
        .Q(\regs_reg[24][30]_0 [6]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][7] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[7]),
        .Q(\regs_reg[24][30]_0 [7]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][8] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[8]),
        .Q(\regs_reg[24][30]_0 [8]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[24][9] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[24][31]_0 ),
        .D(D[9]),
        .Q(\regs_reg[24][30]_0 [9]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][0] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[0]),
        .Q(\regs_reg[25]_6 [0]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][10] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[10]),
        .Q(\regs_reg[25]_6 [10]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][11] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[11]),
        .Q(\regs_reg[25]_6 [11]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][12] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[12]),
        .Q(\regs_reg[25]_6 [12]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][13] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[13]),
        .Q(\regs_reg[25]_6 [13]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][14] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[14]),
        .Q(\regs_reg[25]_6 [14]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][15] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[15]),
        .Q(\regs_reg[25]_6 [15]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][16] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[16]),
        .Q(\regs_reg[25]_6 [16]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][17] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[17]),
        .Q(\regs_reg[25]_6 [17]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][18] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[18]),
        .Q(\regs_reg[25]_6 [18]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][19] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[19]),
        .Q(\regs_reg[25]_6 [19]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][1] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[1]),
        .Q(\regs_reg[25]_6 [1]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][20] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[20]),
        .Q(\regs_reg[25]_6 [20]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][21] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[21]),
        .Q(\regs_reg[25]_6 [21]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][22] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[22]),
        .Q(\regs_reg[25]_6 [22]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][23] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[23]),
        .Q(\regs_reg[25]_6 [23]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][24] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[24]),
        .Q(\regs_reg[25]_6 [24]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][25] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[25]),
        .Q(\regs_reg[25]_6 [25]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][26] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[26]),
        .Q(\regs_reg[25]_6 [26]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][27] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[27]),
        .Q(\regs_reg[25]_6 [27]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][28] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[28]),
        .Q(\regs_reg[25]_6 [28]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][29] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[29]),
        .Q(\regs_reg[25]_6 [29]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][2] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[2]),
        .Q(\regs_reg[25]_6 [2]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][30] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[30]),
        .Q(\regs_reg[25]_6 [30]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][31] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[31]),
        .Q(\regs_reg[25]_6 [31]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][3] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[3]),
        .Q(\regs_reg[25]_6 [3]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][4] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[4]),
        .Q(\regs_reg[25]_6 [4]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][5] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[5]),
        .Q(\regs_reg[25]_6 [5]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][6] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[6]),
        .Q(\regs_reg[25]_6 [6]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][7] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[7]),
        .Q(\regs_reg[25]_6 [7]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][8] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[8]),
        .Q(\regs_reg[25]_6 [8]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[25][9] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[25][31]_0 ),
        .D(D[9]),
        .Q(\regs_reg[25]_6 [9]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][0] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[0]),
        .Q(\regs_reg[26][31]_0 [0]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][10] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[10]),
        .Q(\regs_reg[26][31]_0 [10]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][11] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[11]),
        .Q(\regs_reg[26][31]_0 [11]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][12] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[12]),
        .Q(\regs_reg[26][31]_0 [12]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][13] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[13]),
        .Q(\regs_reg[26][31]_0 [13]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][14] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[14]),
        .Q(\regs_reg[26][31]_0 [14]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][15] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[15]),
        .Q(\regs_reg[26][31]_0 [15]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][16] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[16]),
        .Q(\regs_reg[26][31]_0 [16]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][17] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[17]),
        .Q(\regs_reg[26][31]_0 [17]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][18] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[18]),
        .Q(\regs_reg[26][31]_0 [18]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][19] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[19]),
        .Q(\regs_reg[26][31]_0 [19]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][1] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[1]),
        .Q(\regs_reg[26][31]_0 [1]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][20] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[20]),
        .Q(\regs_reg[26][31]_0 [20]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][21] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[21]),
        .Q(\regs_reg[26][31]_0 [21]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][22] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[22]),
        .Q(\regs_reg[26][31]_0 [22]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][23] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[23]),
        .Q(\regs_reg[26][31]_0 [23]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][24] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[24]),
        .Q(\regs_reg[26][31]_0 [24]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][25] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[25]),
        .Q(\regs_reg[26][31]_0 [25]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][26] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[26]),
        .Q(\regs_reg[26][31]_0 [26]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][27] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[27]),
        .Q(\regs_reg[26][31]_0 [27]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][28] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[28]),
        .Q(\regs_reg[26][31]_0 [28]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][29] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[29]),
        .Q(\regs_reg[26][31]_0 [29]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][2] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[2]),
        .Q(\regs_reg[26][31]_0 [2]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][30] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[30]),
        .Q(\regs_reg[26][31]_0 [30]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][31] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[31]),
        .Q(\regs_reg[26][31]_0 [31]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][3] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[3]),
        .Q(\regs_reg[26][31]_0 [3]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][4] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[4]),
        .Q(\regs_reg[26][31]_0 [4]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][5] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[5]),
        .Q(\regs_reg[26][31]_0 [5]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][6] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[6]),
        .Q(\regs_reg[26][31]_0 [6]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][7] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[7]),
        .Q(\regs_reg[26][31]_0 [7]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][8] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[8]),
        .Q(\regs_reg[26][31]_0 [8]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[26][9] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[26][31]_1 ),
        .D(D[9]),
        .Q(\regs_reg[26][31]_0 [9]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][0] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[0]),
        .Q(\regs_reg[27]_4 [0]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][10] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[10]),
        .Q(\regs_reg[27]_4 [10]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][11] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[11]),
        .Q(\regs_reg[27]_4 [11]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][12] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[12]),
        .Q(\regs_reg[27][31]_0 [0]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][13] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[13]),
        .Q(\regs_reg[27]_4 [13]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][14] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[14]),
        .Q(\regs_reg[27]_4 [14]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][15] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[15]),
        .Q(\regs_reg[27]_4 [15]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][16] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[16]),
        .Q(\regs_reg[27]_4 [16]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][17] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[17]),
        .Q(\regs_reg[27][31]_0 [1]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][18] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[18]),
        .Q(\regs_reg[27]_4 [18]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][19] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[19]),
        .Q(\regs_reg[27]_4 [19]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][1] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[1]),
        .Q(\regs_reg[27]_4 [1]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][20] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[20]),
        .Q(\regs_reg[27]_4 [20]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][21] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[21]),
        .Q(\regs_reg[27]_4 [21]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][22] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[22]),
        .Q(\regs_reg[27][31]_0 [2]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][23] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[23]),
        .Q(\regs_reg[27]_4 [23]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][24] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[24]),
        .Q(\regs_reg[27]_4 [24]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][25] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[25]),
        .Q(\regs_reg[27]_4 [25]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][26] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[26]),
        .Q(\regs_reg[27][31]_0 [3]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][27] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[27]),
        .Q(\regs_reg[27]_4 [27]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][28] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[28]),
        .Q(\regs_reg[27]_4 [28]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][29] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[29]),
        .Q(\regs_reg[27]_4 [29]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][2] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[2]),
        .Q(\regs_reg[27]_4 [2]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][30] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[30]),
        .Q(\regs_reg[27]_4 [30]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][31] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[31]),
        .Q(\regs_reg[27][31]_0 [4]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][3] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[3]),
        .Q(\regs_reg[27]_4 [3]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][4] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[4]),
        .Q(\regs_reg[27]_4 [4]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][5] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[5]),
        .Q(\regs_reg[27]_4 [5]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][6] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[6]),
        .Q(\regs_reg[27]_4 [6]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][7] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[7]),
        .Q(\regs_reg[27]_4 [7]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][8] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[8]),
        .Q(\regs_reg[27]_4 [8]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[27][9] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[27][31]_1 ),
        .D(D[9]),
        .Q(\regs_reg[27]_4 [9]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][0] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[0]),
        .Q(\regs_reg[28][10]_0 [0]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][10] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[10]),
        .Q(\regs_reg[28][10]_0 [5]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][11] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[11]),
        .Q(\regs_reg[28]_3 [11]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][12] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[12]),
        .Q(\regs_reg[28]_3 [12]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][13] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[13]),
        .Q(\regs_reg[28]_3 [13]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][14] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[14]),
        .Q(\regs_reg[28]_3 [14]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][15] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[15]),
        .Q(\regs_reg[28]_3 [15]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][16] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[16]),
        .Q(\regs_reg[28]_3 [16]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][17] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[17]),
        .Q(\regs_reg[28]_3 [17]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][18] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[18]),
        .Q(\regs_reg[28]_3 [18]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][19] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[19]),
        .Q(\regs_reg[28]_3 [19]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][1] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[1]),
        .Q(\regs_reg[28][10]_0 [1]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][20] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[20]),
        .Q(\regs_reg[28]_3 [20]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][21] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[21]),
        .Q(\regs_reg[28]_3 [21]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][22] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[22]),
        .Q(\regs_reg[28]_3 [22]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][23] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[23]),
        .Q(\regs_reg[28]_3 [23]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][24] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[24]),
        .Q(\regs_reg[28]_3 [24]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][25] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[25]),
        .Q(\regs_reg[28]_3 [25]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][26] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[26]),
        .Q(\regs_reg[28]_3 [26]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][27] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[27]),
        .Q(\regs_reg[28]_3 [27]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][28] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[28]),
        .Q(\regs_reg[28]_3 [28]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][29] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[29]),
        .Q(\regs_reg[28]_3 [29]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][2] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[2]),
        .Q(\regs_reg[28][10]_0 [2]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][30] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[30]),
        .Q(\regs_reg[28]_3 [30]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][31] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[31]),
        .Q(\regs_reg[28]_3 [31]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][3] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[3]),
        .Q(\regs_reg[28][10]_0 [3]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][4] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[4]),
        .Q(\regs_reg[28][10]_0 [4]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][5] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[5]),
        .Q(\regs_reg[28]_3 [5]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][6] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[6]),
        .Q(\regs_reg[28]_3 [6]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][7] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[7]),
        .Q(\regs_reg[28]_3 [7]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][8] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[8]),
        .Q(\regs_reg[28]_3 [8]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[28][9] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[28][31]_0 ),
        .D(D[9]),
        .Q(\regs_reg[28]_3 [9]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][0] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[0]),
        .Q(\regs_reg[29]_2 [0]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][10] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[10]),
        .Q(\regs_reg[29]_2 [10]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][11] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[11]),
        .Q(\regs_reg[29][31]_0 [5]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][12] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[12]),
        .Q(\regs_reg[29][31]_0 [6]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][13] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[13]),
        .Q(\regs_reg[29][31]_0 [7]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][14] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[14]),
        .Q(\regs_reg[29][31]_0 [8]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][15] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[15]),
        .Q(\regs_reg[29][31]_0 [9]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][16] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[16]),
        .Q(\regs_reg[29][31]_0 [10]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][17] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[17]),
        .Q(\regs_reg[29][31]_0 [11]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][18] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[18]),
        .Q(\regs_reg[29][31]_0 [12]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][19] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[19]),
        .Q(\regs_reg[29][31]_0 [13]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][1] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[1]),
        .Q(\regs_reg[29]_2 [1]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][20] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[20]),
        .Q(\regs_reg[29][31]_0 [14]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][21] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[21]),
        .Q(\regs_reg[29][31]_0 [15]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][22] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[22]),
        .Q(\regs_reg[29][31]_0 [16]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][23] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[23]),
        .Q(\regs_reg[29][31]_0 [17]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][24] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[24]),
        .Q(\regs_reg[29][31]_0 [18]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][25] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[25]),
        .Q(\regs_reg[29][31]_0 [19]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][26] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[26]),
        .Q(\regs_reg[29][31]_0 [20]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][27] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[27]),
        .Q(\regs_reg[29][31]_0 [21]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][28] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[28]),
        .Q(\regs_reg[29][31]_0 [22]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][29] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[29]),
        .Q(\regs_reg[29][31]_0 [23]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][2] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[2]),
        .Q(\regs_reg[29]_2 [2]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][30] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[30]),
        .Q(\regs_reg[29][31]_0 [24]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][31] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[31]),
        .Q(\regs_reg[29][31]_0 [25]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][3] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[3]),
        .Q(\regs_reg[29]_2 [3]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][4] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[4]),
        .Q(\regs_reg[29]_2 [4]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][5] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[5]),
        .Q(\regs_reg[29][31]_0 [0]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][6] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[6]),
        .Q(\regs_reg[29][31]_0 [1]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][7] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[7]),
        .Q(\regs_reg[29][31]_0 [2]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][8] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[8]),
        .Q(\regs_reg[29][31]_0 [3]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[29][9] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[29][31]_1 ),
        .D(D[9]),
        .Q(\regs_reg[29][31]_0 [4]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][0] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[0]),
        .Q(\regs_reg[2]_13 [0]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][10] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[10]),
        .Q(\regs_reg[2]_13 [10]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][11] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[11]),
        .Q(\regs_reg[2]_13 [11]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][12] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[12]),
        .Q(\regs_reg[2]_13 [12]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][13] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[13]),
        .Q(\regs_reg[2]_13 [13]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][14] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[14]),
        .Q(\regs_reg[2]_13 [14]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][15] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[15]),
        .Q(\regs_reg[2]_13 [15]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][16] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[16]),
        .Q(\regs_reg[2]_13 [16]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][17] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[17]),
        .Q(\regs_reg[2]_13 [17]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][18] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[18]),
        .Q(\regs_reg[2]_13 [18]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][19] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[19]),
        .Q(\regs_reg[2]_13 [19]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][1] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[1]),
        .Q(\regs_reg[2]_13 [1]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][20] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[20]),
        .Q(\regs_reg[2]_13 [20]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][21] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[21]),
        .Q(\regs_reg[2]_13 [21]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][22] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[22]),
        .Q(\regs_reg[2]_13 [22]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][23] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[23]),
        .Q(\regs_reg[2]_13 [23]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][24] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[24]),
        .Q(\regs_reg[2]_13 [24]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][25] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[25]),
        .Q(\regs_reg[2]_13 [25]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][26] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[26]),
        .Q(\regs_reg[2]_13 [26]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][27] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[27]),
        .Q(\regs_reg[2]_13 [27]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][28] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[28]),
        .Q(\regs_reg[2]_13 [28]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][29] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[29]),
        .Q(\regs_reg[2]_13 [29]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][2] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[2]),
        .Q(\regs_reg[2]_13 [2]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][30] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[30]),
        .Q(\regs_reg[2]_13 [30]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][31] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[31]),
        .Q(\regs_reg[2]_13 [31]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][3] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[3]),
        .Q(\regs_reg[2]_13 [3]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][4] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[4]),
        .Q(\regs_reg[2]_13 [4]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][5] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[5]),
        .Q(\regs_reg[2]_13 [5]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][6] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[6]),
        .Q(\regs_reg[2]_13 [6]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][7] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[7]),
        .Q(\regs_reg[2]_13 [7]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][8] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[8]),
        .Q(\regs_reg[2]_13 [8]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[2][9] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[2][31]_0 ),
        .D(D[9]),
        .Q(\regs_reg[2]_13 [9]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][0] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[0]),
        .Q(Q[0]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][10] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[10]),
        .Q(Q[10]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][11] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[11]),
        .Q(Q[11]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][12] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[12]),
        .Q(Q[12]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][13] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[13]),
        .Q(Q[13]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][14] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[14]),
        .Q(Q[14]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][15] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[15]),
        .Q(Q[15]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][16] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[16]),
        .Q(Q[16]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][17] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[17]),
        .Q(Q[17]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][18] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[18]),
        .Q(Q[18]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][19] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[19]),
        .Q(Q[19]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][1] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[1]),
        .Q(Q[1]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][20] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[20]),
        .Q(Q[20]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][21] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[21]),
        .Q(Q[21]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][22] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[22]),
        .Q(Q[22]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][23] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[23]),
        .Q(Q[23]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][24] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[24]),
        .Q(Q[24]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][25] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[25]),
        .Q(Q[25]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][26] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[26]),
        .Q(Q[26]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][27] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[27]),
        .Q(Q[27]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][28] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[28]),
        .Q(Q[28]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][29] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[29]),
        .Q(Q[29]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][2] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[2]),
        .Q(Q[2]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][30] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[30]),
        .Q(Q[30]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][31] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[31]),
        .Q(Q[31]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][3] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[3]),
        .Q(Q[3]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][4] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[4]),
        .Q(Q[4]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][5] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[5]),
        .Q(Q[5]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][6] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[6]),
        .Q(Q[6]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][7] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[7]),
        .Q(Q[7]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][8] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[8]),
        .Q(Q[8]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[30][9] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[30][31]_0 ),
        .D(D[9]),
        .Q(Q[9]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][0] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[0]),
        .Q(\regs_reg[31][31]_0 [0]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][10] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[10]),
        .Q(\regs_reg[31][31]_0 [10]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][11] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[11]),
        .Q(\regs_reg[31][31]_0 [11]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][12] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[12]),
        .Q(\regs_reg[31][31]_0 [12]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][13] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[13]),
        .Q(\regs_reg[31][31]_0 [13]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][14] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[14]),
        .Q(\regs_reg[31][31]_0 [14]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][15] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[15]),
        .Q(\regs_reg[31][31]_0 [15]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][16] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[16]),
        .Q(\regs_reg[31][31]_0 [16]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][17] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[17]),
        .Q(\regs_reg[31][31]_0 [17]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][18] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[18]),
        .Q(\regs_reg[31][31]_0 [18]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][19] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[19]),
        .Q(\regs_reg[31][31]_0 [19]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][1] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[1]),
        .Q(\regs_reg[31][31]_0 [1]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][20] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[20]),
        .Q(\regs_reg[31][31]_0 [20]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][21] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[21]),
        .Q(\regs_reg[31][31]_0 [21]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][22] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[22]),
        .Q(\regs_reg[31][31]_0 [22]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][23] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[23]),
        .Q(\regs_reg[31][31]_0 [23]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][24] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[24]),
        .Q(\regs_reg[31][31]_0 [24]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][25] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[25]),
        .Q(\regs_reg[31][31]_0 [25]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][26] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[26]),
        .Q(\regs_reg[31][31]_0 [26]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][27] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[27]),
        .Q(\regs_reg[31][31]_0 [27]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][28] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[28]),
        .Q(\regs_reg[31][31]_0 [28]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][29] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[29]),
        .Q(\regs_reg[31][31]_0 [29]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][2] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[2]),
        .Q(\regs_reg[31][31]_0 [2]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][30] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[30]),
        .Q(\regs_reg[31][31]_0 [30]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][31] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[31]),
        .Q(\regs_reg[31][31]_0 [31]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][3] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[3]),
        .Q(\regs_reg[31][31]_0 [3]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][4] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[4]),
        .Q(\regs_reg[31][31]_0 [4]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][5] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[5]),
        .Q(\regs_reg[31][31]_0 [5]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][6] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[6]),
        .Q(\regs_reg[31][31]_0 [6]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][7] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[7]),
        .Q(\regs_reg[31][31]_0 [7]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][8] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[8]),
        .Q(\regs_reg[31][31]_0 [8]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[31][9] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(E),
        .D(D[9]),
        .Q(\regs_reg[31][31]_0 [9]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][0] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[0]),
        .Q(\regs_reg[3][30]_0 [0]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][10] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[10]),
        .Q(\regs_reg[3][30]_0 [10]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][11] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[11]),
        .Q(\regs_reg[3][30]_0 [11]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][12] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[12]),
        .Q(\regs_reg[3]_12 [12]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][13] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[13]),
        .Q(\regs_reg[3][30]_0 [12]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][14] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[14]),
        .Q(\regs_reg[3][30]_0 [13]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][15] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[15]),
        .Q(\regs_reg[3][30]_0 [14]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][16] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[16]),
        .Q(\regs_reg[3][30]_0 [15]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][17] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[17]),
        .Q(\regs_reg[3]_12 [17]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][18] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[18]),
        .Q(\regs_reg[3][30]_0 [16]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][19] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[19]),
        .Q(\regs_reg[3][30]_0 [17]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][1] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[1]),
        .Q(\regs_reg[3][30]_0 [1]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][20] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[20]),
        .Q(\regs_reg[3][30]_0 [18]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][21] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[21]),
        .Q(\regs_reg[3][30]_0 [19]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][22] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[22]),
        .Q(\regs_reg[3]_12 [22]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][23] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[23]),
        .Q(\regs_reg[3][30]_0 [20]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][24] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[24]),
        .Q(\regs_reg[3][30]_0 [21]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][25] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[25]),
        .Q(\regs_reg[3][30]_0 [22]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][26] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[26]),
        .Q(\regs_reg[3]_12 [26]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][27] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[27]),
        .Q(\regs_reg[3][30]_0 [23]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][28] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[28]),
        .Q(\regs_reg[3][30]_0 [24]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][29] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[29]),
        .Q(\regs_reg[3][30]_0 [25]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][2] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[2]),
        .Q(\regs_reg[3][30]_0 [2]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][30] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[30]),
        .Q(\regs_reg[3][30]_0 [26]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][31] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[31]),
        .Q(\regs_reg[3]_12 [31]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][3] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[3]),
        .Q(\regs_reg[3][30]_0 [3]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][4] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[4]),
        .Q(\regs_reg[3][30]_0 [4]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][5] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[5]),
        .Q(\regs_reg[3][30]_0 [5]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][6] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[6]),
        .Q(\regs_reg[3][30]_0 [6]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][7] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[7]),
        .Q(\regs_reg[3][30]_0 [7]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][8] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[8]),
        .Q(\regs_reg[3][30]_0 [8]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[3][9] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[3][31]_0 ),
        .D(D[9]),
        .Q(\regs_reg[3][30]_0 [9]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][0] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[0]),
        .Q(\regs_reg[4]_11 [0]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][10] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[10]),
        .Q(\regs_reg[4]_11 [10]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][11] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[11]),
        .Q(\regs_reg[4]_11 [11]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][12] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[12]),
        .Q(\regs_reg[4]_11 [12]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][13] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[13]),
        .Q(\regs_reg[4]_11 [13]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][14] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[14]),
        .Q(\regs_reg[4]_11 [14]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][15] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[15]),
        .Q(\regs_reg[4]_11 [15]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][16] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[16]),
        .Q(\regs_reg[4]_11 [16]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][17] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[17]),
        .Q(\regs_reg[4]_11 [17]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][18] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[18]),
        .Q(\regs_reg[4]_11 [18]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][19] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[19]),
        .Q(\regs_reg[4]_11 [19]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][1] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[1]),
        .Q(\regs_reg[4]_11 [1]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][20] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[20]),
        .Q(\regs_reg[4]_11 [20]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][21] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[21]),
        .Q(\regs_reg[4]_11 [21]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][22] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[22]),
        .Q(\regs_reg[4]_11 [22]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][23] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[23]),
        .Q(\regs_reg[4]_11 [23]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][24] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[24]),
        .Q(\regs_reg[4]_11 [24]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][25] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[25]),
        .Q(\regs_reg[4]_11 [25]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][26] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[26]),
        .Q(\regs_reg[4]_11 [26]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][27] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[27]),
        .Q(\regs_reg[4]_11 [27]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][28] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[28]),
        .Q(\regs_reg[4]_11 [28]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][29] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[29]),
        .Q(\regs_reg[4]_11 [29]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][2] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[2]),
        .Q(\regs_reg[4]_11 [2]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][30] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[30]),
        .Q(\regs_reg[4]_11 [30]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][31] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[31]),
        .Q(\regs_reg[4]_11 [31]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][3] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[3]),
        .Q(\regs_reg[4]_11 [3]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][4] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[4]),
        .Q(\regs_reg[4]_11 [4]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][5] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[5]),
        .Q(\regs_reg[4]_11 [5]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][6] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[6]),
        .Q(\regs_reg[4]_11 [6]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][7] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[7]),
        .Q(\regs_reg[4]_11 [7]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][8] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[8]),
        .Q(\regs_reg[4]_11 [8]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[4][9] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[4][31]_0 ),
        .D(D[9]),
        .Q(\regs_reg[4]_11 [9]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][0] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[0]),
        .Q(\regs_reg[5][31]_0 [0]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][10] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[10]),
        .Q(\regs_reg[5][31]_0 [10]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][11] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[11]),
        .Q(\regs_reg[5][31]_0 [11]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][12] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[12]),
        .Q(\regs_reg[5][31]_0 [12]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][13] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[13]),
        .Q(\regs_reg[5][31]_0 [13]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][14] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[14]),
        .Q(\regs_reg[5][31]_0 [14]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][15] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[15]),
        .Q(\regs_reg[5][31]_0 [15]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][16] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[16]),
        .Q(\regs_reg[5][31]_0 [16]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][17] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[17]),
        .Q(\regs_reg[5][31]_0 [17]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][18] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[18]),
        .Q(\regs_reg[5][31]_0 [18]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][19] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[19]),
        .Q(\regs_reg[5][31]_0 [19]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][1] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[1]),
        .Q(\regs_reg[5][31]_0 [1]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][20] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[20]),
        .Q(\regs_reg[5][31]_0 [20]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][21] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[21]),
        .Q(\regs_reg[5][31]_0 [21]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][22] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[22]),
        .Q(\regs_reg[5][31]_0 [22]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][23] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[23]),
        .Q(\regs_reg[5][31]_0 [23]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][24] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[24]),
        .Q(\regs_reg[5][31]_0 [24]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][25] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[25]),
        .Q(\regs_reg[5][31]_0 [25]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][26] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[26]),
        .Q(\regs_reg[5][31]_0 [26]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][27] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[27]),
        .Q(\regs_reg[5][31]_0 [27]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][28] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[28]),
        .Q(\regs_reg[5][31]_0 [28]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][29] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[29]),
        .Q(\regs_reg[5][31]_0 [29]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][2] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[2]),
        .Q(\regs_reg[5][31]_0 [2]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][30] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[30]),
        .Q(\regs_reg[5][31]_0 [30]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][31] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[31]),
        .Q(\regs_reg[5][31]_0 [31]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][3] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[3]),
        .Q(\regs_reg[5][31]_0 [3]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][4] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[4]),
        .Q(\regs_reg[5][31]_0 [4]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][5] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[5]),
        .Q(\regs_reg[5][31]_0 [5]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][6] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[6]),
        .Q(\regs_reg[5][31]_0 [6]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][7] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[7]),
        .Q(\regs_reg[5][31]_0 [7]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][8] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[8]),
        .Q(\regs_reg[5][31]_0 [8]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[5][9] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[5][31]_1 ),
        .D(D[9]),
        .Q(\regs_reg[5][31]_0 [9]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][0] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[0]),
        .Q(\regs_reg[6][31]_0 [0]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][10] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[10]),
        .Q(\regs_reg[6][31]_0 [10]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][11] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[11]),
        .Q(\regs_reg[6][31]_0 [11]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][12] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[12]),
        .Q(\regs_reg[6][31]_0 [12]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][13] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[13]),
        .Q(\regs_reg[6][31]_0 [13]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][14] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[14]),
        .Q(\regs_reg[6][31]_0 [14]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][15] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[15]),
        .Q(\regs_reg[6][31]_0 [15]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][16] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[16]),
        .Q(\regs_reg[6][31]_0 [16]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][17] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[17]),
        .Q(\regs_reg[6][31]_0 [17]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][18] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[18]),
        .Q(\regs_reg[6][31]_0 [18]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][19] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[19]),
        .Q(\regs_reg[6][31]_0 [19]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][1] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[1]),
        .Q(\regs_reg[6][31]_0 [1]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][20] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[20]),
        .Q(\regs_reg[6][31]_0 [20]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][21] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[21]),
        .Q(\regs_reg[6][31]_0 [21]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][22] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[22]),
        .Q(\regs_reg[6][31]_0 [22]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][23] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[23]),
        .Q(\regs_reg[6][31]_0 [23]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][24] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[24]),
        .Q(\regs_reg[6][31]_0 [24]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][25] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[25]),
        .Q(\regs_reg[6][31]_0 [25]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][26] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[26]),
        .Q(\regs_reg[6][31]_0 [26]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][27] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[27]),
        .Q(\regs_reg[6][31]_0 [27]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][28] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[28]),
        .Q(\regs_reg[6][31]_0 [28]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][29] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[29]),
        .Q(\regs_reg[6][31]_0 [29]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][2] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[2]),
        .Q(\regs_reg[6][31]_0 [2]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][30] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[30]),
        .Q(\regs_reg[6][31]_0 [30]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][31] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[31]),
        .Q(\regs_reg[6][31]_0 [31]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][3] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[3]),
        .Q(\regs_reg[6][31]_0 [3]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][4] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[4]),
        .Q(\regs_reg[6][31]_0 [4]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][5] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[5]),
        .Q(\regs_reg[6][31]_0 [5]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][6] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[6]),
        .Q(\regs_reg[6][31]_0 [6]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][7] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[7]),
        .Q(\regs_reg[6][31]_0 [7]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][8] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[8]),
        .Q(\regs_reg[6][31]_0 [8]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[6][9] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[6][31]_1 ),
        .D(D[9]),
        .Q(\regs_reg[6][31]_0 [9]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][0] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[0]),
        .Q(\regs_reg[7][30]_0 [0]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][10] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[10]),
        .Q(\regs_reg[7][30]_0 [10]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][11] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[11]),
        .Q(\regs_reg[7][30]_0 [11]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][12] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[12]),
        .Q(\regs_reg[7]_8 [12]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][13] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[13]),
        .Q(\regs_reg[7][30]_0 [12]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][14] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[14]),
        .Q(\regs_reg[7][30]_0 [13]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][15] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[15]),
        .Q(\regs_reg[7][30]_0 [14]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][16] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[16]),
        .Q(\regs_reg[7][30]_0 [15]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][17] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[17]),
        .Q(\regs_reg[7]_8 [17]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][18] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[18]),
        .Q(\regs_reg[7][30]_0 [16]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][19] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[19]),
        .Q(\regs_reg[7][30]_0 [17]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][1] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[1]),
        .Q(\regs_reg[7][30]_0 [1]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][20] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[20]),
        .Q(\regs_reg[7][30]_0 [18]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][21] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[21]),
        .Q(\regs_reg[7][30]_0 [19]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][22] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[22]),
        .Q(\regs_reg[7]_8 [22]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][23] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[23]),
        .Q(\regs_reg[7][30]_0 [20]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][24] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[24]),
        .Q(\regs_reg[7][30]_0 [21]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][25] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[25]),
        .Q(\regs_reg[7][30]_0 [22]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][26] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[26]),
        .Q(\regs_reg[7]_8 [26]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][27] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[27]),
        .Q(\regs_reg[7][30]_0 [23]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][28] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[28]),
        .Q(\regs_reg[7][30]_0 [24]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][29] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[29]),
        .Q(\regs_reg[7][30]_0 [25]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][2] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[2]),
        .Q(\regs_reg[7][30]_0 [2]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][30] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[30]),
        .Q(\regs_reg[7][30]_0 [26]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][31] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[31]),
        .Q(\regs_reg[7]_8 [31]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][3] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[3]),
        .Q(\regs_reg[7][30]_0 [3]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][4] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[4]),
        .Q(\regs_reg[7][30]_0 [4]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][5] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[5]),
        .Q(\regs_reg[7][30]_0 [5]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][6] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[6]),
        .Q(\regs_reg[7][30]_0 [6]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][7] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[7]),
        .Q(\regs_reg[7][30]_0 [7]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][8] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[8]),
        .Q(\regs_reg[7][30]_0 [8]),
        .R(AR));
  FDRE #(
    .INIT(1'b0)) 
    \regs_reg[7][9] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(\regs_reg[7][31]_0 ),
        .D(D[9]),
        .Q(\regs_reg[7][30]_0 [9]),
        .R(AR));
endmodule

module student_top
   (virtual_seg_OBUF,
    \pc_reg[1] ,
    active,
    \pc_reg[31] ,
    cpu_rst_reg_0,
    D,
    last_wb_value,
    \regs_reg[31][31]_i_4 ,
    digit1__3,
    \last_wb_value_reg[1]_0 ,
    \last_wb_value_reg[2]_0 ,
    \last_wb_value_reg[3]_0 ,
    \rst_shift_reg[2] ,
    ADDRARDADDR,
    cpu_rst_reg_1,
    CLK_50M_IBUF_BUFG,
    DOADO,
    DOPADOP,
    virtual_key,
    virtual_sw,
    \status_buffer_reg[0][0] ,
    \virtual_seg_OBUF[16]_inst_i_2 ,
    \virtual_seg_OBUF[16]_inst_i_5 ,
    \virtual_seg_OBUF[16]_inst_i_3 ,
    \virtual_seg_OBUF[16]_inst_i_4 ,
    \virtual_seg_OBUF[26]_inst_i_2 ,
    \virtual_seg_OBUF[26]_inst_i_5 ,
    \virtual_seg_OBUF[26]_inst_i_3 ,
    \virtual_seg_OBUF[26]_inst_i_4 ,
    \virtual_seg_OBUF[36]_inst_i_3 ,
    \virtual_seg_OBUF[36]_inst_i_2 ,
    \virtual_seg_OBUF[36]_inst_i_4 ,
    \virtual_seg_OBUF[36]_inst_i_5 ,
    Q,
    lopt);
  output [26:0]virtual_seg_OBUF;
  output [0:0]\pc_reg[1] ;
  output active;
  output [28:0]\pc_reg[31] ;
  output cpu_rst_reg_0;
  output [6:0]D;
  output [26:0]last_wb_value;
  output \regs_reg[31][31]_i_4 ;
  output [0:0]digit1__3;
  output \last_wb_value_reg[1]_0 ;
  output \last_wb_value_reg[2]_0 ;
  output \last_wb_value_reg[3]_0 ;
  output \rst_shift_reg[2] ;
  output [9:0]ADDRARDADDR;
  input cpu_rst_reg_1;
  input CLK_50M_IBUF_BUFG;
  input [15:0]DOADO;
  input [0:0]DOPADOP;
  input [1:0]virtual_key;
  input [18:0]virtual_sw;
  input \status_buffer_reg[0][0] ;
  input \virtual_seg_OBUF[16]_inst_i_2 ;
  input \virtual_seg_OBUF[16]_inst_i_5 ;
  input \virtual_seg_OBUF[16]_inst_i_3 ;
  input \virtual_seg_OBUF[16]_inst_i_4 ;
  input \virtual_seg_OBUF[26]_inst_i_2 ;
  input \virtual_seg_OBUF[26]_inst_i_5 ;
  input \virtual_seg_OBUF[26]_inst_i_3 ;
  input \virtual_seg_OBUF[26]_inst_i_4 ;
  input \virtual_seg_OBUF[36]_inst_i_3 ;
  input \virtual_seg_OBUF[36]_inst_i_2 ;
  input \virtual_seg_OBUF[36]_inst_i_4 ;
  input \virtual_seg_OBUF[36]_inst_i_5 ;
  input [3:0]Q;
  output lopt;

  wire [9:0]ADDRARDADDR;
  wire CLK_50M_IBUF_BUFG;
  wire [6:0]D;
  wire [15:0]DOADO;
  wire [0:0]DOPADOP;
  wire [3:0]Q;
  wire active;
  wire cpu_rst_reg_0;
  wire cpu_rst_reg_1;
  wire cpu_rst_reg_lopt_replica_1;
  wire cpu_soc_n_46;
  wire cpu_soc_n_48;
  wire [2:0]debug_wb_reg;
  wire [31:0]debug_wb_value;
  wire [0:0]digit1__3;
  wire [4:0]last_wb_reg;
  wire [26:0]last_wb_value;
  wire [4:0]last_wb_value_15;
  wire \last_wb_value_reg[1]_0 ;
  wire \last_wb_value_reg[2]_0 ;
  wire \last_wb_value_reg[3]_0 ;
  wire [0:0]\pc_reg[1] ;
  wire [28:0]\pc_reg[31] ;
  wire \regs_reg[31][31]_i_4 ;
  wire \rst_shift_reg[2] ;
  wire [3:3]sel0;
  wire \status_buffer_reg[0][0] ;
  wire [1:0]virtual_key;
  wire [26:0]virtual_seg_OBUF;
  wire \virtual_seg_OBUF[16]_inst_i_2 ;
  wire \virtual_seg_OBUF[16]_inst_i_3 ;
  wire \virtual_seg_OBUF[16]_inst_i_4 ;
  wire \virtual_seg_OBUF[16]_inst_i_5 ;
  wire \virtual_seg_OBUF[26]_inst_i_2 ;
  wire \virtual_seg_OBUF[26]_inst_i_3 ;
  wire \virtual_seg_OBUF[26]_inst_i_4 ;
  wire \virtual_seg_OBUF[26]_inst_i_5 ;
  wire \virtual_seg_OBUF[36]_inst_i_2 ;
  wire \virtual_seg_OBUF[36]_inst_i_3 ;
  wire \virtual_seg_OBUF[36]_inst_i_4 ;
  wire \virtual_seg_OBUF[36]_inst_i_5 ;
  wire [18:0]virtual_sw;

  assign lopt = cpu_rst_reg_lopt_replica_1;
  LUT4 #(
    .INIT(16'h7FFF)) 
    \FSM_sequential_rx_state[1]_i_4 
       (.I0(Q[2]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(Q[3]),
        .O(\rst_shift_reg[2] ));
  FDRE #(
    .INIT(1'b1)) 
    cpu_rst_reg
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .D(cpu_rst_reg_1),
        .Q(virtual_seg_OBUF[10]),
        .R(1'b0));
  (* OPT_INSERTED_REPDRIVER *) 
  (* OPT_MODIFIED = "SWEEP" *) 
  FDRE #(
    .INIT(1'b1)) 
    cpu_rst_reg_lopt_replica
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .D(cpu_rst_reg_1),
        .Q(cpu_rst_reg_lopt_replica_1),
        .R(1'b0));
  miniRV_SoC cpu_soc
       (.ADDRARDADDR(ADDRARDADDR),
        .AR(virtual_seg_OBUF[10]),
        .CLK_50M_IBUF_BUFG(CLK_50M_IBUF_BUFG),
        .D(D),
        .DI({\pc_reg[31] [1:0],\pc_reg[1] }),
        .DOADO(DOADO),
        .DOPADOP(DOPADOP),
        .E(virtual_seg_OBUF[26]),
        .Q({last_wb_value[2],last_wb_value[0],last_wb_value_15}),
        .S(\pc_reg[31] [5:2]),
        .\count_reg[4] (cpu_soc_n_48),
        .cpu_rst_reg(cpu_rst_reg_0),
        .debug_wb_reg(debug_wb_reg),
        .fault_latched_reg(active),
        .fault_latched_reg_0(debug_wb_value),
        .\pc_reg[11] (\pc_reg[31] [8:6]),
        .\pc_reg[15] (\pc_reg[31] [12:9]),
        .\pc_reg[19] (\pc_reg[31] [16:13]),
        .\pc_reg[23] (\pc_reg[31] [20:17]),
        .\pc_reg[27] (\pc_reg[31] [24:21]),
        .\pc_reg[30] (\pc_reg[31] [27:25]),
        .\pc_reg[31] (\pc_reg[31] [28]),
        .\regs_reg[31][31]_i_4 (\regs_reg[31][31]_i_4 ),
        .\regs_reg[31][31]_i_4_0 (cpu_soc_n_46),
        .sel0(sel0),
        .\status_buffer_reg[14][4] (last_wb_reg),
        .virtual_key(virtual_key),
        .virtual_seg_OBUF({virtual_seg_OBUF[18],virtual_seg_OBUF[0]}),
        .\virtual_seg_OBUF[6]_inst_i_4 (virtual_seg_OBUF[1]),
        .virtual_sw(virtual_sw[6:0]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_reg_reg[0] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_reg[0]),
        .Q(last_wb_reg[0]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_reg_reg[1] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_reg[1]),
        .Q(last_wb_reg[1]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_reg_reg[2] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_reg[2]),
        .Q(last_wb_reg[2]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_reg_reg[3] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(cpu_soc_n_46),
        .Q(last_wb_reg[3]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_reg_reg[4] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(sel0),
        .Q(last_wb_reg[4]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[0] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[0]),
        .Q(last_wb_value_15[0]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[10] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[10]),
        .Q(last_wb_value[5]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[11] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[11]),
        .Q(last_wb_value[6]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[12] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[12]),
        .Q(last_wb_value[7]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[13] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[13]),
        .Q(last_wb_value[8]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[14] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[14]),
        .Q(last_wb_value[9]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[15] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[15]),
        .Q(last_wb_value[10]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[16] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[16]),
        .Q(last_wb_value[11]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[17] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[17]),
        .Q(last_wb_value[12]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[18] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[18]),
        .Q(last_wb_value[13]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[19] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[19]),
        .Q(last_wb_value[14]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[1] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[1]),
        .Q(last_wb_value_15[1]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[20] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[20]),
        .Q(last_wb_value[15]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[21] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[21]),
        .Q(last_wb_value[16]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[22] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[22]),
        .Q(last_wb_value[17]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[23] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[23]),
        .Q(last_wb_value[18]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[24] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[24]),
        .Q(last_wb_value[19]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[25] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[25]),
        .Q(last_wb_value[20]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[26] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[26]),
        .Q(last_wb_value[21]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[27] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[27]),
        .Q(last_wb_value[22]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[28] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[28]),
        .Q(last_wb_value[23]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[29] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[29]),
        .Q(last_wb_value[24]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[2] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[2]),
        .Q(last_wb_value_15[2]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[30] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[30]),
        .Q(last_wb_value[25]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[31] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[31]),
        .Q(last_wb_value[26]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[3] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[3]),
        .Q(last_wb_value_15[3]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[4] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[4]),
        .Q(last_wb_value_15[4]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[5] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[5]),
        .Q(last_wb_value[0]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[6] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[6]),
        .Q(last_wb_value[1]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[7] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[7]),
        .Q(last_wb_value[2]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[8] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[8]),
        .Q(last_wb_value[3]),
        .R(virtual_seg_OBUF[10]));
  FDRE #(
    .INIT(1'b0)) 
    \last_wb_value_reg[9] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(virtual_seg_OBUF[26]),
        .D(debug_wb_value[9]),
        .Q(last_wb_value[4]),
        .R(virtual_seg_OBUF[10]));
  display_seg seg_driver
       (.AR(virtual_seg_OBUF[10]),
        .CLK_50M_IBUF_BUFG(CLK_50M_IBUF_BUFG),
        .Q({last_wb_value[26:3],last_wb_value_15[3:0]}),
        .digit1__3(digit1__3),
        .\last_wb_value_reg[1] (\last_wb_value_reg[1]_0 ),
        .\last_wb_value_reg[2] (\last_wb_value_reg[2]_0 ),
        .\last_wb_value_reg[3] (\last_wb_value_reg[3]_0 ),
        .\status_buffer_reg[0][0] (cpu_soc_n_48),
        .\status_buffer_reg[0][0]_0 (\status_buffer_reg[0][0] ),
        .virtual_key(virtual_key),
        .virtual_seg_OBUF({virtual_seg_OBUF[25:19],virtual_seg_OBUF[17:11],virtual_seg_OBUF[9:1]}),
        .\virtual_seg_OBUF[16]_inst_i_2_0 (\virtual_seg_OBUF[16]_inst_i_2 ),
        .\virtual_seg_OBUF[16]_inst_i_3_0 (\virtual_seg_OBUF[16]_inst_i_3 ),
        .\virtual_seg_OBUF[16]_inst_i_4_0 (\virtual_seg_OBUF[16]_inst_i_4 ),
        .\virtual_seg_OBUF[16]_inst_i_5_0 (\virtual_seg_OBUF[16]_inst_i_5 ),
        .\virtual_seg_OBUF[26]_inst_i_2_0 (\virtual_seg_OBUF[26]_inst_i_2 ),
        .\virtual_seg_OBUF[26]_inst_i_3_0 (\virtual_seg_OBUF[26]_inst_i_3 ),
        .\virtual_seg_OBUF[26]_inst_i_4_0 (\virtual_seg_OBUF[26]_inst_i_4 ),
        .\virtual_seg_OBUF[26]_inst_i_5_0 (\virtual_seg_OBUF[26]_inst_i_5 ),
        .\virtual_seg_OBUF[36]_inst_i_2_0 (\virtual_seg_OBUF[36]_inst_i_2 ),
        .\virtual_seg_OBUF[36]_inst_i_3_0 (\virtual_seg_OBUF[36]_inst_i_3 ),
        .\virtual_seg_OBUF[36]_inst_i_4_0 (\virtual_seg_OBUF[36]_inst_i_4 ),
        .\virtual_seg_OBUF[36]_inst_i_5_0 ({\pc_reg[31] [28:25],\pc_reg[31] [20:17],\pc_reg[31] [12:9]}),
        .\virtual_seg_OBUF[36]_inst_i_5_1 (\virtual_seg_OBUF[36]_inst_i_5 ),
        .\virtual_seg_OBUF[6]_inst_i_5 (last_wb_reg[3:0]),
        .virtual_sw({virtual_sw[18:7],virtual_sw[4],virtual_sw[0]}));
endmodule

(* CLK_FREQ_HZ = "50000000" *) (* ECO_CHECKSUM = "ba25fe35" *) (* POWER_OPT_BRAM_CDC = "0" *) 
(* POWER_OPT_BRAM_SR_ADDR = "0" *) (* POWER_OPT_LOOPED_NET_PERCENTAGE = "0" *) (* WORKING_LED_CNT_MAX = "49999999" *) 
(* NotValidForBitStream *)
(* \DesignAttr:ENABLE_NOC_NETLIST_VIEW  *) 
(* \DesignAttr:ENABLE_AIE_NETLIST_VIEW  *) 
module top
   (CLK_50M,
    UART_RX,
    UART_TX,
    working_led,
    virtual_led,
    virtual_seg);
  input CLK_50M;
  input UART_RX;
  output UART_TX;
  output working_led;
  output [31:0]virtual_led;
  output [39:0]virtual_seg;

  wire CLK_50M;
  wire CLK_50M_IBUF;
  wire CLK_50M_IBUF_BUFG;
  wire UART_RX;
  wire UART_RX_IBUF;
  wire UART_TX;
  wire UART_TX_OBUF;
  wire \cpu_soc/Core_cpu/active ;
  wire [31:2]\cpu_soc/Core_cpu/u_pc/pc_reg ;
  wire [1:0]current_state;
  wire [25:1]data0;
  wire [1:1]debug_wb_pc;
  wire [31:5]last_wb_value;
  wire lopt;
  wire [7:0]p_0_in__1;
  wire read_data00;
  wire \regs_reg[31][31]_i_4_n_0 ;
  wire \regs_reg[31][31]_i_4_n_1 ;
  wire \regs_reg[31][31]_i_4_n_10 ;
  wire \regs_reg[31][31]_i_4_n_11 ;
  wire \regs_reg[31][31]_i_4_n_12 ;
  wire \regs_reg[31][31]_i_4_n_13 ;
  wire \regs_reg[31][31]_i_4_n_14 ;
  wire \regs_reg[31][31]_i_4_n_15 ;
  wire \regs_reg[31][31]_i_4_n_2 ;
  wire \regs_reg[31][31]_i_4_n_3 ;
  wire \regs_reg[31][31]_i_4_n_4 ;
  wire \regs_reg[31][31]_i_4_n_5 ;
  wire \regs_reg[31][31]_i_4_n_6 ;
  wire \regs_reg[31][31]_i_4_n_7 ;
  wire \regs_reg[31][31]_i_4_n_8 ;
  wire \regs_reg[31][31]_i_4_n_9 ;
  wire [7:0]rst_shift_reg;
  wire rx_ready;
  wire [0:0]\seg_driver/digit1__3 ;
  wire student_top_inst_n_100;
  wire student_top_inst_n_101;
  wire student_top_inst_n_102;
  wire student_top_inst_n_103;
  wire student_top_inst_n_104;
  wire student_top_inst_n_105;
  wire student_top_inst_n_106;
  wire student_top_inst_n_107;
  wire student_top_inst_n_108;
  wire student_top_inst_n_58;
  wire student_top_inst_n_93;
  wire student_top_inst_n_95;
  wire student_top_inst_n_96;
  wire student_top_inst_n_97;
  wire student_top_inst_n_98;
  wire student_top_inst_n_99;
  wire twin_controller_inst_n_2;
  wire twin_controller_inst_n_39;
  wire twin_controller_inst_n_72;
  wire twin_controller_inst_n_73;
  wire twin_controller_inst_n_74;
  wire twin_controller_inst_n_75;
  wire twin_controller_inst_n_76;
  wire twin_controller_inst_n_77;
  wire twin_controller_inst_n_78;
  wire twin_controller_inst_n_79;
  wire twin_controller_inst_n_80;
  wire twin_controller_inst_n_81;
  wire twin_controller_inst_n_82;
  wire twin_controller_inst_n_83;
  wire twin_controller_inst_n_84;
  wire twin_controller_inst_n_85;
  wire tx_busy;
  wire [7:0]tx_data;
  wire tx_start;
  wire uart_inst_n_10;
  wire uart_inst_n_11;
  wire uart_inst_n_12;
  wire uart_inst_n_13;
  wire uart_inst_n_14;
  wire uart_inst_n_15;
  wire uart_inst_n_16;
  wire uart_inst_n_17;
  wire uart_inst_n_18;
  wire uart_inst_n_19;
  wire uart_inst_n_20;
  wire uart_inst_n_21;
  wire uart_inst_n_22;
  wire uart_inst_n_23;
  wire uart_inst_n_24;
  wire uart_inst_n_25;
  wire uart_inst_n_26;
  wire uart_inst_n_27;
  wire uart_inst_n_28;
  wire uart_inst_n_29;
  wire uart_inst_n_3;
  wire uart_inst_n_30;
  wire uart_inst_n_31;
  wire uart_inst_n_32;
  wire uart_inst_n_33;
  wire uart_inst_n_34;
  wire uart_inst_n_35;
  wire uart_inst_n_36;
  wire uart_inst_n_37;
  wire uart_inst_n_38;
  wire uart_inst_n_39;
  wire uart_inst_n_4;
  wire uart_inst_n_5;
  wire uart_inst_n_6;
  wire uart_inst_n_7;
  wire uart_inst_n_8;
  wire uart_inst_n_9;
  wire [2:0]virtual_key;
  wire [31:0]virtual_led;
  wire [31:0]virtual_led_OBUF;
  wire [39:0]virtual_seg;
  wire [37:0]virtual_seg_OBUF;
  wire [31:0]virtual_sw;
  wire working_led;
  wire working_led_OBUF;
  wire [25:0]working_led_cnt;
  wire \working_led_cnt[25]_i_2_n_0 ;
  wire \working_led_cnt[25]_i_4_n_0 ;
  wire \working_led_cnt[25]_i_5_n_0 ;
  wire \working_led_cnt[25]_i_6_n_0 ;
  wire \working_led_cnt[25]_i_7_n_0 ;
  wire \working_led_cnt[25]_i_8_n_0 ;
  wire \working_led_cnt_reg[12]_i_2_n_0 ;
  wire \working_led_cnt_reg[16]_i_2_n_0 ;
  wire \working_led_cnt_reg[20]_i_2_n_0 ;
  wire \working_led_cnt_reg[24]_i_2_n_0 ;
  wire \working_led_cnt_reg[4]_i_2_n_0 ;
  wire \working_led_cnt_reg[8]_i_2_n_0 ;
  wire \working_led_cnt_reg_n_0_[0] ;
  wire \working_led_cnt_reg_n_0_[10] ;
  wire \working_led_cnt_reg_n_0_[11] ;
  wire \working_led_cnt_reg_n_0_[12] ;
  wire \working_led_cnt_reg_n_0_[13] ;
  wire \working_led_cnt_reg_n_0_[14] ;
  wire \working_led_cnt_reg_n_0_[15] ;
  wire \working_led_cnt_reg_n_0_[16] ;
  wire \working_led_cnt_reg_n_0_[17] ;
  wire \working_led_cnt_reg_n_0_[18] ;
  wire \working_led_cnt_reg_n_0_[19] ;
  wire \working_led_cnt_reg_n_0_[1] ;
  wire \working_led_cnt_reg_n_0_[20] ;
  wire \working_led_cnt_reg_n_0_[21] ;
  wire \working_led_cnt_reg_n_0_[22] ;
  wire \working_led_cnt_reg_n_0_[23] ;
  wire \working_led_cnt_reg_n_0_[24] ;
  wire \working_led_cnt_reg_n_0_[25] ;
  wire \working_led_cnt_reg_n_0_[2] ;
  wire \working_led_cnt_reg_n_0_[3] ;
  wire \working_led_cnt_reg_n_0_[4] ;
  wire \working_led_cnt_reg_n_0_[5] ;
  wire \working_led_cnt_reg_n_0_[6] ;
  wire \working_led_cnt_reg_n_0_[7] ;
  wire \working_led_cnt_reg_n_0_[8] ;
  wire \working_led_cnt_reg_n_0_[9] ;
  wire working_led_r_i_1_n_0;
  wire [15:0]\NLW_regs_reg[31][31]_i_4_DOBDO_UNCONNECTED ;
  wire [1:1]\NLW_regs_reg[31][31]_i_4_DOPADOP_UNCONNECTED ;
  wire [1:0]\NLW_regs_reg[31][31]_i_4_DOPBDOP_UNCONNECTED ;
  wire [2:0]\NLW_working_led_cnt_reg[12]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_working_led_cnt_reg[16]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_working_led_cnt_reg[20]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_working_led_cnt_reg[24]_i_2_CO_UNCONNECTED ;
  wire [3:0]\NLW_working_led_cnt_reg[25]_i_3_CO_UNCONNECTED ;
  wire [3:1]\NLW_working_led_cnt_reg[25]_i_3_O_UNCONNECTED ;
  wire [2:0]\NLW_working_led_cnt_reg[4]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_working_led_cnt_reg[8]_i_2_CO_UNCONNECTED ;

  BUFG CLK_50M_IBUF_BUFG_inst
       (.I(CLK_50M_IBUF),
        .O(CLK_50M_IBUF_BUFG));
  IBUF CLK_50M_IBUF_inst
       (.I(CLK_50M),
        .O(CLK_50M_IBUF));
  IBUF UART_RX_IBUF_inst
       (.I(UART_RX),
        .O(UART_RX_IBUF));
  OBUF UART_TX_OBUF_inst
       (.I(UART_TX_OBUF),
        .O(UART_TX));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p1_d16" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "17408" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "16" *) 
  RAMB18E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h000000000000000000000000000D24773C0D3105276727D7A447243741210111),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(18'h00000),
    .INIT_B(18'h00000),
    .INIT_FILE("NONE"),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("PERFORMANCE"),
    .READ_WIDTH_A(18),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(18'h00000),
    .SRVAL_B(18'h00000),
    .WRITE_MODE_A("WRITE_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(18),
    .WRITE_WIDTH_B(0)) 
    \regs_reg[31][31]_i_4 
       (.ADDRARDADDR({student_top_inst_n_99,student_top_inst_n_100,student_top_inst_n_101,student_top_inst_n_102,student_top_inst_n_103,student_top_inst_n_104,student_top_inst_n_105,student_top_inst_n_106,student_top_inst_n_107,student_top_inst_n_108,1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CLKARDCLK(CLK_50M_IBUF_BUFG),
        .CLKBWRCLK(1'b0),
        .DIADI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP({1'b0,1'b1}),
        .DIPBDIP({1'b1,1'b1}),
        .DOADO({\regs_reg[31][31]_i_4_n_0 ,\regs_reg[31][31]_i_4_n_1 ,\regs_reg[31][31]_i_4_n_2 ,\regs_reg[31][31]_i_4_n_3 ,\regs_reg[31][31]_i_4_n_4 ,\regs_reg[31][31]_i_4_n_5 ,\regs_reg[31][31]_i_4_n_6 ,\regs_reg[31][31]_i_4_n_7 ,\regs_reg[31][31]_i_4_n_8 ,\regs_reg[31][31]_i_4_n_9 ,\regs_reg[31][31]_i_4_n_10 ,\regs_reg[31][31]_i_4_n_11 ,\regs_reg[31][31]_i_4_n_12 ,\regs_reg[31][31]_i_4_n_13 ,\regs_reg[31][31]_i_4_n_14 ,\regs_reg[31][31]_i_4_n_15 }),
        .DOBDO(\NLW_regs_reg[31][31]_i_4_DOBDO_UNCONNECTED [15:0]),
        .DOPADOP({\NLW_regs_reg[31][31]_i_4_DOPADOP_UNCONNECTED [1],read_data00}),
        .DOPBDOP(\NLW_regs_reg[31][31]_i_4_DOPBDOP_UNCONNECTED [1:0]),
        .ENARDEN(student_top_inst_n_58),
        .ENBWREN(1'b0),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .WEA({1'b0,1'b0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0}));
  LUT1 #(
    .INIT(2'h1)) 
    \rst_shift[0]_i_1 
       (.I0(rst_shift_reg[0]),
        .O(p_0_in__1[0]));
  (* SOFT_HLUTNM = "soft_lutpair99" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rst_shift[1]_i_1 
       (.I0(rst_shift_reg[0]),
        .I1(rst_shift_reg[1]),
        .O(p_0_in__1[1]));
  (* SOFT_HLUTNM = "soft_lutpair99" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \rst_shift[2]_i_1 
       (.I0(rst_shift_reg[1]),
        .I1(rst_shift_reg[0]),
        .I2(rst_shift_reg[2]),
        .O(p_0_in__1[2]));
  (* SOFT_HLUTNM = "soft_lutpair98" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \rst_shift[3]_i_1 
       (.I0(rst_shift_reg[2]),
        .I1(rst_shift_reg[0]),
        .I2(rst_shift_reg[1]),
        .I3(rst_shift_reg[3]),
        .O(p_0_in__1[3]));
  (* SOFT_HLUTNM = "soft_lutpair98" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \rst_shift[4]_i_1 
       (.I0(rst_shift_reg[3]),
        .I1(rst_shift_reg[1]),
        .I2(rst_shift_reg[0]),
        .I3(rst_shift_reg[2]),
        .I4(rst_shift_reg[4]),
        .O(p_0_in__1[4]));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \rst_shift[5]_i_1 
       (.I0(rst_shift_reg[2]),
        .I1(rst_shift_reg[0]),
        .I2(rst_shift_reg[1]),
        .I3(rst_shift_reg[3]),
        .I4(rst_shift_reg[4]),
        .I5(rst_shift_reg[5]),
        .O(p_0_in__1[5]));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT4 #(
    .INIT(16'hDF20)) 
    \rst_shift[6]_i_1 
       (.I0(rst_shift_reg[4]),
        .I1(student_top_inst_n_98),
        .I2(rst_shift_reg[5]),
        .I3(rst_shift_reg[6]),
        .O(p_0_in__1[6]));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT5 #(
    .INIT(32'hF7FF0800)) 
    \rst_shift[7]_i_1 
       (.I0(rst_shift_reg[6]),
        .I1(rst_shift_reg[5]),
        .I2(student_top_inst_n_98),
        .I3(rst_shift_reg[4]),
        .I4(rst_shift_reg[7]),
        .O(p_0_in__1[7]));
  FDRE #(
    .INIT(1'b0)) 
    \rst_shift_reg[0] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(twin_controller_inst_n_2),
        .D(p_0_in__1[0]),
        .Q(rst_shift_reg[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rst_shift_reg[1] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(twin_controller_inst_n_2),
        .D(p_0_in__1[1]),
        .Q(rst_shift_reg[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rst_shift_reg[2] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(twin_controller_inst_n_2),
        .D(p_0_in__1[2]),
        .Q(rst_shift_reg[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rst_shift_reg[3] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(twin_controller_inst_n_2),
        .D(p_0_in__1[3]),
        .Q(rst_shift_reg[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rst_shift_reg[4] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(twin_controller_inst_n_2),
        .D(p_0_in__1[4]),
        .Q(rst_shift_reg[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rst_shift_reg[5] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(twin_controller_inst_n_2),
        .D(p_0_in__1[5]),
        .Q(rst_shift_reg[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rst_shift_reg[6] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(twin_controller_inst_n_2),
        .D(p_0_in__1[6]),
        .Q(rst_shift_reg[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rst_shift_reg[7] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(twin_controller_inst_n_2),
        .D(p_0_in__1[7]),
        .Q(rst_shift_reg[7]),
        .R(1'b0));
  student_top student_top_inst
       (.ADDRARDADDR({student_top_inst_n_99,student_top_inst_n_100,student_top_inst_n_101,student_top_inst_n_102,student_top_inst_n_103,student_top_inst_n_104,student_top_inst_n_105,student_top_inst_n_106,student_top_inst_n_107,student_top_inst_n_108}),
        .CLK_50M_IBUF_BUFG(CLK_50M_IBUF_BUFG),
        .D({virtual_led_OBUF[7],virtual_led_OBUF[5:0]}),
        .DOADO({\regs_reg[31][31]_i_4_n_0 ,\regs_reg[31][31]_i_4_n_1 ,\regs_reg[31][31]_i_4_n_2 ,\regs_reg[31][31]_i_4_n_3 ,\regs_reg[31][31]_i_4_n_4 ,\regs_reg[31][31]_i_4_n_5 ,\regs_reg[31][31]_i_4_n_6 ,\regs_reg[31][31]_i_4_n_7 ,\regs_reg[31][31]_i_4_n_8 ,\regs_reg[31][31]_i_4_n_9 ,\regs_reg[31][31]_i_4_n_10 ,\regs_reg[31][31]_i_4_n_11 ,\regs_reg[31][31]_i_4_n_12 ,\regs_reg[31][31]_i_4_n_13 ,\regs_reg[31][31]_i_4_n_14 ,\regs_reg[31][31]_i_4_n_15 }),
        .DOPADOP(read_data00),
        .Q(rst_shift_reg[3:0]),
        .active(\cpu_soc/Core_cpu/active ),
        .cpu_rst_reg_0(student_top_inst_n_58),
        .cpu_rst_reg_1(twin_controller_inst_n_85),
        .digit1__3(\seg_driver/digit1__3 ),
        .last_wb_value(last_wb_value),
        .\last_wb_value_reg[1]_0 (student_top_inst_n_95),
        .\last_wb_value_reg[2]_0 (student_top_inst_n_96),
        .\last_wb_value_reg[3]_0 (student_top_inst_n_97),
        .lopt(lopt),
        .\pc_reg[1] (debug_wb_pc),
        .\pc_reg[31] ({\cpu_soc/Core_cpu/u_pc/pc_reg [31:5],\cpu_soc/Core_cpu/u_pc/pc_reg [3:2]}),
        .\regs_reg[31][31]_i_4 (student_top_inst_n_93),
        .\rst_shift_reg[2] (student_top_inst_n_98),
        .\status_buffer_reg[0][0] (twin_controller_inst_n_84),
        .virtual_key(virtual_key[2:1]),
        .virtual_seg_OBUF({virtual_seg_OBUF[37:30],virtual_seg_OBUF[27:20],virtual_seg_OBUF[17:7]}),
        .\virtual_seg_OBUF[16]_inst_i_2 (twin_controller_inst_n_72),
        .\virtual_seg_OBUF[16]_inst_i_3 (twin_controller_inst_n_74),
        .\virtual_seg_OBUF[16]_inst_i_4 (twin_controller_inst_n_75),
        .\virtual_seg_OBUF[16]_inst_i_5 (twin_controller_inst_n_73),
        .\virtual_seg_OBUF[26]_inst_i_2 (twin_controller_inst_n_76),
        .\virtual_seg_OBUF[26]_inst_i_3 (twin_controller_inst_n_78),
        .\virtual_seg_OBUF[26]_inst_i_4 (twin_controller_inst_n_79),
        .\virtual_seg_OBUF[26]_inst_i_5 (twin_controller_inst_n_77),
        .\virtual_seg_OBUF[36]_inst_i_2 (twin_controller_inst_n_81),
        .\virtual_seg_OBUF[36]_inst_i_3 (twin_controller_inst_n_80),
        .\virtual_seg_OBUF[36]_inst_i_4 (twin_controller_inst_n_82),
        .\virtual_seg_OBUF[36]_inst_i_5 (twin_controller_inst_n_83),
        .virtual_sw({virtual_sw[27:24],virtual_sw[19:16],virtual_sw[11:7],virtual_sw[5:0]}));
  twin_controller twin_controller_inst
       (.CLK(CLK_50M_IBUF_BUFG),
        .D(virtual_seg_OBUF[6:0]),
        .E(uart_inst_n_39),
        .\FSM_sequential_current_state_reg[0]_0 (uart_inst_n_3),
        .\FSM_sequential_current_state_reg[1]_0 (student_top_inst_n_98),
        .Q(rst_shift_reg[7:4]),
        .active(\cpu_soc/Core_cpu/active ),
        .current_state(current_state),
        .\key_reg[0]_0 (twin_controller_inst_n_85),
        .\key_reg[0]_1 (uart_inst_n_6),
        .\key_reg[1]_0 (twin_controller_inst_n_84),
        .\key_reg[1]_1 (uart_inst_n_5),
        .\key_reg[2]_0 (uart_inst_n_4),
        .last_wb_value(last_wb_value),
        .\rst_shift_reg[5] (twin_controller_inst_n_2),
        .rx_ready(rx_ready),
        .rx_ready_reg(twin_controller_inst_n_39),
        .\status_buffer_reg[0][0]_0 (\seg_driver/digit1__3 ),
        .\status_buffer_reg[0][6]_0 (student_top_inst_n_95),
        .\status_buffer_reg[0][6]_1 (student_top_inst_n_96),
        .\status_buffer_reg[0][6]_2 (student_top_inst_n_97),
        .\status_buffer_reg[14][6]_0 (student_top_inst_n_93),
        .\status_buffer_reg[14][7]_0 ({virtual_led_OBUF[7],virtual_led_OBUF[5:0]}),
        .\status_buffer_reg[17][7]_0 ({\cpu_soc/Core_cpu/u_pc/pc_reg [31:5],\cpu_soc/Core_cpu/u_pc/pc_reg [3:2]}),
        .\sw_reg[0]_0 (uart_inst_n_38),
        .\sw_reg[10]_0 (uart_inst_n_28),
        .\sw_reg[11]_0 (uart_inst_n_27),
        .\sw_reg[12]_0 (twin_controller_inst_n_72),
        .\sw_reg[12]_1 (uart_inst_n_26),
        .\sw_reg[13]_0 (twin_controller_inst_n_75),
        .\sw_reg[13]_1 (uart_inst_n_25),
        .\sw_reg[14]_0 (twin_controller_inst_n_74),
        .\sw_reg[14]_1 (uart_inst_n_24),
        .\sw_reg[15]_0 (twin_controller_inst_n_73),
        .\sw_reg[15]_1 (uart_inst_n_23),
        .\sw_reg[16]_0 (uart_inst_n_22),
        .\sw_reg[17]_0 (uart_inst_n_21),
        .\sw_reg[18]_0 (uart_inst_n_20),
        .\sw_reg[19]_0 (uart_inst_n_19),
        .\sw_reg[1]_0 (uart_inst_n_37),
        .\sw_reg[20]_0 (twin_controller_inst_n_76),
        .\sw_reg[20]_1 (uart_inst_n_18),
        .\sw_reg[21]_0 (twin_controller_inst_n_79),
        .\sw_reg[21]_1 (uart_inst_n_17),
        .\sw_reg[22]_0 (twin_controller_inst_n_78),
        .\sw_reg[22]_1 (uart_inst_n_16),
        .\sw_reg[23]_0 (twin_controller_inst_n_77),
        .\sw_reg[23]_1 (uart_inst_n_15),
        .\sw_reg[24]_0 (uart_inst_n_14),
        .\sw_reg[25]_0 (uart_inst_n_13),
        .\sw_reg[26]_0 (uart_inst_n_12),
        .\sw_reg[27]_0 (uart_inst_n_11),
        .\sw_reg[28]_0 (twin_controller_inst_n_81),
        .\sw_reg[28]_1 (uart_inst_n_10),
        .\sw_reg[29]_0 (twin_controller_inst_n_82),
        .\sw_reg[29]_1 (uart_inst_n_9),
        .\sw_reg[2]_0 (uart_inst_n_36),
        .\sw_reg[30]_0 (twin_controller_inst_n_80),
        .\sw_reg[30]_1 (uart_inst_n_8),
        .\sw_reg[31]_0 (twin_controller_inst_n_83),
        .\sw_reg[31]_1 (uart_inst_n_7),
        .\sw_reg[3]_0 (uart_inst_n_35),
        .\sw_reg[4]_0 (uart_inst_n_34),
        .\sw_reg[5]_0 (uart_inst_n_33),
        .\sw_reg[6]_0 (uart_inst_n_32),
        .\sw_reg[7]_0 (uart_inst_n_31),
        .\sw_reg[8]_0 (uart_inst_n_30),
        .\sw_reg[9]_0 (uart_inst_n_29),
        .tx_busy(tx_busy),
        .\tx_data_reg[7]_0 (tx_data),
        .tx_start(tx_start),
        .virtual_key(virtual_key),
        .virtual_led_OBUF({virtual_led_OBUF[31:8],virtual_led_OBUF[6]}),
        .virtual_seg_OBUF({virtual_seg_OBUF[37:30],virtual_seg_OBUF[27:20],virtual_seg_OBUF[17:7]}),
        .\virtual_seg_OBUF[6]_inst_i_3_0 (debug_wb_pc),
        .virtual_sw(virtual_sw));
  uart uart_inst
       (.CLK(CLK_50M_IBUF_BUFG),
        .E(uart_inst_n_39),
        .\FSM_sequential_current_state_reg[0] (twin_controller_inst_n_39),
        .FSM_sequential_tx_state_reg_0(twin_controller_inst_n_2),
        .UART_RX_IBUF(UART_RX_IBUF),
        .UART_TX_OBUF(UART_TX_OBUF),
        .current_state(current_state),
        .\rx_data_reg[6]_0 (uart_inst_n_3),
        .\rx_data_reg[7]_0 (uart_inst_n_4),
        .\rx_data_reg[7]_1 (uart_inst_n_5),
        .\rx_data_reg[7]_10 (uart_inst_n_14),
        .\rx_data_reg[7]_11 (uart_inst_n_15),
        .\rx_data_reg[7]_12 (uart_inst_n_16),
        .\rx_data_reg[7]_13 (uart_inst_n_17),
        .\rx_data_reg[7]_14 (uart_inst_n_18),
        .\rx_data_reg[7]_15 (uart_inst_n_19),
        .\rx_data_reg[7]_16 (uart_inst_n_20),
        .\rx_data_reg[7]_17 (uart_inst_n_21),
        .\rx_data_reg[7]_18 (uart_inst_n_22),
        .\rx_data_reg[7]_19 (uart_inst_n_23),
        .\rx_data_reg[7]_2 (uart_inst_n_6),
        .\rx_data_reg[7]_20 (uart_inst_n_24),
        .\rx_data_reg[7]_21 (uart_inst_n_25),
        .\rx_data_reg[7]_22 (uart_inst_n_26),
        .\rx_data_reg[7]_23 (uart_inst_n_27),
        .\rx_data_reg[7]_24 (uart_inst_n_28),
        .\rx_data_reg[7]_25 (uart_inst_n_29),
        .\rx_data_reg[7]_26 (uart_inst_n_30),
        .\rx_data_reg[7]_27 (uart_inst_n_31),
        .\rx_data_reg[7]_28 (uart_inst_n_32),
        .\rx_data_reg[7]_29 (uart_inst_n_33),
        .\rx_data_reg[7]_3 (uart_inst_n_7),
        .\rx_data_reg[7]_30 (uart_inst_n_34),
        .\rx_data_reg[7]_31 (uart_inst_n_35),
        .\rx_data_reg[7]_32 (uart_inst_n_36),
        .\rx_data_reg[7]_33 (uart_inst_n_37),
        .\rx_data_reg[7]_34 (uart_inst_n_38),
        .\rx_data_reg[7]_4 (uart_inst_n_8),
        .\rx_data_reg[7]_5 (uart_inst_n_9),
        .\rx_data_reg[7]_6 (uart_inst_n_10),
        .\rx_data_reg[7]_7 (uart_inst_n_11),
        .\rx_data_reg[7]_8 (uart_inst_n_12),
        .\rx_data_reg[7]_9 (uart_inst_n_13),
        .rx_ready(rx_ready),
        .tx_busy(tx_busy),
        .\tx_shift_reg[8]_0 (tx_data),
        .tx_start(tx_start),
        .virtual_key(virtual_key),
        .virtual_sw(virtual_sw));
  OBUF \virtual_led_OBUF[0]_inst 
       (.I(virtual_led_OBUF[0]),
        .O(virtual_led[0]));
  OBUF \virtual_led_OBUF[10]_inst 
       (.I(virtual_led_OBUF[10]),
        .O(virtual_led[10]));
  OBUF \virtual_led_OBUF[11]_inst 
       (.I(virtual_led_OBUF[11]),
        .O(virtual_led[11]));
  OBUF \virtual_led_OBUF[12]_inst 
       (.I(virtual_led_OBUF[12]),
        .O(virtual_led[12]));
  OBUF \virtual_led_OBUF[13]_inst 
       (.I(virtual_led_OBUF[13]),
        .O(virtual_led[13]));
  OBUF \virtual_led_OBUF[14]_inst 
       (.I(virtual_led_OBUF[14]),
        .O(virtual_led[14]));
  OBUF \virtual_led_OBUF[15]_inst 
       (.I(virtual_led_OBUF[15]),
        .O(virtual_led[15]));
  OBUF \virtual_led_OBUF[16]_inst 
       (.I(virtual_led_OBUF[16]),
        .O(virtual_led[16]));
  OBUF \virtual_led_OBUF[17]_inst 
       (.I(virtual_led_OBUF[17]),
        .O(virtual_led[17]));
  OBUF \virtual_led_OBUF[18]_inst 
       (.I(virtual_led_OBUF[18]),
        .O(virtual_led[18]));
  OBUF \virtual_led_OBUF[19]_inst 
       (.I(virtual_led_OBUF[19]),
        .O(virtual_led[19]));
  OBUF \virtual_led_OBUF[1]_inst 
       (.I(virtual_led_OBUF[1]),
        .O(virtual_led[1]));
  OBUF \virtual_led_OBUF[20]_inst 
       (.I(virtual_led_OBUF[20]),
        .O(virtual_led[20]));
  OBUF \virtual_led_OBUF[21]_inst 
       (.I(virtual_led_OBUF[21]),
        .O(virtual_led[21]));
  OBUF \virtual_led_OBUF[22]_inst 
       (.I(virtual_led_OBUF[22]),
        .O(virtual_led[22]));
  OBUF \virtual_led_OBUF[23]_inst 
       (.I(virtual_led_OBUF[23]),
        .O(virtual_led[23]));
  OBUF \virtual_led_OBUF[24]_inst 
       (.I(virtual_led_OBUF[24]),
        .O(virtual_led[24]));
  OBUF \virtual_led_OBUF[25]_inst 
       (.I(virtual_led_OBUF[25]),
        .O(virtual_led[25]));
  OBUF \virtual_led_OBUF[26]_inst 
       (.I(virtual_led_OBUF[26]),
        .O(virtual_led[26]));
  OBUF \virtual_led_OBUF[27]_inst 
       (.I(virtual_led_OBUF[27]),
        .O(virtual_led[27]));
  OBUF \virtual_led_OBUF[28]_inst 
       (.I(virtual_led_OBUF[28]),
        .O(virtual_led[28]));
  OBUF \virtual_led_OBUF[29]_inst 
       (.I(virtual_led_OBUF[29]),
        .O(virtual_led[29]));
  OBUF \virtual_led_OBUF[2]_inst 
       (.I(virtual_led_OBUF[2]),
        .O(virtual_led[2]));
  OBUF \virtual_led_OBUF[30]_inst 
       (.I(virtual_led_OBUF[30]),
        .O(virtual_led[30]));
  OBUF \virtual_led_OBUF[31]_inst 
       (.I(virtual_led_OBUF[31]),
        .O(virtual_led[31]));
  OBUF \virtual_led_OBUF[3]_inst 
       (.I(virtual_led_OBUF[3]),
        .O(virtual_led[3]));
  OBUF \virtual_led_OBUF[4]_inst 
       (.I(virtual_led_OBUF[4]),
        .O(virtual_led[4]));
  OBUF \virtual_led_OBUF[5]_inst 
       (.I(virtual_led_OBUF[5]),
        .O(virtual_led[5]));
  OBUF \virtual_led_OBUF[6]_inst 
       (.I(virtual_led_OBUF[6]),
        .O(virtual_led[6]));
  OBUF \virtual_led_OBUF[7]_inst 
       (.I(virtual_led_OBUF[7]),
        .O(virtual_led[7]));
  OBUF \virtual_led_OBUF[8]_inst 
       (.I(virtual_led_OBUF[8]),
        .O(virtual_led[8]));
  OBUF \virtual_led_OBUF[9]_inst 
       (.I(virtual_led_OBUF[9]),
        .O(virtual_led[9]));
  OBUF \virtual_seg_OBUF[0]_inst 
       (.I(virtual_seg_OBUF[0]),
        .O(virtual_seg[0]));
  OBUF \virtual_seg_OBUF[10]_inst 
       (.I(virtual_seg_OBUF[10]),
        .O(virtual_seg[10]));
  OBUF \virtual_seg_OBUF[11]_inst 
       (.I(virtual_seg_OBUF[11]),
        .O(virtual_seg[11]));
  OBUF \virtual_seg_OBUF[12]_inst 
       (.I(virtual_seg_OBUF[12]),
        .O(virtual_seg[12]));
  OBUF \virtual_seg_OBUF[13]_inst 
       (.I(virtual_seg_OBUF[13]),
        .O(virtual_seg[13]));
  OBUF \virtual_seg_OBUF[14]_inst 
       (.I(virtual_seg_OBUF[14]),
        .O(virtual_seg[14]));
  OBUF \virtual_seg_OBUF[15]_inst 
       (.I(virtual_seg_OBUF[15]),
        .O(virtual_seg[15]));
  OBUF \virtual_seg_OBUF[16]_inst 
       (.I(virtual_seg_OBUF[16]),
        .O(virtual_seg[16]));
  (* OPT_MODIFIED = "SWEEP" *) 
  OBUF \virtual_seg_OBUF[17]_inst 
       (.I(lopt),
        .O(virtual_seg[17]));
  OBUF \virtual_seg_OBUF[18]_inst 
       (.I(virtual_seg_OBUF[8]),
        .O(virtual_seg[18]));
  OBUF \virtual_seg_OBUF[19]_inst 
       (.I(virtual_seg_OBUF[9]),
        .O(virtual_seg[19]));
  OBUF \virtual_seg_OBUF[1]_inst 
       (.I(virtual_seg_OBUF[1]),
        .O(virtual_seg[1]));
  OBUF \virtual_seg_OBUF[20]_inst 
       (.I(virtual_seg_OBUF[20]),
        .O(virtual_seg[20]));
  OBUF \virtual_seg_OBUF[21]_inst 
       (.I(virtual_seg_OBUF[21]),
        .O(virtual_seg[21]));
  OBUF \virtual_seg_OBUF[22]_inst 
       (.I(virtual_seg_OBUF[22]),
        .O(virtual_seg[22]));
  OBUF \virtual_seg_OBUF[23]_inst 
       (.I(virtual_seg_OBUF[23]),
        .O(virtual_seg[23]));
  OBUF \virtual_seg_OBUF[24]_inst 
       (.I(virtual_seg_OBUF[24]),
        .O(virtual_seg[24]));
  OBUF \virtual_seg_OBUF[25]_inst 
       (.I(virtual_seg_OBUF[25]),
        .O(virtual_seg[25]));
  OBUF \virtual_seg_OBUF[26]_inst 
       (.I(virtual_seg_OBUF[26]),
        .O(virtual_seg[26]));
  OBUF \virtual_seg_OBUF[27]_inst 
       (.I(virtual_seg_OBUF[27]),
        .O(virtual_seg[27]));
  OBUF \virtual_seg_OBUF[28]_inst 
       (.I(virtual_seg_OBUF[8]),
        .O(virtual_seg[28]));
  OBUF \virtual_seg_OBUF[29]_inst 
       (.I(virtual_seg_OBUF[9]),
        .O(virtual_seg[29]));
  OBUF \virtual_seg_OBUF[2]_inst 
       (.I(virtual_seg_OBUF[2]),
        .O(virtual_seg[2]));
  OBUF \virtual_seg_OBUF[30]_inst 
       (.I(virtual_seg_OBUF[30]),
        .O(virtual_seg[30]));
  OBUF \virtual_seg_OBUF[31]_inst 
       (.I(virtual_seg_OBUF[31]),
        .O(virtual_seg[31]));
  OBUF \virtual_seg_OBUF[32]_inst 
       (.I(virtual_seg_OBUF[32]),
        .O(virtual_seg[32]));
  OBUF \virtual_seg_OBUF[33]_inst 
       (.I(virtual_seg_OBUF[33]),
        .O(virtual_seg[33]));
  OBUF \virtual_seg_OBUF[34]_inst 
       (.I(virtual_seg_OBUF[34]),
        .O(virtual_seg[34]));
  OBUF \virtual_seg_OBUF[35]_inst 
       (.I(virtual_seg_OBUF[35]),
        .O(virtual_seg[35]));
  OBUF \virtual_seg_OBUF[36]_inst 
       (.I(virtual_seg_OBUF[36]),
        .O(virtual_seg[36]));
  OBUF \virtual_seg_OBUF[37]_inst 
       (.I(virtual_seg_OBUF[37]),
        .O(virtual_seg[37]));
  OBUF \virtual_seg_OBUF[38]_inst 
       (.I(virtual_seg_OBUF[8]),
        .O(virtual_seg[38]));
  OBUF \virtual_seg_OBUF[39]_inst 
       (.I(virtual_seg_OBUF[9]),
        .O(virtual_seg[39]));
  OBUF \virtual_seg_OBUF[3]_inst 
       (.I(virtual_seg_OBUF[3]),
        .O(virtual_seg[3]));
  OBUF \virtual_seg_OBUF[4]_inst 
       (.I(virtual_seg_OBUF[4]),
        .O(virtual_seg[4]));
  OBUF \virtual_seg_OBUF[5]_inst 
       (.I(virtual_seg_OBUF[5]),
        .O(virtual_seg[5]));
  OBUF \virtual_seg_OBUF[6]_inst 
       (.I(virtual_seg_OBUF[6]),
        .O(virtual_seg[6]));
  OBUF \virtual_seg_OBUF[7]_inst 
       (.I(virtual_seg_OBUF[7]),
        .O(virtual_seg[7]));
  OBUF \virtual_seg_OBUF[8]_inst 
       (.I(virtual_seg_OBUF[8]),
        .O(virtual_seg[8]));
  OBUF \virtual_seg_OBUF[9]_inst 
       (.I(virtual_seg_OBUF[9]),
        .O(virtual_seg[9]));
  OBUF working_led_OBUF_inst
       (.I(working_led_OBUF),
        .O(working_led));
  LUT1 #(
    .INIT(2'h1)) 
    \working_led_cnt[0]_i_1 
       (.I0(\working_led_cnt_reg_n_0_[0] ),
        .O(working_led_cnt[0]));
  (* SOFT_HLUTNM = "soft_lutpair106" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \working_led_cnt[10]_i_1 
       (.I0(\working_led_cnt[25]_i_2_n_0 ),
        .I1(data0[10]),
        .O(working_led_cnt[10]));
  (* SOFT_HLUTNM = "soft_lutpair107" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \working_led_cnt[11]_i_1 
       (.I0(\working_led_cnt[25]_i_2_n_0 ),
        .I1(data0[11]),
        .O(working_led_cnt[11]));
  (* SOFT_HLUTNM = "soft_lutpair107" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \working_led_cnt[12]_i_1 
       (.I0(\working_led_cnt[25]_i_2_n_0 ),
        .I1(data0[12]),
        .O(working_led_cnt[12]));
  (* SOFT_HLUTNM = "soft_lutpair106" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \working_led_cnt[13]_i_1 
       (.I0(\working_led_cnt[25]_i_2_n_0 ),
        .I1(data0[13]),
        .O(working_led_cnt[13]));
  (* SOFT_HLUTNM = "soft_lutpair104" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \working_led_cnt[14]_i_1 
       (.I0(\working_led_cnt[25]_i_2_n_0 ),
        .I1(data0[14]),
        .O(working_led_cnt[14]));
  (* SOFT_HLUTNM = "soft_lutpair105" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \working_led_cnt[15]_i_1 
       (.I0(\working_led_cnt[25]_i_2_n_0 ),
        .I1(data0[15]),
        .O(working_led_cnt[15]));
  (* SOFT_HLUTNM = "soft_lutpair105" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \working_led_cnt[16]_i_1 
       (.I0(\working_led_cnt[25]_i_2_n_0 ),
        .I1(data0[16]),
        .O(working_led_cnt[16]));
  (* SOFT_HLUTNM = "soft_lutpair104" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \working_led_cnt[17]_i_1 
       (.I0(\working_led_cnt[25]_i_2_n_0 ),
        .I1(data0[17]),
        .O(working_led_cnt[17]));
  (* SOFT_HLUTNM = "soft_lutpair102" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \working_led_cnt[18]_i_1 
       (.I0(\working_led_cnt[25]_i_2_n_0 ),
        .I1(data0[18]),
        .O(working_led_cnt[18]));
  (* SOFT_HLUTNM = "soft_lutpair103" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \working_led_cnt[19]_i_1 
       (.I0(\working_led_cnt[25]_i_2_n_0 ),
        .I1(data0[19]),
        .O(working_led_cnt[19]));
  (* SOFT_HLUTNM = "soft_lutpair109" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \working_led_cnt[1]_i_1 
       (.I0(\working_led_cnt[25]_i_2_n_0 ),
        .I1(data0[1]),
        .O(working_led_cnt[1]));
  (* SOFT_HLUTNM = "soft_lutpair103" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \working_led_cnt[20]_i_1 
       (.I0(\working_led_cnt[25]_i_2_n_0 ),
        .I1(data0[20]),
        .O(working_led_cnt[20]));
  (* SOFT_HLUTNM = "soft_lutpair102" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \working_led_cnt[21]_i_1 
       (.I0(\working_led_cnt[25]_i_2_n_0 ),
        .I1(data0[21]),
        .O(working_led_cnt[21]));
  (* SOFT_HLUTNM = "soft_lutpair100" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \working_led_cnt[22]_i_1 
       (.I0(\working_led_cnt[25]_i_2_n_0 ),
        .I1(data0[22]),
        .O(working_led_cnt[22]));
  (* SOFT_HLUTNM = "soft_lutpair101" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \working_led_cnt[23]_i_1 
       (.I0(\working_led_cnt[25]_i_2_n_0 ),
        .I1(data0[23]),
        .O(working_led_cnt[23]));
  (* SOFT_HLUTNM = "soft_lutpair101" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \working_led_cnt[24]_i_1 
       (.I0(\working_led_cnt[25]_i_2_n_0 ),
        .I1(data0[24]),
        .O(working_led_cnt[24]));
  (* SOFT_HLUTNM = "soft_lutpair100" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \working_led_cnt[25]_i_1 
       (.I0(\working_led_cnt[25]_i_2_n_0 ),
        .I1(data0[25]),
        .O(working_led_cnt[25]));
  LUT6 #(
    .INIT(64'hFFFFFFFFBFFFFFFF)) 
    \working_led_cnt[25]_i_2 
       (.I0(\working_led_cnt[25]_i_4_n_0 ),
        .I1(\working_led_cnt_reg_n_0_[3] ),
        .I2(\working_led_cnt_reg_n_0_[2] ),
        .I3(\working_led_cnt_reg_n_0_[5] ),
        .I4(\working_led_cnt_reg_n_0_[4] ),
        .I5(\working_led_cnt[25]_i_5_n_0 ),
        .O(\working_led_cnt[25]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFB)) 
    \working_led_cnt[25]_i_4 
       (.I0(\working_led_cnt[25]_i_6_n_0 ),
        .I1(\working_led_cnt_reg_n_0_[6] ),
        .I2(\working_led_cnt_reg_n_0_[7] ),
        .I3(\working_led_cnt_reg_n_0_[9] ),
        .I4(\working_led_cnt_reg_n_0_[8] ),
        .I5(\working_led_cnt[25]_i_7_n_0 ),
        .O(\working_led_cnt[25]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hBFFFFFFFFFFFFFFF)) 
    \working_led_cnt[25]_i_5 
       (.I0(\working_led_cnt_reg_n_0_[24] ),
        .I1(\working_led_cnt_reg_n_0_[25] ),
        .I2(\working_led_cnt_reg_n_0_[22] ),
        .I3(\working_led_cnt_reg_n_0_[23] ),
        .I4(\working_led_cnt_reg_n_0_[1] ),
        .I5(\working_led_cnt_reg_n_0_[0] ),
        .O(\working_led_cnt[25]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'hEFFF)) 
    \working_led_cnt[25]_i_6 
       (.I0(\working_led_cnt_reg_n_0_[11] ),
        .I1(\working_led_cnt_reg_n_0_[10] ),
        .I2(\working_led_cnt_reg_n_0_[13] ),
        .I3(\working_led_cnt_reg_n_0_[12] ),
        .O(\working_led_cnt[25]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFBFFF)) 
    \working_led_cnt[25]_i_7 
       (.I0(\working_led_cnt_reg_n_0_[16] ),
        .I1(\working_led_cnt_reg_n_0_[17] ),
        .I2(\working_led_cnt_reg_n_0_[14] ),
        .I3(\working_led_cnt_reg_n_0_[15] ),
        .I4(\working_led_cnt[25]_i_8_n_0 ),
        .O(\working_led_cnt[25]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hDFFF)) 
    \working_led_cnt[25]_i_8 
       (.I0(\working_led_cnt_reg_n_0_[19] ),
        .I1(\working_led_cnt_reg_n_0_[18] ),
        .I2(\working_led_cnt_reg_n_0_[21] ),
        .I3(\working_led_cnt_reg_n_0_[20] ),
        .O(\working_led_cnt[25]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair110" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \working_led_cnt[2]_i_1 
       (.I0(\working_led_cnt[25]_i_2_n_0 ),
        .I1(data0[2]),
        .O(working_led_cnt[2]));
  (* SOFT_HLUTNM = "soft_lutpair110" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \working_led_cnt[3]_i_1 
       (.I0(\working_led_cnt[25]_i_2_n_0 ),
        .I1(data0[3]),
        .O(working_led_cnt[3]));
  (* SOFT_HLUTNM = "soft_lutpair111" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \working_led_cnt[4]_i_1 
       (.I0(\working_led_cnt[25]_i_2_n_0 ),
        .I1(data0[4]),
        .O(working_led_cnt[4]));
  (* SOFT_HLUTNM = "soft_lutpair111" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \working_led_cnt[5]_i_1 
       (.I0(\working_led_cnt[25]_i_2_n_0 ),
        .I1(data0[5]),
        .O(working_led_cnt[5]));
  (* SOFT_HLUTNM = "soft_lutpair108" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \working_led_cnt[6]_i_1 
       (.I0(\working_led_cnt[25]_i_2_n_0 ),
        .I1(data0[6]),
        .O(working_led_cnt[6]));
  (* SOFT_HLUTNM = "soft_lutpair112" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \working_led_cnt[7]_i_1 
       (.I0(\working_led_cnt[25]_i_2_n_0 ),
        .I1(data0[7]),
        .O(working_led_cnt[7]));
  (* SOFT_HLUTNM = "soft_lutpair109" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \working_led_cnt[8]_i_1 
       (.I0(\working_led_cnt[25]_i_2_n_0 ),
        .I1(data0[8]),
        .O(working_led_cnt[8]));
  (* SOFT_HLUTNM = "soft_lutpair108" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \working_led_cnt[9]_i_1 
       (.I0(\working_led_cnt[25]_i_2_n_0 ),
        .I1(data0[9]),
        .O(working_led_cnt[9]));
  FDCE #(
    .INIT(1'b0)) 
    \working_led_cnt_reg[0] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_cnt[0]),
        .Q(\working_led_cnt_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \working_led_cnt_reg[10] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_cnt[10]),
        .Q(\working_led_cnt_reg_n_0_[10] ));
  FDCE #(
    .INIT(1'b0)) 
    \working_led_cnt_reg[11] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_cnt[11]),
        .Q(\working_led_cnt_reg_n_0_[11] ));
  FDCE #(
    .INIT(1'b0)) 
    \working_led_cnt_reg[12] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_cnt[12]),
        .Q(\working_led_cnt_reg_n_0_[12] ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \working_led_cnt_reg[12]_i_2 
       (.CI(\working_led_cnt_reg[8]_i_2_n_0 ),
        .CO({\working_led_cnt_reg[12]_i_2_n_0 ,\NLW_working_led_cnt_reg[12]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[12:9]),
        .S({\working_led_cnt_reg_n_0_[12] ,\working_led_cnt_reg_n_0_[11] ,\working_led_cnt_reg_n_0_[10] ,\working_led_cnt_reg_n_0_[9] }));
  FDCE #(
    .INIT(1'b0)) 
    \working_led_cnt_reg[13] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_cnt[13]),
        .Q(\working_led_cnt_reg_n_0_[13] ));
  FDCE #(
    .INIT(1'b0)) 
    \working_led_cnt_reg[14] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_cnt[14]),
        .Q(\working_led_cnt_reg_n_0_[14] ));
  FDCE #(
    .INIT(1'b0)) 
    \working_led_cnt_reg[15] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_cnt[15]),
        .Q(\working_led_cnt_reg_n_0_[15] ));
  FDCE #(
    .INIT(1'b0)) 
    \working_led_cnt_reg[16] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_cnt[16]),
        .Q(\working_led_cnt_reg_n_0_[16] ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \working_led_cnt_reg[16]_i_2 
       (.CI(\working_led_cnt_reg[12]_i_2_n_0 ),
        .CO({\working_led_cnt_reg[16]_i_2_n_0 ,\NLW_working_led_cnt_reg[16]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[16:13]),
        .S({\working_led_cnt_reg_n_0_[16] ,\working_led_cnt_reg_n_0_[15] ,\working_led_cnt_reg_n_0_[14] ,\working_led_cnt_reg_n_0_[13] }));
  FDCE #(
    .INIT(1'b0)) 
    \working_led_cnt_reg[17] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_cnt[17]),
        .Q(\working_led_cnt_reg_n_0_[17] ));
  FDCE #(
    .INIT(1'b0)) 
    \working_led_cnt_reg[18] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_cnt[18]),
        .Q(\working_led_cnt_reg_n_0_[18] ));
  FDCE #(
    .INIT(1'b0)) 
    \working_led_cnt_reg[19] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_cnt[19]),
        .Q(\working_led_cnt_reg_n_0_[19] ));
  FDCE #(
    .INIT(1'b0)) 
    \working_led_cnt_reg[1] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_cnt[1]),
        .Q(\working_led_cnt_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \working_led_cnt_reg[20] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_cnt[20]),
        .Q(\working_led_cnt_reg_n_0_[20] ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \working_led_cnt_reg[20]_i_2 
       (.CI(\working_led_cnt_reg[16]_i_2_n_0 ),
        .CO({\working_led_cnt_reg[20]_i_2_n_0 ,\NLW_working_led_cnt_reg[20]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[20:17]),
        .S({\working_led_cnt_reg_n_0_[20] ,\working_led_cnt_reg_n_0_[19] ,\working_led_cnt_reg_n_0_[18] ,\working_led_cnt_reg_n_0_[17] }));
  FDCE #(
    .INIT(1'b0)) 
    \working_led_cnt_reg[21] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_cnt[21]),
        .Q(\working_led_cnt_reg_n_0_[21] ));
  FDCE #(
    .INIT(1'b0)) 
    \working_led_cnt_reg[22] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_cnt[22]),
        .Q(\working_led_cnt_reg_n_0_[22] ));
  FDCE #(
    .INIT(1'b0)) 
    \working_led_cnt_reg[23] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_cnt[23]),
        .Q(\working_led_cnt_reg_n_0_[23] ));
  FDCE #(
    .INIT(1'b0)) 
    \working_led_cnt_reg[24] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_cnt[24]),
        .Q(\working_led_cnt_reg_n_0_[24] ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \working_led_cnt_reg[24]_i_2 
       (.CI(\working_led_cnt_reg[20]_i_2_n_0 ),
        .CO({\working_led_cnt_reg[24]_i_2_n_0 ,\NLW_working_led_cnt_reg[24]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[24:21]),
        .S({\working_led_cnt_reg_n_0_[24] ,\working_led_cnt_reg_n_0_[23] ,\working_led_cnt_reg_n_0_[22] ,\working_led_cnt_reg_n_0_[21] }));
  FDCE #(
    .INIT(1'b0)) 
    \working_led_cnt_reg[25] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_cnt[25]),
        .Q(\working_led_cnt_reg_n_0_[25] ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \working_led_cnt_reg[25]_i_3 
       (.CI(\working_led_cnt_reg[24]_i_2_n_0 ),
        .CO(\NLW_working_led_cnt_reg[25]_i_3_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_working_led_cnt_reg[25]_i_3_O_UNCONNECTED [3:1],data0[25]}),
        .S({1'b0,1'b0,1'b0,\working_led_cnt_reg_n_0_[25] }));
  FDCE #(
    .INIT(1'b0)) 
    \working_led_cnt_reg[2] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_cnt[2]),
        .Q(\working_led_cnt_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \working_led_cnt_reg[3] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_cnt[3]),
        .Q(\working_led_cnt_reg_n_0_[3] ));
  FDCE #(
    .INIT(1'b0)) 
    \working_led_cnt_reg[4] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_cnt[4]),
        .Q(\working_led_cnt_reg_n_0_[4] ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \working_led_cnt_reg[4]_i_2 
       (.CI(1'b0),
        .CO({\working_led_cnt_reg[4]_i_2_n_0 ,\NLW_working_led_cnt_reg[4]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(\working_led_cnt_reg_n_0_[0] ),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[4:1]),
        .S({\working_led_cnt_reg_n_0_[4] ,\working_led_cnt_reg_n_0_[3] ,\working_led_cnt_reg_n_0_[2] ,\working_led_cnt_reg_n_0_[1] }));
  FDCE #(
    .INIT(1'b0)) 
    \working_led_cnt_reg[5] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_cnt[5]),
        .Q(\working_led_cnt_reg_n_0_[5] ));
  FDCE #(
    .INIT(1'b0)) 
    \working_led_cnt_reg[6] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_cnt[6]),
        .Q(\working_led_cnt_reg_n_0_[6] ));
  FDCE #(
    .INIT(1'b0)) 
    \working_led_cnt_reg[7] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_cnt[7]),
        .Q(\working_led_cnt_reg_n_0_[7] ));
  FDCE #(
    .INIT(1'b0)) 
    \working_led_cnt_reg[8] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_cnt[8]),
        .Q(\working_led_cnt_reg_n_0_[8] ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \working_led_cnt_reg[8]_i_2 
       (.CI(\working_led_cnt_reg[4]_i_2_n_0 ),
        .CO({\working_led_cnt_reg[8]_i_2_n_0 ,\NLW_working_led_cnt_reg[8]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[8:5]),
        .S({\working_led_cnt_reg_n_0_[8] ,\working_led_cnt_reg_n_0_[7] ,\working_led_cnt_reg_n_0_[6] ,\working_led_cnt_reg_n_0_[5] }));
  FDCE #(
    .INIT(1'b0)) 
    \working_led_cnt_reg[9] 
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_cnt[9]),
        .Q(\working_led_cnt_reg_n_0_[9] ));
  (* SOFT_HLUTNM = "soft_lutpair112" *) 
  LUT2 #(
    .INIT(4'h9)) 
    working_led_r_i_1
       (.I0(\working_led_cnt[25]_i_2_n_0 ),
        .I1(working_led_OBUF),
        .O(working_led_r_i_1_n_0));
  FDCE #(
    .INIT(1'b0)) 
    working_led_r_reg
       (.C(CLK_50M_IBUF_BUFG),
        .CE(1'b1),
        .CLR(twin_controller_inst_n_2),
        .D(working_led_r_i_1_n_0),
        .Q(working_led_OBUF));
endmodule

module twin_controller
   (current_state,
    \rst_shift_reg[5] ,
    tx_start,
    virtual_key,
    virtual_sw,
    rx_ready_reg,
    D,
    virtual_led_OBUF,
    \sw_reg[12]_0 ,
    \sw_reg[15]_0 ,
    \sw_reg[14]_0 ,
    \sw_reg[13]_0 ,
    \sw_reg[20]_0 ,
    \sw_reg[23]_0 ,
    \sw_reg[22]_0 ,
    \sw_reg[21]_0 ,
    \sw_reg[30]_0 ,
    \sw_reg[28]_0 ,
    \sw_reg[29]_0 ,
    \sw_reg[31]_0 ,
    \key_reg[1]_0 ,
    \key_reg[0]_0 ,
    \tx_data_reg[7]_0 ,
    CLK,
    \FSM_sequential_current_state_reg[0]_0 ,
    \key_reg[2]_0 ,
    \key_reg[1]_1 ,
    \key_reg[0]_1 ,
    \sw_reg[31]_1 ,
    \sw_reg[30]_1 ,
    \sw_reg[29]_1 ,
    \sw_reg[28]_1 ,
    \sw_reg[27]_0 ,
    \sw_reg[26]_0 ,
    \sw_reg[25]_0 ,
    \sw_reg[24]_0 ,
    \sw_reg[23]_1 ,
    \sw_reg[22]_1 ,
    \sw_reg[21]_1 ,
    \sw_reg[20]_1 ,
    \sw_reg[19]_0 ,
    \sw_reg[18]_0 ,
    \sw_reg[17]_0 ,
    \sw_reg[16]_0 ,
    \sw_reg[15]_1 ,
    \sw_reg[14]_1 ,
    \sw_reg[13]_1 ,
    \sw_reg[12]_1 ,
    \sw_reg[11]_0 ,
    \sw_reg[10]_0 ,
    \sw_reg[9]_0 ,
    \sw_reg[8]_0 ,
    \sw_reg[7]_0 ,
    \sw_reg[6]_0 ,
    \sw_reg[5]_0 ,
    \sw_reg[4]_0 ,
    \sw_reg[3]_0 ,
    \sw_reg[2]_0 ,
    \sw_reg[1]_0 ,
    \sw_reg[0]_0 ,
    E,
    virtual_seg_OBUF,
    tx_busy,
    rx_ready,
    \status_buffer_reg[0][0]_0 ,
    \status_buffer_reg[0][6]_0 ,
    active,
    \status_buffer_reg[0][6]_1 ,
    \status_buffer_reg[14][6]_0 ,
    \status_buffer_reg[0][6]_2 ,
    last_wb_value,
    \status_buffer_reg[17][7]_0 ,
    \virtual_seg_OBUF[6]_inst_i_3_0 ,
    \FSM_sequential_current_state_reg[1]_0 ,
    Q,
    \status_buffer_reg[14][7]_0 );
  output [1:0]current_state;
  output \rst_shift_reg[5] ;
  output tx_start;
  output [2:0]virtual_key;
  output [31:0]virtual_sw;
  output rx_ready_reg;
  output [6:0]D;
  output [24:0]virtual_led_OBUF;
  output \sw_reg[12]_0 ;
  output \sw_reg[15]_0 ;
  output \sw_reg[14]_0 ;
  output \sw_reg[13]_0 ;
  output \sw_reg[20]_0 ;
  output \sw_reg[23]_0 ;
  output \sw_reg[22]_0 ;
  output \sw_reg[21]_0 ;
  output \sw_reg[30]_0 ;
  output \sw_reg[28]_0 ;
  output \sw_reg[29]_0 ;
  output \sw_reg[31]_0 ;
  output \key_reg[1]_0 ;
  output \key_reg[0]_0 ;
  output [7:0]\tx_data_reg[7]_0 ;
  input CLK;
  input \FSM_sequential_current_state_reg[0]_0 ;
  input \key_reg[2]_0 ;
  input \key_reg[1]_1 ;
  input \key_reg[0]_1 ;
  input \sw_reg[31]_1 ;
  input \sw_reg[30]_1 ;
  input \sw_reg[29]_1 ;
  input \sw_reg[28]_1 ;
  input \sw_reg[27]_0 ;
  input \sw_reg[26]_0 ;
  input \sw_reg[25]_0 ;
  input \sw_reg[24]_0 ;
  input \sw_reg[23]_1 ;
  input \sw_reg[22]_1 ;
  input \sw_reg[21]_1 ;
  input \sw_reg[20]_1 ;
  input \sw_reg[19]_0 ;
  input \sw_reg[18]_0 ;
  input \sw_reg[17]_0 ;
  input \sw_reg[16]_0 ;
  input \sw_reg[15]_1 ;
  input \sw_reg[14]_1 ;
  input \sw_reg[13]_1 ;
  input \sw_reg[12]_1 ;
  input \sw_reg[11]_0 ;
  input \sw_reg[10]_0 ;
  input \sw_reg[9]_0 ;
  input \sw_reg[8]_0 ;
  input \sw_reg[7]_0 ;
  input \sw_reg[6]_0 ;
  input \sw_reg[5]_0 ;
  input \sw_reg[4]_0 ;
  input \sw_reg[3]_0 ;
  input \sw_reg[2]_0 ;
  input \sw_reg[1]_0 ;
  input \sw_reg[0]_0 ;
  input [0:0]E;
  input [26:0]virtual_seg_OBUF;
  input tx_busy;
  input rx_ready;
  input [0:0]\status_buffer_reg[0][0]_0 ;
  input \status_buffer_reg[0][6]_0 ;
  input active;
  input \status_buffer_reg[0][6]_1 ;
  input \status_buffer_reg[14][6]_0 ;
  input \status_buffer_reg[0][6]_2 ;
  input [26:0]last_wb_value;
  input [28:0]\status_buffer_reg[17][7]_0 ;
  input [0:0]\virtual_seg_OBUF[6]_inst_i_3_0 ;
  input \FSM_sequential_current_state_reg[1]_0 ;
  input [3:0]Q;
  input [6:0]\status_buffer_reg[14][7]_0 ;

  wire CLK;
  wire [6:0]D;
  wire [0:0]E;
  wire \FSM_sequential_current_state[1]_i_1_n_0 ;
  wire \FSM_sequential_current_state[1]_i_2_n_0 ;
  wire \FSM_sequential_current_state_reg[0]_0 ;
  wire \FSM_sequential_current_state_reg[1]_0 ;
  wire [3:0]Q;
  wire active;
  wire [1:0]current_state;
  wire \key_reg[0]_0 ;
  wire \key_reg[0]_1 ;
  wire \key_reg[1]_0 ;
  wire \key_reg[1]_1 ;
  wire \key_reg[2]_0 ;
  wire [26:0]last_wb_value;
  wire \rst_shift_reg[5] ;
  wire rx_ready;
  wire rx_ready_reg;
  wire send_cnt;
  wire \send_cnt[0]_i_1_n_0 ;
  wire \send_cnt[1]_i_1_n_0 ;
  wire \send_cnt[2]_i_1_n_0 ;
  wire \send_cnt[3]_i_1_n_0 ;
  wire \send_cnt[4]_i_2_n_0 ;
  wire \send_cnt[4]_i_3_n_0 ;
  wire \send_cnt_reg_n_0_[0] ;
  wire \send_cnt_reg_n_0_[1] ;
  wire \send_cnt_reg_n_0_[2] ;
  wire \send_cnt_reg_n_0_[3] ;
  wire \send_cnt_reg_n_0_[4] ;
  wire [7:0]status_buffer;
  wire [0:0]\status_buffer_reg[0][0]_0 ;
  wire \status_buffer_reg[0][6]_0 ;
  wire \status_buffer_reg[0][6]_1 ;
  wire \status_buffer_reg[0][6]_2 ;
  wire [7:0]\status_buffer_reg[0]_1 ;
  wire \status_buffer_reg[14][6]_0 ;
  wire [6:0]\status_buffer_reg[14][7]_0 ;
  wire [7:0]\status_buffer_reg[14]_10 ;
  wire [7:0]\status_buffer_reg[15]_11 ;
  wire [7:0]\status_buffer_reg[16]_12 ;
  wire [28:0]\status_buffer_reg[17][7]_0 ;
  wire [7:0]\status_buffer_reg[17]_13 ;
  wire [7:0]\status_buffer_reg[1]_0 ;
  wire [7:0]\status_buffer_reg[2]_2 ;
  wire [7:0]\status_buffer_reg[3]_3 ;
  wire [5:0]\status_buffer_reg[4]_4 ;
  wire [2:0]\status_buffer_reg[5]_5 ;
  wire [7:0]\status_buffer_reg[6]_6 ;
  wire [7:0]\status_buffer_reg[7]_7 ;
  wire [7:0]\status_buffer_reg[8]_8 ;
  wire [7:0]\status_buffer_reg[9]_9 ;
  wire [3:1]\student_top_inst/seg_driver/digit1__3 ;
  wire \sw_reg[0]_0 ;
  wire \sw_reg[10]_0 ;
  wire \sw_reg[11]_0 ;
  wire \sw_reg[12]_0 ;
  wire \sw_reg[12]_1 ;
  wire \sw_reg[13]_0 ;
  wire \sw_reg[13]_1 ;
  wire \sw_reg[14]_0 ;
  wire \sw_reg[14]_1 ;
  wire \sw_reg[15]_0 ;
  wire \sw_reg[15]_1 ;
  wire \sw_reg[16]_0 ;
  wire \sw_reg[17]_0 ;
  wire \sw_reg[18]_0 ;
  wire \sw_reg[19]_0 ;
  wire \sw_reg[1]_0 ;
  wire \sw_reg[20]_0 ;
  wire \sw_reg[20]_1 ;
  wire \sw_reg[21]_0 ;
  wire \sw_reg[21]_1 ;
  wire \sw_reg[22]_0 ;
  wire \sw_reg[22]_1 ;
  wire \sw_reg[23]_0 ;
  wire \sw_reg[23]_1 ;
  wire \sw_reg[24]_0 ;
  wire \sw_reg[25]_0 ;
  wire \sw_reg[26]_0 ;
  wire \sw_reg[27]_0 ;
  wire \sw_reg[28]_0 ;
  wire \sw_reg[28]_1 ;
  wire \sw_reg[29]_0 ;
  wire \sw_reg[29]_1 ;
  wire \sw_reg[2]_0 ;
  wire \sw_reg[30]_0 ;
  wire \sw_reg[30]_1 ;
  wire \sw_reg[31]_0 ;
  wire \sw_reg[31]_1 ;
  wire \sw_reg[3]_0 ;
  wire \sw_reg[4]_0 ;
  wire \sw_reg[5]_0 ;
  wire \sw_reg[6]_0 ;
  wire \sw_reg[7]_0 ;
  wire \sw_reg[8]_0 ;
  wire \sw_reg[9]_0 ;
  wire tx_busy;
  wire \tx_data[0]_i_2_n_0 ;
  wire \tx_data[0]_i_4_n_0 ;
  wire \tx_data[0]_i_5_n_0 ;
  wire \tx_data[0]_i_6_n_0 ;
  wire \tx_data[1]_i_2_n_0 ;
  wire \tx_data[1]_i_4_n_0 ;
  wire \tx_data[1]_i_5_n_0 ;
  wire \tx_data[1]_i_6_n_0 ;
  wire \tx_data[2]_i_2_n_0 ;
  wire \tx_data[2]_i_4_n_0 ;
  wire \tx_data[2]_i_5_n_0 ;
  wire \tx_data[2]_i_6_n_0 ;
  wire \tx_data[3]_i_2_n_0 ;
  wire \tx_data[3]_i_4_n_0 ;
  wire \tx_data[3]_i_5_n_0 ;
  wire \tx_data[3]_i_6_n_0 ;
  wire \tx_data[4]_i_2_n_0 ;
  wire \tx_data[4]_i_4_n_0 ;
  wire \tx_data[4]_i_5_n_0 ;
  wire \tx_data[4]_i_6_n_0 ;
  wire \tx_data[5]_i_2_n_0 ;
  wire \tx_data[5]_i_4_n_0 ;
  wire \tx_data[5]_i_5_n_0 ;
  wire \tx_data[5]_i_6_n_0 ;
  wire \tx_data[6]_i_2_n_0 ;
  wire \tx_data[6]_i_4_n_0 ;
  wire \tx_data[6]_i_5_n_0 ;
  wire \tx_data[6]_i_6_n_0 ;
  wire \tx_data[7]_i_2_n_0 ;
  wire \tx_data[7]_i_3_n_0 ;
  wire \tx_data[7]_i_5_n_0 ;
  wire \tx_data[7]_i_6_n_0 ;
  wire \tx_data[7]_i_7_n_0 ;
  wire \tx_data_reg[0]_i_3_n_0 ;
  wire \tx_data_reg[1]_i_3_n_0 ;
  wire \tx_data_reg[2]_i_3_n_0 ;
  wire \tx_data_reg[3]_i_3_n_0 ;
  wire \tx_data_reg[4]_i_3_n_0 ;
  wire \tx_data_reg[5]_i_3_n_0 ;
  wire \tx_data_reg[6]_i_3_n_0 ;
  wire [7:0]\tx_data_reg[7]_0 ;
  wire \tx_data_reg[7]_i_4_n_0 ;
  wire tx_start;
  wire tx_start_d;
  wire tx_start_next;
  wire [2:0]virtual_key;
  wire [24:0]virtual_led_OBUF;
  wire \virtual_led_OBUF[6]_inst_i_2_n_0 ;
  wire [26:0]virtual_seg_OBUF;
  wire \virtual_seg_OBUF[6]_inst_i_14_n_0 ;
  wire \virtual_seg_OBUF[6]_inst_i_16_n_0 ;
  wire \virtual_seg_OBUF[6]_inst_i_18_n_0 ;
  wire [0:0]\virtual_seg_OBUF[6]_inst_i_3_0 ;
  wire \virtual_seg_OBUF[6]_inst_i_6_n_0 ;
  wire \virtual_seg_OBUF[6]_inst_i_8_n_0 ;
  wire \virtual_seg_OBUF[6]_inst_i_9_n_0 ;
  wire [31:0]virtual_sw;

  LUT4 #(
    .INIT(16'hFFCA)) 
    \FSM_sequential_current_state[0]_i_3 
       (.I0(rx_ready),
        .I1(\FSM_sequential_current_state[1]_i_2_n_0 ),
        .I2(current_state[0]),
        .I3(current_state[1]),
        .O(rx_ready_reg));
  LUT4 #(
    .INIT(16'h0080)) 
    \FSM_sequential_current_state[1]_i_1 
       (.I0(tx_busy),
        .I1(\FSM_sequential_current_state[1]_i_2_n_0 ),
        .I2(current_state[0]),
        .I3(current_state[1]),
        .O(\FSM_sequential_current_state[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000400000000)) 
    \FSM_sequential_current_state[1]_i_2 
       (.I0(\send_cnt_reg_n_0_[1] ),
        .I1(\send_cnt_reg_n_0_[0] ),
        .I2(\send_cnt_reg_n_0_[2] ),
        .I3(\send_cnt_reg_n_0_[3] ),
        .I4(tx_busy),
        .I5(\send_cnt_reg_n_0_[4] ),
        .O(\FSM_sequential_current_state[1]_i_2_n_0 ));
  (* FSM_ENCODED_STATES = "SEND:01,IDLE:00,iSTATE:10" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_sequential_current_state_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\FSM_sequential_current_state_reg[0]_0 ),
        .Q(current_state[0]));
  (* FSM_ENCODED_STATES = "SEND:01,IDLE:00,iSTATE:10" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_sequential_current_state_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\FSM_sequential_current_state[1]_i_1_n_0 ),
        .Q(current_state[1]));
  LUT5 #(
    .INIT(32'hBFFFFFFF)) 
    \FSM_sequential_rx_state[1]_i_2 
       (.I0(\FSM_sequential_current_state_reg[1]_0 ),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[3]),
        .I4(Q[2]),
        .O(\rst_shift_reg[5] ));
  LUT6 #(
    .INIT(64'hEFFFFFFFFFFFFFFF)) 
    cpu_rst_i_1
       (.I0(virtual_key[0]),
        .I1(\FSM_sequential_current_state_reg[1]_0 ),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(Q[3]),
        .I5(Q[2]),
        .O(\key_reg[0]_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \key_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\key_reg[0]_1 ),
        .Q(virtual_key[0]));
  FDCE #(
    .INIT(1'b0)) 
    \key_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\key_reg[1]_1 ),
        .Q(virtual_key[1]));
  FDCE #(
    .INIT(1'b0)) 
    \key_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\key_reg[2]_0 ),
        .Q(virtual_key[2]));
  LUT2 #(
    .INIT(4'h4)) 
    \send_cnt[0]_i_1 
       (.I0(\send_cnt_reg_n_0_[0] ),
        .I1(current_state[0]),
        .O(\send_cnt[0]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h60)) 
    \send_cnt[1]_i_1 
       (.I0(\send_cnt_reg_n_0_[1] ),
        .I1(\send_cnt_reg_n_0_[0] ),
        .I2(current_state[0]),
        .O(\send_cnt[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT4 #(
    .INIT(16'h2A80)) 
    \send_cnt[2]_i_1 
       (.I0(current_state[0]),
        .I1(\send_cnt_reg_n_0_[0] ),
        .I2(\send_cnt_reg_n_0_[1] ),
        .I3(\send_cnt_reg_n_0_[2] ),
        .O(\send_cnt[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT5 #(
    .INIT(32'h2AAA8000)) 
    \send_cnt[3]_i_1 
       (.I0(current_state[0]),
        .I1(\send_cnt_reg_n_0_[1] ),
        .I2(\send_cnt_reg_n_0_[0] ),
        .I3(\send_cnt_reg_n_0_[2] ),
        .I4(\send_cnt_reg_n_0_[3] ),
        .O(\send_cnt[3]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h004F)) 
    \send_cnt[4]_i_1 
       (.I0(tx_start_d),
        .I1(tx_start),
        .I2(current_state[0]),
        .I3(current_state[1]),
        .O(send_cnt));
  LUT6 #(
    .INIT(64'h1555555540000000)) 
    \send_cnt[4]_i_2 
       (.I0(\send_cnt[4]_i_3_n_0 ),
        .I1(\send_cnt_reg_n_0_[3] ),
        .I2(\send_cnt_reg_n_0_[2] ),
        .I3(\send_cnt_reg_n_0_[0] ),
        .I4(\send_cnt_reg_n_0_[1] ),
        .I5(\send_cnt_reg_n_0_[4] ),
        .O(\send_cnt[4]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \send_cnt[4]_i_3 
       (.I0(current_state[0]),
        .I1(current_state[1]),
        .O(\send_cnt[4]_i_3_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \send_cnt_reg[0] 
       (.C(CLK),
        .CE(send_cnt),
        .CLR(\rst_shift_reg[5] ),
        .D(\send_cnt[0]_i_1_n_0 ),
        .Q(\send_cnt_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \send_cnt_reg[1] 
       (.C(CLK),
        .CE(send_cnt),
        .CLR(\rst_shift_reg[5] ),
        .D(\send_cnt[1]_i_1_n_0 ),
        .Q(\send_cnt_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \send_cnt_reg[2] 
       (.C(CLK),
        .CE(send_cnt),
        .CLR(\rst_shift_reg[5] ),
        .D(\send_cnt[2]_i_1_n_0 ),
        .Q(\send_cnt_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \send_cnt_reg[3] 
       (.C(CLK),
        .CE(send_cnt),
        .CLR(\rst_shift_reg[5] ),
        .D(\send_cnt[3]_i_1_n_0 ),
        .Q(\send_cnt_reg_n_0_[3] ));
  FDCE #(
    .INIT(1'b0)) 
    \send_cnt_reg[4] 
       (.C(CLK),
        .CE(send_cnt),
        .CLR(\rst_shift_reg[5] ),
        .D(\send_cnt[4]_i_2_n_0 ),
        .Q(\send_cnt_reg_n_0_[4] ));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[0][0] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(D[0]),
        .Q(\status_buffer_reg[0]_1 [0]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[0][1] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(D[1]),
        .Q(\status_buffer_reg[0]_1 [1]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[0][2] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(D[2]),
        .Q(\status_buffer_reg[0]_1 [2]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[0][3] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(D[3]),
        .Q(\status_buffer_reg[0]_1 [3]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[0][4] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(D[4]),
        .Q(\status_buffer_reg[0]_1 [4]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[0][5] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(D[5]),
        .Q(\status_buffer_reg[0]_1 [5]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[0][6] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(D[6]),
        .Q(\status_buffer_reg[0]_1 [6]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[0][7] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[0]),
        .Q(\status_buffer_reg[0]_1 [7]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[14][0] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(\status_buffer_reg[14][7]_0 [0]),
        .Q(\status_buffer_reg[14]_10 [0]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[14][1] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(\status_buffer_reg[14][7]_0 [1]),
        .Q(\status_buffer_reg[14]_10 [1]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[14][2] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(\status_buffer_reg[14][7]_0 [2]),
        .Q(\status_buffer_reg[14]_10 [2]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[14][3] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(\status_buffer_reg[14][7]_0 [3]),
        .Q(\status_buffer_reg[14]_10 [3]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[14][4] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(\status_buffer_reg[14][7]_0 [4]),
        .Q(\status_buffer_reg[14]_10 [4]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[14][5] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(\status_buffer_reg[14][7]_0 [5]),
        .Q(\status_buffer_reg[14]_10 [5]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[14][6] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_led_OBUF[0]),
        .Q(\status_buffer_reg[14]_10 [6]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[14][7] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(\status_buffer_reg[14][7]_0 [6]),
        .Q(\status_buffer_reg[14]_10 [7]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[15][0] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_led_OBUF[1]),
        .Q(\status_buffer_reg[15]_11 [0]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[15][1] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_led_OBUF[2]),
        .Q(\status_buffer_reg[15]_11 [1]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[15][2] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_led_OBUF[3]),
        .Q(\status_buffer_reg[15]_11 [2]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[15][3] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_led_OBUF[4]),
        .Q(\status_buffer_reg[15]_11 [3]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[15][4] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_led_OBUF[5]),
        .Q(\status_buffer_reg[15]_11 [4]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[15][5] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_led_OBUF[6]),
        .Q(\status_buffer_reg[15]_11 [5]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[15][6] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_led_OBUF[7]),
        .Q(\status_buffer_reg[15]_11 [6]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[15][7] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_led_OBUF[8]),
        .Q(\status_buffer_reg[15]_11 [7]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[16][0] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_led_OBUF[9]),
        .Q(\status_buffer_reg[16]_12 [0]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[16][1] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_led_OBUF[10]),
        .Q(\status_buffer_reg[16]_12 [1]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[16][2] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_led_OBUF[11]),
        .Q(\status_buffer_reg[16]_12 [2]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[16][3] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_led_OBUF[12]),
        .Q(\status_buffer_reg[16]_12 [3]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[16][4] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_led_OBUF[13]),
        .Q(\status_buffer_reg[16]_12 [4]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[16][5] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_led_OBUF[14]),
        .Q(\status_buffer_reg[16]_12 [5]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[16][6] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_led_OBUF[15]),
        .Q(\status_buffer_reg[16]_12 [6]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[16][7] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_led_OBUF[16]),
        .Q(\status_buffer_reg[16]_12 [7]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[17][0] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_led_OBUF[17]),
        .Q(\status_buffer_reg[17]_13 [0]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[17][1] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_led_OBUF[18]),
        .Q(\status_buffer_reg[17]_13 [1]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[17][2] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_led_OBUF[19]),
        .Q(\status_buffer_reg[17]_13 [2]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[17][3] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_led_OBUF[20]),
        .Q(\status_buffer_reg[17]_13 [3]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[17][4] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_led_OBUF[21]),
        .Q(\status_buffer_reg[17]_13 [4]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[17][5] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_led_OBUF[22]),
        .Q(\status_buffer_reg[17]_13 [5]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[17][6] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_led_OBUF[23]),
        .Q(\status_buffer_reg[17]_13 [6]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[17][7] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_led_OBUF[24]),
        .Q(\status_buffer_reg[17]_13 [7]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[1][0] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[1]),
        .Q(\status_buffer_reg[1]_0 [0]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[1][1] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[2]),
        .Q(\status_buffer_reg[1]_0 [1]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[1][2] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[3]),
        .Q(\status_buffer_reg[1]_0 [2]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[1][3] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[4]),
        .Q(\status_buffer_reg[1]_0 [3]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[1][4] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[5]),
        .Q(\status_buffer_reg[1]_0 [4]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[1][5] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[6]),
        .Q(\status_buffer_reg[1]_0 [5]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[1][6] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[7]),
        .Q(\status_buffer_reg[1]_0 [6]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[1][7] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[8]),
        .Q(\status_buffer_reg[1]_0 [7]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[2][0] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[9]),
        .Q(\status_buffer_reg[2]_2 [0]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[2][1] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[10]),
        .Q(\status_buffer_reg[2]_2 [1]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[2][4] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[11]),
        .Q(\status_buffer_reg[2]_2 [4]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[2][5] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[12]),
        .Q(\status_buffer_reg[2]_2 [5]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[2][6] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[13]),
        .Q(\status_buffer_reg[2]_2 [6]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[2][7] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[14]),
        .Q(\status_buffer_reg[2]_2 [7]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[3][0] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[15]),
        .Q(\status_buffer_reg[3]_3 [0]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[3][1] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[16]),
        .Q(\status_buffer_reg[3]_3 [1]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[3][2] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[17]),
        .Q(\status_buffer_reg[3]_3 [2]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[3][3] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[18]),
        .Q(\status_buffer_reg[3]_3 [3]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[3][6] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[19]),
        .Q(\status_buffer_reg[3]_3 [6]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[3][7] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[20]),
        .Q(\status_buffer_reg[3]_3 [7]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[4][0] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[21]),
        .Q(\status_buffer_reg[4]_4 [0]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[4][1] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[22]),
        .Q(\status_buffer_reg[4]_4 [1]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[4][2] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[23]),
        .Q(\status_buffer_reg[4]_4 [2]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[4][3] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[24]),
        .Q(\status_buffer_reg[4]_4 [3]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[4][4] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[25]),
        .Q(\status_buffer_reg[4]_4 [4]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[4][5] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_seg_OBUF[26]),
        .Q(\status_buffer_reg[4]_4 [5]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[5][0] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_key[0]),
        .Q(\status_buffer_reg[5]_5 [0]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[5][1] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_key[1]),
        .Q(\status_buffer_reg[5]_5 [1]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[5][2] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_key[2]),
        .Q(\status_buffer_reg[5]_5 [2]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[6][0] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[0]),
        .Q(\status_buffer_reg[6]_6 [0]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[6][1] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[1]),
        .Q(\status_buffer_reg[6]_6 [1]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[6][2] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[2]),
        .Q(\status_buffer_reg[6]_6 [2]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[6][3] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[3]),
        .Q(\status_buffer_reg[6]_6 [3]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[6][4] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[4]),
        .Q(\status_buffer_reg[6]_6 [4]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[6][5] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[5]),
        .Q(\status_buffer_reg[6]_6 [5]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[6][6] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[6]),
        .Q(\status_buffer_reg[6]_6 [6]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[6][7] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[7]),
        .Q(\status_buffer_reg[6]_6 [7]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[7][0] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[8]),
        .Q(\status_buffer_reg[7]_7 [0]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[7][1] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[9]),
        .Q(\status_buffer_reg[7]_7 [1]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[7][2] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[10]),
        .Q(\status_buffer_reg[7]_7 [2]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[7][3] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[11]),
        .Q(\status_buffer_reg[7]_7 [3]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[7][4] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[12]),
        .Q(\status_buffer_reg[7]_7 [4]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[7][5] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[13]),
        .Q(\status_buffer_reg[7]_7 [5]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[7][6] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[14]),
        .Q(\status_buffer_reg[7]_7 [6]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[7][7] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[15]),
        .Q(\status_buffer_reg[7]_7 [7]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[8][0] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[16]),
        .Q(\status_buffer_reg[8]_8 [0]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[8][1] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[17]),
        .Q(\status_buffer_reg[8]_8 [1]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[8][2] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[18]),
        .Q(\status_buffer_reg[8]_8 [2]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[8][3] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[19]),
        .Q(\status_buffer_reg[8]_8 [3]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[8][4] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[20]),
        .Q(\status_buffer_reg[8]_8 [4]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[8][5] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[21]),
        .Q(\status_buffer_reg[8]_8 [5]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[8][6] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[22]),
        .Q(\status_buffer_reg[8]_8 [6]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[8][7] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[23]),
        .Q(\status_buffer_reg[8]_8 [7]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[9][0] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[24]),
        .Q(\status_buffer_reg[9]_9 [0]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[9][1] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[25]),
        .Q(\status_buffer_reg[9]_9 [1]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[9][2] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[26]),
        .Q(\status_buffer_reg[9]_9 [2]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[9][3] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[27]),
        .Q(\status_buffer_reg[9]_9 [3]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[9][4] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[28]),
        .Q(\status_buffer_reg[9]_9 [4]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[9][5] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[29]),
        .Q(\status_buffer_reg[9]_9 [5]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[9][6] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[30]),
        .Q(\status_buffer_reg[9]_9 [6]));
  FDCE #(
    .INIT(1'b0)) 
    \status_buffer_reg[9][7] 
       (.C(CLK),
        .CE(E),
        .CLR(\rst_shift_reg[5] ),
        .D(virtual_sw[31]),
        .Q(\status_buffer_reg[9]_9 [7]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[0]_0 ),
        .Q(virtual_sw[0]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[10] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[10]_0 ),
        .Q(virtual_sw[10]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[11] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[11]_0 ),
        .Q(virtual_sw[11]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[12] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[12]_1 ),
        .Q(virtual_sw[12]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[13] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[13]_1 ),
        .Q(virtual_sw[13]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[14] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[14]_1 ),
        .Q(virtual_sw[14]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[15] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[15]_1 ),
        .Q(virtual_sw[15]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[16] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[16]_0 ),
        .Q(virtual_sw[16]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[17] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[17]_0 ),
        .Q(virtual_sw[17]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[18] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[18]_0 ),
        .Q(virtual_sw[18]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[19] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[19]_0 ),
        .Q(virtual_sw[19]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[1]_0 ),
        .Q(virtual_sw[1]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[20] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[20]_1 ),
        .Q(virtual_sw[20]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[21] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[21]_1 ),
        .Q(virtual_sw[21]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[22] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[22]_1 ),
        .Q(virtual_sw[22]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[23] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[23]_1 ),
        .Q(virtual_sw[23]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[24] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[24]_0 ),
        .Q(virtual_sw[24]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[25] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[25]_0 ),
        .Q(virtual_sw[25]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[26] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[26]_0 ),
        .Q(virtual_sw[26]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[27] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[27]_0 ),
        .Q(virtual_sw[27]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[28] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[28]_1 ),
        .Q(virtual_sw[28]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[29] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[29]_1 ),
        .Q(virtual_sw[29]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[2]_0 ),
        .Q(virtual_sw[2]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[30] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[30]_1 ),
        .Q(virtual_sw[30]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[31] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[31]_1 ),
        .Q(virtual_sw[31]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[3] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[3]_0 ),
        .Q(virtual_sw[3]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[4] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[4]_0 ),
        .Q(virtual_sw[4]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[5] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[5]_0 ),
        .Q(virtual_sw[5]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[6] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[6]_0 ),
        .Q(virtual_sw[6]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[7] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[7]_0 ),
        .Q(virtual_sw[7]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[8] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[8]_0 ),
        .Q(virtual_sw[8]));
  FDCE #(
    .INIT(1'b0)) 
    \sw_reg[9] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(\sw_reg[9]_0 ),
        .Q(virtual_sw[9]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \tx_data[0]_i_1 
       (.I0(\status_buffer_reg[17]_13 [0]),
        .I1(\status_buffer_reg[16]_12 [0]),
        .I2(\send_cnt_reg_n_0_[4] ),
        .I3(\tx_data[0]_i_2_n_0 ),
        .I4(\tx_data[7]_i_3_n_0 ),
        .I5(\tx_data_reg[0]_i_3_n_0 ),
        .O(status_buffer[0]));
  LUT6 #(
    .INIT(64'hE200FFFFE2000000)) 
    \tx_data[0]_i_2 
       (.I0(\status_buffer_reg[14]_10 [0]),
        .I1(\send_cnt_reg_n_0_[0] ),
        .I2(\status_buffer_reg[15]_11 [0]),
        .I3(\send_cnt_reg_n_0_[1] ),
        .I4(\send_cnt_reg_n_0_[2] ),
        .I5(\tx_data[0]_i_4_n_0 ),
        .O(\tx_data[0]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h00E2)) 
    \tx_data[0]_i_4 
       (.I0(\status_buffer_reg[8]_8 [0]),
        .I1(\send_cnt_reg_n_0_[0] ),
        .I2(\status_buffer_reg[9]_9 [0]),
        .I3(\send_cnt_reg_n_0_[1] ),
        .O(\tx_data[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \tx_data[0]_i_5 
       (.I0(\status_buffer_reg[3]_3 [0]),
        .I1(\status_buffer_reg[2]_2 [0]),
        .I2(\send_cnt_reg_n_0_[1] ),
        .I3(\status_buffer_reg[1]_0 [0]),
        .I4(\send_cnt_reg_n_0_[0] ),
        .I5(\status_buffer_reg[0]_1 [0]),
        .O(\tx_data[0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \tx_data[0]_i_6 
       (.I0(\status_buffer_reg[7]_7 [0]),
        .I1(\status_buffer_reg[6]_6 [0]),
        .I2(\send_cnt_reg_n_0_[1] ),
        .I3(\status_buffer_reg[5]_5 [0]),
        .I4(\send_cnt_reg_n_0_[0] ),
        .I5(\status_buffer_reg[4]_4 [0]),
        .O(\tx_data[0]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \tx_data[1]_i_1 
       (.I0(\status_buffer_reg[17]_13 [1]),
        .I1(\status_buffer_reg[16]_12 [1]),
        .I2(\send_cnt_reg_n_0_[4] ),
        .I3(\tx_data[1]_i_2_n_0 ),
        .I4(\tx_data[7]_i_3_n_0 ),
        .I5(\tx_data_reg[1]_i_3_n_0 ),
        .O(status_buffer[1]));
  LUT6 #(
    .INIT(64'hE200FFFFE2000000)) 
    \tx_data[1]_i_2 
       (.I0(\status_buffer_reg[14]_10 [1]),
        .I1(\send_cnt_reg_n_0_[0] ),
        .I2(\status_buffer_reg[15]_11 [1]),
        .I3(\send_cnt_reg_n_0_[1] ),
        .I4(\send_cnt_reg_n_0_[2] ),
        .I5(\tx_data[1]_i_4_n_0 ),
        .O(\tx_data[1]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h00E2)) 
    \tx_data[1]_i_4 
       (.I0(\status_buffer_reg[8]_8 [1]),
        .I1(\send_cnt_reg_n_0_[0] ),
        .I2(\status_buffer_reg[9]_9 [1]),
        .I3(\send_cnt_reg_n_0_[1] ),
        .O(\tx_data[1]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \tx_data[1]_i_5 
       (.I0(\status_buffer_reg[3]_3 [1]),
        .I1(\status_buffer_reg[2]_2 [1]),
        .I2(\send_cnt_reg_n_0_[1] ),
        .I3(\status_buffer_reg[1]_0 [1]),
        .I4(\send_cnt_reg_n_0_[0] ),
        .I5(\status_buffer_reg[0]_1 [1]),
        .O(\tx_data[1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \tx_data[1]_i_6 
       (.I0(\status_buffer_reg[7]_7 [1]),
        .I1(\status_buffer_reg[6]_6 [1]),
        .I2(\send_cnt_reg_n_0_[1] ),
        .I3(\status_buffer_reg[5]_5 [1]),
        .I4(\send_cnt_reg_n_0_[0] ),
        .I5(\status_buffer_reg[4]_4 [1]),
        .O(\tx_data[1]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \tx_data[2]_i_1 
       (.I0(\status_buffer_reg[17]_13 [2]),
        .I1(\status_buffer_reg[16]_12 [2]),
        .I2(\send_cnt_reg_n_0_[4] ),
        .I3(\tx_data[2]_i_2_n_0 ),
        .I4(\tx_data[7]_i_3_n_0 ),
        .I5(\tx_data_reg[2]_i_3_n_0 ),
        .O(status_buffer[2]));
  LUT6 #(
    .INIT(64'hE200FFFFE2000000)) 
    \tx_data[2]_i_2 
       (.I0(\status_buffer_reg[14]_10 [2]),
        .I1(\send_cnt_reg_n_0_[0] ),
        .I2(\status_buffer_reg[15]_11 [2]),
        .I3(\send_cnt_reg_n_0_[1] ),
        .I4(\send_cnt_reg_n_0_[2] ),
        .I5(\tx_data[2]_i_4_n_0 ),
        .O(\tx_data[2]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h00E2)) 
    \tx_data[2]_i_4 
       (.I0(\status_buffer_reg[8]_8 [2]),
        .I1(\send_cnt_reg_n_0_[0] ),
        .I2(\status_buffer_reg[9]_9 [2]),
        .I3(\send_cnt_reg_n_0_[1] ),
        .O(\tx_data[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \tx_data[2]_i_5 
       (.I0(\status_buffer_reg[3]_3 [2]),
        .I1(\status_buffer_reg[1]_0 [0]),
        .I2(\send_cnt_reg_n_0_[1] ),
        .I3(\status_buffer_reg[1]_0 [2]),
        .I4(\send_cnt_reg_n_0_[0] ),
        .I5(\status_buffer_reg[0]_1 [2]),
        .O(\tx_data[2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \tx_data[2]_i_6 
       (.I0(\status_buffer_reg[7]_7 [2]),
        .I1(\status_buffer_reg[6]_6 [2]),
        .I2(\send_cnt_reg_n_0_[1] ),
        .I3(\status_buffer_reg[5]_5 [2]),
        .I4(\send_cnt_reg_n_0_[0] ),
        .I5(\status_buffer_reg[4]_4 [2]),
        .O(\tx_data[2]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \tx_data[3]_i_1 
       (.I0(\status_buffer_reg[17]_13 [3]),
        .I1(\status_buffer_reg[16]_12 [3]),
        .I2(\send_cnt_reg_n_0_[4] ),
        .I3(\tx_data[3]_i_2_n_0 ),
        .I4(\tx_data[7]_i_3_n_0 ),
        .I5(\tx_data_reg[3]_i_3_n_0 ),
        .O(status_buffer[3]));
  LUT6 #(
    .INIT(64'hE200FFFFE2000000)) 
    \tx_data[3]_i_2 
       (.I0(\status_buffer_reg[14]_10 [3]),
        .I1(\send_cnt_reg_n_0_[0] ),
        .I2(\status_buffer_reg[15]_11 [3]),
        .I3(\send_cnt_reg_n_0_[1] ),
        .I4(\send_cnt_reg_n_0_[2] ),
        .I5(\tx_data[3]_i_4_n_0 ),
        .O(\tx_data[3]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h00E2)) 
    \tx_data[3]_i_4 
       (.I0(\status_buffer_reg[8]_8 [3]),
        .I1(\send_cnt_reg_n_0_[0] ),
        .I2(\status_buffer_reg[9]_9 [3]),
        .I3(\send_cnt_reg_n_0_[1] ),
        .O(\tx_data[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \tx_data[3]_i_5 
       (.I0(\status_buffer_reg[3]_3 [3]),
        .I1(\status_buffer_reg[1]_0 [1]),
        .I2(\send_cnt_reg_n_0_[1] ),
        .I3(\status_buffer_reg[1]_0 [3]),
        .I4(\send_cnt_reg_n_0_[0] ),
        .I5(\status_buffer_reg[0]_1 [3]),
        .O(\tx_data[3]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \tx_data[3]_i_6 
       (.I0(\status_buffer_reg[7]_7 [3]),
        .I1(\status_buffer_reg[6]_6 [3]),
        .I2(\send_cnt_reg_n_0_[1] ),
        .I3(\status_buffer_reg[4]_4 [3]),
        .I4(\send_cnt_reg_n_0_[0] ),
        .O(\tx_data[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \tx_data[4]_i_1 
       (.I0(\status_buffer_reg[17]_13 [4]),
        .I1(\status_buffer_reg[16]_12 [4]),
        .I2(\send_cnt_reg_n_0_[4] ),
        .I3(\tx_data[4]_i_2_n_0 ),
        .I4(\tx_data[7]_i_3_n_0 ),
        .I5(\tx_data_reg[4]_i_3_n_0 ),
        .O(status_buffer[4]));
  LUT6 #(
    .INIT(64'hE200FFFFE2000000)) 
    \tx_data[4]_i_2 
       (.I0(\status_buffer_reg[14]_10 [4]),
        .I1(\send_cnt_reg_n_0_[0] ),
        .I2(\status_buffer_reg[15]_11 [4]),
        .I3(\send_cnt_reg_n_0_[1] ),
        .I4(\send_cnt_reg_n_0_[2] ),
        .I5(\tx_data[4]_i_4_n_0 ),
        .O(\tx_data[4]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h00E2)) 
    \tx_data[4]_i_4 
       (.I0(\status_buffer_reg[8]_8 [4]),
        .I1(\send_cnt_reg_n_0_[0] ),
        .I2(\status_buffer_reg[9]_9 [4]),
        .I3(\send_cnt_reg_n_0_[1] ),
        .O(\tx_data[4]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \tx_data[4]_i_5 
       (.I0(\status_buffer_reg[1]_0 [0]),
        .I1(\status_buffer_reg[2]_2 [4]),
        .I2(\send_cnt_reg_n_0_[1] ),
        .I3(\status_buffer_reg[1]_0 [4]),
        .I4(\send_cnt_reg_n_0_[0] ),
        .I5(\status_buffer_reg[0]_1 [4]),
        .O(\tx_data[4]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \tx_data[4]_i_6 
       (.I0(\status_buffer_reg[7]_7 [4]),
        .I1(\status_buffer_reg[6]_6 [4]),
        .I2(\send_cnt_reg_n_0_[1] ),
        .I3(\status_buffer_reg[4]_4 [4]),
        .I4(\send_cnt_reg_n_0_[0] ),
        .O(\tx_data[4]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \tx_data[5]_i_1 
       (.I0(\status_buffer_reg[17]_13 [5]),
        .I1(\status_buffer_reg[16]_12 [5]),
        .I2(\send_cnt_reg_n_0_[4] ),
        .I3(\tx_data[5]_i_2_n_0 ),
        .I4(\tx_data[7]_i_3_n_0 ),
        .I5(\tx_data_reg[5]_i_3_n_0 ),
        .O(status_buffer[5]));
  LUT6 #(
    .INIT(64'hE200FFFFE2000000)) 
    \tx_data[5]_i_2 
       (.I0(\status_buffer_reg[14]_10 [5]),
        .I1(\send_cnt_reg_n_0_[0] ),
        .I2(\status_buffer_reg[15]_11 [5]),
        .I3(\send_cnt_reg_n_0_[1] ),
        .I4(\send_cnt_reg_n_0_[2] ),
        .I5(\tx_data[5]_i_4_n_0 ),
        .O(\tx_data[5]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h00E2)) 
    \tx_data[5]_i_4 
       (.I0(\status_buffer_reg[8]_8 [5]),
        .I1(\send_cnt_reg_n_0_[0] ),
        .I2(\status_buffer_reg[9]_9 [5]),
        .I3(\send_cnt_reg_n_0_[1] ),
        .O(\tx_data[5]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \tx_data[5]_i_5 
       (.I0(\status_buffer_reg[1]_0 [1]),
        .I1(\status_buffer_reg[2]_2 [5]),
        .I2(\send_cnt_reg_n_0_[1] ),
        .I3(\status_buffer_reg[1]_0 [5]),
        .I4(\send_cnt_reg_n_0_[0] ),
        .I5(\status_buffer_reg[0]_1 [5]),
        .O(\tx_data[5]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \tx_data[5]_i_6 
       (.I0(\status_buffer_reg[7]_7 [5]),
        .I1(\status_buffer_reg[6]_6 [5]),
        .I2(\send_cnt_reg_n_0_[1] ),
        .I3(\status_buffer_reg[4]_4 [5]),
        .I4(\send_cnt_reg_n_0_[0] ),
        .O(\tx_data[5]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \tx_data[6]_i_1 
       (.I0(\status_buffer_reg[17]_13 [6]),
        .I1(\status_buffer_reg[16]_12 [6]),
        .I2(\send_cnt_reg_n_0_[4] ),
        .I3(\tx_data[6]_i_2_n_0 ),
        .I4(\tx_data[7]_i_3_n_0 ),
        .I5(\tx_data_reg[6]_i_3_n_0 ),
        .O(status_buffer[6]));
  LUT6 #(
    .INIT(64'hE200FFFFE2000000)) 
    \tx_data[6]_i_2 
       (.I0(\status_buffer_reg[14]_10 [6]),
        .I1(\send_cnt_reg_n_0_[0] ),
        .I2(\status_buffer_reg[15]_11 [6]),
        .I3(\send_cnt_reg_n_0_[1] ),
        .I4(\send_cnt_reg_n_0_[2] ),
        .I5(\tx_data[6]_i_4_n_0 ),
        .O(\tx_data[6]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h00E2)) 
    \tx_data[6]_i_4 
       (.I0(\status_buffer_reg[8]_8 [6]),
        .I1(\send_cnt_reg_n_0_[0] ),
        .I2(\status_buffer_reg[9]_9 [6]),
        .I3(\send_cnt_reg_n_0_[1] ),
        .O(\tx_data[6]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \tx_data[6]_i_5 
       (.I0(\status_buffer_reg[3]_3 [6]),
        .I1(\status_buffer_reg[2]_2 [6]),
        .I2(\send_cnt_reg_n_0_[1] ),
        .I3(\status_buffer_reg[1]_0 [6]),
        .I4(\send_cnt_reg_n_0_[0] ),
        .I5(\status_buffer_reg[0]_1 [6]),
        .O(\tx_data[6]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \tx_data[6]_i_6 
       (.I0(\status_buffer_reg[7]_7 [6]),
        .I1(\status_buffer_reg[6]_6 [6]),
        .I2(\send_cnt_reg_n_0_[1] ),
        .I3(\status_buffer_reg[1]_0 [0]),
        .I4(\send_cnt_reg_n_0_[0] ),
        .O(\tx_data[6]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \tx_data[7]_i_1 
       (.I0(\status_buffer_reg[17]_13 [7]),
        .I1(\status_buffer_reg[16]_12 [7]),
        .I2(\send_cnt_reg_n_0_[4] ),
        .I3(\tx_data[7]_i_2_n_0 ),
        .I4(\tx_data[7]_i_3_n_0 ),
        .I5(\tx_data_reg[7]_i_4_n_0 ),
        .O(status_buffer[7]));
  LUT6 #(
    .INIT(64'hE200FFFFE2000000)) 
    \tx_data[7]_i_2 
       (.I0(\status_buffer_reg[14]_10 [7]),
        .I1(\send_cnt_reg_n_0_[0] ),
        .I2(\status_buffer_reg[15]_11 [7]),
        .I3(\send_cnt_reg_n_0_[1] ),
        .I4(\send_cnt_reg_n_0_[2] ),
        .I5(\tx_data[7]_i_5_n_0 ),
        .O(\tx_data[7]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_data[7]_i_3 
       (.I0(\send_cnt_reg_n_0_[0] ),
        .I1(\send_cnt_reg_n_0_[4] ),
        .I2(\send_cnt_reg_n_0_[3] ),
        .O(\tx_data[7]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h00E2)) 
    \tx_data[7]_i_5 
       (.I0(\status_buffer_reg[8]_8 [7]),
        .I1(\send_cnt_reg_n_0_[0] ),
        .I2(\status_buffer_reg[9]_9 [7]),
        .I3(\send_cnt_reg_n_0_[1] ),
        .O(\tx_data[7]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \tx_data[7]_i_6 
       (.I0(\status_buffer_reg[3]_3 [7]),
        .I1(\status_buffer_reg[2]_2 [7]),
        .I2(\send_cnt_reg_n_0_[1] ),
        .I3(\status_buffer_reg[1]_0 [7]),
        .I4(\send_cnt_reg_n_0_[0] ),
        .I5(\status_buffer_reg[0]_1 [7]),
        .O(\tx_data[7]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \tx_data[7]_i_7 
       (.I0(\status_buffer_reg[7]_7 [7]),
        .I1(\status_buffer_reg[6]_6 [7]),
        .I2(\send_cnt_reg_n_0_[1] ),
        .I3(\status_buffer_reg[1]_0 [1]),
        .I4(\send_cnt_reg_n_0_[0] ),
        .O(\tx_data[7]_i_7_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \tx_data_reg[0] 
       (.C(CLK),
        .CE(tx_start_next),
        .CLR(\rst_shift_reg[5] ),
        .D(status_buffer[0]),
        .Q(\tx_data_reg[7]_0 [0]));
  MUXF7 \tx_data_reg[0]_i_3 
       (.I0(\tx_data[0]_i_5_n_0 ),
        .I1(\tx_data[0]_i_6_n_0 ),
        .O(\tx_data_reg[0]_i_3_n_0 ),
        .S(\send_cnt_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \tx_data_reg[1] 
       (.C(CLK),
        .CE(tx_start_next),
        .CLR(\rst_shift_reg[5] ),
        .D(status_buffer[1]),
        .Q(\tx_data_reg[7]_0 [1]));
  MUXF7 \tx_data_reg[1]_i_3 
       (.I0(\tx_data[1]_i_5_n_0 ),
        .I1(\tx_data[1]_i_6_n_0 ),
        .O(\tx_data_reg[1]_i_3_n_0 ),
        .S(\send_cnt_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \tx_data_reg[2] 
       (.C(CLK),
        .CE(tx_start_next),
        .CLR(\rst_shift_reg[5] ),
        .D(status_buffer[2]),
        .Q(\tx_data_reg[7]_0 [2]));
  MUXF7 \tx_data_reg[2]_i_3 
       (.I0(\tx_data[2]_i_5_n_0 ),
        .I1(\tx_data[2]_i_6_n_0 ),
        .O(\tx_data_reg[2]_i_3_n_0 ),
        .S(\send_cnt_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \tx_data_reg[3] 
       (.C(CLK),
        .CE(tx_start_next),
        .CLR(\rst_shift_reg[5] ),
        .D(status_buffer[3]),
        .Q(\tx_data_reg[7]_0 [3]));
  MUXF7 \tx_data_reg[3]_i_3 
       (.I0(\tx_data[3]_i_5_n_0 ),
        .I1(\tx_data[3]_i_6_n_0 ),
        .O(\tx_data_reg[3]_i_3_n_0 ),
        .S(\send_cnt_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \tx_data_reg[4] 
       (.C(CLK),
        .CE(tx_start_next),
        .CLR(\rst_shift_reg[5] ),
        .D(status_buffer[4]),
        .Q(\tx_data_reg[7]_0 [4]));
  MUXF7 \tx_data_reg[4]_i_3 
       (.I0(\tx_data[4]_i_5_n_0 ),
        .I1(\tx_data[4]_i_6_n_0 ),
        .O(\tx_data_reg[4]_i_3_n_0 ),
        .S(\send_cnt_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \tx_data_reg[5] 
       (.C(CLK),
        .CE(tx_start_next),
        .CLR(\rst_shift_reg[5] ),
        .D(status_buffer[5]),
        .Q(\tx_data_reg[7]_0 [5]));
  MUXF7 \tx_data_reg[5]_i_3 
       (.I0(\tx_data[5]_i_5_n_0 ),
        .I1(\tx_data[5]_i_6_n_0 ),
        .O(\tx_data_reg[5]_i_3_n_0 ),
        .S(\send_cnt_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \tx_data_reg[6] 
       (.C(CLK),
        .CE(tx_start_next),
        .CLR(\rst_shift_reg[5] ),
        .D(status_buffer[6]),
        .Q(\tx_data_reg[7]_0 [6]));
  MUXF7 \tx_data_reg[6]_i_3 
       (.I0(\tx_data[6]_i_5_n_0 ),
        .I1(\tx_data[6]_i_6_n_0 ),
        .O(\tx_data_reg[6]_i_3_n_0 ),
        .S(\send_cnt_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \tx_data_reg[7] 
       (.C(CLK),
        .CE(tx_start_next),
        .CLR(\rst_shift_reg[5] ),
        .D(status_buffer[7]),
        .Q(\tx_data_reg[7]_0 [7]));
  MUXF7 \tx_data_reg[7]_i_4 
       (.I0(\tx_data[7]_i_6_n_0 ),
        .I1(\tx_data[7]_i_7_n_0 ),
        .O(\tx_data_reg[7]_i_4_n_0 ),
        .S(\send_cnt_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    tx_start_d_reg
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(tx_start),
        .Q(tx_start_d));
  LUT3 #(
    .INIT(8'h04)) 
    tx_start_i_1
       (.I0(current_state[1]),
        .I1(current_state[0]),
        .I2(tx_busy),
        .O(tx_start_next));
  FDCE #(
    .INIT(1'b0)) 
    tx_start_reg
       (.C(CLK),
        .CE(1'b1),
        .CLR(\rst_shift_reg[5] ),
        .D(tx_start_next),
        .Q(tx_start));
  LUT5 #(
    .INIT(32'hF000AACC)) 
    \virtual_led_OBUF[10]_inst_i_1 
       (.I0(last_wb_value[5]),
        .I1(\status_buffer_reg[17][7]_0 [7]),
        .I2(virtual_sw[10]),
        .I3(virtual_key[1]),
        .I4(virtual_key[2]),
        .O(virtual_led_OBUF[3]));
  LUT5 #(
    .INIT(32'hF000AACC)) 
    \virtual_led_OBUF[11]_inst_i_1 
       (.I0(last_wb_value[6]),
        .I1(\status_buffer_reg[17][7]_0 [8]),
        .I2(virtual_sw[11]),
        .I3(virtual_key[1]),
        .I4(virtual_key[2]),
        .O(virtual_led_OBUF[4]));
  LUT5 #(
    .INIT(32'hF000AACC)) 
    \virtual_led_OBUF[12]_inst_i_1 
       (.I0(last_wb_value[7]),
        .I1(\status_buffer_reg[17][7]_0 [9]),
        .I2(virtual_sw[12]),
        .I3(virtual_key[1]),
        .I4(virtual_key[2]),
        .O(virtual_led_OBUF[5]));
  LUT5 #(
    .INIT(32'hF000AACC)) 
    \virtual_led_OBUF[13]_inst_i_1 
       (.I0(last_wb_value[8]),
        .I1(\status_buffer_reg[17][7]_0 [10]),
        .I2(virtual_sw[13]),
        .I3(virtual_key[1]),
        .I4(virtual_key[2]),
        .O(virtual_led_OBUF[6]));
  LUT5 #(
    .INIT(32'hF000AACC)) 
    \virtual_led_OBUF[14]_inst_i_1 
       (.I0(last_wb_value[9]),
        .I1(\status_buffer_reg[17][7]_0 [11]),
        .I2(virtual_sw[14]),
        .I3(virtual_key[1]),
        .I4(virtual_key[2]),
        .O(virtual_led_OBUF[7]));
  LUT5 #(
    .INIT(32'hF000AACC)) 
    \virtual_led_OBUF[15]_inst_i_1 
       (.I0(last_wb_value[10]),
        .I1(\status_buffer_reg[17][7]_0 [12]),
        .I2(virtual_sw[15]),
        .I3(virtual_key[1]),
        .I4(virtual_key[2]),
        .O(virtual_led_OBUF[8]));
  LUT5 #(
    .INIT(32'hF000AACC)) 
    \virtual_led_OBUF[16]_inst_i_1 
       (.I0(last_wb_value[11]),
        .I1(\status_buffer_reg[17][7]_0 [13]),
        .I2(virtual_sw[16]),
        .I3(virtual_key[1]),
        .I4(virtual_key[2]),
        .O(virtual_led_OBUF[9]));
  LUT5 #(
    .INIT(32'hF000AACC)) 
    \virtual_led_OBUF[17]_inst_i_1 
       (.I0(last_wb_value[12]),
        .I1(\status_buffer_reg[17][7]_0 [14]),
        .I2(virtual_sw[17]),
        .I3(virtual_key[1]),
        .I4(virtual_key[2]),
        .O(virtual_led_OBUF[10]));
  LUT5 #(
    .INIT(32'hF000AACC)) 
    \virtual_led_OBUF[18]_inst_i_1 
       (.I0(last_wb_value[13]),
        .I1(\status_buffer_reg[17][7]_0 [15]),
        .I2(virtual_sw[18]),
        .I3(virtual_key[1]),
        .I4(virtual_key[2]),
        .O(virtual_led_OBUF[11]));
  LUT5 #(
    .INIT(32'hF000AACC)) 
    \virtual_led_OBUF[19]_inst_i_1 
       (.I0(last_wb_value[14]),
        .I1(\status_buffer_reg[17][7]_0 [16]),
        .I2(virtual_sw[19]),
        .I3(virtual_key[1]),
        .I4(virtual_key[2]),
        .O(virtual_led_OBUF[12]));
  LUT5 #(
    .INIT(32'hF000AACC)) 
    \virtual_led_OBUF[20]_inst_i_1 
       (.I0(last_wb_value[15]),
        .I1(\status_buffer_reg[17][7]_0 [17]),
        .I2(virtual_sw[20]),
        .I3(virtual_key[1]),
        .I4(virtual_key[2]),
        .O(virtual_led_OBUF[13]));
  LUT5 #(
    .INIT(32'hF000AACC)) 
    \virtual_led_OBUF[21]_inst_i_1 
       (.I0(last_wb_value[16]),
        .I1(\status_buffer_reg[17][7]_0 [18]),
        .I2(virtual_sw[21]),
        .I3(virtual_key[1]),
        .I4(virtual_key[2]),
        .O(virtual_led_OBUF[14]));
  LUT5 #(
    .INIT(32'hF000AACC)) 
    \virtual_led_OBUF[22]_inst_i_1 
       (.I0(last_wb_value[17]),
        .I1(\status_buffer_reg[17][7]_0 [19]),
        .I2(virtual_sw[22]),
        .I3(virtual_key[1]),
        .I4(virtual_key[2]),
        .O(virtual_led_OBUF[15]));
  LUT5 #(
    .INIT(32'hF000AACC)) 
    \virtual_led_OBUF[23]_inst_i_1 
       (.I0(last_wb_value[18]),
        .I1(\status_buffer_reg[17][7]_0 [20]),
        .I2(virtual_sw[23]),
        .I3(virtual_key[1]),
        .I4(virtual_key[2]),
        .O(virtual_led_OBUF[16]));
  LUT5 #(
    .INIT(32'hF000AACC)) 
    \virtual_led_OBUF[24]_inst_i_1 
       (.I0(last_wb_value[19]),
        .I1(\status_buffer_reg[17][7]_0 [21]),
        .I2(virtual_sw[24]),
        .I3(virtual_key[1]),
        .I4(virtual_key[2]),
        .O(virtual_led_OBUF[17]));
  LUT5 #(
    .INIT(32'hF000AACC)) 
    \virtual_led_OBUF[25]_inst_i_1 
       (.I0(last_wb_value[20]),
        .I1(\status_buffer_reg[17][7]_0 [22]),
        .I2(virtual_sw[25]),
        .I3(virtual_key[1]),
        .I4(virtual_key[2]),
        .O(virtual_led_OBUF[18]));
  LUT5 #(
    .INIT(32'hF000AACC)) 
    \virtual_led_OBUF[26]_inst_i_1 
       (.I0(last_wb_value[21]),
        .I1(\status_buffer_reg[17][7]_0 [23]),
        .I2(virtual_sw[26]),
        .I3(virtual_key[1]),
        .I4(virtual_key[2]),
        .O(virtual_led_OBUF[19]));
  LUT5 #(
    .INIT(32'hF000AACC)) 
    \virtual_led_OBUF[27]_inst_i_1 
       (.I0(last_wb_value[22]),
        .I1(\status_buffer_reg[17][7]_0 [24]),
        .I2(virtual_sw[27]),
        .I3(virtual_key[1]),
        .I4(virtual_key[2]),
        .O(virtual_led_OBUF[20]));
  LUT5 #(
    .INIT(32'hF000AACC)) 
    \virtual_led_OBUF[28]_inst_i_1 
       (.I0(last_wb_value[23]),
        .I1(\status_buffer_reg[17][7]_0 [25]),
        .I2(virtual_sw[28]),
        .I3(virtual_key[1]),
        .I4(virtual_key[2]),
        .O(virtual_led_OBUF[21]));
  LUT5 #(
    .INIT(32'hF000AACC)) 
    \virtual_led_OBUF[29]_inst_i_1 
       (.I0(last_wb_value[24]),
        .I1(\status_buffer_reg[17][7]_0 [26]),
        .I2(virtual_sw[29]),
        .I3(virtual_key[1]),
        .I4(virtual_key[2]),
        .O(virtual_led_OBUF[22]));
  LUT5 #(
    .INIT(32'hF000AACC)) 
    \virtual_led_OBUF[30]_inst_i_1 
       (.I0(last_wb_value[25]),
        .I1(\status_buffer_reg[17][7]_0 [27]),
        .I2(virtual_sw[30]),
        .I3(virtual_key[1]),
        .I4(virtual_key[2]),
        .O(virtual_led_OBUF[23]));
  LUT5 #(
    .INIT(32'hF000AACC)) 
    \virtual_led_OBUF[31]_inst_i_1 
       (.I0(last_wb_value[26]),
        .I1(\status_buffer_reg[17][7]_0 [28]),
        .I2(virtual_sw[31]),
        .I3(virtual_key[1]),
        .I4(virtual_key[2]),
        .O(virtual_led_OBUF[24]));
  LUT5 #(
    .INIT(32'hAAAAAEAA)) 
    \virtual_led_OBUF[6]_inst_i_1 
       (.I0(\virtual_led_OBUF[6]_inst_i_2_n_0 ),
        .I1(active),
        .I2(virtual_key[1]),
        .I3(virtual_key[2]),
        .I4(\status_buffer_reg[14][6]_0 ),
        .O(virtual_led_OBUF[0]));
  LUT5 #(
    .INIT(32'hAA00CCF0)) 
    \virtual_led_OBUF[6]_inst_i_2 
       (.I0(virtual_sw[6]),
        .I1(last_wb_value[1]),
        .I2(\status_buffer_reg[17][7]_0 [3]),
        .I3(virtual_key[1]),
        .I4(virtual_key[2]),
        .O(\virtual_led_OBUF[6]_inst_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hF000AACC)) 
    \virtual_led_OBUF[8]_inst_i_1 
       (.I0(last_wb_value[3]),
        .I1(\status_buffer_reg[17][7]_0 [5]),
        .I2(virtual_sw[8]),
        .I3(virtual_key[1]),
        .I4(virtual_key[2]),
        .O(virtual_led_OBUF[1]));
  LUT5 #(
    .INIT(32'hF000AACC)) 
    \virtual_led_OBUF[9]_inst_i_1 
       (.I0(last_wb_value[4]),
        .I1(\status_buffer_reg[17][7]_0 [6]),
        .I2(virtual_sw[9]),
        .I3(virtual_key[1]),
        .I4(virtual_key[2]),
        .O(virtual_led_OBUF[2]));
  LUT4 #(
    .INIT(16'hBE7B)) 
    \virtual_seg_OBUF[0]_inst_i_1 
       (.I0(\student_top_inst/seg_driver/digit1__3 [1]),
        .I1(\status_buffer_reg[0][0]_0 ),
        .I2(\student_top_inst/seg_driver/digit1__3 [3]),
        .I3(\student_top_inst/seg_driver/digit1__3 [2]),
        .O(D[0]));
  LUT5 #(
    .INIT(32'h000CA000)) 
    \virtual_seg_OBUF[16]_inst_i_10 
       (.I0(virtual_sw[12]),
        .I1(\status_buffer_reg[17][7]_0 [5]),
        .I2(virtual_key[2]),
        .I3(virtual_key[1]),
        .I4(virtual_seg_OBUF[1]),
        .O(\sw_reg[12]_0 ));
  LUT5 #(
    .INIT(32'h000CA000)) 
    \virtual_seg_OBUF[16]_inst_i_11 
       (.I0(virtual_sw[14]),
        .I1(\status_buffer_reg[17][7]_0 [7]),
        .I2(virtual_key[2]),
        .I3(virtual_key[1]),
        .I4(virtual_seg_OBUF[1]),
        .O(\sw_reg[14]_0 ));
  LUT5 #(
    .INIT(32'h000CA000)) 
    \virtual_seg_OBUF[16]_inst_i_12 
       (.I0(virtual_sw[13]),
        .I1(\status_buffer_reg[17][7]_0 [6]),
        .I2(virtual_key[2]),
        .I3(virtual_key[1]),
        .I4(virtual_seg_OBUF[1]),
        .O(\sw_reg[13]_0 ));
  LUT5 #(
    .INIT(32'h000CA000)) 
    \virtual_seg_OBUF[16]_inst_i_13 
       (.I0(virtual_sw[15]),
        .I1(\status_buffer_reg[17][7]_0 [8]),
        .I2(virtual_key[2]),
        .I3(virtual_key[1]),
        .I4(virtual_seg_OBUF[1]),
        .O(\sw_reg[15]_0 ));
  LUT4 #(
    .INIT(16'h35D7)) 
    \virtual_seg_OBUF[1]_inst_i_1 
       (.I0(\student_top_inst/seg_driver/digit1__3 [2]),
        .I1(\student_top_inst/seg_driver/digit1__3 [1]),
        .I2(\status_buffer_reg[0][0]_0 ),
        .I3(\student_top_inst/seg_driver/digit1__3 [3]),
        .O(D[1]));
  LUT5 #(
    .INIT(32'h000CA000)) 
    \virtual_seg_OBUF[26]_inst_i_10 
       (.I0(virtual_sw[20]),
        .I1(\status_buffer_reg[17][7]_0 [13]),
        .I2(virtual_key[2]),
        .I3(virtual_key[1]),
        .I4(virtual_seg_OBUF[1]),
        .O(\sw_reg[20]_0 ));
  LUT5 #(
    .INIT(32'h000CA000)) 
    \virtual_seg_OBUF[26]_inst_i_11 
       (.I0(virtual_sw[22]),
        .I1(\status_buffer_reg[17][7]_0 [15]),
        .I2(virtual_key[2]),
        .I3(virtual_key[1]),
        .I4(virtual_seg_OBUF[1]),
        .O(\sw_reg[22]_0 ));
  LUT5 #(
    .INIT(32'h000CA000)) 
    \virtual_seg_OBUF[26]_inst_i_12 
       (.I0(virtual_sw[21]),
        .I1(\status_buffer_reg[17][7]_0 [14]),
        .I2(virtual_key[2]),
        .I3(virtual_key[1]),
        .I4(virtual_seg_OBUF[1]),
        .O(\sw_reg[21]_0 ));
  LUT5 #(
    .INIT(32'h000CA000)) 
    \virtual_seg_OBUF[26]_inst_i_13 
       (.I0(virtual_sw[23]),
        .I1(\status_buffer_reg[17][7]_0 [16]),
        .I2(virtual_key[2]),
        .I3(virtual_key[1]),
        .I4(virtual_seg_OBUF[1]),
        .O(\sw_reg[23]_0 ));
  LUT4 #(
    .INIT(16'h7F67)) 
    \virtual_seg_OBUF[2]_inst_i_1 
       (.I0(\student_top_inst/seg_driver/digit1__3 [2]),
        .I1(\student_top_inst/seg_driver/digit1__3 [3]),
        .I2(\student_top_inst/seg_driver/digit1__3 [1]),
        .I3(\status_buffer_reg[0][0]_0 ),
        .O(D[2]));
  LUT5 #(
    .INIT(32'h000CA000)) 
    \virtual_seg_OBUF[36]_inst_i_10 
       (.I0(virtual_sw[28]),
        .I1(\status_buffer_reg[17][7]_0 [21]),
        .I2(virtual_key[2]),
        .I3(virtual_key[1]),
        .I4(virtual_seg_OBUF[1]),
        .O(\sw_reg[28]_0 ));
  LUT5 #(
    .INIT(32'h000CA000)) 
    \virtual_seg_OBUF[36]_inst_i_11 
       (.I0(virtual_sw[30]),
        .I1(\status_buffer_reg[17][7]_0 [23]),
        .I2(virtual_key[2]),
        .I3(virtual_key[1]),
        .I4(virtual_seg_OBUF[1]),
        .O(\sw_reg[30]_0 ));
  LUT5 #(
    .INIT(32'h000CA000)) 
    \virtual_seg_OBUF[36]_inst_i_12 
       (.I0(virtual_sw[29]),
        .I1(\status_buffer_reg[17][7]_0 [22]),
        .I2(virtual_key[2]),
        .I3(virtual_key[1]),
        .I4(virtual_seg_OBUF[1]),
        .O(\sw_reg[29]_0 ));
  LUT5 #(
    .INIT(32'h000CA000)) 
    \virtual_seg_OBUF[36]_inst_i_13 
       (.I0(virtual_sw[31]),
        .I1(\status_buffer_reg[17][7]_0 [24]),
        .I2(virtual_key[2]),
        .I3(virtual_key[1]),
        .I4(virtual_seg_OBUF[1]),
        .O(\sw_reg[31]_0 ));
  LUT4 #(
    .INIT(16'h3EE7)) 
    \virtual_seg_OBUF[3]_inst_i_1 
       (.I0(\student_top_inst/seg_driver/digit1__3 [3]),
        .I1(\student_top_inst/seg_driver/digit1__3 [1]),
        .I2(\status_buffer_reg[0][0]_0 ),
        .I3(\student_top_inst/seg_driver/digit1__3 [2]),
        .O(D[3]));
  LUT4 #(
    .INIT(16'hF4D5)) 
    \virtual_seg_OBUF[4]_inst_i_1 
       (.I0(\status_buffer_reg[0][0]_0 ),
        .I1(\student_top_inst/seg_driver/digit1__3 [1]),
        .I2(\student_top_inst/seg_driver/digit1__3 [3]),
        .I3(\student_top_inst/seg_driver/digit1__3 [2]),
        .O(D[4]));
  LUT4 #(
    .INIT(16'hD7CD)) 
    \virtual_seg_OBUF[5]_inst_i_1 
       (.I0(\status_buffer_reg[0][0]_0 ),
        .I1(\student_top_inst/seg_driver/digit1__3 [3]),
        .I2(\student_top_inst/seg_driver/digit1__3 [1]),
        .I3(\student_top_inst/seg_driver/digit1__3 [2]),
        .O(D[5]));
  LUT4 #(
    .INIT(16'hFD6E)) 
    \virtual_seg_OBUF[6]_inst_i_1 
       (.I0(\student_top_inst/seg_driver/digit1__3 [2]),
        .I1(\student_top_inst/seg_driver/digit1__3 [1]),
        .I2(\status_buffer_reg[0][0]_0 ),
        .I3(\student_top_inst/seg_driver/digit1__3 [3]),
        .O(D[6]));
  LUT2 #(
    .INIT(4'h8)) 
    \virtual_seg_OBUF[6]_inst_i_12 
       (.I0(virtual_key[1]),
        .I1(virtual_key[2]),
        .O(\key_reg[1]_0 ));
  LUT6 #(
    .INIT(64'hAABEAAAEAABAAAAA)) 
    \virtual_seg_OBUF[6]_inst_i_14 
       (.I0(\virtual_seg_OBUF[6]_inst_i_18_n_0 ),
        .I1(virtual_seg_OBUF[1]),
        .I2(virtual_key[1]),
        .I3(virtual_key[2]),
        .I4(last_wb_value[2]),
        .I5(\status_buffer_reg[17][7]_0 [1]),
        .O(\virtual_seg_OBUF[6]_inst_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAA000000CC0000F0)) 
    \virtual_seg_OBUF[6]_inst_i_16 
       (.I0(virtual_sw[1]),
        .I1(virtual_sw[5]),
        .I2(\status_buffer_reg[17][7]_0 [2]),
        .I3(virtual_key[2]),
        .I4(virtual_key[1]),
        .I5(virtual_seg_OBUF[1]),
        .O(\virtual_seg_OBUF[6]_inst_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAA000000CC0000F0)) 
    \virtual_seg_OBUF[6]_inst_i_18 
       (.I0(virtual_sw[3]),
        .I1(virtual_sw[7]),
        .I2(\status_buffer_reg[17][7]_0 [4]),
        .I3(virtual_key[2]),
        .I4(virtual_key[1]),
        .I5(virtual_seg_OBUF[1]),
        .O(\virtual_seg_OBUF[6]_inst_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFF00F8)) 
    \virtual_seg_OBUF[6]_inst_i_2 
       (.I0(\virtual_seg_OBUF[6]_inst_i_6_n_0 ),
        .I1(active),
        .I2(\virtual_led_OBUF[6]_inst_i_2_n_0 ),
        .I3(virtual_seg_OBUF[1]),
        .I4(\status_buffer_reg[0][6]_1 ),
        .I5(\virtual_seg_OBUF[6]_inst_i_8_n_0 ),
        .O(\student_top_inst/seg_driver/digit1__3 [2]));
  LUT6 #(
    .INIT(64'hFFFFFFFFAABAAAAA)) 
    \virtual_seg_OBUF[6]_inst_i_3 
       (.I0(\virtual_seg_OBUF[6]_inst_i_9_n_0 ),
        .I1(virtual_seg_OBUF[1]),
        .I2(virtual_key[2]),
        .I3(virtual_key[1]),
        .I4(virtual_seg_OBUF[26]),
        .I5(\status_buffer_reg[0][6]_0 ),
        .O(\student_top_inst/seg_driver/digit1__3 [1]));
  LUT6 #(
    .INIT(64'hFFFFFFFFAABAAAAA)) 
    \virtual_seg_OBUF[6]_inst_i_5 
       (.I0(\virtual_seg_OBUF[6]_inst_i_14_n_0 ),
        .I1(virtual_seg_OBUF[1]),
        .I2(virtual_key[2]),
        .I3(virtual_key[1]),
        .I4(virtual_seg_OBUF[0]),
        .I5(\status_buffer_reg[0][6]_2 ),
        .O(\student_top_inst/seg_driver/digit1__3 [3]));
  LUT3 #(
    .INIT(8'h04)) 
    \virtual_seg_OBUF[6]_inst_i_6 
       (.I0(virtual_key[1]),
        .I1(virtual_key[2]),
        .I2(\status_buffer_reg[14][6]_0 ),
        .O(\virtual_seg_OBUF[6]_inst_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hC00A0000)) 
    \virtual_seg_OBUF[6]_inst_i_8 
       (.I0(\status_buffer_reg[17][7]_0 [0]),
        .I1(virtual_sw[2]),
        .I2(virtual_key[2]),
        .I3(virtual_key[1]),
        .I4(virtual_seg_OBUF[1]),
        .O(\virtual_seg_OBUF[6]_inst_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hAABEAAAEAABAAAAA)) 
    \virtual_seg_OBUF[6]_inst_i_9 
       (.I0(\virtual_seg_OBUF[6]_inst_i_16_n_0 ),
        .I1(virtual_seg_OBUF[1]),
        .I2(virtual_key[1]),
        .I3(virtual_key[2]),
        .I4(last_wb_value[0]),
        .I5(\virtual_seg_OBUF[6]_inst_i_3_0 ),
        .O(\virtual_seg_OBUF[6]_inst_i_9_n_0 ));
endmodule

module uart
   (UART_TX_OBUF,
    rx_ready,
    tx_busy,
    \rx_data_reg[6]_0 ,
    \rx_data_reg[7]_0 ,
    \rx_data_reg[7]_1 ,
    \rx_data_reg[7]_2 ,
    \rx_data_reg[7]_3 ,
    \rx_data_reg[7]_4 ,
    \rx_data_reg[7]_5 ,
    \rx_data_reg[7]_6 ,
    \rx_data_reg[7]_7 ,
    \rx_data_reg[7]_8 ,
    \rx_data_reg[7]_9 ,
    \rx_data_reg[7]_10 ,
    \rx_data_reg[7]_11 ,
    \rx_data_reg[7]_12 ,
    \rx_data_reg[7]_13 ,
    \rx_data_reg[7]_14 ,
    \rx_data_reg[7]_15 ,
    \rx_data_reg[7]_16 ,
    \rx_data_reg[7]_17 ,
    \rx_data_reg[7]_18 ,
    \rx_data_reg[7]_19 ,
    \rx_data_reg[7]_20 ,
    \rx_data_reg[7]_21 ,
    \rx_data_reg[7]_22 ,
    \rx_data_reg[7]_23 ,
    \rx_data_reg[7]_24 ,
    \rx_data_reg[7]_25 ,
    \rx_data_reg[7]_26 ,
    \rx_data_reg[7]_27 ,
    \rx_data_reg[7]_28 ,
    \rx_data_reg[7]_29 ,
    \rx_data_reg[7]_30 ,
    \rx_data_reg[7]_31 ,
    \rx_data_reg[7]_32 ,
    \rx_data_reg[7]_33 ,
    \rx_data_reg[7]_34 ,
    E,
    UART_RX_IBUF,
    CLK,
    FSM_sequential_tx_state_reg_0,
    current_state,
    \FSM_sequential_current_state_reg[0] ,
    virtual_key,
    virtual_sw,
    tx_start,
    \tx_shift_reg[8]_0 );
  output UART_TX_OBUF;
  output rx_ready;
  output tx_busy;
  output \rx_data_reg[6]_0 ;
  output \rx_data_reg[7]_0 ;
  output \rx_data_reg[7]_1 ;
  output \rx_data_reg[7]_2 ;
  output \rx_data_reg[7]_3 ;
  output \rx_data_reg[7]_4 ;
  output \rx_data_reg[7]_5 ;
  output \rx_data_reg[7]_6 ;
  output \rx_data_reg[7]_7 ;
  output \rx_data_reg[7]_8 ;
  output \rx_data_reg[7]_9 ;
  output \rx_data_reg[7]_10 ;
  output \rx_data_reg[7]_11 ;
  output \rx_data_reg[7]_12 ;
  output \rx_data_reg[7]_13 ;
  output \rx_data_reg[7]_14 ;
  output \rx_data_reg[7]_15 ;
  output \rx_data_reg[7]_16 ;
  output \rx_data_reg[7]_17 ;
  output \rx_data_reg[7]_18 ;
  output \rx_data_reg[7]_19 ;
  output \rx_data_reg[7]_20 ;
  output \rx_data_reg[7]_21 ;
  output \rx_data_reg[7]_22 ;
  output \rx_data_reg[7]_23 ;
  output \rx_data_reg[7]_24 ;
  output \rx_data_reg[7]_25 ;
  output \rx_data_reg[7]_26 ;
  output \rx_data_reg[7]_27 ;
  output \rx_data_reg[7]_28 ;
  output \rx_data_reg[7]_29 ;
  output \rx_data_reg[7]_30 ;
  output \rx_data_reg[7]_31 ;
  output \rx_data_reg[7]_32 ;
  output \rx_data_reg[7]_33 ;
  output \rx_data_reg[7]_34 ;
  output [0:0]E;
  input UART_RX_IBUF;
  input CLK;
  input FSM_sequential_tx_state_reg_0;
  input [1:0]current_state;
  input \FSM_sequential_current_state_reg[0] ;
  input [2:0]virtual_key;
  input [31:0]virtual_sw;
  input tx_start;
  input [7:0]\tx_shift_reg[8]_0 ;

  wire CLK;
  wire [0:0]E;
  wire \FSM_sequential_current_state[0]_i_2_n_0 ;
  wire \FSM_sequential_current_state_reg[0] ;
  wire \FSM_sequential_rx_state[0]_i_1_n_0 ;
  wire \FSM_sequential_rx_state[0]_i_2_n_0 ;
  wire \FSM_sequential_rx_state[1]_i_1_n_0 ;
  wire \FSM_sequential_rx_state[1]_i_3_n_0 ;
  wire \FSM_sequential_rx_state[1]_i_5_n_0 ;
  wire \FSM_sequential_rx_state[1]_i_6_n_0 ;
  wire FSM_sequential_tx_state_i_1_n_0;
  wire FSM_sequential_tx_state_reg_0;
  wire UART_RX_IBUF;
  wire UART_TX_OBUF;
  wire [1:0]current_state;
  wire \key[1]_i_2_n_0 ;
  wire \key[1]_i_3_n_0 ;
  wire \key[2]_i_2_n_0 ;
  wire \key[2]_i_3_n_0 ;
  wire [6:0]p_0_in;
  wire [12:0]p_1_in;
  wire rx_bit_cnt;
  wire \rx_bit_cnt[0]_i_1_n_0 ;
  wire \rx_bit_cnt[1]_i_1_n_0 ;
  wire \rx_bit_cnt[2]_i_1_n_0 ;
  wire \rx_bit_cnt[3]_i_2_n_0 ;
  wire \rx_bit_cnt_reg_n_0_[0] ;
  wire \rx_bit_cnt_reg_n_0_[1] ;
  wire \rx_bit_cnt_reg_n_0_[2] ;
  wire \rx_bit_cnt_reg_n_0_[3] ;
  wire rx_cnt;
  wire rx_cnt0_carry__0_n_0;
  wire rx_cnt0_carry__0_n_4;
  wire rx_cnt0_carry__0_n_5;
  wire rx_cnt0_carry__0_n_6;
  wire rx_cnt0_carry__0_n_7;
  wire rx_cnt0_carry__1_n_4;
  wire rx_cnt0_carry__1_n_5;
  wire rx_cnt0_carry__1_n_6;
  wire rx_cnt0_carry__1_n_7;
  wire rx_cnt0_carry_n_0;
  wire rx_cnt0_carry_n_4;
  wire rx_cnt0_carry_n_5;
  wire rx_cnt0_carry_n_6;
  wire rx_cnt0_carry_n_7;
  wire \rx_cnt[0]_i_1_n_0 ;
  wire \rx_cnt[10]_i_1_n_0 ;
  wire \rx_cnt[11]_i_1_n_0 ;
  wire \rx_cnt[12]_i_2_n_0 ;
  wire \rx_cnt[1]_i_1_n_0 ;
  wire \rx_cnt[2]_i_1_n_0 ;
  wire \rx_cnt[3]_i_1_n_0 ;
  wire \rx_cnt[4]_i_1_n_0 ;
  wire \rx_cnt[5]_i_1_n_0 ;
  wire \rx_cnt[6]_i_1_n_0 ;
  wire \rx_cnt[7]_i_1_n_0 ;
  wire \rx_cnt[8]_i_1_n_0 ;
  wire \rx_cnt[9]_i_1_n_0 ;
  wire \rx_cnt_reg_n_0_[0] ;
  wire \rx_cnt_reg_n_0_[10] ;
  wire \rx_cnt_reg_n_0_[11] ;
  wire \rx_cnt_reg_n_0_[12] ;
  wire \rx_cnt_reg_n_0_[1] ;
  wire \rx_cnt_reg_n_0_[2] ;
  wire \rx_cnt_reg_n_0_[3] ;
  wire \rx_cnt_reg_n_0_[4] ;
  wire \rx_cnt_reg_n_0_[5] ;
  wire \rx_cnt_reg_n_0_[6] ;
  wire \rx_cnt_reg_n_0_[7] ;
  wire \rx_cnt_reg_n_0_[8] ;
  wire \rx_cnt_reg_n_0_[9] ;
  wire rx_d0;
  wire rx_d1;
  wire rx_d2;
  wire [7:0]rx_data;
  wire \rx_data[7]_i_1_n_0 ;
  wire \rx_data_reg[6]_0 ;
  wire \rx_data_reg[7]_0 ;
  wire \rx_data_reg[7]_1 ;
  wire \rx_data_reg[7]_10 ;
  wire \rx_data_reg[7]_11 ;
  wire \rx_data_reg[7]_12 ;
  wire \rx_data_reg[7]_13 ;
  wire \rx_data_reg[7]_14 ;
  wire \rx_data_reg[7]_15 ;
  wire \rx_data_reg[7]_16 ;
  wire \rx_data_reg[7]_17 ;
  wire \rx_data_reg[7]_18 ;
  wire \rx_data_reg[7]_19 ;
  wire \rx_data_reg[7]_2 ;
  wire \rx_data_reg[7]_20 ;
  wire \rx_data_reg[7]_21 ;
  wire \rx_data_reg[7]_22 ;
  wire \rx_data_reg[7]_23 ;
  wire \rx_data_reg[7]_24 ;
  wire \rx_data_reg[7]_25 ;
  wire \rx_data_reg[7]_26 ;
  wire \rx_data_reg[7]_27 ;
  wire \rx_data_reg[7]_28 ;
  wire \rx_data_reg[7]_29 ;
  wire \rx_data_reg[7]_3 ;
  wire \rx_data_reg[7]_30 ;
  wire \rx_data_reg[7]_31 ;
  wire \rx_data_reg[7]_32 ;
  wire \rx_data_reg[7]_33 ;
  wire \rx_data_reg[7]_34 ;
  wire \rx_data_reg[7]_4 ;
  wire \rx_data_reg[7]_5 ;
  wire \rx_data_reg[7]_6 ;
  wire \rx_data_reg[7]_7 ;
  wire \rx_data_reg[7]_8 ;
  wire \rx_data_reg[7]_9 ;
  wire rx_ready;
  wire [12:1]rx_ready_cnt0;
  wire rx_ready_cnt0_carry__0_n_0;
  wire rx_ready_cnt0_carry_n_0;
  wire \rx_ready_cnt[12]_i_1_n_0 ;
  wire \rx_ready_cnt[12]_i_3_n_0 ;
  wire \rx_ready_cnt[12]_i_4_n_0 ;
  wire \rx_ready_cnt[12]_i_5_n_0 ;
  wire [12:0]rx_ready_cnt__0;
  wire rx_ready_i_1_n_0;
  wire rx_ready_pulse_reg_n_0;
  wire rx_shift;
  wire \rx_shift_reg_n_0_[0] ;
  wire [1:0]rx_state__0;
  wire \sw[15]_i_2_n_0 ;
  wire \sw[23]_i_2_n_0 ;
  wire \sw[24]_i_2_n_0 ;
  wire \sw[25]_i_2_n_0 ;
  wire \sw[26]_i_2_n_0 ;
  wire \sw[27]_i_2_n_0 ;
  wire \sw[28]_i_2_n_0 ;
  wire \sw[29]_i_2_n_0 ;
  wire \sw[30]_i_2_n_0 ;
  wire \sw[31]_i_2_n_0 ;
  wire \sw[31]_i_3_n_0 ;
  wire \sw[31]_i_4_n_0 ;
  wire \sw[31]_i_5_n_0 ;
  wire \sw[7]_i_2_n_0 ;
  wire tx_bit_cnt;
  wire \tx_bit_cnt[0]_i_1_n_0 ;
  wire \tx_bit_cnt[1]_i_1_n_0 ;
  wire \tx_bit_cnt[2]_i_1_n_0 ;
  wire \tx_bit_cnt[3]_i_2_n_0 ;
  wire \tx_bit_cnt_reg_n_0_[0] ;
  wire \tx_bit_cnt_reg_n_0_[1] ;
  wire \tx_bit_cnt_reg_n_0_[2] ;
  wire \tx_bit_cnt_reg_n_0_[3] ;
  wire tx_busy;
  wire tx_busy_i_1_n_0;
  wire tx_cnt;
  wire tx_cnt0_carry__0_n_0;
  wire tx_cnt0_carry__0_n_4;
  wire tx_cnt0_carry__0_n_5;
  wire tx_cnt0_carry__0_n_6;
  wire tx_cnt0_carry__0_n_7;
  wire tx_cnt0_carry__1_n_4;
  wire tx_cnt0_carry__1_n_5;
  wire tx_cnt0_carry__1_n_6;
  wire tx_cnt0_carry__1_n_7;
  wire tx_cnt0_carry_n_0;
  wire tx_cnt0_carry_n_4;
  wire tx_cnt0_carry_n_5;
  wire tx_cnt0_carry_n_6;
  wire tx_cnt0_carry_n_7;
  wire \tx_cnt[0]_i_1_n_0 ;
  wire \tx_cnt[10]_i_1_n_0 ;
  wire \tx_cnt[11]_i_1_n_0 ;
  wire \tx_cnt[12]_i_2_n_0 ;
  wire \tx_cnt[12]_i_3_n_0 ;
  wire \tx_cnt[1]_i_1_n_0 ;
  wire \tx_cnt[2]_i_1_n_0 ;
  wire \tx_cnt[3]_i_1_n_0 ;
  wire \tx_cnt[4]_i_1_n_0 ;
  wire \tx_cnt[5]_i_1_n_0 ;
  wire \tx_cnt[6]_i_1_n_0 ;
  wire \tx_cnt[7]_i_1_n_0 ;
  wire \tx_cnt[8]_i_1_n_0 ;
  wire \tx_cnt[9]_i_1_n_0 ;
  wire \tx_cnt_reg_n_0_[0] ;
  wire \tx_cnt_reg_n_0_[10] ;
  wire \tx_cnt_reg_n_0_[11] ;
  wire \tx_cnt_reg_n_0_[12] ;
  wire \tx_cnt_reg_n_0_[1] ;
  wire \tx_cnt_reg_n_0_[2] ;
  wire \tx_cnt_reg_n_0_[3] ;
  wire \tx_cnt_reg_n_0_[4] ;
  wire \tx_cnt_reg_n_0_[5] ;
  wire \tx_cnt_reg_n_0_[6] ;
  wire \tx_cnt_reg_n_0_[7] ;
  wire \tx_cnt_reg_n_0_[8] ;
  wire \tx_cnt_reg_n_0_[9] ;
  wire tx_i_1_n_0;
  wire tx_i_2_n_0;
  wire tx_i_3_n_0;
  wire tx_shift;
  wire [8:0]tx_shift0_in;
  wire [7:0]\tx_shift_reg[8]_0 ;
  wire \tx_shift_reg_n_0_[0] ;
  wire \tx_shift_reg_n_0_[1] ;
  wire \tx_shift_reg_n_0_[2] ;
  wire \tx_shift_reg_n_0_[3] ;
  wire \tx_shift_reg_n_0_[4] ;
  wire \tx_shift_reg_n_0_[5] ;
  wire \tx_shift_reg_n_0_[6] ;
  wire \tx_shift_reg_n_0_[7] ;
  wire \tx_shift_reg_n_0_[8] ;
  wire tx_start;
  wire tx_state__0;
  wire [2:0]virtual_key;
  wire [31:0]virtual_sw;
  wire [2:0]NLW_rx_cnt0_carry_CO_UNCONNECTED;
  wire [2:0]NLW_rx_cnt0_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_rx_cnt0_carry__1_CO_UNCONNECTED;
  wire [2:0]NLW_rx_ready_cnt0_carry_CO_UNCONNECTED;
  wire [2:0]NLW_rx_ready_cnt0_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_rx_ready_cnt0_carry__1_CO_UNCONNECTED;
  wire [2:0]NLW_tx_cnt0_carry_CO_UNCONNECTED;
  wire [2:0]NLW_tx_cnt0_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_tx_cnt0_carry__1_CO_UNCONNECTED;

  LUT6 #(
    .INIT(64'h0000FFFF01000000)) 
    \FSM_sequential_current_state[0]_i_1 
       (.I0(\FSM_sequential_current_state[0]_i_2_n_0 ),
        .I1(rx_data[6]),
        .I2(current_state[1]),
        .I3(rx_data[7]),
        .I4(\FSM_sequential_current_state_reg[0] ),
        .I5(current_state[0]),
        .O(\rx_data_reg[6]_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \FSM_sequential_current_state[0]_i_2 
       (.I0(rx_data[5]),
        .I1(rx_data[4]),
        .I2(rx_data[0]),
        .I3(rx_data[1]),
        .I4(rx_data[2]),
        .I5(rx_data[3]),
        .O(\FSM_sequential_current_state[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCCCCCCCC10101F10)) 
    \FSM_sequential_rx_state[0]_i_1 
       (.I0(\FSM_sequential_rx_state[0]_i_2_n_0 ),
        .I1(\FSM_sequential_rx_state[1]_i_3_n_0 ),
        .I2(rx_state__0[1]),
        .I3(rx_d2),
        .I4(rx_d1),
        .I5(rx_state__0[0]),
        .O(\FSM_sequential_rx_state[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFF7F)) 
    \FSM_sequential_rx_state[0]_i_2 
       (.I0(\rx_bit_cnt_reg_n_0_[2] ),
        .I1(\rx_bit_cnt_reg_n_0_[0] ),
        .I2(\rx_bit_cnt_reg_n_0_[1] ),
        .I3(\rx_bit_cnt_reg_n_0_[3] ),
        .O(\FSM_sequential_rx_state[0]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hA6)) 
    \FSM_sequential_rx_state[1]_i_1 
       (.I0(rx_state__0[1]),
        .I1(rx_state__0[0]),
        .I2(\FSM_sequential_rx_state[1]_i_3_n_0 ),
        .O(\FSM_sequential_rx_state[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFBFF)) 
    \FSM_sequential_rx_state[1]_i_3 
       (.I0(\FSM_sequential_rx_state[1]_i_5_n_0 ),
        .I1(\rx_cnt_reg_n_0_[4] ),
        .I2(\rx_cnt_reg_n_0_[3] ),
        .I3(\rx_cnt_reg_n_0_[6] ),
        .I4(\rx_cnt_reg_n_0_[5] ),
        .I5(\FSM_sequential_rx_state[1]_i_6_n_0 ),
        .O(\FSM_sequential_rx_state[1]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hFFEF)) 
    \FSM_sequential_rx_state[1]_i_5 
       (.I0(\rx_cnt_reg_n_0_[8] ),
        .I1(\rx_cnt_reg_n_0_[7] ),
        .I2(\rx_cnt_reg_n_0_[10] ),
        .I3(\rx_cnt_reg_n_0_[9] ),
        .O(\FSM_sequential_rx_state[1]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hDFFFFFFF)) 
    \FSM_sequential_rx_state[1]_i_6 
       (.I0(\rx_cnt_reg_n_0_[0] ),
        .I1(\rx_cnt_reg_n_0_[11] ),
        .I2(\rx_cnt_reg_n_0_[12] ),
        .I3(\rx_cnt_reg_n_0_[2] ),
        .I4(\rx_cnt_reg_n_0_[1] ),
        .O(\FSM_sequential_rx_state[1]_i_6_n_0 ));
  (* FSM_ENCODED_STATES = "iSTATE:00,iSTATE0:01,iSTATE1:10,iSTATE2:11," *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_sequential_rx_state_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\FSM_sequential_rx_state[0]_i_1_n_0 ),
        .Q(rx_state__0[0]));
  (* FSM_ENCODED_STATES = "iSTATE:00,iSTATE0:01,iSTATE1:10,iSTATE2:11," *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_sequential_rx_state_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\FSM_sequential_rx_state[1]_i_1_n_0 ),
        .Q(rx_state__0[1]));
  LUT6 #(
    .INIT(64'hFFBFFFFFFFFF0000)) 
    FSM_sequential_tx_state_i_1
       (.I0(\tx_bit_cnt_reg_n_0_[1] ),
        .I1(\tx_bit_cnt_reg_n_0_[3] ),
        .I2(\tx_bit_cnt_reg_n_0_[0] ),
        .I3(\tx_bit_cnt_reg_n_0_[2] ),
        .I4(tx_shift),
        .I5(tx_state__0),
        .O(FSM_sequential_tx_state_i_1_n_0));
  (* FSM_ENCODED_STATES = "iSTATE:0,iSTATE0:1," *) 
  FDCE #(
    .INIT(1'b0)) 
    FSM_sequential_tx_state_reg
       (.C(CLK),
        .CE(1'b1),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(FSM_sequential_tx_state_i_1_n_0),
        .Q(tx_state__0));
  LUT5 #(
    .INIT(32'hFFEF0020)) 
    \key[0]_i_1 
       (.I0(rx_data[7]),
        .I1(\key[1]_i_2_n_0 ),
        .I2(rx_data[0]),
        .I3(\key[2]_i_2_n_0 ),
        .I4(virtual_key[0]),
        .O(\rx_data_reg[7]_2 ));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000020)) 
    \key[1]_i_1 
       (.I0(rx_data[7]),
        .I1(\key[2]_i_2_n_0 ),
        .I2(rx_data[1]),
        .I3(\key[1]_i_2_n_0 ),
        .I4(rx_data[0]),
        .I5(virtual_key[1]),
        .O(\rx_data_reg[7]_1 ));
  LUT4 #(
    .INIT(16'hFEEF)) 
    \key[1]_i_2 
       (.I0(\key[1]_i_3_n_0 ),
        .I1(rx_data[4]),
        .I2(rx_data[0]),
        .I3(rx_data[1]),
        .O(\key[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFEFEFEFEFFF)) 
    \key[1]_i_3 
       (.I0(rx_data[5]),
        .I1(rx_data[3]),
        .I2(rx_data[6]),
        .I3(rx_data[1]),
        .I4(rx_data[0]),
        .I5(rx_data[2]),
        .O(\key[1]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFFEF0020)) 
    \key[2]_i_1 
       (.I0(rx_data[7]),
        .I1(\key[2]_i_2_n_0 ),
        .I2(rx_data[1]),
        .I3(\key[2]_i_3_n_0 ),
        .I4(virtual_key[2]),
        .O(\rx_data_reg[7]_0 ));
  LUT3 #(
    .INIT(8'h1F)) 
    \key[2]_i_2 
       (.I0(\FSM_sequential_current_state[0]_i_2_n_0 ),
        .I1(rx_data[6]),
        .I2(rx_ready),
        .O(\key[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFDFFFFFFFF)) 
    \key[2]_i_3 
       (.I0(rx_data[6]),
        .I1(rx_data[2]),
        .I2(rx_data[3]),
        .I3(rx_data[5]),
        .I4(rx_data[4]),
        .I5(rx_data[0]),
        .O(\key[2]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \rx_bit_cnt[0]_i_1 
       (.I0(rx_state__0[1]),
        .I1(\rx_bit_cnt_reg_n_0_[0] ),
        .O(\rx_bit_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT3 #(
    .INIT(8'h48)) 
    \rx_bit_cnt[1]_i_1 
       (.I0(\rx_bit_cnt_reg_n_0_[0] ),
        .I1(rx_state__0[1]),
        .I2(\rx_bit_cnt_reg_n_0_[1] ),
        .O(\rx_bit_cnt[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT4 #(
    .INIT(16'h7080)) 
    \rx_bit_cnt[2]_i_1 
       (.I0(\rx_bit_cnt_reg_n_0_[0] ),
        .I1(\rx_bit_cnt_reg_n_0_[1] ),
        .I2(rx_state__0[1]),
        .I3(\rx_bit_cnt_reg_n_0_[2] ),
        .O(\rx_bit_cnt[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h04000400040F0400)) 
    \rx_bit_cnt[3]_i_1 
       (.I0(\FSM_sequential_rx_state[1]_i_3_n_0 ),
        .I1(\FSM_sequential_rx_state[0]_i_2_n_0 ),
        .I2(rx_state__0[0]),
        .I3(rx_state__0[1]),
        .I4(rx_d2),
        .I5(rx_d1),
        .O(rx_bit_cnt));
  LUT5 #(
    .INIT(32'h7F800000)) 
    \rx_bit_cnt[3]_i_2 
       (.I0(\rx_bit_cnt_reg_n_0_[2] ),
        .I1(\rx_bit_cnt_reg_n_0_[0] ),
        .I2(\rx_bit_cnt_reg_n_0_[1] ),
        .I3(\rx_bit_cnt_reg_n_0_[3] ),
        .I4(rx_state__0[1]),
        .O(\rx_bit_cnt[3]_i_2_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \rx_bit_cnt_reg[0] 
       (.C(CLK),
        .CE(rx_bit_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\rx_bit_cnt[0]_i_1_n_0 ),
        .Q(\rx_bit_cnt_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \rx_bit_cnt_reg[1] 
       (.C(CLK),
        .CE(rx_bit_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\rx_bit_cnt[1]_i_1_n_0 ),
        .Q(\rx_bit_cnt_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \rx_bit_cnt_reg[2] 
       (.C(CLK),
        .CE(rx_bit_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\rx_bit_cnt[2]_i_1_n_0 ),
        .Q(\rx_bit_cnt_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \rx_bit_cnt_reg[3] 
       (.C(CLK),
        .CE(rx_bit_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\rx_bit_cnt[3]_i_2_n_0 ),
        .Q(\rx_bit_cnt_reg_n_0_[3] ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 rx_cnt0_carry
       (.CI(1'b0),
        .CO({rx_cnt0_carry_n_0,NLW_rx_cnt0_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(\rx_cnt_reg_n_0_[0] ),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({rx_cnt0_carry_n_4,rx_cnt0_carry_n_5,rx_cnt0_carry_n_6,rx_cnt0_carry_n_7}),
        .S({\rx_cnt_reg_n_0_[4] ,\rx_cnt_reg_n_0_[3] ,\rx_cnt_reg_n_0_[2] ,\rx_cnt_reg_n_0_[1] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 rx_cnt0_carry__0
       (.CI(rx_cnt0_carry_n_0),
        .CO({rx_cnt0_carry__0_n_0,NLW_rx_cnt0_carry__0_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({rx_cnt0_carry__0_n_4,rx_cnt0_carry__0_n_5,rx_cnt0_carry__0_n_6,rx_cnt0_carry__0_n_7}),
        .S({\rx_cnt_reg_n_0_[8] ,\rx_cnt_reg_n_0_[7] ,\rx_cnt_reg_n_0_[6] ,\rx_cnt_reg_n_0_[5] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 rx_cnt0_carry__1
       (.CI(rx_cnt0_carry__0_n_0),
        .CO(NLW_rx_cnt0_carry__1_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({rx_cnt0_carry__1_n_4,rx_cnt0_carry__1_n_5,rx_cnt0_carry__1_n_6,rx_cnt0_carry__1_n_7}),
        .S({\rx_cnt_reg_n_0_[12] ,\rx_cnt_reg_n_0_[11] ,\rx_cnt_reg_n_0_[10] ,\rx_cnt_reg_n_0_[9] }));
  LUT3 #(
    .INIT(8'h0E)) 
    \rx_cnt[0]_i_1 
       (.I0(rx_state__0[1]),
        .I1(rx_state__0[0]),
        .I2(\rx_cnt_reg_n_0_[0] ),
        .O(\rx_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT4 #(
    .INIT(16'hA800)) 
    \rx_cnt[10]_i_1 
       (.I0(rx_cnt0_carry__1_n_6),
        .I1(rx_state__0[0]),
        .I2(rx_state__0[1]),
        .I3(\FSM_sequential_rx_state[1]_i_3_n_0 ),
        .O(\rx_cnt[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT4 #(
    .INIT(16'h888F)) 
    \rx_cnt[11]_i_1 
       (.I0(rx_cnt0_carry__1_n_5),
        .I1(\FSM_sequential_rx_state[1]_i_3_n_0 ),
        .I2(rx_state__0[1]),
        .I3(rx_state__0[0]),
        .O(\rx_cnt[11]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFFF4)) 
    \rx_cnt[12]_i_1 
       (.I0(rx_d1),
        .I1(rx_d2),
        .I2(rx_state__0[1]),
        .I3(rx_state__0[0]),
        .O(rx_cnt));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT4 #(
    .INIT(16'hA800)) 
    \rx_cnt[12]_i_2 
       (.I0(rx_cnt0_carry__1_n_4),
        .I1(rx_state__0[0]),
        .I2(rx_state__0[1]),
        .I3(\FSM_sequential_rx_state[1]_i_3_n_0 ),
        .O(\rx_cnt[12]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT4 #(
    .INIT(16'hA800)) 
    \rx_cnt[1]_i_1 
       (.I0(rx_cnt0_carry_n_7),
        .I1(rx_state__0[0]),
        .I2(rx_state__0[1]),
        .I3(\FSM_sequential_rx_state[1]_i_3_n_0 ),
        .O(\rx_cnt[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT4 #(
    .INIT(16'h888F)) 
    \rx_cnt[2]_i_1 
       (.I0(rx_cnt0_carry_n_6),
        .I1(\FSM_sequential_rx_state[1]_i_3_n_0 ),
        .I2(rx_state__0[1]),
        .I3(rx_state__0[0]),
        .O(\rx_cnt[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT4 #(
    .INIT(16'h888F)) 
    \rx_cnt[3]_i_1 
       (.I0(rx_cnt0_carry_n_5),
        .I1(\FSM_sequential_rx_state[1]_i_3_n_0 ),
        .I2(rx_state__0[1]),
        .I3(rx_state__0[0]),
        .O(\rx_cnt[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT4 #(
    .INIT(16'hA800)) 
    \rx_cnt[4]_i_1 
       (.I0(rx_cnt0_carry_n_4),
        .I1(rx_state__0[0]),
        .I2(rx_state__0[1]),
        .I3(\FSM_sequential_rx_state[1]_i_3_n_0 ),
        .O(\rx_cnt[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT4 #(
    .INIT(16'h888F)) 
    \rx_cnt[5]_i_1 
       (.I0(rx_cnt0_carry__0_n_7),
        .I1(\FSM_sequential_rx_state[1]_i_3_n_0 ),
        .I2(rx_state__0[1]),
        .I3(rx_state__0[0]),
        .O(\rx_cnt[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT4 #(
    .INIT(16'hA800)) 
    \rx_cnt[6]_i_1 
       (.I0(rx_cnt0_carry__0_n_6),
        .I1(rx_state__0[0]),
        .I2(rx_state__0[1]),
        .I3(\FSM_sequential_rx_state[1]_i_3_n_0 ),
        .O(\rx_cnt[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT4 #(
    .INIT(16'hA800)) 
    \rx_cnt[7]_i_1 
       (.I0(rx_cnt0_carry__0_n_5),
        .I1(rx_state__0[0]),
        .I2(rx_state__0[1]),
        .I3(\FSM_sequential_rx_state[1]_i_3_n_0 ),
        .O(\rx_cnt[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT4 #(
    .INIT(16'hA800)) 
    \rx_cnt[8]_i_1 
       (.I0(rx_cnt0_carry__0_n_4),
        .I1(rx_state__0[0]),
        .I2(rx_state__0[1]),
        .I3(\FSM_sequential_rx_state[1]_i_3_n_0 ),
        .O(\rx_cnt[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT4 #(
    .INIT(16'h888F)) 
    \rx_cnt[9]_i_1 
       (.I0(rx_cnt0_carry__1_n_7),
        .I1(\FSM_sequential_rx_state[1]_i_3_n_0 ),
        .I2(rx_state__0[1]),
        .I3(rx_state__0[0]),
        .O(\rx_cnt[9]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \rx_cnt_reg[0] 
       (.C(CLK),
        .CE(rx_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\rx_cnt[0]_i_1_n_0 ),
        .Q(\rx_cnt_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \rx_cnt_reg[10] 
       (.C(CLK),
        .CE(rx_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\rx_cnt[10]_i_1_n_0 ),
        .Q(\rx_cnt_reg_n_0_[10] ));
  FDCE #(
    .INIT(1'b0)) 
    \rx_cnt_reg[11] 
       (.C(CLK),
        .CE(rx_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\rx_cnt[11]_i_1_n_0 ),
        .Q(\rx_cnt_reg_n_0_[11] ));
  FDCE #(
    .INIT(1'b0)) 
    \rx_cnt_reg[12] 
       (.C(CLK),
        .CE(rx_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\rx_cnt[12]_i_2_n_0 ),
        .Q(\rx_cnt_reg_n_0_[12] ));
  FDCE #(
    .INIT(1'b0)) 
    \rx_cnt_reg[1] 
       (.C(CLK),
        .CE(rx_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\rx_cnt[1]_i_1_n_0 ),
        .Q(\rx_cnt_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \rx_cnt_reg[2] 
       (.C(CLK),
        .CE(rx_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\rx_cnt[2]_i_1_n_0 ),
        .Q(\rx_cnt_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \rx_cnt_reg[3] 
       (.C(CLK),
        .CE(rx_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\rx_cnt[3]_i_1_n_0 ),
        .Q(\rx_cnt_reg_n_0_[3] ));
  FDCE #(
    .INIT(1'b0)) 
    \rx_cnt_reg[4] 
       (.C(CLK),
        .CE(rx_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\rx_cnt[4]_i_1_n_0 ),
        .Q(\rx_cnt_reg_n_0_[4] ));
  FDCE #(
    .INIT(1'b0)) 
    \rx_cnt_reg[5] 
       (.C(CLK),
        .CE(rx_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\rx_cnt[5]_i_1_n_0 ),
        .Q(\rx_cnt_reg_n_0_[5] ));
  FDCE #(
    .INIT(1'b0)) 
    \rx_cnt_reg[6] 
       (.C(CLK),
        .CE(rx_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\rx_cnt[6]_i_1_n_0 ),
        .Q(\rx_cnt_reg_n_0_[6] ));
  FDCE #(
    .INIT(1'b0)) 
    \rx_cnt_reg[7] 
       (.C(CLK),
        .CE(rx_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\rx_cnt[7]_i_1_n_0 ),
        .Q(\rx_cnt_reg_n_0_[7] ));
  FDCE #(
    .INIT(1'b0)) 
    \rx_cnt_reg[8] 
       (.C(CLK),
        .CE(rx_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\rx_cnt[8]_i_1_n_0 ),
        .Q(\rx_cnt_reg_n_0_[8] ));
  FDCE #(
    .INIT(1'b0)) 
    \rx_cnt_reg[9] 
       (.C(CLK),
        .CE(rx_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\rx_cnt[9]_i_1_n_0 ),
        .Q(\rx_cnt_reg_n_0_[9] ));
  FDPE #(
    .INIT(1'b1)) 
    rx_d0_reg
       (.C(CLK),
        .CE(1'b1),
        .D(UART_RX_IBUF),
        .PRE(FSM_sequential_tx_state_reg_0),
        .Q(rx_d0));
  FDPE #(
    .INIT(1'b1)) 
    rx_d1_reg
       (.C(CLK),
        .CE(1'b1),
        .D(rx_d0),
        .PRE(FSM_sequential_tx_state_reg_0),
        .Q(rx_d1));
  FDPE #(
    .INIT(1'b1)) 
    rx_d2_reg
       (.C(CLK),
        .CE(1'b1),
        .D(rx_d1),
        .PRE(FSM_sequential_tx_state_reg_0),
        .Q(rx_d2));
  LUT3 #(
    .INIT(8'h40)) 
    \rx_data[7]_i_1 
       (.I0(\FSM_sequential_rx_state[1]_i_3_n_0 ),
        .I1(rx_state__0[1]),
        .I2(rx_state__0[0]),
        .O(\rx_data[7]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_reg[0] 
       (.C(CLK),
        .CE(\rx_data[7]_i_1_n_0 ),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\rx_shift_reg_n_0_[0] ),
        .Q(rx_data[0]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_reg[1] 
       (.C(CLK),
        .CE(\rx_data[7]_i_1_n_0 ),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_0_in[0]),
        .Q(rx_data[1]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_reg[2] 
       (.C(CLK),
        .CE(\rx_data[7]_i_1_n_0 ),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_0_in[1]),
        .Q(rx_data[2]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_reg[3] 
       (.C(CLK),
        .CE(\rx_data[7]_i_1_n_0 ),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_0_in[2]),
        .Q(rx_data[3]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_reg[4] 
       (.C(CLK),
        .CE(\rx_data[7]_i_1_n_0 ),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_0_in[3]),
        .Q(rx_data[4]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_reg[5] 
       (.C(CLK),
        .CE(\rx_data[7]_i_1_n_0 ),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_0_in[4]),
        .Q(rx_data[5]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_reg[6] 
       (.C(CLK),
        .CE(\rx_data[7]_i_1_n_0 ),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_0_in[5]),
        .Q(rx_data[6]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_reg[7] 
       (.C(CLK),
        .CE(\rx_data[7]_i_1_n_0 ),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_0_in[6]),
        .Q(rx_data[7]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 rx_ready_cnt0_carry
       (.CI(1'b0),
        .CO({rx_ready_cnt0_carry_n_0,NLW_rx_ready_cnt0_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(rx_ready_cnt__0[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(rx_ready_cnt0[4:1]),
        .S(rx_ready_cnt__0[4:1]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 rx_ready_cnt0_carry__0
       (.CI(rx_ready_cnt0_carry_n_0),
        .CO({rx_ready_cnt0_carry__0_n_0,NLW_rx_ready_cnt0_carry__0_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(rx_ready_cnt0[8:5]),
        .S(rx_ready_cnt__0[8:5]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 rx_ready_cnt0_carry__1
       (.CI(rx_ready_cnt0_carry__0_n_0),
        .CO(NLW_rx_ready_cnt0_carry__1_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(rx_ready_cnt0[12:9]),
        .S(rx_ready_cnt__0[12:9]));
  LUT2 #(
    .INIT(4'h1)) 
    \rx_ready_cnt[0]_i_1 
       (.I0(rx_ready_pulse_reg_n_0),
        .I1(rx_ready_cnt__0[0]),
        .O(p_1_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair86" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \rx_ready_cnt[10]_i_1 
       (.I0(rx_ready_cnt0[10]),
        .I1(rx_ready_pulse_reg_n_0),
        .O(p_1_in[10]));
  (* SOFT_HLUTNM = "soft_lutpair88" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \rx_ready_cnt[11]_i_1 
       (.I0(rx_ready_cnt0[11]),
        .I1(rx_ready_pulse_reg_n_0),
        .O(p_1_in[11]));
  LUT3 #(
    .INIT(8'hEA)) 
    \rx_ready_cnt[12]_i_1 
       (.I0(rx_ready_pulse_reg_n_0),
        .I1(rx_ready),
        .I2(\rx_ready_cnt[12]_i_3_n_0 ),
        .O(\rx_ready_cnt[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair86" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \rx_ready_cnt[12]_i_2 
       (.I0(rx_ready_cnt0[12]),
        .I1(rx_ready_pulse_reg_n_0),
        .O(p_1_in[12]));
  LUT6 #(
    .INIT(64'h01115555FFFFFFFF)) 
    \rx_ready_cnt[12]_i_3 
       (.I0(rx_ready_cnt__0[11]),
        .I1(\rx_ready_cnt[12]_i_4_n_0 ),
        .I2(rx_ready_cnt__0[6]),
        .I3(\rx_ready_cnt[12]_i_5_n_0 ),
        .I4(rx_ready_cnt__0[10]),
        .I5(rx_ready_cnt__0[12]),
        .O(\rx_ready_cnt[12]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hFE)) 
    \rx_ready_cnt[12]_i_4 
       (.I0(rx_ready_cnt__0[9]),
        .I1(rx_ready_cnt__0[7]),
        .I2(rx_ready_cnt__0[8]),
        .O(\rx_ready_cnt[12]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFEAAAAAAAAAAA)) 
    \rx_ready_cnt[12]_i_5 
       (.I0(rx_ready_cnt__0[5]),
        .I1(rx_ready_cnt__0[0]),
        .I2(rx_ready_cnt__0[2]),
        .I3(rx_ready_cnt__0[1]),
        .I4(rx_ready_cnt__0[3]),
        .I5(rx_ready_cnt__0[4]),
        .O(\rx_ready_cnt[12]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair96" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \rx_ready_cnt[1]_i_1 
       (.I0(rx_ready_cnt0[1]),
        .I1(rx_ready_pulse_reg_n_0),
        .O(p_1_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair96" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \rx_ready_cnt[2]_i_1 
       (.I0(rx_ready_cnt0[2]),
        .I1(rx_ready_pulse_reg_n_0),
        .O(p_1_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair94" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \rx_ready_cnt[3]_i_1 
       (.I0(rx_ready_cnt0[3]),
        .I1(rx_ready_pulse_reg_n_0),
        .O(p_1_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair94" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \rx_ready_cnt[4]_i_1 
       (.I0(rx_ready_cnt0[4]),
        .I1(rx_ready_pulse_reg_n_0),
        .O(p_1_in[4]));
  (* SOFT_HLUTNM = "soft_lutpair92" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \rx_ready_cnt[5]_i_1 
       (.I0(rx_ready_cnt0[5]),
        .I1(rx_ready_pulse_reg_n_0),
        .O(p_1_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair90" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \rx_ready_cnt[6]_i_1 
       (.I0(rx_ready_cnt0[6]),
        .I1(rx_ready_pulse_reg_n_0),
        .O(p_1_in[6]));
  (* SOFT_HLUTNM = "soft_lutpair92" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \rx_ready_cnt[7]_i_1 
       (.I0(rx_ready_cnt0[7]),
        .I1(rx_ready_pulse_reg_n_0),
        .O(p_1_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair90" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \rx_ready_cnt[8]_i_1 
       (.I0(rx_ready_cnt0[8]),
        .I1(rx_ready_pulse_reg_n_0),
        .O(p_1_in[8]));
  (* SOFT_HLUTNM = "soft_lutpair88" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \rx_ready_cnt[9]_i_1 
       (.I0(rx_ready_cnt0[9]),
        .I1(rx_ready_pulse_reg_n_0),
        .O(p_1_in[9]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_ready_cnt_reg[0] 
       (.C(CLK),
        .CE(\rx_ready_cnt[12]_i_1_n_0 ),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_1_in[0]),
        .Q(rx_ready_cnt__0[0]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_ready_cnt_reg[10] 
       (.C(CLK),
        .CE(\rx_ready_cnt[12]_i_1_n_0 ),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_1_in[10]),
        .Q(rx_ready_cnt__0[10]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_ready_cnt_reg[11] 
       (.C(CLK),
        .CE(\rx_ready_cnt[12]_i_1_n_0 ),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_1_in[11]),
        .Q(rx_ready_cnt__0[11]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_ready_cnt_reg[12] 
       (.C(CLK),
        .CE(\rx_ready_cnt[12]_i_1_n_0 ),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_1_in[12]),
        .Q(rx_ready_cnt__0[12]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_ready_cnt_reg[1] 
       (.C(CLK),
        .CE(\rx_ready_cnt[12]_i_1_n_0 ),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_1_in[1]),
        .Q(rx_ready_cnt__0[1]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_ready_cnt_reg[2] 
       (.C(CLK),
        .CE(\rx_ready_cnt[12]_i_1_n_0 ),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_1_in[2]),
        .Q(rx_ready_cnt__0[2]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_ready_cnt_reg[3] 
       (.C(CLK),
        .CE(\rx_ready_cnt[12]_i_1_n_0 ),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_1_in[3]),
        .Q(rx_ready_cnt__0[3]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_ready_cnt_reg[4] 
       (.C(CLK),
        .CE(\rx_ready_cnt[12]_i_1_n_0 ),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_1_in[4]),
        .Q(rx_ready_cnt__0[4]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_ready_cnt_reg[5] 
       (.C(CLK),
        .CE(\rx_ready_cnt[12]_i_1_n_0 ),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_1_in[5]),
        .Q(rx_ready_cnt__0[5]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_ready_cnt_reg[6] 
       (.C(CLK),
        .CE(\rx_ready_cnt[12]_i_1_n_0 ),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_1_in[6]),
        .Q(rx_ready_cnt__0[6]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_ready_cnt_reg[7] 
       (.C(CLK),
        .CE(\rx_ready_cnt[12]_i_1_n_0 ),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_1_in[7]),
        .Q(rx_ready_cnt__0[7]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_ready_cnt_reg[8] 
       (.C(CLK),
        .CE(\rx_ready_cnt[12]_i_1_n_0 ),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_1_in[8]),
        .Q(rx_ready_cnt__0[8]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_ready_cnt_reg[9] 
       (.C(CLK),
        .CE(\rx_ready_cnt[12]_i_1_n_0 ),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_1_in[9]),
        .Q(rx_ready_cnt__0[9]));
  LUT3 #(
    .INIT(8'hEA)) 
    rx_ready_i_1
       (.I0(rx_ready_pulse_reg_n_0),
        .I1(\rx_ready_cnt[12]_i_3_n_0 ),
        .I2(rx_ready),
        .O(rx_ready_i_1_n_0));
  FDCE #(
    .INIT(1'b0)) 
    rx_ready_pulse_reg
       (.C(CLK),
        .CE(1'b1),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\rx_data[7]_i_1_n_0 ),
        .Q(rx_ready_pulse_reg_n_0));
  FDCE #(
    .INIT(1'b0)) 
    rx_ready_reg
       (.C(CLK),
        .CE(1'b1),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(rx_ready_i_1_n_0),
        .Q(rx_ready));
  LUT3 #(
    .INIT(8'h04)) 
    \rx_shift[7]_i_1 
       (.I0(\FSM_sequential_rx_state[1]_i_3_n_0 ),
        .I1(rx_state__0[1]),
        .I2(rx_state__0[0]),
        .O(rx_shift));
  FDCE #(
    .INIT(1'b0)) 
    \rx_shift_reg[0] 
       (.C(CLK),
        .CE(rx_shift),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_0_in[0]),
        .Q(\rx_shift_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \rx_shift_reg[1] 
       (.C(CLK),
        .CE(rx_shift),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_0_in[1]),
        .Q(p_0_in[0]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_shift_reg[2] 
       (.C(CLK),
        .CE(rx_shift),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_0_in[2]),
        .Q(p_0_in[1]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_shift_reg[3] 
       (.C(CLK),
        .CE(rx_shift),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_0_in[3]),
        .Q(p_0_in[2]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_shift_reg[4] 
       (.C(CLK),
        .CE(rx_shift),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_0_in[4]),
        .Q(p_0_in[3]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_shift_reg[5] 
       (.C(CLK),
        .CE(rx_shift),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_0_in[5]),
        .Q(p_0_in[4]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_shift_reg[6] 
       (.C(CLK),
        .CE(rx_shift),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(p_0_in[6]),
        .Q(p_0_in[5]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_shift_reg[7] 
       (.C(CLK),
        .CE(rx_shift),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(rx_d2),
        .Q(p_0_in[6]));
  LUT6 #(
    .INIT(64'h0000000200000000)) 
    \status_buffer[0][7]_i_1 
       (.I0(rx_data[7]),
        .I1(current_state[1]),
        .I2(current_state[0]),
        .I3(rx_data[6]),
        .I4(\FSM_sequential_current_state[0]_i_2_n_0 ),
        .I5(rx_ready),
        .O(E));
  LUT4 #(
    .INIT(16'hFB08)) 
    \sw[0]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[24]_i_2_n_0 ),
        .I2(\sw[7]_i_2_n_0 ),
        .I3(virtual_sw[0]),
        .O(\rx_data_reg[7]_34 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \sw[10]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[26]_i_2_n_0 ),
        .I2(\sw[15]_i_2_n_0 ),
        .I3(virtual_sw[10]),
        .O(\rx_data_reg[7]_24 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \sw[11]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[27]_i_2_n_0 ),
        .I2(\sw[15]_i_2_n_0 ),
        .I3(virtual_sw[11]),
        .O(\rx_data_reg[7]_23 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \sw[12]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[28]_i_2_n_0 ),
        .I2(\sw[15]_i_2_n_0 ),
        .I3(virtual_sw[12]),
        .O(\rx_data_reg[7]_22 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \sw[13]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[29]_i_2_n_0 ),
        .I2(\sw[15]_i_2_n_0 ),
        .I3(virtual_sw[13]),
        .O(\rx_data_reg[7]_21 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \sw[14]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[30]_i_2_n_0 ),
        .I2(\sw[15]_i_2_n_0 ),
        .I3(virtual_sw[14]),
        .O(\rx_data_reg[7]_20 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \sw[15]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[31]_i_3_n_0 ),
        .I2(\sw[15]_i_2_n_0 ),
        .I3(virtual_sw[15]),
        .O(\rx_data_reg[7]_19 ));
  LUT6 #(
    .INIT(64'hFEFEFEFFFFFFFFFB)) 
    \sw[15]_i_2 
       (.I0(rx_data[6]),
        .I1(rx_data[4]),
        .I2(rx_data[5]),
        .I3(rx_data[2]),
        .I4(\sw[31]_i_4_n_0 ),
        .I5(rx_data[3]),
        .O(\sw[15]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \sw[16]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[24]_i_2_n_0 ),
        .I2(\sw[23]_i_2_n_0 ),
        .I3(virtual_sw[16]),
        .O(\rx_data_reg[7]_18 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \sw[17]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[25]_i_2_n_0 ),
        .I2(\sw[23]_i_2_n_0 ),
        .I3(virtual_sw[17]),
        .O(\rx_data_reg[7]_17 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \sw[18]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[26]_i_2_n_0 ),
        .I2(\sw[23]_i_2_n_0 ),
        .I3(virtual_sw[18]),
        .O(\rx_data_reg[7]_16 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \sw[19]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[27]_i_2_n_0 ),
        .I2(\sw[23]_i_2_n_0 ),
        .I3(virtual_sw[19]),
        .O(\rx_data_reg[7]_15 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \sw[1]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[25]_i_2_n_0 ),
        .I2(\sw[7]_i_2_n_0 ),
        .I3(virtual_sw[1]),
        .O(\rx_data_reg[7]_33 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \sw[20]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[28]_i_2_n_0 ),
        .I2(\sw[23]_i_2_n_0 ),
        .I3(virtual_sw[20]),
        .O(\rx_data_reg[7]_14 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \sw[21]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[29]_i_2_n_0 ),
        .I2(\sw[23]_i_2_n_0 ),
        .I3(virtual_sw[21]),
        .O(\rx_data_reg[7]_13 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \sw[22]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[30]_i_2_n_0 ),
        .I2(\sw[23]_i_2_n_0 ),
        .I3(virtual_sw[22]),
        .O(\rx_data_reg[7]_12 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \sw[23]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[31]_i_3_n_0 ),
        .I2(\sw[23]_i_2_n_0 ),
        .I3(virtual_sw[23]),
        .O(\rx_data_reg[7]_11 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFDDD7)) 
    \sw[23]_i_2 
       (.I0(rx_data[4]),
        .I1(rx_data[3]),
        .I2(rx_data[2]),
        .I3(\sw[31]_i_4_n_0 ),
        .I4(rx_data[6]),
        .I5(rx_data[5]),
        .O(\sw[23]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hBF80)) 
    \sw[24]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[31]_i_2_n_0 ),
        .I2(\sw[24]_i_2_n_0 ),
        .I3(virtual_sw[24]),
        .O(\rx_data_reg[7]_10 ));
  LUT5 #(
    .INIT(32'h00000004)) 
    \sw[24]_i_2 
       (.I0(\sw[31]_i_5_n_0 ),
        .I1(rx_data[0]),
        .I2(rx_data[1]),
        .I3(\key[2]_i_2_n_0 ),
        .I4(rx_data[2]),
        .O(\sw[24]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hBF80)) 
    \sw[25]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[31]_i_2_n_0 ),
        .I2(\sw[25]_i_2_n_0 ),
        .I3(virtual_sw[25]),
        .O(\rx_data_reg[7]_9 ));
  LUT5 #(
    .INIT(32'h00000002)) 
    \sw[25]_i_2 
       (.I0(rx_data[1]),
        .I1(rx_data[0]),
        .I2(\sw[31]_i_5_n_0 ),
        .I3(\key[2]_i_2_n_0 ),
        .I4(rx_data[2]),
        .O(\sw[25]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hBF80)) 
    \sw[26]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[31]_i_2_n_0 ),
        .I2(\sw[26]_i_2_n_0 ),
        .I3(virtual_sw[26]),
        .O(\rx_data_reg[7]_8 ));
  LUT5 #(
    .INIT(32'h00000020)) 
    \sw[26]_i_2 
       (.I0(rx_data[1]),
        .I1(\sw[31]_i_5_n_0 ),
        .I2(rx_data[0]),
        .I3(\key[2]_i_2_n_0 ),
        .I4(rx_data[2]),
        .O(\sw[26]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hBF80)) 
    \sw[27]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[31]_i_2_n_0 ),
        .I2(\sw[27]_i_2_n_0 ),
        .I3(virtual_sw[27]),
        .O(\rx_data_reg[7]_7 ));
  LUT5 #(
    .INIT(32'h00000004)) 
    \sw[27]_i_2 
       (.I0(\key[2]_i_2_n_0 ),
        .I1(rx_data[2]),
        .I2(\sw[31]_i_5_n_0 ),
        .I3(rx_data[1]),
        .I4(rx_data[0]),
        .O(\sw[27]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hBF80)) 
    \sw[28]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[31]_i_2_n_0 ),
        .I2(\sw[28]_i_2_n_0 ),
        .I3(virtual_sw[28]),
        .O(\rx_data_reg[7]_6 ));
  LUT5 #(
    .INIT(32'h00000400)) 
    \sw[28]_i_2 
       (.I0(\key[2]_i_2_n_0 ),
        .I1(rx_data[2]),
        .I2(\sw[31]_i_5_n_0 ),
        .I3(rx_data[0]),
        .I4(rx_data[1]),
        .O(\sw[28]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hBF80)) 
    \sw[29]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[31]_i_2_n_0 ),
        .I2(\sw[29]_i_2_n_0 ),
        .I3(virtual_sw[29]),
        .O(\rx_data_reg[7]_5 ));
  LUT5 #(
    .INIT(32'h00000040)) 
    \sw[29]_i_2 
       (.I0(\key[2]_i_2_n_0 ),
        .I1(rx_data[2]),
        .I2(rx_data[1]),
        .I3(rx_data[0]),
        .I4(\sw[31]_i_5_n_0 ),
        .O(\sw[29]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \sw[2]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[26]_i_2_n_0 ),
        .I2(\sw[7]_i_2_n_0 ),
        .I3(virtual_sw[2]),
        .O(\rx_data_reg[7]_32 ));
  LUT4 #(
    .INIT(16'hBF80)) 
    \sw[30]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[31]_i_2_n_0 ),
        .I2(\sw[30]_i_2_n_0 ),
        .I3(virtual_sw[30]),
        .O(\rx_data_reg[7]_4 ));
  LUT5 #(
    .INIT(32'h00400000)) 
    \sw[30]_i_2 
       (.I0(\key[2]_i_2_n_0 ),
        .I1(rx_data[2]),
        .I2(rx_data[1]),
        .I3(\sw[31]_i_5_n_0 ),
        .I4(rx_data[0]),
        .O(\sw[30]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hBF80)) 
    \sw[31]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[31]_i_2_n_0 ),
        .I2(\sw[31]_i_3_n_0 ),
        .I3(virtual_sw[31]),
        .O(\rx_data_reg[7]_3 ));
  LUT6 #(
    .INIT(64'h0000000100008880)) 
    \sw[31]_i_2 
       (.I0(rx_data[4]),
        .I1(rx_data[3]),
        .I2(rx_data[2]),
        .I3(\sw[31]_i_4_n_0 ),
        .I4(rx_data[6]),
        .I5(rx_data[5]),
        .O(\sw[31]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00000001)) 
    \sw[31]_i_3 
       (.I0(\key[2]_i_2_n_0 ),
        .I1(\sw[31]_i_5_n_0 ),
        .I2(rx_data[2]),
        .I3(rx_data[0]),
        .I4(rx_data[1]),
        .O(\sw[31]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \sw[31]_i_4 
       (.I0(rx_data[1]),
        .I1(rx_data[0]),
        .O(\sw[31]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFEAAAAAAAA)) 
    \sw[31]_i_5 
       (.I0(rx_data[6]),
        .I1(rx_data[3]),
        .I2(rx_data[2]),
        .I3(\sw[31]_i_4_n_0 ),
        .I4(rx_data[4]),
        .I5(rx_data[5]),
        .O(\sw[31]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \sw[3]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[27]_i_2_n_0 ),
        .I2(\sw[7]_i_2_n_0 ),
        .I3(virtual_sw[3]),
        .O(\rx_data_reg[7]_31 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \sw[4]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[28]_i_2_n_0 ),
        .I2(\sw[7]_i_2_n_0 ),
        .I3(virtual_sw[4]),
        .O(\rx_data_reg[7]_30 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \sw[5]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[29]_i_2_n_0 ),
        .I2(\sw[7]_i_2_n_0 ),
        .I3(virtual_sw[5]),
        .O(\rx_data_reg[7]_29 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \sw[6]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[30]_i_2_n_0 ),
        .I2(\sw[7]_i_2_n_0 ),
        .I3(virtual_sw[6]),
        .O(\rx_data_reg[7]_28 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \sw[7]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[31]_i_3_n_0 ),
        .I2(\sw[7]_i_2_n_0 ),
        .I3(virtual_sw[7]),
        .O(\rx_data_reg[7]_27 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFEEEB)) 
    \sw[7]_i_2 
       (.I0(rx_data[6]),
        .I1(rx_data[3]),
        .I2(rx_data[2]),
        .I3(\sw[31]_i_4_n_0 ),
        .I4(rx_data[4]),
        .I5(rx_data[5]),
        .O(\sw[7]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \sw[8]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[24]_i_2_n_0 ),
        .I2(\sw[15]_i_2_n_0 ),
        .I3(virtual_sw[8]),
        .O(\rx_data_reg[7]_26 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \sw[9]_i_1 
       (.I0(rx_data[7]),
        .I1(\sw[25]_i_2_n_0 ),
        .I2(\sw[15]_i_2_n_0 ),
        .I3(virtual_sw[9]),
        .O(\rx_data_reg[7]_25 ));
  (* SOFT_HLUTNM = "soft_lutpair84" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tx_bit_cnt[0]_i_1 
       (.I0(tx_state__0),
        .I1(\tx_bit_cnt_reg_n_0_[0] ),
        .O(\tx_bit_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair84" *) 
  LUT3 #(
    .INIT(8'h60)) 
    \tx_bit_cnt[1]_i_1 
       (.I0(\tx_bit_cnt_reg_n_0_[1] ),
        .I1(\tx_bit_cnt_reg_n_0_[0] ),
        .I2(tx_state__0),
        .O(\tx_bit_cnt[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT4 #(
    .INIT(16'h7800)) 
    \tx_bit_cnt[2]_i_1 
       (.I0(\tx_bit_cnt_reg_n_0_[0] ),
        .I1(\tx_bit_cnt_reg_n_0_[1] ),
        .I2(\tx_bit_cnt_reg_n_0_[2] ),
        .I3(tx_state__0),
        .O(\tx_bit_cnt[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAA2AAAAAA)) 
    \tx_bit_cnt[3]_i_1 
       (.I0(tx_shift),
        .I1(tx_state__0),
        .I2(\tx_bit_cnt_reg_n_0_[2] ),
        .I3(\tx_bit_cnt_reg_n_0_[0] ),
        .I4(\tx_bit_cnt_reg_n_0_[3] ),
        .I5(\tx_bit_cnt_reg_n_0_[1] ),
        .O(tx_bit_cnt));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT5 #(
    .INIT(32'h2AAA8000)) 
    \tx_bit_cnt[3]_i_2 
       (.I0(tx_state__0),
        .I1(\tx_bit_cnt_reg_n_0_[2] ),
        .I2(\tx_bit_cnt_reg_n_0_[1] ),
        .I3(\tx_bit_cnt_reg_n_0_[0] ),
        .I4(\tx_bit_cnt_reg_n_0_[3] ),
        .O(\tx_bit_cnt[3]_i_2_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \tx_bit_cnt_reg[0] 
       (.C(CLK),
        .CE(tx_bit_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\tx_bit_cnt[0]_i_1_n_0 ),
        .Q(\tx_bit_cnt_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \tx_bit_cnt_reg[1] 
       (.C(CLK),
        .CE(tx_bit_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\tx_bit_cnt[1]_i_1_n_0 ),
        .Q(\tx_bit_cnt_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \tx_bit_cnt_reg[2] 
       (.C(CLK),
        .CE(tx_bit_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\tx_bit_cnt[2]_i_1_n_0 ),
        .Q(\tx_bit_cnt_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \tx_bit_cnt_reg[3] 
       (.C(CLK),
        .CE(tx_bit_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\tx_bit_cnt[3]_i_2_n_0 ),
        .Q(\tx_bit_cnt_reg_n_0_[3] ));
  LUT3 #(
    .INIT(8'hB8)) 
    tx_busy_i_1
       (.I0(tx_busy),
        .I1(tx_state__0),
        .I2(tx_start),
        .O(tx_busy_i_1_n_0));
  FDCE #(
    .INIT(1'b0)) 
    tx_busy_reg
       (.C(CLK),
        .CE(1'b1),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(tx_busy_i_1_n_0),
        .Q(tx_busy));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tx_cnt0_carry
       (.CI(1'b0),
        .CO({tx_cnt0_carry_n_0,NLW_tx_cnt0_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(\tx_cnt_reg_n_0_[0] ),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({tx_cnt0_carry_n_4,tx_cnt0_carry_n_5,tx_cnt0_carry_n_6,tx_cnt0_carry_n_7}),
        .S({\tx_cnt_reg_n_0_[4] ,\tx_cnt_reg_n_0_[3] ,\tx_cnt_reg_n_0_[2] ,\tx_cnt_reg_n_0_[1] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tx_cnt0_carry__0
       (.CI(tx_cnt0_carry_n_0),
        .CO({tx_cnt0_carry__0_n_0,NLW_tx_cnt0_carry__0_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({tx_cnt0_carry__0_n_4,tx_cnt0_carry__0_n_5,tx_cnt0_carry__0_n_6,tx_cnt0_carry__0_n_7}),
        .S({\tx_cnt_reg_n_0_[8] ,\tx_cnt_reg_n_0_[7] ,\tx_cnt_reg_n_0_[6] ,\tx_cnt_reg_n_0_[5] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 tx_cnt0_carry__1
       (.CI(tx_cnt0_carry__0_n_0),
        .CO(NLW_tx_cnt0_carry__1_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({tx_cnt0_carry__1_n_4,tx_cnt0_carry__1_n_5,tx_cnt0_carry__1_n_6,tx_cnt0_carry__1_n_7}),
        .S({\tx_cnt_reg_n_0_[12] ,\tx_cnt_reg_n_0_[11] ,\tx_cnt_reg_n_0_[10] ,\tx_cnt_reg_n_0_[9] }));
  LUT2 #(
    .INIT(4'h2)) 
    \tx_cnt[0]_i_1 
       (.I0(tx_state__0),
        .I1(\tx_cnt_reg_n_0_[0] ),
        .O(\tx_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair85" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tx_cnt[10]_i_1 
       (.I0(tx_cnt0_carry__1_n_6),
        .I1(\tx_cnt[12]_i_3_n_0 ),
        .O(\tx_cnt[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair87" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tx_cnt[11]_i_1 
       (.I0(tx_cnt0_carry__1_n_5),
        .I1(\tx_cnt[12]_i_3_n_0 ),
        .O(\tx_cnt[11]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \tx_cnt[12]_i_1 
       (.I0(tx_state__0),
        .I1(tx_start),
        .O(tx_cnt));
  (* SOFT_HLUTNM = "soft_lutpair85" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tx_cnt[12]_i_2 
       (.I0(tx_cnt0_carry__1_n_4),
        .I1(\tx_cnt[12]_i_3_n_0 ),
        .O(\tx_cnt[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h02000000FFFFFFFF)) 
    \tx_cnt[12]_i_3 
       (.I0(tx_i_2_n_0),
        .I1(tx_i_3_n_0),
        .I2(\tx_cnt_reg_n_0_[7] ),
        .I3(\tx_cnt_reg_n_0_[10] ),
        .I4(\tx_cnt_reg_n_0_[0] ),
        .I5(tx_state__0),
        .O(\tx_cnt[12]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair95" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tx_cnt[1]_i_1 
       (.I0(tx_cnt0_carry_n_7),
        .I1(\tx_cnt[12]_i_3_n_0 ),
        .O(\tx_cnt[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair95" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tx_cnt[2]_i_1 
       (.I0(tx_cnt0_carry_n_6),
        .I1(\tx_cnt[12]_i_3_n_0 ),
        .O(\tx_cnt[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair93" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tx_cnt[3]_i_1 
       (.I0(tx_cnt0_carry_n_5),
        .I1(\tx_cnt[12]_i_3_n_0 ),
        .O(\tx_cnt[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair93" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tx_cnt[4]_i_1 
       (.I0(tx_cnt0_carry_n_4),
        .I1(\tx_cnt[12]_i_3_n_0 ),
        .O(\tx_cnt[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair91" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tx_cnt[5]_i_1 
       (.I0(tx_cnt0_carry__0_n_7),
        .I1(\tx_cnt[12]_i_3_n_0 ),
        .O(\tx_cnt[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair89" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tx_cnt[6]_i_1 
       (.I0(tx_cnt0_carry__0_n_6),
        .I1(\tx_cnt[12]_i_3_n_0 ),
        .O(\tx_cnt[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair91" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tx_cnt[7]_i_1 
       (.I0(tx_cnt0_carry__0_n_5),
        .I1(\tx_cnt[12]_i_3_n_0 ),
        .O(\tx_cnt[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair89" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tx_cnt[8]_i_1 
       (.I0(tx_cnt0_carry__0_n_4),
        .I1(\tx_cnt[12]_i_3_n_0 ),
        .O(\tx_cnt[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair87" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tx_cnt[9]_i_1 
       (.I0(tx_cnt0_carry__1_n_7),
        .I1(\tx_cnt[12]_i_3_n_0 ),
        .O(\tx_cnt[9]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \tx_cnt_reg[0] 
       (.C(CLK),
        .CE(tx_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\tx_cnt[0]_i_1_n_0 ),
        .Q(\tx_cnt_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \tx_cnt_reg[10] 
       (.C(CLK),
        .CE(tx_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\tx_cnt[10]_i_1_n_0 ),
        .Q(\tx_cnt_reg_n_0_[10] ));
  FDCE #(
    .INIT(1'b0)) 
    \tx_cnt_reg[11] 
       (.C(CLK),
        .CE(tx_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\tx_cnt[11]_i_1_n_0 ),
        .Q(\tx_cnt_reg_n_0_[11] ));
  FDCE #(
    .INIT(1'b0)) 
    \tx_cnt_reg[12] 
       (.C(CLK),
        .CE(tx_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\tx_cnt[12]_i_2_n_0 ),
        .Q(\tx_cnt_reg_n_0_[12] ));
  FDCE #(
    .INIT(1'b0)) 
    \tx_cnt_reg[1] 
       (.C(CLK),
        .CE(tx_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\tx_cnt[1]_i_1_n_0 ),
        .Q(\tx_cnt_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \tx_cnt_reg[2] 
       (.C(CLK),
        .CE(tx_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\tx_cnt[2]_i_1_n_0 ),
        .Q(\tx_cnt_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \tx_cnt_reg[3] 
       (.C(CLK),
        .CE(tx_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\tx_cnt[3]_i_1_n_0 ),
        .Q(\tx_cnt_reg_n_0_[3] ));
  FDCE #(
    .INIT(1'b0)) 
    \tx_cnt_reg[4] 
       (.C(CLK),
        .CE(tx_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\tx_cnt[4]_i_1_n_0 ),
        .Q(\tx_cnt_reg_n_0_[4] ));
  FDCE #(
    .INIT(1'b0)) 
    \tx_cnt_reg[5] 
       (.C(CLK),
        .CE(tx_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\tx_cnt[5]_i_1_n_0 ),
        .Q(\tx_cnt_reg_n_0_[5] ));
  FDCE #(
    .INIT(1'b0)) 
    \tx_cnt_reg[6] 
       (.C(CLK),
        .CE(tx_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\tx_cnt[6]_i_1_n_0 ),
        .Q(\tx_cnt_reg_n_0_[6] ));
  FDCE #(
    .INIT(1'b0)) 
    \tx_cnt_reg[7] 
       (.C(CLK),
        .CE(tx_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\tx_cnt[7]_i_1_n_0 ),
        .Q(\tx_cnt_reg_n_0_[7] ));
  FDCE #(
    .INIT(1'b0)) 
    \tx_cnt_reg[8] 
       (.C(CLK),
        .CE(tx_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\tx_cnt[8]_i_1_n_0 ),
        .Q(\tx_cnt_reg_n_0_[8] ));
  FDCE #(
    .INIT(1'b0)) 
    \tx_cnt_reg[9] 
       (.C(CLK),
        .CE(tx_cnt),
        .CLR(FSM_sequential_tx_state_reg_0),
        .D(\tx_cnt[9]_i_1_n_0 ),
        .Q(\tx_cnt_reg_n_0_[9] ));
  LUT6 #(
    .INIT(64'h0200000000000000)) 
    tx_i_1
       (.I0(tx_i_2_n_0),
        .I1(tx_i_3_n_0),
        .I2(\tx_cnt_reg_n_0_[7] ),
        .I3(\tx_cnt_reg_n_0_[10] ),
        .I4(\tx_cnt_reg_n_0_[0] ),
        .I5(tx_state__0),
        .O(tx_i_1_n_0));
  LUT6 #(
    .INIT(64'h0000000800000000)) 
    tx_i_2
       (.I0(\tx_cnt_reg_n_0_[4] ),
        .I1(\tx_cnt_reg_n_0_[2] ),
        .I2(\tx_cnt_reg_n_0_[3] ),
        .I3(\tx_cnt_reg_n_0_[8] ),
        .I4(\tx_cnt_reg_n_0_[9] ),
        .I5(\tx_cnt_reg_n_0_[6] ),
        .O(tx_i_2_n_0));
  LUT4 #(
    .INIT(16'hEFFF)) 
    tx_i_3
       (.I0(\tx_cnt_reg_n_0_[11] ),
        .I1(\tx_cnt_reg_n_0_[5] ),
        .I2(\tx_cnt_reg_n_0_[12] ),
        .I3(\tx_cnt_reg_n_0_[1] ),
        .O(tx_i_3_n_0));
  FDPE #(
    .INIT(1'b1)) 
    tx_reg
       (.C(CLK),
        .CE(tx_i_1_n_0),
        .D(\tx_shift_reg_n_0_[0] ),
        .PRE(FSM_sequential_tx_state_reg_0),
        .Q(UART_TX_OBUF));
  LUT2 #(
    .INIT(4'h8)) 
    \tx_shift[0]_i_1 
       (.I0(tx_state__0),
        .I1(\tx_shift_reg_n_0_[1] ),
        .O(tx_shift0_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair83" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[1]_i_1 
       (.I0(\tx_shift_reg_n_0_[2] ),
        .I1(tx_state__0),
        .I2(\tx_shift_reg[8]_0 [0]),
        .O(tx_shift0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair83" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[2]_i_1 
       (.I0(\tx_shift_reg_n_0_[3] ),
        .I1(tx_state__0),
        .I2(\tx_shift_reg[8]_0 [1]),
        .O(tx_shift0_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair82" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[3]_i_1 
       (.I0(\tx_shift_reg_n_0_[4] ),
        .I1(tx_state__0),
        .I2(\tx_shift_reg[8]_0 [2]),
        .O(tx_shift0_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair82" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[4]_i_1 
       (.I0(\tx_shift_reg_n_0_[5] ),
        .I1(tx_state__0),
        .I2(\tx_shift_reg[8]_0 [3]),
        .O(tx_shift0_in[4]));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[5]_i_1 
       (.I0(\tx_shift_reg_n_0_[6] ),
        .I1(tx_state__0),
        .I2(\tx_shift_reg[8]_0 [4]),
        .O(tx_shift0_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[6]_i_1 
       (.I0(\tx_shift_reg_n_0_[7] ),
        .I1(tx_state__0),
        .I2(\tx_shift_reg[8]_0 [5]),
        .O(tx_shift0_in[6]));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[7]_i_1 
       (.I0(\tx_shift_reg_n_0_[8] ),
        .I1(tx_state__0),
        .I2(\tx_shift_reg[8]_0 [6]),
        .O(tx_shift0_in[7]));
  LUT3 #(
    .INIT(8'hE0)) 
    \tx_shift[8]_i_1 
       (.I0(tx_start),
        .I1(tx_state__0),
        .I2(\tx_cnt[12]_i_3_n_0 ),
        .O(tx_shift));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \tx_shift[8]_i_2 
       (.I0(tx_state__0),
        .I1(\tx_shift_reg[8]_0 [7]),
        .O(tx_shift0_in[8]));
  FDPE #(
    .INIT(1'b1)) 
    \tx_shift_reg[0] 
       (.C(CLK),
        .CE(tx_shift),
        .D(tx_shift0_in[0]),
        .PRE(FSM_sequential_tx_state_reg_0),
        .Q(\tx_shift_reg_n_0_[0] ));
  FDPE #(
    .INIT(1'b1)) 
    \tx_shift_reg[1] 
       (.C(CLK),
        .CE(tx_shift),
        .D(tx_shift0_in[1]),
        .PRE(FSM_sequential_tx_state_reg_0),
        .Q(\tx_shift_reg_n_0_[1] ));
  FDPE #(
    .INIT(1'b1)) 
    \tx_shift_reg[2] 
       (.C(CLK),
        .CE(tx_shift),
        .D(tx_shift0_in[2]),
        .PRE(FSM_sequential_tx_state_reg_0),
        .Q(\tx_shift_reg_n_0_[2] ));
  FDPE #(
    .INIT(1'b1)) 
    \tx_shift_reg[3] 
       (.C(CLK),
        .CE(tx_shift),
        .D(tx_shift0_in[3]),
        .PRE(FSM_sequential_tx_state_reg_0),
        .Q(\tx_shift_reg_n_0_[3] ));
  FDPE #(
    .INIT(1'b1)) 
    \tx_shift_reg[4] 
       (.C(CLK),
        .CE(tx_shift),
        .D(tx_shift0_in[4]),
        .PRE(FSM_sequential_tx_state_reg_0),
        .Q(\tx_shift_reg_n_0_[4] ));
  FDPE #(
    .INIT(1'b1)) 
    \tx_shift_reg[5] 
       (.C(CLK),
        .CE(tx_shift),
        .D(tx_shift0_in[5]),
        .PRE(FSM_sequential_tx_state_reg_0),
        .Q(\tx_shift_reg_n_0_[5] ));
  FDPE #(
    .INIT(1'b1)) 
    \tx_shift_reg[6] 
       (.C(CLK),
        .CE(tx_shift),
        .D(tx_shift0_in[6]),
        .PRE(FSM_sequential_tx_state_reg_0),
        .Q(\tx_shift_reg_n_0_[6] ));
  FDPE #(
    .INIT(1'b1)) 
    \tx_shift_reg[7] 
       (.C(CLK),
        .CE(tx_shift),
        .D(tx_shift0_in[7]),
        .PRE(FSM_sequential_tx_state_reg_0),
        .Q(\tx_shift_reg_n_0_[7] ));
  FDPE #(
    .INIT(1'b1)) 
    \tx_shift_reg[8] 
       (.C(CLK),
        .CE(tx_shift),
        .D(tx_shift0_in[8]),
        .PRE(FSM_sequential_tx_state_reg_0),
        .Q(\tx_shift_reg_n_0_[8] ));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
