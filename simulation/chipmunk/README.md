# simulation/chipmunk

Simulates a schematic with the simulators of Chipmunk while it is changed.  The
circuits are made by the test:  a voltage divider, some digital gates, and a
switch whose signal goes through `DTOA` and `ATOD`.

It needs the Tcl package of
[Chipmunk](https://github.com/RTimothyEdwards/Chipmunk), and is skipped if xcircuit
does not find it.
