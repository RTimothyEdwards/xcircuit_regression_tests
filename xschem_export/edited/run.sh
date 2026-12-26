#!/bin/bash
#
# What is written depends on what was changed.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh

require_command ${XSCHEM}

cp ${TESTDIR}/../../xschem_import/attributes/{blk.sch,blk.sym,xschemrc} ${WORK}
cp ${TESTDIR}/top.sch ${WORK}
cd ${WORK}
cp blk.sch blk.sch.orig
cp blk.sym blk.sym.orig

# Nothing changed:  only the schematic itself is written

run_xcircuit ${TESTDIR}/unchanged.tcl > unchanged.log
expect_done unchanged.log $?
expect_line top.sch "^C .blk.sym." "original symbol is used"
cmp -s blk.sch blk.sch.orig && cmp -s blk.sym blk.sym.orig && \
	[ ! -e blk.sch~ ] && [ ! -e blk.sym~ ] && [ ! -e blk~.sch ] && \
	pass_check "files of the unchanged subcircuit are not written" || \
	fail_check "files of the unchanged subcircuit are not written"
ls *~* > /dev/null 2>&1 && pass_check "previous schematic is kept with a \"~\"" || \
	fail_check "previous schematic is kept with a \"~\""

# One value of the subcircuit changed

cp ${TESTDIR}/top.sch top.sch
run_xcircuit ${TESTDIR}/changed.tcl > changed.log
expect_done changed.log $?
expect_line blk.sch "7k" "changed subcircuit is written"
run_xschem top after xschemrc
expect_line after/top.spice "^R2 .* 7k" "xschem reads the change"

# Turned by 30 degrees

cp ${TESTDIR}/top.sch top.sch
run_xcircuit ${TESTDIR}/angle.tcl > angle.log
expect_line angle.log "Warning:.*nearest 90 degrees" "odd angle gives a warning"
finish ${status}
