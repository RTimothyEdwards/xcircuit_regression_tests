#!/bin/bash
#
# Digital circuits drawn with a standard cell library.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh

# The library is part of xcircuit, so this does not need a PDK

cd ${WORK}
for deck in ${TESTDIR}/*.spice; do
    name=$(basename ${deck} .spice)
    cat > ${name}.tcl <<EOF
source [file join \$XCIRCUIT_LIB_DIR ihp-sg13cmos5l ihp-sg13cmos5l.xcircuitrc]
xcircuit::page import spice ${deck}
xcircuit::page filename ${name}
puts "PAGES [llength [xcircuit::page list]]"
xcircuit::netlist write spice spc
puts ALLDONE
xcircuit::quitnocheck
EOF
    run_xcircuit ${name}.tcl > ${name}.log
    [ $? -eq 0 ] && grep -q "^ALLDONE" ${name}.log || \
	    fail_check "${name}:  xcircuit ran to the end"
    expect_netlist ${deck} ${name}.spc "${name}:  same circuit" --extra
done
finish ${status}
