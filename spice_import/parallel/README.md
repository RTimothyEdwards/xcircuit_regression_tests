# parallel

Devices with the same type, values, and nodes are drawn once, with the
number of devices as `m`.  This includes MOSFETs that have drain and source
exchanged, as in many netlists extracted from layout, and devices that
already have an `m`.  The first name is kept.  Devices that differ in a
value or a node must stay separate.
