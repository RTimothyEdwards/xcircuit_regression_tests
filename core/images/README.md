# images

Images are read from PPM files, saved in a drawing, loaded, and saved again,
and the pixels are compared with the original.  Without a display, this used
to stop xcircuit.

Images with random pixels, and very small ones, get larger when they are
compressed.  XCircuit used to stop reading the compressed data when it was
as long as the image, so the end of such an image was lost.
