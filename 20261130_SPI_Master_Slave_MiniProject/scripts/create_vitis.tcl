#==============================================================================
# Vitis (xsct) : platform + application for Board 1 (MicroBlaze)
#
#   xsct create_vitis.tcl            (C:/Xilinx/Vitis/2020.2/bin/xsct.bat)
#
#   workspace : <root>/vitis
#   platform  : design_1_wrapper   (from output/spi_master_mb.xsa)
#   app       : spi_fnd_app        (sources = <root>/sw/src, copied)
#==============================================================================
set root [file normalize [file join [file dirname [info script]] ..]]
set ws   $root/vitis
set xsa  $root/output/spi_master_mb.xsa
set plat design_1_wrapper
set app  spi_fnd_app

file mkdir $ws
setws $ws

if {[file exists $ws/$plat]} {
    # XSA changed -> update platform hw
    platform active $plat
    platform config -updatehw $xsa
} else {
    platform create -name $plat -hw $xsa -proc microblaze_0 -os standalone -out $ws
}
platform write
platform generate

if {![file exists $ws/$app]} {
    app create -name $app -platform $plat -domain standalone_domain -template {Empty Application}
}
# copy sw/src -> app src (user sources only, lscript.ld kept)
foreach f [glob -nocomplain -directory $ws/$app/src *] {
    if {[file tail $f] ne "lscript.ld" && [file tail $f] ne "Xilinx.spec"} { file delete -force $f }
}
foreach f [glob -directory $root/sw/src *] { file copy -force $f $ws/$app/src/ }

app build -name $app
puts "ELF : $ws/$app/Debug/$app.elf"
file copy -force $ws/$app/Debug/$app.elf $root/output/$app.elf
