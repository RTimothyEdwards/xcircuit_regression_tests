v {xschem version=3.4.6 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {blk.sym} 0 0 0 0 {name=x1}
C {blk.sym} 200 0 0 0 {name=x2 schematic=blkb.sch}
C {blks.sym} 400 0 0 0 {name=x3}
C {bus_tap.sym} 0 200 0 0 {name=l1 lab=[1]}
C {lab_pin.sym} 0 200 0 0 {name=l2 lab=DD[3:0]}
C {res.sym} 10 220 0 0 {name=R1 value=1}
C {res.sym} 500 220 0 0 {name=R2 value=1 spice_ignore=short}
C {res.sym} 500 280 0 0 {name=R3 value=1}
C {gnd.sym} 500 310 0 0 {name=l5 lab=0}
