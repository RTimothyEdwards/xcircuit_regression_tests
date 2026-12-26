#!/bin/bash
#
# One of each kind of SPICE device card.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh

cd ${WORK}
run_xcircuit ${TESTDIR}/devices.tcl > run.log
expect_done run.log $?
expect_netlist ${TESTDIR}/devices.spice devices.spc \
	"all devices kept, with their nodes and values"
expect_line devices.spc "pulse\(0 1.8 0 1n 1n 5n 10n\)" "source function is kept"
expect_line devices.spc "\{rval\*2\}" "expression is kept"
finish ${status}
