# edited

An xschem symbol or subcircuit that was not changed in xcircuit must not be
written again when the schematic is exported, only referred to.  One that
was changed is written.  A file that is replaced is kept, with a `~` in its
name.  XSchem has only right angles, so a part at another angle is turned
to the nearest one, with a warning.
