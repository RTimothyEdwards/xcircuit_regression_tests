# attributes

Each schematic is netlisted by both xcircuit and xschem, and the netlists
must be the same:

- `ignored`:  `spice_ignore=true` leaves out an instance, but its
  subcircuit is still defined.
- `ignored_array`:  the same, with an arrayed instance and with `noconn`
  symbols, arrayed and not.  A single `noconn` on an array connects its pins.
- `schematic`:  `schematic=<name>` on an instance or a symbol selects
  another schematic, and `spice_ignore=short`.
- `code`:  text blocks at the top, middle, and end of the netlist, and
  values with quotes, braces, and Tcl expressions.
- `noversion`:  a symbol file without the version line at the top, as in
  some PDK libraries.
