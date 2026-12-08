v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 410 -440 410 -430 {
lab=VDD}
N 450 -440 470 -440 {
lab=VDD}
N 410 -370 410 -350 {
lab=#net1}
N 410 -290 410 -270 {
lab=#net2}
N 160 -60 170 -60 {
lab=A}
N 160 -280 160 -60 {
lab=A}
N 210 -20 210 0 {
lab=VSS}
N 410 0 480 0 {
lab=VSS}
N 210 -60 230 -60 {
lab=VSS}
N 230 -60 230 -20 {
lab=VSS}
N 210 -20 230 -20 {
lab=VSS}
N 310 -60 330 -60 {
lab=VSS}
N 330 -60 330 -20 {
lab=VSS}
N 310 -20 330 -20 {
lab=VSS}
N 310 -20 310 0 {
lab=VSS}
N 310 -110 310 -90 {
lab=Y}
N 410 -20 410 0 {
lab=VSS}
N 410 -20 430 -20 {
lab=VSS}
N 210 -110 210 -90 {
lab=Y}
N 310 -110 410 -110 {
lab=Y}
N 410 -110 480 -110 {
lab=Y}
N 360 -320 370 -320 {
lab=B}
N 260 -240 370 -240 {
lab=C}
N 260 -60 270 -60 {
lab=C}
N 260 -240 260 -60 {
lab=C}
N 360 -320 360 -60 {
lab=B}
N 410 -320 450 -320 {
lab=VDD}
N 450 -400 450 -320 {
lab=VDD}
N 410 -400 450 -400 {
lab=VDD}
N 410 -240 450 -240 {
lab=VDD}
N 450 -320 450 -240 {
lab=VDD}
N 360 -60 370 -60 {
lab=B}
N 410 -110 410 -90 {
lab=Y}
N 430 -60 430 -20 {
lab=VSS}
N 410 -60 430 -60 {
lab=VSS}
N 410 -210 410 -190 {
lab=#net3}
N 410 -130 410 -110 {
lab=Y}
N 60 -160 370 -160 {
lab=D}
N 110 -110 110 -90 {
lab=Y}
N 110 -110 210 -110 {
lab=Y}
N 60 -60 70 -60 {
lab=D}
N 60 -160 60 -60 {
lab=D}
N 110 -30 110 0 {
lab=VSS}
N 130 -0 210 0 {
lab=VSS}
N 160 -400 370 -400 {
lab=A}
N 30 -280 160 -280 {
lab=A}
N 450 -240 450 -160 {
lab=VDD}
N 410 -160 450 -160 {
lab=VDD}
N 110 -60 130 -60 {
lab=VSS}
N 130 -60 130 -0 {
lab=VSS}
N 210 -30 210 -20 {
lab=VSS}
N 310 -30 310 -20 {
lab=VSS}
N 210 0 310 0 {
lab=VSS}
N 210 -110 310 -110 {
lab=Y}
N 310 0 410 0 {
lab=VSS}
N 410 -30 410 -20 {
lab=VSS}
N 30 -240 260 -240 {
lab=C}
N 30 -320 360 -320 {
lab=B}
N 410 -440 450 -440 {
lab=VDD}
N 450 -440 450 -400 {
lab=VDD}
N 30 -160 60 -160 {
lab=D}
N 160 -400 160 -280 {
lab=A}
N 110 0 130 -0 {
lab=VSS}
C {devices/ipin.sym} 30 -320 0 0 {name=p1 lab=B}
C {devices/ipin.sym} 30 -280 0 0 {name=p2 lab=A
}
C {devices/opin.sym} 480 -110 0 0 {name=p3 lab=Y}
C {devices/iopin.sym} 470 -440 0 0 {name=p4 lab=VDD}
C {devices/iopin.sym} 480 0 0 0 {name=p5 lab=VSS
}
C {devices/ipin.sym} 30 -240 0 0 {name=p6 lab=C
}
C {devices/ipin.sym} 30 -160 0 0 {name=p7 lab=D}
C {MP.sym} 370 -400 0 0 {name=M8 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 370 -320 0 0 {name=M2 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 370 -240 0 0 {name=M3 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 370 -160 0 0 {name=M6 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 70 -60 0 0 {name=M9 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 170 -60 0 0 {name=M1 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 270 -60 0 0 {name=M4 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 370 -60 0 0 {name=M5 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
