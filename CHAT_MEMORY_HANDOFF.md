# 新对话交接：集创赛 RISC-V CPU 项目

更新时间：2026-09-07（Asia/Shanghai）

## 给新对话中的 Codex

请先完整阅读本文件，再继续协助用户。不要从头重复扫描已经确认的信息；若准备修改工程，先检查磁盘上的最新文件和日志。始终使用简体中文回复。

用户偏好与约束：

- 回答直接、准确，内容不严谨时明确指出。
- 除非用户明确要求，不修改已有注释；新增注释遵循所在文件风格。
- 修改代码时说明改了哪些代码、如何使用，并一次性提供可运行版本。
- 读取、分析、查看日志可以直接进行。
- 涉及删除、覆盖、移动、安装、联网下载、全局配置或影响系统/Git的高风险操作时，先用中文说明影响并征得确认；用户已经明确授权创建和完善 `D:\desktop\FPGA\Xilinx` 下的本项目以及运行本机仿真、综合。
- 明确要求生成电路图、波形图、函数图像等图片时，必须实际生成并提供文件。

## 用户当前目标

参加2026年第十届全国大学生集成电路创新创业大赛职业技能赛项，处理器设计与应用赛道，奕斯伟计算企业命题“RISC-V CPU设计”。用户希望从零掌握并完成CPU设计、仿真、Trace验证、数字孪生、文档和演示。

目前已完成一套独立的七指令单周期CPU工程框架，下一阶段是在现有工程上继续理解代码、扩展官方要求的指令、接入Trace和Artix-7数字孪生平台。

## 赛题要求与已确认信息

基础七条RV32I指令：

```text
ADD SUB AND OR LW SW BEQ
```

本地资料给出的进阶24条指令：

```text
add sub and or xor sll srl sra
addi andi ori xori slli srli srai
lw jalr sw beq bne blt bge lui jal
```

本地PPT概述曾提到乘法，但精确24条指令表和Trace目标没有 `mul`。最终以官方QQ群最新通知和最终测试列表为准。

参赛官方QQ群：`979938370`。

此前查到的职业技能企业命题日程：

- 报名：2026-05-15至2026-07-15。
- 初赛作品提交截止：2026-09-10。
- 初赛评审：2026年9月。
- 全国决赛：2026年10月下旬。

提交内容不只是Vivado工程，通常还包括汇报PPT、详细设计方案、仿真验证报告、原理/结构图、完整操作演示视频，以及通知要求的其他材料。

## 原始资料位置

资料根目录已经从曾经拼错的 `RICSV-CPU全套资料工具` 改名/移动为：

```text
D:\desktop\RISCV-CPU
```

重要目录：

```text
D:\desktop\RISCV-CPU\1.vivado工具包
D:\desktop\RISCV-CPU\2.孪生模版工程+原理图+引脚连接详情
D:\desktop\RISCV-CPU\3.孪生平台连接资料包和步骤
D:\desktop\RISCV-CPU\5.奕斯伟计算企业命题作品材料参考模板
D:\desktop\RISCV-CPU\test2-riscv-cpu设计实验
```

六个学生实验工程：

1. ALU：`D:\desktop\RISCV-CPU\test2-riscv-cpu设计实验\1 运算器\student\alu\rv32icpu.xpr`
2. 数据通路：`D:\desktop\RISCV-CPU\test2-riscv-cpu设计实验\2 数据通路实验\学生版\datapath\rv32icpu.xpr`
3. 存储器：`D:\desktop\RISCV-CPU\test2-riscv-cpu设计实验\3 存储器实验\学生版\MemExt\rv32icpu.xpr`
4. 控制器：`D:\desktop\RISCV-CPU\test2-riscv-cpu设计实验\4 控制器实验\学生版\rv32icpu\rv32icpu.xpr`
5. CPU验证：`D:\desktop\RISCV-CPU\test2-riscv-cpu设计实验\5 CPU验证实验\学生版\MiniRV\MiniRV.xpr`
6. 上板：`D:\desktop\RISCV-CPU\test2-riscv-cpu设计实验\6 上板测试实验\学生版\MiniRV\MiniRV.xpr`

学生版是教学骨架，很多模块只有端口或TODO，需要自行实现；教师版是对应实验的参考答案，不代表每个教师版都是完整比赛作品。教师代码只用于理解接口和局部排错，不应直接作为参赛作品提交。

## FPGA与开发环境

本机已安装：

```text
Vivado 2023.2
E:\Xilinx\Vivado\2023.2
```

已确认可用工具：`vivado.bat`、`xvlog.bat`、`xelab.bat`、`xsim.bat`。

