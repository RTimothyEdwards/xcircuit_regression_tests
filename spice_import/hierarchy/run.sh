#!/bin/bash
#
# Subcircuits become symbols with their own pages.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh

cd ${WORK}
run_xcircuit ${TESTDIR}/hierarchy.tcl > run.log
expect_done run.log $?
expect_line run.log "^PAGES .*inv" "subcircuit \"inv\" has a page"
expect_line run.log "^PAGES .*buf" "subcircuit \"buf\" has a page"
expect_netlist ${TESTDIR}/hierarchy.spice top.spc "same circuits" --swap
netlist_drawing top.ps again
expect_netlist top.spc again/top.spc "same after save and load"
finish ${status}
