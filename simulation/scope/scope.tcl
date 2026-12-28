source $env(COMMON)/window.tcl
update

proc gate {kind x y} {
    set inst [xcircuit::instance make $kind [list $x $y]]
    xcircuit::deselect
    return $inst
}

proc scope {} {return [lindex [xcircuit::scope list] 0]}

# The parts of the scope of one type:  a list of {handle x y color text}

proc parts {type} {
    return [lsearch -all -inline -glob -index 4 [lindex [scope] 3] "scope:$type\n*"]
}

# Lines in the scope other than the frame, which are the traces of a stopped one

proc lines {} {
    set number 0
    set parts [xcircuit::object $::inst parts]
    xcircuit::deselect
    foreach part $parts {
	if {[xcircuit::element $::inst/$part type] eq "Polygon"} {incr number}
	xcircuit::deselect
    }
    return [expr {$number - 1}]
}

# Click on a position in the scope

proc clickat {x y} {
    lassign [center $::inst] x0 y0
    click [expr {$x0 + $x}] [expr {$y0 + $y}]
}

# Rows of the table:  the name and the values

proc rows {} {
    set result {}
    foreach part [lsearch -all -inline -index 4 [lindex [scope] 3] scope:row*] {
	set row {}
	foreach key {_name _a _b _difference} {
	    lappend row [xcircuit::getparam $::inst/[lindex $part 0] $key]
	}
	lappend result $row
    }
    return $result
}

proc near {text value tolerance} {
    set number [xcircuit::chip::value [string trimright $text VAHzs]]
    return [expr {[string is double -strict $number] &&
	    abs($number - $value) <= $tolerance}]
}

xcircuit::library load lgf.lps
xcircuit::promptscope add
puts "NOSCOPE [wm state .dialog]"

# A sine wave of 1 kHz, 1 to 4 V, and a divider

set source [gate VDIFF 0 0]
foreach {key value} {shape_of_waveform Sine frequency 1k offset_voltage 2.5 amplitude 1.5} {
    xcircuit::setparam $source $key $value
}
gate RESFLOAT 200 0
gate RESFLOAT 200 -200
gate GND 0 -100
gate GND 200 -300
foreach line {{{0 64} {0 100} {200 100} {200 48}} {{0 -64} {0 -100}}
	{{200 -48} {200 -152}} {{200 -248} {200 -300}}} {
    xcircuit::polygon make [llength $line] {*}$line
    xcircuit::deselect
}
foreach {name position} {sine {100 100} half {200 -100}} {
    xcircuit::label make pin $name $position
    xcircuit::deselect
}
xcircuit::chipstart

# Make a scope.  It appears in the middle, and is placed with a click.

xcircuit::zoom view
update
focus -force $drawing
pointer 5 5
xcircuit::newscope sine
update
set x [expr {[winfo width $drawing] / 2}]
set y [expr {[winfo height $drawing] / 2}]
lassign [winfo pointerxy $drawing] px py
set middle [expr {abs($px - [winfo rootx $drawing] - $x) < 20 &&
	abs($py - [winfo rooty $drawing] - $y) < 20}]
event generate $drawing <ButtonPress> -button 1 -x $x -y $y
event generate $drawing <ButtonRelease> -button 1 -x $x -y $y
update
xcircuit::deselect
puts "PLACED [llength [xcircuit::scope list]] $middle [xcircuit::eventmode]"
foreach part [xcircuit::object parts] {
    xcircuit::deselect
    if {[xcircuit::element $part type] ne "Object Instance"} continue
    if {[xcircuit::instance $part object] eq [lindex [scope] 1]} {set inst $part}
}
xcircuit::deselect
xcircuit::element $inst select
xcircuit::move $inst relative {1600 0}
xcircuit::deselect
xcircuit::zoom view
.xcircuit.mainframe.toolbar.bac invoke
update

# The trigger

