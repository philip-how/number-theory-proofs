# Exact mixed primitive-layer transmission of an actual shifted square-owner digit

AI-assisted partial theorem, December 2026. This uses a true fixed shifted-power contact and transfers its exact cofactor digit to arbitrarily large mixed cyclotomic primitive layers. It does not assert that the resulting primitive primes themselves contact the original fixed shifted-power family, and is not a singleton exclusion.

## 1. Statement and local cyclotomic derivative identity

Fix integers a,b≥2, an actual positive exponent t, and an odd prime q∤ab with
    y=b^t,   x=−a,   h=v_q(y−x)≥1,   T=(y−x)/q^h.
Let e=ord_q(x)>2, let α=x modq, and let Φ_e be the ordinary cyclotomic polynomial. As e|q−1, all its primitive roots in F_q are simple. Define
    U_e(α)= 1/2 + α Φ_e''(α)/(2 Φ_e'(α))   ∈F_q.                (1)

The following identity holds for every primitive e-th root α:
    U_e(α)+U_e(α^(−1))=φ(e).                                  (2)
Indeed write Φ_e(Z)=∏_(β primitive e-th root)(Z−β) in F_q[Z]. Then αΦ_e''(α)/(2Φ_e'(α))=∑_(β≠α) α/(α−β). At the reciprocal root, pair β with β^(−1); the corresponding summand is β/(β−α). Their sum is 1, over φ(e)−1 summands. Add the two constant halves. Since 0<φ(e)<q, (2) is nonzero.

For a prime l not dividing e q, write
    C_l(Z)=Φ_(e l)(Z)=Φ_e(Z^l)/Φ_e(Z).
Since α^l is primitive of order e, evaluating the polynomial C_l at α gives
    C_l(α)= l α^(l−1) Φ_e'(α^l)/Φ_e'(α) ≠0.
Comparing the linear term of the quotient by expanding both numerator and denominator at Z=α yields the exact logarithmic derivative
    α C_l'(α)/C_l(α)
          = l U_e(α^l) − U_e(α).                              (3)
Explicitly, putting Z=α+H, the numerator Φ_e(Z^l) has linear coefficient l α^(l−1)Φ_e'(α^l) and quadratic coefficient
    [l(l−1)/2] α^(l−2) Φ_e'(α^l)
      +(l²/2) α^(2l−2) Φ_e''(α^l).
The denominator Φ_e(Z) has linear coefficient Φ_e'(α) and quadratic coefficient Φ_e''(α)/2. Divide the two series after removing H, and multiply the log derivative by α; this gives (3).

Now choose l in a fixed reduced class l≡−1 mod e, and choose its nonzero digit modq so that
    D_l=l U_e(α^(−1))−U_e(α) ≠0 modq.
Such a digit exists: by (2), the two coefficients cannot both vanish; if the first vanishes then the second does not; otherwise at most one digit is prohibited. CRT and Dirichlet give infinitely many prime l in this reduced class. For all these l the rational quotient
    R_l=Φ_(e l)(b^t)/Φ_(e l)(−a)
is a q-unit and satisfies
    R_l ≡ 1+ q^h (T/x) D_l mod q^(h+1).                        (4)
Here T/x means its q-local unit reduction; the coefficients of C_l are integral, C_l(x) is a q-unit, and Taylor expansion at y=x+q^h T gives (4), since 2h≥h+1. In particular v_q(R_l−1)=h exactly. This recovers the true cofactor T modulo q from the first nonzero principal digit of a ratio of arbitrarily large primitive layers. No assumption on base-q ordinariness, common-Wieferich depth, or primality of t is used.

For an actual ordinary q at depth h=2, (4) transmits the true singleton or nonsingleton cofactor digit T modulo q at principal depth two, regardless of the target cyclotomic valuation. At a common-Wieferich owner it transfers the actual depth h in precisely the same way.

## 2. All supporting primes are genuinely primitive, with arbitrary rank growth

Take l larger than every prime factor of et, and distinct from q. For arbitrary t≥1 the integral identity
    Φ_(e l)(b^t)
      = ∏_(d|t, gcd(e l,t/d)=1) Φ_(e l d)(b)                  (5)
follows by classifying the order m=e l d of a root whose t-th power is a primitive e l-th root. Indeed m/gcd(m,t)=e l iff m=e l d with d|t and gcd(e l,t/d)=1. This accounts for all roots, without multiplicities because the polynomials are separable in characteristic zero.

For a prime P dividing Φ_m(z), z a nonzero integer with |z|≥2, either ord_P(z)=m, or P|m and ord_P(z)=m/P^u for some u≥1 (the P=2 possibility is covered by the same necessary order statement, using the usual 2-adic cyclotomic valuation exceptions). This follows from the standard cyclotomic order lemma or by factoring Z^m−1 and its reduction in characteristic P. In the latter case, for m=e l d with d|t and l the new prime, if P≠l then P|et and the order still contains l, impossible because l>P−1 for our large l. If P=l, the order would be e d, because v_l(m)=1, and e|ord_l(z)|l−1. But l≡−1 mod e and e>2 make e∤l−1. Thus P=l is also impossible. Identical reasoning applies to the denominator Φ_(e l)(−a), using the sign as part of the integer base. Consequently **every prime factor** in any numerator or denominator layer in R_l is genuinely primitive of order e l d to base b or of order e l to base −a. In particular each P≥e l+1, so by choosing l arbitrarily large none of these factors lies in any prescribed finite prime bank.

For example if t is prime, (5) contains either both factors Φ_(e l)(b) and Φ_(e l t)(b) when t∤e, or only the latter when t|e.

For q-local units define the additive normalized principal logarithm
    L_q(u)=log(u^(q−1))/(q−1).
It is additive on rational q-units, and at a unit 1+q^h z it is congruent q^h z modulo q^(h+1). Equation (4) gives the exact weighted source identity
    Σ_P v_P(R_l) L_q(P)
         ≡ q^h (T/x) D_l modq^(h+1).                          (6)
All lower digits through h−1 cancel, and the h-th digit is nonzero. Thus some actual primitive supporting prime P (contributing to numerator or denominator, with nonzero net valuation) has
    v_q(P^(q−1)−1)≤h.
Otherwise every summand on the left would vanish modulo q^(h+1). In particular the actual owner produces arbitrarily fresh two-family primitive source primes with bounded cross-base depth, at ranks divisible by e l as above. This statement is about **actual factors of the displayed mixed primitive layers**. It does not assert P itself has any shifted-power contact.

## 3. A full varying wild digit for large target ranks

If φ(e)≥4, one can choose a residue u∈(Z/e)^* different from 1 such that U_e(α^u)≠0. If U_e(α^(−1))≠0 choose u=−1. Otherwise U_e(α)=φ(e) by (2); take any second reciprocal-root pair {α^u,α^(−u)} of primitive roots, disjoint from {α,α^(−1)}. The two U values in this pair sum to φ(e), so at least one is nonzero. Now replace the choice l≡−1 mod e throughout by l≡u mod e. This still ensures e∤l−1 and therefore preserves all primitive support conclusions of §2. Formula (3) becomes
    D_l=l U_e(α^u)−U_e(α).
Vary l freely over all nonzero residues modulo q within its fixed class modulo e. By Dirichlet each choice occurs at arbitrarily large prime l. Since U_e(α^u)≠0, the q−1 possible D_l are pairwise distinct. Thus the exact first transfer digit in (4) ranges over q−1 distinct values with all lower digits fixed, and all but at most one are nonzero. All such values are attained by arbitrarily large genuine primitive layers with the same inherited target order e. This yields the full principal q-digit over the span of their images, and q−1 actual transfer digits, not merely a possible nonzero coefficient.

No exclusion of a high fresh owner, no upper bound on the number of them, and no squarefree-infinitude inference are made. The point of the mixed primitive ratios is their explicit dependence on the actual shifted cofactor and the unconditional reciprocal derivative nonvanishing, rather than statistics of a hypothetical source bank.
