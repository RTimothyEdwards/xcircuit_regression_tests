# simulation/scope

The oscilloscope for the simulation with Chipmunk, with a sine wave of 1 kHz:

- making a scope, placing it, and adding a trace with the mouse;
- the trigger, which starts each sweep at the same voltage, and whose light is off
  while it waits;
- time bars and level bars, moved with the mouse, and the table of values;
- traces become lines when the scope stops, and are deleted when it starts again;
- saving and loading it.

It is skipped if xcircuit does not find the Tcl package of
[Chipmunk](https://github.com/RTimothyEdwards/Chipmunk).
