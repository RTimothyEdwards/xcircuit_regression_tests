#!/bin/bash
#
# Graphs and launchers of xschem drawings.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh
require_xcircuit_version 3.10.52

start_display
cp ${TESTDIR}/*.sch ${TESTDIR}/*.sym ${TESTDIR}/*.raw ${WORK}
cd ${WORK}
run_window ${TESTDIR}/graphs.tcl > run.log
expect_done run.log $?
expect_line run.log "^GRAPHS 3$" "all graphs are read"
expect_line run.log "^EMPTY 0 1 0$" "only the graph with \"autoload\" has data"
expect_line run.log "^LOADED 2 2 6$" "a click on the launcher loads the raw file"
expect_line run.log "^VALUE 2.5 1.25$" "values of a node and an expression"
expect_line run.log "^GAIN -3.01 -45.0$" "magnitude and phase on a logarithmic axis"
expect_line run.log "^BUS 0 1 2 3 0 1 2 3 0 1$" "values of a bus"
expect_line run.log "^RANGE changed$" "a new setting draws the graph again"
expect_line run.log "^ROWS Time 333.3ns 666.7ns$" "table of the time bars"
expect_line run.log "^SLOPE 5e.06$" "variable that was added by a launcher"
expect_line run.log "^UNLOADED 0 2$" "a second click removes the results"
expect_line run.log "^SAVED 3 1$" "curves are saved with the drawing"
expect_line out.sch "^B 2 0 0 800 400 .flags=graph,unlocked" "graph in the xschem file"
expect_line out.sch "gain;out db20\(\)" "its expression"
expect_line out.sch "xlabmag=1.0" "attribute that xcircuit does not use"
expect_line out.sch "raw_read .netlist_dir" "command of the launcher"
finish ${status}
