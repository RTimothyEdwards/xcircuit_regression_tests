#!/bin/bash
#
# common.sh --- Shared setup for xcircuit regression test scripts.
# Source this file from a test's run.sh after setting TESTDIR.
#
# Environment variables (all optional):
#
#   XCIRCUIT        Command used to run xcircuit.  Default "xcircuit".  To
#                   test a build without installing it over an existing
#                   installation, configure it with "./configure
#                   --prefix=<dir>", run "make" and "make install", and use
#                   XCIRCUIT=<dir>/bin/xcircuit.
#   PDK_ROOT        Location of installed open PDKs.  Default /usr/share/pdk.
#   KEEPWORK        If set, do not delete the test's work/ directory on
#                   success.
#   VALGRIND        If set, run xcircuit under valgrind (much slower).  A
#                   test then also fails if valgrind reports any memory
#                   errors;  the reports are kept in the test's work/
#                   directory as valgrind.<pid>.log.  Tests that open a
#                   window are skipped.
#   IGNORE_VERSION  If set, run tests even if xcircuit is older than the
#                   version the test requires (for testing a build before
#                   its version number has been updated).
#   MEMLIMIT        Memory limit for each run of xcircuit, in kilobytes
#                   (ulimit -v).  Default 4000000 (4 GB).  Not applied
#                   under VALGRIND.
#   TIMELIMIT       Time limit for each run of xcircuit, in seconds.
#                   Default 120 (multiplied by 10 under VALGRIND).
#   XSCHEM          Command used to run xschem.  Default "xschem".
#   NGSPICE         Command used to check for ngspice.  Default "ngspice".
#   WM              Window manager for the tests that need one.  Default
#                   "mwm".

: ${XCIRCUIT:=xcircuit}
: ${PDK_ROOT:=/usr/share/pdk}
: ${MEMLIMIT:=4000000}
: ${TIMELIMIT:=120}
: ${XSCHEM:=xschem}
: ${NGSPICE:=ngspice}
: ${WM:=mwm}
export PDK_ROOT

COMMON=$(cd $(dirname ${BASH_SOURCE[0]}) && pwd)
export COMMON TESTDIR

WORK=${TESTDIR}/work
rm -rf ${WORK}
mkdir -p ${WORK}/tmp ${WORK}/home

# XCircuit keeps its crash recovery files (XC*) in TMPDIR and reads
# .xcircuitrc from HOME.  Give each test its own, so that a test neither
# sees nor leaves anything outside of its work directory.

export TMPDIR=${WORK}/tmp
export HOME=${WORK}/home
unset XCIRCUIT_LIB_DIR XCIRCUIT_SRC_DIR PDK

status=0
xvfb_pid=""
wm_pid=""

# Run xcircuit without a window on a Tcl script, with any other arguments
# (such as files to load) following.  All output goes to stdout so that it
# can be saved to a log.  The exit status is xcircuit's, or 124 if the time
# limit was reached.
#
# The commands are read from standard input, like commands typed by a user,
# so an error in one is printed and the next one is run.  A script should
# end with "xcircuit::quitnocheck" (plain "exit" leaves a recovery file).

run_xcircuit() {
    local script=$1
    shift
    if [ -n "${VALGRIND}" ]; then
	# The xcircuit command is a shell script, so follow it into the
	# program it runs, but not into others such as ngspice.
	timeout $((TIMELIMIT * 10)) \
		valgrind --trace-children=yes --num-callers=30 \
		--trace-children-skip='*/ngspice,*/xschem,*/gs,*/magick' \
		--log-file=${WORK}/valgrind.%p.log \
		${XCIRCUIT} -nowindow -noconsole "$@" < "${script}" 2>&1
    else
	( ulimit -v ${MEMLIMIT}
	  timeout ${TIMELIMIT} ${XCIRCUIT} -nowindow -noconsole "$@" \
		< "${script}" 2>&1 )
    fi
}

# Read a drawing back in and write its netlist, using a new xcircuit.
#
#   netlist_drawing <file> <directory>
#
# The file may be of any type that xcircuit reads.  The netlist goes to the
# given directory (which is made if needed), with the name of the top-level
# schematic and the ending ".spc".  The log is run.log in that directory.

netlist_drawing() {
    local file=$(realpath "$1")
    mkdir -p "$2"
    cat > "$2/run.tcl" <<-EOF
	xcircuit::page load ${file}
	cd [file normalize "$2"]
	xcircuit::netlist write spice spc
	puts ALLDONE
	xcircuit::quitnocheck
	EOF
    run_xcircuit "$2/run.tcl" > "$2/run.log"
}

