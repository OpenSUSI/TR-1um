v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {RSLATCH - Cross-Coupled CMOS NOR SR Latch (QB, R, S, Q, VDD, VSS)} 40 -420 0 0 0.45 0.45 {}
T {1. NOR2 Stage 1 (R, QB -> Q)} 220 -340 0 0 0.35 0.35 {}
T {2. NOR2 Stage 2 (S, Q -> QB)} 660 -340 0 0 0.35 0.35 {}
N 40 -280 320 -280 {lab=VDD}
N 40 280 320 280 {lab=VSS}
N 320 -280 480 -280 {lab=VDD}
N 320 280 480 280 {lab=VSS}
N 480 -280 720 -280 {lab=VDD}
N 480 280 720 280 {lab=VSS}
N 720 -280 880 -280 {lab=VDD}
N 720 280 880 280 {lab=VSS}
N 880 -280 1160 -280 {lab=VDD}
N 880 280 1160 280 {lab=VSS}
N 1120 -60 1160 -60 {lab=QB}
N 1120 60 1160 60 {lab=Q}
N 320 -180 340 -180 {lab=VDD}
N 320 -80 340 -80 {lab=VDD}
N 320 80 340 80 {lab=VSS}
N 320 -280 320 -210 {lab=VDD}
N 320 -150 320 -130 {lab=n2}
N 320 -130 320 -110 {lab=n2}
N 320 -130 360 -130 {lab=n2}
N 320 -50 320 0 {lab=Q}
N 320 0 320 50 {lab=Q}
N 320 110 320 280 {lab=VSS}
N 240 -180 280 -180 {lab=R}
N 240 -80 280 -80 {lab=QB}
N 240 80 280 80 {lab=R}
N 480 80 500 80 {lab=VSS}
N 320 0 480 0 {lab=Q}
N 480 0 480 50 {lab=Q}
N 480 0 520 0 {lab=Q}
N 480 110 480 280 {lab=VSS}
N 400 80 440 80 {lab=QB}
N 720 -180 740 -180 {lab=VDD}
N 720 -80 740 -80 {lab=VDD}
N 720 80 740 80 {lab=VSS}
N 720 -280 720 -210 {lab=VDD}
N 720 -150 720 -130 {lab=n1}
N 720 -130 720 -110 {lab=n1}
N 720 -130 760 -130 {lab=n1}
N 720 -50 720 0 {lab=QB}
N 720 0 720 50 {lab=QB}
N 720 110 720 280 {lab=VSS}
N 640 -180 680 -180 {lab=S}
N 640 -80 680 -80 {lab=Q}
N 640 80 680 80 {lab=S}
N 880 80 900 80 {lab=VSS}
N 720 0 880 0 {lab=QB}
N 880 0 880 50 {lab=QB}
N 880 0 920 0 {lab=QB}
N 880 110 880 280 {lab=VSS}
N 800 80 840 80 {lab=Q}
C {devices/iopin.sym} 40 -280 0 0 {name=p_vdd lab=VDD}
C {devices/iopin.sym} 40 280 0 0 {name=p_vss lab=VSS}
C {devices/ipin.sym} 40 -60 0 0 {name=p_R lab=R}
C {devices/ipin.sym} 40 60 0 0 {name=p_S lab=S}
C {devices/opin.sym} 1160 -60 0 0 {name=p_QB lab=QB}
C {devices/lab_pin.sym} 1120 -60 0 1 {name=p_QB_11 sig_type=std_logic lab=QB}
C {devices/opin.sym} 1160 60 0 0 {name=p_Q lab=Q}
C {devices/lab_pin.sym} 1120 60 0 1 {name=p_Q_12 sig_type=std_logic lab=Q}
C {MP.sym} 280 -180 0 0 {name=MP1 model=PMOS w=10.2u l=1.0u m=1}
C {devices/lab_pin.sym} 340 -180 0 0 {name=p_VDD_13 sig_type=std_logic lab=VDD}
C {MP.sym} 280 -80 0 0 {name=MP0 model=PMOS w=10.2u l=1.0u m=1}
C {devices/lab_pin.sym} 340 -80 0 0 {name=p_VDD_14 sig_type=std_logic lab=VDD}
C {MN.sym} 280 80 0 0 {name=MN1 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 340 80 0 0 {name=p_VSS_15 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 360 -130 0 0 {name=p_n2_16 sig_type=std_logic lab=n2}
C {devices/lab_pin.sym} 240 -180 0 1 {name=p_R_17 sig_type=std_logic lab=R}
C {devices/lab_pin.sym} 240 -80 0 1 {name=p_QB_18 sig_type=std_logic lab=QB}
C {devices/lab_pin.sym} 240 80 0 1 {name=p_R_19 sig_type=std_logic lab=R}
C {MN.sym} 440 80 0 0 {name=MN0 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 500 80 0 0 {name=p_VSS_20 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 520 0 0 0 {name=p_Q_21 sig_type=std_logic lab=Q}
C {devices/lab_pin.sym} 400 80 0 1 {name=p_QB_22 sig_type=std_logic lab=QB}
C {MP.sym} 680 -180 0 0 {name=MP2 model=PMOS w=10.2u l=1.0u m=1}
C {devices/lab_pin.sym} 740 -180 0 0 {name=p_VDD_23 sig_type=std_logic lab=VDD}
C {MP.sym} 680 -80 0 0 {name=MP3 model=PMOS w=10.2u l=1.0u m=1}
C {devices/lab_pin.sym} 740 -80 0 0 {name=p_VDD_24 sig_type=std_logic lab=VDD}
C {MN.sym} 680 80 0 0 {name=MN2 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 740 80 0 0 {name=p_VSS_25 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 760 -130 0 0 {name=p_n1_26 sig_type=std_logic lab=n1}
C {devices/lab_pin.sym} 640 -180 0 1 {name=p_S_27 sig_type=std_logic lab=S}
C {devices/lab_pin.sym} 640 -80 0 1 {name=p_Q_28 sig_type=std_logic lab=Q}
C {devices/lab_pin.sym} 640 80 0 1 {name=p_S_29 sig_type=std_logic lab=S}
C {MN.sym} 840 80 0 0 {name=MN3 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 900 80 0 0 {name=p_VSS_30 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 920 0 0 0 {name=p_QB_31 sig_type=std_logic lab=QB}
C {devices/lab_pin.sym} 800 80 0 1 {name=p_Q_32 sig_type=std_logic lab=Q}
