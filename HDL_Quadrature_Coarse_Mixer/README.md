The HDL_Quadrature_Coarse_Mixer block is used to shift the spectrum of a complex signal by a fixed frequency. Available shift values ​​are $\pm F_{sample}/4$ and $F_{sample}/2$. These specific relationships between the local oscillator (LO) frequency and the sampling frequency (Fsamp) do not require computationally intensive mathematical operations. Instead, they involve a sequence of ±1 and 0 values. The complex multiplication of the input signal by the LO is replaced by a permutation of the input signal's quadrature components combined with sign inversions.

In general, complex frequency can be described by Euler's formula:

```math
A\cdot e^{i\cdot(\omega t + \varphi_0)} = A\cdot\cos(\omega t + \varphi_0) + i\cdot A\cdot\sin(\omega t + \varphi_0) = Re( t ) + i\cdot Im( t )
```

The frequency of the local oscillator (LO), described by Euler's formula, is given by:

```math
e^{i\cdot(\omega_{LO} \cdot t )} = cos(\omega_{LO} \cdot t ) + i\cdot \sin(\omega_{LO} \cdot t ) = Re_{LO}( t ) + i\cdot Im_{LO}( t )
```

For digital implementation, the time variable t is replaced by the sample index n.

```math
e^{i\cdot(\omega_{LO} \cdot n )} = cos(\omega_{LO} \cdot n ) + i\cdot \sin(\omega_{LO} \cdot n ) = Re_{LO}( n ) + i\cdot Im_{LO}( n )
```

LO samples for $+ F_{sample}/4$:
*      n: 0, 1, 2, 3

	| $n$ | $\varphi_n,$<br>$deg$ | $\varphi_n,$<br>$rad$ |$Re_{LO_n}$|$Im_{LO_n}$|$Re_{IN_n}$|$Im_{IN_n}$|$Mixing$|$Re_{MIXn}$|$Im_{MIXn}$|
	| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
	| 0 | 0 | $0\cdot\pi/2$   | 1  | 0  |$Re_{IN_0}$|$Im_{IN_0}$| $(1\cdot Re_{IN_0} - 0\cdot Im_{IN_0} )+j\cdot (1\cdot Im_{IN_0} + 0\cdot Re_{IN_0})$ |$Re_{IN_0}$|$Im_{IN_0}$|
	| 1 | 90 | $1\cdot\pi/2$  | 0  | 1  |$Re_{IN_1}$|$Im_{IN_1}$| $(0\cdot Re_{IN_1} - 1\cdot Im_{IN_1} )+j\cdot (0\cdot Im_{IN_1} + 1\cdot Re_{IN_1})$ |$\text{-} Im_{IN_1}$|$Re_{IN_1}$|
	| 2 | 180 | $2\cdot\pi/2$ | -1 | 0  |$Re_{IN_2}$|$Im_{IN_2}$| $(\text{-}1\cdot Re_{IN_2} - 0\cdot Im_{IN_2} )+j\cdot (\text{-}1\cdot Im_{IN_2} + 0\cdot Re_{IN_2})$ |$\text{-} Re_{IN_2}$|$\text{-} Im_{IN_2}$|
	| 3 | 270 | $3\cdot\pi/2$ | 0  | -1 |$Re_{IN_3}$|$Im_{IN_3}$| $(0\cdot Re_{IN_3} + 1\cdot Im_{IN_3} )+j\cdot (0\cdot Im_{IN_3} - 1\cdot Re_{IN_3})$ |$Im_{IN_3}$|$\text{-} Re_{IN_3}$|



LO samples for $- F_{sample}/4$:
*      n: 0, 1, 2, 3
	| $n$ | $\varphi_n,$<br>$deg$ | $\varphi_n,$<br>$rad$ |$Re_{LO_n}$|$Im_{LO_n}$|$Re_{IN_n}$|$Im_{IN_n}$|$Mixing$|$Re_{MIXn}$|$Im_{MIXn}$|
	| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
	| 0 | 0 | $0\cdot\pi/2$   | 1  | 0  |$Re_{IN_0}$|$Im_{IN_0}$| $(1\cdot Re_{IN_0} - 0\cdot Im_{IN_0} )+j\cdot (1\cdot Im_{IN_0} + 0\cdot Re_{IN_0})$ |$Re_{IN_0}$|$Im_{IN_0}$|
	| 1 | 270 | $3\cdot\pi/2$ | 0  | -1 |$Re_{IN_1}$|$Im_{IN_1}$| $(0\cdot Re_{IN_1} + 1\cdot Im_{IN_1} )+j\cdot (0\cdot Im_{IN_1} - 1\cdot Re_{IN_1})$ |$Im_{IN_1}$|$\text{-} Re_{IN_1}$|
	| 2 | 180 | $2\cdot\pi/2$ | -1 | 0  |$Re_{IN_2}$|$Im_{IN_2}$| $(\text{-}1\cdot Re_{IN_2} - 0\cdot Im_{IN_2} )+j\cdot (\text{-}1\cdot Im_{IN_2} + 0\cdot Re_{IN_2})$ |$\text{-} Re_{IN_2}$|$\text{-} Im_{IN_2}$|
	| 2 | 90 | $1\cdot\pi/2$  | 0  | 1  |$Re_{IN_3}$|$Im_{IN_3}$| $(0\cdot Re_{IN_3} - 1\cdot Im_{IN_3} )+j\cdot (0\cdot Im_{IN_3} + 1\cdot Re_{IN_3})$ |$\text{-} Im_{IN_3}$|$Re_{IN_3}$|

