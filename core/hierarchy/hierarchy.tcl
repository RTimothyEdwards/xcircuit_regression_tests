xcircuit::page load h_top.sch
foreach path {x1 x1/x2} {
    xcircuit::page 1
    if {[catch {xcircuit::netlist goto $path} result]} {puts "ERROR $result"}
    puts "NAME [xcircuit::netlist get A -hier] / [xcircuit::netlist get A -hier -canon]"
}
xcircuit::page 1
set INCDIR [pwd]
xcircuit::label make info "spice1:%F\"\$INCDIR/part.inc\"" {0 -200}
xcircuit::deselect
namespace eval test {xcircuit::netlist write spice spc}
puts ALLDONE
xcircuit::quitnocheck
