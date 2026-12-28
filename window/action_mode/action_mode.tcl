source $env(COMMON)/window.tcl
update

# Make a symbol from a box, with some parameters and an action

proc symbol {name position size parameters} {
    lassign $position x y
    set box [xcircuit::polygon make 4 [list $x $y] [list [expr {$x + $size}] $y] \
	    [list [expr {$x + $size}] [expr {$y + $size}]] \
	    [list $x [expr {$y + $size}]]]
    xcircuit::object make $name [list $box]
    xcircuit::deselect
    set inst [lindex [xcircuit::object parts] end]
    xcircuit::push $inst
    foreach {key value} $parameters {xcircuit::parameter make substring $key $value}
    xcircuit::pop
    xcircuit::deselect
    return $inst
}

set switch [symbol switch {0 0} 100 {state 0 action {xcircuit::toggle %h}}]
set plain [symbol plain {300 0} 100 {state 5}]

proc outside {x y} {set ::outside [list $x $y]}

# A small switch inside of a large object

set inner [symbol inner {600 0} 40 {state 0 action {xcircuit::toggle %h}}]
set frame [xcircuit::polygon make 4 {600 0} {800 0} {800 200} {600 200}]
xcircuit::object make outer [list $inner $frame]
xcircuit::deselect
set outer [lindex [xcircuit::object parts] end]
xcircuit::push $outer
xcircuit::parameter make substring action {passthru outside %x %y}
xcircuit::pop
xcircuit::deselect
set parts [xcircuit::object $outer parts]
xcircuit::deselect
foreach part $parts {
    if {[xcircuit::element $outer/$part type] eq "Object Instance"} {set inner $part}
    xcircuit::deselect
}
xcircuit::polygon make 2 {-200 -200} {1000 400}
xcircuit::deselect
xcircuit::zoom view
update
.xcircuit.mainframe.toolbar.bac invoke
focus -force $drawing

set states [xcircuit::getparam $switch state]
foreach n {1 2} {
    click 50 50
    lappend states [xcircuit::getparam $switch state]
}
puts "SWITCH $states"
click 350 50
puts "WINDOW [wm state .parameter] [.parameter.keylist get 0 end]"
click 50 50
puts "KEPT [expr {[xcircuit::select get] eq $plain && [xcircuit::getparam $switch state] == 1}]"
wm withdraw .parameter
xcircuit::deselect
set outside {}
click 620 20
puts "INSIDE [xcircuit::getparam $outer/$inner state] outside [list $outside]"
lassign [center $outer] x y
click [expr {$x + 40}] [expr {$y + 40}]
puts "INSIDE [xcircuit::getparam $outer/$inner state] outside [list $outside]"
set before [llength [xcircuit::object parts]]
click 200 300
puts "NOTHING wires [expr {[llength [xcircuit::object parts]] - $before}] mode [xcircuit::eventmode]"
puts ALLDONE
xcircuit::quitnocheck
