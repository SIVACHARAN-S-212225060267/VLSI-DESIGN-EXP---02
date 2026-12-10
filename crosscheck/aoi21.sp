* Ex 02 - CMOS AOI21 complex gate : Y = (A + B.C)'
.include models.inc
.param VDD=1.8 Wn=0.9u Wp=2.7u L=0.18u
Vdd vdd 0 DC {VDD}
* inputs step through all 8 combinations (A is MSB), 10 ns per combination
Vc c 0 PULSE(0 {VDD} 10n 0.1n 0.1n 9.9n 20n)
Vb b 0 PULSE(0 {VDD} 20n 0.1n 0.1n 19.9n 40n)
Va a 0 PULSE(0 {VDD} 40n 0.1n 0.1n 39.9n 80n)
* pull-down network : N1(A) || [N2(B) series N3(C)]
Mn1 y a 0  0 NMOS180 W={Wn}   L={L}
Mn2 y b x  0 NMOS180 W={2*Wn} L={L}
Mn3 x c 0  0 NMOS180 W={2*Wn} L={L}
* pull-up network : P1(A) series [P2(B) || P3(C)]
Mp1 p a vdd vdd PMOS180 W={2*Wp} L={L}
Mp2 y b p   vdd PMOS180 W={2*Wp} L={L}
Mp3 y c p   vdd PMOS180 W={2*Wp} L={L}
Cl y 0 20f
.control
 set wr_singlescale
 tran 0.01n 80n
 wrdata tran.dat v(a) v(b) v(c) v(y)
 quit
.endc
.end
