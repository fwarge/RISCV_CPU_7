set script_dir [file dirname [file normalize [info script]]]
set project_root [file dirname $script_dir]
set checkpoint_file [file normalize \
    [file join $project_root artifacts digital_twin cpu7_digital_twin_routed.dcp]]
set output_dir [file normalize [file join $project_root build post_impl_sim]]

file mkdir $output_dir

if {![file isfile $checkpoint_file]} {
    error "Routed checkpoint was not found: $checkpoint_file"
}

open_checkpoint $checkpoint_file

if {[get_property TOP [current_design]] ne "top"} {
    error "Unexpected routed design top: [get_property TOP [current_design]]"
}
if {[get_property PART [current_design]] ne "xc7a35tfgg484-2"} {
    error "Unexpected routed design part: [get_property PART [current_design]]"
}

set funcsim_netlist [file join $output_dir top_post_impl_funcsim.v]
set timesim_netlist [file join $output_dir top_post_impl_timesim.v]
set timesim_sdf [file join $output_dir top_post_impl_timesim.sdf]

write_verilog -force -mode funcsim $funcsim_netlist
write_verilog -force -mode timesim -sdf_anno false $timesim_netlist
write_sdf -force -mode timesim -process_corner slow $timesim_sdf

set routed_status [report_route_status -return_string]
set timing_status [report_timing_summary -delay_type min_max -return_string]
set metadata_file [file join $output_dir export_metadata.txt]
set metadata [open $metadata_file w]
puts $metadata "POST_IMPL_EXPORT=PASSED"
puts $metadata "SOURCE_CHECKPOINT=$checkpoint_file"
puts $metadata "DESIGN_TOP=[get_property TOP [current_design]]"
puts $metadata "FPGA_PART=[get_property PART [current_design]]"
puts $metadata "FUNCSIM_NETLIST=$funcsim_netlist"
puts $metadata "TIMESIM_NETLIST=$timesim_netlist"
puts $metadata "TIMESIM_SDF=$timesim_sdf"
puts $metadata "ROUTE_STATUS_BEGIN"
puts $metadata $routed_status
puts $metadata "ROUTE_STATUS_END"
puts $metadata "TIMING_STATUS_BEGIN"
puts $metadata $timing_status
puts $metadata "TIMING_STATUS_END"
close $metadata

puts "POST_IMPL_EXPORT=PASSED"
puts "SOURCE_CHECKPOINT=$checkpoint_file"
puts "FUNCSIM_NETLIST=$funcsim_netlist"
puts "TIMESIM_NETLIST=$timesim_netlist"
puts "TIMESIM_SDF=$timesim_sdf"

close_design
exit
