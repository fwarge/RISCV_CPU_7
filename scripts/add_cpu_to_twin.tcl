set script_dir [file dirname [file normalize [info script]]]
set project_root [file dirname $script_dir]
set twin_dir [file normalize [file join $project_root twin digital_twin_A7_cpu7]]
set project_file [file join $twin_dir digital_twin.xpr]

if {![file isfile $project_file]} {
    error "Digital-twin project was not found: $project_file"
}

open_project $project_file

if {[get_property PART [current_project]] ne "xc7a35tfgg484-2"} {
    error "Unexpected FPGA part: [get_property PART [current_project]]"
}

set rtl_files [list \
    [file normalize [file join $project_root rtl rv32_alu.sv]] \
    [file normalize [file join $project_root rtl rv32_decoder.sv]] \
    [file normalize [file join $project_root rtl rv32_immgen.sv]] \
    [file normalize [file join $project_root rtl rv32_regfile.sv]] \
    [file normalize [file join $project_root rtl rv32_pc.sv]] \
    [file normalize [file join $project_root rtl rv32_imem.sv]] \
    [file normalize [file join $project_root rtl rv32_dmem.sv]] \
    [file normalize [file join $project_root rtl myCPU.sv]] \
    [file normalize [file join $project_root rtl miniRV_SoC.sv]]]

set memory_files [list \
    [file normalize [file join $project_root mem program.mem]] \
    [file normalize [file join $project_root mem data.mem]]]

set design_set [get_filesets sources_1]
set files_to_add {}

foreach source_file [concat $rtl_files $memory_files] {
    if {![file isfile $source_file]} {
        error "Required CPU file was not found: $source_file"
    }
    if {[llength [get_files -quiet -of_objects $design_set $source_file]] == 0} {
        lappend files_to_add $source_file
    }
}

if {[llength $files_to_add] != 0} {
    add_files -norecurse -fileset sources_1 $files_to_add
}

set_property FILE_TYPE SystemVerilog \
    [get_files -of_objects $design_set $rtl_files]
set_property FILE_TYPE {Memory Initialization Files} \
    [get_files -of_objects $design_set $memory_files]

set auto_checkpoints [get_files -quiet -of_objects [get_filesets utils_1] *.dcp]
if {[llength $auto_checkpoints] != 0} {
    remove_files -fileset utils_1 $auto_checkpoints
}

set synth_run [get_runs -quiet synth_1]
if {[llength $synth_run] != 0} {
    set_property AUTO_INCREMENTAL_CHECKPOINT 0 $synth_run
}

set_property TOP_AUTO_SET 0 $design_set
set_property TOP top $design_set
set_property TOP tb_top [get_filesets sim_1]

update_compile_order -fileset sources_1
update_compile_order -fileset sim_1

if {[get_property TOP $design_set] ne "top"} {
    error "Failed to keep top as the design top"
}
if {[get_property TOP [get_filesets sim_1]] ne "tb_top"} {
    error "Failed to keep tb_top as the simulation top"
}

close_project
exit
