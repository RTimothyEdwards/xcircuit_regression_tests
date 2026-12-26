v {xschem version=3.4.6 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {vsource.sym} 0 30 0 0 {name=V1 value="dc 2 sin(0 1 1k)"}
C {gnd.sym} 0 60 0 0 {name=l1 lab=GND}
N 0 0 60 0 {}
C {div.sym} 100 0 0 0 {name=x1}
C {div.sym} 220 0 0 0 {name=x2}
N 140 0 180 0 {}
N 260 0 320 0 {}
C {lab_pin.sym} 320 0 0 1 {name=l2 lab=vout}
C {res.sym} 300 30 0 0 {name=R1 value=1k}
C {gnd.sym} 300 60 0 0 {name=l3 lab=GND}
C {ngspice_probe.sym} 30 0 0 0 {name=r1}
C {ngspice_probe.sym} 160 0 0 0 {name=r2}
C {ngspice_probe.sym} 280 0 0 0 {name=r3}
C {ngspice_get_value.sym} 380 30 0 0 {name=r4 node=@r1[i] descr="I(R1)="}
C {ngspice_get_expr.sym} 380 90 0 0 {name=r5 node="[format %.4g [expr [ngspice::get_node \\{v(vout)\\}] * 1000]]" descr="mV="}
