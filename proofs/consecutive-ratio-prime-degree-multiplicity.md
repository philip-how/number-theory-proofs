# Bounded global multiplicity in prime-degree consecutive-ratio fields

23 December 2026. *Research note; no priority claim.* This supplements the [primitive ratio regulators and rank-one injectivity theorem](consecutive-ratio-primitive-regulators.md). It concerns mixed kernels of two consecutive integers, not arbitrary isolated square owners.

## Theorem

Fix an odd prime \(d\ge7\), and set \(r=(d-1)/2\). There is an effective threshold \(F_0(d)\) such that each number field is isomorphic to at most \(r(r-1)\) of the fields
\[
 K_F=\mathbb Q(((F+1)/F)^{1/d}),\qquad F\in\mathbb Z,\ F>F_0(d).
\]
The bound is global in the size and relative gaps of the consecutive pairs. In particular it applies to normalized shifted-factorial consecutive pairs. It does not constrain their individual square divisors.

## 1. Orientations and actual units

Write \(t_F=((F+1)/F)^{1/d}>1\). The fields have degree d: the coprime consecutive integers cannot both be positive dth powers, and irreducibility of the binomial follows from the rational constant-term valuation argument in the preceding note. If two real radical fields are isomorphic over Q, the isomorphism sends a positive dth root to the unique real root of its binomial and hence identifies them as real subfields.

In any common embedded field \(K\), fix a reference root t. Since d is prime and \([\mathbb Q(\zeta_d):\mathbb Q]=d-1\), the compositum has degree d over the cyclotomic field. Indeed its degree over Q is divisible by both d and d−1 and is at most their product. Thus \(1,t,\ldots,t^{d-1}\) remain independent over \(\mathbb Q(\zeta_d)\). The automorphism sending \(t\) to \(\zeta_dt\) and fixing \(\zeta_d\) sends each other radical \(t_F\) to \(\zeta_d^{a_F}t_F\). Comparing coefficients in the power basis proves \(t_F=c_Ft^{a_F}\) with \(c_F\in\mathbb Q^\times\) and \(a_F\in(\mathbb Z/d)^\times\). For absolute values at complex embeddings the orientations \(a_F\) and \(-a_F\) coincide. There are therefore at most r orientation classes.

The actual positive unit
\[
 \beta_F=F(t_F-1)^d
\]
belongs to \(K_F\) (it is the dth power of \((F+1)^{1/d}-F^{1/d}\), an integral unit by the product of rotated factors equal to ±1). The rank of the unit group is r, since the pure prime-degree field has one real embedding and r complex pairs.

## 2. Exact independence in a shared orientation

Within an orientation use the r nonreal absolute logarithms, labelled by \(j=1,\ldots,r\) up to a fixed permutation. Put \(c_j=\cos(2\pi j/d)\) and \(u=t_F+t_F^{-1}>2\). The vector of actual unit logarithms has coordinates
\[
 v_j(u)=-\tfrac12\log(u-2)-\sum_{k=1}^r\log(u-2c_k)+\tfrac d2\log(u-2c_j).
\]
Indeed, \(F=(t_F^d-1)^{-1}\), \(|\zeta_d^j t_F-1|^2=t_F(u-2c_j)\), \(t_F-1=\sqrt{t_F(u-2)}\), and the factorization of \(t_F^d-1\) into its real linear factor and r conjugate quadratic factors cancels all powers of \(t_F\).

For a nonzero real vector \((a_1,\ldots,a_r)\) set \(s=\sum a_j\) and \(g(u)=\sum a_jv_j(u)\). Then
\[
 g'(u)=-\frac{s}{2(u-2)}+
 \sum_{j=1}^r\frac{-s+(d/2)a_j}{u-2c_j}.
\]
The residues sum to zero, so the numerator over its r+1 distinct simple poles has degree at most r−1. It is nonzero, since vanishing of every residue forces \(s=a_1=\cdots=a_r=0\). Thus \(g'\) has at most r−1 zeros in \((2,\infty)\). Also \(g(u)\to0\) as \(u\to\infty\), by the same cancellation of logarithmic coefficients. If g had r distinct finite zeros, Rolle would yield r−1 intervening derivative zeros and another strictly beyond the largest zero: a nonzero analytic function taking value zero there and tending to zero must attain a nonzero interior extremum farther to the right. This contradicts the derivative bound.

Consequently any r distinct pairs in one orientation produce linearly independent unit logarithm vectors. Their determinant in these coordinates has absolute value at least \(2^{-r}R_K\), where \(R_K\) is the usual regulator with the real row deleted and the complex logs weighted by two. This follows because independent units generate a subgroup of positive integer index in the full unit lattice.

## 3. The determinant cannot be large enough

For large F the preceding vector has a uniform expansion
\[
 v(F)=a(F)\mathbf1+B+E(F),\quad
 a(F)=-\tfrac12\log(u-2)=O_d(\log F),\quad
 E(F)=O_d(F^{-2}),
\]
where \(B\) is a fixed vector: take the constant values at \(u=2\) of all the terms with poles at \(2c_j\). Here \(u-2=(t_F-1)^2/t_F=O_d(F^{-2})\).

If r distinct pairs in one orientation had the same K, write \(F_-\) and \(F_+\) for the smallest and largest of them. In the determinant expansion at most one column can be proportional to \(\mathbf1\), and at most one equal to B, so
\[
 R_K\ll_d (\log F_+) F_-^{-2(r-2)}.
\]
But the [ratio-field regulator theorem](consecutive-ratio-primitive-regulators.md) for the prime degree d gives \(R_K\gg_d\log F_+/\log\log F_+\). Also writing \(F_-=AX^d,F_-+1=Dy^d\) with d-free kernels, the same theorem's tame discriminant estimate gives \(|\Delta_K|\ll_d\operatorname{rad}(AD)^{d-1}\ll_d F_-^{2(d-1)}\). The analytic class number formula and the Louboutin residue bound, as in that note, give \(R_K\ll_d F_-^{d-1}(\log F_-)^{d-1}\). In conjunction with its lower bound this implies \(\log\log F_+\ll_d\log F_-\).

Hence
\[
 1\ll_d \frac{\log\log F_+}{F_-^{2(r-2)}}
 \ll_d \frac{\log F_-}{F_-^{2(r-2)}},
\]
impossible above a fixed effective threshold because r≥3. Every orientation therefore supports at most r−1 such pairs, proving the total upper bound r(r−1).

For normalized factorial rows use the unordered consecutive pair \(\{F,F+1\}\) with smaller entry \(F=n!/|c|\) or \(n!/|c|-1\) for a fixed nonzero c. For a fixed finite menu of shifts these smaller entries eventually distinguish all labels. The bound concerns the ratio field, whose radicand involves the kernels of both consecutive integers; it is not an injectivity or squarefree conclusion for the shifted-factorial kernel alone.
