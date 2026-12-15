# A 32.93% lower density of base-2 non-Wieferich primes

This short supplement strengthens the numerical bound in the [determinant proof](non-wieferich-density.pdf) without changing its matrix argument. The starting point is equation (11) in that proof. Put
$$
\Delta=\frac{50}{11}-\frac{13}{8}-\frac34\log 3,
\qquad
v(t)=\begin{cases}
11t-1&1/11\le t\le1/7,\\
4t&1/7\le t\le1/5,\\
1-t&1/5\le t\le1,\\
0&\text{otherwise}.
\end{cases}
$$
If $\mathcal O=\{p>2:2^{p-1}\not\equiv1\pmod{p^2}\}$, equation (11) reads
$$
\sum_{p\in\mathcal O}v\!\left(\frac{p}{12n}\right)\log p
\ \ge\ (\Delta+o(1))n
$$
as even $n\longrightarrow\infty$.

Let $s_j=51/(40\cdot6^j)$, $0\le j\le4$, and put $V(t)=\sum_{j=0}^{4}v(t/s_j)$. Apply the inequality at the five even matrix dimensions $n_j=2\lfloor s_jX/24\rfloor$. Rounding changes the weighted sums by $o(X)$ because $v$ is uniformly Lipschitz, the support is $O(X)$, and the weighted prime count there is $O(X)$. On summing and dividing by $X$, the lower bound is $\Delta\sum_j s_j/12+o(1)$.

The largest matrix here can see primes beyond $X$. Bound that part using *all* primes. By the prime number theorem its normalized contribution is at most 
$$
\int_1^{s_0}(1-t/s_0)\,dt+o(1)=\frac{121}{4080}+o(1).
$$
For primes up to $X$, use $V\le h+(V-h)_+$, where $h=327/500$. The constant part contributes at most $h\log X\,\#\{p\in\mathcal O:p\le X\}/X$, and the excess is bounded again using all primes. The weighted prime number theorem for continuous piecewise linear functions gives
$$
\liminf_{X\to\infty}\frac{\#\{p\in\mathcal O:p\le X\}}{\pi(X)}
\ge \frac1h\left(\frac{\Delta}{12}\sum_{j=0}^4 s_j
      -\frac{121}{4080}-\int_0^1(V(t)-h)_+\,dt\right).
$$

The sum of scales is $5287/3456$ and the last integral is $142294539/6400000000$. These are exact rational calculations; the code below reproduces them. Using $\log 3<1098612288669/10^{12}$, the displayed lower bound exceeds $3293/10000$ (in fact it is greater than $0.32932476234$). The log bound follows by summing the first 20 terms of $2\sum_{k\ge0}(1/2)^{2k+1}/(2k+1)$ and bounding the remaining terms by a geometric series.

~~~python
from fractions import Fraction as Q

s = [Q(51, 40 * 6**j) for j in range(5)]
h = Q(327, 500)
cuts = [Q(1, 11), Q(1, 7), Q(1, 5), Q(1)]
points = sorted({Q(0), Q(1)} | {r*t for r in s for t in cuts if r*t < 1})

def v(t):
    if cuts[0] <= t <= cuts[1]:
        return 11*t - 1
    if cuts[1] <= t <= cuts[2]:
        return 4*t
    if cuts[2] <= t <= 1:
        return 1-t
    return Q(0)

def V(t):
    return sum(v(t/r) for r in s)

area = Q(0)
for a, b in zip(points, points[1:]):
    u, w = sorted([V(a)-h, V(b)-h])
    if u >= 0:
        area += (b-a)*(u+w)/2
    elif w > 0:
        area += (b-a)*w*w/(2*(w-u))

tail = (s[0]-1)**2/(2*s[0])
assert sum(s) == Q(5287, 3456)
assert tail == Q(121, 4080)
assert area == Q(142294539, 6400000000)

log3_upper = 2*sum(Q(1, (2*k+1)*2**(2*k+1)) for k in range(20))
log3_upper += Q(2, 41*2**41)/Q(3, 4)
assert log3_upper < Q(1098612288669, 10**12)
Delta_lower = Q(50, 11) - Q(13, 8) - Q(3, 4)*log3_upper
assert (Delta_lower*sum(s)/12-tail-area)/h > Q(3293, 10000)
~~~

The determinant method in the underlying proof refines [Bachmann's argument](https://arxiv.org/abs/2612.09531). This note improves its explicit numerical bound and does not address the remaining fixed-shift cases of Erdős #1102.
