#==============================================================================
# RTL simulation project (no MicroBlaze)
#   axi_master(sim) -> axi_spi_peripheral(AXI-Lite + SPI master) -> spi_fnd_controller
#
#   Vivado Tcl Console : source <root>/scripts/create_sim.tcl ; launch_simulation
#   Batch (run)        : vivado -mode batch -source create_sim.tcl -tclargs 1
#==============================================================================
source [file join [file dirname [file normalize [info script]]] common.tcl]
set run_sim 0
if {[llength $argv] > 0} { set run_sim [lindex $argv 0] }

set proj_name spi_rtl_sim
set proj_dir  $root/vivado/$proj_name

create_project $proj_name $proj_dir -part xc7a35tcpg236-1 -force
set_property target_language Verilog [current_project]

add_files -norecurse [list \
    $root/rtl/axi_sim/axi_spi_fnd_top.v \
    $root/rtl/axi_sim/axi_spi_peripheral.v \
    $root/rtl/axi_sim/axi_master.sv \
    $root/rtl/axi_sim/axi_slave.sv \
    $root/ip_repo/axi_spi_fnd_ip_1.0/hdl/axi_spi_fnd_ip_v1_0.v \
    $root/ip_repo/axi_spi_fnd_ip_1.0/hdl/axi_spi_fnd_ip_v1_0_S00_AXI.v \
    $root/ip_repo/axi_spi_fnd_ip_1.0/hdl/spi_master.v \
    $root/rtl/spi_slave/spi_fnd_controller.v \
    $root/rtl/spi_slave/spi_slave.v \
    $root/rtl/spi_slave/fnd_controller.v ]
set_property top axi_spi_fnd_top [current_fileset]

add_files -fileset sim_1 -norecurse [list \
    $root/sim/tb_axi_spi_fnd_top.sv \
    $root/sim/tb_axi_spi.sv \
    $root/sim/tb_spi_fnd_controller.sv ]
set_property top tb_axi_spi_fnd_top [get_filesets sim_1]
set_property -name {xsim.simulate.runtime} -value {all} -objects [get_filesets sim_1]
update_compile_order -fileset sources_1
update_compile_order -fileset sim_1

if {$run_sim} {
    foreach tb {tb_axi_spi_fnd_top tb_spi_fnd_controller} {
        set_property top $tb [get_filesets sim_1]
        launch_simulation
        close_sim
    }
    set_property top tb_axi_spi_fnd_top [get_filesets sim_1]
}
