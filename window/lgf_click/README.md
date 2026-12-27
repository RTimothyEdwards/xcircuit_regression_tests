# window/lgf_click

Reads a Chipmunk (`.lgf`) file, then starts a wire with the left button and
cancels it with the right button.

The wires and boxes read from the file had no value set for their list of
edited points ("cycle"), so xcircuit crashed when it cleared the lists of all
elements at the end of the edit.  Whether it did depended on what was in
memory before, so the test leaves junk there first.
