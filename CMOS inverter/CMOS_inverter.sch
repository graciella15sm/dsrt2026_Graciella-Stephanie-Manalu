v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 420 -740 420 -730 {lab=#net1}
N 740 -790 740 -770 {lab=#net1}
N 420 -800 740 -800 {lab=#net1}
N 420 -790 420 -740 {lab=#net1}
N 740 -720 740 -670 {lab=out}
N 680 -740 700 -740 {lab=in}
N 670 -740 670 -630 {lab=in}
N 680 -620 700 -620 {lab=in}
N 670 -740 680 -740 {lab=in}
N 580 -670 580 -650 {lab=in}
N 580 -680 580 -670 {lab=in}
N 670 -630 670 -620 {lab=in}
N 670 -620 680 -620 {lab=in}
N 580 -680 670 -680 {lab=in}
N 740 -740 810 -740 {lab=#net1}
N 810 -790 810 -740 {lab=#net1}
N 420 -730 420 -710 {lab=#net1}
N 740 -590 740 -560 {lab=GND}
N 420 -800 420 -790 {lab=#net1}
N 810 -800 810 -790 {lab=#net1}
N 740 -800 810 -800 {lab=#net1}
N 740 -800 740 -790 {lab=#net1}
N 420 -560 740 -560 {lab=GND}
N 420 -650 420 -560 {lab=GND}
N 580 -590 580 -560 {lab=GND}
N 740 -620 810 -620 {lab=GND}
N 810 -620 810 -560 {lab=GND}
N 740 -560 810 -560 {lab=GND}
N 750 -680 820 -680 {lab=out}
N 740 -680 750 -680 {lab=out}
N 500 -550 500 -540 {lab=GND}
N 500 -560 500 -550 {lab=GND}
N 740 -670 740 -650 {lab=out}
C {sky130_fd_pr/nfet_01v8.sym} 720 -620 0 0 {name=M1
W=8
L=0.15
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} 720 -740 0 0 {name=M2
W=24
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {vsource.sym} 420 -680 0 0 {name=V1 value=1.8 savecurrent=false}
C {vsource.sym} 580 -620 0 0 {name=V2 value=0 savecurrent=false}
C {lab_pin.sym} 580 -680 0 0 {name=p1 sig_type=std_logic lab=in}
C {lab_pin.sym} 820 -680 2 0 {name=p2 sig_type=std_logic lab=out}
C {gnd.sym} 500 -540 0 0 {name=l1 lab=GND}
C {code.sym} 240 -640 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value=".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt

.param mc_mm_switch=0
.param mc_pr_switch=1
"
}
C {code_shown.sym} 910 -740 0 0 {name=spice only_toplevel=false value="
.option wnflag=0
.option savecurrents
.control
save all
dc v2 0 1.8 0.01
plot in out
op
.endc
"}
