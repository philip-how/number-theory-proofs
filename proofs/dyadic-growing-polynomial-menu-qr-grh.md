# A growing polynomial menu of actual dyadic square-owner shapes

*AI-assisted proof note, 22 December 2026. Uses Dedekind GRH (in particular effective Chebotarev and the explicitly cited order theorem below). This quantifies the preceding unconditional fixed-menu result. It is a restricted shape exclusion, not a proof of squarefree infinitude.*

Use natural logarithms and \(\log_j\) for their iterates. Fix \(0<\kappa<1\) and let
\[
                  T=\left\lfloor\kappa\frac{\log_3 X}{\log_4 X}\right\rfloor .
\]
Fix \(\epsilon>0\). For sufficiently large \(X\), there are at least
\[
                        X/(\log X)^{1+o(1)}
\]
prime ranks \(r\in[X,2X]\) such that for **every** polynomial \(F\in\mathbb Z[Z]\) of degree and coefficient absolute values at most \(T\), every positive integer \(k\), and every color \(s\ge0\) with \(2^s\le X^{1-\epsilon}\), no prime \(p=F(2^k)\) of exact order \(2^{s+1}r\) satisfies \(p^2\mid 2^{2^s r}+1\).

The \(o(1)\) can absorb absolute constants and depends on fixed \(\epsilon\). The statement is not about primes of unrestricted shape. We extend the [fixed finite polynomial-menu Kummer theorem](dyadic-prime-rank-fixed-polynomial-menu-kummer.md) by an elementary uniform height argument and a quantitative bound for the auxiliary field.

## 1. An elementary uniform square-depth height bound

Let \(F\) be primitive of degree \(d\ge1\), coefficient height at most \(H\ge2\), with positive leading coefficient \(A\), and nonzero constant. Write \(Y=2^k,\ N=qk+t,\ 0\le t<k\), with actual \(p=F(Y)>0\) prime and \(p^2\mid 2^N+1\). In the range \(Y\gg dH\) the value \(p\) is \((1+O(dH/Y))AY^d\).

Set \(G=F^2\), degree \(D=2d\). Construct integral pseudo-remainders \(R_j\) of degree \(<D\), satisfying \(R_j(Z)\equiv A^{2j}Z^j\bmod G\): start with 1 and multiply by \(A^2Z\), subtracting the old top coefficient times \(G\) to remove the term of degree \(D\). Thus
\[
                        \|R_j\|_1\le(A^2+\|G\|_1)^j .
\]
Choose \(B=C\log(2dH)\) with an absolute constant so large that \(jB\) bounds both \(\log\|R_j\|_1\) and \(2j\log A\). Suppose \((q+1)B\le k\log2/8\). If \(t\le k/2\), the integer \(2^t R_q(Y)+A^{2q}\) is divisible by \(G(Y)=p^2\) and has absolute size \(O(Y^{D-1+5/8})=o(p^2)\). It is zero. The polynomial \(2^t R_q(Z)+A^{2q}\) then has coefficient absolute values \(O(Y^{5/8})\); the elementary root bound for integral polynomials forces it identically zero, as it vanishes at \(Y\). Reducing over \(\mathbb Q[Z]/(G)\) would make \(F^2\mid 2^t Z^q+1\), impossible because this is a nonzero constant or has simple roots.

If \(t>k/2\), multiply the original congruence by \(2^{k-t}\) and use \(R_{q+1}(Y)+A^{2(q+1)}2^{k-t}\). The identical size and root-bound argument gives \(F^2\mid Z^{q+1}+2^{k-t}\), again impossible. Hence \((q+1)B>k\log2/8\), yielding
\[
                         k\ll \sqrt{N\log(2dH)}+\log(2dH) .       \tag{1}
\]
This is weaker in leading constants than the [fixed-shape Padé height](dyadic-squareowner-polynomial-shape-norm-pade.md), but its constants are uniform and suffice here.

For a primitive square owner at a rank \(r\ge X\), \(p\ge r+1\) and thus \(k\gg\log X/T\) in the menu. This guarantees the required large \(Y\). Reducible or nonprimitive polynomial shapes cannot give such a large prime value: every nonconstant integral factor of a bounded-menu polynomial has coefficients at most \(2^T(T+1)T\) by multiplicativity and the coefficient bound for Mahler measure, so its absolute value is greater than one at such \(Y\). Constant and zero-constant primitive irreducible shapes are irrelevant. For cyclotomic \(F=\Phi_j\), \(\varphi(j)\le T\) implies \(j\ll T^2\), hence \(p\nmid j\). Since \(p=\Phi_j(2^k)\), its depth in \(2^{kj}-1\) is exactly one (the other cyclotomic factors do not vanish modulo \(p\) by separability). The order of 2 divides \(kj\), ruling out the hypothesized primitive repeated factor. These reductions leave primitive irreducible noncyclotomic shapes.

