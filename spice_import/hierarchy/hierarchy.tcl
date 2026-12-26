xcircuit::page import spice $env(TESTDIR)/hierarchy.spice
set names {}
foreach p [xcircuit::page list] {lappend names [xcircuit::page $p label]}
puts "PAGES $names"
xcircuit::page label top
xcircuit::page filename top
xcircuit::netlist write spice spc
xcircuit::page save top
puts ALLDONE
xcircuit::quitnocheck
