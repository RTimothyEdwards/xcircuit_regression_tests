#!/bin/bash
#
# Instance arrays, buses, and bundles in xschem files.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh

require_command ${XSCHEM}

cp ${TESTDIR}/*.sch ${TESTDIR}/*.sym ${TESTDIR}/xschemrc ${WORK} 2> /dev/null
cd ${WORK}
for file in *.sch; do
    name=${file%.sch}
    [ -f ${TESTDIR}/${name}.sym ] && continue
    run_xschem ${name} reference xschemrc
    netlist_drawing ${file} ${name}
    expect_netlist reference/${name}.spice ${name}/${name}.spc "${name}:  same netlist as xschem"
done
finish ${status}