## 2. Uniform parameters for the root Kummer sieve

Let \(K\) be the collective splitting field of all \(F(Z)-1\) in the reduced menu. Let \(R_*\) be the number of their nonzero roots counted with repetitions; then
\[
 R_*\le T(2T+1)^{T+1},\qquad
       \log[K:\mathbb Q]\ll R_*\log(2T).
\]
Every prime divisor of \([K:\mathbb Q]\) is at most \(T\), as each individual splitting-field degree divides a factorial of degree at most \(T\). Each root \(\alpha\) has degree at most \(T\) and absolute logarithmic height \(O(\log(2T))\) by the usual integral polynomial coefficient/Mahler bound.

For every different root \(\alpha\) multiplicatively independent of 2 modulo torsion, we need its class outside the span of 2 modulo an auxiliary prime power. A uniform elementary height argument suffices: a degree-at-most-\(T\) algebraic number \(\gamma\) which is not zero or a root of unity has
\[
                         h(\gamma)\ge \exp(-C T^2)
\]
for an absolute \(C\). Indeed the number of algebraic numbers of degree at most \(T\) and height at most 1 is bounded by \(\exp(O(T^2))\): their primitive minimal polynomial has Mahler measure at most \(\exp T\), all coefficient magnitudes at most \(2^T\exp T\), and each has at most \(T\) roots. Apply the count to distinct positive powers of \(\gamma\) of height at most 1.

Choose a prime \(\ell>T,R_*\) with \(\log\ell=O(T^2+\log(R_*+2))\), sufficiently large to defeat this height bound as follows. If \(\alpha=2^u\beta^\ell\) in its own field \(\mathbb Q(\alpha)\), reduce \(u\) modulo \(\ell\). By pigeonholing the first \(\lceil\sqrt\ell\rceil+1\) multiples of \(u\) modulo \(\ell\), find \(1\le j\ll\sqrt\ell\) and integer \(v\) with \(|ju-\ell v|\ll\sqrt\ell\). Then
\[
 \alpha^j=2^{ju-\ell v}(\beta^j 2^v)^\ell .
\]
The last base \(\beta^j2^v\) cannot be torsion by independence, and has height \(O(\log(2T)/\sqrt\ell)\), contradiction for large enough \(\ell\). Such a prime exists by Bertrand's postulate. If a relation held in \(K\), its norm down to \(\mathbb Q(\alpha)\), and invertibility of the degree modulo \(\ell\), would give such a relation in that smaller field; similarly adjoining \(\zeta_\ell\) does not create a relation because its degree divides \(\ell-1\). The class of 2 itself is nonzero by taking norms to \(\mathbb Q\). If there are no independent roots the Kummer step is unnecessary.

