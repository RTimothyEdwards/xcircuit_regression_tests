v {xschem version=3.4.6 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {ipin.sym} 0 0 0 0 {name=p1 lab=in}
C {opin.sym} 300 0 0 0 {name=p2 lab=out}
C {res.sym} 100 0 1 0 {name=R1 value=1k}
C {res.sym} 200 0 1 0 {name=R2 value=3k}
N 0 0 70 0 {}
N 130 0 170 0 {}
N 230 0 300 0 {}
C {ngspice_probe.sym} 150 0 0 0 {name=r1}
C {ngspice_probe.sym} 270 0 0 0 {name=r2}
C {res.sym} 150 30 0 0 {name=R3 value=2k}
C {gnd.sym} 150 60 0 0 {name=l1 lab=GND}
