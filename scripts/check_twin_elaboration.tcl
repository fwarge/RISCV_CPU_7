set script_dir [file dirname [file normalize [info script]]]
set project_root [file dirname $script_dir]
set project_file [file normalize \
    [file join $project_root twin digital_twin_A7_cpu7 digital_twin.xpr]]

open_project $project_file
update_compile_order -fileset sources_1

set design_set [get_filesets sources_1]
if {[get_property TOP $design_set] ne "top"} {
    error "Unexpected design top: [get_property TOP $design_set]"
}
if {[get_property PART [current_project]] ne "xc7a35tfgg484-2"} {
    error "Unexpected FPGA part: [get_property PART [current_project]]"
}

synth_design -rtl -name rtl_1 -top top -part xc7a35tfgg484-2

set cpu_cells [get_cells -hierarchical -quiet *cpu_soc*]
if {[llength $cpu_cells] == 0} {
    error "miniRV_SoC instance cpu_soc was not found after elaboration"
}

puts "TWIN_ELABORATION_PASSED"
puts "DESIGN_TOP=[get_property TOP $design_set]"
puts "SIM_TOP=[get_property TOP [get_filesets sim_1]]"
puts "FPGA_PART=[get_property PART [current_project]]"
puts "CPU_CELLS=$cpu_cells"

close_design
close_project
exit
