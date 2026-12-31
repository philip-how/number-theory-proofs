# Exact conductor folding, rank-zero trace criterion and class-product support

This supplements the actual real-cyclotomic unramified circulant character theorem with a conductor hierarchy on the SAME integer N, and applies to the odd-depth or even-depth split cases of that theorem. It does not require minimal coindex. Retain D=4m≥8, m a power of 2, a=2^r with r≥3, N=a^{2m}+1=T z², actual q|N of exact ord_q(a)=D. At the reference split orientation write a for the reduction of ζ_D. Define C_m(X) as in the preceding theorem: its off-diagonal coefficient at index j≠0 is the quadratic character bit of (a+a^{-1})−(a^{5^j}+a^{-5^j}), and index zero is chosen so that C_m(1)=0. Its degree is <m. Let v_m be its (X+1)-valuation capped by m and equal to m for the zero polynomial; actual oriented relative class pairing rank m−v_m holds at odd-depth q and even-depth q split in Q√T.

## 1. Exact norm and folding identity

For every power of two ℓ|m with ℓ≥2, set u=m/ℓ, D'=4ℓ, a'=a^u, F'=Q(ζ_{D'}+ζ_{D'}^{-1}) inside F=Q(ζ_D+ζ_D^{-1}). The natural restriction of cyclic Galois groups sends the class of 5 to the class of 5, and its kernel is H=⟨5^ℓ⟩. The lower row is exactly the same N=(a')^{2ℓ}+1, so q retains depth and parity kernel T; ord_q(a')=D'. Write lower trace t'_b=ζ_D^{ub}+ζ_D^{-ub}. The monic polynomials P_u(z+z^{-1})=z^u+z^{-u} give P_u(t_c)=t'_{c mod D'}. As each fiber of traces above t'_c has u distinct elements, the relative monic minimal polynomial of the trace is P_u(Z)−t'_c. This also holds for u=1.

For each class c∉H, the lower chord is the exact norm-product
    ∏_{h∈H}(t_1−t_{ch}) = P_u(t_1)−t'_c = t'_1−t'_c.
All factors remain units at the q reference orientation because cH excludes the identity. Taking quadratic character bits identifies the coefficient at nonzero index j modulo ℓ of the folded polynomial C_m modulo X^ℓ−1 with the corresponding coefficient of C_ℓ for the lower actual row. Index zero then agrees as both row sums are zero. Therefore
    C_m(X) mod (X+1)^ℓ = C_ℓ(X).
In particular, whenever v_ℓ<ℓ (nonzero lower rank), one has v_m=v_ℓ and hence upper oriented class pairing rank m−v_ℓ, exactly. With no assumption of nonzero lower rank, v_ℓ=min(v_m,ℓ). If the smallest conductor level ℓ≥2 at which C_ℓ is nonzero is ℓ_0, then ℓ_0/2≤v_m=v_{ℓ_0}<ℓ_0 (with v≥1 for ℓ_0=2). If all levels are zero, v_m=m.

There is actual Kummer norm compatibility as well. The norm to F' of η_b=(a−ζ_D^b)(a−ζ_D^{-b}) equals (a'−ζ_{D'}^b)(a'−ζ_{D'}^{-b})=η'_b. Indeed the fiber of residues ±c under restriction is exactly the u lifts of b paired with the u lifts of −b, and ∏_{j=0}^{u−1}(a−ζ_D^b ζ_D^{4ℓj})=a^u−ζ_{D'}^b. Because T odd and >1, Q√T is not in F and E=F(√T) has the same extension degree u over E'=F'(√T); the identity holds for norms of η_b there too. Thus products of upper Kummer squareclasses along restriction fibers give exactly lower squareclasses considered in E. At q in either applicable parity/split case, the character restriction along the field extension is consistent with the orientation folding just proved.

## 2. Exact rank-zero criterion using real dyadic traces

For b odd with b not ±1 modulo D, the chord factors, up to a square scalar, as (1−a^{b−1})(1−a^{−b−1}). Since −1 and a are squares mod q, replacing exponent −b−1 by b+1 preserves the quadratic character. Put θ=a² of order d=2m and let f(k) be the quadratic character bit of 1−θ^k for k=1,...,d−1. For b=2k+1, k=1,...,d−2, the chord bit is f(k)+f(k+1). These b exhaust every nontrivial odd class up to sign; repetitions give the same bit. Therefore all off-diagonal bits vanish iff f(k) is constant on 1,...,d−1. But f(d/2)=χ(2)=0, so C_m=0 iff all f(k)=0.

Let i=a^{D/4}, a fourth root of unity modulo q. It is square because q≡1 mod8. We have
    1−a^{2k} = −a^k(a^k−a^{-k})
              = −a^k i (a^{k−D/4}+a^{-k+D/4}).
The prefactor is square. As k runs 1 through d−1, the trace index j=k−D/4 runs −m+1 through m−1, covering all nonzero trace values a^j+a^{-j} up to sign and trace repetition; the missing j=±m has trace zero. Hence C_m=0 iff every nonzero real trace is a square at the reference q orientation; equivalently at every orientation, since the traces permute under G.

All nonzero real traces t_j=ζ_D^j+ζ_D^{-j} are dyadic S-units of F: t_j=ζ_D^{-j}(1+ζ_D^{2j}), whose odd-prime factors can occur only where ζ_D^{2j}=−1 in the residue field, impossible unless its order is 2 (in which case t_j=0). Roots of two-power order preserve their order under reduction at odd primes. In particular a nonzero C_m guarantees some nonsquare dyadic S-unit at an orientation. For an even-depth actual owner inert in Q√T, the finite twist-menu theorem then gives an explicit F(√(Tu)) with full rank m pairing, even when minimal coindex fails. Rank-zero alone does not imply every dyadic S-unit square, so the menu can be still broader. The criterion itself is independent of T.

## 3. Support restriction on products of actual oriented classes

Suppose the untwisted circulant rank m−v_m is positive in the applicable split/ramified cases. Its kernel on orientation incidence vectors is the ideal ((X+1)^{m−v_m}) in the binary ring F_2[X]/((X+1)^m). A nonzero vector in that ideal has Hamming weight at least
    w_min = 2^{ceil(log_2(m/v_m))}.
For rigor, let w(M,R) be minimum coefficient support of nonzero polynomial of degree <M divisible by (X+1)^R, where M is a power of 2 and 0≤R<M. w(M,0)=1. For 0<R≤M/2, every such polynomial has even coefficient sum (so weight≥2), and 1+X^{M/2} has weight 2 and sufficient multiplicity. For R>M/2, write f=(1+X^{M/2})g with deg g<M/2; its two disjoint coefficient blocks agree, doubling weight, and g is divisible by (X+1)^{R−M/2}. Thus w(M,R)=2w(M/2,R−M/2). These recursions give w(M,R)=2^{ceil(log_2(M/(M−R)))}. Set M=m, R=m−v_m. The bound also gives 1 in the rank-zero case v_m=m.

Consequently any nonempty product of fewer than w_min distinct actual oriented prime classes is detected by at least one unramified quadratic character, hence has even order in the relative class group of the untwisted theorem. This is the exact minimal invisible support for these characters (not necessarily the minimal support of a trivial actual relative class product). If a fixed lower conductor has nonzero rank, v_m remains fixed while m grows through higher available native dyadic conductor levels of that row. The forbidden subset-size corridor is then a fixed positive proportion 1/v_m or larger of all m orientations; at minimal coindex v_m=1 it excludes all proper nonempty products, as before. This argument uses the same actual row with a varying decomposition a=2^r, and makes no claim that a given q or fixed row supports arbitrarily many higher conductors (its available order and exponent are finite).

This adds exact conductor coherence, a residue-unit criterion, and a quantitative subset support obstruction beyond the previous exact circulant rank. Neither the untwisted nor twisted class pairing implies prohibition on actual singleton squared prime factors.
