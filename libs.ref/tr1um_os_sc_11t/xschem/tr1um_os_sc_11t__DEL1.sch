v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 430 -210 450 -210 {
lab=VDD}
N 430 -160 450 -160 {
lab=VDD}
N 330 -160 350 -160 {
lab=VDD}
N 430 -60 450 -60 {
lab=VSS}
N 450 -60 450 -10 {
lab=VSS}
N 430 -10 450 -10 {
lab=VSS}
N 330 -60 350 -60 {
lab=VSS}
N 350 -60 350 -10 {
lab=VSS}
N 330 -10 350 -10 {
lab=VSS}
N 380 -60 390 -60 {
lab=#net1}
N 280 -60 290 -60 {
lab=#net2}
N 330 -110 330 -90 {
lab=#net1}
N 280 -160 290 -160 {
lab=#net2}
N 280 -110 280 -60 {
lab=#net2}
N 330 -210 350 -210 {
lab=VDD}
N 330 -10 330 0 {
lab=VSS}
N 430 -10 430 0 {
lab=VSS}
N 380 -160 390 -160 {
lab=#net1}
N 380 -110 380 -60 {
lab=#net1}
N 450 -210 450 -160 {
lab=VDD}
N 350 -210 350 -160 {
lab=VDD}
N 330 -210 330 -190 {
lab=VDD}
N 430 -210 430 -190 {
lab=VDD}
N 430 -110 480 -110 {
lab=Y}
N 330 -110 380 -110 {
lab=#net1}
N 430 -220 480 -220 {
lab=VDD}
N 430 -110 430 -90 {
lab=Y}
N 430 0 480 0 {
lab=VSS}
N 210 -110 210 -90 {
lab=#net2}
N 210 -110 280 -110 {
lab=#net2}
N 210 -220 330 -220 {
lab=VDD}
N 210 -210 210 -190 {
lab=VDD}
N 210 -160 230 -160 {
lab=VDD}
N 230 -210 230 -160 {
lab=VDD}
N 210 -210 230 -210 {
lab=VDD}
N 210 0 330 0 {
lab=VSS}
N 210 -10 210 0 {
lab=VSS}
N 210 -60 230 -60 {
lab=VSS}
N 230 -60 230 -10 {
lab=VSS}
N 210 -10 230 -10 {
lab=VSS}
N 160 -160 170 -160 {
lab=#net3}
N 160 -110 160 -60 {
lab=#net3}
N 160 -60 170 -60 {
lab=#net3}
N 110 -110 160 -110 {
lab=#net3}
N 110 -110 110 -90 {
lab=#net3}
N 110 -220 210 -220 {
lab=VDD}
N 110 -210 110 -190 {
lab=VDD}
N 110 -160 130 -160 {
lab=VDD}
N 130 -210 130 -160 {
lab=VDD}
N 110 -210 130 -210 {
lab=VDD}
N 110 0 210 0 {
lab=VSS}
N 110 -10 110 0 {
lab=VSS}
N 110 -60 130 -60 {
lab=VSS}
N 130 -60 130 -10 {
lab=VSS}
N 110 -10 130 -10 {
lab=VSS}
N 60 -160 70 -160 {
lab=A}
N 60 -110 60 -60 {
lab=A}
N 60 -60 70 -60 {
lab=A}
N 30 -110 60 -110 {
lab=A}
N 430 -220 430 -210 {
lab=VDD}
N 430 -30 430 -10 {
lab=VSS}
N 330 -30 330 -10 {
lab=VSS}
N 280 -160 280 -110 {
lab=#net2}
N 330 -220 330 -210 {
lab=VDD}
N 330 0 430 0 {
lab=VSS}
N 430 -130 430 -110 {
lab=Y}
N 330 -130 330 -110 {
lab=#net1}
N 380 -160 380 -110 {
lab=#net1}
N 210 -130 210 -110 {
lab=#net2}
N 210 -220 210 -210 {
lab=VDD}
N 210 -30 210 -10 {
lab=VSS}
N 110 -130 110 -110 {
lab=#net3}
N 160 -160 160 -110 {
lab=#net3}
N 110 -220 110 -210 {
lab=VDD}
N 110 -30 110 -10 {
lab=VSS}
N 60 -160 60 -110 {
lab=A}
N 330 -220 430 -220 {
lab=VDD}
C {devices/ipin.sym} 30 -110 0 0 {name=p1 lab=A}
C {devices/opin.sym} 480 -110 0 0 {name=p2 lab=Y}
C {devices/iopin.sym} 480 -220 0 0 {name=p3 lab=VDD}
C {devices/iopin.sym} 480 0 0 0 {name=p5 lab=VSS}
C {MP.sym} 70 -160 0 0 {name=M9 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 390 -160 0 0 {name=M2 model=PMOS w=10.2u l=1u m=2 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 70 -60 0 0 {name=M8 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 390 -60 0 0 {name=M1 model=NMOS w=3.4u l=1u m=2 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 170 -160 0 0 {name=M4 model=PMOS w=10.2u l=2u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 290 -160 0 0 {name=M6 model=PMOS w=10.2u l=2u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 170 -60 0 0 {name=M7 model=NMOS w=3.4u l=2u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 290 -60 0 0 {name=M3 model=NMOS w=3.4u l=2u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
