#==============================================================================
# Board 1 : MicroBlaze + axi_spi_fnd_ip (AXI4-Lite + SPI Master)
# Target  : Basys3 (xc7a35tcpg236-1), Vivado 2020.2
#
#   SPI master pins go OUT to Pmod JA  -> jumper wire -> Board 2 (spi_fnd_slave_top)
#
#   LOOPBACK = 0 (default) : 2-board setup. Board 1 has no FND logic.
#   LOOPBACK = 1           : 1-board test. spi_fnd_controller is also placed on
#                            Board 1 and receives SPI from Pmod JB
#                            (wire JA1~4 -> JB1~4), FND on Board 1.
#
#   Vivado Tcl Console : set build_bit 1 ; set loopback 0 ; source <root>/scripts/create_master.tcl
#   Batch              : vivado -mode batch -source create_master.tcl -tclargs <build_bit> <loopback>
#==============================================================================
source [file join [file dirname [file normalize [info script]]] common.tcl]
if {![info exists build_bit]} { set build_bit 0 }
if {![info exists loopback]}  { set loopback  0 }
if {[llength $argv] > 0} { set build_bit [lindex $argv 0] }
if {[llength $argv] > 1} { set loopback  [lindex $argv 1] }

if {$loopback} { set proj_name spi_master_mb_loopback } else { set proj_name spi_master_mb }
set proj_dir  $root/vivado/$proj_name
set ip_repo   $root/ip_repo
set rtl_dir   $root/rtl/spi_slave

create_project $proj_name $proj_dir -part xc7a35tcpg236-1 -force
set_property board_part digilentinc.com:basys3:part0:1.2 [current_project]
set_property target_language Verilog [current_project]
set_property ip_repo_paths $ip_repo [current_project]
update_ip_catalog

add_files -fileset constrs_1 -norecurse $root/constraints/basys3_master.xdc
if {$loopback} {
    add_files -norecurse [list \
        $rtl_dir/spi_fnd_controller.v \
        $rtl_dir/spi_slave.v \
        $rtl_dir/fnd_controller.v ]
    add_files -fileset constrs_1 -norecurse $root/constraints/basys3_master_loopback.xdc
}
update_compile_order -fileset sources_1

#------------------------------------------------------------------------------
# Block Design
#------------------------------------------------------------------------------
create_bd_design design_1

# external ports
create_bd_port -dir I -type clk -freq_hz 100000000 sys_clock
create_bd_port -dir I -type rst reset
set_property CONFIG.POLARITY ACTIVE_HIGH [get_bd_ports reset]
create_bd_intf_port -mode Master -vlnv xilinx.com:interface:gpio_rtl:1.0 btn
create_bd_intf_port -mode Master -vlnv xilinx.com:interface:uart_rtl:1.0 usb_uart
# SPI master -> Pmod JA
create_bd_port -dir O spi_sclk
create_bd_port -dir O spi_mosi
create_bd_port -dir I spi_miso
create_bd_port -dir O spi_ss_n

# Clocking Wizard 100MHz
set clk_wiz [create_bd_cell -type ip -vlnv xilinx.com:ip:clk_wiz clk_wiz_0]
set_property -dict [list \
    CONFIG.PRIM_IN_FREQ {100.000} \
    CONFIG.PRIM_SOURCE {Single_ended_clock_capable_pin} \
    CONFIG.CLKOUT1_REQUESTED_OUT_FREQ {100.000} \
    CONFIG.RESET_TYPE {ACTIVE_HIGH} ] $clk_wiz
connect_bd_net [get_bd_ports sys_clock] [get_bd_pins clk_wiz_0/clk_in1]
connect_bd_net [get_bd_ports reset]     [get_bd_pins clk_wiz_0/reset]

# MicroBlaze (64KB local memory, MDM debug, no cache, no intc)
create_bd_cell -type ip -vlnv xilinx.com:ip:microblaze microblaze_0
apply_bd_automation -rule xilinx.com:bd_rule:microblaze -config { \
    axi_intc {0} axi_periph {Enabled} cache {None} clk {/clk_wiz_0/clk_out1 (100 MHz)} \
    debug_module {Debug Only} ecc {None} local_mem {64KB} preset {None} } [get_bd_cells microblaze_0]

set rst_cell [get_bd_cells -filter {VLNV =~ "*proc_sys_reset*"}]
if {![llength [get_bd_nets -quiet -of_objects [get_bd_pins $rst_cell/ext_reset_in]]]} {
    connect_bd_net [get_bd_ports reset] [get_bd_pins $rst_cell/ext_reset_in]
}
if {![llength [get_bd_nets -quiet -of_objects [get_bd_pins $rst_cell/dcm_locked]]]} {
    connect_bd_net [get_bd_pins clk_wiz_0/locked] [get_bd_pins $rst_cell/dcm_locked]
}