# Print the name of the only netlist (*.spc) in a directory.

netlist_in() {
    ls "$1"/*.spc 2> /dev/null | head -n 1
}

# Skip the test (exit code 77), giving the reason.

skip_test() {
    rm -rf ${WORK}
    echo "SKIP: $(basename ${TESTDIR}) $1"
    exit 77
}

# Start a virtual display for a test that opens a window, and skip the test
# if there is no Xvfb.  The display is closed when the test ends.
#
#   start_display [wm]	With "wm", also run a window manager.
#   start_display batch	For a test that uses run_xcircuit, but runs another
#			program that needs a display.

start_display() {
    if [ -n "${VALGRIND}" ] && [ "$1" != "batch" ]; then
	skip_test "opens a window (not run under valgrind)"
    fi
    require_command Xvfb
    [ "$1" = "wm" ] && require_command ${WM}
    trap stop_display EXIT

    # Xvfb finds a free display number, and writes it when it is ready
    Xvfb -displayfd 3 -screen 0 1280x1024x24 -nolisten tcp \
		3> ${WORK}/display > ${WORK}/xvfb.log 2>&1 &
    xvfb_pid=$!
    for i in $(seq 100); do
	[ -s ${WORK}/display ] && break
	sleep 0.1
    done
    if [ ! -s ${WORK}/display ]; then
	echo "  FAIL:  could not start Xvfb"
	finish 1
    fi
    export DISPLAY=:$(cat ${WORK}/display)
    if [ "$1" = "wm" ]; then
	${WM} > ${WORK}/wm.log 2>&1 &
	wm_pid=$!
	sleep 1
    fi
}

# Close the virtual display.  The window manager goes first:  mwm runs on
# without end if its display goes away, and it ignores the TERM signal.

stop_display() {
    [ -n "${wm_pid}" ] && kill -9 ${wm_pid} 2> /dev/null && wait ${wm_pid} 2> /dev/null
    [ -n "${xvfb_pid}" ] && kill ${xvfb_pid} 2> /dev/null && wait ${xvfb_pid} 2> /dev/null
    wm_pid=""
    xvfb_pid=""
}

# Run xcircuit in a window on the display made by start_display.  The
# arguments are the same as for run_xcircuit.

run_window() {
    local script=$1
    shift
    ( ulimit -v $((MEMLIMIT * 2))
      timeout ${TIMELIMIT} ${XCIRCUIT} -noconsole "$@" < "${script}" 2>&1 )
}

# Netlist the schematic <name>.sch in the current directory with xschem,
# to <outdir>/<name>.spice.  The third argument is an xschemrc file.

run_xschem() {
    mkdir -p $2
    timeout ${TIMELIMIT} ${XSCHEM} ${3:+--rcfile $3} -n -s -q -x -r -o $2 $1.sch \
		< /dev/null > $2/$1.log 2>&1
}

# Skip the test (exit code 77) unless a command is installed.

require_command() {
    if ! command -v $1 > /dev/null 2>&1; then
	skip_test "needs $1 (not found)"
    fi
}

# Skip the test (exit code 77) unless a PDK is installed.  The argument is
# a path inside PDK_ROOT that the test uses.

require_pdk() {
    if [ ! -e ${PDK_ROOT}/$1 ]; then
	skip_test "needs $1 (not found in ${PDK_ROOT})"
    fi
}

# Print the version of xcircuit (e.g., "3.10.49"), or nothing if unknown.

xcircuit_version() {
    ${XCIRCUIT} --version 2> /dev/null < /dev/null |
	    sed -n 's/^XCircuit version \([0-9.]*\) revision \([0-9]*\).*/\1.\2/p'
}

# Skip the test (exit code 77) if xcircuit is older than the given version
# (e.g. "require_xcircuit_version 3.10.50").  Use this in a test that goes
# with a fix to xcircuit, giving the first version that has the fix.

require_xcircuit_version() {
    local have
    have=$(xcircuit_version)
    if [ -z "${have}" ]; then
	echo "  (could not get the xcircuit version;  running the test anyway)"
	return
    fi
    if [ "$(printf '%s\n%s\n' "$1" "${have}" | sort -V | head -n 1)" != "$1" ]; then
	if [ -n "${IGNORE_VERSION}" ]; then
	    echo "  (xcircuit ${have} is older than $1;  running anyway)"
	    return
	fi
	skip_test "needs xcircuit $1 (this is ${have})"
    fi
}

