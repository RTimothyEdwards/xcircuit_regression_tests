#!/bin/bash
#
# Saved drawings have the version number of xcircuit.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh
require_xcircuit_version 3.10.50

cd ${WORK}
cat > version.tcl <<EOF
xcircuit::polygon make 2 {0 0} {100 100}
xcircuit::page filename drawing.ps
xcircuit::page save drawing.ps
xcircuit::page load drawing.ps
puts ALLDONE
xcircuit::quitnocheck
EOF
run_xcircuit version.tcl > run.log
expect_done run.log $?

# The version is <major>.<minor>, without the revision

version=$(xcircuit_version)
version=${version%.*}
expect_line drawing.ps "^%%Creator: XCircuit v${version} rev" "creator is version ${version}"
expect_line drawing.ps "^%  Version: ${version}$" "file is version ${version}"
expect_line drawing.ps "^%%BeginResource: procset XCIRCproc ${version} " "so are its PostScript routines"
expect_no_line drawing.ps "PROG_VERSION" "no marker for the version is left"
expect_no_line run.log "WARNING: file .* is version" "no warning when the file is loaded"
finish ${status}
