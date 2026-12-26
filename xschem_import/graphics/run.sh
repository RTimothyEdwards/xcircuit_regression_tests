#!/bin/bash
#
# Colors, fill styles, and curves of xschem drawings.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh

cd ${WORK}
run_xcircuit ${TESTDIR}/graphics.tcl > run.log
expect_done run.log $?
expect_line run.log "^TYPES Arc Label Path Path Polygon Polygon$" "all drawing elements are read"
expect_line graphics.ps "^(1.000|0.996) 0.000 0.000 scb" "line and text of layer 7 are red"
expect_line graphics.ps "^240 .* polygon" "polygon with fill=full is solid"
expect_line graphics.ps "^(16|48|80|112|144|176|208) .* polygon" "box with fill=true has a stipple"
expect_line graphics.ps " spline$|curveto" "bezier polygon is a curve"
finish ${status}
