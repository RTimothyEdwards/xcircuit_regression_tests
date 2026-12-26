update
xcircuit::page import spice $env(TESTDIR)/../../spice_import/circuits/ota.spice
update
xcircuit::polygon make 2 {0 0} {100 100}
after 500
update
exec kill -TERM [pid]
