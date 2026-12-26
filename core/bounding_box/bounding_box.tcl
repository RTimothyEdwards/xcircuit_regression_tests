xcircuit::page import spice $env(TESTDIR)/../../spice_import/hierarchy/hierarchy.spice
xcircuit::page 2 goto
xcircuit::page 2 encapsulation eps
foreach {name command} {
    portrait {}
    landscape {xcircuit::page 2 orientation 90}
    margins {xcircuit::page 2 orientation 0; xcircuit::page 2 margins 0.25}
} {
    eval $command
    xcircuit::page 2 filename $name
    xcircuit::page 2 saveonly $name
}

# A drawing without any pins or labels

xcircuit::page 5 goto -force
xcircuit::page filename no_pins
xcircuit::page encapsulation eps
xcircuit::polygon make 4 {0 0} {400 0} {400 700} {0 700}
xcircuit::page saveonly no_pins
puts ALLDONE
xcircuit::quitnocheck
