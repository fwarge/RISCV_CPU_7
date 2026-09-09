# 数字孪生适配

这里保存官方 Artix-7 数字孪生模板工作副本。自研七指令 CPU 已加入模板工程，并在官方 `student_top.sv` 下连接 50 MHz 时钟、同步高有效复位、虚拟按键、LED 和数码管。

当前状态：

- `synth_cpu7`：综合完成。
- `impl_2`：布局布线和比特流生成完成。
- 实现后 WNS：`+3.862 ns`。
- 实现后 WHS：`+0.169 ns`。
- DRC Error：0；保留官方模板原有的 `CFGBVS-1` Warning。
- 当前 CPU 比特流：`artifacts/digital_twin/cpu7_digital_twin.bit`。
- `student_top` 封装仿真：通过，PC、最后写回、CPU 状态、开关镜像、KEY0 复位及数据存储结果均符合预期。
- 本地管理端：已修复断线伪成功、短帧和无超时问题，13 项离线测试通过。
- 平台账号与 VPN：可登录，内网门户可访问。
- 2026-09-10 已通过官方 FPGA 自动烧录工具在 `FPGA8`（板卡编号 `210241519796`）完成实际烧录；该设备的 Vivado 硬件服务端口为 `192.168.2.200:3128`。
- 实际数字孪生交互验证已完成：官方工具本地代理 `http://127.0.0.1:5003/` 连续回读完整 18 字节状态帧，PC、最后写回值、CPU 状态、SW 镜像和 KEY0 复位均通过。详细记录见 `reports/twin/REMOTE_VALIDATION_2026-09-10.md`。
- 工程内独立管理端仍默认使用 `http://127.0.0.1:5000/` 和 `192.168.2.200:2003`，本次未脱离官方工具单独实测；如需独立运行，应先将端口改为可配置并验证。

运行入口：

```text
run_twin_synth.bat
run_twin_impl.bat
run_twin_sim.bat
```

禁止使用模板遗留的 `digital_twin.runs/impl_1/top.bit`；它不包含当前七指令 CPU。

本地管理端位于 `digital_twin_A7_cpu7/script`。离线验证和启动命令为：

```text
python -m unittest discover -s tests -v
run.bat
```

详细操作与实测判据见 `digital_twin_A7_cpu7/script/README.md`。
封装仿真记录见 `../reports/twin/simulation/TWIN_WRAPPER_SIMULATION.md`。
