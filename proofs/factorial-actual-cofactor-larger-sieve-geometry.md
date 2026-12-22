# Larger-sieve geometry in the actual prime-power cofactor coordinate

AI-assisted proof note, 22 December 2026. Unconditional. This is a restriction on the geometry of real prime-power owner assignments, not a proof that a fixed shifted factorial is ever squarefree.

Fix \(c\ne0\), \(C=|c|\), \(s=\operatorname{sgn}(c)\), and fixed exponent \(e\ge2\). For sufficiently large integer rows \(n\), write
\[
 F=n!/C,\qquad S=F+s,\qquad Q=S/p^e>0
\]
for an actual exterior prime \(p>n\) with \(p^e\mid S\). In a dyad \(X\le n\le2X\), put \(F_0=\lfloor X\rfloor!/C\). Then \(F_0\mid F\), so
\[
                              Qp^e\equiv s\pmod{F_0}.       \tag{1}
\]
For fixed squarefree \(c\), all sufficiently late original square owners are exterior. We otherwise consider exterior owners only.

Earlier results on [prime-coordinate cover variation](factorial-exterior-cover-variation.md) and [polynomial cofactor shapes](factorial-morse-polynomial-cofactor-owners.md) restrict specified owners. The additional coordinate considered here is the **actual full integer cofactor** \(Q\), and several deterministic projections involving both \(p\) and \(Q\), with no upper bound on their absolute heights.

## 1. Uniform cofactor intervals

Let \(\tau(e)\) denote the number of positive divisors of \(e\). Uniformly at arbitrary centers, the number of distinct eligible cofactors in an integer interval of length \(H\) is
\[
        O_e(1+H^{1/\tau(e)})\qquad
        \left(H\le (X/C_e)^{\tau(e)}\right),                 \tag{2}
\]
with \(C_e\) a sufficiently large fixed constant. The shift is fixed throughout.

