# Exact branch ramification in shifted-power cofactor covers and private ramification across primitive prime clusters

AI-assisted proof note, 22 December 2026. The arithmetic inputs are the fixed-field three-term abc statement and explicit rational abc in the [independently kernel-checked Sernau statements](https://math.mit.edu/~drew/abc-lean/) (commit 6b1a33c1a329), and, for full generic group, the [checked truncated Vojta theorem](https://math.mit.edu/~drew/vojta/) through the earlier [shifted-power thin-set escape deduction](shifted-power-cofactor-thin-set-escape.md). These deductions are not separately formalized. Section 1 adapts the [shifted-factorial branch-ramification calculation](factorial-cofactor-ramification-asymptotics.md); Section 2 uses the actual primitive prime ranks and distinct genuine square owners. Neither section excludes an unrestricted singleton square owner.

## 1. Exact discriminant asymptotic at subexponential actual divisors

Fix integers \(A>1\), \(c\ne0\), a number field \(K_0\), and a finite morphism of degree \(d\ge2\)
\(f:C\longrightarrow\mathbb P^1_{K_0}\), with \(C\) smooth, projective and geometrically integral. Consider actual divisors and positive integral cofactors
\[
 N=A^n+c,\qquad B\mid N,\qquad B\to\infty,\qquad \log B=o(n),\qquad R=N/B.
\]
The height condition holds at all actual growing powerful divisors \(B\) by the named rational abc inequality: after dividing out the bounded gcd of \(A^n,c\), its radical bound gives \(\log\operatorname{rad}(N)=(1-o(1))n\log A\); powerfulness gives \(\operatorname{rad}(N)\le N/\sqrt B\).

For each finite geometric branch value \(\alpha\) of \(f\), let \(\sigma_\alpha\) denote an inertia generator acting on the \(d\) sheets of the geometric cover. Put
\[
 w_\alpha=1-\frac{\#\operatorname{cycles}(\sigma_\alpha)}{d}
\]
where fixed sheets count as cycles. Denote the degree-\(d\) finite étale fiber algebra at \(R\) by \(\mathcal A_R\). Then
\[
 \frac{\log N_{K_0/\mathbb Q}\mathfrak d(\mathcal A_R/K_0)}{d[K_0:\mathbb Q]}
   =\left(\sum_{\alpha\ {\rm finite}}w_\alpha+o(1)\right)n\log A. \tag{1}
\]
Here the discriminant ideal of an étale algebra is the product of the discriminant ideals of its field factors. The formula itself does not assume irreducibility of a specialization. If \(B\) is powerful, thin-set escape gives eventual full generic specialization of a regular cover and its coset covers. Indeed a drop in specialization group of a fixed regular cover is detected by one of finitely many degree-at-least-two coset covers. The same conclusion follows for arbitrary growing subexponential \(B\) from the binomial exception classification in that note: a nonconstant exceptional divisor polynomial \(H(s)\) forces \(\log B\) to be a fixed positive multiple of \(n\log A\), and a constant \(H\) forces bounded \(B\). In particular for a fixed regular Galois cover, specializing to a field \(E_R\),
\[
 \log\operatorname{rd}(E_R)=
 \left(\sum_{\alpha\ {\rm finite}}(1-1/e_\alpha)+o(1)\right)n\log A, \tag{2}
\]
where \(e_\alpha\) is the geometric inertia order and \(\operatorname{rd}\) is the absolute root discriminant. For any fixed polynomial \(f\) of degree \(d\), the sum of finite weights in (1) is \((d-1)/d\), by Riemann–Hurwitz and the unique totally ramified point at infinity.

**Exact-once mass.** Enlarge the base once to a fixed number field \(K\) splitting the branch values and containing the constants of the Galois closure. Normalize finite prime weights by \([K:\mathbb Q]^{-1}\log N\mathfrak p\). For a fixed finite branch \(\alpha\) put
\[
 b_\alpha=c-\alpha B,\qquad Z_\alpha=A^n+b_\alpha=B(R-\alpha).
\]
For late rows \(b_\alpha\ne0\): this is automatic if \(\alpha=0\), and otherwise coincidence would fix \(B\). Also \(h(b_\alpha)=o(n)\). Apply fixed-field abc to \(x=A^n/Z_\alpha\) and \(1-x=b_\alpha/Z_\alpha\). Its height is at least \(n\log A-h(b_\alpha)-O(1)\), from \(A^n=b_\alpha x/(1-x)\) and the elementary height inequalities. The prime support of \(A^n\) is fixed; the total normalized weight of the support of \(b_\alpha\) (including its poles) is \(o(n)\). Thus the radical weight of the zeros of \(Z_\alpha\) is at least \((1-o(1))n\log A\), applying each fixed abc allowance and then letting it decrease. The positive valuation mass, including multiplicities, is at most \(h(Z_\alpha)\le n\log A+o(n)\). The weight of valuation-one primes is at least twice the radical weight minus this mass, hence is \((1-o(1))n\log A\); all remaining positive valuations have total weight \(o(n)\).

Dropping the primes above \(B\), fixed coefficient denominators and any fixed bad primes costs only \(o(n)\) of valuation-one weight. At remaining primes \(v_{\mathfrak p}(R-\alpha)=v_{\mathfrak p}(Z_\alpha)=1\). Consequently every finite branch has nearly full logarithmic valuation-one contact mass, with total contact mass at most \(h(R-\alpha)=n\log A+o(n)\). The estimates are uniform for any family with the displayed sublinear bound on \(\log B\).

**Passage to discriminants.** Use Sybilla Beckmann, [*On extensions of number fields obtained by specializing branched coverings*](https://doi.org/10.1515/crll.1991.419.27), J. reine angew. Math. 419 (1991), 27–53, Proposition 4.2; see also [Conrad, *Inertia groups and fibers*, Theorem 0.1](https://math.stanford.edu/~conrad/papers/inertiapaper.pdf), with its explicit exceptional set. Over \(K\) the Galois closure is geometrically connected and regular. Omit its fixed bad finite primes: ramification of branch-value fields, collision of branch sections, vertical ramification, primes dividing the Galois degree, plus primes of nonintegral finite branch values. The branch fibers are distinct, and \(R\) is not a branch value for late rows since \(R\to\infty\). At any remaining prime, at most one branch is met. Its intersection multiplicity is \(v_{\mathfrak p}(R-\alpha)\) for a finite branch. The specialization inertia is conjugate to the subgroup generated by \(\sigma_\alpha^{v_{\mathfrak p}(R-\alpha)}\), and no meeting gives unramified specialization. Infinity has no contact because \(R\) is integral.

The tame discriminant exponent on all \(d\) sheets is \(d\) minus the number of inertia orbits, even when the fiber algebra is not a field. Indeed a local factor of residue degree \(s\) and ramification index \(e\) has \(s\) inertia orbits of size \(e\) and discriminant contribution \(s(e-1)\). Valuation one thus gives the full branch contribution \(d w_\alpha\); higher multiplicity only decreases it and has total weight \(o(n)\). At each fixed bad prime the exponent for a bounded-degree étale algebra is bounded (finiteness of local extensions of bounded degree), yielding \(O(1)\) in total. Finally unramified base change of the algebra from \(K_0\) to \(K\) preserves the exponents and the normalized norm weights; the finitely many primes ramified in this fixed base change have uniformly bounded contribution. This proves (1) over the original field. Adding the fixed base root-discriminant term gives (2) when the algebra is a field.

## 2. Private ramification across genuine close primitive prime ranks

Here specialize to \(A=2,c=1\). Let distinct large odd primes \(r_i\in[X,X+H]\), \(1\le i\le m\), each have a genuine prime-square divisor \(p_i^2\mid2^{r_i}+1\), with \(p_i\) prime. For \(r_i>3\), the prime 3 has valuation one by LTE, and every other prime divisor has exact order \(2r_i\) for base 2. Hence these are distinct primitive Wieferich owners, \(p_i\ge2r_i+1\). Define \(Q_i=(2^{r_i}+1)/p_i^2\). No restriction on owner heights is imposed.

Take a fixed regular Galois cover with nontrivial group \(G\). Assume that its finite nonzero *rational* branch values, if more than one, lie in one rational squareclass (no condition on its irrational branch values). After a fixed base change \(K\) splitting the branch values, there is a constant \(C_f\) such that the following holds:
\[
 H\le2\log_2 X-C_f,\qquad m=o(\log\log X)
 \quad\Longrightarrow\quad
 \text{the fields specialized at all }Q_i\text{ are jointly linearly disjoint over }K. \tag{3}
\]
In particular this includes every fixed-size cluster of bounded diameter, and is true over the original base as well. The root discriminant of their compositum \(M\) satisfies
\[
 \log\operatorname{rd}(M)=
 \left(\sum_{\alpha\ {\rm finite}}(1-1/e_\alpha)\right)
     \left(\sum_{i=1}^m r_i\log 2\right)+o(mX). \tag{4}
\]

**The owner-height budget.** The checked explicit rational abc inequality gives
\(\log p_i=O(X/\log\log X)\) uniformly. Indeed in that statement the logarithmic additive constant at allowance \(1/(j+1)\) is \(2^{2^{12j+89}}\). For \(j=\lfloor\gamma\log\log X\rfloor\) and any fixed \(0<\gamma<1/(12\log 2)\), this additive term is \(X^{o(1)}\). Apply the radical bound \(\operatorname{rad}(2^{r_i}+1)\le(2^{r_i}+1)/p_i\). This makes the remaining deficit \(O(X/\log\log X)\), proving the bound. Thus Section 1 applies uniformly.

**Cross-contact markers.** For \(i<j\) write \(h=r_j-r_i>0\), \(T=2^{h/2}\in\mathbb Z\), since both primes are odd. For finite branches \(\alpha,\beta\), the two numerator contact values
\[
 Z_{i,\alpha}=2^{r_i}+1-\alpha p_i^2,\qquad
 Z_{j,\beta}=2^{r_j}+1-\beta p_j^2
\]
have common-prime support only on the marker
\[
 M_{ij}(\alpha,\beta)=1-\beta p_j^2-T^2(1-\alpha p_i^2), \tag{5}
\]
up to fixed coefficient denominators. Every complex embedding has logarithmic positive magnitude \(O_f(h+\log p_i+\log p_j+1)\). A nonzero marker therefore has total normalized prime support weight \(O_f(X/\log\log X)\) under (3), by its height and fixed denominators.

It remains essential to show nonvanishing. If both branch values are zero, it follows from \(T>1\). If only \(\alpha=0\), vanishing would give \(\beta p_j^2=1-T^2\): irrational \(\beta\) is impossible, and otherwise \(p_j\ll_f T\). If only \(\beta=0\), it bounds \(p_i\) by a fixed constant. If both are nonzero rational values in the same squareclass, write \(\alpha=a u^2,\ \beta=a v^2\) with fixed rational \(a\ne0\), positive rational \(u,v\). The equation factors as
\[
 (Tu p_i-vp_j)(Tu p_i+vp_j)=(T^2-1)/a .
\]
The first factor is nonzero and is bounded below in absolute value by the reciprocal of a fixed common denominator of \(u,v\), while the sum is at least \(Tu p_i\). Thus \(p_i\ll_f T\). Finally if exactly one branch is irrational, the equation is impossible over \(\mathbb Q\); if both are irrational and \(1,\alpha,\beta\) are linearly independent over \(\mathbb Q\), it is again impossible. Otherwise write \(\beta=u\alpha+v\) with rational \(u,v\); comparing coefficients gives \(u p_j^2=T^2p_i^2\) and \(v p_j^2=1-T^2\). If \(v=0\) this is impossible, else \(p_j\ll_f T\). Every remaining bound of the form \(p_i\ll_f T\) or \(p_j\ll_f T\) contradicts the primitive lower bound \(p_i,p_j\ge2X\) when \(H\le2\log_2 X-C_f\), with a sufficiently large fixed additive slack. This proves nonvanishing for all branch pairs.

For one same nonzero branch \(a\), this conclusion needs no branch-squareclass hypothesis: irrational \(a\) is impossible in \(a(T^2p_i^2-p_j^2)=T^2-1\), and rational \(a\) would give \(p_i<T/|a|\). In particular for \(a=1\) no additive slack is needed in \(H\le2\log_2 X\).

**Private inertia.** For each \(i,\alpha\), Section 1 gives valuation-one prime weight \(r_i\log2-o(X)\) outside its own bad primes. Remove all primes above any owner \(p_j\) (weight \(O(mX/\log\log X)=o(X)\)), and all marker supports involving this \(i,\alpha\) and other rows and finite branch values. By (5) and (3) the additional weight removed is \(O_f(mX/\log\log X)=o(X)\). The surviving set has weight \((1-o(1))r_i\log2\), with full inertia at this branch of the specialization at \(Q_i\) and no contact with any branch of any other specialization. Errors are uniform per row.

The earlier shifted-power thin-set theorem ensures full group \(G\) for every row over the fixed \(K\). To prove joint disjointness, intersect one specialized Galois field with the compositum of its predecessors. That intersection is Galois over \(K\), and is unramified at the private primes of this row. In the corresponding quotient of \(G\), therefore, inertia from every finite geometric branch is killed. Those inertia groups normally generate \(G\): a nontrivial geometric quotient killing them all would be a cover of the projective line branched only at infinity, impossible by Riemann–Hurwitz in characteristic zero. Hence the intersection is \(K\), proving (3) by induction. The degree product over \(K\) implies the same product over the original base by degree comparison. At every private prime the ramification index in the compositum is that of its own specialization (the other extensions are locally unramified), so the sum of the private contributions gives the lower bound in (4). The reverse bound follows from the usual compositum root-discriminant inequality \(\operatorname{rd}(E_1\cdots E_m)\le\prod_i\operatorname{rd}(E_i)\), or from the discriminant of the tensor product order once disjointness is known. Fixed base change has bounded root-discriminant cost and no effect on (4).

**Quadratic example.** For any fixed rational \(a\) (including \(0\)), the fields \(\mathbb Q(\sqrt{Q_i-a})\) are jointly linearly disjoint in these close clusters, with individual \(\log\operatorname{rd}=(1/2+o(1))r_i\log2\) and the sum law for their compositum. In particular \(a=1\) gives actual translated cofactors, not simply the primitive factor supports of different prime ranks. If all sufficiently large prime-rank values were nonsquarefree, [Maynard's bounded prime-cluster theorem](https://annals.math.princeton.edu/2015/181-1/p07) would give such disjoint fields for arbitrary fixed \(m\), and a diagonal choice of sufficiently late clusters permits \(m\to\infty\) slowly. This is a necessary arithmetic structure of a putative cofinite Wieferich cover. There is no contradiction: high discriminants and arbitrary finite disjoint composita can coexist, and the proof does not establish any fixed-shift squarefree infinitude.
