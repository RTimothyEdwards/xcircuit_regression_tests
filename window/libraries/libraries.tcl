source $env(COMMON)/window.tcl
update
xcircuit::page load gates.lgf
update
focus -force $drawing
pointer 300 300
set pages {}
for {set n 0} {$n < 8} {incr n} {
    set junk {}
    for {set j 0} {$j < 2000} {incr j} {lappend junk [string repeat \xff [expr {$j % 200}]]$j}
    unset junk
    event generate $drawing <Key-l>
    update
    lappend pages [xcircuit::object name]
}
puts "PAGES [llength [lsort -unique $pages]]"
event generate $drawing <Key-L>
update
puts "DIRECTORY [join [xcircuit::object name]]"
puts ALLDONE
xcircuit::quitnocheck
