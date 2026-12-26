v {xschem version=3.4.6 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {sky130_fd_pr/nfet_01v8.sym} 0 0 0 0 {name=M1 W=5 L=0.15 nf=2 mult=1 model=nfet_01v8 spiceprefix=X}
C {sky130_fd_pr/nfet_01v8.sym} 200 0 0 0 {name=M2 W=wp L=0.15 nf=1 mult=1 model=nfet_01v8 spiceprefix=X ad=3}
C {sky130_fd_pr/nfet_01v8.sym} 400 0 0 0 {name=M3 W='wp*2' L=0.15u nf=4 mult=2}
C {sky130_fd_pr/corner.sym} 0 300 0 0 {name=CORNER only_toplevel=true corner=tt}
C {sky130_stdcells/inv_1.sym} 0 500 0 0 {name=x1 VGND=GND VNB=GND VPB=VCC VPWR=VCC prefix=sky130_fd_sc_hd__ }
C {code_shown.sym} 0 600 0 0 {name=s1 only_toplevel=false value="
.lib x \{y\} $&k \\"a b\\" 100%
"}
