proc finish_sim {} {
    set start [clock seconds]
    while {$xcircuit::sim::stage ne "idle" && [clock seconds] - $start < 60} {
	after 50 {set ::ready 1}
	vwait ::ready
    }
}
xcircuit::page import spice $env(TESTDIR)/divider.spice
xcircuit::simulate
finish_sim
puts "WITHOUT [regexp {1234} [spice send {echo $initvalue}]]"
set fd [open .spiceinit w]
puts $fd "set initvalue=1234"
close $fd
xcircuit::simulate
finish_sim
puts "WITH [regexp {1234} [spice send {echo $initvalue}]]"
puts ALLDONE
xcircuit::quitnocheck
