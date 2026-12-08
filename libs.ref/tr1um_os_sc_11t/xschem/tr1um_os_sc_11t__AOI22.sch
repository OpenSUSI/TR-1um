v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 140 -260 150 -260 {
lab=A1}
N 140 -160 140 -140 {
lab=A1}
N 140 -140 150 -140 {
lab=A1}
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
lab=A1}
N 30 -190 50 -190 {
lab=A2}
N 430 -300 580 -300 {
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
lab=A1}
N 50 -260 50 -190 {
lab=A2}
N 350 -30 350 -0 {lab=#net3}
N 290 -60 310 -60 {lab=B2}
N 290 -60 290 0 {lab=B2}
N 30 -0 290 -0 {lab=B2}
N 350 -210 350 -170 {lab=#net1}
N 350 -100 350 -90 {lab=Y}
N 350 -110 350 -100 {lab=Y}
N 290 -140 290 -60 {lab=B2}
N 290 -140 310 -140 {lab=B2}
N 190 -190 190 -170 {lab=Y}
N 350 -100 460 -100 {lab=Y}
N 350 -140 430 -140 {lab=VDD}
N 430 -300 430 -140 {lab=VDD}
N 210 -300 430 -300 {
lab=VDD}
N 210 -20 210 80 {lab=VSS}
N 370 80 580 80 {lab=VSS}
N 350 60 350 80 {lab=VSS}
N 210 80 350 80 {lab=VSS}
N 350 -60 370 -60 {lab=VSS}
N 370 30 370 80 {lab=VSS}
N 350 80 370 80 {lab=VSS}
N 350 30 370 30 {lab=VSS}
N 370 -60 370 30 {lab=VSS}
N 50 30 310 30 {lab=B1}
N 50 30 50 100 {lab=B1}
N 30 30 50 30 {lab=B1}
N 50 100 530 100 {lab=B1}
N 530 -140 530 100 {lab=B1}
N 500 -140 530 -140 {lab=B1}
N 460 -110 460 -100 {lab=Y}
N 430 -140 460 -140 {lab=VDD}
N 460 -210 460 -170 {lab=#net1}
N 350 -210 460 -210 {lab=#net1}
N 460 -100 580 -100 {lab=Y}
N 260 -100 350 -100 {lab=Y}
N 260 -190 260 -100 {lab=Y}
N 190 -190 260 -190 {lab=Y}
C {devices/ipin.sym} 30 -160 0 0 {name=p1 lab=A1}
C {devices/ipin.sym} 30 -190 0 0 {name=p2 lab=A2}
C {devices/opin.sym} 580 -100 0 0 {name=p3 lab=Y}
C {devices/iopin.sym} 580 80 0 0 {name=p4 lab=VSS
}
C {devices/iopin.sym} 580 -300 0 0 {name=p5 lab=VDD
}
C {MP.sym} 60 -260 0 0 {name=M7 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 150 -260 0 0 {name=M1 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 150 -140 0 0 {name=M2 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 150 -60 0 0 {name=M3 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 310 -60 0 0 {name=M4 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {devices/ipin.sym} 30 0 0 0 {name=p6 lab=B2}
C {MP.sym} 310 -140 0 0 {name=M5 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 500 -140 0 1 {name=M6 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {devices/ipin.sym} 30 30 0 0 {name=p7 lab=B1}
C {MN.sym} 310 30 0 0 {name=M8 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
