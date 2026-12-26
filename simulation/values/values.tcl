xcircuit::page load top.sch

# Wait for the simulation to end (or for one minute)

proc finish_sim {} {
    set start [clock seconds]
    while {$xcircuit::sim::stage ne "idle" && [clock seconds] - $start < 60} {
	after 50 {set ::ready 1}
	vwait ::ready
    }
}
xcircuit::simulate
finish_sim
puts "VOUT [spice value v(vout)]"
puts "CURRENT [xcircuit::sim::node {@r1[i]}]"
xcircuit::netlist goto x1
puts "X1 [xcircuit::sim::childvoltage int4]"
puts "SUBCIRCUIT [catch xcircuit::simulate message] $message"
xcircuit::netlist goto
xcircuit::simulate
finish_sim
xcircuit::netlist goto x2
puts "X2 [xcircuit::sim::childvoltage int4]"
puts "SECOND [spice value v(vout)]"
spice exit
after 200
if {[catch {exec pgrep -P [pid] ngspice} list]} {set list {}}
puts "PROCESSES [llength $list]"
puts ALLDONE
xcircuit::quitnocheck
