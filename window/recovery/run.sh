#!/bin/bash
#
# Files left by a crash are offered for recovery at startup.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh

start_display
cd ${WORK}
# (The shell reports "Terminated", since the script ends xcircuit by a signal)
run_window ${TESTDIR}/crash.tcl > crash.log 2> /dev/null
[ -n "$(ls ${TMPDIR})" ] && pass_check "a crash leaves a recovery file" || \
	fail_check "a crash leaves a recovery file"
run_window ${TESTDIR}/recover.tcl > recover.log
expect_done recover.log $?
expect_line recover.log "^ASKED 1$" "the next start asks what to do with it"
expect_line recover.log "^PARTS [1-9]" "the drawing is recovered"
finish ${status}
