v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 300 -310 300 -290 {
lab=Y}
N 100 -330 100 -310 {
lab=Y}
N 200 -310 300 -310 {
lab=Y}
N 200 -330 200 -310 {
lab=Y}
N 300 -230 300 -190 {
lab=#net1}
N 300 -130 300 -90 {
lab=#net2}
N 250 -360 260 -360 {
lab=C}
N 250 -270 250 -260 {
lab=C}
N 250 -260 260 -260 {
lab=C}
N 150 -360 160 -360 {
lab=B}
N 150 -290 150 -160 {
lab=B}
N 150 -160 260 -160 {
lab=B}
N 50 -360 60 -360 {
lab=C}
N 50 -310 50 -60 {
lab=C}
N 50 -60 260 -60 {
lab=C}
N 100 -410 100 -390 {
lab=VDD}
N 320 -410 370 -410 {
lab=VDD}
N 100 -360 120 -360 {
lab=VDD}
N 120 -410 120 -360 {
lab=VDD}
N 200 -410 200 -390 {
lab=VDD}
N 200 -360 220 -360 {
lab=VDD}
N 220 -410 220 -360 {
lab=VDD}
N 300 -410 300 -390 {
lab=VDD}
N 300 -360 320 -360 {
lab=VDD}
N 320 -410 320 -360 {
lab=VDD}
N 300 -30 300 -10 {
lab=VSS}
N 330 -10 390 -10 {
lab=VSS}
N 330 -60 330 -10 {
lab=VSS}
N 300 -260 330 -260 {
lab=VSS}
N 300 -160 330 -160 {
lab=VSS}
N 300 -60 330 -60 {
lab=VSS}
N 300 -310 360 -310 {
lab=Y}
N 30 -290 150 -290 {
lab=B}
N 30 -310 50 -310 {
lab=C}
N 30 -270 250 -270 {
lab=C}
N 300 -330 300 -310 {
lab=Y}
N 100 -310 200 -310 {
lab=Y}
N 100 -410 120 -410 {
lab=VDD}
N 120 -410 200 -410 {
lab=VDD}
N 200 -410 220 -410 {
lab=VDD}
N 220 -410 300 -410 {
lab=VDD}
N 300 -410 320 -410 {
lab=VDD}
N 300 -10 330 -10 {
lab=VSS}
N 330 -260 330 -160 {
lab=VSS}
N 330 -160 330 -60 {
lab=VSS}
N 150 -360 150 -290 {
lab=B}
N 50 -360 50 -310 {
lab=C}
N 250 -360 250 -270 {
lab=C}
C {devices/ipin.sym} 30 -290 0 0 {name=p1 lab=B}
C {devices/ipin.sym} 30 -310 0 0 {name=p2 lab=C}
C {devices/opin.sym} 360 -310 0 0 {name=p3 lab=Y}
C {devices/iopin.sym} 390 -10 0 0 {name=p4 lab=VSS
}
C {devices/iopin.sym} 370 -410 0 0 {name=p5 lab=VDD
}
C {devices/ipin.sym} 30 -270 0 0 {name=p6 lab=A}
C {MP.sym} 60 -360 0 0 {name=M1 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 160 -360 0 0 {name=M4 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 260 -360 0 0 {name=M6 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 260 -260 0 0 {name=M7 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 260 -160 0 0 {name=M2 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 260 -60 0 0 {name=M3 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
