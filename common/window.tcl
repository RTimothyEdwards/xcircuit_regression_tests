# window.tcl --- Procedures for tests which use the mouse in the drawing
# window.  A test script reads it with "source $env(COMMON)/window.tcl".

set drawing .xcircuit.mainframe.mainarea.drawing

# Let xcircuit work for some milliseconds

proc wait {ms} {
    after $ms {set ::waited 1}
    vwait ::waited
}

# Wait until a condition is true, but at most 20 seconds.  Returns 1 or 0.

proc waitfor {condition} {
    for {set tries 0} {$tries < 400} {incr tries} {
	if {[uplevel 1 [list expr $condition]]} {return 1}
	wait 50
    }
    return 0
}

proc pointer {x y} {
    event generate $::drawing <Motion> -warp 1 -x $x -y $y
    update
}

# The position in the window of a point in the drawing.  XCircuit tells only
# where the pointer is in the drawing, so ask that at two places.

proc towindow {x y} {
    pointer 100 100
    lassign [join [xcircuit::here]] x0 y0
    pointer 500 400
    lassign [join [xcircuit::here]] x1 y1
    return [list [expr {round(100 + 400.0 * ($x - $x0) / ($x1 - $x0))}] \
	    [expr {round(100 + 300.0 * ($y - $y0) / ($y1 - $y0))}]]
}

# Click on a point in the drawing

proc click {x y {button 1}} {
    lassign [towindow $x $y] wx wy
    pointer $wx $wy
    event generate $::drawing <ButtonPress> -button $button -x $wx -y $wy
    update
    event generate $::drawing <ButtonRelease> -button $button -x $wx -y $wy
    update
    wait 100
}

# Drag from one point in the drawing to another one with button 1

proc drag {x0 y0 x1 y1} {
    lassign [towindow $x0 $y0] wx wy
    lassign [towindow $x1 $y1] vx vy
    pointer $wx $wy
    event generate $::drawing <ButtonPress> -button 1 -x $wx -y $wy
    update
    foreach part {0.5 1.0} {
	event generate $::drawing <Motion> -state 256 \
		-x [expr {round($wx + $part * ($vx - $wx))}] \
		-y [expr {round($wy + $part * ($vy - $wy))}]
	update
	wait 50
    }
    event generate $::drawing <ButtonRelease> -button 1 -state 256 -x $vx -y $vy
    update
    wait 100
}

# The center of an instance, without selecting it

proc center {inst} {
    set position [join [xcircuit::instance $inst center]]
    xcircuit::deselect
    return $position
}
