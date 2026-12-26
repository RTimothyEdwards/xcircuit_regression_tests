#!/bin/bash
#
# Files from older versions of xcircuit can be read.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh

cd ${WORK}
for file in ${TESTDIR}/*.ps; do
    name=$(basename ${file} .ps)
    cat > ${name}.tcl <<EOF
xcircuit::page load ${file}
puts "PARTS [llength [xcircuit::object parts]]"
xcircuit::netlist write spice spc
xcircuit::page filename ${name}.ps
xcircuit::page save ${name}.ps
puts ALLDONE
xcircuit::quitnocheck
EOF
    mkdir ${name}
    cd ${name}
    run_xcircuit ../${name}.tcl > run.log
    expect_done run.log $?
    expect_line run.log "^PARTS [1-9]" "${name}:  drawing is not empty"
    netlist_drawing ${name}.ps again
    expect_netlist "$(netlist_in .)" "$(netlist_in again)" \
	    "${name}:  same netlist after saving with this version"
    cd ..
done
finish ${status}
