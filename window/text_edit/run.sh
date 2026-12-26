#!/bin/bash
#
# The text being edited is shown below the drawing.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh

start_display
cd ${WORK}
run_window ${TESTDIR}/text_edit.tcl > run.log
expect_done run.log $?
expect_line run.log "^MODE .*text" "text edit mode is started by the \"e\" key"
expect_line run.log "^MOVED 1$" "the cursor \"|\" moves with every key, also after \"{\""
finish ${status}
