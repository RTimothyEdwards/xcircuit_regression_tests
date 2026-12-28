# window/libraries

Shows each library page (key `l`), and the directory of libraries (key `L`),
after reading a Chipmunk (`.lgf`) file.

The color of some symbols in `lgf.lps`, such as `LED`, is an expression which
has no value while nothing is simulated.  XCircuit then used a number that was
never set, and could crash.  Whether it did depended on what was in memory
before, so the test leaves junk there first.
