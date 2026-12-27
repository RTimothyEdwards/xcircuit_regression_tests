# core/lgf

Reads a file in the format of the Chipmunk tools "analog" and "diglog"
(`.lgf`), with and without loading the symbol library `lgf.lps` first.

Library objects have had a technology prefix (`lgf::OR`) for a long time,
but the gate names in the file do not, so no symbol was found and all of them
were missing from the drawing.  The rotations were also written the way
xcircuit 2.3 and earlier stored them.

The test checks the scale and rotation of a gate in each of the eight
orientations.  The expected values were found from real drawings, as those
which put the symbol's pins on the ends of the wires.
