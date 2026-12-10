* Ex 02 - CMOS AOI21 complex gate : Y = (A + B.C)'
.option post
.param supply=1.8
* generic 180 nm level-1 models (replace with the PDK .lib include in the lab)
.model nmos1 nmos level=1 vto=0.45  kp=170u lambda=0.05 gamma=0.4 phi=0.8
.model pmos1 pmos level=1 vto=-0.45 kp=60u  lambda=0.05 gamma=0.4 phi=0.8

vdd vdd 0 'supply'
* A is the MSB (slowest), C the LSB -> all 8 input combinations in 80 ns
va a 0 pulse(0 'supply' 40n 100p 100p 40n 80n)
vb b 0 pulse(0 'supply' 20n 100p 100p 20n 40n)
vc c 0 pulse(0 'supply' 10n 100p 100p 10n 20n)

* pull-down network: N1 parallel with (N2 series N3)
mn1 y  a 0  0 nmos1 w=1u l=0.18u
mn2 y  b n1 0 nmos1 w=2u l=0.18u
mn3 n1 c 0  0 nmos1 w=2u l=0.18u

* pull-up network: P1 series with (P2 parallel P3)
mp1 x a vdd vdd pmos1 w=4u l=0.18u
mp2 y b x   vdd pmos1 w=4u l=0.18u
mp3 y c x   vdd pmos1 w=4u l=0.18u
cl  y 0 10f

.tran 10p 80n
.probe v(a) v(b) v(c) v(y)
.end
