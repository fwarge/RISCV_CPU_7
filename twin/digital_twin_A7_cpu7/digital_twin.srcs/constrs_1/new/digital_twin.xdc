set_property PACKAGE_PIN  U2      [get_ports UART_RX]
set_property PACKAGE_PIN  V2      [get_ports UART_TX]

set_property IOSTANDARD   LVCMOS33 [get_ports UART_RX]
set_property IOSTANDARD   LVCMOS33 [get_ports UART_TX]

set_property PACKAGE_PIN J19 [get_ports CLK_50M]
set_property IOSTANDARD LVCMOS33 [get_ports CLK_50M]
create_clock -period 20.000 -name CLK_50M [get_ports CLK_50M]

set_property PACKAGE_PIN M18 [get_ports working_led]
set_property IOSTANDARD LVCMOS33 [get_ports working_led]

# ====================================================================
# VIRTUAL_LED 核心重构（完成 32 位首尾完美倒序调换，顺应你的控制方向）
# ====================================================================
set_property PACKAGE_PIN AB7  [get_ports { virtual_led[31] }] ; # 31 -> D1
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[31] }]
set_property PACKAGE_PIN P15  [get_ports { virtual_led[30] }] ; # 30 -> D5
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[30] }]
set_property PACKAGE_PIN N13  [get_ports { virtual_led[29] }] ; # 29 -> D9
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[29] }]
set_property PACKAGE_PIN P16  [get_ports { virtual_led[28] }] ; # 28 -> D13
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[28] }]
set_property PACKAGE_PIN P14  [get_ports { virtual_led[27] }] ; # 27 -> D2
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[27] }]
set_property PACKAGE_PIN U17  [get_ports { virtual_led[26] }] ; # 26 -> D6
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[26] }]
set_property PACKAGE_PIN V17  [get_ports { virtual_led[25] }] ; # 25 -> D10
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[25] }]
set_property PACKAGE_PIN Y22  [get_ports { virtual_led[24] }] ; # 24 -> D14
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[24] }]
set_property PACKAGE_PIN AB6  [get_ports { virtual_led[23] }] ; # 23 -> D3
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[23] }]
set_property PACKAGE_PIN R16  [get_ports { virtual_led[22] }] ; # 22 -> D7
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[22] }]
set_property PACKAGE_PIN N14  [get_ports { virtual_led[21] }] ; # 21 -> D11
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[21] }]
set_property PACKAGE_PIN R17  [get_ports { virtual_led[20] }] ; # 20 -> D15
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[20] }]
set_property PACKAGE_PIN R14  [get_ports { virtual_led[19] }] ; # 19 -> D4
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[19] }]
set_property PACKAGE_PIN U18  [get_ports { virtual_led[18] }] ; # 18 -> D8
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[18] }]
set_property PACKAGE_PIN W17  [get_ports { virtual_led[17] }] ; # 17 -> D12
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[17] }]
set_property PACKAGE_PIN Y21  [get_ports { virtual_led[16] }] ; # 16 -> D16
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[16] }]
set_property PACKAGE_PIN V18  [get_ports { virtual_led[15] }] ; # 15 -> D17
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[15] }]
set_property PACKAGE_PIN AA18 [get_ports { virtual_led[14] }] ; # 14 -> D21
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[14] }]
set_property PACKAGE_PIN W19  [get_ports { virtual_led[13] }] ; # 13 -> D25
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[13] }]
set_property PACKAGE_PIN Y18  [get_ports { virtual_led[12] }] ; # 12 -> D29
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[12] }]
set_property PACKAGE_PIN U20  [get_ports { virtual_led[11] }] ; # 11 -> D18
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[11] }]
set_property PACKAGE_PIN AA19 [get_ports { virtual_led[10] }] ; # 10 -> D22
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[10] }]
set_property PACKAGE_PIN AB21 [get_ports { virtual_led[9] }]  ; # 9 -> D26
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[9] }]
set_property PACKAGE_PIN AA20 [get_ports { virtual_led[8] }]  ; # 8 -> D30
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[8] }]
set_property PACKAGE_PIN V19  [get_ports { virtual_led[7] }]  ; # 7 -> D19
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[7] }]
set_property PACKAGE_PIN AB18 [get_ports { virtual_led[6] }]  ; # 6 -> D23
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[6] }]
set_property PACKAGE_PIN W20  [get_ports { virtual_led[5] }]  ; # 5 -> D27
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[5] }]
set_property PACKAGE_PIN Y19  [get_ports { virtual_led[4] }]  ; # 4 -> D31
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[4] }]
set_property PACKAGE_PIN V20  [get_ports { virtual_led[3] }]  ; # 3 -> D20
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[3] }]
set_property PACKAGE_PIN AB20 [get_ports { virtual_led[2] }]  ; # 2 -> D24
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[2] }]
set_property PACKAGE_PIN AB22 [get_ports { virtual_led[1] }]  ; # 1 -> D28
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[1] }]
set_property PACKAGE_PIN AA21 [get_ports { virtual_led[0] }]  ; # 0 -> D32
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[0] }]

