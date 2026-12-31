# Pointwise exclusion of actual near-cubic factorial square owners with growing additive cofactor offsets

31 December 2026. Genuine all-height structured owner exclusion using a derangement prime and factorial valuation allocation, not a private-bank comparison. Fix signed squarefree c≠0. There exists an absolute positive exponent κ (or a sufficiently small constant depending on fixed c) such that, for all sufficiently large n, there are no positive integers p>n and integers d with |d|≤n^κ satisfying
    n!+c=p²(p+d).
In particular p need not be prime. This excludes actual exterior square owners whose cofactor is p plus a polynomially growing small additive offset. The regime of arbitrary cofactors is not covered.

More generally fix an integer a>0. The same conclusion holds for
    n!+c=p²(a p+b),     p>n, |b|≤n^κ,
except possibly for the finite explicit fully rational-split offsets
    a=|c|uv(u+v),     b=c(u²+uv+v²),    u,v distinct coprime positive integers.
In particular every fixed slope a not of the displayed form is excluded pointwise, including a=1 for all squarefree c. The exponent κ can be chosen sufficiently small independent of fixed a,c; the threshold in n may depend on them. Repeated-root cases are excluded pointwise in §4 using the named published valuation-mass theorem.

## 1. Irreducible cubic and uniform derangement prime

