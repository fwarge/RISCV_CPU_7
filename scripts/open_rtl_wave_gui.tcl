load_features simulator
open_wave_database {D:/desktop/FPGA/Xilinx/RISCV_CPU_7/build/xsim/cpu7_sim.wdb}
create_wave_config CPU7_RTL_Functional
add_wave /tb_cpu_7inst/fpga_clk
add_wave /tb_cpu_7inst/fpga_rst
add_wave /tb_cpu_7inst/debug_wb_have_inst
add_wave -radix hex /tb_cpu_7inst/debug_wb_pc
add_wave /tb_cpu_7inst/debug_wb_ena
add_wave -radix hex /tb_cpu_7inst/debug_wb_reg
add_wave -radix hex /tb_cpu_7inst/debug_wb_value
add_wave /tb_cpu_7inst/fault
save_wave_config {D:/desktop/FPGA/Xilinx/RISCV_CPU_7/artifacts/submission_views/waves/01_CPU7_RTL_functional.wcfg}
start_gui