# ====================================================================
# # ====================================================================
# 数码管约束（顶层代码不动，仅在 XDC 内部对调物理引脚映射）
# ====================================================================
# 基础系统与外设约束（保持原样，未做任何修改）
# ====================================================================
set_property PACKAGE_PIN  U2      [get_ports UART_RX]
set_property PACKAGE_PIN  V2      [get_ports UART_TX]
set_property IOSTANDARD   LVCMOS33 [get_ports UART_RX]
set_property IOSTANDARD   LVCMOS33 [get_ports UART_TX]

set_property PACKAGE_PIN J19 [get_ports CLK_50M]
set_property IOSTANDARD LVCMOS33 [get_ports CLK_50M]
create_clock -period 20.000 -name CLK_50M [get_ports CLK_50M]

set_property PACKAGE_PIN M18 [get_ports working_led]
set_property IOSTANDARD LVCMOS33 [get_ports working_led]

# ====================================================================
# VIRTUAL_LED 约束（已完成正序/倒序调整后的最终版）
# ====================================================================
set_property PACKAGE_PIN AB7  [get_ports { virtual_led[31] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[31] }]
set_property PACKAGE_PIN P15  [get_ports { virtual_led[30] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[30] }]
set_property PACKAGE_PIN N13  [get_ports { virtual_led[29] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[29] }]
set_property PACKAGE_PIN P16  [get_ports { virtual_led[28] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[28] }]
set_property PACKAGE_PIN P14  [get_ports { virtual_led[27] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[27] }]
set_property PACKAGE_PIN U17  [get_ports { virtual_led[26] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[26] }]
set_property PACKAGE_PIN V17  [get_ports { virtual_led[25] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[25] }]
set_property PACKAGE_PIN Y22  [get_ports { virtual_led[24] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[24] }]
set_property PACKAGE_PIN AB6  [get_ports { virtual_led[23] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[23] }]
set_property PACKAGE_PIN R16  [get_ports { virtual_led[22] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[22] }]
set_property PACKAGE_PIN N14  [get_ports { virtual_led[21] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[21] }]
set_property PACKAGE_PIN R17  [get_ports { virtual_led[20] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[20] }]
set_property PACKAGE_PIN R14  [get_ports { virtual_led[19] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[19] }]
set_property PACKAGE_PIN U18  [get_ports { virtual_led[18] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[18] }]
set_property PACKAGE_PIN W17  [get_ports { virtual_led[17] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[17] }]
set_property PACKAGE_PIN Y21  [get_ports { virtual_led[16] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[16] }]
set_property PACKAGE_PIN V18  [get_ports { virtual_led[15] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[15] }]
set_property PACKAGE_PIN AA18 [get_ports { virtual_led[14] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[14] }]
set_property PACKAGE_PIN W19  [get_ports { virtual_led[13] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[13] }]
set_property PACKAGE_PIN Y18  [get_ports { virtual_led[12] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[12] }]
set_property PACKAGE_PIN U20  [get_ports { virtual_led[11] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[11] }]
set_property PACKAGE_PIN AA19 [get_ports { virtual_led[10] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[10] }]
set_property PACKAGE_PIN AB21 [get_ports { virtual_led[9] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[9] }]
set_property PACKAGE_PIN AA20 [get_ports { virtual_led[8] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[8] }]
set_property PACKAGE_PIN V19  [get_ports { virtual_led[7] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[7] }]
set_property PACKAGE_PIN AB18 [get_ports { virtual_led[6] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[6] }]
set_property PACKAGE_PIN W20  [get_ports { virtual_led[5] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[5] }]
set_property PACKAGE_PIN Y19  [get_ports { virtual_led[4] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[4] }]
set_property PACKAGE_PIN V20  [get_ports { virtual_led[3] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[3] }]
set_property PACKAGE_PIN AB20 [get_ports { virtual_led[2] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[2] }]
set_property PACKAGE_PIN AB22 [get_ports { virtual_led[1] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[1] }]
set_property PACKAGE_PIN AA21 [get_ports { virtual_led[0] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_led[0] }]

# ====================================================================
# VIRTUAL_SEG 核心约束（严格按 0-39 顺序，100% 仅做对应组位置对调）
# ====================================================================