set trigger $inst/[lindex [parts trigger] 0 0]
set time $inst/[lindex [parts time] 0 0]
xcircuit::setparam $time time 0.2m
xcircuit::setparam $trigger mode triggered
xcircuit::setparam $trigger level 3
set handle [lindex [scope] 0]
set good 0
foreach n {1 2 3 4 5} {
    wait 200
    set recorder $xcircuit::scopes::recorder($handle)
    set key [lindex [dict keys $xcircuit::scopes::traces($handle)] 0]
    lassign [lindex [chipmunk::record get $recorder $key 1000] 0] t v
    if {$t == 0 && abs($v - 3) < 0.02} {incr good}
}
puts "TRIGGER $good of 5"
xcircuit::setparam $trigger level 9
waitfor {[xcircuit::getparam $trigger _active] == 0}
puts "WAITING [xcircuit::getparam $trigger _active]\
	[lindex [xcircuit::getparam $trigger _when] end]"
xcircuit::setparam $trigger level 2.5

# A trace, with the mouse

clickat 5 400
.dialog.textent.txt insert 0 half
.dialog.bbar.okay invoke
wait 300
set names {}
foreach part [parts trace] {
    lappend names [xcircuit::getparam $inst/[lindex $part 0] net]
}
puts "ADDED [lsort $names]"

# Time bars.  The scope is 20 divisions wide, so it shows 4 ms, and one period is
# 320 units.

lassign [lindex [parts bars] 0] part x y
foreach n {1 2} {clickat $x $y}
clickat 320 200
clickat 640 200
wait 400
set row [lsearch -inline -index 0 [rows] Time]
puts "PERIOD [near [string trim [lindex [split [lindex $row 3]] end] ()] 1000 15]"
lassign [center $inst] x0 y0
set bar [lindex [lsort -integer -index 1 [parts bar]] end]
set x [expr {$x0 + [lindex $bar 1]}]
drag $x [expr {$y0 + 200}] [expr {$x + 160}] [expr {$y0 + 200}]
set moved [expr {[lindex [lsort -integer -index 1 [parts bar]] end 1] - [lindex $bar 1]}]
puts "DRAGGED [expr {abs($moved - 160) < 8}]"

# Level bars, at the highest and the lowest value

lassign [lindex [parts trace] 0] part x y
foreach n {1 2} {clickat [expr {$x - 16}] [expr {$y + 32}]}
wait 400
set row [lindex [rows] end]
puts "LEVELS [expr {[near [lindex $row 1] 4 0.25] && [near [lindex $row 2] 1 0.25] &&
	[near [lindex $row 3] 3 0.4]}]"

# The page includes everything in the scope

set bounds [xcircuit::instance $inst bbox]
xcircuit::deselect
lassign [center $inst] x0 y0
set page [xcircuit::object bbox]
puts "CENTERED [expr {abs([lindex $page 2] - $x0 - [lindex $bounds 2]) < 2 &&
	abs([lindex $page 1] - $y0 - [lindex $bounds 1]) < 2}]"

# Stop it, and start it again

lassign [lindex [parts trigger] 0] part x y
clickat $x $y
puts "FROZEN [waitfor {[lines] >= 2}] [expr {[xcircuit::getparam $trigger state] == 0}]"
clickat $x $y
waitfor {[lines] == 0}
puts "RUNNING [lines] [xcircuit::getparam $trigger state]"
clickat $x $y
waitfor {[lines] >= 2}
puts "INTERNAL [string match *nternal* [.xcircuit.infobar.message2 cget -text]]"
xcircuit::chipstop
xcircuit::page filename saved.ps
xcircuit::page save
xcircuit::page 2
xcircuit::page load saved.ps
foreach part [xcircuit::object parts] {
    xcircuit::deselect
    if {[xcircuit::element $part type] ne "Object Instance"} continue
    if {[string match *scope1 [xcircuit::instance $part object]]} {set inst $part}
}
xcircuit::deselect
set bars 0
foreach part [xcircuit::object $inst parts] {
    xcircuit::deselect
    if {[xcircuit::element $inst/$part type] eq "Object Instance" &&
	    [string match *SCOPEBAR [xcircuit::instance $inst/$part object]]} {incr bars}
}
xcircuit::deselect
puts "LOADED [expr {[lines] >= 2}] [expr {$bars == 2}]"
puts ALLDONE
xcircuit::quitnocheck
