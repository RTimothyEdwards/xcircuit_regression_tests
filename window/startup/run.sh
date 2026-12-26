#!/bin/bash
#
# XCircuit starts and quits properly in a window.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh

# With and without a window manager, since the order of the events of a new
# window depends on it.  Each start also resizes the window.

start_display
cd ${WORK}
runs() {
    local i good=0
    for i in $(seq $2); do
	run_window ${TESTDIR}/startup.tcl > $1_${i}.log
	[ $? -eq 0 ] && grep -q "^ALLDONE" $1_${i}.log && good=$((good + 1))
    done
    [ ${good} -eq $2 ] && pass_check "$1:  $2 of $2 starts" || \
	    fail_check "$1:  $2 of $2 starts" "only ${good}"
}
runs "no_window_manager" 5
if command -v ${WM} > /dev/null; then
    ${WM} > wm.log 2>&1 &
    wm_pid=$!
    sleep 1
    runs "window_manager" 5
else
    echo "  (${WM} not found;  not tested with a window manager)"
fi
[ -z "$(ls ${TMPDIR})" ] && pass_check "no recovery files are left" || \
	fail_check "no recovery files are left" "$(ls ${TMPDIR} | head -n 1)"
finish ${status}
