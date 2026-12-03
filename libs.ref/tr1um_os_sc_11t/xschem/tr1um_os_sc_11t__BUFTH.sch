v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 400 -210 420 -210 {
lab=VDD}
N 400 -160 420 -160 {
lab=VDD}
N 100 -160 120 -160 {
lab=VDD}
N 400 -60 420 -60 {
lab=VSS}
N 420 -60 420 -10 {
lab=VSS}
N 400 -10 420 -10 {
lab=VSS}
N 100 -60 120 -60 {
lab=VSS}
N 120 40 120 85 {
lab=VSS}
N 350 -60 360 -60 {
lab=#net1}
N 50 -60 60 -60 {
lab=A}
N 30 -110 50 -110 {
lab=A}
N 50 -160 60 -160 {
lab=A}
N 50 -110 50 -60 {
lab=A}
N 400 -10 400 85 {
lab=VSS}
N 350 -160 360 -160 {
lab=#net1}
N 420 -210 420 -160 {
lab=VDD}
N 100 -210 100 -190 {
lab=#net2}
N 400 -210 400 -190 {
lab=VDD}
N 400 -110 450 -110 {
lab=Y}
N 400 -110 400 -90 {
lab=Y}
N 400 -30 400 -10 {
lab=VSS}
N 100 -10 100 10 {
lab=#net3}
N 50 -160 50 -110 {
lab=A}
N 400 -130 400 -110 {
lab=Y}
N 100 -235 100 -210 {lab=#net2}
N 50 -265 50 -160 {lab=A}
N 50 -265 60 -265 {lab=A}
N 50 -60 50 40 {lab=A}
N 50 40 60 40 {lab=A}
N 100 70 100 85 {lab=VSS}
N 400 85 455 85 {lab=VSS}
N 100 85 120 85 {lab=VSS}
N 100 40 120 40 {lab=VSS}
N 120 -60 120 40 {
lab=VSS}
N 100 -315 100 -295 {lab=VDD}
N 400 -315 450 -315 {lab=VDD}
N 120 -265 120 -160 {lab=VDD}
N 100 -315 120 -315 {lab=VDD}
N 100 -265 120 -265 {lab=VDD}
N 120 -315 120 -265 {lab=VDD}
N 100 -110 100 -90 {lab=#net1}
N 225 -210 225 -190 {lab=#net2}
N 100 -210 225 -210 {lab=#net2}
N 225 -235 225 -210 {lab=#net2}
N 225 -10 225 10 {lab=#net3}
N 100 -10 225 -10 {lab=#net3}
N 100 -30 100 -10 {
lab=#net3}
N 225 -30 225 -10 {lab=#net3}
N 100 -130 100 -110 {lab=#net1}
N 265 -160 275 -160 {lab=#net1}
N 275 -110 350 -110 {lab=#net1}
N 265 -60 275 -60 {lab=#net1}
N 275 -265 275 -160 {lab=#net1}
N 265 -265 275 -265 {lab=#net1}
N 275 -60 275 40 {lab=#net1}
N 265 40 275 40 {lab=#net1}
N 120 -160 225 -160 {lab=VDD}
N 120 40 225 40 {lab=VSS}
N 225 -295 300 -295 {lab=VSS}
N 300 -130 300 85 {lab=VSS}
N 120 85 300 85 {lab=VSS}
N 225 -130 300 -130 {lab=VSS}
N 300 -295 300 -130 {lab=VSS}
N 225 -90 325 -90 {lab=VDD}
N 325 -315 325 -90 {lab=VDD}
N 120 -315 325 -315 {lab=VDD}
N 225 70 325 70 {lab=VDD}
N 325 -90 325 70 {lab=VDD}
N 120 -265 225 -265 {lab=VDD}
N 120 -60 225 -60 {lab=VSS}
N 275 -110 275 -60 {lab=#net1}
N 100 -110 275 -110 {lab=#net1}
N 275 -160 275 -110 {lab=#net1}
N 350 -110 350 -60 {lab=#net1}
N 350 -160 350 -110 {lab=#net1}
N 400 -315 400 -210 {lab=VDD}
N 325 -315 400 -315 {lab=VDD}
N 300 85 400 85 {lab=VSS}
C {devices/ipin.sym} 30 -110 0 0 {name=p1 lab=A}
C {devices/opin.sym} 450 -110 0 0 {name=p2 lab=Y}
C {devices/iopin.sym} 450 -315 0 0 {name=p3 lab=VDD}
C {devices/iopin.sym} 455 85 0 0 {name=p5 lab=VSS}
C {MP.sym} 60 -160 0 0 {name=M7 model=PMOS w=5.1u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 360 -160 0 0 {name=M1 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 60 -60 0 0 {name=M3 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 360 -60 0 0 {name=M2 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 60 -265 0 0 {name=M4 model=PMOS w=5.1u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 60 40 0 0 {name=M5 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 265 -160 0 1 {name=M6 model=PMOS w=5.1u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 265 -60 0 1 {name=M8 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 265 -265 0 1 {name=M9 model=PMOS w=5.1u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 265 40 0 1 {name=M10 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
