update
xcircuit::forkwindow
update
after 300
update
set windows [xcircuit::config windownames]
puts "OPEN [llength $windows]"
xcircuit::closewindow [lindex $windows 0]
update
puts "CLOSED [llength [xcircuit::config windownames]]"
xcircuit::page import spice $env(TESTDIR)/../../spice_import/circuits/inv.spice
update
xcircuit::zoom view
update
puts "PARTS [llength [xcircuit::object parts]]"
puts ALLDONE
xcircuit::quitnocheck
