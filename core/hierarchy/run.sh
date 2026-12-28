#!/bin/bash
#
# Nets below the top level, and include files.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh
require_xcircuit_version 3.10.52

cp ${TESTDIR}/*.sch ${TESTDIR}/*.sym ${WORK}
cd ${WORK}
echo "* included" > part.inc
run_xcircuit ${TESTDIR}/hierarchy.tcl > run.log
expect_done run.log $?
expect_line run.log "^NAME [xX]1/A / ::h_mid\(1\)/A$" "net one level down"
expect_line run.log "^NAME [xX]1/[xX]2/A / ::h_mid\(1\)/::h_leaf\(2\)/A$" "net two levels down"
expect_line h_top.spc "^\* included$" "include file with a variable in its name"
finish ${status}
