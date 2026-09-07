# Trace 验证

这里用于保存后续24条指令的 Trace 测试副本。当前七指令阶段使用 `sim/tb_cpu_7inst.sv` 自检。

迁移时保留 `miniRV_SoC` 顶层和五个 `debug_wb_*` 端口，并把本工程 `rtl` 中的 CPU 源码复制到独立的 `cdp-tests/mySoC` 中。
