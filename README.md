# RV32I 七指令单周期 CPU

本工程从零实现 `ADD、SUB、AND、OR、LW、SW、BEQ` 七条 RV32I 指令，使用 SystemVerilog 编写，目标工具为 Vivado 2023.2，目标器件为 `xc7a35tfgg484-2`。

## 目录

- `rtl`：可综合 CPU、指令存储器和数据存储器。
- `sim`：自检式 TestBench。
- `scripts`：创建 Vivado 工程及一键运行 XSim 的脚本。
- `mem`：汇编程序与后续存储器初始化文件。
- `constraints`：后续平台约束。
- `trace`：后续24条指令 Trace 测试。
- `twin`：后续 Artix-7 数字孪生适配。
- `docs、reports、video`：比赛提交材料。
- `build`：脚本生成的 Vivado/XSim 文件。
- `logs`：编译、展开和仿真日志。

## 模块划分

| 文件 | 功能 |
|---|---|
| `rv32_alu.sv` | 加、减、按位与、按位或及零标志 |
| `rv32_decoder.sv` | 严格识别七条指令并生成控制信号 |
| `rv32_immgen.sv` | I、S、B 型立即数符号扩展 |
| `rv32_regfile.sv` | 32个32位寄存器，x0恒为0 |
| `rv32_pc.sv` | 高有效同步复位的程序计数器 |
| `myCPU.sv` | 单周期数据通路、分支、写回、故障门控和调试接口 |
| `rv32_imem.sv` | 异步读指令存储器 |
| `rv32_dmem.sv` | 异步读、同步写数据存储器 |
| `miniRV_SoC.sv` | CPU和两类存储器的顶层封装 |

## 一键仿真

双击 `run_sim.bat`。脚本依次调用 Vivado 2023.2 的 `xvlog、xelab、xsim`，成功时显示：

```text
ALL TESTS PASSED
```

完整日志位于 `logs/xsim_run.log`。

## 综合检查

双击 `run_synth.bat` 可以运行 Vivado 综合。成功后，资源利用率与综合时序报告位于 `reports`。数字孪生平台的实现和比特流需要等官方顶层及 XDC 接入后再运行。

## 图形界面

先双击 `create_project.bat`，成功后打开 `build/vivado/cpu7.xpr`。设计顶层已经设置为 `miniRV_SoC`，仿真顶层已经设置为 `tb_cpu_7inst`。在 Vivado 中点击 `Run Simulation -> Run Behavioral Simulation`，再在 Tcl Console 输入 `run all`。

## 当前验证范围

TestBench 使用独立参考模型逐周期核对 PC、寄存器写回、数据存储器和调试接口，并覆盖七条指令、数据依赖、32位回绕、x0写入丢弃、正负立即数、BEQ采取/不采取/向后跳转、复位副作用门控，以及非法指令和非对齐访问停机。

这是七条基础指令版本。比赛最终版本还需按最新命题要求扩展指令、运行官方 Trace，并接入官方数字孪生模板。
