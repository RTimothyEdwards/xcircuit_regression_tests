#!/bin/bash
#
# Edit values in the parameter window.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh
require_xcircuit_version 3.10.52

start_display
cd ${WORK}
run_window ${TESTDIR}/param_window.tcl > run.log
expect_done run.log $?
expect_line run.log "^HIDDEN 0 1$" "hidden parameter is only shown with the option"
expect_line run.log "^APPLY 1 scroll 1 entry new$" "a new value does not scroll the list"
expect_line run.log "^CHOICES {A B C} .parameter.parvals$" "choices are shown"
expect_line run.log "^OTHER .parameter.vallist one$" "and are gone when another element is selected"
expect_line run.log "^CHOSEN B$" "one of them can be chosen"
expect_line run.log "^WRONG 1 .*must be one of: A, B, C$" "any other value is refused"
expect_line run.log "^STALE 0$" "no error for a parameter of an old selection"
finish ${status}
