#!/bin/bash
#
# Netlists with errors, and files that cannot be read.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh

cd ${WORK}
long=$(printf 'long_directory_name_%.0s' $(seq 8))
mkdir -p ${long}/${long}
cp ${TESTDIR}/bad.spice ${long}/${long}/good_file_with_a_long_path.spice
export LONGNAME=${WORK}/${long}/${long}/good_file_with_a_long_path.spice

run_xcircuit ${TESTDIR}/bad_input.tcl > run.log
expect_done run.log $?
expect_line run.log "invalid resistor card" "resistor without a value is reported"
expect_line run.log "invalid mosfet card" "MOSFET with three words is reported"
expect_line bad.spc "^R2 a b 1k" "good resistor after them is kept"
expect_line bad.spc "^C2 b 0 1p" "good capacitor after them is kept"
expect_line run.log "^EMPTY" "empty netlist does no harm"
expect_line run.log "Spice file not found" "missing file is reported"
expect_line long.spc "^R2 a b 1k" "file with a path of ${#LONGNAME} characters is read"
finish ${status}
