#!/bin/bash
#
# Images are read, saved, and loaded again.  See README.md.

TESTDIR=$(cd $(dirname $0) && pwd)
source ${TESTDIR}/../../common/common.sh
require_xcircuit_version 3.10.50

cd ${WORK}
python3 - <<EOF
# Bands of color, which compress well, and two images that get larger when
# they are compressed:  one with random pixels, and one of only four pixels

import random
random.seed(1)
def write(name, size, pixel):
    with open(name + '.ppm', 'wb') as f:
        f.write(b'P6\\n%d %d\\n255\\n' % (size, size))
        for y in range(size):
            for x in range(size):
                f.write(bytes(pixel(x, y)))
write('bands', 32, lambda x, y: [y // 8 * 80, x // 8 * 80, 255 if x == y else 0])
write('noise', 61, lambda x, y: [random.randrange(256) for i in range(3)])
write('tiny', 2, lambda x, y: [255 * x, 255 * y, 128])
EOF
for name in bands noise tiny; do
    cat > ${name}.tcl <<EOF
xcircuit::graphic make ${name}.ppm {0 0} 10.0
xcircuit::page filename ${name}_1.ps
xcircuit::page save ${name}_1.ps
puts ALLDONE
xcircuit::quitnocheck
EOF
    cat > ${name}_again.tcl <<EOF
xcircuit::page load ${name}_1.ps
xcircuit::page filename ${name}_2.ps
xcircuit::page save ${name}_2.ps
puts ALLDONE
xcircuit::quitnocheck
EOF
    run_xcircuit ${name}.tcl > ${name}.log
    expect_done ${name}.log $?
    run_xcircuit ${name}_again.tcl > ${name}_again.log
    expect_done ${name}_again.log $?
    expect_line ${name}_2.ps " graphic$" "${name}:  image is drawn"
    for i in 1 2; do
	if text=$(python3 -B ${TESTDIR}/check_image.py ${name}_${i}.ps ${name}.ppm 2>&1)
	then
	    pass_check "${name}:  same pixels after saving ${i} time(s)"
	else
	    fail_check "${name}:  same pixels after saving ${i} time(s)" \
		    "$(echo "${text}" | tail -n 1)"
	fi
    done
done
finish ${status}
