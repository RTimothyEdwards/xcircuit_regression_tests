xcircuit::page import spice $env(TESTDIR)/parallel.spice
xcircuit::netlist write spice spc
puts ALLDONE
xcircuit::quitnocheck
