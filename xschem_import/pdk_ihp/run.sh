#!/bin/bash
#
# PDK symbols in xschem files (ihp-sg13g2).  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh

PDK=ihp-sg13g2
export PDK
require_command ${XSCHEM}
require_pdk ${PDK}/libs.tech/xschem/xschemrc

cp ${TESTDIR}/devices.sch ${WORK}
cd ${WORK}
run_xschem devices reference ${PDK_ROOT}/${PDK}/libs.tech/xschem/xschemrc
netlist_drawing devices.sch import
expect_netlist reference/devices.spice import/devices.spc "same netlist as xschem"
finish ${status}
