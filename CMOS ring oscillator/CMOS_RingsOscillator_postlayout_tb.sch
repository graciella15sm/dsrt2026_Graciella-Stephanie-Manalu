v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 680 -310 700 -310 {lab=#net1}
N 700 -340 700 -310 {lab=#net1}
N 320 -340 700 -340 {lab=#net1}
N 320 -340 320 -320 {lab=#net1}
N 680 -270 700 -270 {lab=GND}
N 700 -270 700 -240 {lab=GND}
N 750 -290 750 -270 {lab=OUT}
N 680 -290 750 -290 {lab=OUT}
N 750 -210 750 -190 {lab=GND}
N 320 -190 750 -190 {lab=GND}
N 320 -230 320 -190 {lab=GND}
N 320 -320 320 -290 {lab=#net1}
N 320 -190 320 -170 {lab=GND}
N 700 -240 700 -190 {lab=GND}
C {/foss/designs/proyek_sky130/CMOS_RingOscillator.sym} 530 -290 0 0 {name=x1}
C {vsource.sym} 320 -260 0 0 {name=V1 value=1.8 savecurrent=false}
C {gnd.sym} 320 -170 0 0 {name=l1 lab=GND}
C {capa.sym} 750 -240 0 0 {name=C1
m=1
value=1f
footprint=1206
device="ceramic capacitor"}
C {lab_wire.sym} 740 -290 0 0 {name=p1 sig_type=std_logic lab=OUT}
C {code_shown.sym} 810 -330 0 0 {name=SPICE only_toplevel=false value="
.option wnflag=1
.option savecurrents
.control
save all
tran 1p 10n
plot out
op
.endc
"}
C {code.sym} 160 -300 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value=".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt

.param mc_mm_switch=0
.param mc_pr_switch=1
"}
