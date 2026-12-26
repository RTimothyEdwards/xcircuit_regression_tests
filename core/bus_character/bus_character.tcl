# Draw a resistor, then turn it into an array of four on a bus

xcircuit::config buschar {[}
xcircuit::page import spice $env(TESTDIR)/bus.spice
xcircuit::page label bus
foreach h [xcircuit::object parts] {
    if {[xcircuit::element $h type] eq "Label"} {
	if {[xcircuit::label $h text] eq "a"} {
	    xcircuit::label $h replace {{Font Helvetica} {Text {a[3:0]}}}
	}
	xcircuit::deselect
    } elseif {[string match *::Resistor [xcircuit::instance $h object]]} {
	xcircuit::deselect
	xcircuit::select $h
	xcircuit::parameter set index {1[3:0]} -forward
	xcircuit::deselect
    }
}
xcircuit::netlist write spice spc
xcircuit::page filename bus.ps
xcircuit::page save bus.ps
puts ALLDONE
xcircuit::quitnocheck
