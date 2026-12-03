v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 560 -420 620 -420 {
lab=VDD}
N 400 -420 400 -410 {
lab=VDD}
N 400 -350 400 -330 {
lab=#net1}
N 460 -300 460 -220 {
lab=VDD}
N 400 -300 460 -300 {
lab=VDD}
N 400 -380 460 -380 {
lab=VDD}
N 400 -270 400 -250 {
lab=#net2}
N 400 -220 460 -220 {
lab=VDD}
N 560 -140 560 -130 {
lab=Y}
N 580 -220 580 -180 {
lab=VDD}
N 560 -220 580 -220 {
lab=VDD}
N 560 0 620 0 {
lab=VSS}
N 560 -140 620 -140 {
lab=Y}
N 560 -100 580 -100 {
lab=VSS}
N 580 -100 580 -60 {
lab=VSS}
N 560 -60 580 -60 {
lab=VSS}
N 560 -180 580 -180 {
lab=VDD}
N 510 -180 520 -180 {
lab=#net3}
N 510 -140 510 -100 {
lab=#net3}
N 510 -100 520 -100 {
lab=#net3}
N 470 -140 470 -120 {
lab=#net3}
N 470 -30 470 0 {
lab=VSS}
N 470 -90 490 -90 {
lab=VSS}
N 490 -90 490 -30 {
lab=VSS}
N 470 -30 490 -30 {
lab=VSS}
N 380 -140 380 -120 {
lab=#net3}
N 290 -140 290 -120 {
lab=#net3}
N 290 -40 290 0 {
lab=VSS}
N 290 -90 310 -90 {
lab=VSS}
N 310 -90 310 -40 {
lab=VSS}
N 290 -40 310 -40 {
lab=VSS}
N 200 -140 200 -120 {
lab=#net3}
N 200 -40 200 0 {
lab=VSS}
N 200 -90 220 -90 {
lab=VSS}
N 220 -90 220 -40 {
lab=VSS}
N 200 -40 220 -40 {
lab=VSS}
N 240 -220 360 -220 {
lab=C}
N 110 -40 110 0 {
lab=VSS}
N 110 0 200 0 {
lab=VSS}
N 110 -90 130 -90 {
lab=VSS}
N 130 -90 130 -40 {
lab=VSS}
N 110 -40 130 -40 {
lab=VSS}
N 110 -140 110 -120 {
lab=#net3}
N 470 -140 510 -140 {
lab=#net3}
N 60 -90 70 -90 {
lab=C}
N 380 -60 380 -50 {
lab=#net4}
N 380 -50 400 -50 {
lab=#net4}
N 330 -160 420 -160 {
lab=D}
N 150 -250 150 -90 {
lab=A}
N 150 -90 160 -90 {
lab=A}
N 330 -90 340 -90 {
lab=D}
N 330 -160 330 -90 {
lab=D}
N 240 -90 250 -90 {
lab=C}
N 240 -220 240 -90 {
lab=C}
N 560 -60 560 0 {
lab=VSS}
N 560 -220 560 -210 {
lab=VDD}
N 420 -160 420 -90 {
lab=D}
N 420 -90 430 -90 {
lab=D}
N 150 -380 360 -380 {
lab=A}
N 30 -250 150 -250 {
lab=A}
N 60 -300 360 -300 {
lab=C}
N 60 -300 60 -90 {
lab=C}
N 30 -300 60 -300 {
lab=C}
N 410 -170 410 -90 {
lab=VDD}
N 410 -170 460 -170 {
lab=VDD}
N 460 -220 460 -170 {
lab=VDD}
N 380 -90 410 -90 {
lab=VDD}
N 400 -190 400 -50 {
lab=#net4}
N 400 -420 460 -420 {
lab=VDD}
N 460 -380 460 -300 {
lab=VDD}
N 460 -420 460 -380 {
lab=VDD}
N 560 -420 560 -220 {
lab=VDD}
N 560 -150 560 -140 {
lab=Y}
N 560 -70 560 -60 {
lab=VSS}
N 380 -140 470 -140 {
lab=#net3}
N 290 0 470 0 {
lab=VSS}
N 470 -60 470 -30 {
lab=VSS}
N 290 -140 380 -140 {
lab=#net3}
N 200 -140 290 -140 {
lab=#net3}
N 200 0 290 0 {
lab=VSS}
N 290 -60 290 -40 {
lab=VSS}
N 110 -140 200 -140 {
lab=#net3}
N 200 -60 200 -40 {
lab=VSS}
N 110 -60 110 -40 {
lab=VSS}
N 510 -180 510 -140 {
lab=#net3}
N 30 -160 330 -160 {
lab=D}
N 30 -220 240 -220 {
lab=C}
N 470 0 560 0 {
lab=VSS}
N 150 -380 150 -250 {
lab=A}
N 460 -420 560 -420 {
lab=VDD}
C {devices/ipin.sym} 30 -250 0 0 {name=p1 lab=A}
C {devices/ipin.sym} 30 -300 0 0 {name=p2 lab=B}
C {devices/opin.sym} 620 -140 0 0 {name=p3 lab=Y}
C {devices/iopin.sym} 620 -420 0 0 {name=p4 lab=VDD}
C {devices/iopin.sym} 620 0 0 0 {name=p5 lab=VSS}
C {devices/ipin.sym} 30 -220 0 0 {name=p6 lab=C}
C {devices/ipin.sym} 30 -160 0 0 {name=p7 lab=D}
C {MP.sym} 360 -380 0 0 {name=M10 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 360 -300 0 0 {name=M2 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 360 -220 0 0 {name=M3 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 520 -180 0 0 {name=M7 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 340 -90 0 0 {name=M9 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 70 -90 0 0 {name=M11 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 160 -90 0 0 {name=M1 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 250 -90 0 0 {name=M4 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 430 -90 0 0 {name=M5 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 520 -100 0 0 {name=M6 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
