v {xschem version=3.4.6 file_version=1.2}
G {}
K {}
V {}

E {}
C {res.sym} 0 0 0 0 {name=R1 value=1k}
C {lab_pin.sym} 0 -30 0 0 {name=l0a lab=m}
C {res.sym} 100 0 0 0 {name=R2[1:0] value=1k}
C {lab_pin.sym} 100 -30 0 0 {name=l100a lab=k}
N 0 30 100 30 {}
C {res.sym} 200 0 0 0 {name=R3[3:0] value=1k}
C {lab_pin.sym} 200 -30 0 0 {name=l200a lab=m}
C {res.sym} 300 0 0 0 {name=R4[1:0] value=1k}
C {lab_pin.sym} 300 -30 0 0 {name=l300a lab=k}
N 200 30 300 30 {}
C {res.sym} 400 0 0 0 {name=R5[1:0] value=1k}
C {lab_pin.sym} 400 -30 0 0 {name=l400a lab=m}
C {res.sym} 500 0 0 0 {name=R6[3:0] value=1k}
C {lab_pin.sym} 500 -30 0 0 {name=l500a lab=k}
N 400 30 500 30 {}
C {res.sym} 600 0 0 0 {name=R7[1:0] value=1k}
C {lab_pin.sym} 600 -30 0 0 {name=l600a lab=m}
N 600 30 700 30 {}
N 700 30 700 70 {}
C {blk.sym} 740 70 0 0 {name=x1 w=3}
C {res.sym} 900 0 0 0 {name=R8[3:0] value=1k}
C {lab_pin.sym} 900 -30 0 0 {name=l900a lab=m}
N 900 30 1000 30 {}
N 1000 30 1000 70 {}
C {blk.sym} 1040 70 0 0 {name=x2 w=3}
C {res.sym} 1200 0 0 0 {name=R9 value=1k}
C {lab_pin.sym} 1200 -30 0 0 {name=l1200a lab=m}
N 1200 30 1300 30 {}
N 1300 30 1300 70 {}
C {blk.sym} 1340 70 0 0 {name=x3 w=3}
C {res.sym} 1500 0 0 0 {name=R10[1:0] value=1k}
C {lab_pin.sym} 1500 -30 0 0 {name=l1500a lab=m}
C {res.sym} 1600 0 0 0 {name=R11[1:0] value=1k}
C {lab_pin.sym} 1600 -30 0 0 {name=l1600a lab=m}
C {res.sym} 1700 0 0 0 {name=R12 value=1k}
C {lab_pin.sym} 1700 -30 0 0 {name=l1700a lab=q}
N 1500 30 1700 30 {}
C {lab_pin.sym} 1800 30 0 0 {name=zz lab=net5}
C {gnd.sym} 1900 30 0 0 {name=z1 lab=GND}
C {gnd.sym} 1950 30 0 0 {name=z2 lab=0}
C {res.sym} 1900 0 0 0 {name=R20 value="tcleval([expr \{3*4\}])"}
C {res.sym} 1950 0 0 0 {name=R21 value="a b"}
C {res.sym} 1800 0 0 0 {name=R22 value=\\"q\\" m=3}
C {code_shown.sym} 0 300 0 0 {name=s1 only_toplevel=false value="
.lib x y
.control
  echo $&k \\"a b\\" \{z\}
.endc"}
C {code_shown.sym} 0 400 0 0 {name=s2 place=header value=".param h=1"}
C {code_shown.sym} 0 400 0 0 {name=s3 place=end value=".param e=1"}
C {bus_tap.sym} 2010 100 0 0 {name=l7 lab=[1]}
C {lab_pin.sym} 2000 100 0 0 {name=l8 lab=DD[3:0]}
C {res.sym} 2020 120 0 0 {name=R30 value=1}
C {vdd.sym} 2020 150 0 0 {name=R31 lab=VDD}
C {vsource.sym} 2200 0 0 0 {name=V1 value=3 savecurrent=true}
C {ammeter.sym} 2300 0 0 0 {name=Vm savecurrent=true}
C {res.sym} 2400 0 0 0 {name=R40 value=1 spice_ignore=true}
C {res.sym} 2500 0 0 0 {name=R41 value=1 spice_ignore=short}
S {.param fromS=1}

