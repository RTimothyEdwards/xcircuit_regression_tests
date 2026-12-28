#!/bin/bash
#
# Pages are linked by their file name.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh
require_xcircuit_version 3.10.52

cd ${WORK}
cp ${TESTDIR}/../lgf/gates.lgf circuit.lgf
run_xcircuit ${TESTDIR}/page_links.tcl > run.log
expect_done run.log $?
expect_line run.log "^LINKS 3$" "three pages are linked"
expect_line run.log "^NAMES 1$" "and have the same name"
expect_line circuit.ps "^%%Pages: 3" "all of them are saved in one file"
expect_line run.log "^OTHER other.ps$" "a different name is another document"
finish ${status}
