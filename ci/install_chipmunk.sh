#!/bin/bash
#
# install_chipmunk.sh <prefix> --- Build Chipmunk from source and install it in
# <prefix>, for the tests which simulate a schematic while it is drawn.  Use the
# prefix of xcircuit, which then finds the Tcl package.  Without this, those tests
# are skipped.

if [ $# -ne 1 ]; then
    echo "Usage: $0 <prefix>"
    exit 1
fi
set -e
src=$(mktemp -d)
git clone --quiet --depth 1 https://github.com/RTimothyEdwards/Chipmunk.git ${src}
cd ${src}
# git does not keep the dates of files, so "make" may try to make those of automake
# again.  Set the dates in the right order.
touch aclocal.m4
touch configure Makefile.in
./configure --prefix=$1
make -j$(nproc)
make install
cd /
rm -rf ${src}
