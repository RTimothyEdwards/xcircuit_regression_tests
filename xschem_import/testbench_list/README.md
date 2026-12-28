# testbench_list

A symbol without pins which only opens another schematic, as in the lists of
testbenches of the PDKs.  That schematic is not a subcircuit:  it has its own
commands for the simulator and its own global nets, and a click on the symbol in
Action mode opens it.  A symbol without pins whose schematic uses a global net
and has no commands is a real subcircuit.  Writing the list as an xschem file
does not write the other schematics again.
