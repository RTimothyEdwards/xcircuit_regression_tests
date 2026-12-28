#!/bin/bash
#
# All library pages can be shown.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh
require_xcircuit_version 3.10.52

start_display
cd ${WORK}
cp ${TESTDIR}/../../core/lgf/gates.lgf .
run_window ${TESTDIR}/libraries.tcl > run.log
expect_done run.log $?
expect_line run.log "^PAGES [4-9]" "several library pages were shown"
expect_line run.log "^DIRECTORY Library Directory$" "directory of libraries was shown"
finish ${status}
