xcircuit::page load top.sch
foreach h [xcircuit::object parts] {
    if {[xcircuit::element $h type] ne "Object\ Instance"} continue
    if {[string match *res* [xcircuit::instance $h object]]} {xcircuit::select $h; xcircuit::rotate 30; xcircuit::deselect}
}
xcircuit::page export xschem top
puts ALLDONE
xcircuit::quitnocheck
