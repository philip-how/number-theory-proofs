# Rising factorial gaps: prime-averaged roots and selected square collisions

Let \(P_h(T)=\prod_{j=1}^{h}(T+j)\) and \(F_h=P_h-1\). For \(1\le n<n+h<p\) the two factorials are units modulo \(p^2\), and
\[
                n!\equiv(n+h)!\pmod {p^2}
                  \quad\Longleftrightarrow\quad F_h(n)\equiv0\pmod {p^2}.
\]
This is independent of the actual factorial second-digit normalization. The result below counts the first-digit roots in a short growing range of gaps, and gives a few actual square-depth statements at fixed small gaps. It does not say that a fixed shifted factorial rarely has an unpaired square witness.

## Uniform mean root count

Fix \(\Lambda>1\). Count roots \(1\le n<n+h<p\) as \(p\) ranges over \(X<p\le\Lambda X\). For \(2\le h\le c(\log X/\log\log X)^{1/2}\) with small absolute \(c\), the total for each \(h\) is \(O_\Lambda(X/\log X)\) unconditionally. For \(h=o((\log X/\log\log X)^{1/2})\) the uniform upper bound improves to \((\Lambda-1+o(1))X/\log X\). Under Dedekind GRH the total is asymptotic to \((\Lambda-1)X/\log X\) uniformly for \(2\le h\le H(X)\) when \(H=o(X^{1/4}/\log X)\), and is \(O_\Lambda(X/\log X)\) uniformly through \(H\ll X^{1/4}/\log X\).