Put \(K'=K(\zeta_\ell)\). In the Kummer dual of the span of 2 and all independent roots modulo \(\ell\)-th powers in \(K'\), there is a character vanishing on 2 but nonvanishing on all independent roots: each forbidden condition is a proper hyperplane in the dual quotient by 2, and there are fewer than \(\ell\) conditions. Adjoin the \(\ell\)-th roots of 2 and all independent roots to \(K'\), defining a Galois extension \(E/\mathbb Q\). The chosen character defines an element of \(\operatorname{Gal}(E/K')\) whose conjugacy class fixes \(K'\), fixes all roots of \(Z^\ell-2\), and fixes no \(\ell\)-th root of any independent root, in the sense explained in the fixed-menu proof. This is a property of the whole conjugacy class, not just one prime above a rational prime.

We record the growth bounds explicitly. At this choice of \(T\), the menu bound gives \(\log R_*\le(\kappa+o(1))\log_3 X\), hence \(R_*\le(\log_2 X)^{\kappa+o(1)}\). The Galois degree \(n_E=[E:\mathbb Q]\) has
\[
 \log n_E\ll R_*\log(2T)+ (R_*+2)\log\ell\le(\log_2 X)^{\kappa+o(1)},
 \qquad n_E=(\log X)^{o(1)} .
\]
Also \(\log|\operatorname{disc}E|=(\log X)^{o(1)}\). For example \(E\) is generated by \(O(R_*+1)\) algebraic integers of heights \(O(\log(2T))\): take leading-coefficient times each base root, leading-coefficient times its radical root (an integral root of \(Z^\ell-A^{\ell-1}\beta\), with \(\beta=A\alpha\)), and the required roots of unity and of 2. A primitive element may be chosen as an integral linear combination of these generators with coefficients in \(\{0,\ldots,n_E^2\}\), by avoiding the fewer than \(n_E^2\) equality hyperplanes of two embeddings. Its height is \(O(\log(R_*+2)+\log n_E+R_*\log(2T))\) by the elementary height sum inequality. The polynomial discriminant bound from the pairwise conjugate differences gives \(\log|\operatorname{disc}E|\ll n_E^2(h(\theta)+\log(2n_E))\); the field discriminant divides that polynomial discriminant. These estimates suffice, even with very large absolute constants.

## 3. Effective simultaneous avoidance

Assume Dedekind GRH, so effective Chebotarev applies to these growing finite Galois fields. Even the usual conservative error \(O(n_E\sqrt X(\log|\operatorname{disc}E|+n_E\log X))\) for the chosen conjugacy class is \(X^{1/2+o(1)}\). The main term in \([X,2X]\) has size at least \(X/(n_E\log X)\). Hence there are \(X/(\log X)^{1+o(1)}\) primes \(r\) in that class. They split in \(K'\), make 2 an \(\ell\)-th power, and make none of the independent roots an \(\ell\)-th power in \(\mathbb F_r\). The independent roots therefore cannot reduce to \(2^k\) for *any* \(k\). Exclude the primes dividing the numerator norms of nonzero roots as well as their denominators; this makes every root in question reduce to a nonzero residue. Their number is bounded by the summed coefficient/height budget of the menu, negligible on the present scale. The ramified primes are excluded by Chebotarev. In fact any zero reduction could not equal 2^k regardless.

The dependent roots require a uniform order bound. If \(\alpha\) of degree \(d_\alpha\le T\) is dependent with 2 modulo torsion, then \(\alpha^{d_\alpha}=2^b\zeta\) for some integer \(b\) and a root of unity in \(\mathbb Q(\alpha)\): take norms in any relation \(\alpha^u=2^v\zeta'\) to obtain \(\operatorname{Norm}\alpha=\pm2^b\) and \(ub=d_\alpha v\). The root of unity has order at most \(2d_\alpha^2\) by \(\varphi(m)\ge\sqrt{m/2}\). Consequently \(\alpha^{m_0}=2^{a_0}\) for some \(m_0\le2T^3\) and \(|a_0|\ll T^3\log(2T)\), using the height bound on the root. If it reduces to \(2^k\) then \(\operatorname{ord}_r(2)\mid m_0 k-a_0\). This integer cannot vanish since \(k\gg \log X/T\). In the allowed colors \(N=2^s r\le2X^{2-\epsilon}\); by (1),
\[
                     0<|m_0 k-a_0|\ll T^3 X^{1-\epsilon/2}
                                        \sqrt{\log(2T)}
                                  =o(X/\log X).
\]

Kurlberg and Pomerance, [*On a problem of Arnold: the average multiplicative order of a given integer*](https://arxiv.org/abs/1108.5209), Theorem 6, under GRH, give for \(g=2\) and \(L=\log(2X)\) at most \(O(X\log\log X/\log^2 X)\) primes up to \(2X\) with \(\operatorname{ord}_r(2)\le(r-1)/L\). This error is smaller than the effective Chebotarev lower bound just obtained. On the remaining ranks the dependent-root case is impossible by the displayed bound. When the menu has no independent roots, the large-order set alone suffices.

Finally, if an actual square owner \(p=F(2^k)\) of exact order \(2^{s+1}r\) existed, \(r\mid p-1=F(2^k)-1\). A root of \(F-1\) would reduce to \(2^k\) in the fully split field at \(r\), since the leading coefficient is nonzero modulo \(r\). A zero root cannot do so. The other two classes of roots have just been excluded, proving the growing-menu theorem.

This quantitative extension requires the stated GRH input. The fixed finite menu result in the earlier proof needs no GRH. Arbitrary isolated prime-square owners can still have polynomial representations of larger complexity, or no restricted representation. No fixed-shift squarefree-infinitude assertion follows.

An independent AI audit checked the pseudo-remainder recurrence, uniform height argument, field degree and discriminant estimates, multiplicative-dependence norm argument, and the cited quantitative order theorem. It passed; the explicit nonzero-reduction condition above incorporates the minor clarity recommendation.

The displayed menu scale was increased from the initially audited cube-root iterated logarithm: the only growth requirement in the field estimates is \(\log n_E=o(\log_2 X)\), which holds at every fixed \(\kappa<1\) as shown explicitly above. The uniform pseudo-remainder and order estimates are unchanged.
