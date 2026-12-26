xcircuit::page import spice $env(TESTDIR)/bad.spice
xcircuit::page label bad
xcircuit::netlist write spice spc
xcircuit::page 2 goto -force
catch {xcircuit::page import spice $env(TESTDIR)/empty.spice}
puts EMPTY
xcircuit::page import spice $env(TESTDIR)/no_such_file.spice
xcircuit::page 2 goto -force
xcircuit::page import spice $env(LONGNAME)
xcircuit::page label long
xcircuit::netlist write spice spc
puts ALLDONE
xcircuit::quitnocheck
