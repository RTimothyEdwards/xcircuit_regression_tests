#!/bin/bash
#
# compare_xschem.sh [-j <n>] [-o <file>] <directory> ... --- Compare the
# netlists of xcircuit and xschem for every xschem schematic (*.sch) in the
# given directories.
#
# This is not one of the regression tests.  It is for running by hand on
# your own schematics before a large change to xcircuit.  It does not write
# anything in those directories.  For each schematic, it makes these three
# netlists and compares the last two with the first:
#
#   original  the schematic, from xschem
#   import    the schematic, from xcircuit
#   export    from xschem again, after xcircuit has read and written it
#
# The results go to <file> (default "compare.txt"), sorted by name, so that
# two runs can be compared with "diff".  Options:
#
#   -j <n>	Number of schematics to do at the same time (default 4)
#
# XCIRCUIT, XSCHEM, and PDK_ROOT are the same as for the tests.

self=$(realpath $0)
: ${XCIRCUIT:=xcircuit}
: ${XSCHEM:=xschem}
: ${PDK_ROOT:=/usr/share/pdk}
export XCIRCUIT XSCHEM PDK_ROOT

# With "-one", do one schematic, and print a line with the result

if [ "$1" = "-one" ]; then
    file=$2
    work=$(mktemp -d ${COMPARE_WORK}/XXXXXX)
    netcmp=$(dirname ${self})/../common/netcmp.py
    name=$(basename "${file}" .sch)
    export HOME=${work} TMPDIR=${work}
    mkdir ${work}/{original,import,export,after}
    ulimit -v 4000000

    # Find the PDK from the names of the devices, for a schematic that has
    # no xschemrc file

    case "${file}$(head -c 200000 "${file}")" in
	*sg13cmos5l*)	export PDK=ihp-sg13cmos5l ;;
	*sg13g2*)	export PDK=ihp-sg13g2 ;;
	*gf180*|*_03v3*|*_06v0*) export PDK=gf180mcuD ;;
	*)		export PDK=sky130A ;;
    esac
    rcfile=""
    dir=$(dirname "${file}")
    for i in 1 2 3 4; do
	for rc in xschemrc xschem/xschemrc; do
	    [ -z "${rcfile}" ] && [ -f "${dir}/${rc}" ] && rcfile=${dir}/${rc}
	done
	dir=$(dirname "${dir}")
    done
    : ${rcfile:=${PDK_ROOT}/${PDK}/libs.tech/xschem/xschemrc}

    cd "$(dirname "${file}")"
    timeout 30 ${XSCHEM} --rcfile "${rcfile}" -n -s -q -x -r -o ${work}/original \
	    "${file}" > /dev/null 2>&1 < /dev/null
    if [ ! -s "${work}/original/${name}.spice" ]; then
	echo "${file} NO_NETLIST"
	rm -rf ${work}
	exit 0
    fi
    cd ${work}/import
    cat > ../run.tcl <<EOF
xcircuit::page import xschem {${file}}
xcircuit::netlist write spice spc
xcircuit::page export xschem {${work}/export/${name}.sch}
xcircuit::quitnocheck
EOF
    timeout 60 ${XCIRCUIT} -nowindow -noconsole < ../run.tcl > ../run.log 2>&1
    cd ${work}/export
    rcfile=$(sed -n "s/^To open it in xschem.*--rcfile //p" ../run.log)
    : ${rcfile:=${PDK_ROOT}/${PDK}/libs.tech/xschem/xschemrc}
    timeout 30 ${XSCHEM} --rcfile "${rcfile}" -n -s -q -x -r -o ${work}/after \
	    "${name}.sch" > /dev/null 2>&1 < /dev/null

    result="${file}"
    details=""
    for kind in import after; do
	if [ ${kind} = import ]; then
	    new=$(ls ${work}/import/*.spc 2> /dev/null | head -n 1)
	else
	    new=${work}/after/${name}.spice
	fi
	if text=$(python3 -B ${netcmp} "${work}/original/${name}.spice" \
		"${new:-none}" 2>&1); then
	    word=same
	else
	    word=DIFFERENT
	    details="${details}
    ${kind/after/export}: $(echo "${text}" | head -n 1 | cut -c1-200)"
	fi
	result="${result} ${kind/after/export}=${word}"
    done
    echo "${result}${details}"
    rm -rf ${work}
    exit 0
fi

jobs=4
output=compare.txt
while getopts "j:o:" opt; do
    case ${opt} in
	j)  jobs=${OPTARG} ;;
	o)  output=${OPTARG} ;;
	*)  echo "Usage: $0 [-j <n>] [-o <file>] <directory> ..."; exit 2 ;;
    esac
done
shift $((OPTIND - 1))
if [ $# -eq 0 ]; then
    echo "Usage: $0 [-j <n>] [-o <file>] <directory> ..."
    exit 2
fi

export COMPARE_WORK=$(mktemp -d)
trap 'rm -rf ${COMPARE_WORK}' EXIT
for dir in "$@"; do
    find "$(realpath "${dir}")" -name "*.sch" -type f -print0
done | sort -zu | xargs -0 -r -P ${jobs} -n 1 bash ${self} -one > ${COMPARE_WORK}/results

# Keep the details with the line that they belong to when sorting

awk '/^ / { line = line "\001" $0; next } { if (line) print line; line = $0 }
	END { if (line) print line }' ${COMPARE_WORK}/results | sort | \
	tr '\001' '\n' > "${output}"

echo "Schematics with a netlist from xschem:  $(grep -c "import=" "${output}")"
echo "  same netlist from xcircuit:           $(grep -c "import=same" "${output}")"
echo "  same netlist after export:            $(grep -c "export=same" "${output}")"
echo "Without a netlist from xschem:          $(grep -c "NO_NETLIST$" "${output}")"
echo "Details are in ${output}"
