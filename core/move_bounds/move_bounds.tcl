xcircuit::polygon make 2 {0 0} {100 0}
set line [xcircuit::polygon make 2 {0 80} {100 80}]
xcircuit::deselect
puts "BEFORE [xcircuit::object bbox]"
xcircuit::move $line relative {1000 0}
xcircuit::deselect
puts "MOVED [xcircuit::object bbox]"
xcircuit::copy $line relative {0 500}
xcircuit::deselect
puts "COPIED [xcircuit::object bbox]"
puts ALLDONE
xcircuit::quitnocheck
