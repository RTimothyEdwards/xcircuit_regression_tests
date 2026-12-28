source $env(COMMON)/window.tcl
update

proc gate {kind x y} {
    set inst [xcircuit::instance make $kind [list $x $y]]
    xcircuit::deselect
    return $inst
}

proc wire {args} {
    set inst [xcircuit::polygon make [llength $args] {*}$args]
    xcircuit::deselect
    return $inst
}

proc name {text x y} {
    xcircuit::label make pin $text [list $x $y]
    xcircuit::deselect
}

# Is the voltage of a net near a value?  It can take some time.

proc volts {net value} {
    return [waitfor {[info exists ::xcircuit::chip::names($net)] &&
	    [string is double -strict [chipmunk::value $::xcircuit::chip::names($net)]] &&
	    abs([chipmunk::value $::xcircuit::chip::names($net)] - $value) < 0.01}]
}

proc logic {net} {return [chipmunk::value $::xcircuit::chip::names($net)]}

xcircuit::library load lgf.lps
puts "EMPTY [catch {xcircuit::chipstart} text] $text"

# A divider of two equal resistors.  Their pins are 48 units from the middle.

gate VDD 0 200
set r1 [gate RESFLOAT 0 100]
set r2 [gate RESFLOAT 0 -100]
gate GND 0 -200
foreach inst [list $r1 $r2] {xcircuit::setparam $inst value 10k}
wire {0 200} {0 148}
set middle [wire {0 52} {0 -52}]
wire {0 -148} {0 -200}
name out 0 0
xcircuit::chipstart
puts "DIVIDER [volts out 2.5]"
xcircuit::setparam $r2 value 40k
puts "VALUE [volts out 4]"
xcircuit::delete $middle
wait 200
xcircuit::undo
puts "UNDO [volts out 4]"
xcircuit::chipstop

# A switch, an inverter and a NAND gate

xcircuit::page 2
set switch [gate SWITCH 0 0]
gate INV 200 0
wire {32 0} {152 0}
name in 100 0
name inverted 248 0
xcircuit::chipstart
set states {}
foreach n {1 2 3} {
    wait 200
    lappend states [expr {[logic in] == 1 && [logic inverted] == 0}]
    xcircuit::toggle $switch
}
puts "GATES $states"
xcircuit::chipstop

# From digital to analog and back

xcircuit::page 3
set switch [gate SWITCH 0 0]
gate DTOA 200 0
gate ATOD 500 0
gate LED 700 0
wire {32 0} {152 0}
wire {248 0} {452 0}
wire {548 0} {684 0}
name analog 350 0
name back 600 0
xcircuit::toggle $switch
xcircuit::chipstart
puts "MIXED [volts analog 5] [waitfor {[logic back] == 1}]"
xcircuit::chipstop

# Values are parameters

set source [gate VDIFF 0 -400]
xcircuit::setparam $source shape_of_waveform Sine
xcircuit::page filename saved.ps
xcircuit::page save
xcircuit::page 4
xcircuit::page load saved.ps
foreach inst [xcircuit::object parts] {
    xcircuit::deselect
    if {[xcircuit::element $inst type] ne "Object Instance"} continue
    set kind [namespace tail [xcircuit::instance $inst object]]
    xcircuit::deselect
    set found($kind) $inst
}
puts "SAVED [xcircuit::getparam $found(VDIFF) shape_of_waveform]\
	[xcircuit::getparam $found(SWITCH) state]"
set time [chipmunk::time]
wait 200
puts "STOPPED [expr {[chipmunk::time] == $time}]"
puts ALLDONE
xcircuit::quitnocheck
