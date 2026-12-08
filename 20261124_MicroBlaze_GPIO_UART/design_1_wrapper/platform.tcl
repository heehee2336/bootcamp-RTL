# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct D:\LeeSH\RTL\20261124_MicroBlaze_GPIO_UART\design_1_wrapper\platform.tcl
# 
# OR launch xsct and run below command.
# source D:\LeeSH\RTL\20261124_MicroBlaze_GPIO_UART\design_1_wrapper\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {design_1_wrapper}\
-hw {D:\LeeSH\RTL\20261124_MicroBlaze_GPIO_UART\xsa\design_1_wrapper.xsa}\
-fsbl-target {psu_cortexa53_0} -out {D:/LeeSH/RTL/20261124_MicroBlaze_GPIO_UART}

platform write
domain create -name {standalone_microblaze_0} -display-name {standalone_microblaze_0} -os {standalone} -proc {microblaze_0} -runtime {cpp} -arch {32-bit} -support-app {hello_world}
platform generate -domains 
platform active {design_1_wrapper}
platform generate -quick
platform generate
