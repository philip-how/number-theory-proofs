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
2. **Small power-free residuals, at arbitrary power depth.** Let \(R\ge3\) and put \(r=t w^R\) with \(t\) the \(R\)-power-free part of either residual (signed for even \(R\), positive for odd \(R\)). There is an absolute \(\eta>0\) such that for large \(n\), uniformly in \(R,t\) satisfying
   \[
                \varphi(R)\bigl(\log |t|+\log(2R)\bigr)\le\eta\log n,
   \]
   the only possible \(t\) for odd \(R\) is \(1\). For even \(R\), it is \(s\) in the forward direction or \(-s\) in the reverse direction, with the additional classes \(s\,2^{R/2}\) and \(-s\,2^{R/2}\), respectively, if \(8\mid R\). No restriction on \(w\) is needed. This extends the [fixed quartic forward screen](factorial-higher-cofactor-digital-ray-obstructions.md).
3. **Even residuals off exceptional rows.** At fixed even \(R\ge4\), write \(R_2=2^{v_2(R)}\). All even residuals in the small-power-free range in either direction are excluded on a set of rows of lower density at least \(1-1/(2RR_2)\) if \(8\nmid R\), at least \(1-1/(RR_2)\) if \(8\mid R\) and \(R>8\), and at least \(1-2/R^2\) if \(R=8\). On a dyad \(X\le n\le2X\) one can exclude both directions for every \(R\) with \(R_2\ge R_0(X)\) in the stated small-power-free range, outside \(O(X/R_0(X)^2)\) rows. Here \(R_0(X)\) is the largest power of two at most \(\kappa\log\log X/\log\log\log X\) for sufficiently small fixed \(\kappa>0\).

## Factorial congruences

At every prime \(\ell\in(n/2,n]\), for all sufficiently large \(n\), \(v_\ell(N)=v_\ell(a)=1\). Both \(D\) and \(y\) are units at \(\ell\) and \(D y^R\equiv s\bmod\ell\). In the forward direction \(r_f y^R\equiv s\bmod\ell\) and \(r_f\) is a unit. In the reverse direction, if \(\ell\nmid k\), then
\[
                     -s r_b\equiv(k/y)^R\bmod\ell.
\]
If \(\ell\mid k\), instead \(v_\ell(r_b)=1\). This also shows neither residual can vanish.

Choose just one \(\ell\equiv3\bmod4\) in this interval. For even \(R\), the forward class is a unit and has \((s r_f/\ell)=1\). A reverse residual of valuation one cannot share its squareclass. All other reverse residuals have \((-s r_b/\ell)=1\) and therefore \((s r_b/\ell)=-1\). This proves exact disjointness. The same proof works when \(c\) varies with \(0<|c|\le e^{\delta n}\) for small absolute \(\delta>0\), as long as \(N\) is integral: by the prime number theorem in the fixed progression, the product of the eligible primes is \(e^{(1/4+o(1))n}\), so at least one does not divide \(c\).

## The only escaping power classes

For the forward congruence, at any such \(\ell\) outside \(2t\) the polynomial \(X^R-s/t\) has a nonzero root. For the reverse congruence, if \(\ell\nmid t\), the valuation-one case is impossible because \(r=t w^R\), hence \(X^R+s t\) has a nonzero root (multiply or divide by the unit \(w\) as needed). Thus the radicand has sign and power class \(s/t\) in the forward case and \(-s t\) in the reverse case.

Let \(K=\mathbb Q(\zeta_R)\), with \(\alpha^R\) equal to the radicand, and let \(L=K(\alpha)\). If \(L/K\) is nontrivial, any nonidentity element of its cyclic group translates the labels on the roots \(\alpha\zeta_R^i\) and fixes none. If \(L=K\) and \(R\) is odd, choose the unique real root; all its conjugates are real because its field is an abelian subfield of \(K\), so the root is rational. For even \(R\) and a negative radicand, complex conjugation fixes no root. Otherwise choose \(\alpha>0\). All its conjugates are among \(\{\alpha,-\alpha\}\), so \(\alpha^2\in\mathbb Q\).

In the nonrational even case let \(\chi(u)\) be the sign of the action on \(\alpha\) when \(\zeta_R\mapsto\zeta_R^u\). If \(\chi(u)=-1\), this automorphism fixes a root precisely when \((u-1)i\equiv R/2\bmod R\) is solvable, equivalently \(u\not\equiv1\bmod R_2\). Thus there is no derangement precisely when \(\chi\) factors through \((\mathbb Z/R_2)^\times\), that is, when the real quadratic subfield is already in \(\mathbb Q(\zeta_{R_2})\). The only such subfield is \(\mathbb Q(\sqrt2)\) for \(R_2\ge8\), and none for \(R_2<8\): the three quadratic subfields are already \(\mathbb Q(i),\mathbb Q(\sqrt{2}),\mathbb Q(\sqrt{-2})\) at level 8, and higher 2-power unit groups have exactly three index-two subgroups.

