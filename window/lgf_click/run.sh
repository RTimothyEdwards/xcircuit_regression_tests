#!/bin/bash
#
# A wire can be started and cancelled in a drawing read from a Chipmunk
# file.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh
require_xcircuit_version 3.10.51

start_display
cd ${WORK}
cp ${TESTDIR}/wires.lgf .

run_window ${TESTDIR}/lgf_click.tcl > run.log
expect_done run.log $?
expect_line run.log "^MODE 1 wire" "left button starts a wire"
expect_line run.log "^MODE 3 normal" "right button cancels it"
finish ${status}
