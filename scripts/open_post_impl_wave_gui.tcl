load_features simulator
open_wave_database {D:/desktop/FPGA/Xilinx/RISCV_CPU_7/build/post_impl_wave_capture/post_impl_cpu7_wave_capture_v2.wdb}
create_wave_config CPU7_Post_Impl_SDF
add_wave /tb_post_impl_timesim/uart_rx
add_wave /tb_post_impl_timesim/uart_tx
add_wave -radix hex /tb_post_impl_timesim/virtual_led
add_wave -radix hex /tb_post_impl_timesim/virtual_seg
add_wave -radix hex /tb_post_impl_timesim/status_frame
save_wave_config {D:/desktop/FPGA/Xilinx/RISCV_CPU_7/artifacts/submission_views/waves/02_CPU7_post_impl_sdf.wcfg}
start_gui
