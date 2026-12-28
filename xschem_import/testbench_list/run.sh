#!/bin/bash
#
# Symbols that only open another schematic.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh
require_xcircuit_version 3.10.52

cp ${TESTDIR}/*.sch ${TESTDIR}/*.sym ${WORK}
cd ${WORK}
run_xcircuit ${TESTDIR}/testbench_list.tcl > run.log
expect_done run.log $?
expect_line run.log "^PAGES 3$" "both schematics are read"
expect_line run.log "xschem::descend.* / none$" "only the testbench is opened by a click"
expect_line run.log "^OPENED bench$" "it opens the testbench"
expect_line bench.spc "^v1 in 0 1$" "commands of the testbench are in its netlist"
expect_line bench.spc "^\.GLOBAL VSS$" "and its global net"
expect_no_line bench.spc "^\.(subckt|ends)" "it is not a subcircuit"
expect_no_line overview.spc "bench|v1 in|VSS" "it is not in the netlist of the list"
expect_line overview.spc "^[xX].* cell$" "a cell with a global net is a subcircuit"
expect_line overview.spc "^\.GLOBAL VDD$" "its global net"
expect_line run.log "copy.sch, with 0 subcircuits and 0 symbols" "nothing is written again"
finish ${status}
