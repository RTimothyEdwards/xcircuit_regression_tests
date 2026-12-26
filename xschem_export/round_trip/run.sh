#!/bin/bash
#
# Import an xschem file, export it, and netlist both with xschem.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh

require_command ${XSCHEM}

cd ${WORK}
for file in ${TESTDIR}/../../xschem_import/arrays/{arrays,taps}.sch \
	${TESTDIR}/../../xschem_import/attributes/{code,ignored,schematic}.sch; do
    name=$(basename ${file} .sch)
    mkdir ${name}
    cp $(dirname ${file})/*.sch $(dirname ${file})/*.sym $(dirname ${file})/xschemrc ${name}
    cd ${name}
    run_xschem ${name} before xschemrc
    mkdir out
    cat > run.tcl <<EOF
xcircuit::page load ${name}.sch
xcircuit::page export xschem out/${name}
puts ALLDONE
xcircuit::quitnocheck
EOF
    run_xcircuit run.tcl > run.log
    # xcircuit says which xschemrc file to use
    cd out
    run_xschem ${name} ../after ../xschemrc
    cd ../..
    expect_netlist ${name}/before/${name}.spice ${name}/after/${name}.spice \
	    "${name}:  same netlist from xschem"
    expect_no_line ${name}/run.log "nearest 90|gradient" "${name}:  no warnings"
done
finish ${status}
