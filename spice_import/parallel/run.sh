#!/bin/bash
#
# Parallel devices are combined on import.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh

cd ${WORK}
run_xcircuit ${TESTDIR}/parallel.tcl > run.log
expect_done run.log $?
expect_netlist ${TESTDIR}/parallel.spice parallel.spc \
	"same circuit after combining parallel devices" --swap --parallel
expect_line parallel.spc "^M1 .* [mM]=3" "M1, M2, and M3 (drain and source exchanged) are one device, m=3"
expect_no_line parallel.spc "^M[23] " "M2 and M3 are gone"
expect_line parallel.spc "^M4 .* [mM]=5" "m=2 and m=3 add up to m=5"
expect_line parallel.spc "^M6 " "M6 (different width) is separate"
expect_line parallel.spc "^M7 " "M7 (different gate) is separate"
expect_line parallel.spc "^Q1 .* m=2" "parallel bipolar transistors are combined"
finish ${status}
