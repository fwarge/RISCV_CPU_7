set script_dir [file dirname [file normalize [info script]]]
set project_root [file dirname $script_dir]
set project_file [file normalize \
    [file join $project_root twin digital_twin_A7_cpu7 digital_twin.xpr]]
set report_dir [file join $project_root reports twin]
set run_name synth_cpu7

file mkdir $report_dir
open_project $project_file
update_compile_order -fileset sources_1

set design_set [get_filesets sources_1]
if {[get_property TOP $design_set] ne "top"} {
    error "Unexpected design top: [get_property TOP $design_set]"
}
if {[get_property PART [current_project]] ne "xc7a35tfgg484-2"} {
    error "Unexpected FPGA part: [get_property PART [current_project]]"
}

if {[llength [get_runs -quiet $run_name]] == 0} {
    set base_run [get_runs synth_1]
    create_run $run_name \
        -part xc7a35tfgg484-2 \
        -flow [get_property FLOW $base_run] \
        -strategy [get_property STRATEGY $base_run] \
        -constrset constrs_1
} else {
    reset_run $run_name
}

set synth_run [get_runs $run_name]
set_property AUTO_INCREMENTAL_CHECKPOINT 0 $synth_run
current_run -synthesis $synth_run

launch_runs $run_name -jobs 4
wait_on_run $run_name

set run_status [get_property STATUS $synth_run]
puts "TWIN_SYNTHESIS_STATUS=$run_status"
if {$run_status ne "synth_design Complete!"} {
    close_project
    error "Digital-twin synthesis did not complete successfully"
}

open_run $run_name
report_utilization \
    -file [file join $report_dir utilization_synth.rpt]
report_utilization -hierarchical -hierarchical_depth 6 \
    -file [file join $report_dir utilization_hierarchical_synth.rpt]
report_timing_summary -delay_type max -max_paths 20 \
    -report_unconstrained -check_timing_verbose \
    -file [file join $report_dir timing_synth.rpt]
check_timing -verbose \
    -file [file join $report_dir check_timing_synth.rpt]
report_clocks \
    -file [file join $report_dir clocks_synth.rpt]
report_clock_utilization \
    -file [file join $report_dir clock_utilization_synth.rpt]
report_ram_utilization \
    -file [file join $report_dir ram_utilization_synth.rpt]
report_drc \
    -file [file join $report_dir drc_synth.rpt]
report_methodology \
    -file [file join $report_dir methodology_synth.rpt]

set design_clocks [get_clocks -quiet CLK_50M]
if {[llength $design_clocks] != 1} {
    error "Expected exactly one CLK_50M clock, found [llength $design_clocks]"
}
set clock_period [get_property PERIOD $design_clocks]
if {[expr {abs(double($clock_period) - 20.0)}] > 0.001} {
    error "Unexpected CLK_50M period: $clock_period"
}

set cpu_cells [get_cells -hierarchical -quiet *cpu_soc*]

puts "TWIN_SYNTHESIS_PASSED"
puts "DESIGN_TOP=[get_property TOP $design_set]"
puts "FPGA_PART=[get_property PART [current_project]]"
puts "CLK_50M_PERIOD=$clock_period"
puts "CPU_CELLS=$cpu_cells"
puts "REPORT_DIR=$report_dir"

close_project
exit
