update
xcircuit::page import spice $env(TESTDIR)/../../spice_import/circuits/ota.spice
update
wm geometry .xcircuit 900x700
update
after 200
wm geometry .xcircuit 700x500
update
puts ALLDONE
xcircuit::quitnocheck
