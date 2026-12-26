set drawing .xcircuit.mainframe.mainarea.drawing
proc key {name} {
    event generate $::drawing $name
    update
}
update
focus -force $drawing
update
source [file join $XCIRCUIT_LIB_DIR ihp-sg13cmos5l ihp-sg13cmos5l.xcircuitrc]
xcircuit::page import spice $env(TESTDIR)/../../spice_import/sheets/sheets.spice

# The labels of each net, by page and position in the list of parts.  These
# were found by labels.tcl, without a window because that is much faster.

set fd [open labels.txt r]
while {[gets $fd line] >= 0} {
    lassign $line name p n
    lappend pages($name) $p
    set label($name,$p) $n
}
close $fd

# Trace 20 of them, evenly spaced in the list

set names {}
foreach name [lsort [array names pages]] {
    if {[llength [lsort -unique $pages($name)]] > 1} {lappend names $name}
}
set bad 0
set count 0
set step [expr {max(1, [llength $names] / 20)}]
for {set n 0} {$n < [llength $names] && $count < 20} {incr n $step} {
    set name [lindex $names $n]
    set want [lsort -unique -integer $pages($name)]
    incr count
    xcircuit::page [lindex $want 0] goto
    xcircuit::select [lindex [xcircuit::object parts] $label($name,[lindex $want 0])]
    update
    set got [xcircuit::page]
    for {set i 0} {$i < 10} {incr i} {
	set before [xcircuit::page]
	key <Key-Next>
	if {[xcircuit::page] == $before} break
	lappend got [xcircuit::page]
    }
    if {$got ne $want} {
	incr bad
	puts "NET $name is on $want, keys went to $got"
    }
    xcircuit::deselect
}
puts "TRACED $count BAD $bad"

xcircuit::page 1 goto
xcircuit::deselect
key <Key-Next>
set there [xcircuit::page]
key <Key-Prior>
puts "PLAIN $there [xcircuit::page]"
key <Control-Key-Next>
set there [xcircuit::page]
key <Control-Key-Prior>
puts "SHEETS $there [xcircuit::page]"
puts ALLDONE
xcircuit::quitnocheck