许可证此前在Vivado License Manager中确认：CRC Okay、Host IDs Match Yes、Permanent、Version Limit 2037.05。

器件区别：

- 配套教学/实体上板工程：Kintex-7，`xc7k325tffg900-2`。
- 官方A7数字孪生模板：Artix-7，`xc7a35tfgg484-2`。

本项目使用SystemVerilog（`.sv`）。Vivado界面显示Target Language为Verilog只是工程默认生成语言，不妨碍`.sv`按SystemVerilog编译。Vitis HLS把C/C++综合为RTL/IP，本题CPU核心采用SystemVerilog，不使用HLS开发。

## 已创建的独立工程

工程根目录：

```text
D:\desktop\FPGA\Xilinx\RISCV_CPU_7
```

目录结构：

```text
RISCV_CPU_7
├─ rtl          可综合CPU与存储器
├─ sim          自检式TestBench
├─ mem          示例汇编和MEM初始化文件
├─ scripts      Vivado建工程、XSim、综合脚本
├─ constraints  后续平台约束
├─ trace        后续Trace测试
├─ twin         后续数字孪生适配
├─ docs         设计报告与PPT
├─ reports      综合报告
├─ video        演示视频
├─ build        Vivado/XSim生成物
├─ logs         编译、仿真、综合日志
└─ README.md    使用说明
```

已生成Vivado工程：

```text
D:\desktop\FPGA\Xilinx\RISCV_CPU_7\build\vivado\cpu7.xpr
```

已配置：

```text
目标器件：xc7a35tfgg484-2
设计顶层：miniRV_SoC
仿真顶层：tb_cpu_7inst
设计语言：SystemVerilog
仿真器：XSim 2023.2
```

## 已实现的RTL

`rtl` 文件：

- `rv32_alu.sv`：32位ADD、SUB、AND、OR和Zero。
- `rv32_decoder.sv`：严格识别七条指令的opcode/funct3/funct7，生成控制信号。
- `rv32_immgen.sv`：I、S、B型立即数符号扩展。
- `rv32_regfile.sv`：32×32位寄存器，双异步读、上升沿写、同步复位清零、x0恒零；实例名 `u_rf`，数组名 `regs`。
- `rv32_pc.sv`：高有效同步复位PC，故障时停住。
- `rv32_imem.sv`：异步读指令存储器，可用MEM文件初始化；实例名 `Mem_IROM`，数组名 `mem`。
- `rv32_dmem.sv`：异步读、同步写数据存储器，可初始化；实例名 `Mem_DRAM`，数组名 `mem`。
- `myCPU.sv`：单周期数据通路、访存、BEQ、写回、调试接口和故障锁存。
- `miniRV_SoC.sv`：CPU与IROM/DRAM顶层封装，实例名 `Core_cpu`。

顶层兼容本地官方Trace风格的五个调试端口：

```text
debug_wb_have_inst
debug_wb_pc
debug_wb_ena
debug_wb_reg
debug_wb_value
```

另外增加 `fault` 输出。非法编码、PC未按4字节对齐、LW/SW地址未按4字节对齐、实际采取的BEQ目标未按4字节对齐时：立即阻止寄存器/存储器副作用、PC停住，并将fault锁存到复位。

默认综合程序和数据：

```text
mem\program.mem
mem\data.mem
mem\program_7inst.asm
```

## 自动仿真

运行入口：

```text
D:\desktop\FPGA\Xilinx\RISCV_CPU_7\run_sim.bat
```

脚本依次调用：

```text
xvlog --sv
xelab
xsim
```

成功标记：

```text
ALL TESTS PASSED
```

TestBench：

```text
D:\desktop\FPGA\Xilinx\RISCV_CPU_7\sim\tb_cpu_7inst.sv
```

它使用独立参考模型逐提交核对PC、debug写回、32个寄存器和数据存储器，而不只是看波形。已覆盖：

- ADD、SUB、AND、OR、LW、SW、BEQ。
- 数据依赖、32位加减回绕、按位逻辑。
- x0写入丢弃、LW到x0。
- LW/SW正负立即数、SW后LW。
- BEQ采取、不采取、正偏移、负偏移循环。
- 未采取且编码偏移未对齐的BEQ不应错误触发目标对齐故障。
- 复位期间禁止提交和存储器写入。
- 非法指令、未对齐LW、未对齐SW、未对齐的taken BEQ故障。
- fault锁存与复位恢复。

最后一次真实运行结果：

