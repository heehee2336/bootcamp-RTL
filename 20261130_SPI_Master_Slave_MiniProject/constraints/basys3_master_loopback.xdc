## =============================================================================
## (only when LOOPBACK = 1)  Single board test : Board 1 = Master AND Slave
##   JA (master out)  --jumper-->  JB (slave in), FND on the same board
##
##   JA1 SCLK -> JB1 (A14) slv_sclk
##   JA2 MOSI -> JB2 (A16) slv_mosi
##   JA3 MISO <- JB3 (B15) slv_miso
##   JA4 SS_n -> JB4 (B16) slv_ss_n
## =============================================================================
set_property -dict { PACKAGE_PIN A14  IOSTANDARD LVCMOS33 } [get_ports { slv_sclk }]; #Sch=JB1
set_property -dict { PACKAGE_PIN A16  IOSTANDARD LVCMOS33 } [get_ports { slv_mosi }]; #Sch=JB2
set_property -dict { PACKAGE_PIN B15  IOSTANDARD LVCMOS33 } [get_ports { slv_miso }]; #Sch=JB3
set_property -dict { PACKAGE_PIN B16  IOSTANDARD LVCMOS33 } [get_ports { slv_ss_n }]; #Sch=JB4
set_property PULLDOWN true [get_ports { slv_sclk slv_mosi }]
set_property PULLUP   true [get_ports { slv_ss_n }]
set_false_path -from [get_ports { slv_sclk slv_mosi slv_ss_n }]
set_false_path -to   [get_ports { slv_miso }]

## 7 Segment (spi_fnd_controller)
set_property -dict { PACKAGE_PIN W7   IOSTANDARD LVCMOS33 } [get_ports { fnd_data[0] }]; #Sch=CA
set_property -dict { PACKAGE_PIN W6   IOSTANDARD LVCMOS33 } [get_ports { fnd_data[1] }]; #Sch=CB
set_property -dict { PACKAGE_PIN U8   IOSTANDARD LVCMOS33 } [get_ports { fnd_data[2] }]; #Sch=CC
set_property -dict { PACKAGE_PIN V8   IOSTANDARD LVCMOS33 } [get_ports { fnd_data[3] }]; #Sch=CD
set_property -dict { PACKAGE_PIN U5   IOSTANDARD LVCMOS33 } [get_ports { fnd_data[4] }]; #Sch=CE
set_property -dict { PACKAGE_PIN V5   IOSTANDARD LVCMOS33 } [get_ports { fnd_data[5] }]; #Sch=CF
set_property -dict { PACKAGE_PIN U7   IOSTANDARD LVCMOS33 } [get_ports { fnd_data[6] }]; #Sch=CG
set_property -dict { PACKAGE_PIN V7   IOSTANDARD LVCMOS33 } [get_ports { fnd_data[7] }]; #Sch=DP
set_property -dict { PACKAGE_PIN U2   IOSTANDARD LVCMOS33 } [get_ports { fnd_com[0] }]; #Sch=AN0
set_property -dict { PACKAGE_PIN U4   IOSTANDARD LVCMOS33 } [get_ports { fnd_com[1] }]; #Sch=AN1
set_property -dict { PACKAGE_PIN V4   IOSTANDARD LVCMOS33 } [get_ports { fnd_com[2] }]; #Sch=AN2
set_property -dict { PACKAGE_PIN W4   IOSTANDARD LVCMOS33 } [get_ports { fnd_com[3] }]; #Sch=AN3
