#!/bin/bash
#
# A click operates a component.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh
require_xcircuit_version 3.10.52

start_display
cd ${WORK}
run_window ${TESTDIR}/action_mode.tcl > run.log
expect_done run.log $?
expect_line run.log "^SWITCH 0 1 0$" "each click changes a switch"
expect_line run.log "^WINDOW normal state$" "component without action shows its parameters"
expect_line run.log "^KEPT 1$" "it stays selected during other actions"
expect_line run.log "^INSIDE 1 outside \{\}$" "action of a part inside of an object"
expect_line run.log "^INSIDE 1 outside \{[34][0-9] [34][0-9]\}$" "action where the object has no part"
expect_line run.log "^NOTHING wires 0 mode normal$" "click on an empty place does nothing"
finish ${status}
