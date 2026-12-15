# RV32I 七指令单周期 CPU

本工程从零实现 `ADD、SUB、AND、OR、LW、SW、BEQ` 七条 RV32I 指令，使用 SystemVerilog 编写，目标工具为 Vivado 2023.2，目标器件为 `xc7a35tfgg484-2`。

## 目录

- `rtl`：可综合 CPU、指令存储器和数据存储器。
- `sim`：自检式 TestBench。
- `scripts`：创建工程、运行 XSim、综合及数字孪生实现的脚本。
- `mem`：汇编程序与后续存储器初始化文件。
- `constraints`：后续平台约束。
- `trace`：后续24条指令 Trace 测试。
- `twin`：Artix-7 数字孪生模板工作副本与适配层。
- `artifacts`：经过检查的数字孪生比特流与布局布线检查点。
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

双击 `run_twin_sim.bat` 可直接验证最终数字孪生 `student_top` 封装、内置程序、KEY 显示模式、复位及存储结果，成功时显示：

```text
TWIN STUDENT TOP TEST PASSED
```

## 综合与实现检查

双击 `run_synth.bat` 可以运行独立 CPU 综合。成功后，资源利用率与综合时序报告位于 `reports`。

数字孪生模板已经接入自研 `miniRV_SoC`。双击 `run_twin_synth.bat` 运行模板综合，双击 `run_twin_impl.bat` 运行与 `synth_cpu7` 关联的 `impl_2`，完成布局布线、时序与 DRC 检查并生成当前 CPU 的比特流。稳定输出位于：

```text
artifacts/digital_twin/cpu7_digital_twin.bit
artifacts/digital_twin/cpu7_digital_twin_routed.dcp
```

最后一次实现结果为 50 MHz、WNS `+3.862 ns`、WHS `+0.169 ns`、0 个时序失败端点、0 个布线错误和 0 个 DRC Error。官方模板仍有 1 条 `CFGBVS-1` 配置电压属性警告，以及 UART/虚拟外设端口未设置 I/O delay；内部未约束时序端点为 0。详细记录见 `reports/twin/implementation/IMPLEMENTATION_SUMMARY.md`。

执行 `powershell -ExecutionPolicy Bypass -File scripts\run_post_impl_sim.ps1` 可运行实现后 MAX SDF 时序冒烟仿真。当前网表已使用 `simprims_ver` 正确加载 `RAMS64E`，SDF 回标成功，PC、最后写回值和 CPU 状态三个 9600 baud 模式检查全部通过，记录见 `reports/twin/simulation/POST_IMPL_TIMING_SIMULATION.md`。

## 图形界面

先双击 `create_project.bat`，成功后打开 `build/vivado/cpu7.xpr`。设计顶层已经设置为 `miniRV_SoC`，仿真顶层已经设置为 `tb_cpu_7inst`。在 Vivado 中点击 `Run Simulation -> Run Behavioral Simulation`，再在 Tcl Console 输入 `run all`。

## 当前验证范围

TestBench 使用独立参考模型逐周期核对 PC、寄存器写回、数据存储器和调试接口，并覆盖七条指令、数据依赖、32位回绕、x0写入丢弃、正负立即数、BEQ采取/不采取/向后跳转、复位副作用门控，以及非法指令和非对齐访问停机。

这是七条基础指令版本。当前已经完成官方 A7 数字孪生模板接入、封装功能仿真、综合、实现和比特流生成；本地管理端的断线、短帧、超时、配置与协议路径已通过 15 项离线测试。2026-09-10 已使用官方 FPGA 自动烧录工具在 FPGA8 上完成实际烧录，并通过 PC、最后写回值、CPU 状态、SW 镜像和 KEY0 复位交互验证，记录见 `reports/twin/REMOTE_VALIDATION_2026-09-10.md`。本次实测使用官方工具的本地代理 `http://127.0.0.1:5003/`，独立管理端 `5000/2003` 路径尚未单独实测。本轮按指定范围保持七指令版本，未进行 24 条指令扩充或 Trace 测试。
