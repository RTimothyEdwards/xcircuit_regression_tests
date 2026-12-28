source $env(COMMON)/window.tcl
update

# The graph with this number, and its curves

proc graph {number} {
    return [lsearch -inline -index 1 [xcircuit::scope list] graph$number]
}

proc parsed {number} {return [xcircuit::scopes::parse [graph $number]]}

proc curves {number} {
    set scope [graph $number]
    set data [xcircuit::graphs::source [lindex $scope 0] \
	    [dict get [parsed $number] graph] [xcircuit::graphs::parsenode x]]
    return [expr {[lindex $data 0] != {}}]
}

proc valueat {number trace x} {
    set values [parsed $number]
    set value [xcircuit::graphs::valueat [lindex [graph $number] 0] $values \
	    [lindex [dict get $values traces] $trace] $x]
    return $value
}

xcircuit::page load graphs.sch
xcircuit::zoom view
wait 300
puts "GRAPHS [llength [xcircuit::scope list]]"
puts "EMPTY [curves 1] [curves 2] [curves 3]"

# The launchers are at (100, -60) and (400, -60) in xschem

.xcircuit.mainframe.toolbar.bac invoke
click 130 96
set handle [lindex [graph 1] 0]
lassign [array get xcircuit::graphs::data $handle] handle data
lassign [xcircuit::rawfile info [lindex $data 0]] type points sets names
puts "LOADED [array size xcircuit::graphs::files] [expr {$points == 51 ?
	2 : 0}] [expr {[curves 1] + [curves 2] + [curves 3] + 3}]"

lassign [dict get [parsed 1] frame] left bottom right top
set middle [expr {($left + $right) / 2}]
puts "VALUE [format %.3g [valueat 1 0 $middle]] [format %.3g [valueat 1 1 $middle]]"

# 10 kHz is at 4 of 7 decades

set id [lindex $xcircuit::graphs::data([lindex [graph 2] 0]) 0]
set view {{} -1 0 7 1}
puts "GAIN [format %.2f [xcircuit::rawfile value $id $view "out db20()" 4]]\
	[format %.1f [xcircuit::rawfile value $id $view ph(out) 4]]"
set id [lindex $data 0]
set list {}
foreach part [xcircuit::rawfile bus $id {{} -1 0 1e-6 0} {d1 d0} 1 4] {
    if {[lindex $part 2] != "X"} {lappend list [lindex $part 2]}
}
puts "BUS $list"

# A setting of a part inside of the graph

set page [xcircuit::object handle]
foreach part [xcircuit::object $page parts] {
    if {![catch {xcircuit::instance $part object} name] && $name == "graph1"} {
	set inst $part
    }
    xcircuit::deselect
}
set before [llength [graph 1]]
set ticks [llength [lsearch -all -index 4 [lindex [graph 1] 3] scope:tick]]
xcircuit::setparam $inst/[dict get [parsed 1] graph axes] divx 10
xcircuit::refresh
wait 300
set now [llength [lsearch -all -index 4 [lindex [graph 1] 3] scope:tick]]
puts "RANGE [expr {$now > $ticks ? "changed" : "$ticks $now"}]"

foreach turn {1 2} {
    xcircuit::scopes::timebars [lindex [graph 1] 0] [parsed 1]
}
xcircuit::scopes::showvalues
set row [lindex [lsearch -all -inline -index 4 [lindex [graph 1] 3] scope:row*] 1]
puts "ROWS [xcircuit::getparam $inst/[lindex $row 0] _name]\
	[xcircuit::getparam $inst/[lindex $row 0] _a]\
	[xcircuit::getparam $inst/[lindex $row 0] _b]"

click 610 96
puts "SLOPE [format %.0e [xcircuit::rawfile value $id {{} -1 0 1e-6 0} slope 5e-7]]"

xcircuit::page export xschem out.sch
xcircuit::page filename graphs
xcircuit::page save

# A second click on the launcher removes the curves

proc polygons {} {
    set page [xcircuit::object handle]
    foreach part [xcircuit::object $page parts] {
	catch {
	    set name [xcircuit::instance $part object]
	    if {[string match *graph1 $name]} {set inst $part}
	}
	xcircuit::deselect
    }
    set number [llength [xcircuit::object $inst parts]]
    xcircuit::deselect
    return $number
}

set before [polygons]
click 130 96
puts "UNLOADED [curves 1] [expr {$before - [polygons]}]"

# They are in the file

xcircuit::page reset
wait 100
xcircuit::page load graphs.ps
wait 300
puts "SAVED [llength [xcircuit::scope list]] [expr {[polygons] == $before}]"
puts ALLDONE
xcircuit::quitnocheck
