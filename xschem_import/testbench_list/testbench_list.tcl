xcircuit::page load overview.sch
puts "PAGES [llength [xcircuit::page list]]"
set page [xcircuit::object handle]
foreach part [xcircuit::object $page parts] {
    if {![catch {xcircuit::instance $part object} name]} {set inst($name) $part}
    xcircuit::deselect
}
proc action {part} {
    if {[catch {xcircuit::parameter $part get action -forward} value]} {
	set value none
    }
    xcircuit::deselect
    return [lindex $value 0]
}
puts "ACTION [action $inst(::bench)] / [action $inst(::cell)]"
xcircuit::netlist write spice spc
xcircuit::page export xschem copy.sch
xcircuit::xschem::descend $inst(::bench)
puts "OPENED [xcircuit::page label]"
xcircuit::netlist write spice spc
puts ALLDONE
xcircuit::quitnocheck
