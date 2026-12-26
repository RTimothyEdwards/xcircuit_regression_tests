#!/usr/bin/env python3
#
# netcmp.py [options] <reference> <netlist> --- Check that two SPICE netlists
# are the same circuit.  Prints the differences and exits with status 1 if
# there are any.
#
# Devices are matched by name, and the nets must then correspond one to one
# in each subcircuit.  Names made up by a program (net1, int2, ext3) may be
# different, while all others must be the same.  Numbers are compared by
# value (1000 = 1k), and parameters in any order.
#
#   --nonames     Net names may differ.  (They still correspond one to one.)
#   --top <name>  Compare the devices outside of any subcircuit in <reference>
#                 with subcircuit <name> of <netlist>.
#   --noparams    Compare the connections only.
#   --swap        The drain and source of an "M" device may be exchanged.
#   --parallel    Combine devices of the same type and values that are in
#                 parallel, in both netlists, before comparing them.
#   --extra       <netlist> may define subcircuits that <reference> does not.
#
# A device with "m=1" is the same as one without it.

import argparse
import os
import re
import sys

SCALE = {'t': 1e12, 'g': 1e9, 'meg': 1e6, 'k': 1e3, 'm': 1e-3, 'u': 1e-6,
         'n': 1e-9, 'p': 1e-12, 'f': 1e-15, 'a': 1e-18, None: 1.0}
NUMBER = re.compile(r'^([-+]?(?:\d+\.?\d*|\.\d+)(?:e[-+]?\d+)?)'
        r'(t|g|meg|k|m|u|n|p|f|a)?[a-z]*$')
MADEUP = re.compile(r'^[#_]?(net|int|ext)_?\d+(\[-?\d+\])?$')
TOKEN = re.compile(r"""(?:[^\s'"{]|'[^']*'|"[^"]*"|\{[^}]*\})+""")

# Number of nodes of each kind of device.  For "x" it is all of the words
# before the name of the subcircuit.
NODES = {'r': 2, 'c': 2, 'l': 2, 'd': 2, 'v': 2, 'i': 2, 'b': 2, 'm': 4,
         'q': 3, 'j': 3, 'e': 4, 'g': 4, 's': 4, 't': 4}

def value(text):
    # A quoted value inside a quoted expression ('0.29 / 'w*2'') is the same
    # as one in parentheses
    text = re.sub(r"'\s*([\w.]*)\s*'", r"\1", text.strip("'{}").strip().lower())
    text = re.sub(r"'([^']*)'", r"(\1)", text)
    m = NUMBER.match(text)
    if not m:
        return re.sub(r'\s+', '', text)
    return '%.4g' % (float(m.group(1)) * SCALE[m.group(2)])

def read_netlist(name):
    with open(name, encoding='latin-1') as f:
        text = f.read()
    text = re.sub(r'\n[ \t]*\+', ' ', text)
    cells = {'': ([], {})}
    current = ''
    control = False
    for line in text.split('\n'):
        words = TOKEN.findall(re.sub(r'\s*=\s*', '=', line.strip()))
        if not words or words[0][0] in '*$':
            continue
        first = words[0].lower()
        if first == '.control':
            control = True
        elif first == '.endc':
            control = False
        elif control:
            continue
        elif first == '.subckt':
            current = words[1].lower()
            ports = [w.lower() for w in words[2:] if '=' not in w]
            cells[current] = (ports, {})
        elif first == '.ends':
            current = ''
        elif first[0].isalpha():
            plain = [w for w in words[1:] if '=' not in w]
            params = sorted(w.lower() for w in words[1:] if '=' in w)
            if first[0] == 'x':
                nodes, rest = plain[:-1], plain[-1:]
            else:
                n = NODES.get(first[0], 2)
                nodes, rest = plain[:n], plain[n:]
            if first in cells[current][1]:
                print('%s: two devices are named %s' % (name, first))
                sys.exit(1)
            cells[current][1][first] = ([n.lower() for n in nodes],
                    [value(w) for w in rest],
                    [(p.split('=', 1)[0], value(p.split('=', 1)[1]))
                    for p in params])
    return cells

def normalize(cell, args):
    """Remove differences that do not change the circuit."""
    devices = {}
    groups = {}
    for name, (nodes, values, params) in cell[1].items():
        if args.swap and name[0] == 'm' and len(nodes) == 4:
            nodes = sorted([nodes[0], nodes[2]]) + [nodes[1], nodes[3]]
        count = 1.0
        rest = []
        for key, val in params:
            if key == 'm' and NUMBER.match(val):
                count *= float(val)
            else:
                rest.append((key, val))
        if args.parallel:
            group = (name[0], tuple(nodes), tuple(values), tuple(rest))
            if group in groups:
                devices[groups[group]][3] += count
                continue
            groups[group] = name
        devices[name] = [nodes, values, rest, count]
    return (cell[0], devices)

def compare(cell, ref, new, args):
    errors = []
    ref = normalize(ref, args)
    new = normalize(new, args)
    where = (cell + ' ') if cell else ''
    forward = {}
    back = {}

    def same_net(a, b):
        if not args.nonames and a != b:
            if not (MADEUP.match(a) or MADEUP.match(b)):
                return False
        return forward.setdefault(a, b) == b and back.setdefault(b, a) == a

    if not args.top and len(ref[0]) != len(new[0]):
        errors.append('%sports: %s / %s' % (where, ' '.join(ref[0]),
                ' '.join(new[0])))
    elif not args.top:
        for a, b in zip(ref[0], new[0]):
            if not same_net(a, b):
                errors.append('%sport: %s / %s' % (where, a, b))
    for name in sorted(set(ref[1]) | set(new[1])):
        if name not in new[1]:
            errors.append('%s%s is missing' % (where, name))
            continue
        if name not in ref[1]:
            errors.append('%s%s is extra' % (where, name))
            continue
        a, b = ref[1][name], new[1][name]
        if len(a[0]) != len(b[0]) or \
                not all([same_net(x, y) for x, y in zip(a[0], b[0])]):
            errors.append('%s%s nets: %s / %s' % (where, name,
                    ' '.join(a[0]), ' '.join(b[0])))
        elif not args.noparams and a[1:] != b[1:]:
            errors.append('%s%s values: %s / %s' % (where, name,
                    a[1:], b[1:]))
    return errors

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('reference')
    parser.add_argument('netlist')
    parser.add_argument('--nonames', action='store_true')
    parser.add_argument('--noparams', action='store_true')
    parser.add_argument('--swap', action='store_true')
    parser.add_argument('--parallel', action='store_true')
    parser.add_argument('--extra', action='store_true')
    parser.add_argument('--top')
    args = parser.parse_args()
    for name in (args.reference, args.netlist):
        if not os.path.isfile(name):
            print('there is no netlist "%s"' % name)
            sys.exit(1)
    ref = read_netlist(args.reference)
    new = read_netlist(args.netlist)
    if args.top:
        ref = {args.top.lower(): ref['']}
    errors = []
    devices = 0
    for cell in ref:
        if cell not in new:
            errors.append('no subcircuit %s' % cell)
            continue
        devices += len(ref[cell][1])
        errors += compare(cell, ref[cell], new[cell], args)
    if not args.top and not args.extra:
        errors += ['extra subcircuit %s' % c for c in new if c not in ref]
    if devices == 0:
        errors.append('no devices in %s' % args.reference)
    for e in errors:
        print(e)
    sys.exit(1 if errors else 0)

main()
