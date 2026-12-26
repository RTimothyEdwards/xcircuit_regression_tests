#!/usr/bin/env python3
#
# check_image.py <drawing> <image> --- Check that the image in an xcircuit
# drawing has the same pixels as a PPM file (type P6, without comments).

import base64
import re
import sys
import zlib

with open(sys.argv[1], 'rb') as f:
    drawing = f.read()
with open(sys.argv[2], 'rb') as f:
    pixels = f.read().split(b'\n', 3)[3]
match = re.search(rb'%imagedata.*?ReusableStreamDecode filter\n(.*?)~>',
        drawing, re.S)
if not match:
    sys.exit('there is no image in ' + sys.argv[1])
if zlib.decompress(base64.a85decode(match.group(1))) != pixels:
    sys.exit('the pixels are different')
