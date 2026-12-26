# Write a list of the labels of nets, each with its page and its position in
# the list of parts

source [file join $XCIRCUIT_LIB_DIR ihp-sg13cmos5l ihp-sg13cmos5l.xcircuitrc]
xcircuit::page import spice $env(TESTDIR)/../../spice_import/sheets/sheets.spice
set fd [open labels.txt w]
foreach p [xcircuit::page list] {
    xcircuit::page $p goto
    set n -1
    foreach h [xcircuit::object parts] {
	incr n
	if {[xcircuit::element $h type] ne "Label"} continue
	if {[xcircuit::label $h type] ni {local global}} continue
	puts $fd [list [xcircuit::label $h text] $p $n]
    }
}
close $fd
puts ALLDONE
xcircuit::quitnocheck
