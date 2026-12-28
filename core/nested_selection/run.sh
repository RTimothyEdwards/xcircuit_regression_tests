#!/bin/bash
#
# Selections inside of an object.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh
require_xcircuit_version 3.10.52

cd ${WORK}
run_xcircuit ${TESTDIR}/nested_selection.tcl > run.log
expect_done run.log $?
expect_line run.log "^INNER 2 points$" "a part inside of an object is found by its path"
expect_line run.log "^OUTER 4 points$" "then the handle of another element is that element"
expect_line run.log "^WRONG 1 No such element" "a wrong handle is an error"
expect_line run.log "^STILL 2 points$" "and does not change the selection"
expect_line run.log "^DELETED page 1 object 2$" "only the given element is deleted"
expect_line run.log "^PUSHED 2$" "descend into the given object"
finish ${status}
