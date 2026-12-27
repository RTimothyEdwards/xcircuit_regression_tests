set drawing .xcircuit.mainframe.mainarea.drawing
update

# Leave junk in the memory which will be used for the wires, so that a
# pointer which has not been set is not NULL by luck.  XCircuit and Tcl use
# the same memory allocator;  the strings are the size of a polygon.

set junk {}
for {set i 0} {$i < 5000} {incr i} {lappend junk [string repeat x 40][format %05d $i]}
unset junk

xcircuit::page load wires.lgf
xcircuit::zoom view
update
puts "PARTS [llength [xcircuit::object parts]]"
set x [expr {[winfo width $drawing] / 2}]
set y [expr {[winfo height $drawing] / 2}]
focus -force $drawing
event generate $drawing <Motion> -warp 1 -x $x -y $y
update

# Left button starts a wire, and right button cancels it

foreach button {1 3} {
    event generate $drawing <ButtonPress> -button $button -x $x -y $y
    update
    event generate $drawing <ButtonRelease> -button $button -x $x -y $y
    update
    puts "MODE $button [xcircuit::eventmode]"
}
puts "PARTS [llength [xcircuit::object parts]]"

puts ALLDONE
xcircuit::quitnocheck
