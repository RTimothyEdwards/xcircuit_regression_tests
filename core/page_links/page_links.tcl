xcircuit::page load circuit.lgf
foreach {page name} {2 circuit 3 circuit.ps} {
    xcircuit::page $page
    xcircuit::polygon make 2 {0 0} {100 100}
    xcircuit::deselect
    xcircuit::page filename $name
}
puts "LINKS [xcircuit::page links independent]"
set names {}
foreach page {1 2 3} {lappend names [xcircuit::page $page filename]}
puts "NAMES [llength [lsort -unique $names]]"
xcircuit::page save
xcircuit::page 4
xcircuit::polygon make 2 {0 0} {100 100}
xcircuit::deselect
xcircuit::page filename other
puts "OTHER [xcircuit::page filename]"
puts ALLDONE
xcircuit::quitnocheck
