set script_dir [file dirname [file normalize [info script]]]
set project_root [file dirname $script_dir]
set project_file [file join $project_root build vivado cpu7.xpr]
set report_dir [file join $project_root reports]

file mkdir $report_dir
open_project $project_file
reset_run synth_1
launch_runs synth_1 -jobs 4
wait_on_run synth_1

set run_status [get_property STATUS [get_runs synth_1]]
puts "SYNTHESIS STATUS: $run_status"
if {$run_status ne "synth_design Complete!"} {
    close_project
    error "Synthesis did not complete successfully"
}

open_run synth_1
report_utilization -file [file join $report_dir utilization_synth.rpt]
report_timing_summary -file [file join $report_dir timing_synth.rpt]
close_project
exit
