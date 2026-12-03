v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {DFFS - Positive-Edge D Flip-Flop with Active-High Async SET (CK, SET, D, QB, Q, VDD, VSS)} 40 -420 0 0 0.45 0.45 {}
T {1. Clock Buffer} 160 -340 0 0 0.35 0.35 {}
T {2. Master Latch (CK=0 Transparent)} 520 -340 0 0 0.35 0.35 {}
T {3. Slave Latch & Async Set (CK=1 Transparent)} 1200 -340 0 0 0.35 0.35 {}
T {4. Output Buffer (QB -> Q)} 2020 -340 0 0 0.35 0.35 {}
N 40 -280 220 -280 {lab=VDD}
N 40 280 220 280 {lab=VSS}
N 220 -280 400 -280 {lab=VDD}
N 220 280 400 280 {lab=VSS}
N 400 -280 600 -280 {lab=VDD}
N 400 280 600 280 {lab=VSS}
N 600 -280 820 -280 {lab=VDD}
N 600 280 820 280 {lab=VSS}
N 820 -280 1040 -280 {lab=VDD}
N 820 280 1040 280 {lab=VSS}
N 1040 -280 1540 -280 {lab=VDD}
N 1040 280 1540 280 {lab=VSS}
N 1540 -280 1700 -280 {lab=VDD}
N 1540 280 1700 280 {lab=VSS}
N 1700 -280 1920 -280 {lab=VDD}
N 1700 280 1920 280 {lab=VSS}
N 1920 -280 2160 -280 {lab=VDD}
N 1920 280 2160 280 {lab=VSS}
N 2160 -280 2320 -280 {lab=VDD}
N 2160 280 2320 280 {lab=VSS}
N 2280 -60 2320 -60 {lab=QB}
N 2280 60 2320 60 {lab=Q}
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
N 600 -180 620 -180 {lab=VDD}
N 600 -80 620 -80 {lab=VDD}
N 600 80 620 80 {lab=VSS}
N 600 180 620 180 {lab=VSS}
N 600 -280 600 -210 {lab=VDD}
N 600 -150 600 -130 {lab=n7}
N 600 -130 600 -110 {lab=n7}
N 600 -130 640 -130 {lab=n7}
N 600 -50 600 0 {lab=n3}
N 600 0 600 50 {lab=n3}
N 600 0 640 0 {lab=n3}
N 600 110 600 130 {lab=n4}
N 600 130 600 150 {lab=n4}
N 600 130 640 130 {lab=n4}
N 600 210 600 280 {lab=VSS}
N 520 -180 560 -180 {lab=D}
N 520 -80 560 -80 {lab=CKP}
N 520 80 560 80 {lab=CKB}
N 520 180 560 180 {lab=D}
N 820 -100 840 -100 {lab=VDD}
N 820 100 840 100 {lab=VSS}
N 820 -280 820 -130 {lab=VDD}
N 820 130 820 280 {lab=VSS}
N 820 -70 820 0 {lab=QM}
N 820 0 820 70 {lab=QM}
N 820 0 860 0 {lab=QM}
N 780 -100 780 0 {lab=n3}
N 780 0 780 100 {lab=n3}
N 740 0 780 0 {lab=n3}
N 1040 -180 1060 -180 {lab=VDD}
N 1040 -80 1060 -80 {lab=VDD}
N 1040 80 1060 80 {lab=VSS}
N 1040 180 1060 180 {lab=VSS}
N 1040 -280 1040 -210 {lab=VDD}
N 1040 -150 1040 -130 {lab=n2}
N 1040 -130 1040 -110 {lab=n2}
N 1040 -130 1080 -130 {lab=n2}
N 1040 -50 1040 0 {lab=n3}
N 1040 0 1040 50 {lab=n3}
N 1040 0 1080 0 {lab=n3}
N 1040 110 1040 130 {lab=n2}
N 1040 130 1040 150 {lab=n2}
N 1040 130 1080 130 {lab=n2}
N 1040 210 1040 280 {lab=VSS}
N 960 -180 1000 -180 {lab=QM}
N 960 -80 1000 -80 {lab=CKB}
N 960 80 1000 80 {lab=CKP}
N 960 180 1000 180 {lab=QM}
N 1240 -80 1260 -80 {lab=VDD}
N 1340 80 1360 80 {lab=VSS}
N 1160 -80 1200 -80 {lab=CKB}
N 1260 80 1300 80 {lab=CKP}
N 1240 -110 1280 -110 {lab=QM}
N 1240 -50 1280 -50 {lab=QS}
N 1340 50 1380 50 {lab=QM}
N 1340 110 1380 110 {lab=QS}
N 1540 -180 1560 -180 {lab=VDD}
N 1540 -80 1560 -80 {lab=VDD}
N 1540 80 1560 80 {lab=VSS}
N 1540 -280 1540 -210 {lab=VDD}
N 1540 -150 1540 -130 {lab=n5}
N 1540 -130 1540 -110 {lab=n5}
N 1540 -130 1580 -130 {lab=n5}
N 1540 -50 1540 0 {lab=QB}
N 1540 0 1540 50 {lab=QB}
N 1540 110 1540 280 {lab=VSS}
N 1460 -180 1500 -180 {lab=QS}
N 1460 -80 1500 -80 {lab=SET}
N 1460 80 1500 80 {lab=QS}
N 1700 -180 1720 -180 {lab=VDD}
N 1700 -80 1720 -80 {lab=VDD}
N 1700 80 1720 80 {lab=VSS}
N 1700 -280 1700 -210 {lab=VDD}
N 1700 -150 1700 -130 {lab=n6}
N 1700 -130 1700 -110 {lab=n6}
N 1700 -130 1740 -130 {lab=n6}
N 1700 -50 1700 0 {lab=QB}
N 1700 0 1700 50 {lab=QB}
N 1540 0 1700 0 {lab=QB}
N 1700 0 1740 0 {lab=QB}
N 1700 110 1700 280 {lab=VSS}
N 1620 -180 1660 -180 {lab=QS}
N 1620 -80 1660 -80 {lab=SET}
N 1620 80 1660 80 {lab=SET}
N 1920 -180 1940 -180 {lab=VDD}
N 1920 -80 1940 -80 {lab=VDD}
N 1920 80 1940 80 {lab=VSS}
N 1920 180 1940 180 {lab=VSS}
N 1920 -280 1920 -210 {lab=VDD}
N 1920 -150 1920 -130 {lab=n1}
N 1920 -130 1920 -110 {lab=n1}
N 1920 -130 1960 -130 {lab=n1}
N 1920 -50 1920 0 {lab=QS}
N 1920 0 1920 50 {lab=QS}
N 1920 0 1960 0 {lab=QS}
N 1920 110 1920 130 {lab=n1}
N 1920 130 1920 150 {lab=n1}
N 1920 130 1960 130 {lab=n1}
N 1920 210 1920 280 {lab=VSS}
N 1840 -180 1880 -180 {lab=QB}
N 1840 -80 1880 -80 {lab=CKP}
N 1840 80 1880 80 {lab=CKB}
N 1840 180 1880 180 {lab=QB}
N 2160 -180 2180 -180 {lab=VDD}
N 2160 80 2180 80 {lab=VSS}
N 2160 -280 2160 -210 {lab=VDD}
N 2160 -150 2220 -150 {lab=Q}
N 2160 50 2220 50 {lab=Q}
N 2220 -50 2220 0 {lab=Q}
N 2220 0 2220 50 {lab=Q}
N 2220 0 2260 0 {lab=Q}
N 2160 110 2160 280 {lab=VSS}
N 2080 -180 2120 -180 {lab=QB}
N 2080 80 2120 80 {lab=QB}
N 2220 -150 2220 -50 {lab=Q}
C {devices/iopin.sym} 40 -280 0 0 {name=p_vdd lab=VDD}
C {devices/iopin.sym} 40 280 0 0 {name=p_vss lab=VSS}
C {devices/ipin.sym} 40 -80 0 0 {name=p_CK lab=CK}
C {devices/ipin.sym} 40 0 0 0 {name=p_D lab=D}
C {devices/ipin.sym} 40 80 0 0 {name=p_SET lab=SET}
C {devices/opin.sym} 2320 -60 0 0 {name=p_QB lab=QB}
C {devices/lab_pin.sym} 2280 -60 0 1 {name=p_QB_11 sig_type=std_logic lab=QB}
C {devices/opin.sym} 2320 60 0 0 {name=p_Q lab=Q}
C {devices/lab_pin.sym} 2280 60 0 1 {name=p_Q_12 sig_type=std_logic lab=Q}
C {MP.sym} 180 -100 0 0 {name=MP3 model=PMOS w=10.4u l=1.0u m=1}
C {devices/lab_pin.sym} 240 -100 0 0 {name=p_VDD_13 sig_type=std_logic lab=VDD}
C {MN.sym} 180 100 0 0 {name=MN0 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 240 100 0 0 {name=p_VSS_14 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 260 0 0 0 {name=p_CKB_15 sig_type=std_logic lab=CKB}
C {devices/lab_pin.sym} 140 0 0 1 {name=p_CK_16 sig_type=std_logic lab=CK}
C {MP.sym} 360 -100 0 0 {name=MP4 model=PMOS w=10.4u l=1.0u m=1}
C {devices/lab_pin.sym} 420 -100 0 0 {name=p_VDD_17 sig_type=std_logic lab=VDD}
C {MN.sym} 360 100 0 0 {name=MN1 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 420 100 0 0 {name=p_VSS_18 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 440 0 0 0 {name=p_CKP_19 sig_type=std_logic lab=CKP}
C {devices/lab_pin.sym} 320 0 0 1 {name=p_CKB_20 sig_type=std_logic lab=CKB}
C {MP.sym} 560 -180 0 0 {name=MP5 model=PMOS w=5.2u l=1.0u m=1}
C {devices/lab_pin.sym} 620 -180 0 0 {name=p_VDD_21 sig_type=std_logic lab=VDD}
C {MP.sym} 560 -80 0 0 {name=MP6 model=PMOS w=5.2u l=1.0u m=1}
C {devices/lab_pin.sym} 620 -80 0 0 {name=p_VDD_22 sig_type=std_logic lab=VDD}
C {MN.sym} 560 80 0 0 {name=MN4 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 620 80 0 0 {name=p_VSS_23 sig_type=std_logic lab=VSS}
C {MN.sym} 560 180 0 0 {name=MN3 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 620 180 0 0 {name=p_VSS_24 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 640 -130 0 0 {name=p_n7_25 sig_type=std_logic lab=n7}
C {devices/lab_pin.sym} 640 0 0 0 {name=p_n3_26 sig_type=std_logic lab=n3}
C {devices/lab_pin.sym} 640 130 0 0 {name=p_n4_27 sig_type=std_logic lab=n4}
C {devices/lab_pin.sym} 520 -180 0 1 {name=p_D_28 sig_type=std_logic lab=D}
C {devices/lab_pin.sym} 520 -80 0 1 {name=p_CKP_29 sig_type=std_logic lab=CKP}
C {devices/lab_pin.sym} 520 80 0 1 {name=p_CKB_30 sig_type=std_logic lab=CKB}
C {devices/lab_pin.sym} 520 180 0 1 {name=p_D_31 sig_type=std_logic lab=D}
C {MP.sym} 780 -100 0 0 {name=MP9 model=PMOS w=5.2u l=1.0u m=1}
C {devices/lab_pin.sym} 840 -100 0 0 {name=p_VDD_32 sig_type=std_logic lab=VDD}
C {MN.sym} 780 100 0 0 {name=MN7 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 840 100 0 0 {name=p_VSS_33 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 860 0 0 0 {name=p_QM_34 sig_type=std_logic lab=QM}
C {devices/lab_pin.sym} 740 0 0 1 {name=p_n3_35 sig_type=std_logic lab=n3}
C {MP.sym} 1000 -180 0 0 {name=MP8 model=PMOS w=5.2u l=1.0u m=1}
C {devices/lab_pin.sym} 1060 -180 0 0 {name=p_VDD_36 sig_type=std_logic lab=VDD}
C {MP.sym} 1000 -80 0 0 {name=MP7 model=PMOS w=5.2u l=1.0u m=1}
C {devices/lab_pin.sym} 1060 -80 0 0 {name=p_VDD_37 sig_type=std_logic lab=VDD}
C {MN.sym} 1000 80 0 0 {name=MN5 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 1060 80 0 0 {name=p_VSS_38 sig_type=std_logic lab=VSS}
C {MN.sym} 1000 180 0 0 {name=MN6 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 1060 180 0 0 {name=p_VSS_39 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1080 -130 0 0 {name=p_n2_40 sig_type=std_logic lab=n2}
C {devices/lab_pin.sym} 1080 0 0 0 {name=p_n3_41 sig_type=std_logic lab=n3}
C {devices/lab_pin.sym} 1080 130 0 0 {name=p_n2_42 sig_type=std_logic lab=n2}
C {devices/lab_pin.sym} 960 -180 0 1 {name=p_QM_43 sig_type=std_logic lab=QM}
C {devices/lab_pin.sym} 960 -80 0 1 {name=p_CKB_44 sig_type=std_logic lab=CKB}
C {devices/lab_pin.sym} 960 80 0 1 {name=p_CKP_45 sig_type=std_logic lab=CKP}
C {devices/lab_pin.sym} 960 180 0 1 {name=p_QM_46 sig_type=std_logic lab=QM}
C {MP.sym} 1200 -80 0 0 {name=MP10 model=PMOS w=5.2u l=1.0u m=1}
C {devices/lab_pin.sym} 1260 -80 0 0 {name=p_VDD_47 sig_type=std_logic lab=VDD}
C {MN.sym} 1300 80 0 0 {name=MN8 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 1360 80 0 0 {name=p_VSS_48 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1160 -80 0 1 {name=p_CKB_49 sig_type=std_logic lab=CKB}
C {devices/lab_pin.sym} 1260 80 0 1 {name=p_CKP_50 sig_type=std_logic lab=CKP}
C {devices/lab_pin.sym} 1280 -110 0 0 {name=p_QM_51 sig_type=std_logic lab=QM}
C {devices/lab_pin.sym} 1280 -50 0 0 {name=p_QS_52 sig_type=std_logic lab=QS}
C {devices/lab_pin.sym} 1380 50 0 0 {name=p_QM_53 sig_type=std_logic lab=QM}
C {devices/lab_pin.sym} 1380 110 0 0 {name=p_QS_54 sig_type=std_logic lab=QS}
C {MP.sym} 1500 -180 0 0 {name=MP0 model=PMOS w=5.2u l=1.0u m=1}
C {devices/lab_pin.sym} 1560 -180 0 0 {name=p_VDD_55 sig_type=std_logic lab=VDD}
C {MP.sym} 1500 -80 0 0 {name=MP1 model=PMOS w=5.2u l=1.0u m=1}
C {devices/lab_pin.sym} 1560 -80 0 0 {name=p_VDD_56 sig_type=std_logic lab=VDD}
C {MN.sym} 1500 80 0 0 {name=MN11 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 1560 80 0 0 {name=p_VSS_57 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1580 -130 0 0 {name=p_n5_58 sig_type=std_logic lab=n5}
C {devices/lab_pin.sym} 1460 -180 0 1 {name=p_QS_59 sig_type=std_logic lab=QS}
C {devices/lab_pin.sym} 1460 -80 0 1 {name=p_SET_60 sig_type=std_logic lab=SET}
C {devices/lab_pin.sym} 1460 80 0 1 {name=p_QS_61 sig_type=std_logic lab=QS}
C {MP.sym} 1660 -180 0 0 {name=MP13 model=PMOS w=5.2u l=1.0u m=1}
C {devices/lab_pin.sym} 1720 -180 0 0 {name=p_VDD_62 sig_type=std_logic lab=VDD}
C {MP.sym} 1660 -80 0 0 {name=MP14 model=PMOS w=5.2u l=1.0u m=1}
C {devices/lab_pin.sym} 1720 -80 0 0 {name=p_VDD_63 sig_type=std_logic lab=VDD}
C {MN.sym} 1660 80 0 0 {name=MN12 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 1720 80 0 0 {name=p_VSS_64 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1740 -130 0 0 {name=p_n6_65 sig_type=std_logic lab=n6}
C {devices/lab_pin.sym} 1740 0 0 0 {name=p_QB_66 sig_type=std_logic lab=QB}
C {devices/lab_pin.sym} 1620 -180 0 1 {name=p_QS_67 sig_type=std_logic lab=QS}
C {devices/lab_pin.sym} 1620 -80 0 1 {name=p_SET_68 sig_type=std_logic lab=SET}
C {devices/lab_pin.sym} 1620 80 0 1 {name=p_SET_69 sig_type=std_logic lab=SET}
C {MP.sym} 1880 -180 0 0 {name=MP12 model=PMOS w=5.2u l=1.0u m=1}
C {devices/lab_pin.sym} 1940 -180 0 0 {name=p_VDD_70 sig_type=std_logic lab=VDD}
C {MP.sym} 1880 -80 0 0 {name=MP11 model=PMOS w=5.2u l=1.0u m=1}
C {devices/lab_pin.sym} 1940 -80 0 0 {name=p_VDD_71 sig_type=std_logic lab=VDD}
C {MN.sym} 1880 80 0 0 {name=MN9 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 1940 80 0 0 {name=p_VSS_72 sig_type=std_logic lab=VSS}
C {MN.sym} 1880 180 0 0 {name=MN10 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 1940 180 0 0 {name=p_VSS_73 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1960 -130 0 0 {name=p_n1_74 sig_type=std_logic lab=n1}
C {devices/lab_pin.sym} 1960 0 0 0 {name=p_QS_75 sig_type=std_logic lab=QS}
C {devices/lab_pin.sym} 1960 130 0 0 {name=p_n1_76 sig_type=std_logic lab=n1}
C {devices/lab_pin.sym} 1840 -180 0 1 {name=p_QB_77 sig_type=std_logic lab=QB}
C {devices/lab_pin.sym} 1840 -80 0 1 {name=p_CKP_78 sig_type=std_logic lab=CKP}
C {devices/lab_pin.sym} 1840 80 0 1 {name=p_CKB_79 sig_type=std_logic lab=CKB}
C {devices/lab_pin.sym} 1840 180 0 1 {name=p_QB_80 sig_type=std_logic lab=QB}
C {MP.sym} 2120 -180 0 0 {name=MP2 model=PMOS w=10.4u l=1.0u m=1}
C {devices/lab_pin.sym} 2180 -180 0 0 {name=p_VDD_81 sig_type=std_logic lab=VDD}
C {MN.sym} 2120 80 0 0 {name=MN2 model=NMOS w=3.4u l=1.0u m=1}
C {devices/lab_pin.sym} 2180 80 0 0 {name=p_VSS_83 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 2260 0 0 0 {name=p_Q_85 sig_type=std_logic lab=Q}
C {devices/lab_pin.sym} 2080 -180 0 1 {name=p_QB_86 sig_type=std_logic lab=QB}
C {devices/lab_pin.sym} 2080 80 0 1 {name=p_QB_88 sig_type=std_logic lab=QB}
