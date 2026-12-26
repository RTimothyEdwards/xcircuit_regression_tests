#!/bin/bash
#
# PDK symbols in xschem files (sky130A).  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh
require_xcircuit_version 3.10.50

PDK=sky130A
export PDK
require_command ${XSCHEM}
require_pdk ${PDK}/libs.tech/xschem/xschemrc

cp ${TESTDIR}/devices.sch ${WORK}
cd ${WORK}
run_xschem devices reference ${PDK_ROOT}/${PDK}/libs.tech/xschem/xschemrc
netlist_drawing devices.sch import
expect_netlist reference/devices.spice import/devices.spc "same netlist as xschem"
finish ${status}
