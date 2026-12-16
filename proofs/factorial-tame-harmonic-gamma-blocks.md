# Tame factorial labels and all-depth \(p\)-free factorial blocks

*Proof note, 16 December 2026. AI-assisted derivation; no priority claim.*

The factorial residue and the harmonic residue have a joint coarse distribution for each prime and a joint exact energy bound averaged over primes. The principal digit of a \(p\)-free factorial also varies bijectively through all higher depths on most block rows. A block at a nonzero index is not the actual factorial row at index zero; these results do not settle fixed-shift recurrence.

## Joint labels in the first prime block

For \(0\le n<p\) write \(H_n=1+\cdots+1/n\) with \(H_0=0\), reduced modulo \(p\), and write \(\operatorname{ind}\) for a discrete logarithm to any generator of \(\mathbb F_p^\times\). Uniformly over nontrivial modes \((\chi,a)\), where \(\chi\) is multiplicative and \(a\in\mathbb F_p\),
\[
 \left|\sum_{0\le n<p}\chi(n!)e_p(aH_n)\right|
 \ll p^{7/8}(\log p)^{1/4}.
\]
Indeed the correlation at lag \(h\) is a sum over \(n+h<p\) of
\[
 \chi(P_h(n))e_p\!\left(a\sum_{j=1}^h\frac1{n+j}\right),
 \qquad P_h(n)=\prod_{j=1}^h(n+j).
\]
Completion and the Weil bound give \(O(h\sqrt p\log p)\): when \(a\ne0\) the additive function has simple poles and is not Artin–Schreier, and otherwise the multiplicative polynomial has distinct simple roots. The usual differencing inequality gives a square bound \(O(p^2/H+p^{3/2}H\log p)\), so take \(H\asymp p^{1/4}/\sqrt{\log p}\). The two-dimensional Erdős–Turán–Koksma inequality now gives rectangular discrepancy \(O(p^{-1/8}(\log p)^{9/4})\) for \((\operatorname{ind}(n!)/(p-1),H_n/p)\), using least nonnegative residues. Compare the separate factorial character sums of [Garaev, Luca and Shparlinski](https://arxiv.org/abs/math/0403422).

An exact collision estimate, in a different sense, is also possible. Let
\[
 E_p=\sum_{r,y}\#\{0\le n<p:(n!\bmod p,H_n)=(r,y)\}^2.
\]
The mean of \(E_p\) over primes \(P<p\le2P\) is \(O(P^{4/3}(\log P)^{1/3})\). A collision at lag \(h\) forces both \(P_h(n)=1\) and \(P_h'(n)=0\bmod p\). The number of such roots is at most the degree of the common factor modulo \(p\), which is at most \(v_p(\operatorname{disc}(P_h-1))\) by the nullity of the Sylvester matrix modulo \(p\), for \(h<p\). This discriminant is nonzero: every proper monic factor of degree at most \(h/2\) would take values \(\pm1\) at \(-1,\ldots,-h\), and subtracting 1 from its square gives either too many roots or the impossible equality \(F^2-1=P_h\) with \(F\mid P_h-1\). Each root lies within distance 1 of one of \(-1,\ldots,-h\), so the log absolute discriminant is \(O(h^2\log(2h))\). The case \(h=1\) has no collisions.

Partition the \(p\) rows into consecutive blocks of length at most \(H\). By Cauchy–Schwarz their combined within-block energy is at least \(E_p/\lceil p/H\rceil\). Over primes in the band, the diagonal contribution is \(O(P^2/\log P)\), and summing the discriminant valuations for \(h<H\) bounds the other contribution by \(O(H^3\log(2H)/\log P)\). Multiplying by \(O(P/H)\) and dividing by the number of primes gives mean \(O(P^2/H+H^2\log(2H))\); optimize \(H\asymp P^{2/3}(\log P)^{-1/3}\). In particular a relative density-one set of primes has at least \(p^{2/3-\epsilon}\) distinct exact joint labels, for every fixed \(\epsilon>0\).

There is a related unconditional bound for the harmonic coordinate alone. Every lag \(h<p\) collision of \(H_n\) and \(H_{n+h}\) is a root of the numerator of \(\sum_{j=1}^h1/(n+j)\), of degree \(h-1\) with nonzero leading coefficient modulo \(p\). Taking length \(H\asymp\sqrt p\) in the same block-energy inequality gives
\[
 E_H:=\sum_y\#\{n:H_n=y\}^2\ll p^{3/2}.
\]
Its maximum fiber is also \(O(p^{2/3})\): a fiber of size \(L\) has a positive fraction of its gaps at most \(2p/L\), and summing the degree bound over those gaps gives \(L\ll(p/L)^2\).

## Analytic lift at every depth

For \(j\ge1\) use \(H_n^{(j)}=\sum_{a=1}^n a^{-j}\in\mathbb Z_p\). Set
\[
 B_p(N)=\prod_{1\le j\le N,\ p\nmid j}j,\qquad
 W_p=((p-1)!+1)/p,\qquad
 L_n(u)=\log\!\left(\frac{(-1)^u B_p(n+pu)}{n!}\right)
\]
initially at integers \(u\ge0\). For \(p\ge5\), block factorization gives its extension to \(\mathbb Z_p\):
\[
 L_n(u)=u\log(1-pW_p)+\sum_{j\ge1}\frac{(-1)^{j+1}p^j}{j}
  \left[H_{p-1}^{(j)} S_j(u)+H_n^{(j)}u^j\right],
 \qquad S_j(u)=\sum_{0\le b<u}b^j.
\]
Indeed the complete block at offset \(pb\) contributes \((p-1)!\prod_{a<p}(1+pb/a)\), and the last partial block gives the analogous product through \(n\). The coefficients of \(S_j\) have denominators dividing \((j+1)!\), by expanding the integer function \(b^j\) in binomial coefficients and summing. The resulting restricted power series \(L_n(u)/p\) has integral coefficients; terms \(j\ge2\) before division have coefficient valuations at least two, tending to infinity. In particular it is
\[
 (H_n-W_p)u+pG_n(u), \qquad G_n\in\mathbb Z_p\langle u\rangle.
\]
If \(H_n-W_p\) is a unit, the difference between two inputs factors as their difference times a unit, and the map is bijective by digit lifting. Thus at every depth \(J\ge2\), \(u\bmod p^{J-1}\) gives each possible principal logarithm modulo \(p^J\) exactly once. The failure set has \(O(p^{2/3})\) row indices by the harmonic fiber bound.

If \(H_n-W_p=0\bmod p\), the first critical digit is
\[
 L_n(u)/p^2 \equiv C u-\tfrac12 B u^2\bmod p,\qquad
 C=(H_n-W_p)/p-W_p^2/2,\qquad B=H_n^{(2)}.
\]
The complete-block contributions at this precision vanish since \(H_{p-1}^{(1)}=0\bmod p^2\) and \(H_{p-1}^{(2)}=0\bmod p\). When \(B=0\) and \(C\) is a unit this is again unramified after the extra division by \(p\). When \(B\) is a unit the discriminant at a target \(y\) is \(C^2-2By\). Two simple roots give two exact branches at every higher depth. On the critical residue disk, the derivative of \(L_n/p^2\) has a unique zero \(u_0\) and its second derivative is a unit; translating there yields \(G(u)=G(u_0)+a w^2\) in an invertible integral local coordinate \(w\in p\mathbb Z_p\), \(a\) a unit. To obtain this, factor the second-order Taylor term, and take the analytic square root of its ratio to its value at the center, a \(1+p\mathbb Z_p\) unit. Thus the exceptional double branch is governed by an actual quadratic square test, not by independent random digits.

There is also uniform mixing on many **restricted** sets of block indices. For \(m=J-1\), let \(U\subseteq\mathbb Z/p^m\mathbb Z\) have size \(T>0\). Any nonzero Fourier frequency on \(L_n(u)/p\) of conductor \(p^s\), \(1\le s\le m\), has, after normalization by \(pT\), absolute sum
\[
 \ll p^{1/4}\sqrt{p^{m-1}/T},
\]
even with bounded complex row weights and any added digit depending only on \(n\). To prove it, split \(u\bmod p^s\) as \(a+p^{s-1}t\), and let \(w_{a,t}\) count the lifts from \(U\). The analytic digit there is \(L_n(a)/p+p^{s-1}t(H_n-W_p)\bmod p^s\). For each \(a\), Cauchy–Schwarz over the harmonic fibers, followed by Parseval on \(t\bmod p\), bounds the inner sum by \(\sqrt{p E_H}\,(\sum_t w_{a,t}^2)^{1/2}\). There are \(p^{s-1}\) choices of \(a\), and \(\sum w^2\le p^{m-s}T\). This gives the bound. For any fixed \(m\), restricting to prime block indices \(u<p^m\) leaves power-saving coarse discrepancy.

The critical normal form also counts lifts exactly. Write \(M=J-2\ge1\), with target \(y\) for \(G=L_n/p^2\bmod p^M\), and put \(\Delta=y-G(u_0)\). A simple root modulo \(p\) supplies \(p\) representatives modulo \(p^{J-1}\). On the critical disk \(a w^2=\Delta\), \(w\in p\mathbb Z_p\); it gives \(p^{1+\lfloor M/2\rfloor}\) representatives if \(\Delta=0\bmod p^M\). Otherwise it gives \(2p^{1+\ell/2}\) representatives precisely when \(\ell=v_p(\Delta)<M\) is even and at least two, and \(\Delta/(a p^\ell)\) is a square unit. The other cases give zero. When \(B=C=0\bmod p\) and \(p\ge7\), the next polynomial is
\[
 L_n(u)/p^3\equiv
 \left(\frac{H_n-W_p-pW_p^2/2}{p^2}-\frac{W_p^3}{3}
       +\frac{H_{p-1}^{(2)}}{6p}\right)u
 -\frac{H_n^{(2)}}{2p}u^2+
 \left(\frac{H_n^{(3)}}3-\frac{H_{p-1}^{(2)}}{6p}\right)u^3
 \pmod p.
\]
Indeed pairing \(j\) and \(p-j\) gives \(H_{p-1}^{(1)}/p^2\equiv-H_{p-1}^{(2)}/(2p)\), and the block polynomials combine as \(S_1+S_2=(u^3-u)/3\). There is no nondegeneracy assertion for this cubic.

## Why this does not control the actual factorial phase

In the complementary square problem the required label is exactly
\[
 (n!\bmod p,H_n)=(-c,W_p-2q_p(c)),
 \qquad q_p(a)=(a^{p-1}-1)/p\bmod p,
\]
and one must still test \(q_p(n!)=q_p(c)\) at that label. Indeed \(q_p(n!)+q_p((p-1-n)!)=W_p-H_n\) by Wilson reflection. Neither the joint discrepancy nor the exact energy bound decides the labeled singleton. The \(p\)-free block law gives all \(p\)-adic digits only **as \(u\) varies**, while the actual row for a prime \(p>n\) always has \(u=0\).

One striking example is the positive midpoint or adjacent-midpoint branch for \(p\equiv3\bmod4\). Put \(n_0=(p-1)/2\) and \(\sigma=n_0!\bmod p\in\{\pm1\}\). If \(\sigma=-1\), the positive target is \(-1\) at \(n=n_0\); if \(\sigma=1\), it is \(-2\) at \(n=n_0-1\). The analytic signed product reaches the target exactly at \(u=-1/2\), by the reflection and functional equations of [Morita's \(p\)-adic gamma function](https://doi.org/10.15083/00039754): \(\Gamma_p(1/2)=\sigma\) and \(\Gamma_p(-1/2)=2\sigma\), and the block product equals \((-1)^{n+1}\Gamma_p(n+1+pu)\). Whenever the branch is unramified this is the unique root modulo \(p^{J-1}\) at **every** depth. It is never the actual index \(u=0\). Thus even exact all-depth lifts at other block indices leave the fixed-shift question unresolved.
