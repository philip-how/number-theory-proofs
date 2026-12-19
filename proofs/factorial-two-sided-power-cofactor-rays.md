# Two-sided factorial cofactor rays and the Wang exception

*AI-assisted proof note, 19 December 2026. Unconditional. This excludes specified residual rays of actual factorial cofactors, not unrestricted prime-power divisors.*

Fix a nonzero integer \(c\). Write \(N=n!/|c|\) and \(s=\operatorname{sgn}(c)\). In an actual representation
\[
              N=a b^R,\qquad N+s=D y^R,
\]
take \(a\) to be the positive \(R\)-power-free part of \(N\). One need not assume that \(D\) is \(R\)-power-free or that \(y\) is prime unless explicitly stated. The two types of nonzero residual are
\[
             r_f=D-a k^R,\qquad r_b=a-D k^R .
\]

1. **Exact two-sided separation.** For every even \(R\ge2\), the entire forward and reverse menus belong to disjoint signed rational squareclasses. This holds regardless of the sizes of the residuals.
2. **Small power-free residuals.** For \(R=2^j\ge4\), put \(r=t w^R\) with \(t\) the signed \(R\)-power-free part of either residual. There is an absolute \(\eta>0\) such that for large \(n\), uniformly in \(R\) and \(t\) satisfying
   \[
                R\bigl(\log |t|+\log(2R)\bigr)\le\eta\log n,
   \]
   the only possible \(t\)'s are \(s\) and (if \(R\ge8\)) \(s\,2^{R/2}\) in the forward direction, or \(-s\) and \(-s\,2^{R/2}\) in the reverse direction. No restriction on \(w\) is needed. This extends the [fixed quartic forward screen](factorial-higher-cofactor-digital-ray-obstructions.md).
3. **Even residuals off exceptional rows.** At any fixed \(R\ge16\), all even residuals in the small-power-free range in either direction are excluded on a set of rows of lower density at least \(1-1/R^2\). At \(R=8\) the corresponding lower density is at least \(1-2/R^2\); at \(R=4\) it is at least \(1-1/(2R^2)\). On a dyad \(X\le n\le2X\) one can exclude both directions for every \(R\ge R_0(X)\) in the stated small-power-free range outside \(O(X/R_0(X)^2)\) rows, where \(R_0(X)\) is the largest power of two at most \(\kappa\log\log X/\log\log\log X\) for sufficiently small fixed \(\kappa>0\).

## Factorial congruences

At every prime \(\ell\in(n/2,n]\), for all sufficiently large \(n\), \(v_\ell(N)=v_\ell(a)=1\). Both \(D\) and \(y\) are units at \(\ell\) and \(D y^R\equiv s\bmod\ell\). In the forward direction \(r_f y^R\equiv s\bmod\ell\) and \(r_f\) is a unit. In the reverse direction, if \(\ell\nmid k\), then
\[
                     -s r_b\equiv(k/y)^R\bmod\ell.
\]
If \(\ell\mid k\), instead \(v_\ell(r_b)=1\). This also shows neither residual can vanish.

Choose just one \(\ell\equiv3\bmod4\) in this interval. For even \(R\), the forward class is a unit and has \((s r_f/\ell)=1\). A reverse residual of valuation one cannot share its squareclass. All other reverse residuals have \((-s r_b/\ell)=1\) and therefore \((s r_b/\ell)=-1\). This proves exact disjointness. The same proof works when \(c\) varies with \(0<|c|\le e^{\delta n}\) for small absolute \(\delta>0\), as long as \(N\) is integral: by the prime number theorem in the fixed progression, the product of the eligible primes is \(e^{(1/4+o(1))n}\), so at least one does not divide \(c\).

## The only escaping power classes

For the forward congruence, at any such \(\ell\) outside \(2t\) the polynomial \(X^R-s/t\) has a nonzero root. For the reverse congruence, if \(\ell\nmid t\), the valuation-one case is impossible because \(r=t w^R\), hence \(X^R+s t\) has a nonzero root (multiply or divide by the unit \(w\) as needed). Thus the radicand has sign and power class \(s/t\) in the forward case and \(-s t\) in the reverse case.