Write G_b(T)=aT³+bT²−c, so an actual equation is G_b(p)=n!. First assume G_b irreducible over Q. Its splitting field L has degree at most6, with a transitive action of Gal(L/Q) on the three roots and hence a 3-cycle (by the orbit-stabilizer theorem and Cauchy's theorem). Such a conjugacy class is a derangement: it fixes no root.

The polynomial g_b(T)=a²G_b(T/a)=T³+bT²−a²c is monic integral and has the same splitting field. Its nonzero discriminant is polynomial in b of fixed degree, hence |disc g_b|≪_{a,c}(1+|b|)^3. If K is its root field then D_K divides |disc g_b| up to the usual square index. The normal closure L is a compositum of at most three conjugate root fields, hence by the standard compositum discriminant bound D_L≤D_K^{O(1)}≪_{a,c}(1+|b|)^B for an absolute B. All prime factors of a disc g_b have total number O_{a,c}(log(2+|b|)), including possible index primes.

Use the effective Chebotarev lower bound recorded as (1.6) in [Thorner–Zaman, *A unified and improved Chebotarev density theorem*, arXiv:1803.02823](https://arxiv.org/pdf/1803.02823), p.2: for absolute constants A,B0>0, sufficiently large D_L and x≥(D_L[L:Q]^[L:Q])^B0, the number of unramified rational primes in a specified conjugacy class is at least a fixed constant times
    (D_L[L:Q]^[L:Q])^(−A) (|class|/|Gal|) Li(x).
This result explicitly permits an exceptional zero and is the lower-bound consequence of their uniform formula. For bounded D_L there are only finitely many degree≤6 fields by Hermite finiteness, and the ordinary fixed-field Chebotarev theorem suffices uniformly over this finite inventory. Take x=n and choose κ>0 sufficiently small that both BκB0<1 and BκA<1/2, with fixed margins absorbing the constant in the discriminant bound. Then the derangement class contains ≫_{a,c} n^{1/2}/log n primes ≤n for all sufficiently large n, uniformly in the moving b. In particular it contains a prime q≤n not dividing a disc g_b, since there are only O(log n) excluded primes.

At such a good prime, the factorization type of the monic g_b modulo q agrees with the Frobenius cycle action, so g_b has no root modulo q. But G_b(p)=n! implies g_b(a p)=a² n!≡0 mod q. Contradiction. The argument imposes no height restriction on p itself.

## 2. Reducibility forces a finite fixed-offset menu

If G_b is reducible, its cubic degree implies a rational root r/s in lowest terms, s>0, r≠0. Then
    r²(a r+b s)=c s³.
Since gcd(r,s)=1 and c is squarefree, r² divides |c|, so r=±1. The rational root theorem gives s|a. The equation reduces to
    b=c s²−a r/s.
For fixed a,c these are finitely many fixed offsets. Thus all remaining arguments may use fixed-polynomial results uniformly over a finite list.

## 3. One rational root and irreducible quadratic factor

Suppose G_b factors over Q as L_1(T) H_2(T) times a nonzero constant, with a primitive integral linear polynomial L_1 and primitive integral irreducible quadratic H_2. By Gauss's lemma choose integral constant and integral factors. Exclude once and for all the finite set of primes dividing that constant, the leading coefficients, and the quadratic discriminant. At every remaining rational prime q inert in the fixed quadratic field of H_2, the polynomial H_2 has no root modulo q; hence q does not divide H_2(p) and the actual relation G_b(p)=n! forces all v_q(n!) powers of q into L_1(p).

For these inert primes, their factorial log mass is
    Σ_{q≤n, inert, good} v_q(n!) log q=(1/2+o(1))n log n.
Indeed Legendre gives v_q(n!)=n/(q−1)+O(log n/log q), and the sum of errors in log units is O(π(n)log n)=O(n). Fixed quadratic prime number theorem and partial summation give Σ_{q≤n,inert} log q/(q−1)=(1/2+o(1))log n; deleting the fixed bad primes costs O(n) in factorial log mass.

Thus |L_1(p)|≥exp((1/2+o(1))n log n), since it is divisible by the full product of these prime powers and is nonzero. On the other hand for a fixed reducible b, G_b(p)=n! gives log p=(1/3+o(1))n log n by Stirling and p→∞. Hence log|L_1(p)|=(1/3+o(1))n log n, contradiction. This step is an exclusive-valuation allocation argument and does not require a no-root prime for the reducible polynomial.

## 4. Classify all fully split cases

If the cubic has a repeated root or has more than one rational root, the only remaining case is full rational splitting, counting multiplicities: a repeated irrational root would have degree at least2 and its conjugate would also repeat, impossible in degree3. Every root has numerator ±1 by the argument in §2. Write them as r_i=σ_i/s_i with σ_i∈{±1}, s_i positive integers. The coefficient of T is zero, and the product of the roots is c/a≠0, so
    1/r_1+1/r_2+1/r_3=0.
Thus, up to permutation, two signed reciprocals have the same sign and the third the opposite, with s_3=s_1+s_2. Put u=s_1,v=s_2. The product relation gives a=|c|uv(u+v) and the common sign of the first two roots is −sgn(c). Substituting into the sum of roots gives b=c(u²+uv+v²). Conversely these coefficients indeed give precisely this rational-split root list. Repeated roots are exactly u=v. For fixed a,c the list is finite. Since uv(u+v)≥2, no such slope has a=1. This completes the stated pointwise monic exclusion and the general fixed-slope exception classification.

The actual equation also forces gcd(u,v)=1. If a prime q divides both, then q³|a and q²|b, so G_b(p)≡−c mod q², whereas q²|n! for large n. This contradicts squarefreeness of c. Thus repeated u=v means u=v=1. In any repeated split case, outside the fixed primes dividing the content and resultant of the two distinct primitive linear factors, all prime powers with odd v_q(n!) must enter the simple linear factor, because the double factor contributes even valuations. The independently audited [pointwise valuation-weighted distribution theorem](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/factorial-valuation-residue-mass-primitive-pell.md) gives odd-valuation log mass (1/2+o(1))log n! as n→∞ through every integer. Omitting the fixed bad primes costs O(n), so this contradicts the simple linear factor's log size (1/3+o(1))log n!. Thus repeated split offsets are excluded pointwise as well. The only remaining fully split cases have distinct coprime u,v.

No claim is made for arbitrary square-owner cofactors U or for the remaining exceptional distinct fully split slopes/offsets. The next section separately treats the named abc tier. This theorem is an actual fixed-shift exclusion in a narrow near-cubic cofactor sector.

## 5. Separate named rational abc tier: all fixed slopes, including fully split exceptions

Using the named checked rational abc theorem in the [existing radical-deficit note, with formal theorem references](https://math.mit.edu/~drew/abc/), one can remove the entire finite exceptional split menu. The cleanest application for prime p is direct: since |b|≤n^κ and p>n with κ<1, the equation forces log p=(1/3+o(1))log(n!), whereas p²|n!+c makes the exterior radical deficit at least log p. The previously derived fixed-shift abc bound says that deficit is o(log n!), contradiction. Thus no such prime owner survives in this height sector under that explicitly named theorem.

There is also a split-specific abc argument not requiring p to be prime. For a fully split G, choose two distinct rational roots r_i/s_i and r_j/s_j, with r_i,r_j=±1. Such roots exist because their reciprocals sum to zero and all three are nonzero (a triple root would violate the vanishing T coefficient). By integral factorization of G into primitive linear factors, the nonzero integers L_i=s_i p−r_i and L_j=s_j p−r_j have all prime divisors ≤n when n is large, apart from at most fixed coefficient primes if a rational normalization is used. Their exact fixed nonzero relation
    s_j L_i−s_i L_j=s_i r_j−s_j r_i
implies the gcd of the two terms on the left is bounded by the fixed nonzero right-hand side. Dividing by this gcd gives an abc triple whose largest term is ≍p and whose radical is bounded by a fixed constant times the product of primes ≤n, of log size O(n). Classical rational abc with any fixed exponent, for instance 2, gives log p=O(n), contradicting log p=(1/3+o(1))n log n. The coefficients and gcd bounds are uniform over the finite exceptional b list. This handles repeated-root split cases as well, by choosing the double root and the other distinct root. This section is explicitly separate from the unconditional elementary/Chebotarev monic and nonexceptional-slope theorem, and relies on the named rational abc input. 

## 6. Uniform moving slope and intercept of small polynomial height

The pointwise nonexceptional theorem extends to simultaneously moving integer coefficients 1≤a≤n^κ and |b|≤n^κ, with fixed signed squarefree c, by choosing a sufficiently small absolute κ>0, and allowing the threshold in n to depend on c. In this regime no positive p>n (not necessarily prime) solves
    n!+c=p²(a p+b)
unless
    a=|c|uv(u+v), b=c(u²+uv+v²)
for distinct coprime positive integers u,v. This remains a near-cubic sector, not a statement for an arbitrary cofactor.

First log p=(1/3+o(1))log n! uniformly: |b|/(a p)≤n^(κ−1)=o(1), log a≤κ log n, and the right side is a p³(1+o(1)). The monic scaled polynomial g_b(T)=T³+bT²−a²c now has discriminant of polynomial height n^{O(κ)}, with absolute exponent constants (and fixed c), so its splitting field has D_L≤n^{O(κ)}. The irreducible-case derangement argument of §1 applies unchanged with κ sufficiently small. The discarded primes include the leading coefficient and monic discriminant and have cardinality O(log n), negligible versus the uniform Chebotarev lower bound ≫n^1/2/log n.

For a reducible linear×irreducible quadratic polynomial, use primitive integral factors with polynomial coefficient heights n^{O(κ)} by the fixed-degree factor-height bound (Mahler measure), and exclude the primes dividing the integral content, leading coefficients and quadratic discriminant. Their combined product has log O(log n). Unlike §3 we now need uniform inertia counts, since the quadratic field can vary. Let K' be this quadratic field, fundamental discriminant D, |D|≤n^{O(κ)}. Its nontrivial Frobenius class is the inert class. In the primary [Thorner–Zaman Theorem 1.4](https://arxiv.org/pdf/1803.02823), take L=K', F=Q, and abelian subgroup H=Gal(K'/Q). Then the fixed field K=Q, the maximum character conductor is |D|, and the nontrivial character is the quadratic Dirichlet character of K'. A possible Landau–Siegel zero belongs to this nontrivial character (ζ_Q has none), and its value at the inert class representative is −1. Therefore the exact formula in Theorem 1.4 gives
    π_inert(x)= (1/2)(Li(x)+Li(x^β))
        × (1+O(exp(−c3 log x/log |D|)+exp(−sqrt(c3 log x)))),
for x≥|D|^c2, omitting the exceptional term if absent. The exceptional term thus increases, not decreases, the inert-prime main term. Fix small absolute ε,τ>0 such that (1−ε)(1−τ)/2>1/3. Choose κ sufficiently small relative to these and the absolute Thorner–Zaman constants, so uniformly for n^ε≤x≤n the threshold holds and the relative error is at most τ for all sufficiently large n (bounded field conductors are harmless). Consequently
    π_inert(x)≥(1−τ)Li(x)/2
on this entire range. Partial summation with the decreasing weight log t/t gives
    Σ_(n^ε<q≤n, inert) log q/q
          ≥ ((1−τ)(1−ε)/2+o(1))log n.
Indeed the lower endpoint subtraction is O(1) by the ordinary PNT upper bound π(n^ε)≪n^ε/log(n^ε); integrate π_inert(t)(log t−1)/t² using the lower bound, and drop the nonnegative upper endpoint. Removing the bad support above costs at most n^(−ε) times its logarithmic product, so o(1). Since v_q(n!)≥n/q−1 and Σ_(q≤n)log q=O(n), the surviving inert factorial log mass exceeds (1/3+δ)n log n for fixed δ>0. All of that mass must divide the primitive linear factor evaluated at p. Its log absolute size is at most log p+O(log n)=(1/3+o(1))n log n by polynomial coefficient height, contradiction. This uses the favorable sign of the exceptional term and does not assume absence of quadratic exceptional zeros or a uniform PNT asymptotic.

For full rational splitting, the root arithmetic of §4 did not require fixed a,b. It gives the same displayed coefficients in terms of u,v, and now u,v≤n^κ. A prime q dividing gcd(u,v) has q≤n^κ, q²|n! for large n, and q³|a,q²|b, contradiction modulo q² because c is squarefree. Therefore gcd(u,v)=1. Repeated u=v consequently means u=v=1, the single fixed coefficient pair a=2|c|, b=3c, excluded by the pointwise odd-valuation mass theorem as in §4. All remaining split exceptions are distinct and coprime.

The separate named abc tier in §5 also extends uniformly to these moving slopes and offsets. For prime p the direct radical deficit contradiction is unchanged. For arbitrary integer p in a fully split case, take two distinct primitive linear factors L_i=s_i p−r_i and L_j=s_j p−r_j. Their product divides n! up to polynomial-height scalar (in fact integral factorization gives exact divisibility), so the log radical of their product and of the coefficients is O(n)+O(log n). The nonzero constant relation s_j L_i−s_i L_j=s_i r_j−s_j r_i has coefficients and right-hand side polynomially bounded in n, so its gcd has log O(log n). The reduced abc triple still has largest term of log size log p+O(log n), while log radical is O(n). Named rational abc gives contradiction, uniformly, without requiring the slopes or offsets be fixed. This abc conclusion is separate from the unconditional nonfully-split theorem above.
