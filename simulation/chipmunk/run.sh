#!/bin/bash
#
# Simulate a schematic while it is changed.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh
require_xcircuit_version 3.10.52
require_chipmunk

start_display
cd ${WORK}
run_window ${TESTDIR}/chipmunk.tcl > run.log
expect_done run.log $?
expect_line run.log "^EMPTY 1 There is no circuit" "an empty page is refused"
expect_line run.log "^DIVIDER 1$" "voltage of a divider"
expect_line run.log "^VALUE 1$" "a new value is used at once"
expect_line run.log "^UNDO 1$" "a deleted wire is simulated again after undo"
expect_line run.log "^GATES 0 1 0$" "logic gates follow a switch"
expect_line run.log "^MIXED 1 1$" "analog and digital parts in one circuit"
expect_line run.log "^SAVED Sine 1$" "values and switches are saved with the drawing"
expect_line run.log "^STOPPED 1$" "the simulation stops"
finish ${status}