LO samples for $\pm F_{sample}/2$:
*      n: 0, 1, 2, 3

	| $n$ | $\varphi_n,$<br>$deg$ | $\varphi_n,$<br>$rad$ |$Re_{LO_n}$|$Im_{LO_n}$|$Re_{IN_n}$|$Im_{IN_n}$|$Mixing$|$Re_{MIXn}$|$Im_{MIXn}$|
	| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
	| 0 | 0 | $0\cdot\pi/2$   | 1  | 0  |$Re_{IN_0}$|$Im_{IN_0}$| $(1\cdot Re_{IN_0} - 0\cdot Im_{IN_0} )+j\cdot (1\cdot Im_{IN_0} + 0\cdot Re_{IN_0})$ |$Re_{IN_0}$|$Im_{IN_0}$|
	| 1 | 180 | $2\cdot\pi/2$ | -1 | 0  |$Re_{IN_1}$|$Im_{IN_1}$| $(\text{-}1\cdot Re_{IN_1} - 0\cdot Im_{IN_1} )+j\cdot (\text{-}1\cdot Im_{IN_1} + 0\cdot Re_{IN_1})$ |$\text{-} Re_{IN_1}$|$\text{-} Im_{IN_1}$|
	| 2 | 0 | $0\cdot\pi/2$   | 1  | 0  |$Re_{IN_2}$|$Im_{IN_2}$| $(1\cdot Re_{IN_2} - 0\cdot Im_{IN_2} )+j\cdot (1\cdot Im_{IN_2} + 0\cdot Re_{IN_2})$ |$Re_{IN_2}$|$Im_{IN_2}$|
	| 3 | 180 | $2\cdot\pi/2$ | -1 | 0  |$Re_{IN_3}$|$Im_{IN_3}$| $(\text{-}1\cdot Re_{IN_3} - 0\cdot Im_{IN_3} )+j\cdot (\text{-}1\cdot Im_{IN_3} + 0\cdot Re_{IN_3})$ |$\text{-} Re_{IN_3}$|$\text{-} Im_{IN_3}$|

LO samples for $\pm F_{sample}$ (no shift, transit mode):
*      n: 0, 1, 2, 3

	| $n$ | $\varphi_n,$<br>$deg$ | $\varphi_n,$<br>$rad$ |$Re_{LO_n}$|$Im_{LO_n}$|$Re_{IN_n}$|$Im_{IN_n}$|$Mixing$|$Re_{MIXn}$|$Im_{MIXn}$|
	| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
	| 0 | 0 | $0\cdot\pi/2$   | 1  | 0  |$Re_{IN_0}$|$Im_{IN_0}$| $(1\cdot Re_{IN_0} - 0\cdot Im_{IN_0} )+j\cdot (1\cdot Im_{IN_0} + 0\cdot Re_{IN_0})$ |$Re_{IN_0}$|$Im_{IN_0}$|
	| 1 | 0 | $0\cdot\pi/2$   | 1  | 0  |$Re_{IN_1}$|$Im_{IN_1}$| $(1\cdot Re_{IN_1} - 0\cdot Im_{IN_1} )+j\cdot (1\cdot Im_{IN_1} + 0\cdot Re_{IN_1})$ |$Re_{IN_1}$|$Im_{IN_1}$|
	| 2 | 0 | $0\cdot\pi/2$   | 1  | 0  |$Re_{IN_2}$|$Im_{IN_2}$| $(1\cdot Re_{IN_2} - 0\cdot Im_{IN_2} )+j\cdot (1\cdot Im_{IN_2} + 0\cdot Re_{IN_2})$ |$Re_{IN_2}$|$Im_{IN_2}$|
	| 3 | 0 | $0\cdot\pi/2$   | 1  | 0  |$Re_{IN_3}$|$Im_{IN_3}$| $(1\cdot Re_{IN_3} - 0\cdot Im_{IN_3} )+j\cdot (1\cdot Im_{IN_3} + 0\cdot Re_{IN_3})$ |$Re_{IN_3}$|$Im_{IN_3}$|


