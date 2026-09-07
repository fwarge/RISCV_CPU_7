set script_dir [file dirname [file normalize [info script]]]
set project_root [file dirname $script_dir]
set project_dir [file join $project_root build vivado]
set project_file [file join $project_dir cpu7.xpr]

file mkdir $project_dir
file mkdir [file join $project_dir cpu7.gen sources_1]

if {[file exists $project_file]} {
    open_project $project_file
} else {
    create_project cpu7 $project_dir -part xc7a35tfgg484-2
}

set rtl_files [list \
    [file join $project_root rtl rv32_alu.sv] \
    [file join $project_root rtl rv32_decoder.sv] \
    [file join $project_root rtl rv32_immgen.sv] \
    [file join $project_root rtl rv32_regfile.sv] \
    [file join $project_root rtl rv32_pc.sv] \
    [file join $project_root rtl rv32_imem.sv] \
    [file join $project_root rtl rv32_dmem.sv] \
    [file join $project_root rtl myCPU.sv] \
    [file join $project_root rtl miniRV_SoC.sv]]

foreach source_file $rtl_files {
    if {[llength [get_files -quiet $source_file]] == 0} {
        add_files -norecurse -fileset sources_1 $source_file
    }
}

set memory_files [list \
    [file join $project_root mem program.mem] \
    [file join $project_root mem data.mem]]
foreach memory_file $memory_files {
    if {[llength [get_files -quiet $memory_file]] == 0} {
        add_files -norecurse -fileset sources_1 $memory_file
    }
}

set simulation_file [file join $project_root sim tb_cpu_7inst.sv]
if {[llength [get_files -quiet $simulation_file]] == 0} {
    add_files -norecurse -fileset sim_1 $simulation_file
}

set_property file_type SystemVerilog [get_files $rtl_files]
set_property file_type {Memory Initialization Files} [get_files $memory_files]
set_property file_type SystemVerilog [get_files $simulation_file]
set_property target_language Verilog [current_project]
set_property simulator_language Mixed [current_project]
set_property top miniRV_SoC [get_filesets sources_1]
set_property top tb_cpu_7inst [get_filesets sim_1]
set_property xsim.simulate.runtime all [get_filesets sim_1]
set auto_checkpoints [get_files -quiet -of_objects [get_filesets utils_1] *.dcp]
if {[llength $auto_checkpoints] != 0} {
    remove_files -fileset utils_1 $auto_checkpoints
}
set_property AUTO_INCREMENTAL_CHECKPOINT 0 [get_runs synth_1]
update_compile_order -fileset sources_1
update_compile_order -fileset sim_1
close_project
exit
