# circuits

Reads each SPICE netlist in this directory, which draws a schematic from
it, and checks that the netlist written from the drawing is the same
circuit.  The drawing is then saved, loaded again, and netlisted again.

A wire routed over the wrong pin, a label put on the wrong net, or a part
lost while placing the devices all change the netlist, so this finds most
errors in placing and routing.  It does not check that the drawing looks
good.

The netlists have the circuits that the placer knows about (current
mirrors, differential pairs, cascodes, cross-coupled pairs, transmission
gates) and some random ones (`random_*`), which make no sense as circuits
but have connections that a designer would not think of.

Drain and source may be exchanged, and parallel devices are combined, since
the import does that on purpose (see `spice_import/parallel`).
