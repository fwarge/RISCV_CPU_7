set script_dir [file dirname [file normalize [info script]]]
set project_root [file dirname $script_dir]
set project_file [file normalize \
    [file join $project_root twin digital_twin_A7_cpu7 digital_twin.xpr]]
set report_dir [file join $project_root reports twin implementation]
set artifact_dir [file join $project_root artifacts digital_twin]
set synth_run_name synth_cpu7
set impl_run_name impl_2

file mkdir $report_dir
file mkdir $artifact_dir

if {![file isfile $project_file]} {
    error "Digital-twin project was not found: $project_file"
}

open_project $project_file
update_compile_order -fileset sources_1

set design_set [get_filesets sources_1]
if {[get_property TOP $design_set] ne "top"} {
    error "Unexpected design top: [get_property TOP $design_set]"
}
if {[get_property PART [current_project]] ne "xc7a35tfgg484-2"} {
    error "Unexpected FPGA part: [get_property PART [current_project]]"
}

set synth_run [get_runs -quiet $synth_run_name]
if {[llength $synth_run] != 1} {
    error "Expected exactly one synthesis run named $synth_run_name"
}
if {[get_property STATUS $synth_run] ne "synth_design Complete!"} {
    error "Synthesis run $synth_run_name is not complete: [get_property STATUS $synth_run]"
}

set impl_run [get_runs -quiet $impl_run_name]
if {[llength $impl_run] == 0} {
    set base_run [get_runs impl_1]
    create_run $impl_run_name \
        -parent_run $synth_run_name \
        -part xc7a35tfgg484-2 \
        -flow [get_property FLOW $base_run] \
        -strategy [get_property STRATEGY $base_run] \
        -constrset constrs_1
    set impl_run [get_runs $impl_run_name]
} else {
    if {[get_property PARENT $impl_run] ne $synth_run_name} {
        error "Implementation run $impl_run_name is not linked to $synth_run_name"
    }
    reset_run $impl_run_name
}

set_property AUTO_INCREMENTAL_CHECKPOINT 0 $impl_run
current_run -implementation $impl_run

launch_runs $impl_run_name -to_step write_bitstream -jobs 4
wait_on_run $impl_run_name

set run_status [get_property STATUS $impl_run]
set run_progress [get_property PROGRESS $impl_run]
puts "TWIN_IMPLEMENTATION_STATUS=$run_status"
puts "TWIN_IMPLEMENTATION_PROGRESS=$run_progress"
if {![string match "*Complete*" $run_status] || $run_progress ne "100%"} {
    close_project
    error "Digital-twin implementation did not complete successfully"
}

open_run $impl_run_name

report_utilization \
    -file [file join $report_dir utilization_placed.rpt]
report_utilization -hierarchical -hierarchical_depth 6 \
    -file [file join $report_dir utilization_hierarchical.rpt]
report_timing_summary -delay_type min_max -max_paths 20 \
    -report_unconstrained -check_timing_verbose \
    -file [file join $report_dir timing_summary_routed.rpt]
check_timing -verbose \
    -file [file join $report_dir check_timing_routed.rpt]
report_route_status \
    -file [file join $report_dir route_status.rpt]
report_drc \
    -file [file join $report_dir drc_routed.rpt]
report_methodology \
    -file [file join $report_dir methodology_routed.rpt]
report_power \
    -file [file join $report_dir power_routed.rpt]
report_clock_utilization \
    -file [file join $report_dir clock_utilization_routed.rpt]
report_io \
    -file [file join $report_dir io_routed.rpt]

set design_clocks [get_clocks -quiet CLK_50M]
if {[llength $design_clocks] != 1} {
    error "Expected exactly one CLK_50M clock, found [llength $design_clocks]"
}
set clock_period [get_property PERIOD $design_clocks]
if {[expr {abs(double($clock_period) - 20.0)}] > 0.001} {
    error "Unexpected CLK_50M period: $clock_period"
}

set setup_path [lindex [get_timing_paths -delay_type max -max_paths 1] 0]
set hold_path [lindex [get_timing_paths -delay_type min -max_paths 1] 0]
if {$setup_path eq "" || $hold_path eq ""} {
    error "Unable to obtain routed setup or hold timing paths"
}
set setup_slack [get_property SLACK $setup_path]
set hold_slack [get_property SLACK $hold_path]
if {$setup_slack < 0.0} {
    error "Routed setup timing failed: WNS=$setup_slack ns"
}
if {$hold_slack < 0.0} {
    error "Routed hold timing failed: WHS=$hold_slack ns"
}

set drc_errors {}
foreach violation [get_drc_violations -quiet] {
    if {[get_property SEVERITY $violation] eq "Error"} {
        lappend drc_errors $violation
    }
}
if {[llength $drc_errors] != 0} {
    error "Routed design has DRC errors: $drc_errors"
}

set run_dir [file normalize [get_property DIRECTORY $impl_run]]
set generated_bit [file join $run_dir top.bit]
if {![file isfile $generated_bit]} {
    error "Generated bitstream was not found: $generated_bit"
}

set artifact_bit [file join $artifact_dir cpu7_digital_twin.bit]
set artifact_dcp [file join $artifact_dir cpu7_digital_twin_routed.dcp]
file copy -force $generated_bit $artifact_bit
write_checkpoint -force $artifact_dcp

set cpu_cells [get_cells -hierarchical -quiet *cpu_soc*]
if {[llength $cpu_cells] == 0} {
    error "miniRV_SoC instance cpu_soc was not found in the routed design"
}

puts "TWIN_IMPLEMENTATION_PASSED"
puts "DESIGN_TOP=[get_property TOP $design_set]"
puts "FPGA_PART=[get_property PART [current_project]]"
puts "CLK_50M_PERIOD=$clock_period"
puts "ROUTED_WNS=$setup_slack"
puts "ROUTED_WHS=$hold_slack"
puts "CPU_CELLS=$cpu_cells"
puts "BITSTREAM=$artifact_bit"
puts "ROUTED_CHECKPOINT=$artifact_dcp"
puts "REPORT_DIR=$report_dir"

close_project
exit
