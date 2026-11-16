A HDL_Quadrature_Coarse_Mixer  is used to shift the spectrum of a complex signal by a fixed frequency value. The available shift values ​​are  $\pm F_{sample}/4$ and $F_{sample}/2$. This is because these specific frequencies do not require complex mathematical computations for their synthesis. The complex multiplication operations are replaced by the swapping of quadrature components and the inversion of the quadrature components of the input signal.

Complex frequency is described by Euler's formula:

```math
A\cdot e^{i\cdot(\omega t + \varphi_0)} = A\cdot\cos(\omega t + \varphi_0) + i\cdot A\cdot\sin(\omega t + \varphi_0)
```
