#!/bin/bash
#
# Show signals in an oscilloscope, and measure them.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh
require_xcircuit_version 3.10.52
require_chipmunk

start_display
cd ${WORK}
run_window ${TESTDIR}/scope.tcl > run.log
expect_done run.log $?
expect_line run.log "^NOSCOPE withdrawn$" "traces need a scope"
expect_line run.log "^PLACED 1 1 normal$" "a new scope is placed with the mouse, in the middle"
expect_line run.log "^TRIGGER 5 of 5$" "each sweep starts at the trigger level"
expect_line run.log "^WAITING 0 waiting$" "light is off while the trigger waits"
expect_line run.log "^ADDED half sine$" "click at the left edge adds a trace"
expect_line run.log "^PERIOD 1$" "time bars measure the frequency"
expect_line run.log "^DRAGGED 1$" "a bar is dragged with the mouse"
expect_line run.log "^LEVELS 1$" "level bars measure the amplitude"
expect_line run.log "^FROZEN 1 1$" "traces become lines when the scope stops"
expect_line run.log "^RUNNING 0 1$" "and are deleted when it starts again"
expect_line run.log "^CENTERED 1$" "the bounds of the page include the table"
expect_line run.log "^INTERNAL 0$" "no internal errors"
expect_line run.log "^LOADED 1 1$" "a saved scope has its lines and bars"
if command -v gs > /dev/null 2>&1; then
    gs -q -dBATCH -dNOPAUSE -sDEVICE=nullpage saved.ps > gs.log 2>&1
    expect_no_line gs.log "Error" "saved file is valid PostScript"
fi
finish ${status}
