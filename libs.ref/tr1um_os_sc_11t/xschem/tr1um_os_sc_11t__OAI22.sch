v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 350 -380 400 -380 {
lab=VDD}
N 350 -350 350 -290 {
lab=#net1}
N 350 -260 400 -260 {
lab=VDD}
N 350 -120 350 -90 {
lab=#net2}
N 80 -380 310 -380 {
lab=A1}
N 350 0 400 0 {
lab=VSS}
N 400 -60 400 0 {
lab=VSS}
N 350 -60 400 -60 {
lab=VSS}
N 260 -260 310 -260 {
lab=A2}
N 80 -60 140 -60 {
lab=A1}
N 80 -380 80 -60 {
lab=A1}
N 180 -60 230 -60 {
lab=VSS}
N 230 -60 230 0 {
lab=VSS}
N 180 0 230 0 {
lab=VSS}
N 180 -30 180 0 {
lab=VSS}
N 230 0 350 0 {
lab=VSS}
N 180 -120 180 -90 {
lab=#net2}
N 180 -120 350 -120 {
lab=#net2}
N 260 -60 310 -60 {
lab=A2}
N 260 -260 260 -60 {
lab=A2}
N 400 -380 400 -260 {
lab=VDD}
N 350 -30 350 0 {
lab=VSS}
N 560 -0 820 0 {
lab=VSS}
N 350 -450 350 -410 {
lab=VDD}
N 30 -380 80 -380 {
lab=A1}
N 30 -260 260 -260 {
lab=A2}
N 520 -320 520 -290 {lab=Y}
N 400 -450 400 -380 {lab=VDD}
N 350 -450 400 -450 {
lab=VDD}
N 520 -380 560 -380 {lab=VDD}
N 440 -380 480 -380 {lab=B2}
N 440 -380 440 -260 {lab=B2}
N 440 -260 480 -260 {lab=B2}
N 350 -120 520 -120 {lab=#net2}
N 440 -500 440 -380 {lab=B2}
N 30 -500 440 -500 {lab=B2}
N 520 -260 560 -260 {lab=VSS}
N 560 -260 560 -0 {lab=VSS}
N 400 0 560 -0 {
lab=VSS}
N 350 -230 350 -190 {lab=Y}
N 520 -230 520 -120 {lab=#net2}
N 350 -190 760 -190 {lab=Y}
N 520 -440 520 -410 {lab=#net3}
N 460 -470 480 -470 {lab=B2}
N 460 -600 460 -470 {lab=B2}
N 30 -600 460 -600 {lab=B2}
N 520 -570 520 -500 {lab=VDD}
N 560 -570 810 -570 {lab=VDD}
N 560 -470 560 -380 {lab=VDD}
N 520 -570 560 -570 {lab=VDD}
N 520 -470 560 -470 {lab=VDD}
N 560 -570 560 -470 {lab=VDD}
N 760 -320 800 -320 {lab=Y}
N 520 -350 520 -320 {lab=Y}
N 680 -260 720 -260 {lab=B2}
N 720 -600 720 -260 {lab=B2}
N 460 -600 720 -600 {lab=B2}
N 640 -320 640 -290 {lab=Y}
N 520 -320 640 -320 {lab=Y}
N 520 -120 640 -120 {lab=#net2}
N 640 -230 640 -120 {lab=#net2}
N 760 -320 760 -190 {lab=Y}
N 640 -320 760 -320 {lab=Y}
N 350 -570 520 -570 {lab=VDD}
N 350 -570 350 -450 {lab=VDD}
N 560 -260 640 -260 {lab=VSS}
C {devices/ipin.sym} 30 -380 0 0 {name=p1 lab=A1}
C {devices/ipin.sym} 30 -260 0 0 {name=p2 lab=A2
}
C {devices/opin.sym} 800 -320 0 0 {name=p3 lab=Y}
C {devices/iopin.sym} 810 -570 0 0 {name=p4 lab=VDD}
C {devices/iopin.sym} 820 0 0 0 {name=p5 lab=VSS}
C {MP.sym} 310 -380 0 0 {name=M7 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 310 -260 0 0 {name=M1 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 140 -60 0 0 {name=M2 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 310 -60 0 0 {name=M3 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 480 -380 0 0 {name=M4 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 480 -260 0 0 {name=M5 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {devices/ipin.sym} 30 -500 0 0 {name=p6 lab=B1
}
C {MP.sym} 480 -470 0 0 {name=M6 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 680 -260 0 1 {name=M8 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {devices/ipin.sym} 30 -600 0 0 {name=p7 lab=B2
}
