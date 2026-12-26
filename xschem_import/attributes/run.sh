#!/bin/bash
#
# Attributes that change how an instance is netlisted.  See README.md.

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
expect_line ignored/run.log "^ALLDONE" "ignored instances:  xcircuit ran to the end"
expect_no_line ignored/ignored.spc "^[xX]1 " "instance with spice_ignore=true is left out"
expect_line ignored/ignored.spc "^\.subckt blk" "its subcircuit is defined anyway"
expect_line code/code.spc "^ *\.control" "code block is in the netlist"
finish ${status}
