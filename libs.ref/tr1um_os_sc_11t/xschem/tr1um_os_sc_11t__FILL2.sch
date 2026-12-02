v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 100 -110 120 -110 {
lab=VSS}
N 120 -110 120 -60 {
lab=VSS}
N 100 -60 120 -60 {
lab=VSS}
N 100 -60 100 -50 {
lab=VSS}
N 100 -260 100 -240 {
lab=VDD}
N 100 -270 100 -260 {
lab=VDD}
N 100 -80 100 -60 {
lab=VSS}
N 30 -110 60 -110 {lab=VDD}
N 30 -170 30 -110 {lab=VDD}
N 80 -260 100 -260 {lab=VDD}
N 140 -210 160 -210 {lab=VSS}
N 160 -150 160 -60 {lab=VSS}
N 120 -60 160 -60 {lab=VSS}
N 80 -210 100 -210 {lab=VDD}
N 80 -260 80 -210 {lab=VDD}
N 30 -260 80 -260 {lab=VDD}
N 100 -150 100 -140 {lab=VSS}
N 100 -150 160 -150 {lab=VSS}
N 160 -210 160 -150 {lab=VSS}
N 100 -180 100 -170 {lab=VDD}
N 30 -170 100 -170 {lab=VDD}
N 30 -260 30 -170 {lab=VDD}
C {devices/iopin.sym} 100 -50 1 0 {name=p3 lab=VSS}
C {devices/iopin.sym} 100 -270 3 0 {name=p4 lab=VDD}
C {MP.sym} 140 -210 0 1 {name=M7 model=PMOS w=15.8u l=3.2u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 60 -110 0 0 {name=M2 model=NMOS w=13.1u l=3.2u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
