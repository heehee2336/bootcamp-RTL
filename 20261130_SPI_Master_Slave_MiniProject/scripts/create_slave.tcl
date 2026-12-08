#==============================================================================
# Board 2 : SPI Slave FND Controller (spi_fnd_slave_top), pure RTL
# Target  : Basys3 (xc7a35tcpg236-1), Vivado 2020.2
#
#   Vivado Tcl Console : set build_bit 1 ; source <root>/scripts/create_slave.tcl
#   Batch              : vivado -mode batch -source create_slave.tcl -tclargs <build_bit>
#==============================================================================
source [file join [file dirname [file normalize [info script]]] common.tcl]
if {![info exists build_bit]} { set build_bit 0 }
if {[llength $argv] > 0} { set build_bit [lindex $argv 0] }

set proj_name spi_slave_fnd
set proj_dir  $root/vivado/$proj_name
set rtl_dir   $root/rtl/spi_slave

create_project $proj_name $proj_dir -part xc7a35tcpg236-1 -force
set_property board_part digilentinc.com:basys3:part0:1.2 [current_project]
set_property target_language Verilog [current_project]

add_files -norecurse [list \
    $rtl_dir/spi_fnd_slave_top.v \
    $rtl_dir/spi_fnd_controller.v \
    $rtl_dir/spi_slave.v \
    $rtl_dir/fnd_controller.v ]
add_files -fileset constrs_1 -norecurse $root/constraints/basys3_slave.xdc
set_property top spi_fnd_slave_top [current_fileset]

# simulation
add_files -fileset sim_1 -norecurse $root/sim/tb_spi_fnd_controller.sv
set_property top tb_spi_fnd_controller [get_filesets sim_1]
update_compile_order -fileset sources_1

if {$build_bit} {
    launch_runs impl_1 -to_step write_bitstream -jobs 8
    wait_on_run impl_1
    if {[get_property PROGRESS [get_runs impl_1]] ne "100%"} { error "impl_1 failed" }
    copy_back $proj_dir/$proj_name.runs/impl_1/spi_fnd_slave_top.bit ${proj_name}.bit
}