# Skip the test (exit code 77) unless xcircuit finds the Tcl package of
# Chipmunk (https://github.com/RTimothyEdwards/Chipmunk), which simulates a
# schematic while it is drawn.  XCircuit looks for it in its own prefix, in
# /usr/local and /usr, and in the directories in TCLLIBPATH.

require_chipmunk() {
    cat > ${WORK}/chipmunk.tcl <<-EOF
	puts "CHIPMUNK [catch {xcircuit::chip::init}]"
	xcircuit::quitnocheck
	EOF
    if ! run_xcircuit ${WORK}/chipmunk.tcl | grep -a -q "^CHIPMUNK 0"; then
	skip_test "needs the Tcl package of Chipmunk (not found)"
    fi
}

# Checks.  Each prints a line describing the result and sets the variable
# "status" to 1 on failure.  Patterns are extended regular expressions
# (grep -E).
#
#   expect_line <file> <pattern> <description>
#	Fail unless some line of <file> matches <pattern>.
#   expect_no_line <file> <pattern> <description>
#	Fail if any line of <file> matches <pattern>.
#   expect_count <file> <pattern> <count> <description>
#	Fail unless exactly <count> lines of <file> match <pattern>.
#   expect_netlist <reference> <file> <description> [option ...]
#	Fail unless two SPICE netlists are the same circuit.  The options
#	are those of common/netcmp.py.
#   expect_done <log> [exit status]
#	Fail unless a script reached its last line (puts ALLDONE) and
#	xcircuit exited normally.

pass_check() {
    echo "  ok:  $1"
}

fail_check() {
    echo "  FAIL:  $1"
    [ -n "$2" ] && echo "         ($2)"
    status=1
}

expect_line() {
    if grep -a -q -E -- "$2" "$1" 2> /dev/null; then
	pass_check "$3"
    else
	fail_check "$3" "no line matching \"$2\" in $(basename "$1")"
    fi
}

expect_no_line() {
    local found
    if [ ! -f "$1" ]; then
	fail_check "$3" "there is no file $(basename "$1")"
	return
    fi
    found=$(grep -a -m1 -E -- "$2" "$1")
    if [ -z "${found}" ]; then
	pass_check "$3"
    else
	fail_check "$3" "found in $(basename "$1"):  ${found}"
    fi
}

expect_count() {
    local n
    n=$(grep -a -c -E -- "$2" "$1" 2> /dev/null)
    if [ "${n}" = "$3" ]; then
	pass_check "$4"
    else
	fail_check "$4" "${n:-0} lines matching \"$2\" in $(basename "$1"), expected $3"
    fi
}

expect_netlist() {
    local ref=$1 new=$2 text=$3 result
    shift 3
    if result=$(python3 -B ${COMMON}/netcmp.py "$@" "${ref}" "${new}" 2>&1); then
	pass_check "${text}"
    else
	fail_check "${text}" "$(echo "${result}" | head -n 5)"
    fi
}

expect_done() {
    if grep -a -q "^ALLDONE" $1 && [ "${2:-0}" = "0" ]; then
	pass_check "xcircuit ran to the end"
    else
	fail_check "xcircuit ran to the end" \
		"exit status ${2:-0};  last line:  $(tail -n 1 $1 | cut -c1-100)"
    fi
}

# Under VALGRIND, check the valgrind reports in ${WORK}:  print a summary
# of any that found errors.  Returns 1 if any did, 0 otherwise.

check_valgrind() {
    local f bad=0
    [ -z "${VALGRIND}" ] && return 0
    for f in ${WORK}/valgrind.*.log; do
	[ -f "${f}" ] || continue
	if grep -q "ERROR SUMMARY: [1-9]" ${f}; then
	    echo "  valgrind:  $(grep -o 'ERROR SUMMARY: [0-9]* errors' ${f}) in $(basename ${f})"
	    grep -m1 -A4 "^==[0-9]*== [A-Z].*\(Invalid\|uninitialised\|Mismatched\|overlap\|Syscall\)" ${f} |
		    sed 's/^==[0-9]*== /    /'
	    bad=1
	fi
    done
    return ${bad}
}

# Finish a test:  print PASS or FAIL and exit with status 0 or 1.
# Remove the work directory on success unless KEEPWORK is set.

finish() {
    stop_display
    if ! check_valgrind; then
	set -- 1
    fi
    if [ "$1" = "0" ]; then
	echo "PASS: $(basename ${TESTDIR})"
	[ -z "${KEEPWORK}" ] && rm -rf ${WORK}
	exit 0
    else
	echo "FAIL: $(basename ${TESTDIR}) (see ${WORK})"
	exit 1
    fi
}
