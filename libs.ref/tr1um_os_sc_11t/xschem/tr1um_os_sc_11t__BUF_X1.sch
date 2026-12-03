v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 200 -210 220 -210 {
lab=VDD}
N 200 -160 220 -160 {
lab=VDD}
N 100 -160 120 -160 {
lab=VDD}
N 200 -60 220 -60 {
lab=GND}
N 220 -60 220 -10 {
lab=GND}
N 200 -10 220 -10 {
lab=GND}
N 100 -60 120 -60 {
lab=GND}
N 120 -60 120 -10 {
lab=GND}
N 100 -10 120 -10 {
lab=GND}
N 150 -60 160 -60 {
lab=#net1}
N 50 -60 60 -60 {
lab=A}
N 30 -110 50 -110 {
lab=A}
N 100 -110 100 -90 {
lab=#net1}
N 50 -160 60 -160 {
lab=A}
N 50 -110 50 -60 {
lab=A}
N 100 -210 120 -210 {
lab=VDD}
N 100 -10 100 0 {
lab=GND}
N 200 -10 200 0 {
lab=GND}
N 150 -160 160 -160 {
lab=#net1}
N 150 -110 150 -60 {
lab=#net1}
N 220 -210 220 -160 {
lab=VDD}
N 120 -210 120 -160 {
lab=VDD}
N 100 -210 100 -190 {
lab=VDD}
N 200 -210 200 -190 {
lab=VDD}
N 200 -110 250 -110 {
lab=Y}
N 100 -110 150 -110 {
lab=#net1}
N 200 -220 250 -220 {
lab=VDD}
N 200 -110 200 -90 {
lab=Y}
N 200 0 250 -0 {
lab=GND}
N 200 -220 200 -210 {
lab=VDD}
N 200 -30 200 -10 {
lab=GND}
N 100 -30 100 -10 {
lab=GND}
N 50 -160 50 -110 {
lab=A}
N 100 -220 100 -210 {
lab=VDD}
N 100 0 200 0 {
lab=GND}
N 200 -130 200 -110 {
lab=Y}
N 100 -130 100 -110 {
lab=#net1}
N 150 -160 150 -110 {
lab=#net1}
N 100 -220 200 -220 {
lab=VDD}
C {devices/ipin.sym} 30 -110 0 0 {name=p1 lab=A}
C {devices/opin.sym} 250 -110 0 0 {name=p2 lab=Y}
C {devices/iopin.sym} 250 -220 0 0 {name=p3 lab=VDD}
C {devices/iopin.sym} 250 0 0 0 {name=p5 lab=VSS}
C {MP.sym} 60 -160 0 0 {name=M7 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 160 -160 0 0 {name=M1 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 60 -60 0 0 {name=M3 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 160 -60 0 0 {name=M2 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
