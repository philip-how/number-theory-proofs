# Effective all-depth nonidentity for fixed dyadic shifts with imaginary class exponent two

December 30, 2026. This extends the depth-two conclusion in §8 of [actual own-row cofactor residue-order constraints](dyadic-actual-own-row-cofactor-residue-order.md). It concerns the H=2 actual conjugate cofactor product, not the disappearance of prime-square owners.

**Theorem.** Fix a positive odd c=s²c₀ with c₀≥5 squarefree. For a∈{1,2}, take the row 2^n+c=ax²+c with x=2^m, a=1 for n=2m and a=2 for n=2m+1. Suppose the ideal class group of K=Q(√(−a c₀)) has exponent dividing 2. There is an effectively computable threshold depending only on a,c such that for every actual prime owner p above it, at every exact depth h=v_p(2^n+c)≥2, the full H=2 conjugate cofactor generator product S modulo the oriented prime power and units is nonidentity. Moreover if a=2 and h even, its order is not two. Consequently some actual companion with its multiplicity has nontrivial residue order. This is still compatible with a singleton repeated prime.

## 1. Source identity and ramified compensators

Let d=a c₀, M=2^n+c, η=ax+s√(−d), of norm aM. For actual p∤2c the unique oriented split ideal 𝔭 divides η. For each q|M choose γ_q generating the square of the oriented prime over q. As in the prior note, η²/a is a unit times ∏γ_q^(e_q), e_q=v_q(M). The ramified prime at 2 (when a=2) cancels exactly, and all q|M are coprime to 2c. Conjugating and reducing at 𝔭^h gives
  S=[−4c/barγ_p^h]=[∏_(q≠p) barγ_q^(e_q)]
in (O_K/𝔭^h)^*/{±1}. The only global units are ±1 because d≥5. The residue ring identifies with Z/p^h.

Since the class group is killed by 2, every ideal class can be represented by a squarefree product of ramified ideals. Indeed for any ideal I with class of order dividing 2, its conjugate ideal has the same class; Hilbert 90 turns the ratio bar I/I into a principal twist making the ideal conjugation-invariant. Its split/inert factors and even ramified exponents can then be removed by rational ideals, leaving a product J of distinct ramified ideals. This is the argument of §8 of the prior note. Fix one such compensator per inverse class. Its norm b belongs to a finite computable set and J²=(b). Exclude finitely many p dividing any b. Take δ generating 𝔭^hJ, of norm b P, P=p^h, and write
  δ=(t+v√(−d))/2,  t²+d v²=4bP.
The integers t,v are both nonzero, because a rational or purely imaginary generator would make its ideal invariant by conjugation, contrary to the pure oriented p-part. Since γ_p^h=±δ²/b and barδ≡t mod 𝔭^h,
  S^(-1)=[t²/(4bc)]  (mod P).
All denominators here are p-units. In particular any identity source satisfies
  t²≡±4bc (mod P),   0<t²<4bP.

## 2. All depths h≥3: effective finite identity set

Restrict to P>4bc (finitely many otherwise). The above congruence gives t²=kP+ε4bc with ε=±1 and an integer k in a fixed finite set 0≤k≤4b, using the strict size inequality. If k>0, we have
  p^h=(t²−ε4bc)/k.
The rational quadratic polynomial on the right has two simple complex zeros. If k=0, t²=4bc is fixed and the norm relation instead gives
  p^h=(t²+d v²)/(4b),
again a rational quadratic polynomial in the integer v with two simple complex zeros. There are finitely many b,k and signs, depending only on a,c. Schinzel and Tijdeman, *On the equation y^m=P(x)*, Acta Arith. 31 (1976), Corollary 1, prove that for any rational polynomial with at least two simple zeros, the integer solutions with m>2 and |y|>1 are finite and effectively determinable. This applies to each of the displayed polynomials, with y=p and m=h. Thus all identity sources at h≥3 occur at a finite, effectively bounded set of (p,h), even if h is unbounded in the statement. No effectiveness estimate for that bound is asserted here.

## 3. Even depths, direct quantitative strengthening

For h=2j, put z=p^j, P=z². Use a ramified compensator J of inverse class to 𝔭^j instead, with b=N J, and choose δ generating 𝔭^jJ, norm b z. Then γ_p^j=±δ²/b, γ_p^h=δ⁴/b². Write δ=(t+v√(−d))/2 with
  t²+d v²=4bz,  b|t,  t=bu.
Here b|t because every odd ramified prime over q|b contains √(−d) and δ, so divides the integer t; if 2|b then 2 is ramified and the integral basis is Z[√(−d)], so the trace is even. The integers u,v are nonzero p-units. Since δ barδ=bz, at the p-adic place of 𝔭,
  barδ≡t−bz/t (mod P),   barδ⁴≡t⁴−4bz t²=−d t²v² (mod P).
The first congruence uses barδ≡t mod z and δ≡bz/t mod P. Thus
  S^(-1)=[a u²v²/(4s²)] (mod P).
The exact product bound from b²u²+d v²=4bz is u²v²≤4z²/d, hence 0<a u²v²≤4P/c₀<P. If the source is identity, the signed congruence modulo P can only give a u²v²=4s² for all large p: the candidate P−4s² is above 4P/c₀. For a=2 this equality is a nonsquare obstruction; for a=1 it fixes |uv|=2s, and the finite b menu and the norm equation bound z and p. This is the prior h=2 argument with the oriented ideal raised to j before compensation. In particular the threshold at even depths is uniform in j and elementary.

Suppose next a=2 and S has order two at an even h. In the quotient by ±1, its inverse Z=(uv)²/(2s²) must have Z²≡−1 (mod P), since Z²≡1 would leave S=1. Thus, with w=|uv|,
  P | w⁴+4s⁴=(w²−2s w+2s²)(w²+2s w+2s²).
The two positive factors differ by 4s w, a p-unit. Each is bounded by
  w²+2s w+2s²≤ (2/c₀)P+2s√(2P/c₀)+2s²<P
for all sufficiently large p, since c₀≥5 fixed. Neither can be a multiple of P. Hence order two is excluded in every odd exponent row and even repeated depth, uniformly for all large p satisfying the hypotheses.

The theorem gives an explicit direct even-depth restriction and an effective finite exceptional set in higher odd depths. It uses no statistical distribution of ordinary companion residues. A nontrivial aggregate product only forces one or more genuine ordinary or repeated companions; it does not rule out one ordinary companion carrying the entire residue order.

Reference: A. Schinzel and R. Tijdeman, *On the equation y^m=P(x)*, Acta Arith. **31** (1976), 199–204, [Corollary 1, original paper](https://matwbn.icm.edu.pl/ksiazki/aa/aa31/aa3129.pdf).
