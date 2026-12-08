# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct D:\verilog_workspace\20261120_MicroBlaze_AXI_GPIO\vitis_workspace_2\gpio_design_1_wrapper_16led_4button\platform.tcl
# 
# OR launch xsct and run below command.
# source D:\verilog_workspace\20261120_MicroBlaze_AXI_GPIO\vitis_workspace_2\gpio_design_1_wrapper_16led_4button\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {gpio_design_1_wrapper_16led_4button}\
-hw {D:\verilog_workspace\20261120_MicroBlaze_AXI_GPIO\xsa\gpio_design_1_wrapper_16led_4button.xsa}\
-fsbl-target {psu_cortexa53_0} -out {D:/verilog_workspace/20261120_MicroBlaze_AXI_GPIO/vitis_workspace_2}

platform write
domain create -name {standalone_microblaze_0} -display-name {standalone_microblaze_0} -os {standalone} -proc {microblaze_0} -runtime {cpp} -arch {32-bit} -support-app {empty_application}
platform generate -domains 
platform active {gpio_design_1_wrapper_16led_4button}
platform generate -quick
platform generate
platform config -updatehw {D:/verilog_workspace/20261120_MicroBlaze_AXI_GPIO/xsa/gpio_design_1_wrapper_16led_4button.xsa}
platform clean
platform generate
platform clean
platform generate
platform config -updatehw {D:/verilog_workspace/20261120_MicroBlaze_AXI_GPIO/xsa/gpio_design_1_wrapper.xsa}
platform generate -domains 
