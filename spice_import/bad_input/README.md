# bad_input

Device cards that are missing words must be reported and left out without
losing the cards after them.  A netlist with no devices, and a file that
does not exist, must not stop xcircuit.  File names longer than 250
characters used to be cut off, and gave "Spice file not found".
