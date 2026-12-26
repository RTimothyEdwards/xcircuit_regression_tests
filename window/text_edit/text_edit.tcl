set drawing .xcircuit.mainframe.mainarea.drawing
update
xcircuit::label make normal {{Font Helvetica} {Text "ram $__ECC_RAM32_ \{ port \} (a) \[b\] end"}} {0 0}
xcircuit::deselect
xcircuit::zoom view
update

# Point at the label, which is in the middle of the window

set x [expr {[winfo width $drawing] / 2}]
set y [expr {[winfo height $drawing] / 2}]
focus -force $drawing
event generate $drawing <Motion> -warp 1 -x $x -y $y
update
event generate $drawing <KeyPress> -keysym e -x $x -y $y
update
puts "MODE [xcircuit::eventmode]"
event generate $drawing <KeyPress> -keysym Home
update
set shown {}
for {set i 0} {$i < 30} {incr i} {
    lappend shown [.xcircuit.infobar.message2 cget -text]
    event generate $drawing <KeyPress> -keysym Right -x $x -y $y
    update
}

# Every step must show something different, with a cursor in it

set moved 1
for {set i 1} {$i < [llength $shown]} {incr i} {
    if {[lindex $shown $i] eq [lindex $shown $i-1]} {set moved 0}
    if {[string first | [lindex $shown $i]] < 0} {set moved 0}
}
foreach s $shown {puts "SHOWN $s"}
puts "MOVED $moved"
puts ALLDONE
xcircuit::quitnocheck
