xcircuit::page load top.sch
update
xcircuit::zoom view
update
proc finish_sim {} {
    set start [clock seconds]
    while {$xcircuit::sim::stage ne "idle" && [clock seconds] - $start < 60} {
	after 50 {set ::ready 1}
	vwait ::ready
    }
    update
}
proc tick {} {
    set now [clock milliseconds]
    if {[info exists ::last] && $now - $::last > $::longest} {set ::longest [expr {$now - $::last}]}
    set ::last $now
    after 20 tick
}
proc save {name} {
    xcircuit::page filename $name
    xcircuit::page save $name
}
save before
set longest 0
tick
xcircuit::simulate
finish_sim
puts "WINDOW [winfo exists .ngspice]"
puts "OUTPUT [regexp {Data Rows} [.ngspice.top.text get 1.0 end]]"
puts "GUI [expr {$longest < 2000}] ($longest ms)"
xcircuit::refresh
update
save after
xcircuit::simclear
update
save cleared
puts ALLDONE
xcircuit::quitnocheck
