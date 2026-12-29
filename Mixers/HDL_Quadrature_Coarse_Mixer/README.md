# The HDL_Quadrature_Coarse_Mixer.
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

# Parameters:
**MIXER_TYPE** - Supported frequency shift values.

Valid values:
*		MIXER_TYPE==0: -Fsample/4 ; 
		MIXER_TYPE==1: +Fsample/4 ; 
		MIXER_TYPE==2: ±Fsample/2 ;  
		MIXER_TYPE>=3: ±Fsample (No shift ) ;


**DATA_WIDTH** - Bit width of input and output data buses.

Valid values:
*     DATA_WIDTH==1,2,3..N
