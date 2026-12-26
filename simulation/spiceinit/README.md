# spiceinit

ngspice reads `.spiceinit` only when it starts.  XCircuit used to keep one
ngspice process for all simulations, so a `.spiceinit` file that was added
after a failed simulation had no effect until xcircuit was restarted.
