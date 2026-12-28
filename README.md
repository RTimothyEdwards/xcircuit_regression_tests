# XCircuit regression tests

Examples and regression tests for the [xcircuit](https://github.com/RTimothyEdwards/xcircuit)
drawing and schematic capture program.  These are kept separate from the
xcircuit source repository so that test cases can be added freely.

## Running the tests

```
./run_tests.sh                    # run all tests
./run_tests.sh window             # run all tests under window/
./run_tests.sh -j 1               # run the tests one at a time
./spice_import/parallel/run.sh    # run one test
```

Each test prints a summary of what it checked and ends with a line
`PASS: <name>`, `FAIL: <name>`, or `SKIP: <reason>`.  `run_tests.sh`
prints a count of each at the end and exits non-zero if any test failed.

`run_tests.sh` runs up to 6 tests at the same time (set with `-j <n>` or
the `JOBS` variable).  Each test's output is shown when it finishes, with
the time it took, so the tests are listed in the order they finish.  With
`-j 1` they run in order and their output is shown as they run.  Because
tests run at the same time, a test must not write anywhere outside its own
directory.  Running in parallel needs bash 5.1 or newer.

Environment variables:

| Variable         | Default          | Meaning |
|------------------|------------------|---------|
| `XCIRCUIT`       | `xcircuit`       | Command used to run xcircuit |
| `PDK_ROOT`       | `/usr/share/pdk` | Location of the installed open PDKs |
| `KEEPWORK`       | (unset)          | Keep each test's `work/` directory even if the test passes |
| `VALGRIND`       | (unset)          | Run xcircuit under valgrind;  a test also fails if valgrind reports memory errors (reports are kept in `work/`).  Tests that open a window are skipped.  Much slower:  for occasional runs. |
| `MEMLIMIT`       | `4000000`        | Memory limit (kilobytes, `ulimit -v`) for each run of xcircuit.  Not applied under `VALGRIND`. |
| `TIMELIMIT`      | `120`            | Time limit (seconds) for each run of xcircuit (10 times as long under `VALGRIND`) |
| `IGNORE_VERSION` | (unset)          | Run tests that need a newer version of xcircuit than the one being tested, instead of skipping them |
| `JOBS`           | `6`              | Number of tests to run at the same time (`-j` overrides it) |

To test a build of xcircuit without installing it over an existing
installation, configure it with `./configure --prefix=<dir>`, then `make`
and `make install`, and run:

```
XCIRCUIT=<dir>/bin/xcircuit ./run_tests.sh
```

Some tests need other programs, and are skipped if they are not installed:
[xschem](https://github.com/StefanSchippers/xschem) (newer than 3.4.6, see
`ci/install_xschem.sh`), ngspice, Ghostscript, the open PDKs, the Tcl package of
[Chipmunk](https://github.com/RTimothyEdwards/Chipmunk) (see
`ci/install_chipmunk.sh`), and Xvfb for the tests that open a window.  Those windows are on a virtual display, so
they are not seen, and do not disturb what is on the screen.

## Contents

| Directory       | Tests |
|-----------------|-------|
| `core/`         | Loading and saving, colors, images, bounding box, types of files, Chipmunk files, links between pages, selections inside of objects, expressions |
| `spice_import/` | Drawing schematics from SPICE netlists |
| `xschem_import/`, `xschem_export/` | Reading and writing xschem files, with graphs and launchers |
| `simulation/`   | Running ngspice from xcircuit and showing values, live simulation with Chipmunk, oscilloscope |
| `window/`       | Startup, keys, menus, text editing, Action mode, and the parameter window |
| `common/`       | `common.sh`, functions used by the tests, `window.tcl`, procedures for tests that use the mouse, and `netcmp.py`, which compares two netlists |
| `tools/`        | `compare_xschem.sh` (see below) |
| `ci/`           | Scripts used by the workflow on GitHub |

## Comparing a large number of schematics

`tools/compare_xschem.sh <directory> ...` is not one of the tests.  It
compares the netlists of xcircuit and xschem for every xschem schematic in
the given directories, without changing anything there.  Use it on your own
projects before and after a large change to xcircuit, and compare the
results with `diff`.

## Automatic runs on GitHub

The tests are run on GitHub by the workflows in `.github/workflows/`:

- `regression.yml` builds xcircuit and xschem and runs all of the tests.  It
  is a reusable workflow, called by:
  - the xcircuit repository's `.github/workflows/regression.yml`, for every
    pull request to xcircuit, so the result appears as a check on the pull
    request;
  - `nightly.yml` in this repository, which tests the xcircuit `master`
    branch every night, whenever the tests change, and on request (from the
    "Actions" tab, "Run workflow").
- The PDKs are installed with [ciel](https://github.com/fossi-foundation/ciel)
  at the fixed versions listed in `pdk_versions`.
- If any test fails, the `work/` directories of the failed tests are saved
  as a downloadable artifact of the workflow run.

The tests use the copy of xcircuit on GitHub, which is updated once a day.
A test for a fix that is not there yet should be skipped, not fail (see
`require_xcircuit_version` below).

## Writing a test

A test is a directory containing an executable `run.sh`, which sources
`common/common.sh`, works in the test's `work/` directory, and ends with
`finish ${status}`.

- `run_xcircuit <script.tcl>` runs xcircuit without a window.  The script
  should end with `puts ALLDONE` and `xcircuit::quitnocheck`, and
  `expect_done` checks that it got there.
- `start_display` and then `run_window <script.tcl>` run it in a window.
  `start_display` also closes the display when the test ends.
- `expect_line`, `expect_no_line`, and `expect_count` look for text in a
  file, and `expect_netlist` compares two netlists as circuits, so that the
  order of the devices and the names of unnamed nets do not matter.
- `require_command`, `require_pdk`, `require_chipmunk`, and
  `require_xcircuit_version` skip the test if something is missing.  A test that goes with a fix to xcircuit
  gives the first version that has the fix.

Netlists and schematics in tests should be small and written for the case
being tested, not copied from user designs.  Each test has a `README.md`
describing what it checks and why.
