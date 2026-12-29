# All fixed prime-power residues by tiny divisors of the actual factorial

AI-assisted partial arithmetic result, 29 December 2026. This is an exact moving-divisor transfer, not an assertion about the unaltered factorial at a fixed integer shift. It extends the all-target phenomenon to every fixed lift depth in a linear prime band, with a divisor of the actual factorial rather than an arbitrary smooth multiplier.

## Theorem

Fix a positive integer \(e\ge2\) and a real \(0<\eta<1\). Uniformly for sufficiently large integers \(n\) and primes
\[
n<p\le(2-\eta)n,
\]
every unit residue \(u\bmod p^e\) is represented by an actual positive divisor \(D\mid n!\) with
\[
\boxed{D\equiv u\pmod{p^e},\qquad \log D=p^{o(1)}.}\tag{1}
\]
Here the subpower bound means \(\log D\le p^\epsilon\) for every fixed \(\epsilon>0\) once \(p\) is sufficiently large in terms of \(e,\eta,\epsilon\), uniformly in \(u,n\). More particularly, \(D\) is a product of \(p^{o(1)}\) distinct integer labels from \([1,n]\). They need not be distinct prime labels; divisibility by the actual factorial follows because the integer labels are distinct.

In particular, for any fixed nonzero integer \(c\) and fixed positive depth \(h\), take \(e=h+1\ge2\) and the desired residual residue \(v=-c+p^h\bmod p^{h+1}\). This is a unit for sufficiently large \(p\). Apply (1) to \(u=n!v^{-1}\) and set \(A=n!/D\). Then
\[
v_p(A+c)=h,\qquad A\mid n!,\qquad \log(n!/A)=p^{o(1)}=o(n).
\]
Thus every fixed depth, including depth 1 and depth 2, can be realized by deleting a tiny actual divisor, for every prime in this band. The resulting \(A\) remains \(n\)-smooth, with total weighted prime-valuation change exactly \(\log D\). This is a limitation of arguments using only that smoothness and near logarithmic/valuation height; it does not give a fixed divisor \(D\) or a square witness for \(n!+c\) itself.

## 1. Disjoint inverse-pair labels

For any nonzero residue \(t\bmod p\), the sets \([1,n]\) and \(t[1,n]^{-1}\) in \(\mathbb F_p^\times\) have size \(n\), so their intersection has size at least \(2n-(p-1)\gg_\eta p\). Hence we can first represent the tame target \(u\bmod p\) by a product of two distinct integer labels \(a,b\in[1,n]\), \(ab\equiv u\bmod p\), omitting the at most two solutions of \(a=b\). Denote this product by \(D_0\).

Consider now the inverse pairing \(x\leftrightarrow x^{-1}\bmod p\) among labels \(1\le x\le n\) for which the inverse label also belongs to \([1,n]\). By the same intersection bound, after removing at most two fixed points and the at most two pairs meeting \(a,b\), there are \(\gg_\eta p\) unordered disjoint pairs \(\{x,y\}\) of distinct labels, each satisfying
\[
xy=1+pk,\qquad 0\le k<p.
\]
A fixed \(k\) has at most \(\tau(1+pk)=p^{o(1)}\) such pairs, by the standard divisor bound uniformly up to \(p^2\). Retain a single pair per distinct carry \(k\). The resulting carry set \(\mathcal K\subset[0,p-1]\) has size \(m=p^{1-o(1)}\), and its associated pairs are disjoint from each other and from both \(a,b\). It is enough to express any remaining principal-unit target as a product of a subcollection of distinct members of \(\{1+pk:k\in\mathcal K\}\).

## 2. Uniform mixing of logarithmic carry labels at every fixed depth

For \(p>e\), the usual \(p\)-adic logarithm identifies principal units modulo \(p^e\) with the additive group \(G=\mathbb Z/p^{e-1}\mathbb Z\) via
\[
A_e(k)=p^{-1}\log(1+pk)
       =\sum_{j=1}^{e-1}\frac{(-1)^{j+1}}{j}p^{j-1} k^j
           \pmod {p^{e-1}}.
\]
The terms of larger index have valuation at least \(e-1\) after division by \(p\), for sufficiently large \(p\) depending on \(e\); all displayed denominators are \(p\)-units. Equivalently the truncated logarithm identity follows from its formal power series and is an isomorphism of the two groups (its reduction modulo \(p\) is \(k\mapsto k\), and each successive layer is a bijection). We will use the same polynomial formula on every \(0\le k<p\), not only the specified carries.