For every prime \(q\le X\), equation (1) restricts \(Q\bmod q\) to the coset of \(e\)-th powers of the units, a set of size
\(\nu(q)=(q-1)/\gcd(e,q-1)\). For \(M\) distinct candidates, each prime supplies at least \(M^2/\nu(q)-M\) ordered distinct pairs congruent modulo it. For an ordered distinct pair the sum of logs of all such primes is at most \(\log H\). Thus [Gallagher's larger sieve](https://doi.org/10.4064/aa-18-1-77-81) gives
\[
 M\left(\sum_{q\le z}\frac{\log q}{\nu(q)}-\log H\right)
           \le \sum_{q\le z}\log q-\log H,\qquad z\le X.
\]
Expand \(\gcd(e,q-1)=\sum_{d\mid e,\ d\mid q-1}\varphi(d)\). The fixed-progression Mertens estimate yields
\[
             \sum_{q\le z}\frac{\log q}{\nu(q)}
                       =\tau(e)\log z+O_e(1).
\]
Choose \(z=C_e H^{1/\tau(e)}\) so the coefficient on \(M\) is positive and bounded below. The numerator is \(O(z)\), which proves (2).

Higher local precisions do not change this leading exponent. For all prime powers \(q^j\mid F_0\), the same coset condition has \(\nu_e(q^j)=\varphi(q^j)/\gcd(e,\varphi(q^j))\) for odd \(q\) (the standard group \(C_2\times C_{2^{j-2}}\) gives the analogous bounded-index cosine at 2). Weighted larger sieve applies with weight \(\log q\) per power, since the sum of the weights over the powers dividing any difference is at most the log of that difference. The additional series \(\sum_{q,j\ge2}\log q/\nu_e(q^j)\) converges for fixed \(e\); taking all prime powers up to \(z\) retains numerator \(O(z)\) and changes only \(O_e(1)\) in the reciprocal-class sum. Thus the local condition alone does not produce a better exponent through additional precision. For \(e=2\), the exponent is sharp up to logs for the local information alone: choose any high multiple \(W\) of \(F_0\) and \(Q=W+s r^2\) for prime \(X<r\le2X\), positive \(Q\). All satisfy the necessary local coset constraints, and there are \(\gg X/\log X\) of them in width \(3X^2\). They are not asserted to be actual owners.

## 2. Row counts and necessary variation

For a fixed \(Q>1\), its least prime factor \(r_Q\) exceeds every physical row \(n\) carrying it, by (1) at the full factorial \(F\). Each consecutive pair of such rows \(n,n+h\) must satisfy \(Q\mid \prod_{j=1}^h(n+j)-1\). For fixed \(h\), reduction modulo \(r_Q\) bounds the number of starts by \(h\); packing short gaps proves \(O(X^{2/3})\) rows for any fixed \(Q\). Also the nonzero multiple of \(Q\) has magnitude at most \((2X)^h\), so \(h\ge\log Q/\log(2X)\). Thus its fibre of rows has size
\[
                    O\!\left(\min\{X^{2/3},1+X\log X/\log Q\}\right).
\]
Consequently a prescribed union of intervals \(I_j\) of widths \(H_j\) in the range of (2), with minimum positive cofactor \(Q_{\min,j}>1\), contains actual owners on at most
\[
 O_e\!\left(\sum_j(1+H_j^{1/\tau(e)})
                 \min\{X^{2/3},1+X\log X/\log Q_{\min,j}\}\right)
\]
rows, with \(Q=1\) excluded (that is an exact prime-base shifted perfect power). The bound is uniform in all other heights. At factorial-scale cofactor sizes \(\log Q_{\min}\gg X\log X\), one interval of width \(o(X^{\tau(e)})\) thus contains only \(o(X)\) affected rows.

There is also a geometric variation form. For any row interval of \(L\to\infty\) consecutive integers in the dyad, suppose owners are selected on at least \(\rho L\) distinct rows for fixed \(\rho>0\), with cofactor \(Q>1\). Put \(t=\tau(e)\) and \(h=\lfloor(L/\log L)^{1/4}\rfloor\). Partition the row interval into \(B=\lceil L/h\rceil\) packets of length at most \(h\). By the [actual short-triple bound (4)](factorial-exterior-cover-variation.md#the-needed-short-triple-estimate), the total number of actual triples with a common ordinary exterior prime and span at most \(h\) in the dyad is \(O(h^4\log(2h)/\log X)=O(L/\log X)\). A repeated selected \(Q\) in excess of two uses produces at least one such triple, via \(r_Q\). The row assignment is unique, so triples charged in this way in the disjoint packets are distinct, even if different cofactors share their least prime.

Let \(D_j\) be the cofactor diameter of the selected values in packet \(j\), using zero for an empty packet. The interval count (2) bounds the number of distinct cofactors there by \(O_e(1+D_j^{1/t})\). If the diameter exceeds the permitted interval scale in (2), this same bound holds for that packet trivially because its size is at most \(h\). Hence
\[
           \rho L-O(L/\log X)-O_e(B)\ll_e \sum_j D_j^{1/t}.
\]
The sum of packet diameters is at most the total variation \(V_Q\) of the sequence of selected cofactors in increasing row order; concavity then proves
\[
             V_Q\gg_{\rho,e} Lh^{t-1}
                  \gg_{\rho,e}\frac{L^{(t+3)/4}}
                                      {(\log L)^{(t-1)/4}}. \tag{3}
\]
In particular at square depth the lower bound is \(L^{5/4}/(\log L)^{1/4}\).

This yields a density-one exclusion along arbitrary cofactor reference curves on a whole dyad: with \(h=\lfloor(X/\log X)^{1/4}\rfloor\), a curve with total variation \(o(Xh^{t-1})\) and cofactor halfwidth \(o(h^t)\) meets actual \(Q>1\) owners on only \(o(X)\) rows, since the sum of packet diameters would contradict (3). The centers and curve may be chosen after observing the data and have arbitrary height. In typical sliding windows of length \(h\) the same argument gives cofactor diameter \(\gg_{\rho,e}h^t\) of a positive-density assignment: a triple belongs to at most \(h\) such windows, so outside \(O(X/\sqrt{\log X})\) window starts the triple count is at most \(h/\sqrt{\log X}\).

These conclusions constrain cover geometry, not a generic isolated owner.

## 3. Slanted projections with full symmetric monodromy

Fix nonzero integers \(a,b\) and an integer \(r\ge1\) with \(\gcd(r,e)=1\). Use the actual projection integer
\[
                         W=a p^r+bQ,\quad d=r+e.
\]
Put \(\delta_d=\sum_{j=1}^d(-1)^{j+1}/j!=1-!d/d!\). At all good primes \(q\le X\), (1) puts \(W\bmod q\) in the image of
\[
                         f(u)=a u^r+bs/u^e,\qquad u\in\mathbb F_q^\times .
\]
The image has size \(\delta_d q+O_{a,b,d}(\sqrt q)\). To see this, in good characteristic \(q>d\), with \(q\nmid aber(r+e)\), its \(d\) finite critical points satisfy \(ra u^d=e bs\), are simple, and have distinct values \(a(1+r/e)u^r\) by coprimality. Their inertia at the respective distinct finite branch points is a single transposition. The quotient by the normal subgroup generated by finite inertia would give a cover unramified over the affine line and tame at infinity, hence trivial by Riemann–Hurwitz. Thus the geometric group is transitive generated by transpositions, namely \(S_d\); arithmetic monodromy is the same. Tameness follows since the closure degree divides \(d!\) and \(q>d\). The ordered-distinct \(j\)-fold root fibre products over the unramified line are geometrically irreducible by transitivity on ordered distinct roots. The Weil bound applied to their fixed-bounded-degree and bounded-genus smooth models, then inclusion–exclusion over \(j\le d\), gives the asserted image count. For \(e=2,r=1\), there is also a direct proof via the discriminant of the cubic \(a u^3-Wu^2+bs\); the squarefree discriminant in \(W\) gives \(2q/3+O(\sqrt q)\) by its quadratic-character sum.

The larger sieve now bounds the number of different \(W\)'s in any interval of width \(H\le(X/C_{a,b,d})^{1/\delta_d}\) by \(O(1+H^{\delta_d})\). Indeed the reciprocal-class sum is \(\delta_d^{-1}\log z+O(1)\). For a fixed \(W\), the actual primes satisfy
\[
                         (W-a p^r)p^e-bs\equiv0\pmod{F_0}.
\]
There are at most \(d\) such distinct primes in **any** interval of width \(U\) with \(|a| U^{d(d+1)/2}<F_0\). For otherwise the determinant of \(d+1\) rows \((1,p,\ldots,p^{d-1},(W-ap^r)p^e-bs)\) would be a nonzero Vandermonde determinant times \(-a\), divisible by \(F_0\) but smaller than \(F_0\) in magnitude. Each \(p,W\) determines \(Q\), hence \(n\), uniquely. Thus projected intervals in such prime-width strips give \(O(1+H^{\delta_d})\) rows, with additive bounds for arbitrary unions. In square depth \(e=2,r=1\), the projected interval exponent is \(2/3\). The prime-width bound is independent of absolute height.

## 4. Stronger symmetric and asymmetric power projections

Take fixed \(k\ge1\), \(m=ek\), and nonzero integers \(a,b\), with
\[
               W=a p^m+b s^k Q^k .
\]
Modulo any good \(q\), write \(v=p^m\) in the group \(H_m=(\mathbb F_q^\times)^m\) of size \((q-1)/g_q\), \(g_q=\gcd(m,q-1)\). Then \(W=av+b/v\). Its only possible collision partner is \((b/a)/v\), since subtracting two values gives \((v-w)(a-b/(vw))\). It preserves \(H_m\) exactly when \(b/a\in H_m\), and otherwise the map on \(H_m\) is injective. Thus the reciprocal of the image size satisfies
\[
 \frac1{\nu(q)}
 =\frac{g_q+g_q1_{b/a\in H_m}}q+O_{a,b,m}(q^{-2}).
\]
The second numerator term is exactly the root count of \(aT^m-b\) modulo \(q\). If \(\rho\) is its number of irreducible factors over \(\mathbb Q\), outside finitely many bad primes, those roots identify degree-one prime ideals of the fixed number fields for these factors. Weighted prime ideal Mertens estimates give their total weighted sum \(\rho\log z+O(1)\); higher residue degrees form a convergent contribution. It follows, together with the earlier gcd expansion, that
\[
    \sum_{q\le z}\log q/\nu(q)
                        =(\tau(m)+\rho)\log z+O_{a,b,m}(1).
\]
Hence, writing \(t=\tau(m)+\rho\), the larger sieve bounds the number of distinct \(W\)'s in any interval of width \(H\le(X/C_{a,b,m})^t\) by \(O(1+H^{1/t})\). For \(a=b\), \(\rho=\tau(m)\) by cyclotomic factorization, so \(t=2\tau(m)\). At \(e=2,k=1\) the symmetric projection \(p^2+Q\) for positive \(c\) has interval exponent \(1/4\), while a nonsquare \(b/a\) gives exponent \(1/3\).

Fixed \(W\) implies \(a p^{2m}-W p^m+b\equiv0\bmod F_0\). The same determinant bound gives at most \(2m\) primes in any interval of width \(U\) with \(|a| U^{m(2m+1)}<F_0\). As before each \(p,W\) determines \(Q>0,n\) uniquely.

For the symmetric positive-shift case there is a stronger form requiring no bound on the prime coordinate interval. Let \(x=\min(p^e,Q),y=\max(p^e,Q)\), \(xy=S=F+1\), and \(W=x^k+y^k\). Then
\[
                            x^{2k}-W x^k+1\equiv0\bmod F_0 .
\]
If \(x\le B\) with \(B^{k(2k+1)}<F_0\), the same determinant bound (now of degree \(2k\), independent of \(e\)) gives at most \(2k\) such \(x\)'s for fixed \(W\), each determining at most two orientations of the prime-power and cofactor, hence at most \(4k\) rows. Therefore any one projection interval of width \(o(X^{2\tau(ek)})\) affects only \(o(X)\) rows whose smaller factor is at most \(F_0^{1/[k(2k+1)]-\epsilon}\). For \(e=2,k=1\), this covers \(p\le F_0^{1/6-\epsilon}\) or \(Q\le F_0^{1/3-\epsilon}\) (after adjusting the loss in the exponent), and projection width \(o(X^4)\). In these restricted bands there is no other prime-height cap.

## 5. A limitation of adaptive factorial-scale centers

These projection width bounds are *absolute*, not logarithmic. For positive shifts \(p^{ek}+Q^k\ge2(F+1)^{k/2}\), so their allowed polynomial widths are exponentially small relative to their heights. Increasing \(k\) does not turn them into useful logarithmic width estimates.

In fact a natural adaptive center based on a small polynomial denominator encounters an exact obstruction. Put \(W=p^e+Q\). Suppose \(|W-F/A|\le H\) with \(A>0\) integral and \(A,H=F^{o(1)}\), and \(p\le F^{1/(2e)-\epsilon}\). Writing \(\delta=W-F/A\) and multiplying by \(A p^e\) gives the identity
\[
           (p^e-A)F= A p^{2e}+As-Ap^e\delta .
\]
The right side has magnitude less than \(F\) for large \(n\). Hence the integer coefficient on the left must vanish: \(p^e=A\) exactly. If \(A=A(n)\) is any prescribed fixed nonconstant integer polynomial, the rows with \(A(n)=p^e\), \(p>n\), have density zero. For every fixed prime \(q\), such rows eventually avoid all root classes of \(A\bmod q\). The sum of relative root counts over primes diverges, by the same fixed-field prime ideal Mertens estimate for a nonconstant irreducible factor. CRT over increasing finite sets of primes therefore gives upper density zero. A constant \(A\) is plainly impossible for large \(n\).

Thus no finite family of these polynomial-denominator adaptive centers covers a positive-density moderate-owner assignment in such small absolute projected tubes. The arbitrary row-dependent denominator \(A=p^e\) merely copies the actual unknown owner, so is no independent forecast or restriction.

All of these arguments use actual cofactor congruences and provide deterministic sparse-coordinate or sparse-projection restrictions. They do not show that every bad row has an owner in one of the prescribed narrow domains. Isolated square-owner exclusion on unrestricted cofactors, and hence fixed-shift squarefree infinitude, remain open.
