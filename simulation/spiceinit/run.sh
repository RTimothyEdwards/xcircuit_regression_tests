#!/bin/bash
#
# A new .spiceinit file is used by the next simulation.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh

require_command ${NGSPICE}

cd ${WORK}
run_xcircuit ${TESTDIR}/spiceinit.tcl > run.log
expect_done run.log $?
expect_line run.log "^WITHOUT 0$" "without the file, its variable is not set"
expect_line run.log "^WITH 1$" "after adding the file, the next simulation reads it"
finish ${status}
