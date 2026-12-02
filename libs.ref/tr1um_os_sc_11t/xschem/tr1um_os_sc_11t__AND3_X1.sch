v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 390 0 430 0 {
lab=VSS}
N 390 -380 430 -380 {
lab=VDD}
N 390 -360 410 -360 {
lab=VDD}
N 410 -360 410 -310 {
lab=VDD}
N 390 -310 410 -310 {
lab=VDD}
N 390 -280 390 -220 {
lab=Y}
N 390 -130 410 -130 {
lab=VSS}
N 410 -130 410 -80 {
lab=VSS}
N 390 -80 410 -80 {
lab=VSS}
N 340 -310 350 -310 {
lab=#net1}
N 340 -260 340 -160 {
lab=#net1}
N 270 -310 310 -310 {
lab=VDD}
N 310 -360 310 -310 {
lab=VDD}
N 270 -360 310 -360 {
lab=VDD}
N 270 -260 270 -240 {
lab=#net1}
N 270 -260 340 -260 {
lab=#net1}
N 270 -180 310 -180 {
lab=VDD}
N 270 -210 310 -210 {
lab=VDD}
N 130 -360 130 -340 {
lab=VDD}
N 130 -310 150 -310 {
lab=VDD}
N 150 -360 150 -310 {
lab=VDD}
N 130 -360 150 -360 {
lab=VDD}
N 130 -280 130 -260 {
lab=#net1}
N 200 -310 230 -310 {
lab=B}
N 200 -50 230 -50 {
lab=B}
N 130 -100 150 -100 {
lab=VSS}
N 150 -100 150 -50 {
lab=VSS}
N 130 -50 150 -50 {
lab=VSS}
N 70 -100 90 -100 {
lab=C}
N 270 -100 270 -80 {
lab=#net2}
N 270 -360 270 -340 {
lab=VDD}
N 390 -360 390 -340 {
lab=VDD}
N 310 -210 310 -180 {
lab=VDD}
N 270 -160 340 -160 {
lab=#net1}
N 200 -170 200 -50 {
lab=B}
N 170 -10 270 -10 {
lab=#net3}
N 220 -210 230 -210 {
lab=C}
N 220 -200 220 -130 {
lab=C}
N 220 -130 230 -130 {
lab=C}
N 270 -50 310 -50 {
lab=VSS}
N 270 -130 310 -130 {
lab=VSS}
N 310 -130 310 -50 {
lab=VSS}
N 70 -140 70 -100 {
lab=C}
N 130 0 310 0 {
lab=VSS}
N 130 -140 130 -130 {
lab=#net3}
N 130 -140 170 -140 {
lab=#net3}
N 340 -130 350 -130 {
lab=#net1}
N 340 -160 340 -130 {
lab=#net1}
N 390 -220 390 -160 {
lab=Y}
N 130 -380 270 -380 {
lab=VDD}
N 130 -260 270 -260 {
lab=#net1}
N 390 -220 430 -220 {
lab=Y}
N 30 -170 200 -170 {
lab=B}
N 270 -20 270 -10 {
lab=#net3}
N 170 -140 170 -10 {
lab=#net3}
N 130 -50 130 0 {
lab=VSS}
N 310 -50 310 0 {
lab=VSS}
N 390 -80 390 0 {
lab=VSS}
N 30 -200 220 -200 {
lab=C}
N 70 -310 90 -310 {
lab=C}
N 30 -140 70 -140 {
lab=C}
N 390 -380 390 -360 {
lab=VDD}
N 390 -100 390 -80 {
lab=VSS}
N 270 -380 270 -360 {
lab=VDD}
N 270 -280 270 -260 {
lab=#net1}
N 340 -310 340 -260 {
lab=#net1}
N 130 -380 130 -360 {
lab=VDD}
N 130 -70 130 -50 {
lab=VSS}
N 310 -310 310 -210 {
lab=VDD}
N 200 -310 200 -170 {
lab=B}
N 310 0 390 0 {
lab=VSS}
N 220 -210 220 -200 {
lab=C}
N 70 -310 70 -140 {
lab=C}
N 270 -380 390 -380 {
lab=VDD}
C {devices/opin.sym} 430 -220 0 0 {name=p1 lab=Y}
C {devices/ipin.sym} 30 -200 0 0 {name=p2 lab=A}
C {devices/ipin.sym} 30 -170 0 0 {name=p3 lab=B}
C {devices/iopin.sym} 430 -380 0 0 {name=p4 lab=VDD}
C {devices/iopin.sym} 430 0 0 0 {name=p5 lab=VSS}
C {devices/ipin.sym} 30 -140 0 0 {name=p6 lab=C}
C {MP.sym} 90 -310 0 0 {name=M4 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 230 -310 0 0 {name=M2 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 350 -310 0 0 {name=M3 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 230 -210 0 0 {name=M1 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 350 -130 0 0 {name=M8 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 230 -130 0 0 {name=M5 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 230 -50 0 0 {name=M6 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 90 -100 0 0 {name=M7 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
