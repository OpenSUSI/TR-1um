v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {MUXDFFRB - Positive-Edge Muxed D Flip-Flop with Active-Low Async Reset (CK, A, B, S, RSTB, QB, Q, VDD, VSS)} 40 -420 0 0 0.45 0.45 {}
T {1. Clock & Select Buffers} 160 -340 0 0 0.35 0.35 {}
T {2. Input 2:1 Mux & Inverter} 680 -340 0 0 0.35 0.35 {}
T {3. Master Latch (CK=0 Transparent)} 1340 -340 0 0 0.35 0.35 {}
T {4. Slave Latch & Async Reset (CK=1 Transparent)} 1980 -340 0 0 0.35 0.35 {}
T {5. Output Buffer} 2640 -340 0 0 0.35 0.35 {}
N 40 -280 220 -280 {lab=VDD}
N 40 280 220 280 {lab=VSS}
N 220 -280 400 -280 {lab=VDD}
N 220 280 400 280 {lab=VSS}
N 400 -280 580 -280 {lab=VDD}
N 400 280 580 280 {lab=VSS}
N 580 -280 800 -280 {lab=VDD}
N 580 280 800 280 {lab=VSS}
N 800 -280 1000 -280 {lab=VDD}
N 800 280 1000 280 {lab=VSS}
N 1000 -280 1200 -280 {lab=VDD}
N 1000 280 1200 280 {lab=VSS}
N 1200 -280 1420 -280 {lab=VDD}
N 1200 280 1420 280 {lab=VSS}
N 1420 -280 1620 -280 {lab=VDD}
N 1420 280 1620 280 {lab=VSS}
N 1620 -280 1820 -280 {lab=VDD}
N 1620 280 1820 280 {lab=VSS}
N 1820 -280 2300 -280 {lab=VDD}
N 1820 280 2300 280 {lab=VSS}
N 2300 -280 2520 -280 {lab=VDD}
N 2300 280 2520 280 {lab=VSS}
N 2520 -280 2720 -280 {lab=VDD}
N 2520 280 2720 280 {lab=VSS}
N 2720 -280 2860 -280 {lab=VDD}
N 2720 280 2860 280 {lab=VSS}
N 2820 -60 2860 -60 {lab=QB}
N 2820 60 2860 60 {lab=Q}
N 220 -100 240 -100 {lab=VDD}
N 220 100 240 100 {lab=VSS}
N 220 -280 220 -130 {lab=VDD}
N 220 130 220 280 {lab=VSS}
N 220 -70 220 0 {lab=CKB}
N 220 0 220 70 {lab=CKB}
N 220 0 260 0 {lab=CKB}
N 180 -100 180 0 {lab=CK}
N 180 0 180 100 {lab=CK}
N 140 0 180 0 {lab=CK}
N 400 -100 420 -100 {lab=VDD}
N 400 100 420 100 {lab=VSS}
N 400 -280 400 -130 {lab=VDD}
N 400 130 400 280 {lab=VSS}
N 400 -70 400 0 {lab=CKP}
N 400 0 400 70 {lab=CKP}
N 400 0 440 0 {lab=CKP}
N 360 -100 360 0 {lab=CKB}
N 360 0 360 100 {lab=CKB}
N 320 0 360 0 {lab=CKB}
N 580 -100 600 -100 {lab=VDD}
N 580 100 600 100 {lab=VSS}
N 580 -280 580 -130 {lab=VDD}
N 580 130 580 280 {lab=VSS}
N 580 -70 580 0 {lab=n10}
N 580 0 580 70 {lab=n10}
N 580 0 620 0 {lab=n10}
N 540 -100 540 0 {lab=S}
N 540 0 540 100 {lab=S}
N 500 0 540 0 {lab=S}
N 800 -180 820 -180 {lab=VDD}
N 800 -80 820 -80 {lab=VDD}
N 800 80 820 80 {lab=VSS}
N 800 180 820 180 {lab=VSS}
N 800 -280 800 -210 {lab=VDD}
N 800 -150 800 -130 {lab=n4}
N 800 -130 800 -110 {lab=n4}
N 800 -130 840 -130 {lab=n4}
N 800 -50 840 -50 {lab=n3}
N 800 50 840 50 {lab=n4}
N 800 110 840 110 {lab=n3}
N 800 150 840 150 {lab=n4}
N 800 210 800 280 {lab=VSS}
N 720 -180 760 -180 {lab=A}
N 720 -80 760 -80 {lab=S}
N 720 80 760 80 {lab=n10}
N 720 180 760 180 {lab=A}
N 1000 -180 1020 -180 {lab=VDD}
N 1000 -80 1020 -80 {lab=VDD}
N 1000 80 1020 80 {lab=VSS}
N 1000 180 1020 180 {lab=VSS}
N 1000 -280 1000 -210 {lab=VDD}
N 1000 -150 1000 -130 {lab=n2}
N 1000 -130 1000 -110 {lab=n2}
N 1000 -130 1040 -130 {lab=n2}
N 1000 -50 1000 0 {lab=n3}
N 1000 0 1000 50 {lab=n3}
N 1000 0 1040 0 {lab=n3}
N 1000 110 1000 130 {lab=n2}
N 1000 130 1000 150 {lab=n2}
N 1000 130 1040 130 {lab=n2}
N 1000 210 1000 280 {lab=VSS}
N 920 -180 960 -180 {lab=B}
N 920 -80 960 -80 {lab=n10}
N 920 80 960 80 {lab=S}
N 920 180 960 180 {lab=B}
N 1200 -100 1220 -100 {lab=VDD}
N 1200 100 1220 100 {lab=VSS}
N 1200 -280 1200 -130 {lab=VDD}
N 1200 130 1200 280 {lab=VSS}
N 1200 -70 1200 0 {lab=n1}
N 1200 0 1200 70 {lab=n1}
N 1200 0 1240 0 {lab=n1}
N 1160 -100 1160 0 {lab=n3}
N 1160 0 1160 100 {lab=n3}
N 1120 0 1160 0 {lab=n3}
N 1420 -180 1440 -180 {lab=VDD}
N 1420 -80 1440 -80 {lab=VDD}
N 1420 80 1440 80 {lab=VSS}
N 1420 180 1440 180 {lab=VSS}
N 1420 -280 1420 -210 {lab=VDD}
N 1420 -150 1420 -130 {lab=n11}
N 1420 -130 1420 -110 {lab=n11}
N 1420 -130 1460 -130 {lab=n11}
N 1420 -50 1420 0 {lab=n8}
N 1420 0 1420 50 {lab=n8}
N 1420 0 1460 0 {lab=n8}
N 1420 110 1420 130 {lab=n9}
N 1420 130 1420 150 {lab=n9}
N 1420 130 1460 130 {lab=n9}
N 1420 210 1420 280 {lab=VSS}
N 1340 -180 1380 -180 {lab=n1}
N 1340 -80 1380 -80 {lab=CKP}
N 1340 80 1380 80 {lab=CKB}
N 1340 180 1380 180 {lab=n1}
N 1620 -100 1640 -100 {lab=VDD}
N 1620 100 1640 100 {lab=VSS}
N 1620 -280 1620 -130 {lab=VDD}
N 1620 130 1620 280 {lab=VSS}
N 1620 -70 1620 0 {lab=QM}
N 1620 0 1620 70 {lab=QM}
N 1620 0 1660 0 {lab=QM}
N 1580 -100 1580 0 {lab=n8}
N 1580 0 1580 100 {lab=n8}
N 1540 0 1580 0 {lab=n8}
N 1820 -180 1840 -180 {lab=VDD}
N 1820 -80 1840 -80 {lab=VDD}
N 1820 80 1840 80 {lab=VSS}
N 1820 180 1840 180 {lab=VSS}
N 1820 -280 1820 -210 {lab=VDD}
N 1820 -150 1820 -130 {lab=n7}
N 1820 -130 1820 -110 {lab=n7}
N 1820 -130 1860 -130 {lab=n7}
N 1820 -50 1820 0 {lab=n8}
N 1820 0 1820 50 {lab=n8}
N 1820 0 1860 0 {lab=n8}
N 1820 110 1820 130 {lab=n7}
N 1820 130 1820 150 {lab=n7}
N 1820 130 1860 130 {lab=n7}
N 1820 210 1820 280 {lab=VSS}
N 1740 -180 1780 -180 {lab=QM}
N 1740 -80 1780 -80 {lab=CKB}
N 1740 80 1780 80 {lab=CKP}
N 1740 180 1780 180 {lab=QM}
N 2020 -80 2040 -80 {lab=VDD}
N 2120 80 2140 80 {lab=VSS}
N 1940 -80 1980 -80 {lab=CKB}
N 2040 80 2080 80 {lab=CKP}
N 2020 -110 2060 -110 {lab=QM}
N 2020 -50 2060 -50 {lab=QS}
N 2120 50 2160 50 {lab=QM}
N 2120 110 2160 110 {lab=QS}
N 2300 -180 2320 -180 {lab=VDD}
N 2300 -80 2320 -80 {lab=VDD}
N 2300 80 2320 80 {lab=VSS}
N 2300 180 2320 180 {lab=VSS}
N 2300 -280 2300 -210 {lab=VDD}
N 2300 -110 2340 -110 {lab=VDD}
N 2300 -150 2350 -150 {lab=QB}
N 2300 -50 2350 -50 {lab=QB}
N 2300 50 2350 50 {lab=QB}
N 2350 0 2350 50 {lab=QB}
N 2350 0 2390 0 {lab=QB}
N 2300 110 2300 130 {lab=n5}
N 2300 130 2300 150 {lab=n5}
N 2300 130 2340 130 {lab=n5}
N 2300 210 2300 280 {lab=VSS}
N 2220 -180 2260 -180 {lab=QS}
N 2220 -80 2260 -80 {lab=RSTB}
N 2220 80 2260 80 {lab=RSTB}
N 2220 180 2260 180 {lab=QS}
N 2520 -180 2540 -180 {lab=VDD}
N 2520 -80 2540 -80 {lab=VDD}
N 2520 80 2540 80 {lab=VSS}
N 2520 180 2540 180 {lab=VSS}
N 2520 -280 2520 -210 {lab=VDD}
N 2520 -150 2520 -130 {lab=n6}
N 2520 -130 2520 -110 {lab=n6}
N 2520 -130 2560 -130 {lab=n6}
N 2520 -50 2520 0 {lab=QS}
N 2520 0 2520 50 {lab=QS}
N 2520 0 2560 0 {lab=QS}
N 2520 110 2520 130 {lab=n6}
N 2520 130 2520 150 {lab=n6}
N 2520 130 2560 130 {lab=n6}
N 2520 210 2520 280 {lab=VSS}
N 2440 -180 2480 -180 {lab=QB}
N 2440 -80 2480 -80 {lab=CKP}
N 2440 80 2480 80 {lab=CKB}
N 2440 180 2480 180 {lab=QB}
N 2720 -100 2740 -100 {lab=VDD}
N 2720 100 2740 100 {lab=VSS}
N 2720 -280 2720 -130 {lab=VDD}
N 2720 130 2720 280 {lab=VSS}
N 2720 -70 2720 0 {lab=Q}
N 2720 0 2720 70 {lab=Q}
N 2720 0 2760 0 {lab=Q}
N 2680 -100 2680 0 {lab=QB}
N 2680 0 2680 100 {lab=QB}
N 2640 0 2680 0 {lab=QB}
N 2350 -150 2350 -50 {lab=QB}
N 2350 -50 2350 0 {lab=QB}
C {devices/iopin.sym} 40 -280 0 0 {name=p_vdd lab=VDD}
C {devices/iopin.sym} 40 280 0 0 {name=p_vss lab=VSS}
C {devices/ipin.sym} 40 -120 0 0 {name=p_CK lab=CK}
C {devices/ipin.sym} 40 -40 0 0 {name=p_A lab=A}
C {devices/ipin.sym} 40 40 0 0 {name=p_B lab=B}
C {devices/ipin.sym} 40 120 0 0 {name=p_S lab=S}
C {devices/ipin.sym} 40 200 0 0 {name=p_RSTB lab=RSTB}
C {devices/opin.sym} 2860 -60 0 0 {name=p_QB lab=QB}
C {devices/lab_pin.sym} 2820 -60 0 1 {name=p_QB_11 sig_type=std_logic lab=QB}
C {devices/opin.sym} 2860 60 0 0 {name=p_Q lab=Q}
C {devices/lab_pin.sym} 2820 60 0 1 {name=p_Q_12 sig_type=std_logic lab=Q}
C {MP.sym} 180 -100 0 0 {name=MP5 model=PMOS w=10.4u l=1.0u m=1}
C {devices/lab_pin.sym} 240 -100 0 0 {name=p_VDD_13 sig_type=std_logic lab=VDD}
C {MN.sym} 180 100 0 0 {name=MN11 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 240 100 0 0 {name=p_VSS_14 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 260 0 0 0 {name=p_CKB_15 sig_type=std_logic lab=CKB}
C {devices/lab_pin.sym} 140 0 0 1 {name=p_CK_16 sig_type=std_logic lab=CK}
C {MP.sym} 360 -100 0 0 {name=MP6 model=PMOS w=10.4u l=1.0u m=1}
C {devices/lab_pin.sym} 420 -100 0 0 {name=p_VDD_17 sig_type=std_logic lab=VDD}
C {MN.sym} 360 100 0 0 {name=MN12 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 420 100 0 0 {name=p_VSS_18 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 440 0 0 0 {name=p_CKP_19 sig_type=std_logic lab=CKP}
C {devices/lab_pin.sym} 320 0 0 1 {name=p_CKB_20 sig_type=std_logic lab=CKB}
C {MP.sym} 540 -100 0 0 {name=MP0 model=PMOS w=5.2u l=1.0u m=1}
C {devices/lab_pin.sym} 600 -100 0 0 {name=p_VDD_21 sig_type=std_logic lab=VDD}
C {MN.sym} 540 100 0 0 {name=MN18 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 600 100 0 0 {name=p_VSS_22 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 620 0 0 0 {name=p_n10_23 sig_type=std_logic lab=n10}
C {devices/lab_pin.sym} 500 0 0 1 {name=p_S_24 sig_type=std_logic lab=S}
C {MP.sym} 760 -180 0 0 {name=MP15 model=PMOS w=5.2u l=1.0u m=1}
C {devices/lab_pin.sym} 820 -180 0 0 {name=p_VDD_25 sig_type=std_logic lab=VDD}
C {MP.sym} 760 -80 0 0 {name=MP16 model=PMOS w=5.2u l=1.0u m=1}
C {devices/lab_pin.sym} 820 -80 0 0 {name=p_VDD_26 sig_type=std_logic lab=VDD}
C {MN.sym} 760 80 0 0 {name=MN14 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 820 80 0 0 {name=p_VSS_27 sig_type=std_logic lab=VSS}
C {MN.sym} 760 180 0 0 {name=MN13 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 820 180 0 0 {name=p_VSS_28 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 840 -130 0 0 {name=p_n4_29 sig_type=std_logic lab=n4}
C {devices/lab_pin.sym} 840 -50 0 0 {name=p_n3_30 sig_type=std_logic lab=n3}
C {devices/lab_pin.sym} 840 50 0 0 {name=p_n4_31 sig_type=std_logic lab=n4}
C {devices/lab_pin.sym} 840 110 0 0 {name=p_n3_32 sig_type=std_logic lab=n3}
C {devices/lab_pin.sym} 840 150 0 0 {name=p_n4_33 sig_type=std_logic lab=n4}
C {devices/lab_pin.sym} 720 -180 0 1 {name=p_A_34 sig_type=std_logic lab=A}
C {devices/lab_pin.sym} 720 -80 0 1 {name=p_S_35 sig_type=std_logic lab=S}
C {devices/lab_pin.sym} 720 80 0 1 {name=p_n10_36 sig_type=std_logic lab=n10}
C {devices/lab_pin.sym} 720 180 0 1 {name=p_A_37 sig_type=std_logic lab=A}
C {MP.sym} 960 -180 0 0 {name=MP18 model=PMOS w=5.2u l=1.0u m=1}
C {devices/lab_pin.sym} 1020 -180 0 0 {name=p_VDD_38 sig_type=std_logic lab=VDD}
C {MP.sym} 960 -80 0 0 {name=MP17 model=PMOS w=5.2u l=1.0u m=1}
C {devices/lab_pin.sym} 1020 -80 0 0 {name=p_VDD_39 sig_type=std_logic lab=VDD}
C {MN.sym} 960 80 0 0 {name=MN15 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 1020 80 0 0 {name=p_VSS_40 sig_type=std_logic lab=VSS}
C {MN.sym} 960 180 0 0 {name=MN16 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 1020 180 0 0 {name=p_VSS_41 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1040 -130 0 0 {name=p_n2_42 sig_type=std_logic lab=n2}
C {devices/lab_pin.sym} 1040 0 0 0 {name=p_n3_43 sig_type=std_logic lab=n3}
C {devices/lab_pin.sym} 1040 130 0 0 {name=p_n2_44 sig_type=std_logic lab=n2}
C {devices/lab_pin.sym} 920 -180 0 1 {name=p_B_45 sig_type=std_logic lab=B}
C {devices/lab_pin.sym} 920 -80 0 1 {name=p_n10_46 sig_type=std_logic lab=n10}
C {devices/lab_pin.sym} 920 80 0 1 {name=p_S_47 sig_type=std_logic lab=S}
C {devices/lab_pin.sym} 920 180 0 1 {name=p_B_48 sig_type=std_logic lab=B}
C {MP.sym} 1160 -100 0 0 {name=MP1 model=PMOS w=11.2u l=1.0u m=1}
C {devices/lab_pin.sym} 1220 -100 0 0 {name=p_VDD_49 sig_type=std_logic lab=VDD}
C {MN.sym} 1160 100 0 0 {name=MN17 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 1220 100 0 0 {name=p_VSS_50 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1240 0 0 0 {name=p_n1_51 sig_type=std_logic lab=n1}
C {devices/lab_pin.sym} 1120 0 0 1 {name=p_n3_52 sig_type=std_logic lab=n3}
C {MP.sym} 1380 -180 0 0 {name=MP14 model=PMOS w=5.2u l=1.0u m=1}
C {devices/lab_pin.sym} 1440 -180 0 0 {name=p_VDD_53 sig_type=std_logic lab=VDD}
C {MP.sym} 1380 -80 0 0 {name=MP13 model=PMOS w=5.2u l=1.0u m=1}
C {devices/lab_pin.sym} 1440 -80 0 0 {name=p_VDD_54 sig_type=std_logic lab=VDD}
C {MN.sym} 1380 80 0 0 {name=MN1 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 1440 80 0 0 {name=p_VSS_55 sig_type=std_logic lab=VSS}
C {MN.sym} 1380 180 0 0 {name=MN0 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 1440 180 0 0 {name=p_VSS_56 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1460 -130 0 0 {name=p_n11_57 sig_type=std_logic lab=n11}
C {devices/lab_pin.sym} 1460 0 0 0 {name=p_n8_58 sig_type=std_logic lab=n8}
C {devices/lab_pin.sym} 1460 130 0 0 {name=p_n9_59 sig_type=std_logic lab=n9}
C {devices/lab_pin.sym} 1340 -180 0 1 {name=p_n1_60 sig_type=std_logic lab=n1}
C {devices/lab_pin.sym} 1340 -80 0 1 {name=p_CKP_61 sig_type=std_logic lab=CKP}
C {devices/lab_pin.sym} 1340 80 0 1 {name=p_CKB_62 sig_type=std_logic lab=CKB}
C {devices/lab_pin.sym} 1340 180 0 1 {name=p_n1_63 sig_type=std_logic lab=n1}
C {MP.sym} 1580 -100 0 0 {name=MP10 model=PMOS w=5.2u l=1.0u m=1}
C {devices/lab_pin.sym} 1640 -100 0 0 {name=p_VDD_64 sig_type=std_logic lab=VDD}
C {MN.sym} 1580 100 0 0 {name=MN4 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 1640 100 0 0 {name=p_VSS_65 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1660 0 0 0 {name=p_QM_66 sig_type=std_logic lab=QM}
C {devices/lab_pin.sym} 1540 0 0 1 {name=p_n8_67 sig_type=std_logic lab=n8}
C {MP.sym} 1780 -180 0 0 {name=MP11 model=PMOS w=5.2u l=1.0u m=1}
C {devices/lab_pin.sym} 1840 -180 0 0 {name=p_VDD_68 sig_type=std_logic lab=VDD}
C {MP.sym} 1780 -80 0 0 {name=MP12 model=PMOS w=5.2u l=1.0u m=1}
C {devices/lab_pin.sym} 1840 -80 0 0 {name=p_VDD_69 sig_type=std_logic lab=VDD}
C {MN.sym} 1780 80 0 0 {name=MN2 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 1840 80 0 0 {name=p_VSS_70 sig_type=std_logic lab=VSS}
C {MN.sym} 1780 180 0 0 {name=MN3 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 1840 180 0 0 {name=p_VSS_71 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1860 -130 0 0 {name=p_n7_72 sig_type=std_logic lab=n7}
C {devices/lab_pin.sym} 1860 0 0 0 {name=p_n8_73 sig_type=std_logic lab=n8}
C {devices/lab_pin.sym} 1860 130 0 0 {name=p_n7_74 sig_type=std_logic lab=n7}
C {devices/lab_pin.sym} 1740 -180 0 1 {name=p_QM_75 sig_type=std_logic lab=QM}
C {devices/lab_pin.sym} 1740 -80 0 1 {name=p_CKB_76 sig_type=std_logic lab=CKB}
C {devices/lab_pin.sym} 1740 80 0 1 {name=p_CKP_77 sig_type=std_logic lab=CKP}
C {devices/lab_pin.sym} 1740 180 0 1 {name=p_QM_78 sig_type=std_logic lab=QM}
C {MP.sym} 1980 -80 0 0 {name=MP9 model=PMOS w=5.2u l=1.0u m=1}
C {devices/lab_pin.sym} 2040 -80 0 0 {name=p_VDD_79 sig_type=std_logic lab=VDD}
C {MN.sym} 2080 80 0 0 {name=MN5 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 2140 80 0 0 {name=p_VSS_80 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1940 -80 0 1 {name=p_CKB_81 sig_type=std_logic lab=CKB}
C {devices/lab_pin.sym} 2040 80 0 1 {name=p_CKP_82 sig_type=std_logic lab=CKP}
C {devices/lab_pin.sym} 2060 -110 0 0 {name=p_QM_83 sig_type=std_logic lab=QM}
C {devices/lab_pin.sym} 2060 -50 0 0 {name=p_QS_84 sig_type=std_logic lab=QS}
C {devices/lab_pin.sym} 2160 50 0 0 {name=p_QM_85 sig_type=std_logic lab=QM}
C {devices/lab_pin.sym} 2160 110 0 0 {name=p_QS_86 sig_type=std_logic lab=QS}
C {MP.sym} 2260 -180 0 0 {name=MP2 model=PMOS w=10.4u l=1.0u m=1}
C {devices/lab_pin.sym} 2320 -180 0 0 {name=p_VDD_87 sig_type=std_logic lab=VDD}
C {MP.sym} 2260 -80 0 0 {name=MP3 model=PMOS w=10.4u l=1.0u m=1}
C {devices/lab_pin.sym} 2320 -80 0 0 {name=p_VDD_88 sig_type=std_logic lab=VDD}
C {MN.sym} 2260 80 0 0 {name=MN9 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 2320 80 0 0 {name=p_VSS_89 sig_type=std_logic lab=VSS}
C {MN.sym} 2260 180 0 0 {name=MN8 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 2320 180 0 0 {name=p_VSS_90 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 2340 -110 0 0 {name=p_VDD_91 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 2390 0 0 0 {name=p_QB_92 sig_type=std_logic lab=QB}
C {devices/lab_pin.sym} 2340 130 0 0 {name=p_n5_93 sig_type=std_logic lab=n5}
C {devices/lab_pin.sym} 2220 -180 0 1 {name=p_QS_94 sig_type=std_logic lab=QS}
C {devices/lab_pin.sym} 2220 -80 0 1 {name=p_RSTB_95 sig_type=std_logic lab=RSTB}
C {devices/lab_pin.sym} 2220 80 0 1 {name=p_RSTB_96 sig_type=std_logic lab=RSTB}
C {devices/lab_pin.sym} 2220 180 0 1 {name=p_QS_97 sig_type=std_logic lab=QS}
C {MP.sym} 2480 -180 0 0 {name=MP7 model=PMOS w=5.2u l=1.0u m=1}
C {devices/lab_pin.sym} 2540 -180 0 0 {name=p_VDD_98 sig_type=std_logic lab=VDD}
C {MP.sym} 2480 -80 0 0 {name=MP8 model=PMOS w=5.2u l=1.0u m=1}
C {devices/lab_pin.sym} 2540 -80 0 0 {name=p_VDD_99 sig_type=std_logic lab=VDD}
C {MN.sym} 2480 80 0 0 {name=MN6 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 2540 80 0 0 {name=p_VSS_100 sig_type=std_logic lab=VSS}
C {MN.sym} 2480 180 0 0 {name=MN7 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 2540 180 0 0 {name=p_VSS_101 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 2560 -130 0 0 {name=p_n6_102 sig_type=std_logic lab=n6}
C {devices/lab_pin.sym} 2560 0 0 0 {name=p_QS_103 sig_type=std_logic lab=QS}
C {devices/lab_pin.sym} 2560 130 0 0 {name=p_n6_104 sig_type=std_logic lab=n6}
C {devices/lab_pin.sym} 2440 -180 0 1 {name=p_QB_105 sig_type=std_logic lab=QB}
C {devices/lab_pin.sym} 2440 -80 0 1 {name=p_CKP_106 sig_type=std_logic lab=CKP}
C {devices/lab_pin.sym} 2440 80 0 1 {name=p_CKB_107 sig_type=std_logic lab=CKB}
C {devices/lab_pin.sym} 2440 180 0 1 {name=p_QB_108 sig_type=std_logic lab=QB}
C {MP.sym} 2680 -100 0 0 {name=MP4 model=PMOS w=10.4u l=1.0u m=1}
C {devices/lab_pin.sym} 2740 -100 0 0 {name=p_VDD_109 sig_type=std_logic lab=VDD}
C {MN.sym} 2680 100 0 0 {name=MN10 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 2740 100 0 0 {name=p_VSS_110 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 2760 0 0 0 {name=p_Q_111 sig_type=std_logic lab=Q}
C {devices/lab_pin.sym} 2640 0 0 1 {name=p_QB_112 sig_type=std_logic lab=QB}