```text
PASS: reference model checked 136 instruction commits
Coverage ADD=30 SUB=30 AND=25 OR=25 LW=13 SW=2 BEQ=11
Coverage BEQ_taken=6 BEQ_not_taken=5 negative_branch=3 negative_memory=2 x0_discard=2 LW_x0=1
PASS: fault scenario 1
PASS: fault scenario 2
PASS: fault scenario 3
PASS: fault scenario 4
PASS: reset recovers normal execution after fault
Checked commits=138; random R instructions=96; fault scenarios=4
ALL TESTS PASSED
```

日志与波形：

```text
D:\desktop\FPGA\Xilinx\RISCV_CPU_7\logs\xsim_run.log
D:\desktop\FPGA\Xilinx\RISCV_CPU_7\build\xsim\cpu7_sim.wdb
```

## Vivado工程与综合

重新生成/更新工程：

```text
D:\desktop\FPGA\Xilinx\RISCV_CPU_7\create_project.bat
```

图形界面仿真：打开 `build\vivado\cpu7.xpr`，点击 `Run Simulation -> Run Behavioral Simulation`，必要时在Tcl Console输入 `run all`。

综合入口：

```text
D:\desktop\FPGA\Xilinx\RISCV_CPU_7\run_synth.bat
```

最后一次真实综合结果：

```text
Vivado 2023.2
目标：xc7a35tfgg484-2
错误：0
严重警告：0
Slice LUTs：1115（5.36%）
Slice Registers：513（1.23%）
Block RAM Tile：0.5（1.00%）
```

综合报告：

```text
D:\desktop\FPGA\Xilinx\RISCV_CPU_7\reports\utilization_synth.rpt
D:\desktop\FPGA\Xilinx\RISCV_CPU_7\reports\timing_synth.rpt
```

综合器警告主要是译码器/立即数模块没有使用32位指令中的无关位，属于当前七指令设计的预期提示。当前没有XDC，因此还未进行实现和生成比特流。

## 数字孪生与上板资料

A7数字孪生模板：

```text
D:\desktop\RISCV-CPU\2.孪生模版工程+原理图+引脚连接详情\digital_twin_A7_0706\digital_twin_A7\digital_twin.xpr
```

模板中应主要在 `student_top.sv` 下接入自己的设计。保持官方 `top.sv`、`uart.sv`、`twin_controller.sv` 和 `digital_twin.xdc` 的平台通信结构。

模板接口大意：

```text
w_clk_50Mhz
w_clk_rst
virtual_key
virtual_sw
virtual_led
virtual_seg
```

上板阶段还要处理Bridge/MMIO。资料中的地址：

```text
0xF000、0xF004：拨码开关
0xF010：按键
0xF020~0xF03C：数码管
0xF040：LED
```

## Trace信息

本地Trace说明：

```text
D:\desktop\RISCV-CPU\test2-riscv-cpu设计实验\附录3 Trace测试说明.pdf
```

本地教师资料中可找到测试框架：

```text
D:\desktop\RISCV-CPU\test2-riscv-cpu设计实验\5 CPU验证实验\教师版\cdp-tests
```

使用时应单独复制测试框架，再用自己的 `mySoC`/RTL替换，不直接提交教师CPU源码。Makefile依赖POSIX命令，建议在WSL2 Ubuntu中运行。此前确认的典型命令：

```bash
make
make run TEST=add
python3 run_all_tests.py
gtkwave waveform/add.vcd
```

本地生成数据表明配套测试曾使用Verilator 5.008；精确复现时优先匹配该版本。

## 下一阶段待办

按优先顺序继续：

1. 带用户阅读现有七指令工程，理解每个模块和每个控制信号。
2. 在保持当前七指令回归测试持续通过的前提下，增加17条进阶指令。
3. 扩展ALU、译码、立即数和next-PC选择，给每组新增指令增加自检。
4. 建立独立Trace副本并跑官方全部指令测试。
5. 把自己的CPU接入A7数字孪生模板和 `student_top.sv`。
6. 补Bridge/MMIO、汇编演示程序、COE/MEM生成流程。
7. 运行综合、实现、时序检查和孪生演示。
8. 完成设计报告、验证报告、PPT和视频。

不要将当前七指令工程描述成已经可以直接提交的完整比赛作品：它是已通过仿真和综合的可靠基础版本，仍缺官方进阶指令、Trace全测、数字孪生适配和提交材料。

## 新对话建议首条指令

用户可在新对话中上传本文件并发送：

```text
请完整阅读附件中的项目交接记忆，并读取 D:\desktop\FPGA\Xilinx\RISCV_CPU_7 的最新文件和仿真日志。在现有七指令CPU工程基础上继续，不要从头重建，也不要使用教师版核心代码。先告诉我当前状态，再按照我的下一项要求执行。
```
