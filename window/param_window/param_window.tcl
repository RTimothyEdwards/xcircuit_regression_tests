source $env(COMMON)/window.tcl
update

proc symbol {name position parameters} {
    lassign $position x y
    set line [xcircuit::polygon make 2 $position [list [expr {$x + 100}] $y]]
    xcircuit::object make $name [list $line]
    xcircuit::deselect
    set inst [lindex [xcircuit::object parts] end]
    xcircuit::push $inst
    foreach {type key value} $parameters {xcircuit::parameter make $type $key $value}
    xcircuit::pop
    xcircuit::deselect
    return $inst
}

proc top {} {
    update
    return [winfo containing [expr {[winfo rootx .parameter.vallist] + 20}] \
	    [expr {[winfo rooty .parameter.vallist] + 20}]]
}

proc edit {key} {
    set n [lsearch [.parameter.keylist get 0 end] $key]
    .parameter.keylist see $n
    .parameter.vallist see $n
    update
    lassign [.parameter.vallist bbox $n] x y
    event generate .parameter.vallist <ButtonRelease-1> -x 5 -y [expr {$y + 3}]
    update
}

set list {expression choice {lindex {A B C} 0} substring _secret x}
for {set n 0} {$n < 30} {incr n} {lappend list substring key$n value$n}
set many [symbol many {0 0} $list]
set one [symbol one {300 0} {substring one 1}]

xcircuit::element $many select
xcircuit::prompteditparams
update
set hidden [expr {"_secret" in [.parameter.keylist get 0 end]}]
set XCOps(showhidden) true
xcircuit::updateparams force
puts "HIDDEN $hidden [expr {"_secret" in [.parameter.keylist get 0 end]}]"
set XCOps(showhidden) false
xcircuit::updateparams force

.parameter.keylist yview moveto 1
.parameter.vallist yview moveto 1
update
edit key29
set scroll [.parameter.vallist yview]
.parameter.valedit.entry delete 0 end
.parameter.valedit.entry insert 0 new
.parameter.valedit.apply invoke
update
set entry [.parameter.valedit.entry get]
set scrolled [expr {[.parameter.vallist yview] eq $scroll}]
puts "APPLY [expr {[xcircuit::getparam $many key29] eq "new"}] scroll\
	$scrolled entry $entry"
xcircuit::element $many select
xcircuit::updateparams force

edit choice
puts "CHOICES [list [.parameter.parvals get 0 end]] [top]"
xcircuit::deselect
xcircuit::element $one select
xcircuit::updateparams force
puts "OTHER [top] [.parameter.keylist get 0 end]"
xcircuit::deselect
xcircuit::element $many select
xcircuit::updateparams force
edit choice
lassign [.parameter.parvals bbox 1] x y
event generate .parameter.parvals <ButtonRelease-1> -x 5 -y [expr {$y + 3}]
update
puts "CHOSEN [xcircuit::getparam $many choice]"
puts "WRONG [catch {xcircuit::setparam $many choice D} text] $text"
xcircuit::deselect
puts "STALE [catch {xcircuit::changeparamvalue key3 x -forward}]"
puts ALLDONE
xcircuit::quitnocheck
