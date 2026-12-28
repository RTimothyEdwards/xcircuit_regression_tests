xcircuit::library load at.lps
set inst [xcircuit::instance make thing {0 0}]
xcircuit::deselect
puts "VALUE [lindex [xcircuit::parameter $inst get e -forward] 0]"
puts ALLDONE
xcircuit::quitnocheck
