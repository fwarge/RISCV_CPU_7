# 存储器程序

`program_7inst.asm` 是便于阅读的七指令示例，`program.mem` 和 `data.mem` 是对应的综合初始化数据。当前自动仿真由 `sim/tb_cpu_7inst.sv` 独立构造机器码并初始化存储器，以便覆盖更多边界情况。

接入官方数字孪生工程时，再用 RARS 导出机器码，并转换为 Vivado IROM/DRAM 使用的 COE 文件。
