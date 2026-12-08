#==============================================================================
# common.tcl  (sourced by create_master.tcl / create_slave.tcl / create_sim.tcl)
#
#   src_root : this project folder (source of truth)
#   root     : folder Vivado actually builds in
#
#   Vivado 2020.2 crashes on non-ASCII (Korean) paths
#   (synthesis "TclStackFree", xsim "Spawn failed").
#   -> if src_root has non-ASCII chars, rtl/ip_repo/constraints/sim are mirrored
#      to an ASCII folder next to it and the Vivado projects are created there.
#      Final .bit/.xsa are copied back to <src_root>/output.
#==============================================================================
set src_root [file normalize [file join [file dirname [info script]] ..]]
set build_name 20261129_SPI_Master_Slave_miniproject_build

if {[regexp {[^\x00-\x7F]} $src_root]} {
    set root [file join [file dirname $src_root] $build_name]
    file mkdir $root
    foreach d {rtl ip_repo constraints sim} {
        file delete -force [file join $root $d]
        file copy -force [file join $src_root $d] [file join $root $d]
    }
    puts "INFO: non-ASCII path -> sources mirrored to $root"
} else {
    set root $src_root
}
file mkdir [file join $src_root output]

proc copy_back {src dst_name} {
    global src_root
    if {[file exists $src]} {
        file copy -force $src [file join $src_root output $dst_name]
        puts "INFO: output -> [file join $src_root output $dst_name]"
    }
}