Let \(K=\mathbb Q(\zeta_R)\), with \(\alpha^R\) equal to the radicand, and let \(L=K(\alpha)\). If \(L/K\) is nontrivial, any nonidentity element of its cyclic group translates the labels on the roots \(\alpha\zeta_R^i\) and fixes none. If \(L=K\) and the radicand is negative, complex conjugation fixes no root. If it is positive, choose \(\alpha>0\). The real extension \(\mathbb Q(\alpha)/\mathbb Q\) is Galois because \(K/\mathbb Q\) is abelian. All conjugates of \(\alpha\) are among \(\{\alpha,-\alpha\}\), so \(\alpha^2\in\mathbb Q\). The only possible real quadratic subfield of \(K\) is \(\mathbb Q(\sqrt2)\), and it occurs only for \(j\ge3\). Indeed for \(j\ge3\) the three quadratic subfields are already \(\mathbb Q(i),\mathbb Q(\sqrt{2}),\mathbb Q(\sqrt{-2})\) at level 8, and \((\mathbb Z/R)^\times\) has exactly three index-two subgroups. For \(j=2\), there is only \(\mathbb Q(i)\).

Thus apart from a rational \(R\)-th power and, when \(j\ge3\), \(2^{R/2}\) times such a power, a derangement always exists. The latter is the classical [Wang class](https://doi.org/10.2307/1969410): if the automorphism with \(\zeta_R\mapsto\zeta_R^u\) negates \(\sqrt2\), then \(u\equiv3,5\bmod8\) and \((u-1)i\equiv R/2\bmod R\) is solvable. If it preserves \(\sqrt2\), the root \(\alpha\) is already fixed. Consequently this class cannot be excluded by searching odd unramified primes alone. In the signed power-free representative \(t\) the two exceptional classes give exactly the signs and values in the theorem, because the inverse of \(2^{R/2}\) is in the same rational \(R\)-th power class.

## Finding a derangement prime within the factorial interval

Use [Thorner–Zaman, Theorem 1.4](https://arxiv.org/abs/1803.02823). If \(L\ne K\) take their abelian subgroup \(H=\operatorname{Gal}(L/K)\), containing the chosen derangement. Write \(d=[K:\mathbb Q]=R/2\) and \(Q_H\) for the largest norm of a relative Hecke conductor. We claim
\[
              \log\bigl(|\Delta_K|Q_H d^d\bigr)
                        \ll R(\log(2R)+\log |t|).
\]
The cyclotomic discriminant and \(d^d\) contribute \(O(R\log(2R))\). At odd primes relative ramification is tame, since \(H\) is a 2-group, and it is supported on primes over \(t\) by the simple unit-root equation away from \(2t\). The tame conductor exponent is at most one, contributing at most \(d\log|t|\). Above 2 the local different exponent satisfies \(d_{\rm loc}\le e-1+v_{\rm loc}(e)\), by using a uniformizer's Eisenstein polynomial after the unramified subextension; the derivative terms have valuations in distinct classes modulo \(e\). Normalize by \(e\). In a cyclic relative 2-group half the characters are faithful and all faithful characters have the maximal conductor exponent at every prime, as follows from their restriction to the local ramification subgroups. The conductor-discriminant formula then bounds the maximal conductor exponent by \(2d_{\rm loc}/e\le2(1+v_K(e))\). At the unique prime over 2 this is \(O(R\log(2R))\), with norm 2. If \(L=K\), use the full abelian cyclotomic group instead, with base \(\mathbb Q\) and conductors at most \(R\).

The relative error in Theorem 1.4 is smaller than a sufficiently small absolute constant at both \(x=n/2\) and \(x=n\) by the theorem's displayed bound and a sufficiently small choice of \(\eta\). This controls the increment even with an exceptional zero. For the subtractive main term, its derivative at an integration variable \(u\) is proportional to \((1-u^{\beta-1})/\log u\), up to a bounded initial term; the numerator is increasing. The upper half of the interval carries a fixed positive fraction of the integral to \(n\): the integral below \(\sqrt n\) is \(o(n(1-n^{\beta-1})/\log n)\) since its numerator is at most \(1-n^{\beta-1}\); above \(\sqrt n\) the logarithms are comparable and on \([n/2,n]\) the numerator is at least \((\log(n/2)/\log n)(1-n^{\beta-1})\). For the neutral or additive main term the derivative is between \(1/\log u\) and \(2/\log u\), giving the same fraction claim. Here the subtractive term is exactly \(\int_{2^{1/\beta}}^x(1-u^{\beta-1})\,du/\log u+\int_2^{2^{1/\beta}}du/\log u\); the initial integral is \(O(1-\beta)\) since the exceptional \(\beta>1/2\). This gives an unramified prime in \((n/2,n]\) of the derangement class.

In particular that prime is prime to \(2t\): for an odd prime dividing \(t\), the valuation of a root in the splitting field, based on the normalized valuation downstairs, has denominator \(R/\gcd(R,v_\ell(t))>1\) and forces ramification (the cyclotomic base is unramified there). At a prime outside \(2t\) the polynomial has simple unit roots after reduction in an algebraic closure, and a root over the residue field would be a fixed point of Frobenius. This contradicts the applicable factorial congruence.

## The surviving even classes impose rare binary states

For \(n\) large in the stated range, \(D,y\) are odd and \(D\equiv s\bmod4R\). Every odd \(R\)-th power is one modulo \(4R\), and \(v_2(a)=v_2(N)\bmod R\). Put \(e=v_2(a)\) and \(u=\operatorname{odd}(N)\bmod4R=\operatorname{odd}(a)\bmod4R\).

* For a pure even forward residual \(r_f=s w^R\) with \(w\) even, \(a,k\) are odd and \((e,u)=(0,s)\). For a pure even reverse residual \(r_b=-s w^R\), both \(k,w\) even would imply \(2^R\mid a\), impossible; with \(k\) odd one obtains the same state.
* For a forward Wang residual \(s2^{R/2}w^R\), \(a,k\) are odd. At \(R\ge16\) this again gives \((e,u)=(0,s)\). At \(R=8\), an odd \(w\) changes \(u\) to \(17s\bmod32\).
* For a reverse Wang residual \(-s2^{R/2}w^R\) and odd \(k\), the same forward states apply. If \(k\) is even, \(w\) must be odd or \(2^R\mid a\). Then \(e=R/2\) and \(u=-s\bmod4R\) for \(R\ge16\), because \(R/2\ge j+2\). At \(R=8\) the possible residues in the state \(e=4\) are \(-s\) and \(15s\bmod32\), according as \(v_2(k)\ge2\) or \(v_2(k)=1\) (with the zero term also giving \(-s\)).

The [binary factorial distribution](factorial-higher-cofactor-digital-ray-obstructions.md#the-digital-distribution) makes each state have density \(1/(2R^2)\). The union has at most two states at \(R\ge16\), four at \(R=8\), and one at \(R=4\). For the uniform dyadic assertion, use the same binary mixing at the single modulus \(4R_0\), as in the linked proof. For large \(X\), every relevant state at \(R\ge R_0\) projects into the at most three states \((0,s)\), \((0,-s)\), \((R_0/2,-s)\) modulo \(R_0\) and \(4R_0\). This proves the uniform count without assuming independent states at different levels.

## Further consequence at negative shifts

If \(s=-1\) and \(D\) is the \(R\)-power-free part of \(N-1\), then every positive forward residual \(r_f>0\) has a prime \(>n\) to odd valuation. The earlier reverse result for \(r_b<0\) also extends to all even \(R\). To see this, let \(D_0\) be the positive squarefree part modulo squares of \(D\). Since \(D\equiv-1\bmod8\), \(D_0\equiv7\bmod8\) and \(|D_0|\) is odd. The character of discriminant \(-D_0\) is trivial at primes up to \(n\) for fixed \(c\), since they divide \(N\) for large \(n\), and \(-D_0\) is then a square modulo every such odd prime and congruent to 1 modulo 8. For \(r_b<0\), \(r_b b^R\equiv1\bmod D_0\), and \(\chi_{-D_0}(|r_b|)=(|r_b|/D_0)=-1\). For \(r_f>0\), if \(\ell\mid\gcd(k,D_0)\), then \(v_\ell(r_f)=v_\ell(D)\) is odd and at most \(R-1\), and \(\ell>n\). Otherwise \((r_f/D_0)=(-a/D_0)=(-1/D_0)=-1\) from \(a b^R\equiv1\bmod D_0\). This again forces an inert prime of odd valuation above \(n\). These arithmetic obstructions do not control generic cofactor values.
