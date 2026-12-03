v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 50 -420 90 -420 {
lab=B}
N 470 -290 520 -290 {
lab=#net1}
N 560 -390 560 -330 {
lab=Y}
N 790 -330 790 -290 {
lab=Y}
N 560 -190 560 -170 {
lab=#net2}
N 790 -190 790 -150 {
lab=#net2}
N 790 -290 900 -290 {
lab=Y}
N 130 -470 130 -450 {
lab=VDD}
N 290 -520 560 -520 {
lab=VDD}
N 560 -480 560 -450 {
lab=VDD}
N 50 -520 130 -520 {
lab=VDD}
N 130 -70 130 -40 {
lab=GND}
N 50 -40 130 -40 {
lab=GND}
N 130 -40 560 -40 {
lab=GND}
N 560 -70 560 -40 {
lab=GND}
N 560 -40 790 -40 {
lab=GND}
N 790 -60 790 -40 {
lab=GND}
N 210 -420 250 -420 {
lab=A}
N 50 -140 90 -140 {
lab=A}
N 50 -240 90 -240 {
lab=B}
N 710 -460 750 -460 {
lab=B}
N 710 -360 750 -360 {
lab=A}
N 710 -120 750 -120 {
lab=A}
N 480 -140 520 -140 {
lab=B}
N 130 -420 180 -420 {
lab=VDD}
N 180 -470 180 -420 {
lab=VDD}
N 130 -470 180 -470 {
lab=VDD}
N 130 -140 180 -140 {
lab=GND}
N 180 -140 180 -70 {
lab=GND}
N 130 -70 180 -70 {
lab=GND}
N 790 -360 820 -360 {
lab=VDD}
N 560 -420 590 -420 {
lab=VDD}
N 590 -480 590 -420 {
lab=VDD}
N 560 -480 590 -480 {
lab=VDD}
N 560 -140 600 -140 {
lab=GND}
N 600 -140 600 -70 {
lab=GND}
N 560 -70 600 -70 {
lab=GND}
N 790 -60 840 -60 {
lab=GND}
N 790 -120 840 -120 {
lab=GND}
N 130 -210 130 -170 {
lab=#net3}
N 130 -290 130 -270 {
lab=#net1}
N 290 -290 470 -290 {
lab=#net1}
N 290 -390 290 -290 {
lab=#net1}
N 290 -470 290 -450 {
lab=VDD}
N 290 -420 330 -420 {
lab=VDD}
N 330 -470 330 -420 {
lab=VDD}
N 290 -470 330 -470 {
lab=VDD}
N 470 -420 470 -290 {
lab=#net1}
N 470 -420 520 -420 {
lab=#net1}
N 840 -120 840 -60 {
lab=GND}
N 560 -190 790 -190 {
lab=#net2}
N 560 -330 560 -320 {
lab=Y}
N 560 -520 790 -520 {
lab=VDD}
N 790 -510 790 -490 {
lab=VDD}
N 790 -430 790 -390 {
lab=#net4}
N 790 -460 820 -460 {
lab=VDD}
N 820 -460 820 -360 {
lab=VDD}
N 820 -510 820 -460 {
lab=VDD}
N 790 -510 820 -510 {
lab=VDD}
N 660 -330 660 -290 {
lab=Y}
N 560 -330 660 -330 {
lab=Y}
N 560 -290 600 -290 {
lab=GND}
N 600 -290 600 -140 {
lab=GND}
N 130 -240 180 -240 {
lab=GND}
N 180 -240 180 -140 {
lab=GND}
N 660 -290 790 -290 {
lab=Y}
N 130 -520 130 -470 {
lab=VDD}
N 130 -110 130 -70 {
lab=GND}
N 560 -520 560 -480 {
lab=VDD}
N 560 -110 560 -70 {
lab=GND}
N 790 -90 790 -60 {
lab=GND}
N 130 -390 130 -290 {
lab=#net1}
N 130 -290 290 -290 {
lab=#net1}
N 130 -520 290 -520 {
lab=VDD}
N 290 -520 290 -470 {
lab=VDD}
N 560 -260 560 -190 {
lab=#net2}
N 790 -520 790 -510 {
lab=VDD}
C {lab_wire.sym} 80 -420 0 0 {name=p2 sig_type=std_logic lab=B
}
C {lab_wire.sym} 240 -420 0 0 {name=p3 sig_type=std_logic lab=A}
C {lab_wire.sym} 730 -360 0 0 {name=p5 sig_type=std_logic lab=A}
C {lab_wire.sym} 730 -120 0 0 {name=p6 sig_type=std_logic lab=A}
C {lab_wire.sym} 730 -460 0 0 {name=p8 sig_type=std_logic lab=B
}
C {lab_wire.sym} 500 -140 0 0 {name=p9 sig_type=std_logic lab=B
}
C {devices/iopin.sym} 50 -520 2 0 {name=p10 lab=VDD}
C {devices/iopin.sym} 50 -40 2 0 {name=p11 lab=VSS}
C {devices/ipin.sym} 50 -140 0 0 {name=p12 lab=A}
C {devices/ipin.sym} 50 -240 0 0 {name=p13 lab=B}
C {devices/opin.sym} 900 -290 0 0 {name=p14 lab=Y}
C {MP.sym} 90 -420 0 0 {name=M10 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 250 -420 0 0 {name=M1 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 520 -420 0 0 {name=M2 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 750 -460 0 0 {name=M3 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MP.sym} 750 -360 0 0 {name=M4 model=PMOS w=10.2u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 90 -240 0 0 {name=M11 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 90 -140 0 0 {name=M5 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 520 -290 0 0 {name=M6 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 520 -140 0 0 {name=M7 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
C {MN.sym} 750 -120 0 0 {name=M8 model=NMOS w=3.4u l=1u m=1 as=0 ad=0 ps=0 pd=0 nrd=0 nrs=0 spiceprefix=X}
