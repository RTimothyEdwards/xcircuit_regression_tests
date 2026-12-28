v {xschem version=3.4.6 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
B 2 0 0 800 400 {flags=graph,unlocked
y1=0
y2=5
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=1e-06
divx=5
subdivx=1
xlabmag=1.0
node="in
\\"half;v(in) 2 /\\""
color="4 7"
dataset=-1
unitx=1
logx=0
logy=0
}
B 2 0 420 800 820 {flags=graph
y1=-60
y2=10
x1=0
x2=7
divx=7
subdivx=8
node="ph(out)
\\"gain;out db20()\\""
color="6 8"
logx=1
logy=0
rawfile=ac.raw
autoload=1
sim_type=ac
}
B 2 840 0 1640 400 {flags=graph
digital=1
y1=0
y2=5
ypos1=0
ypos2=2
x1=0
x2=1e-06
divx=5
node="d0
d1
data,d1,d0"
color="4 5 7"
unitx=n
}
C {launcher.sym} 100 -60 0 0 {name=h1
descr="load waves"
tclcommand="xschem raw_read $netlist_dir/[file tail [file rootname [xschem get current_name]]].raw tran"
}
C {launcher.sym} 400 -60 0 0 {name=h2
descr="add variable"
tclcommand="xschem raw add slope \{in deriv()\}"
}
