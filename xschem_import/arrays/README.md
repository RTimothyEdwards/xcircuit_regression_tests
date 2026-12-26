# arrays

Reads schematics with arrayed instances (`R1[3:0]`), buses (`a[3:0]`,
`c[1..0]`, `d[4:0:2]`), bundles (`x,y,z`, `3*com`), and bus taps, and
compares the netlist with the one that xschem writes for the same file.
The cases have arrays with more, fewer, and as many wires as there are
instances, and arrays that are connected to each other without a name.
