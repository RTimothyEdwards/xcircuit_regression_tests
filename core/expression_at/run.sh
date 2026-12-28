#!/bin/bash
#
# "@" in an expression without the name of a parameter.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh
require_xcircuit_version 3.10.52

cp ${TESTDIR}/at.lps ${WORK}
cd ${WORK}
run_xcircuit ${TESTDIR}/expression_at.tcl > run.log
expect_done run.log $?
expect_line run.log "^VALUE a @ b @.x. 5$" "only the name of a parameter is replaced"
finish ${status}
