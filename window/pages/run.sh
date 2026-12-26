#!/bin/bash
#
# Names and views of the pages of a long drawing.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh

start_display
cd ${WORK}
run_window ${TESTDIR}/write.tcl > write.log
expect_done write.log $?
run_window ${TESTDIR}/pages.tcl many.ps > run.log
expect_done run.log $?
expect_line run.log "^LABELS 0$" "every page in the menu has a proper name"
expect_line run.log "^LAST Page 13$" "the empty page at the end is \"Page 13\""
finish ${status}
