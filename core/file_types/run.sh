#!/bin/bash
#
# The type of a file on the command line is recognized.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh

cd ${WORK}
printf 'puts "PARTS [llength [xcircuit::object parts]] LABEL [xcircuit::page label]"\nputs ALLDONE\nxcircuit::quitnocheck\n' > show.tcl
deck=${TESTDIR}/../../spice_import/hierarchy/hierarchy.spice
for ending in spice spc sp cir ckt cdl; do
    cp ${deck} deck.${ending}
    run_xcircuit show.tcl deck.${ending} > ${ending}.log
    expect_line ${ending}.log "^PARTS [1-9]" "SPICE netlist \".${ending}\""
done
cp ${deck} netlist_without_ending
run_xcircuit show.tcl netlist_without_ending > none.log
expect_line none.log "^PARTS [1-9]" "SPICE netlist recognized from its contents"

cp ${TESTDIR}/../../xschem_import/graphics/graphics.sch .
cp graphics.sch other.txt
run_xcircuit show.tcl graphics.sch > sch.log
expect_line sch.log "^PARTS 6 LABEL graphics" "xschem schematic \".sch\""
run_xcircuit show.tcl other.txt > txt.log
expect_line txt.log "^PARTS 6 " "xschem schematic recognized from its contents"

cp ${TESTDIR}/../old_files/v2.ps drawing.ps
run_xcircuit show.tcl drawing.ps > ps.log
expect_line ps.log "^PARTS [1-9]" "xcircuit file \".ps\""
run_xcircuit show.tcl drawing > ps2.log
expect_line ps2.log "^PARTS [1-9]" "xcircuit file without writing the \".ps\""
finish ${status}
