#!/bin/bash
#
# install_xschem.sh <prefix> --- Build xschem from source and install it in
# <prefix>.  The version is fixed, so that the results depend on the version
# of xcircuit and not on that of xschem.  This is a commit from March 2025.
# Releases up to 3.4.6 cannot evaluate "expr(...)", which is in the symbols
# of the current PDKs.

VERSION=33050d406ae3a4e38f56876f63804151f67b2b85

if [ $# -ne 1 ]; then
    echo "Usage: $0 <prefix>"
    exit 1
fi
set -e
src=$(mktemp -d)
cd ${src}
git init --quiet
git fetch --quiet --depth 1 https://github.com/StefanSchippers/xschem.git ${VERSION}
git checkout --quiet FETCH_HEAD
./configure --prefix=$1
make
make install
rm -rf ${src}