The classical irreducibility of \(F_h\) (see [this account of Schur's factorial-polynomial results](https://msp.org/involve/2016/9-3/involve-v9-n3-p09-p.pdf)) has a short proof here. A monic proper factor \(g\) of degree at most \(h/2\) would take values \(\pm1\) at all \(h\) integers \(-1,\ldots,-h\). Degree forces \(2\deg g=h\) and \(g^2-1=P_h\) by monicity. But \(g\mid P_h-1=g^2-2\) is impossible.

Let \(K_h\) be its root field, of degree \(h\). All polynomial roots have absolute value \(O(h)\), so the polynomial discriminant has log absolute value \(O(h^2\log(h+2))\) and bounds the field discriminant. Outside primes dividing the polynomial discriminant, the number of linear roots modulo \(p\) equals the number of prime ideals of residue degree one over \(p\). At bad primes \(p>X\) the number of extra roots is at most \(O(h^3\log(h+2)/\log X)\) in total. Degrees at least two contribute \(O_\Lambda(h\sqrt X)\) prime ideals of norm up to \(\Lambda X\).

Apply [Thorner–Zaman, Theorem 1.1 and Corollary 1.2](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-s.pdf) to the trivial extension \(K_h/K_h\). The range for the uniform upper bound is available because \(\log(|\Delta_{K_h}|h^h)=O(h^2\log(h+2))\). A possible exceptional term is subtracted and is increasing between the two endpoints, so it can only reduce the interval main term, giving the claimed leading upper estimate when the relative errors tend to zero. Under GRH, [Lagarias–Odlyzko, Theorem 1.1](https://aareyanmanzoor.github.io/assets/articles/lagarias-odlyzko.pdf#page=4), again for the trivial extension, gives the error \(O_\Lambda(\sqrt X(\log|\Delta_{K_h}|+h\log X)+\log|\Delta_{K_h}|)\). This yields the conditional ranges. The excluded residue classes \(-1,\ldots,-h\) are not roots, and 0 can be a root only at a prime dividing \(h!-1\), so passing to the stated usable range loses a negligible number for \(h\ge2\).

For every good first-digit root there is exactly one lift modulo \(p^2\). The uncontrolled question is whether that lift is its representative in \([1,p-h)\). The root count above, including its conditional asymptotic, does not imply equidistribution of the vertical digit.

## Any two fixed signed shifts, and a factorial-size irreducibility window

For coprime nonzero integers \(A,B\), reducibility of \(A P_h-B\) over \(\mathbb Q\) forces
\[
                      |B|\ge\frac{(\lceil h/2\rceil)!}{2^{\lceil h/2\rceil}}
                      \qquad(h\ge4).
\tag{2}
\]
Indeed by Gauss's lemma a least-degree integer factor \(g\) has degree \(1\le d\le h/2\) and leading coefficient \(a\mid A\). At each of its roots \(\alpha\), \(P_h(\alpha)=B/A\), so the resultant identity gives
\[
                    \left|\prod_{j=1}^h g(-j)\right|
                         = |a|^h |B/A|^d .
\]
For each complex root discard the closest of the \(h\) nodes \(-1,\dots,-h\), then discard further nodes as necessary to retain exactly \(m=h-d\). For any root the ordered distances of those retained nodes are at least \(k/2\), \(k=1,\dots,m\): the \(k\)-th retained point is at least as far as the \((k+1)\)-st original point, and at most \(k\) unit-spaced nodes fit in an open disk of diameter \(k\). The discarded values \(g(-j)\) are nonzero integers. Thus
\[
                  \left|\prod_{j=1}^h g(-j)\right|
                       \ge |a|^m (m!/2^m)^d.
\]
Comparing and taking \(d\)-th roots gives \(|B|\ge(|A|/|a|)\,m!/2^m\), proving (2). In particular every fixed ratio is eventually irreducible.

The integral generator \(A\alpha\) for a root \(\alpha\) has polynomial \(\prod_{j=1}^h(T+Aj)-A^{h-1}B\), giving the same discriminant bound up to constants depending on \(A,B\). For \(p\nmid A\) the roots are identified by \(T=An\). The preceding average root estimates therefore hold for this fixed ratio at all sufficiently large \(h\). This applies to two different fixed factorial shifts \(c,c'\) by reducing \(A/B=c/c'\), since two ordinary incidents at one prime require \(c P_h(n)\equiv c'\bmod p\). It still does not control the vertical digit at depth two.

## A few actual square-depth facts

- For \(h=1,2\) both the same-sign and opposite-sign square collisions are impossible in \(1\le n<n+h<p\): the positive integers \(P_h(n)\pm1\) are below \(p^2\).
- For \(h=3\) and \(n,p\asymp X\), there are \(O_\eta(X^{10/11+\eta})\) same-sign square collisions for every fixed \(\eta>0\). Here \(F_3(n)=(n+2)^3-(n+2)-1\) is irreducible and has no fixed square divisor. Apply the determinant count in the proof of [Reuss, Theorem 2](https://arxiv.org/pdf/1307.2802) to \(a^2b=F_3(n)\) with \(n,a,b\asymp X\), \(a=p\). The bound there is \(O(M^{2/3}X^{2/3+\eta})\) with \(M\) essentially \(X^{4/11}\). This counts actual triples rather than inferring a collision bound solely from a squarefree-values asymptotic.
- For \(h=4\), the opposite-sign ratio has a special factorization \(P_4(n)+1=(n^2+5n+5)^2\). Each \(p>5\) split in \(\mathbb Q(\sqrt5)\) has two roots of the quadratic modulo \(p\), both in the usable range (the excluded residues give values \(\pm1\) or 5). Thus both roots give actual opposite-sign square collisions modulo \(p^2\), and inert primes give none. The aggregate over the band is asymptotic to \((\Lambda-1)X/\log X\). These ratios do not say that either factorial is actually \(1\) or \(-1\).

A small directly checked example at gap three is `P_3(8440)=1+1805·18257²`; at gap five, `P_5(1095)=1+336120839·2179²`. In both cases the prime is above the final index. These are ratio collisions, not assertions that the coincident factorials have residues \(\pm1\).

To see why the growing-gap square count matters, in a block \([N,2N]\) let \(B\) count actual square-hit incidences of a fixed shift at primes \(N<p\le\Lambda N\). Fix a gap range \(H\), partition the block into \(K=\lceil N/H\rceil+O(1)\) intervals, and let \(R(H)\) count all eligible \(F_h(n)\equiv0\bmod p^2\) with \(h\le H\) in the block. Two hits for the same prime in one interval give one such collision. With \(L\) the number of primes in the band, Cauchy–Schwarz gives
\[
                       B\le K L+\sqrt{2K L R(H)} .
\]
For example \(H=N/(\log N)^\alpha\) with \(0<\alpha<1\) and \(R(H)=o(H\log N)\) would imply \(B=o(N)\) in this band, without estimating an anchored phase directly. The first-digit estimates above fall well short of that square-depth hypothesis.

*AI-assisted proof note.*
