update
for {set p 1} {$p <= 12} {incr p} {
    if {$p > 1} {xcircuit::page make; xcircuit::page $p goto}
    xcircuit::polygon make 4 {0 0} [list [expr {$p * 100}] 0] {400 400} {0 400}
    xcircuit::page $p filename many.ps
}
xcircuit::page 1 goto
xcircuit::page save
puts ALLDONE
xcircuit::quitnocheck
