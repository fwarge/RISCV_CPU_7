# 七指令 CPU 数字孪生工程综合记录

生成时间：2026-09-08

## 结论

- 工程：`twin/digital_twin_A7_cpu7/digital_twin.xpr`
- 设计顶层：`top`
- 目标器件：`xc7a35tfgg484-2`
- 新综合运行：`synth_cpu7`
- 综合状态：`synth_design Complete!`
- 综合阶段：0 Error，0 Critical Warning
- 自研 CPU 层次：`student_top_inst/cpu_soc`
- `program.mem` 与 `data.mem` 均读取成功
- 有效时钟：唯一 `CLK_50M`，周期 20.000 ns（50 MHz）

## 综合时序估算

- WNS：+7.820 ns
- TNS：0.000 ns
- Setup failing endpoints：0 / 7516
- 最差数据路径延迟：11.835 ns，15 级逻辑
- 最差路径：IMEM `RAMB18E1` 到 CPU 寄存器堆写使能
- 内部未约束端点：0

本结果是综合后的 setup 估算。Hold 在综合报告中为 NA；最终 setup/hold 必须以布局布线后的实现报告为准。

## 资源

- Slice LUT：1508 / 20800（7.25%）
- 逻辑 LUT：996
- LUTRAM：512
- Slice Register：826 / 41600（1.99%）
- RAMB18E1：1 / 100（1.00%）
- BUFG：1
- IOB：76 / 250（30.40%）
- DSP：0
- `cpu_soc`：1234 LUT、513 FF、512 LUTRAM

IMEM 被优化为 1024 x 17，并映射到 1 个 RAMB18E1；DMEM 保持 1K x 32 的异步读语义，映射为 128 个 RAM256X1S，即 512 个分布式存储 LUT。

## 已处理问题

适配层的虚拟按键复位原本直接组合驱动 CPU 与数码管复位，导致 11 条 `REQP-1840` BRAM 异步控制 DRC 警告。现已在 50 MHz 时钟下寄存该复位信号；按键复位功能保留，仅增加 1 个时钟周期延迟。重新综合后 11 条警告全部消失。

## 剩余已知警告

- DRC 仅剩 1 条 `CFGBVS-1`。这是官方模板原工程已有的配置电压属性缺失警告；在未确认板卡配置电压前未擅自填写。
- 官方 XDC 在第 9、95 行用同名、同周期重复定义 `CLK_50M`，因此有时钟覆盖警告；最终报告确认只有一个 20 ns 时钟。
- 1 个 UART 输入和 74 个输出没有 I/O delay。内部时序端点全部受约束；外部接口约束需结合官方数字孪生平台协议处理。
- 1 条 `LUTAR-1` 来自官方平台外壳 `twin_controller/top` 的异步复位结构。
- 128 条 `SYNTH-5` 对应自研 DMEM 按异步读要求映射为分布式 RAM，属于预期结果。

## 后续状态（2026-09-10 更新）

- 本记录中的综合数据仍对应 `synth_cpu7`；后续已完成与其关联的 `impl_2` 布局布线和比特流生成。
- `impl_2` 最终结果为 WNS `+3.862 ns`、WHS `+0.169 ns`、0 个时序失败端点、0 个布线错误和 0 个 DRC Error，详见 `implementation/IMPLEMENTATION_SUMMARY.md`。
- 当前有效产物为 `artifacts/digital_twin/cpu7_digital_twin.bit` 和 `artifacts/digital_twin/cpu7_digital_twin_routed.dcp`；模板中的 `digital_twin.runs/impl_1/top.bit` 是 2026-07-06 的旧产物，不包含当前 CPU，禁止下载使用。
- 2026-09-10 已在 FPGA8 上完成当前比特流的远程烧录和 PC、最后写回值、CPU 状态、SW 镜像、KEY0 复位交互验证，详见 `REMOTE_VALIDATION_2026-09-10.md`。
