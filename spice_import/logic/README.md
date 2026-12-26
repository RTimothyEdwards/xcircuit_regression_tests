# logic

Reads netlists of standard cells after loading the `ihp-sg13cmos5l`
libraries that come with xcircuit.  These are drawn by the placer for
digital circuits, which puts the cells in order of signal flow.  `mixed`
has analog parts as well.  Each must give the same circuit when netlisted.