The only nonpure escape is therefore \(2^{R/2}\) times a rational \(R\)-th power when \(8\mid R\), the classical [Wang class](https://doi.org/10.2307/1969410). It genuinely has no derangement. Its inverse is in the same rational power class, explaining the two signed representatives in the theorem. For odd \(R\) the sign is absorbed in \(w\).

## Finding a derangement prime within the factorial interval

Use [Thorner–Zaman, Theorem 1.4](https://arxiv.org/abs/1803.02823). If \(L\ne K\) take their abelian subgroup \(H=\operatorname{Gal}(L/K)\), containing the chosen derangement. Write \(d=[K:\mathbb Q]=\varphi(R)\) and \(Q_H\) for the largest norm of a relative Hecke conductor. We claim
\[
              \log\bigl(|\Delta_K|Q_H d^d\bigr)
                        \ll d(\log(2R)+\log |t|).
\]
The cyclotomic discriminant and \(d^d\) contribute \(O(d\log(2R))\). Relative ramification outside \(R\) is tame and supported on primes over \(t\), by the simple unit-root equation away from \(Rt\); these primes contribute at most \(d\log |t|\) to the logarithm of the conductor norm. At any remaining base prime \(\mathfrak l\), let \(e\) and \(d_{\rm loc}\) be the relative ramification index and different exponent. The different bound \(d_{\rm loc}\le e-1+v_{\rm loc}(e)\) follows from the derivative of a uniformizer's Eisenstein polynomial after the unramified subextension, since the derivative terms have distinct valuations modulo \(e\). If there is ramification, at least half the global characters are nontrivial on the last nontrivial local ramification subgroup, hence attain the maximal local Artin conductor exponent. By the conductor-discriminant formula the average exponent is \(d_{\rm loc}/e\). The maximum is thus at most \(2(1+v_{\mathfrak l}(e))\). Since \(e\mid R\), summing with \(\log N\mathfrak l\) over all \(\mathfrak l\) above rational primes dividing \(R\) gives \(O(d(\log\operatorname{rad}R+\log R))\). If \(L=K\), use the full abelian cyclotomic group instead, with base \(\mathbb Q\) and conductors at most \(R\).

The relative error in Theorem 1.4 is smaller than a sufficiently small absolute constant at both \(x=n/2\) and \(x=n\) by the theorem's displayed bound and a sufficiently small choice of \(\eta\). This controls the increment even with an exceptional zero. For the subtractive main term, its derivative at an integration variable \(u\) is proportional to \((1-u^{\beta-1})/\log u\), up to a bounded initial term; the numerator is increasing. The upper half of the interval carries a fixed positive fraction of the integral to \(n\): the integral below \(\sqrt n\) is \(o(n(1-n^{\beta-1})/\log n)\) since its numerator is at most \(1-n^{\beta-1}\); above \(\sqrt n\) the logarithms are comparable and on \([n/2,n]\) the numerator is at least \((\log(n/2)/\log n)(1-n^{\beta-1})\). For the neutral or additive main term the derivative is between \(1/\log u\) and \(2/\log u\), giving the same fraction claim. Here the subtractive term is exactly \(\int_{2^{1/\beta}}^x(1-u^{\beta-1})\,du/\log u+\int_2^{2^{1/\beta}}du/\log u\); the initial integral is \(O(1-\beta)\) since the exceptional \(\beta>1/2\). This gives an unramified prime in \((n/2,n]\) of the derangement class.

In particular that prime is prime to \(Rt\): primes dividing \(R\) are below the interval in this range, since \(\varphi(R)\ge\sqrt{R/2}\) by the Euler product, and for any other prime dividing \(t\), the valuation of a root in the splitting field, based on the normalized valuation downstairs, has denominator \(R/\gcd(R,v_\ell(t))>1\) and forces ramification (the cyclotomic base is unramified there). At a prime outside \(Rt\) the polynomial has simple unit roots after reduction in an algebraic closure, and a root over the residue field would be a fixed point of Frobenius. This contradicts the applicable factorial congruence.

## The surviving even classes impose rare binary states

For \(n\) large in the stated range, \(D,y\) are odd and \(D\equiv s\bmod4R_2\). Every odd \(R\)-th power is one modulo \(4R_2\), and \(v_2(a)=v_2(N)\bmod R\). Put \(e=v_2(a)\) and \(u=\operatorname{odd}(N)\bmod4R_2=\operatorname{odd}(a)\bmod4R_2\).

* For a pure even forward residual \(r_f=s w^R\) with \(w\) even, \(a,k\) are odd and \((e,u)=(0,s)\). For a pure even reverse residual \(r_b=-s w^R\), both \(k,w\) even would imply \(2^R\mid a\), impossible; with \(k\) odd one obtains the same state.
* For a forward Wang residual \(s2^{R/2}w^R\), \(a,k\) are odd. For all relevant \(R>8\) this again gives \((e,u)=(0,s)\). At \(R=8\), an odd \(w\) changes \(u\) to \(17s\bmod32\).
* For a reverse Wang residual \(-s2^{R/2}w^R\) and odd \(k\), the same forward states apply. If \(k\) is even, \(w\) must be odd or \(2^R\mid a\). Then \(e=R/2\) and \(u=-s\bmod4R_2\) for \(R>8\), because \(R/2\ge v_2(R)+2\) in that case. At \(R=8\) the possible residues in the state \(e=4\) are \(-s\) and \(15s\bmod32\), according as \(v_2(k)\ge2\) or \(v_2(k)=1\) (with the zero term also giving \(-s\)).

Each state has density \(1/(2RR_2)\), using the mixed-modulus extension of the binary distribution proved below. There is one state when \(8\nmid R\), at most two when \(8\mid R\) with \(R>8\), and at most four when \(R=8\). For the uniform dyadic assertion use the [binary mixing bound](factorial-higher-cofactor-digital-ray-obstructions.md#the-digital-distribution) at the single modulus \(4R_0\). For large \(X\) every relevant state at \(R_2\ge R_0\) projects into the at most three states \((0,s)\), \((0,-s)\), \((R_0/2,-s)\) modulo \(R_0\) and \(4R_0\). This gives the count simultaneously without mixing modulo the actual \(R\).

### Mixed-modulus factorial distribution

For any fixed \(M\ge1\) and \(v\ge3\), the pair \((v_2(n!)\bmod M,\operatorname{odd}(n!)\bmod2^v)\) is uniformly distributed. In the [binary automaton](factorial-higher-cofactor-digital-ray-obstructions.md#the-digital-distribution), track the current integer modulo \(T=\operatorname{lcm}(M,2^{v-1},4)\) along with this pair. Each transition translates the target group by an amount determined by this residue and the appended bit. The chain is doubly stochastic: for a fixed target residue modulo the even integer \(T\), the incoming bit is determined and there are two predecessor residues. Any state can move to residue zero with a suffix of sufficiently many bits, since one can choose the suffix value to cancel the shifted residue modulo \(T\).

Write \(T=2^\lambda m\), \(m\) odd. For the 2-primary target group, the three words representing \(2^\lambda,3\cdot2^\lambda,5\cdot2^\lambda\) all return to residue zero modulo \(2^\lambda\). Pad each on the left by zeros to length divisible by the order of 2 modulo \(m\) (no restriction if \(m=1\)). Repeating each padded word \(m\) times gives a loop modulo \(m\) too, because each word acts by addition of a fixed number modulo \(m\). The 2-primary Frattini images of their increments are unchanged by the odd repeat count, and are \((1,3),(0,7),(0,5)\) in valuation parity and odd part modulo 8 (just project away the valuation coordinate if \(M\) is odd). These generate the needed 2-group. If (m>1), for the odd target component take a positive multiple of \(T\) with a nonzero bit \(2^i\) for \(i>\lambda\), for instance a sufficiently high binary shift of \(T\). Replace that bit by two new bits at distinct previously unused positions \(i-1+L_1,i-1+L_2\) with \(L_1,L_2\) positive multiples of the order of 2 modulo \(m\). Both integers are still zero modulo \(T\); their binary digit sums differ by one. By \(v_2(n!)=n-s_2(n)\) their odd-coordinate increments differ by one modulo \(m\). Thus the loop increments generate both primary components; these have coprime orders, so together they generate the whole group. Appending a fixed suffix reaches any tracked residue, and the zero-bit self-loop at zero gives aperiodicity. Uniformity follows from the doubly stochastic chain, first on aligned binary blocks and then on general initial intervals. No growing mixed-modulus rate is needed here.

## Further consequence at negative shifts

If \(s=-1\) and \(D\) is the \(R\)-power-free part of \(N-1\), then every positive forward residual \(r_f>0\) has a prime \(>n\) to odd valuation. The earlier reverse result for \(r_b<0\) also extends to all even \(R\). To see this, let \(D_0\) be the positive squarefree part modulo squares of \(D\). Since \(D\equiv-1\bmod8\), \(D_0\equiv7\bmod8\) and \(|D_0|\) is odd. The character of discriminant \(-D_0\) is trivial at primes up to \(n\) for fixed \(c\), since they divide \(N\) for large \(n\), and \(-D_0\) is then a square modulo every such odd prime and congruent to 1 modulo 8. For \(r_b<0\), \(r_b b^R\equiv1\bmod D_0\), and \(\chi_{-D_0}(|r_b|)=(|r_b|/D_0)=-1\). For \(r_f>0\), if \(\ell\mid\gcd(k,D_0)\), then \(v_\ell(r_f)=v_\ell(D)\) is odd and at most \(R-1\), and \(\ell>n\). Otherwise \((r_f/D_0)=(-a/D_0)=(-1/D_0)=-1\) from \(a b^R\equiv1\bmod D_0\). This again forces an inert prime of odd valuation above \(n\). These arithmetic obstructions do not control generic cofactor values.
