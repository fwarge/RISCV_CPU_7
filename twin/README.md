# 数字孪生适配

这里保存官方 Artix-7 数字孪生模板工作副本。自研七指令 CPU 已加入模板工程，并在官方 `student_top.sv` 下连接 50 MHz 时钟、同步高有效复位、虚拟按键、LED 和数码管。

当前状态：

- `synth_cpu7`：综合完成。
- `impl_2`：布局布线和比特流生成完成。
- 实现后 WNS：`+3.862 ns`。
- 实现后 WHS：`+0.169 ns`。
- DRC Error：0；保留官方模板原有的 `CFGBVS-1` Warning。
- 当前 CPU 比特流：`artifacts/digital_twin/cpu7_digital_twin.bit`。
- 实际数字孪生平台连接与交互验证：待完成。

运行入口：

```text
run_twin_synth.bat
run_twin_impl.bat
```

禁止使用模板遗留的 `digital_twin.runs/impl_1/top.bit`；它不包含当前七指令 CPU。
