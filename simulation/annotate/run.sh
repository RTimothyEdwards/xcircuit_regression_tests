#!/bin/bash
#
# Values of a simulation are shown in the schematic.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh

require_command ${NGSPICE}
require_command ${XSCHEM}
start_display

cp ${TESTDIR}/../values/*.sch ${TESTDIR}/../values/*.sym ${WORK}
cd ${WORK}
run_window ${TESTDIR}/annotate.tcl > run.log
expect_done run.log $?
expect_line run.log "^WINDOW 1$" "ngspice window is open"
expect_line run.log "^OUTPUT 1$" "and shows the output of ngspice"
expect_line run.log "^GUI 1 " "xcircuit did not stop responding"
expect_no_line before.ps "\(74\.07m\)" "no values before the simulation"
expect_line after.ps "\(2\)|\{2\}" "input voltage is in the drawing"
expect_line after.ps "74\.07m" "output voltage is in the drawing"
expect_no_line cleared.ps "74\.07m" "values are gone after clearing them"
finish ${status}