For every nontrivial additive character \(\chi_\ell(z)=\exp(2\pi i\ell z/p^{e-1})\) on \(G\), we claim the \(p\) phases \(\ell A_e(k)/p^{e-1}\pmod1\), \(0\le k<p\), have discrepancy \(O_e(p^{-\delta_e}\log p)\) for a fixed \(\delta_e>0\), uniformly in \(\ell\). Indeed let \(v=v_p(\ell)<e-1\), \(d=e-1-v\). The phase is represented by an ordinary real polynomial of degree \(d\) whose leading coefficient is a nonzero residue divided by \(p\): the terms \(j>d\) have integral phase, and in term \(j=d\) the modular inverse of \(d\) gives a coefficient \(a/p\) with \(a\not\equiv0\pmod p\). The same holds after multiplying the phase by any integer harmonic \(1\le h<p\). All lower coefficients may be arbitrary real representatives. For \(d=1\) its complete length-\(p\) exponential sum is exactly zero. For \(d\ge2\) the classical Weyl inequality (see Vaughan, *The Hardy--Littlewood Method*, 2nd ed., Lemma 2.4; also the displayed estimate (1.8) in [Wooley, Weyl's inequality and equidistribution](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/51FC45C2DC61BA201DAB8C7711E05FBD/S1474748026101935a.pdf/subconvex-dollarlpdollar-sets-weyls-inequality-and-equidistribution.pdf)) gives
\[
\left|\sum_{k=0}^{p-1} e(P(k))\right|
 \ll_{d,\epsilon}p^{1+\epsilon}
        (p^{-1}+p^{-1}+p^{1-d})^{1/2^{d-1}}
 \ll_e p^{1-\delta_e}
\]
on fixing sufficiently small positive \(\epsilon\), for example with \(\delta_e=2^{-e}\). The Erdős--Turán discrepancy inequality with cutoff \(p-1\), applied to these harmonics, proves the claim.

Let \(\mu\) be the uniform probability measure on the distinct group elements \(A_e(k)\) with \(k\in\mathcal K\) (they are distinct already modulo \(p\)). It has a uniform spectral gap
\[
\boxed{\max_{\ell\ne0}|\widehat\mu(\ell)|
 \ \le 1-c_e(m/p)^2}\tag{2}
\]
for all sufficiently large \(p\) (the threshold may depend on \(\eta\)). To verify this without claiming the arbitrary subset inherits equidistribution: fix a nontrivial character and put \(\lambda=m/(4p)\). By the discrepancy for the **full** carry range, any arc of normalized circular length \(\lambda\) contains at most \(p\lambda+O_e(p^{1-\delta_e}\log p)<m/2\) full-range phases, because \(m=p^{1-o(1)}\). The same upper bound holds on the subset. Center the arc at the argument of \(\widehat\mu(\ell)\) if the latter is nonzero. At least half the subset phases have cosine relative to this argument at most \(\cos(\pi\lambda)\); the remainder have cosine at most 1. This proves (2), using \(1-\cos(\pi\lambda)\gg\lambda^2\). If the mean is zero, (2) is immediate.

## 3. Distinct-term representations of every principal unit

Choose
\[
T=\left\lceil C_e (p/m)^2\log p\right\rceil+2=p^{o(1)}
\]
with \(C_e\) sufficiently large. By (2) and additive character inversion on \(G\), the distributions of the sum of \(T\) or \(T-2\) independent uniform labels from \(A_e(\mathcal K)\) are both \((1+o(1))/|G|\), pointwise uniformly in the target. Indeed their absolute error from \(1/|G|\) is at most the indicated maximum nontrivial coefficient raised to the corresponding power, which is \(o(p^{-(e-1)})\) for the chosen constant.

For any target \(z\in G\), the number of ordered \(T\)-term representations is therefore at least \(m^T/(2|G|)\). Those in which two specified positions have the same label number at most
\[
m\cdot 2m^{T-2}/|G|,
\]
since after fixing the common label the remaining \(T-2\) independent positions must sum to a prescribed target. Union over the \(\binom T2\) pairs of positions gives fewer than \(m^T/(2|G|)\) bad representations for large \(p\), because \(T^2/m=o(1)\). Thus every target admits a representation by distinct carry labels.

Apply this to the logarithm of \(u/D_0\), a principal unit. The resulting product of the distinct inverse-pair labels times \(D_0\) has residue \(u\bmod p^e\). All actual integer labels used are distinct; hence the product divides \(n!\). Its logarithm is at most \((2T+2)\log p=p^{o(1)}\). This proves (1) and all the stated consequences.

## Comparison and scope

The earlier [smooth lift theorem](factorial-principal-unit-smooth-lifts.md) gives small smooth **multipliers** attaining prescribed principal-unit lifts at multiple primes. The [polynomial-height squarefree divisor theorem](factorial-polynomial-height-squarefree-lifted-residual.md) gives stronger polynomial-height squarefree actual divisors throughout \(n<p\le n^K,\ K<2\), for arbitrary residues modulo \(p^2\), and two distinct lifts modulo \(p^3\). The present argument is restricted to \(p\le(2-\eta)n\) and gives only the subpower logarithmic height bound, but realizes **all** residue classes at **every fixed** modulus \(p^e\) by removing a divisor of the actual factorial, with disjoint original integer labels. It avoids a Burgess short-character estimate at the higher prime-power conductor by working directly with logarithms of inverse-pair carries. No simultaneous multi-prime claim or squarefree divisor claim is made. The adjusted factorial divisor and target prime both may move; no fixed-shift squarefree-infinitude conclusion follows.


## 4. A superlinear prime-band extension

The same theorem admits a genuinely polynomial extension of its prime range, at a larger (still sublinear) logarithmic divisor height. Let \(\delta_e=2^{-e}\) be the Weyl exponent used in §2. Fix
\[
0<\kappa<\min(\delta_e/2,1/10).
\]
Then uniformly for \(n<p\le n^{1/(1-\kappa)}\), every unit \(u\bmod p^e\) has an actual divisor representative \(D\mid n!\) with
\[
\boxed{D\equiv u\pmod{p^e},\qquad
 \log D\le p^{4\kappa+o(1)}=o(n).}\tag{3}
\]
This includes the same fixed-depth prescription for the adjusted factorial \(n!/D\).

For the replacement to §1's inverse-pair supply, use the uniform estimate
\[
\#\{(a,b):1\le a,b\le n,\ ab=t\pmod p\}
=\frac{(p-1)n^2}{p^2}+O(\sqrt p\log^2p),\quad t\ne0\bmod p.
\]
Indeed the finite Fourier transform of the interval indicator has \(\ell^1\) norm \(O(p\log p)\) by the geometric-sum bound. Expand each of the two interval indicators in the sum over \(a\in\mathbb F_p^\times\), with \(b=t/a\). The zero-zero Fourier term is the displayed main term; the other terms have Kloosterman sums bounded by \(2\sqrt p\) by [Weil's classical bound](https://doi.org/10.1073/pnas.34.5.204) (the terms with just one zero frequency are \(-1\)). This gives the stated error uniformly. Since \(n\ge p^{1-\kappa}\) and \(\kappa<1/10\), the main term dominates the error. Choose distinct labels \(a,b\) for the tame target, and then use the \(\gg p^{1-2\kappa}\) unordered disjoint inverse pairs for target 1, omitting fixed points and pairs meeting those labels. The same divisor bound produces \(m\ge p^{1-2\kappa-o(1)}\) distinct carries with disjoint labels.

The full-range phase discrepancy from §2 is \(O_e(p^{1-\delta_e}\log p)\) in unnormalized counts, still \(o(m)\) because \(2\kappa<\delta_e\). Thus (2) applies again, giving \(T\le p^{4\kappa+o(1)}\). The distinct-term argument requires \(T^2/m=o(1)\), which follows now from \(T^2/m\le p^{10\kappa-1+o(1)}\) and \(\kappa<1/10\). The resulting product of disjoint labels has logarithmic height at most \((2T+2)\log p\le p^{4\kappa+o(1)}\), as asserted. Since \(n\ge p^{1-\kappa}\) and \(4\kappa<1-\kappa\), this is \(o(n)\).

The earlier polynomial-height squarefree representation at depth two still gives a wider \(p<n^K,\ K<2\), range and a much smaller bound on the divisor height at that depth. The extension here is to every fixed higher prime-power modulus with full arbitrary target and an actual divisor, not a refinement of that depth-two height.
