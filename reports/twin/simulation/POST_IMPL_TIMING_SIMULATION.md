# 七指令数字孪生实现后时序仿真记录

- 网表来源：`artifacts/digital_twin/cpu7_digital_twin_routed.dcp`
- 仿真网表：`build/post_impl_sim/top_post_impl_timesim.v`
- SDF：`build/post_impl_sim/top_post_impl_timesim.sdf`
- 测试顶层：`tb_post_impl_timesim`
- 仿真入口：`scripts/run_post_impl_sim.ps1`
- 完成时间：2026-09-10 15:37:06（Asia/Shanghai）

## 结论

- `xelab` 使用 `-sdfmax` 将实现后 SDF 回标到 `/tb_post_impl_timesim/dut`，日志明确返回 `SDF backannotation was successful`。
- 实现后网表使用 `simprims_ver`，`RAMS64E` 已由正确的 SIMPRIM 模型编译，不再触发此前的 `Unisim RAMS64E-101` 错误。
- XSim 以退出码 0 完成，最终出现 `POST-IMPLEMENTATION TIMING SIMULATION PASSED`。
- 仿真时间推进到 `3132990 ns`，本机实跑耗时 17 分 28 秒。

## 默认时序冒烟范围

测试平台从 `top.UART_RX` 发送真实 9600 baud 串行命令，在 MAX SDF 延迟下核对以下结果：

| 项目 | 预期结果 |
|---|---|
| 初始 PC 模式 | `LED=0x00000024` |
| 最后写回模式 | `LED=0x0000000F` |
| CPU 状态模式 | `LED=0x00000046` |

对应通过输出为：

```text
PASS: initial PC mode LED=00000024
PASS: last writeback mode LED=0000000f
PASS: CPU status mode LED=00000046
PASS: bounded SDF timing smoke test completed
POST-IMPLEMENTATION TIMING SIMULATION PASSED
```

## 功能覆盖边界

实现后门级仿真以 SDF 回标、RAM/时序原语可运行以及关键 UART 模式切换为边界，避免在 9600 baud 门级网表中重复执行耗时数小时的完整协议回归。完整 18 字节状态帧、32 位 SW 镜像和 KEY0 复位已经分别在数字孪生 RTL 封装仿真与 FPGA8 真板交互中通过，记录见 `TWIN_WRAPPER_SIMULATION.md` 和 `../REMOTE_VALIDATION_2026-09-10.md`。这些结果不与本页的实现后时序冒烟测试混称。

## 运行

在工程根目录执行：

```text
powershell -ExecutionPolicy Bypass -File scripts\run_post_impl_sim.ps1
```

通过标志为：

```text
POST-IMPLEMENTATION TIMING SIMULATION PASSED
```

完整编译、展开和仿真日志保存于 `logs/post_impl_xvlog.log`、`logs/post_impl_xelab.log` 和 `logs/post_impl_sim_run.log`。
