# Usage with Vitis IDE:
# In Vitis IDE create a Single Application Debug launch configuration,
# change the debug type to 'Attach to running target' and provide this 
# tcl script in 'Execute Script' option.
# Path of this script: D:\LeeSH\RTL\20261130_SPI_Master_Slave_MiniProject\vitis\spi_fnd_app_system\_ide\scripts\debugger_spi_fnd_app-default.tcl
# 
# 
# Usage with xsct:
# To debug using xsct, launch xsct and run below command
# source D:\LeeSH\RTL\20261130_SPI_Master_Slave_MiniProject\vitis\spi_fnd_app_system\_ide\scripts\debugger_spi_fnd_app-default.tcl
# 
connect -url tcp:127.0.0.1:3121
targets -set -filter {jtag_cable_name =~ "Digilent Basys3 210183BD3F90A" && level==0 && jtag_device_ctx=="jsn-Basys3-210183BD3F90A-0362d093-0"}
fpga -file D:/LeeSH/RTL/20261130_SPI_Master_Slave_MiniProject/vitis/spi_fnd_app/_ide/bitstream/design_1_wrapper.bit
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
loadhw -hw D:/LeeSH/RTL/20261130_SPI_Master_Slave_MiniProject/vitis/design_1_wrapper/export/design_1_wrapper/hw/spi_master_mb.xsa -regs
configparams mdm-detect-bscan-mask 2
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
rst -system
after 3000
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
dow D:/LeeSH/RTL/20261130_SPI_Master_Slave_MiniProject/vitis/spi_fnd_app/Debug/spi_fnd_app.elf
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
con
