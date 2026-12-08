# Usage with Vitis IDE:
# In Vitis IDE create a Single Application Debug launch configuration,
# change the debug type to 'Attach to running target' and provide this 
# tcl script in 'Execute Script' option.
# Path of this script: D:\dev\26_FPGA_Group\4.AI_Semi_1\RTL\20261120_MicroBlaze_AXI_GPIO\vitis_workspace2\test_system\_ide\scripts\debugger_test-default.tcl
# 
# 
# Usage with xsct:
# To debug using xsct, launch xsct and run below command
# source D:\dev\26_FPGA_Group\4.AI_Semi_1\RTL\20261120_MicroBlaze_AXI_GPIO\vitis_workspace2\test_system\_ide\scripts\debugger_test-default.tcl
# 
connect -url tcp:127.0.0.1:3121
targets -set -filter {jtag_cable_name =~ "Digilent Basys3 210183B822A5A" && level==0 && jtag_device_ctx=="jsn-Basys3-210183B822A5A-0362d093-0"}
fpga -file D:/dev/26_FPGA_Group/4.AI_Semi_1/RTL/20261120_MicroBlaze_AXI_GPIO/vitis_workspace2/test/_ide/bitstream/gpio_design_1_wrapper3.bit
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
loadhw -hw D:/dev/26_FPGA_Group/4.AI_Semi_1/RTL/20261120_MicroBlaze_AXI_GPIO/vitis_workspace2/gpio_design_1_wrapper3/export/gpio_design_1_wrapper3/hw/gpio_design_1_wrapper3.xsa -regs
configparams mdm-detect-bscan-mask 2
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
rst -system
after 3000
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
dow D:/dev/26_FPGA_Group/4.AI_Semi_1/RTL/20261120_MicroBlaze_AXI_GPIO/vitis_workspace2/test/Debug/test.elf
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
con
