xcircuit::page import xschem $env(TESTDIR)/graphics.sch
set types {}
foreach h [xcircuit::object parts] {lappend types [xcircuit::element $h type]}
puts "TYPES [lsort $types]"
xcircuit::page filename graphics
xcircuit::page save graphics
puts ALLDONE
xcircuit::quitnocheck
