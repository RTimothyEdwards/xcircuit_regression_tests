#!/bin/bash
#
# Common analog circuits drawn from SPICE netlists.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh

cd ${WORK}
for deck in ${TESTDIR}/*.spice; do
    name=$(basename ${deck} .spice)
    mkdir ${name}
    cat > ${name}.tcl <<EOF
xcircuit::page import spice ${deck}
cd ${name}
xcircuit::netlist write spice spc
xcircuit::page filename ${name}
xcircuit::page save ${name}
puts ALLDONE
xcircuit::quitnocheck
EOF
    run_xcircuit ${name}.tcl > ${name}.log
    [ $? -eq 0 ] && grep -q "^ALLDONE" ${name}.log || \
	    fail_check "${name}:  xcircuit ran to the end"
    expect_netlist ${deck} "$(netlist_in ${name})" "${name}:  same circuit" \
	    --swap --parallel

    # The same again after reading back the saved drawing
    netlist_drawing ${name}/${name}.ps ${name}/again
    expect_netlist "$(netlist_in ${name})" "$(netlist_in ${name}/again)" \
	    "${name}:  same after save and load"
done
finish ${status}
