#!/bin/bash
#
# The bounds of a page follow a move.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh
require_xcircuit_version 3.10.52

cd ${WORK}
run_xcircuit ${TESTDIR}/move_bounds.tcl > run.log
expect_done run.log $?
expect_line run.log "^BEFORE 0 0 100 80$" "bounds of a new drawing"
expect_line run.log "^MOVED 0 0 1100 80$" "after a move"
expect_line run.log "^COPIED 0 0 1100 580$" "after a copy"
finish ${status}
