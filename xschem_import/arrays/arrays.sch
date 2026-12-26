v {xschem version=3.4.6 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {res.sym} 0 0 0 0 {name=R1[3:0] value=1k}
C {lab_pin.sym} 0 -30 0 0 {name=l0a lab=a[3:0]}
C {lab_pin.sym} 0 30 0 0 {name=l0b lab=com}
C {res.sym} 100 0 0 0 {name=R2[3:0] value=1k}
C {lab_pin.sym} 100 -30 0 0 {name=l100a lab=b[1:0]}
C {lab_pin.sym} 100 30 0 0 {name=l100b lab=com}
C {res.sym} 300 0 0 0 {name=R4[1:0] value=1k}
C {lab_pin.sym} 300 -30 0 0 {name=l300a lab=a[3:0]}
C {lab_pin.sym} 300 30 0 0 {name=l300b lab=com}
C {res.sym} 400 0 0 0 {name=R5 value=1k}
C {lab_pin.sym} 400 -30 0 0 {name=l400a lab=a[3:0]}
C {lab_pin.sym} 400 30 0 0 {name=l400b lab=com}
C {res.sym} 500 0 0 0 {name=R6[2:0] value=1k}
C {lab_pin.sym} 500 -30 0 0 {name=l500a lab=x,y,z}
C {lab_pin.sym} 500 30 0 0 {name=l500b lab=3*com}
C {res.sym} 600 0 0 0 {name=R7[1..0] value=1k}
C {lab_pin.sym} 600 -30 0 0 {name=l600a lab=c[1..0]}
C {lab_pin.sym} 600 30 0 0 {name=l600b lab=d[4:0:2]}
C {res.sym} 700 0 0 0 {name=R8[1,3] value=1k}
C {lab_pin.sym} 700 -30 0 0 {name=l700a lab=e,f}
C {lab_pin.sym} 700 30 0 0 {name=l700b lab=e}
C {res.sym} 800 0 0 0 {name=R9:1 value=1k}
C {lab_pin.sym} 800 -30 0 0 {name=l800a lab=g}
C {lab_pin.sym} 800 30 0 0 {name=l800b lab=h[1]}
C {res.sym} 1000 0 0 0 {name=R10[1:0] value=1k}
C {lab_pin.sym} 1000 -30 0 0 {name=l1000a lab=k[1:0]}
C {res.sym} 1100 0 0 0 {name=R11[1:0] value=1k}
C {lab_pin.sym} 1100 -30 0 0 {name=l1100a lab=l[1:0]}
N 1000 30 1100 30 {}
C {res.sym} 1200 0 0 0 {name=R12[1:0] value=1k}
C {lab_pin.sym} 1200 -30 0 0 {name=l1200a lab=k[1:0]}
C {res.sym} 1300 0 0 0 {name=R13 value=1k}
C {lab_pin.sym} 1300 -30 0 0 {name=l1300a lab=m}
N 1200 30 1300 30 {}
C {res.sym} 1400 0 0 0 {name=R14[1:0] value=1k}
C {lab_pin.sym} 1400 -30 0 0 {name=l1400a lab=k[1:0]}
C {blk.sym} 0 300 0 0 {name=x1 w=3}
C {lab_pin.sym} -40 300 0 0 {name=q0a lab=A[1:0]}
C {lab_pin.sym} 40 300 0 1 {name=q0b lab=Y1}
C {lab_pin.sym} 0 340 0 0 {name=q0c lab=0}
C {blk.sym} 200 300 0 0 {name=x2[1:0] w=3}
C {lab_pin.sym} 160 300 0 0 {name=q200a lab=B[3:0]}
C {lab_pin.sym} 240 300 0 1 {name=q200b lab=Y2[1:0]}
C {lab_pin.sym} 200 340 0 0 {name=q200c lab=0}
C {blk.sym} 400 300 0 0 {name=x3[1:0] w=3}
C {lab_pin.sym} 360 300 0 0 {name=q400a lab=B[1:0]}
C {lab_pin.sym} 440 300 0 1 {name=q400b lab=Y3[1:0]}
C {lab_pin.sym} 400 340 0 0 {name=q400c lab=0}
C {blk.sym} 600 300 0 0 {name=x4[1:0] w=3}
C {lab_pin.sym} 560 300 0 0 {name=q600a lab=S}
C {lab_pin.sym} 640 300 0 1 {name=q600b lab=Y4}
C {lab_pin.sym} 600 340 0 0 {name=q600c lab=0}
C {blk.sym} 800 300 0 0 {name=x5 w=3}
C {lab_pin.sym} 760 300 0 0 {name=q800a lab=S}
C {lab_pin.sym} 840 300 0 1 {name=q800b lab=Y5[1:0]}
C {lab_pin.sym} 800 340 0 0 {name=q800c lab=0}
C {blk.sym} 1000 300 0 0 {name=x6 w=3}
C {lab_pin.sym} 1040 300 0 1 {name=q1000b lab=Y6}
C {lab_pin.sym} 1000 340 0 0 {name=q1000c lab=0}
C {blk.sym} 1200 300 0 0 {name=x7[1:0] w=3}
C {lab_pin.sym} 1200 340 0 0 {name=q1200c lab=0}
