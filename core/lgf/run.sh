#!/bin/bash
#
# Files from the Chipmunk tools can be read.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh
require_xcircuit_version 3.10.51

cd ${WORK}
for first in no yes; do
    mkdir ${first}
    cd ${first}
    cp ${TESTDIR}/gates.lgf .
    [ ${first} = yes ] && echo "xcircuit::library load lgf.lps" > run.tcl
    cat >> run.tcl <<EOT
xcircuit::page load gates.lgf
xcircuit::page filename out.ps
xcircuit::page save out.ps
puts ALLDONE
xcircuit::quitnocheck
EOT
    run_xcircuit run.tcl > run.log
    expect_done run.log $?

    # Scale (negative for a flip) and clockwise rotation, in the order of
    # the file's orientations 0 to 7
    grep -a "lgf::OR$" out.ps | awk '{printf "%d %d\n", $1, $2}' > orient.txt
    cat > expected.txt <<EOT
1 0
1 270
1 180
1 90
-1 0
-1 270
-1 180
-1 90
EOT
    if diff expected.txt orient.txt; then
	pass_check "library loaded first: ${first}:  all orientations"
    else
	fail_check "library loaded first: ${first}:  all orientations" "see above"
    fi
    expect_line out.ps "lgf::TO$" "library loaded first: ${first}:  symbol for a net name"
    expect_line out.ps "(SAR_in)" "library loaded first: ${first}:  net name"
    expect_line out.ps "lgf::INV$" "library loaded first: ${first}:  gate after an unknown one"
    expect_line run.log "No library object NOSUCH" "library loaded first: ${first}:  unknown gate reported"
    expect_no_line run.log "Don't understand" "library loaded first: ${first}:  every line understood"
    cd ..
done
finish ${status}
