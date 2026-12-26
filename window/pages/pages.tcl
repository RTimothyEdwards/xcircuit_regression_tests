update
set bad 0
set last {}
for {set i 0} {$i <= [.pagemenu index end]} {incr i} {
    if {[catch {.pagemenu entrycget $i -label} last]} continue
    puts "ENTRY $last"
    if {[string match *newpagebutton* $last]} {incr bad}
}
puts "LABELS $bad"
puts "LAST $last"
puts ALLDONE
xcircuit::quitnocheck