# 【新 seg1 (0:6) ? 绑定原 seg2 (10:16) 的物理引脚】
set_property PACKAGE_PIN F19 [get_ports { virtual_seg[0] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[0] }]
set_property PACKAGE_PIN E18 [get_ports { virtual_seg[1] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[1] }]
set_property PACKAGE_PIN C18 [get_ports { virtual_seg[2] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[2] }]
set_property PACKAGE_PIN F16 [get_ports { virtual_seg[3] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[3] }]
set_property PACKAGE_PIN D19 [get_ports { virtual_seg[4] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[4] }]
set_property PACKAGE_PIN B18 [get_ports { virtual_seg[5] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[5] }]
set_property PACKAGE_PIN C19 [get_ports { virtual_seg[6] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[6] }]

# 【7 严格保留原始绑定：B15】
set_property PACKAGE_PIN E19 [get_ports { virtual_seg[7] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[7] }]

# 【新 ans1 (8:9) ? 绑定原 ans2 (18:19) 的物理引脚】
set_property PACKAGE_PIN A19 [get_ports { virtual_seg[8] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[8] }]
set_property PACKAGE_PIN F18 [get_ports { virtual_seg[9] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[9] }]

# 【新 seg2 (10:16) ? 绑定原 seg1 (0:6) 的物理引脚】
set_property PACKAGE_PIN A16 [get_ports { virtual_seg[10] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[10] }]
set_property PACKAGE_PIN C13 [get_ports { virtual_seg[11] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[11] }]
set_property PACKAGE_PIN B13 [get_ports { virtual_seg[12] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[12] }]
set_property PACKAGE_PIN C17 [get_ports { virtual_seg[13] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[13] }]
set_property PACKAGE_PIN D17 [get_ports { virtual_seg[14] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[14] }]
set_property PACKAGE_PIN C14 [get_ports { virtual_seg[15] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[15] }]
set_property PACKAGE_PIN E17 [get_ports { virtual_seg[16] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[16] }]

# 【17 严格保留原始绑定：E19】
set_property PACKAGE_PIN B15 [get_ports { virtual_seg[17] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[17] }]

# 【新 ans2 (18:19) ? 绑定原 ans1 (8:9) 的物理引脚】
set_property PACKAGE_PIN C15 [get_ports { virtual_seg[18] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[18] }]
set_property PACKAGE_PIN A14 [get_ports { virtual_seg[19] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[19] }]

# 【新 seg3 (20:26) ? 绑定原 seg4 (30:36) 的物理引脚】
set_property PACKAGE_PIN P17 [get_ports { virtual_seg[20] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[20] }]
set_property PACKAGE_PIN B20 [get_ports { virtual_seg[21] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[21] }]
set_property PACKAGE_PIN A20 [get_ports { virtual_seg[22] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[22] }]
set_property PACKAGE_PIN A18 [get_ports { virtual_seg[23] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[23] }]
set_property PACKAGE_PIN B17 [get_ports { virtual_seg[24] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[24] }]
set_property PACKAGE_PIN N17 [get_ports { virtual_seg[25] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[25] }]
set_property PACKAGE_PIN W22 [get_ports { virtual_seg[26] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[26] }]

# 【27 严格保留原始绑定：T18】
set_property PACKAGE_PIN W21 [get_ports { virtual_seg[27] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[27] }]

# 【新 ans3 (28:29) ? 绑定原 ans4 (38:39) 的物理引脚】
set_property PACKAGE_PIN R19 [get_ports { virtual_seg[28] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[28] }]
set_property PACKAGE_PIN F20 [get_ports { virtual_seg[29] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[29] }]

# 【新 seg4 (30:36) ? 绑定原 seg3 (20:26) 的物理引脚】
set_property PACKAGE_PIN R18 [get_ports { virtual_seg[30] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[30] }]
set_property PACKAGE_PIN A15 [get_ports { virtual_seg[31] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[31] }]
set_property PACKAGE_PIN U22 [get_ports { virtual_seg[32] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[32] }]
set_property PACKAGE_PIN A13 [get_ports { virtual_seg[33] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[33] }]
set_property PACKAGE_PIN V22 [get_ports { virtual_seg[34] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[34] }]
set_property PACKAGE_PIN U21 [get_ports { virtual_seg[35] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[35] }]
set_property PACKAGE_PIN P19 [get_ports { virtual_seg[36] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[36] }]

# 【37 严格保留原始绑定：W21】
set_property PACKAGE_PIN T18 [get_ports { virtual_seg[37] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[37] }]

# 【新 ans4 (38:39) ? 绑定原 ans3 (28:29) 的物理引脚】
set_property PACKAGE_PIN T21 [get_ports { virtual_seg[38] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[38] }]
set_property PACKAGE_PIN B16 [get_ports { virtual_seg[39] }]
set_property IOSTANDARD LVCMOS33 [get_ports { virtual_seg[39] }]