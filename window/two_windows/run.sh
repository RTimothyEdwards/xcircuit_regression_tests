#!/bin/bash
#
# A second drawing window can be opened and closed.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh

start_display
cd ${WORK}
run_window ${TESTDIR}/two_windows.tcl > run.log
expect_done run.log $?
expect_line run.log "^OPEN 2$" "second window is open"
expect_line run.log "^CLOSED 1$" "one is left after closing the first"
expect_line run.log "^PARTS [1-9]" "the other one still works"
finish ${status}
