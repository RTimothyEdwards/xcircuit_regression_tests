#!/bin/bash
#
# Page Down and Page Up follow a net from sheet to sheet.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh

start_display
cd ${WORK}
run_xcircuit ${TESTDIR}/labels.tcl > labels.log
expect_done labels.log $?
run_window ${TESTDIR}/page_keys.tcl > run.log
expect_done run.log $?
expect_line run.log "^TRACED [1-9][0-9]* BAD 0$" "each net is found on every sheet that has it"
expect_line run.log "^PLAIN 2 1$" "with nothing selected, the keys turn the page"
expect_line run.log "^SHEETS 2 1$" "with Control, they go to the next and previous sheet"
finish ${status}
