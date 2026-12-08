# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct D:\dev\26_FPGA_Group\4.AI_Semi_1\RTL\20261120_MicroBlaze_AXI_GPIO\vitis_workspace\gpio_design_1_wrapper\platform.tcl
# 
# OR launch xsct and run below command.
# source D:\dev\26_FPGA_Group\4.AI_Semi_1\RTL\20261120_MicroBlaze_AXI_GPIO\vitis_workspace\gpio_design_1_wrapper\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {gpio_design_1_wrapper}\
-hw {D:\dev\26_FPGA_Group\4.AI_Semi_1\RTL\20261120_MicroBlaze_AXI_GPIO\xsa\gpio_design_1_wrapper.xsa}\
-out {D:/dev/26_FPGA_Group/4.AI_Semi_1/RTL/20261120_MicroBlaze_AXI_GPIO/vitis_workspace}

platform write
domain create -name {standalone_microblaze_0} -display-name {standalone_microblaze_0} -os {standalone} -proc {microblaze_0} -runtime {cpp} -arch {32-bit} -support-app {hello_world}
platform generate -domains 
platform active {gpio_design_1_wrapper}
platform generate -quick
platform generate
