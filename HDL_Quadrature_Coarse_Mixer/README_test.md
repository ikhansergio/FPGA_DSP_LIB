**The Cauchy-Schwarz Inequality**\
$$\left( \sum_{k=1}^n a_k b_k \right)^2 \leq \left( \sum_{k=1}^n a_k^2 \right) \left( \sum_{k=1}^n b_k^2 \right)$$


Формула Эйлера:

\[e^{i\varphi} = \cos(\varphi) + i\sin(\varphi)\]

Выражение тригонометрических функций через комплексную экспоненту:

```math
\cos(\varphi) = \frac{e^{i\varphi} + e^{-i\varphi}}{2}, \qquad \sin(\varphi) = \frac{e^{i\varphi} - e^{-i\varphi}}{2i}
```

Общий случай для \$`z = x + iy`$:

$$
e^{x + iy} = e^x \cdot \left(\cos(y) + i\sin(y)\right)
$$


### Основные формулы алгоритма

Формула Эйлера:
$$
e^{i\varphi} = \cos(\varphi) + i\sin(\varphi)
$$

Выражение тригонометрических функций через комплексную экспоненту:
$$
\cos(\varphi) = \frac{e^{i\varphi} + e^{-i\varphi}}{2}, \qquad \sin(\varphi) = \frac{e^{i\varphi} - e^{-i\varphi}}{2i}
$$

Общий случай для $z = x + iy$:
$$
e^{x + iy} = e^x \cdot \left(\cos(y) + i\sin(y)\right)
$$

```math
e^{i\(\varphi\)} \(= \cos(\varphi) + i\sin(\varphi)\)
```


Выражение тригонометрических функций через комплексную экспоненту:
$$
\cos(\varphi) = \frac{e^{i\varphi} + e^{-i\varphi}}{2}, \qquad \sin(\varphi) = \frac{e^{i\varphi} - e^{-i\varphi}}{2i}
$$


Выражение тригонометрических функций через комплексную экспоненту:

```math
\cos(\varphi) = \frac{e^{i\varphi} + e^{-i\varphi}}{2}, \qquad \sin(\varphi) = \frac{e^{i\varphi} - e^{-i\varphi}}{2i}
```









## Математическое описание алгоритма

В основе вычислений лежит **формула Эйлера**, связывающая комплексную экспоненту с тригонометрическими функциями:

```math
e^{i\(\varphi\)} \(= \cos(\varphi) + i\sin(\varphi)\)
```

Для произвольного комплексного числа $`z = x + iy`$ экспонента вычисляется как:

```math
e^{z} = e^{x + iy} = e^{x} \(\cdot \left(\cos(y) + i\sin(y)\right)\)
```

Обратный переход — выражение синуса и косинуса через комплексную экспоненту:

```math
\(\cos(\varphi) = \frac{e^{i\varphi} + e^{-i\varphi}}{2}, \qquad \sin(\varphi) = \frac\){e^{i\(\varphi\)} - e^{-i\(\varphi\)}}{2i}
```



Гармоническое колебание с круговой частотой $`\omega`$ и начальной фазой $`\varphi_0`$ можно представить в комплексной форме через формулу Эйлера:

```math
e^{i\((\omega t + \varphi_0)\)} \(= \cos(\omega t + \varphi_0) + i\sin(\omega t + \varphi_0)\)
```

Если ввести комплексную амплитуду $`\dot{A} = A e^{i\varphi_0}`$, то сигнал записывается компактно:

```math
\(\dot{s}(t) = \dot{A}\) e^{i\(\omega\) t} = A e^{i\((\omega t + \varphi_0)\)}
```

Выделение действительной и мнимой частей сигнала (косинусной и синусной составляющих):

```math
\(\cos(\omega t) = \operatorname{Re}\left(e^{i\omega t}\right) = \frac\){e^{i\(\omega\) t} + e^{-i\(\omega\) t}}{2}
```

```math
\(\sin(\omega t) = \operatorname{Im}\left(e^{i\omega t}\right) = \frac\){e^{i\(\omega\) t} - e^{-i\(\omega\) t}}{2i}
```


