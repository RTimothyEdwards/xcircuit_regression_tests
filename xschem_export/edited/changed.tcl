xcircuit::page load top.sch
foreach p [xcircuit::page list] {if {[xcircuit::page $p label] eq "blk"} {xcircuit::page $p goto}}
foreach h [xcircuit::object parts] {
    if {[xcircuit::element $h type] ne "Object\ Instance"} continue
    puts "INST [xcircuit::instance $h object]"
    xcircuit::select $h
    if {![catch {xcircuit::parameter get value -forward} v]} {puts "VALUE $v"; if {[string match *1k* $v]} {xcircuit::parameter set value 7k -forward}}
    xcircuit::deselect
}
xcircuit::page 1 goto
xcircuit::page export xschem top
puts ALLDONE
xcircuit::quitnocheck
