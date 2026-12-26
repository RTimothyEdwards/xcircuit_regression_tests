#!/bin/bash
#
# Drawings with xcircuit's own symbols can be exported.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh
require_xcircuit_version 3.10.50

require_command ${XSCHEM}

cd ${WORK}
for deck in ${TESTDIR}/../../spice_import/circuits/{inv,latch,ota,tgate}.spice \
	${TESTDIR}/../../spice_import/devices/devices.spice; do
    name=$(basename ${deck} .spice)
    mkdir ${name}
    cp ${TESTDIR}/xschemrc ${name}
    cd ${name}
    cat > run.tcl <<EOF
xcircuit::page import spice ${deck}
xcircuit::page label ${name}
xcircuit::netlist write spice spc
xcircuit::page export xschem ${name}
puts ALLDONE
xcircuit::quitnocheck
EOF
    run_xcircuit run.tcl > run.log
    run_xschem ${name} after xschemrc
    # xschem comments out the ".subckt" line of a top-level schematic
    grep -q "^\.subckt ${name} " ${name}.spc && \
	    sed -i "s/^\*\*\.\(subckt\|ends\)/.\1/" after/${name}.spice
    cd ..
    expect_netlist ${name}/${name}.spc ${name}/after/${name}.spice \
	    "${name}:  same netlist from xcircuit and xschem"
done
finish ${status}
