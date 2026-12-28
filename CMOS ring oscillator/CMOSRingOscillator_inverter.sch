v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 690 -530 720 -530 {lab=A}
N 760 -500 760 -440 {lab=Y}
N 690 -530 690 -410 {lab=A}
N 690 -410 720 -410 {lab=A}
N 760 -380 760 -350 {lab=VN}
N 760 -590 760 -560 {lab=VP}
N 760 -530 830 -530 {lab=VP}
N 830 -590 830 -530 {lab=VP}
N 760 -590 830 -590 {lab=VP}
N 760 -410 830 -410 {lab=VN}
N 830 -410 830 -350 {lab=VN}
N 760 -350 830 -350 {lab=VN}
N 760 -470 800 -470 {lab=Y}
N 650 -470 690 -470 {lab=A}
N 690 -590 760 -590 {lab=VP}
N 690 -350 760 -350 {lab=VN}
C {sky130_fd_pr/nfet_01v8.sym} 740 -410 0 0 {name=M1
W=0.5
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
C {sky130_fd_pr/pfet_01v8.sym} 740 -530 0 0 {name=M2
W=0.5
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
C {ipin.sym} 650 -470 0 0 {name=p1 lab=A}
C {opin.sym} 800 -470 0 0 {name=p2 lab=Y}
C {iopin.sym} 690 -590 0 1 {name=p3 lab=VP}
C {iopin.sym} 690 -350 0 1 {name=p4 lab=VN}
