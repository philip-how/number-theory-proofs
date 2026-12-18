# Cubic and quartic binomial congruences clear two more factorial prime corridors

*AI-assisted research note. The conclusions concern specific congruence classes of primes in short corridors, not all prime divisors of a fixed factorial shift.*

Fix \(c\ne0\). For \(n\in[X,2X]\), consider primes of either kind:
\[
 \begin{array}{ll}
 p\equiv1\bmod3,& \lvert n-(p-1)/3\rvert\le H,\\
 p\equiv1\bmod4,& \lvert n-(p-1)/4\rvert\le H.
 \end{array}
\]
If \(0\le H=o(X)\), the number of such \(n\) having even a tame divisor \(p\mid n!+c\) in these corridors is
\[
 O_c\left(\sqrt X\left(1+H+\frac{H^2\log(2H+2)}{\log X}\right)\right).
\]
In particular the corridors of width \(H=o(X^{1/4})\) have **no** prime divisor in their specified congruence classes on a density-one set of actual rows. There are also pointwise logarithmic widths, outside explicitly listed fixed-offset exceptions.

We use the classical Gauss–Jacobi binomial congruences (see [Cosgrave and Dilcher, Acta Arithmetica 142 (2010)](https://doi.org/10.4064/aa142-2-1)), not their higher \(p\)-power lifts. The two inputs yield a small integer marker parameter of size \(O(\sqrt p)\), rather than the full \(p\)-adic factorial residue.

## Cubic corridor

For \(p=3m+1\) prime, \(m\) is even. Write \(4p=L^2+27V^2\) with \(L\equiv1\bmod3\). The classical congruence \(\binom{2m}{m}\equiv-L\bmod p\), together with \(m!(2m)!\equiv-1\bmod p\) from Wilson, gives
\[
                          L(m!)^3\equiv1\bmod p.
\]
For \(h\ge0\) let \(B_h=\prod_{i=1}^h(3i-1)\), \(D_h=\prod_{i=1}^h(3i-2)\), both 1 at \(h=0\). At \(n=m+h\) one has \(n!\equiv m!B_h/3^h\bmod p\), so \(p\mid n!+c\) forces the integer marker
\[
                      B_h^3+c^3 L 3^{3h}\equiv0\bmod p .
\]
At \(n=m-h\), \(m!\equiv n!(-1)^hD_h/3^h\bmod p\); the marker instead is
\[
                      3^{3h}+(-1)^h c^3 L D_h^3\equiv0\bmod p .
\]
For \(h=0\) the two markers coincide, and the only zero case is \(c=-1,L=1\) (since \(L\equiv1\bmod3\)). The upper marker for \(h\ge1\) is nonzero modulo 3 and hence nonzero as an integer. The lower marker is nonzero for \(h\ge2\), since \(D_h\) contains 4 while \(3^{3h}\) is odd. For \(h=1\), a zero requires \(c^3L=27\), giving only \(c=3,L=1\) under the same sign normalization. In these zero cases \(p\) is a fixed quadratic expression in \(V\), so at most \(O(\sqrt X)\) rows may arise.

For a pointwise version, fix \(\epsilon>0\). On the upper side, if \(h\le(1/3-\epsilon)\log p/\log\log p\), then \(B_h^3=p^{\le1-3\epsilon+o(1)}\) and the second term in that marker is at most \(p^{1/2+o(1)}\) since \(|L|\le2\sqrt p\). It has absolute size \(<p\) for all sufficiently large \(p\); an analogous bound holds below \(m\) when \(h\le(1/6-\epsilon)\log p/\log\log p\). Consequently there are no such divisors in these pointwise widths except possibly the two explicitly described zero-marker families.

## Quartic corridor

For \(p=4m+1\) prime, write \(p=a^2+b^2\) with \(a\) odd, \(b>0\) even. Gauss gives \(\binom{2m}{m}\equiv2a\bmod p\) with his choice of sign of \(a\); its square is independent of that sign. By Wilson \(((2m)!)^2\equiv-1\bmod p\), so
\[
        4a^2(m!)^4\equiv-1,\qquad 4b^2(m!)^4\equiv1\bmod p.
\]
In particular \(2b(m!)^2\equiv\pm1\bmod p\). This last step keeps the marker linear in the small representation parameter \(b\).

Now let \(B_h=\prod_{i=1}^h(4i-1)\), \(D_h=\prod_{i=1}^h(4i-3)\). Comparing \(n!\) with \(m!\) gives two marker choices on each side:
\[
 \begin{array}{ll}
 n=m+h:& 2b c^2\,4^{2h}\ \pm B_h^2\equiv0\bmod p,\\
 n=m-h:& 2b c^2D_h^2\ \pm4^{2h}\equiv0\bmod p .
 \end{array}
\]
The upper markers are nonzero by parity for every \(h\ge0\). In the lower markers a zero is impossible at \(h=0\); for \(h\ge2\) it is impossible because \(D_h\) contains 5. At \(h=1\) a zero requires \(bc^2=8\), hence \(b=8,c=\pm1\) or \(b=2,c=\pm2\), each with \(p=a^2+b^2\) giving \(O(\sqrt X)\) exceptional candidates. On the upper side \(h\le(1/2-\epsilon)\log p/\log\log p\) makes both terms smaller than \(p\) by a power; on the lower side the corresponding sufficient bound is \(h\le(1/4-\epsilon)\log p/\log\log p\). Thus no prime divisibility occurs there for all large \(p\) except possibly the fixed-offset zero-marker cases. In particular \(p=4n+1\) never divides \(n!+c\) once \(p\) is large enough in terms of \(c\).

## Counting the remaining markers

In both corridors \(p\) is comparable to \(X\) when \(H=o(X)\). For each \(h\le H\) there are \(O(\sqrt X)\) possible values of \(L\) or \(b\), and only constantly many side and sign choices. Every nonzero marker has logarithmic absolute size \(O_c(h\log(h+2)+\log X)\). It therefore has \(O_c(1+h\log(h+2)/\log X)\) prime factors comparable to \(X\), and each such prime and side fixes at most one tested row. Sum over the markers and add the \(O_c(\sqrt X)\) zero-marker candidates. This proves the announced bound. It requires \(p\equiv1\) in the respective modulus; it says nothing about the remaining congruence classes, more distant prime sizes, or a global squarefree criterion.


## A joint pointwise obstruction

A sufficiently large prime cannot hit both of the preceding **pointwise logarithmic-width** corridors, even for two different fixed shifts \(c_3,c_4\). If it hit both it would lie in both prime classes. The cubic pointwise result forces the zero-marker parameter \(L=1\), so \(4p\equiv1\bmod9\) and \(p\equiv7\bmod9\). The quartic pointwise result forces \(b=2\) or 8. But \(p=a^2+b^2\) would then require \(a^2\equiv3\) or \(6\bmod9\), respectively, impossible. This joint assertion allows distinct factorial indices at the two scales and needs no distribution assumption on the primes represented by either quadratic form.

Similarly, for any fixed nonzero \(c\) a prime \(p\equiv1\bmod4\) has no tame divisor \(p\mid n!+c\) in the pointwise window \(\lvert n-(p-1)/2\rvert\le(1/2-\epsilon)\log p/\log\log p\) once \(p\) is large. To see the exact sign take \(M=(p-1)/2\) even, \(h=\lvert n-M\rvert\), \(P_h=(2h-1)!!\) with \(P_0=1\). Wilson and the reflected ratio from the [weighted midpoint proof](factorial-two-corridor-critical-envelopes.md) give the marker \(c^2P_h^2+4^h\) on the lower side \(n=M-h\), and \(P_h^2+c^24^h\) on the upper side, both positive and \(<p\) in the stated window. So there is also no simultaneous hit with the quartic pointwise corridor at this third, midpoint scale. These constraints concern a common prime in specified short windows, not an isolated square.
