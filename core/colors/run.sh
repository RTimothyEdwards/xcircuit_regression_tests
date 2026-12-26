#!/bin/bash
#
# Colors do not change when a file is loaded and saved.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh
require_xcircuit_version 3.10.50

cd ${WORK}
cp ${TESTDIR}/flag.ps 0.ps
for i in 1 2 3 4; do
    cat > ${i}.tcl <<EOF
xcircuit::page load $((i - 1)).ps
xcircuit::page filename ${i}.ps
xcircuit::page save ${i}.ps
puts ALLDONE
xcircuit::quitnocheck
EOF
    run_xcircuit ${i}.tcl > ${i}.log
    grep -a "scb$" ${i}.ps > ${i}.colors
done
expect_done 4.log $?
expect_line 1.colors "^1.000 1.000 1.000 scb" "white is white"
expect_line 1.colors "^0.98[0-9] 0.07[0-9] 0.25[0-9] scb" "red of the flag is red"
[ -s 1.colors ] && cmp -s 1.colors 4.colors && \
	pass_check "same colors after three more times" || \
	fail_check "same colors after three more times" \
		"$(diff 1.colors 4.colors | grep '^>' | head -n 1)"
finish ${status}
