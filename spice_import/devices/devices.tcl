xcircuit::page import spice $env(TESTDIR)/devices.spice
xcircuit::netlist write spice spc
puts ALLDONE
xcircuit::quitnocheck
