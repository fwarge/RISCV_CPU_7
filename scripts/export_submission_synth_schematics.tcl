set project_root [file normalize [file join [file dirname [info script]] ..]]
set checkpoint [file join $project_root twin digital_twin_A7_cpu7 digital_twin.runs synth_cpu7 top.dcp]
set output_dir [file join $project_root artifacts submission_views schematics]

file mkdir $output_dir
close_design
open_checkpoint $checkpoint

current_instance
show_schematic -name CPU7_Synth_Top_Level [get_cells {student_top_inst twin_controller_inst uart_inst}]
write_schematic -format svg -scope all -orientation landscape -name CPU7_Synth_Top_Level [file join $output_dir 11_CPU7_synth_top_level.svg]
write_schematic -format pdf -scope all -orientation landscape -name CPU7_Synth_Top_Level [file join $output_dir 11_CPU7_synth_top_level.pdf]

current_instance student_top_inst/cpu_soc
show_schematic -name CPU7_Synth_SoC [get_cells {Core_cpu Mem_DRAM}]
write_schematic -format svg -scope all -orientation landscape -name CPU7_Synth_SoC [file join $output_dir 12_CPU7_synth_soc.svg]
write_schematic -format pdf -scope all -orientation landscape -name CPU7_Synth_SoC [file join $output_dir 12_CPU7_synth_soc.pdf]

current_instance Core_cpu
show_schematic -name CPU7_Synth_Data_Path [get_cells {u_pc u_rf u_alu}]
write_schematic -format svg -scope all -orientation landscape -name CPU7_Synth_Data_Path [file join $output_dir 13_CPU7_synth_data_path.svg]
write_schematic -format pdf -scope all -orientation landscape -name CPU7_Synth_Data_Path [file join $output_dir 13_CPU7_synth_data_path.pdf]

current_instance
puts "SUBMISSION SYNTHESIS SCHEMATICS EXPORTED"