# AXI GPIO : buttons (4bit input)  [0]U [1]L [2]R [3]D
set gpio [create_bd_cell -type ip -vlnv xilinx.com:ip:axi_gpio axi_gpio_0]
set_property -dict [list CONFIG.C_GPIO_WIDTH {4} CONFIG.C_ALL_INPUTS {1}] $gpio
connect_bd_intf_net [get_bd_intf_pins axi_gpio_0/GPIO] [get_bd_intf_ports btn]

# AXI UART Lite : USB-UART 115200
set uart [create_bd_cell -type ip -vlnv xilinx.com:ip:axi_uartlite axi_uartlite_0]
set_property -dict [list CONFIG.C_BAUDRATE {115200}] $uart
connect_bd_intf_net [get_bd_intf_pins axi_uartlite_0/UART] [get_bd_intf_ports usb_uart]

# Custom IP : AXI4-Lite + SPI Master
create_bd_cell -type ip -vlnv xilinx.com:user:axi_spi_fnd_ip:1.0 axi_spi_fnd_ip_0

foreach slv {axi_gpio_0/S_AXI axi_uartlite_0/S_AXI axi_spi_fnd_ip_0/S00_AXI} {
    apply_bd_automation -rule xilinx.com:bd_rule:axi4 -config [list \
        Clk_master {/clk_wiz_0/clk_out1 (100 MHz)} Clk_slave {Auto} Clk_xbar {Auto} \
        Master {/microblaze_0 (Periph)} Slave "/$slv" ddr_seg {Auto} \
        intc_ip {New AXI Interconnect} master_apm {0}] [get_bd_intf_pins $slv]
}

# SPI master -> external pins (Pmod JA)
connect_bd_net [get_bd_pins axi_spi_fnd_ip_0/sclk] [get_bd_ports spi_sclk]
connect_bd_net [get_bd_pins axi_spi_fnd_ip_0/mosi] [get_bd_ports spi_mosi]
connect_bd_net [get_bd_pins axi_spi_fnd_ip_0/ss_n] [get_bd_ports spi_ss_n]
connect_bd_net [get_bd_ports spi_miso]             [get_bd_pins axi_spi_fnd_ip_0/miso]

if {$loopback} {
    # SPI slave input from Pmod JB + FND on the same board
    create_bd_port -dir I slv_sclk
    create_bd_port -dir I slv_mosi
    create_bd_port -dir O slv_miso
    create_bd_port -dir I slv_ss_n
    create_bd_port -dir O -from 3 -to 0 fnd_com
    create_bd_port -dir O -from 7 -to 0 fnd_data
    create_bd_cell -type module -reference spi_fnd_controller spi_fnd_controller_0
    connect_bd_net [get_bd_pins clk_wiz_0/clk_out1]           [get_bd_pins spi_fnd_controller_0/clk]
    connect_bd_net [get_bd_pins $rst_cell/peripheral_aresetn] [get_bd_pins spi_fnd_controller_0/rst_n]
    connect_bd_net [get_bd_ports slv_sclk]                    [get_bd_pins spi_fnd_controller_0/sclk]
    connect_bd_net [get_bd_ports slv_mosi]                    [get_bd_pins spi_fnd_controller_0/mosi]
    connect_bd_net [get_bd_ports slv_ss_n]                    [get_bd_pins spi_fnd_controller_0/ss_n]
    connect_bd_net [get_bd_pins spi_fnd_controller_0/miso]    [get_bd_ports slv_miso]
    connect_bd_net [get_bd_pins spi_fnd_controller_0/fnd_com] [get_bd_ports fnd_com]
    connect_bd_net [get_bd_pins spi_fnd_controller_0/fnd_data] [get_bd_ports fnd_data]
}

assign_bd_address
regenerate_bd_layout
validate_bd_design
save_bd_design

set bd_file [get_files design_1.bd]
add_files -norecurse [make_wrapper -files $bd_file -top]
set_property top design_1_wrapper [current_fileset]
update_compile_order -fileset sources_1

#------------------------------------------------------------------------------
# Bitstream + XSA (for Vitis)
#------------------------------------------------------------------------------
if {$build_bit} {
    launch_runs impl_1 -to_step write_bitstream -jobs 8
    wait_on_run impl_1
    if {[get_property PROGRESS [get_runs impl_1]] ne "100%"} { error "impl_1 failed" }
    write_hw_platform -fixed -include_bit -force -file $proj_dir/design_1_wrapper.xsa
    puts "XSA written : $proj_dir/design_1_wrapper.xsa"
    copy_back $proj_dir/design_1_wrapper.xsa ${proj_name}.xsa
    copy_back $proj_dir/$proj_name.runs/impl_1/design_1_wrapper.bit ${proj_name}.bit
}
