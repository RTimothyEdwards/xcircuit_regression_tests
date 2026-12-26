#!/bin/bash
#
# A large circuit is split over several sheets.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh

cd ${WORK}
run_xcircuit ${TESTDIR}/sheets.tcl > run.log
expect_done run.log $?
expect_line run.log "^PAGES [2-9]$" "drawn on more than one page"
expect_line run.log "^SAMECOUNT 1$" "\"next sheet\" visits every page once and comes to an end"
expect_line run.log "^BACK 1$" "\"previous sheet\" returns to the first"
expect_netlist ${TESTDIR}/sheets.spice sheets.spc "same circuit from all sheets" --extra
netlist_drawing sheets.ps again
expect_netlist ${TESTDIR}/sheets.spice again/sheets.spc \
	"same circuit after save and load" --extra
finish ${status}
