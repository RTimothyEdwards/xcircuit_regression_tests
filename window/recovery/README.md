# recovery

XCircuit saves a recovery file in `TMPDIR` (normally `/tmp/XC*`), which is
left there if it is killed.  The next start must ask about it and load it.