*      Test Tables 



	| Index,n | Phase, deg | Phase, rad | $Re_{LO}(n),$<br>$\cos(\varphi_n)$ | $Im_{LO}(n),$<br>$\sin(\varphi_n)$ |
	| :---: | :---: | :---: | :---: | :---: |
	| 0 | 0 | $0\cdot\pi/2$ | 1 | 0 |
	| 1 | 0 | $0\cdot\pi/2$ | 1 | 0 |
	| 2 | 0 | $0\cdot\pi/2$ | 1 | 0 |
	| 3 | 0 | $0\cdot\pi/2$ | 1 | 0 |

	| Index,n | Phase, deg | Phase, rad | $Re_{LOn},$<br>$\cos(\varphi_n)$ | $Im_{LOn},$<br>$\sin(\varphi_n)$ |
	| :---: | :---: | :---: | :---: | :---: |
	| 0 | 0 | $0\cdot\pi/2$ | 1 | 0 |
	| 1 | 0 | $0\cdot\pi/2$ | 1 | 0 |
	| 2 | 0 | $0\cdot\pi/2$ | 1 | 0 |
	| 3 | 0 | $0\cdot\pi/2$ | 1 | 0 |

	| Index,<br>n | Phase,<br>deg | Phase, rad |$Re_{LO}$|$Im_{LO}$|$Re_{INn}$|$Im_{INn}$|Mixing|$Re_{MIXn}$|$Im_{MIXn}$|
	| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
	| 0 | 0 | $0\cdot\pi/2$ | 1 | 0 |$Re_{IN0}$|$Im_{IN0}$| $(1\cdot Re_{IN0} - 0\cdot Im_{IN0} )+j\cdot (1\cdot Im_{IN0} + 0\cdot Re_{IN0})$ |$Re_{IN0}$|$Im_{IN0}$|
	| 1 | 90 | $1\cdot\pi/2$ | 0 | 1 |$Re_{IN1}$|$Im_{IN1}$| $(0\cdot Re_{IN1} - 1\cdot Im_{IN1} )+j\cdot (0\cdot Im_{IN1} + 1\cdot Re_{IN1})$ |$-Im_{IN1}$|$Re_{IN1}$|
	| 2 | 180 | $2\cdot\pi/2$ | -1 | 0 |$Re_{IN2}$|$Im_{IN2}$| $(-1\cdot Re_{IN2} - 0\cdot Im_{IN2} )+j\cdot (-1\cdot Im_{IN2} + 0\cdot Re_{IN2})$ |$-Re_{IN2}$|$-Im_{IN2}$|
	| 3 | 270 | $3\cdot\pi/2$ | 0 | -1 |$Re_{IN3}$|$Im_{IN3}$| $(0\cdot Re_{IN3} +1\cdot Im_{IN3} )+j\cdot (0\cdot Im_{IN3} -1\cdot Re_{IN3})$ |$Im_{IN3}$|$-Re_{IN3}$|

	| Index,<br>n | Phase,<br>deg | Phase,<br>rad |$I_{LOn}$|$Q_{LOn}$|$I_{INn}$|$Q_{INn}$|Mixing|$I_{MIXn}$|$Q_{MIXn}$|
	| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
	| 0 | 0 | $0\cdot\pi/2$ | 1 | 0 |$I_{IN0}$|$Q_{IN0}$| $(1\cdot I_{In0} - 0\cdot Q_{In0} )+j\cdot (1\cdot Q_{IN0} + 0\cdot I_{IN0})$ |$I_{IN0}$|$Q_{IN0}$|
	| 1 | 90 | $1\cdot\pi/2$ | 0 | 1 |$I_{IN1}$|$Q_{IN1}$| $(0\cdot I_{IN1} - 1\cdot Q_{IN1} )+j\cdot (0\cdot Q_{IN1} + 1\cdot I_{IN1})$ |$-Q_{IN1}$|$I_{IN1}$|
	| 2 | 180 | $2\cdot\pi/2$ | -1 | 0 |$I_{IN2}$|$Q_{IN2}$| $(-1\cdot I_{IN2} - 0\cdot Q_{IN2} )+j\cdot (-1\cdot Q_{IN2} + 0\cdot I_{IN2})$ |$-I_{IN2}$|$-Q_{IN2}$|
	| 3 | 270 | $3\cdot\pi/2$ | 0 | -1 |$I_{IN3}$|$Q_{IN3}$| $(0\cdot I_{IN3} +1\cdot Q_{IN3} )+j\cdot (0\cdot Q_{IN3} -1\cdot I_{IN3})$ |$Q_{IN3}$|$-I_{IN3}$|


	| Index,<br>n | Phase, rad |$Re_{LO}$|$Im_{LO}$|$Re_{INn}$|$Im_{INn}$|Mixing|$Re_{MIXn}$|$Im_{MIXn}$|
	| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
	| 0 | $0\cdot\pi/2$ | 1 | 0 |$Re_{IN0}$|$Im_{IN0}$| $(1\cdot Re_{IN0} - 0\cdot Im_{IN0} )+j\cdot (1\cdot Im_{IN0} + 0\cdot Re_{IN0})$ |$Re_{IN0}$|$Im_{IN0}$|
	| 1 | $1\cdot\pi/2$ | 0 | 1 |$Re_{IN1}$|$Im_{IN1}$| $(0\cdot Re_{IN1} - 1\cdot Im_{IN1} )+j\cdot (0\cdot Im_{IN1} + 1\cdot Re_{IN1})$ |$-Im_{IN1}$|$Re_{IN1}$|
	| 2 | $2\cdot\pi/2$ | -1 | 0 |$Re_{IN2}$|$Im_{IN2}$| $(-1\cdot Re_{IN2} - 0\cdot Im_{IN2} )+j\cdot (-1\cdot Im_{IN2} + 0\cdot Re_{IN2})$ |$-Re_{IN2}$|$-Im_{IN2}$|
	| 3 | $3\cdot\pi/2$ | 0 | -1 |$Re_{IN3}$|$Im_{IN3}$| $(0\cdot Re_{IN3} +1\cdot Im_{IN3} )+j\cdot (0\cdot Im_{IN3} -1\cdot Re_{IN3})$ |$Im_{IN3}$|$-Re_{IN3}$|

	| n | Phase,<br>deg | Phase, rad |$Re_{LO}$|$Im_{LO}$|$Re_{INn}$|$Im_{INn}$|Mixing|$Re_{MIXn}$|$Im_{MIXn}$|
	| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
	| 0 | 0 | $0\cdot\pi/2$ | 1 | 0 |$Re_{IN0}$|$Im_{IN0}$| $(1\cdot Re_{IN0} - 0\cdot Im_{IN0} )+j\cdot (1\cdot Im_{IN0} + 0\cdot Re_{IN0})$ |$Re_{IN0}$|$Im_{IN0}$|
	| 1 | 90 | $1\cdot\pi/2$ | 0 | 1 |$Re_{IN1}$|$Im_{IN1}$| $(0\cdot Re_{IN1} - 1\cdot Im_{IN1} )+j\cdot (0\cdot Im_{IN1} + 1\cdot Re_{IN1})$ |$-Im_{IN1}$|$Re_{IN1}$|
	| 2 | 180 | $2\cdot\pi/2$ | -1 | 0 |$Re_{IN2}$|$Im_{IN2}$| $(-1\cdot Re_{IN2} - 0\cdot Im_{IN2} )+j\cdot (-1\cdot Im_{IN2} + 0\cdot Re_{IN2})$ |$-Re_{IN2}$|$-Im_{IN2}$|
	| 3 | 270 | $3\cdot\pi/2$ | 0 | -1 |$Re_{IN3}$|$Im_{IN3}$| $(0\cdot Re_{IN3} +1\cdot Im_{IN3} )+j\cdot (0\cdot Im_{IN3} -1\cdot Re_{IN3})$ |$Im_{IN3}$|$-Re_{IN3}$|

	| n | $\varphi_n,$<br>$deg$ | $\varphi_n,$<br>$rad$ |$Re_{LO}$|$Im_{LO}$|$Re_{INn}$|$Im_{INn}$|Mixing|$Re_{MIXn}$|$Im_{MIXn}$|
	| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
	| 0 | 0 | $0\cdot\pi/2$ | 1 | 0 |$Re_{IN0}$|$Im_{IN0}$| $(1\cdot Re_{IN0} - 0\cdot Im_{IN0} )+j\cdot (1\cdot Im_{IN0} + 0\cdot Re_{IN0})$ |$Re_{IN0}$|$Im_{IN0}$|
	| 1 | 90 | $1\cdot\pi/2$ | 0 | 1 |$Re_{IN1}$|$Im_{IN1}$| $(0\cdot Re_{IN1} - 1\cdot Im_{IN1} )+j\cdot (0\cdot Im_{IN1} + 1\cdot Re_{IN1})$ |$\text{-} Im_{IN1}$|$Re_{IN1}$|
	| 2 | 180 | $2\cdot\pi/2$ | -1 | 0 |$Re_{IN2}$|$Im_{IN2}$| $(\text{-}1\cdot Re_{IN2} - 0\cdot Im_{IN2} )+j\cdot (\text{-}1\cdot Im_{IN2} + 0\cdot Re_{IN2})$ |$\text{-} Re_{IN2}$|$\text{-} Im_{IN2}$|
	| 3 | 270 | $3\cdot\pi/2$ | 0 | -1 |$Re_{IN3}$|$Im_{IN3}$| $(0\cdot Re_{IN3} +1\cdot Im_{IN3} )+j\cdot (0\cdot Im_{IN3} -1\cdot Re_{IN3})$ |$Im_{IN3}$|$\text{-} Re_{IN3}$|


	| n | $\varphi_n,$<br>$deg$ | $\varphi_n,$<br>$rad$ |$Re_{LO}$|$Im_{LO}$|$Re_{IN_n}$|$Im_{IN_n}$|Mixing|$Re_{MIXn}$|$Im_{MIXn}$|
	| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
	| 0 | 0 | $0\cdot\pi/2$   | 1  | 0  |$Re_{IN0}$|$Im_{IN0}$| $(1\cdot Re_{IN0} - 0\cdot Im_{IN0} )+j\cdot (1\cdot Im_{IN0} + 0\cdot Re_{IN0})$ |$Re_{IN0}$|$Im_{IN0}$|
	| 1 | 90 | $1\cdot\pi/2$  | 0  | 1  |$Re_{IN1}$|$Im_{IN1}$| $(0\cdot Re_{IN1} - 1\cdot Im_{IN1} )+j\cdot (0\cdot Im_{IN1} + 1\cdot Re_{IN1})$ |$\text{-} Im_{IN1}$|$Re_{IN1}$|
	| 2 | 180 | $2\cdot\pi/2$ | -1 | 0  |$Re_{IN2}$|$Im_{IN2}$| $(-1\cdot Re_{IN2} - 0\cdot Im_{IN2} )+j\cdot (-1\cdot Im_{IN2} + 0\cdot Re_{IN2})$ |$\text{-} Re_{IN2}$|$\text{-} Im_{IN2}$|
	| 3 | 270 | $3\cdot\pi/2$ | 0  | -1 |$Re_{IN3}$|$Im_{IN3}$| $(0\cdot Re_{IN3} +1\cdot Im_{IN3} )+j\cdot (0\cdot Im_{IN3} -1\cdot Re_{IN3})$ |$Im_{IN3}$|$\text{-} Re_{IN3}$|
	

	| n | $\varphi_n,$<br>$deg$ | $\varphi_n,$<br>$rad$ |$Re_{LO}$|$Im_{LO}$|$Re_{IN_n}$|$Im_{IN_n}$|Mixing|$Re_{MIXn}$|$Im_{MIXn}$|
	| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
	| 0 | 0 | $0\cdot\pi/2$   | 1  | 0  |$Re_{IN_0}$|$Im_{IN_0}$| $(1\cdot Re_{IN_0} - 0\cdot Im_{IN_0} )+j\cdot (1\cdot Im_{IN_0} + 0\cdot Re_{IN_0})$ |$Re_{IN_0}$|$Im_{IN_0}$|
	| 1 | 90 | $1\cdot\pi/2$  | 0  | 1  |$Re_{IN_1}$|$Im_{IN_1}$| $(0\cdot Re_{IN_1} - 1\cdot Im_{IN_1} )+j\cdot (0\cdot Im_{IN_1} + 1\cdot Re_{IN_1})$ |$\text{-} Im_{IN_1}$|$Re_{IN_1}$|
	| 2 | 180 | $2\cdot\pi/2$ | -1 | 0  |$Re_{IN_2}$|$Im_{IN_2}$| $(-1\cdot Re_{IN_2} - 0\cdot Im_{IN_2} )+j\cdot (-1\cdot Im_{IN_2} + 0\cdot Re_{IN_2})$ |$\text{-} Re_{IN_2}$|$\text{-} Im_{IN_2}$|
	| 3 | 270 | $3\cdot\pi/2$ | 0  | -1 |$Re_{IN_3}$|$Im_{IN_3}$| $(0\cdot Re_{IN_3} +1\cdot Im_{IN_3} )+j\cdot (0\cdot Im_{IN_3} -1\cdot Re_{IN_3})$ |$Im_{IN_3}$|$\text{-} Re_{IN_3}$|
	

	| n | $\varphi_n,$<br>$deg$ | $\varphi_n,$<br>$rad$ |$Re_{LO}$|$Im_{LO}$|$Re_{IN_n}$|$Im_{IN_n}$|Mixing|$Re_{MIXn}$|$Im_{MIXn}$|
	| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
	| 0 | 0 | $0\cdot\pi/2$   | 1  | 0  |$Re_{IN_0}$|$Im_{IN_0}$| $(1\cdot Re_{IN_0} - 0\cdot Im_{IN_0} )+j\cdot (1\cdot Im_{IN_0} + 0\cdot Re_{IN_0})$ |$Re_{IN_0}$|$Im_{IN_0}$|
	| 1 | 90 | $1\cdot\pi/2$  | 0  | 1  |$Re_{IN_1}$|$Im_{IN_1}$| $(0\cdot Re_{IN_1} - 1\cdot Im_{IN_1} )+j\cdot (0\cdot Im_{IN_1} + 1\cdot Re_{IN_1})$ |$\text{-} Im_{IN_1}$|$Re_{IN_1}$|
	| 2 | 180 | $2\cdot\pi/2$ | -1 | 0  |$Re_{IN_2}$|$Im_{IN_2}$| $(\text{-}1\cdot Re_{IN_2} - 0\cdot Im_{IN_2} )+j\cdot (\text{-}1\cdot Im_{IN_2} + 0\cdot Re_{IN_2})$ |$\text{-} Re_{IN_2}$|$\text{-} Im_{IN_2}$|
	| 3 | 270 | $3\cdot\pi/2$ | 0  | -1 |$Re_{IN_3}$|$Im_{IN_3}$| $(0\cdot Re_{IN_3} -\text{-}1\cdot Im_{IN_3} )+j\cdot (0\cdot Im_{IN_3} +\text{-}1\cdot Re_{IN_3})$ |$Im_{IN_3}$|$\text{-} Re_{IN_3}$|
	

	

	| n | $\varphi_n,$<br>$deg$ | $\varphi_n,$<br>$rad$ |$Re_{LO}$|$Im_{LO}$|$Re_{IN_n}$|$Im_{IN_n}$|Mixing|$Re_{MIXn}$|$Im_{MIXn}$|
	| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
	| 0 | 0 | $0\cdot\pi/2$   | 1  | 0  |$Re_{IN_0}$|$Im_{IN_0}$| $(1\cdot Re_{IN_0} - 0\cdot Im_{IN_0} )+j\cdot (1\cdot Im_{IN_0} + 0\cdot Re_{IN_0})$ |$Re_{IN_0}$|$Im_{IN_0}$|
	| 1 | 90 | $1\cdot\pi/2$  | 0  | 1  |$Re_{IN_1}$|$Im_{IN_1}$| $(0\cdot Re_{IN_1} - 1\cdot Im_{IN_1} )+j\cdot (0\cdot Im_{IN_1} + 1\cdot Re_{IN_1})$ |$\text{-} Im_{IN_1}$|$Re_{IN_1}$|
	| 2 | 180 | $2\cdot\pi/2$ | -1 | 0  |$Re_{IN_2}$|$Im_{IN_2}$| $((\text{-}1)\cdot Re_{IN_2} - 0\cdot Im_{IN_2} )+j\cdot ((\text{-}1)\cdot Im_{IN_2} + 0\cdot Re_{IN_2})$ |$\text{-} Re_{IN_2}$|$\text{-} Im_{IN_2}$|
	| 3 | 270 | $3\cdot\pi/2$ | 0  | -1 |$Re_{IN_3}$|$Im_{IN_3}$| $(0\cdot Re_{IN_3} -(\text{-}1)\cdot Im_{IN_3} )+j\cdot (0\cdot Im_{IN_3} +(\text{-}1)\cdot Re_{IN_3})$ |$Im_{IN_3}$|$\text{-} Re_{IN_3}$|

	

	| n | $\varphi_n,$<br>$deg$ | $\varphi_n,$<br>$rad$ |$Re_{LO_n}$|$Im_{LO_n}$|$Re_{IN_n}$|$Im_{IN_n}$|Mixing|$Re_{MIXn}$|$Im_{MIXn}$|
	| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
	| 0 | 0 | $0\cdot\pi/2$   | 1  | 0  |$Re_{IN_0}$|$Im_{IN_0}$| $(1\cdot Re_{IN_0} - 0\cdot Im_{IN_0} )+j\cdot (1\cdot Im_{IN_0} + 0\cdot Re_{IN_0})$ |$Re_{IN_0}$|$Im_{IN_0}$|
	| 1 | 90 | $1\cdot\pi/2$  | 0  | 1  |$Re_{IN_1}$|$Im_{IN_1}$| $(0\cdot Re_{IN_1} - 1\cdot Im_{IN_1} )+j\cdot (0\cdot Im_{IN_1} + 1\cdot Re_{IN_1})$ |$\text{-} Im_{IN_1}$|$Re_{IN_1}$|
	| 2 | 180 | $2\cdot\pi/2$ | -1 | 0  |$Re_{IN_2}$|$Im_{IN_2}$| $((\text{-}1)\cdot Re_{IN_2} - 0\cdot Im_{IN_2} )+j\cdot ((\text{-}1)\cdot Im_{IN_2} + 0\cdot Re_{IN_2})$ |$\text{-} Re_{IN_2}$|$\text{-} Im_{IN_2}$|
	| 3 | 270 | $3\cdot\pi/2$ | 0  | -1 |$Re_{IN_3}$|$Im_{IN_3}$| $(0\cdot Re_{IN_3} -(\text{-}1)\cdot Im_{IN_3} )+j\cdot (0\cdot Im_{IN_3} +(\text{-}1)\cdot Re_{IN_3})$ |$Im_{IN_3}$|$\text{-} Re_{IN_3}$|



	| $n$ | $\varphi_n,$<br>$deg$ | $\varphi_n,$<br>$rad$ |$Re_{LO_n}$|$Im_{LO_n}$|$Re_{IN_n}$|$Im_{IN_n}$|$Mixing$|$Re_{MIXn}$|$Im_{MIXn}$|
	| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
	| 0 | 0 | $0\cdot\pi/2$   | 1  | 0  |$Re_{IN_0}$|$Im_{IN_0}$| $(1\cdot Re_{IN_0} - 0\cdot Im_{IN_0} )+j\cdot (1\cdot Im_{IN_0} + 0\cdot Re_{IN_0})$ |$Re_{IN_0}$|$Im_{IN_0}$|
	| 1 | 90 | $1\cdot\pi/2$  | 0  | 1  |$Re_{IN_1}$|$Im_{IN_1}$| $(0\cdot Re_{IN_1} - 1\cdot Im_{IN_1} )+j\cdot (0\cdot Im_{IN_1} + 1\cdot Re_{IN_1})$ |$\text{-} Im_{IN_1}$|$Re_{IN_1}$|
	| 2 | 180 | $2\cdot\pi/2$ | -1 | 0  |$Re_{IN_2}$|$Im_{IN_2}$| $(\text{-}1\cdot Re_{IN_2} - 0\cdot Im_{IN_2} )+j\cdot (\text{-}1\cdot Im_{IN_2} + 0\cdot Re_{IN_2})$ |$\text{-} Re_{IN_2}$|$\text{-} Im_{IN_2}$|
	| 3 | 270 | $3\cdot\pi/2$ | 0  | -1 |$Re_{IN_3}$|$Im_{IN_3}$| $(0\cdot Re_{IN_3} + 1\cdot Im_{IN_3} )+j\cdot (0\cdot Im_{IN_3} - 1\cdot Re_{IN_3})$ |$Im_{IN_3}$|$\text{-} Re_{IN_3}$|



	| $n$ | $\varphi_n,$<br>$deg$ | $\varphi_n,$<br>$rad$ |$Re_{LO_n}$|$Im_{LO_n}$|$Re_{IN_n}$|$Im_{IN_n}$|$Mixing$|$Re_{MIXn}$|$Im_{MIXn}$|
	| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
	| 0 | 0 | $0\cdot\pi/2$   | 1  | 0  |$Re_{IN_0}$|$Im_{IN_0}$| $(1\cdot Re_{IN_0} - 0\cdot Im_{IN_0} )+j\cdot (1\cdot Im_{IN_0} + 0\cdot Re_{IN_0})$ |$Re_{IN_0}$|$Im_{IN_0}$|
	| 1 | 90 | $1\cdot\pi/2$  | 0  | 1  |$Re_{IN_1}$|$Im_{IN_1}$| $(0\cdot Re_{IN_1} - 1\cdot Im_{IN_1} )+j\cdot (0\cdot Im_{IN_1} + 1\cdot Re_{IN_1})$ |$\text{-} Im_{IN_1}$|$Re_{IN_1}$|
	| 2 | 180 | $2\cdot\pi/2$ | -1 | 0  |$Re_{IN_2}$|$Im_{IN_2}$| $(-1\cdot Re_{IN_2} - 0\cdot Im_{IN_2} )+j\cdot (-1\cdot Im_{IN_2} + 0\cdot Re_{IN_2})$ |$\text{-} Re_{IN_2}$|$\text{-} Im_{IN_2}$|
	| 3 | 270 | $3\cdot\pi/2$ | 0  | -1 |$Re_{IN_3}$|$Im_{IN_3}$| $(0\cdot Re_{IN_3} + 1\cdot Im_{IN_3} )+j\cdot (0\cdot Im_{IN_3} - 1\cdot Re_{IN_3})$ |$Im_{IN_3}$|$\text{-} Re_{IN_3}$|












	| Index,n | Phase,deg | Phase, rad |$Re_{LO}$|$Im_{LO}$|$Re_{INn}$|$Im_{INn}$|$Re_{MIXn}$|$Im_{MIXn}$|
	| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
	| 0 | 0   | $0\cdot\pi/2$ | 1  | 0  |$Re_{IN0}$|$Im_{IN0}$|$Re_{IN0}$ |$Im_{IN0}$ |
	| 1 | 90  | $1\cdot\pi/2$ | 0  | 1  |$Re_{IN1}$|$Im_{IN1}$|$-Im_{IN1}$|$Re_{IN1}$ |
	| 2 | 180 | $2\cdot\pi/2$ | -1 | 0  |$Re_{IN2}$|$Im_{IN2}$|$-Re_{IN2}$|$-Im_{IN2}$|
	| 3 | 270 | $3\cdot\pi/2$ | 0  | -1 |$Re_{IN3}$|$Im_{IN3}$|$Im_{IN3}$ |$-Re_{IN3}$|



