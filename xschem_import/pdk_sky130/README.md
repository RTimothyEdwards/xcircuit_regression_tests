# pdk_sky130

Reads a schematic with devices of the sky130A PDK, using the symbols for xschem
that are installed with the PDK, and compares the netlist with xschem's.

The width of one transistor is an expression, `'wp*2'`.  The symbol divides
by it to get `nrd`, so it needs parentheses there:  `0.29 / (wp*2)`.
