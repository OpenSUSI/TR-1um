v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 100 -160 100 -140 {
lab=Y}
N 100 -160 140 -160 {
lab=Y}
N 50 -210 60 -210 {
lab=A}
N 50 -160 50 -110 {
lab=A}
N 50 -110 60 -110 {
lab=A}
N 100 -260 120 -260 {
lab=VDD}
N 100 -210 120 -210 {
lab=VDD}
N 100 -110 120 -110 {
lab=VSS}
N 120 -110 120 -60 {
lab=VSS}
N 100 -60 120 -60 {
lab=VSS}
N 30 -160 50 -160 {
lab=A}
N 100 -60 100 -50 {
lab=VSS}
N 100 -260 100 -240 {
lab=VDD}
N 120 -260 120 -210 {
lab=VDD}
N 100 -180 100 -160 {
lab=Y}
N 100 -270 100 -260 {
lab=VDD}
N 100 -80 100 -60 {
lab=VSS}
N 50 -210 50 -160 {
lab=A}
C {devices/ipin.sym} 30 -160 0 0 {name=p1 lab=A}
C {devices/opin.sym} 140 -160 0 0 {name=p2 lab=Y}
C {devices/iopin.sym} 100 -50 1 0 {name=p3 lab=VSS}
C {devices/iopin.sym} 100 -270 3 0 {name=p4 lab=VDD}
C {MP.sym} 60 -210 0 0 {name=M7 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 60 -110 0 0 {name=M2 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