<div align="center">
<table>
  <thead>
    <tr>
      <th><sub>Index, n</sub></th>
      <th><sub>Phase, deg</sub></th>
      <th><sub>Phase, rad</sub></th>
      <th><sub>Re<sub>LO</sub></sub></th>
      <th><sub>Im<sub>LO</sub></sub></th>
      <th><sub>Re<sub>INn</sub></sub></th>
      <th><sub>Im<sub>INn</sub></sub></th>
      <th><sub>Mixing</sub></th>
      <th><sub>Re<sub>MIXn</sub></sub></th>
      <th><sub>Im<sub>MIXn</sub></sub></th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>0</td><td>0</td><td>0·π/2</td>
      <td>1</td><td>0</td>
      <td>Re<sub>IN0</sub></td><td>Im<sub>IN0</sub></td>
      <td><sub>(1·Re<sub>IN0</sub> − 0·Im<sub>IN0</sub>) + j·(1·Im<sub>IN0</sub> + 0·Re<sub>IN0</sub>)</sub></td>
      <td>Re<sub>IN0</sub></td><td>Im<sub>IN0</sub></td>
    </tr>
    <tr>
      <td>1</td><td>90</td><td>1·π/2</td>
      <td>0</td><td>1</td>
      <td>Re<sub>IN1</sub></td><td>Im<sub>IN1</sub></td>
      <td><sub>(0·Re<sub>IN1</sub> − 1·Im<sub>IN1</sub>) + j·(0·Im<sub>IN1</sub> + 1·Re<sub>IN1</sub>)</sub></td>
      <td>−Im<sub>IN1</sub></td><td>Re<sub>IN1</sub></td>
    </tr>
    <tr>
      <td>2</td><td>180</td><td>2·π/2</td>
      <td>−1</td><td>0</td>
      <td>Re<sub>IN2</sub></td><td>Im<sub>IN2</sub></td>
      <td><sub>(−1·Re<sub>IN2</sub> − 0·Im<sub>IN2</sub>) + j·(−1·Im<sub>IN2</sub> + 0·Re<sub>IN2</sub>)</sub></td>
      <td>−Re<sub>IN2</sub></td><td>−Im<sub>IN2</sub></td>
    </tr>
    <tr>
      <td>3</td><td>270</td><td>3·π/2</td>
      <td>0</td><td>−1</td>
      <td>Re<sub>IN3</sub></td><td>Im<sub>IN3</sub></td>
      <td><sub>(0·Re<sub>IN3</sub> + 1·Im<sub>IN3</sub>) + j·(0·Im<sub>IN3</sub> − 1·Re<sub>IN3</sub>)</sub></td>
      <td>Im<sub>IN3</sub></td><td>−Re<sub>IN3</sub></td>
    </tr>
  </tbody>
</table>
</div>
