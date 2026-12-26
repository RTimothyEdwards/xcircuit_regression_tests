#!/bin/bash
#
# The bounding box of an EPS file fits the drawing.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh

require_command gs

cd ${WORK}
run_xcircuit ${TESTDIR}/bounding_box.tcl > run.log
expect_done run.log $?

# Compare the header with what is really drawn.  XCircuit leaves a margin
# of 4 points, because the size of text is not known exactly.

for name in portrait landscape margins no_pins; do
    header=$(grep -a -m1 "^%%BoundingBox:" ${name}.ps)
    ink=$(gs -q -dNOPAUSE -dBATCH -dFIXEDMEDIA -dDEVICEWIDTHPOINTS=3000 \
	    -dDEVICEHEIGHTPOINTS=3000 -sDEVICE=bbox ${name}.ps 2>&1 | \
	    grep "^%%BoundingBox:")
    if echo "${header} ${ink}" | awk '{
	    for (i = 0; i < 4; i++) {
		d = $(i + 2) - $(i + 7)
		if (i < 2) d = -d
		if (NF != 10 || d < -1 || d > 30) exit 1
	    } }'; then
	pass_check "${name}:  box is around the drawing"
    else
	fail_check "${name}:  box is around the drawing" "header ${header}, drawing ${ink}"
    fi
done
finish ${status}
