v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 140 -260 150 -260 {
lab=A2}
N 140 -160 140 -140 {
lab=A2}
N 140 -140 150 -140 {
lab=A2}
N 190 -210 350 -210 {
lab=#net1}
N 190 -110 190 -90 {
lab=#net2}
N 50 -260 60 -260 {
lab=A2}
N 50 -190 50 -60 {
lab=A2}
N 100 -300 100 -290 {
lab=VDD}
N 190 -300 190 -290 {
lab=VDD}
N 190 -30 190 -20 {
lab=VSS}
N 430 -20 450 -20 {
lab=VSS}
N 100 -260 120 -260 {
lab=VDD}
N 120 -300 120 -260 {
lab=VDD}
N 190 -260 210 -260 {
lab=VDD}
N 210 -300 210 -260 {
lab=VDD}
N 190 -140 210 -140 {
lab=VSS}
N 210 -60 210 -20 {
lab=VSS}
N 190 -60 210 -60 {
lab=VSS}
N 100 -210 190 -210 {
lab=#net1}
N 50 -60 150 -60 {
lab=A2}
N 100 -230 100 -210 {
lab=#net1}
N 30 -160 140 -160 {
lab=A2}
N 30 -190 50 -190 {
lab=A2}
N 430 -300 450 -300 {
lab=VDD}
N 120 -300 190 -300 {
lab=VDD}
N 100 -300 120 -300 {
lab=VDD}
N 190 -300 210 -300 {
lab=VDD}
N 190 -20 210 -20 {
lab=VSS}
N 210 -140 210 -60 {
lab=VSS}
N 190 -230 190 -210 {
lab=#net1}
N 140 -260 140 -160 {
lab=A2}
N 50 -260 50 -190 {
lab=A2}
N 350 -30 350 -20 {lab=VSS}
N 210 -20 350 -20 {
lab=VSS}
N 290 -60 310 -60 {lab=B}
N 290 -60 290 0 {lab=B}
N 30 -0 290 -0 {lab=B}
N 350 -210 350 -170 {lab=#net1}
N 350 -100 350 -90 {lab=Y}
N 410 -100 450 -100 {lab=Y}
N 350 -110 350 -100 {lab=Y}
N 290 -140 290 -60 {lab=B}
N 290 -140 310 -140 {lab=B}
N 190 -190 190 -170 {lab=Y}
N 190 -190 410 -190 {lab=Y}
N 410 -190 410 -100 {lab=Y}
N 350 -100 410 -100 {lab=Y}
N 350 -140 430 -140 {lab=VDD}
N 430 -300 430 -140 {lab=VDD}
N 210 -300 430 -300 {
lab=VDD}
N 350 -60 430 -60 {lab=VSS}
N 430 -60 430 -20 {lab=VSS}
N 350 -20 430 -20 {
lab=VSS}
C {devices/ipin.sym} 30 -160 0 0 {name=p1 lab=A1}
C {devices/ipin.sym} 30 -190 0 0 {name=p2 lab=A2}
C {devices/opin.sym} 450 -100 0 0 {name=p3 lab=Y}
C {devices/iopin.sym} 450 -20 0 0 {name=p4 lab=VSS
}
C {devices/iopin.sym} 450 -300 0 0 {name=p5 lab=VDD
}
C {MP.sym} 60 -260 0 0 {name=M7 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 150 -260 0 0 {name=M1 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 150 -140 0 0 {name=M2 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 150 -60 0 0 {name=M3 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 310 -60 0 0 {name=M4 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {devices/ipin.sym} 30 0 0 0 {name=p6 lab=B}
C {MP.sym} 310 -140 0 0 {name=M5 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
