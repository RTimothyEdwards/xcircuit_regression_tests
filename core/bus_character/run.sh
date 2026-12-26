#!/bin/bash
#
# The notation for buses is saved in the file.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh

cd ${WORK}
run_xcircuit ${TESTDIR}/bus_character.tcl > run.log
expect_done run.log $?
netlist_drawing bus.ps again
expect_count again/bus.spc "^R1" 4 "array [3:0] is four resistors after reloading"
expect_line again/bus.spc "^R1.2. a\[2\] com " "with one wire of the bus each"
expect_netlist bus.spc again/bus.spc "same netlist after reloading"
finish ${status}
