#!/bin/bash
#
# Run ngspice from xcircuit and ask for values.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh

require_command ${NGSPICE}
require_command ${XSCHEM}

cp ${TESTDIR}/*.sch ${TESTDIR}/*.sym ${WORK}
# Without a display, ngspice (at least versions 44 and 45) crashes when it
# is run with pipes, although it does not open any window here

start_display batch
cd ${WORK}
run_xcircuit ${TESTDIR}/values.tcl > run.log
expect_done run.log $?
expect_line run.log "^VOUT 7\.407[0-9]*e-02$" "voltage of a net at the top level"
expect_line run.log "^CURRENT 7\.407[0-9]*e-05$" "current through a resistor"
expect_line run.log "^X1 1\.185[0-9]*e\+00$" "net inside of x1"
expect_line run.log "^X2 2\.962[0-9]*e-01$" "the same net inside of x2"
expect_line run.log "^SECOND 7\.407[0-9]*e-02$" "second simulation gives the same"
expect_line run.log "^SUBCIRCUIT 1 Go to the top level" "simulating from inside a subcircuit is refused"
expect_line run.log "^PROCESSES 0$" "ngspice is stopped at the end"
finish ${status}
