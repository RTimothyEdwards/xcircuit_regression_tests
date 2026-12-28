proc points {element} {llength [xcircuit::polygon $element points]}

set line [xcircuit::polygon make 2 {0 0} {100 0}]
set triangle [xcircuit::polygon make 3 {0 0} {100 0} {50 80}]
xcircuit::object make thing [list $line $triangle]
xcircuit::deselect
set thing [lindex [xcircuit::object parts] 0]
foreach part [xcircuit::object $thing parts] {
    xcircuit::deselect
    if {[points $thing/$part] == 2} {set inner $part}
}
xcircuit::deselect
set square [xcircuit::polygon make 4 {200 0} {300 0} {300 100} {200 100}]
xcircuit::deselect

puts "INNER [points $thing/$inner] points"
puts "OUTER [points $square] points"
xcircuit::element $thing/$inner select
puts "WRONG [catch {xcircuit::element H12345678 select} text] $text"
puts "STILL [points selected] points"
xcircuit::delete $square
xcircuit::deselect
set page [llength [xcircuit::object parts]]
set object [llength [xcircuit::object $thing parts]]
xcircuit::deselect
puts "DELETED page $page object $object"
xcircuit::element $thing/$inner select
xcircuit::push $thing
xcircuit::deselect
puts "PUSHED [llength [xcircuit::object parts]]"
puts ALLDONE
xcircuit::quitnocheck
