source [file join $XCIRCUIT_LIB_DIR ihp-sg13cmos5l ihp-sg13cmos5l.xcircuitrc]
xcircuit::page import spice $env(TESTDIR)/sheets.spice
set pages [xcircuit::page list]
puts "PAGES [llength $pages]"
xcircuit::page filename sheets
xcircuit::netlist write spice spc
set first [xcircuit::page]
set seen $first
for {set i 0} {$i < 20} {incr i} {
    set before [xcircuit::page]
    if {[catch {xcircuit::netlist next sheet}]} break
    if {[xcircuit::page] == $before} break
    lappend seen [xcircuit::page]
}
puts "SEEN $seen"
puts "SAMECOUNT [expr {[lsort -unique $seen] eq [lsort $pages] && [llength $seen] == [llength $pages]}]"
for {set i 1} {$i < [llength $seen]} {incr i} {xcircuit::netlist previous sheet}
puts "BACK [expr {[xcircuit::page] == $first}]"
xcircuit::page save sheets
puts ALLDONE
xcircuit::quitnocheck
