#!/bin/bash
#
# install_packages.sh --- Install what is needed to build xcircuit and to
# run the regression tests, on Ubuntu.  Used by the GitHub workflow.
#
#   build xcircuit:  Tcl/Tk, X11, cairo, and zlib
#   run the tests:   Xvfb (virtual display), mwm (window manager), ngspice,
#                    and Ghostscript
#   build xschem:    flex, bison, and more X11 (see install_xschem.sh)

set -e
SUDO=$(command -v sudo || true)
${SUDO} apt-get update
${SUDO} apt-get install -y --no-install-recommends \
	build-essential git m4 procps python3 \
	tcl-dev tk-dev libx11-dev libxt-dev libxpm-dev libcairo2-dev zlib1g-dev \
	xvfb mwm ngspice ghostscript \
	flex bison libx11-xcb-dev libxrender-dev libxcb1-dev libjpeg-dev
