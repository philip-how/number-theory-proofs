# All-depth nonmonic dyadic polynomial representation gap for actual power owners

31 December 2026. Strengthens the degree≥2 monic square-owner block result. Covers nonmonic integral polynomials with no hidden loss of the leading asymptotic constant, every fixed/growing power depth h≥2, including degree one for h≥3. The key root multiplicity floor is degree R≥(h−1)d. No unrestricted owner exclusion.

Let p>3 be any actual power contact p^h | 2^n+3 with h≥2, and suppose
      u p=P(x),  x=2^k,   P∈Z[X], deg d≥1, leading a>0,
with u≥1 and p∤a. Put H=max(1,|P coefficients|)≥a, B=1+H/a, D=hd, e₀=(h−1)d. We assume e₀≥2 (the h=2,d=1 case has the preceding separate carry theorem). Set m=ceil(n/k), s=mk−n∈[0,k−1], and K_h=2^(h+4).

If m<D, then no contact can satisfy H≤a(x−1)/2 and u^h≤x/2^(h+3): P(x)≥a x^d/2, so p^h≥x^D/(2^h u^h)≥8x^(D−1), whereas the divisible positive integer x^m+3·2^s≤x^(D−1)+(3/2)x is smaller.

For m≥D, put C=2^D binom(m−1,D−1). A sufficient impossible smallness condition is
       u^h C a^m B^(m−e₀+1) ≤ x/K_h,                 (1)
with x≥2B and H≤a(x−1)/2. A simpler automatically sufficient single condition (implying the side inequalities) is
                    u^h C (2H)^m ≤ x/K_h.           (2)
Indeed a^m B^(m−e₀+1)≤(a B)^m≤(2H)^m as e₀≥2. The right side forces x≫H and hence the side inequalities.

## Proof

Use the monic rational polynomial Q=(P/a)^h, degree D. Its roots β_j (with multiplicity) have modulus≤B. Let R_m be the rational polynomial remainder of X^m modulo Q. The complete homogeneous symmetric expansion at infinity as in the monic theorem gives
      |[X^i]R_m| ≤ C B^(m−i),  0≤i<D.
There is an exact denominator bound: aβ_j are algebraic integers, since a^(d−1) P(Y/a) is their monic integer polynomial. Thus a^(D−ℓ)q_ℓ is an integer for coefficient q_ℓ of Q (elementary symmetric in integral roots), and a^j h_j is an integer for complete homogeneous symmetric function h_j(β). These are rational because Q is rational. In the remainder coefficient formula the monomial products q_ℓ h_(m−D−i+ℓ), for valid nonnegative subscript, have denominator dividing a^(m−i). Therefore
       T_m=a^m R_m ∈ Z[X],  |[X^i] T_m|≤ C a^m B^(m−i).    (3)
All quotient/remainder denominators are powers of a, hence p-units. Since Q(x) has valuation≥h (p∤a, p|P(x)), and p^h|x^m+3·2^s, we obtain
                 p^h | T_m(x)+3·2^s a^m.            (4)

The repeated factor P^h | X^m−R_m in Q[X] implies by differentiation
       P^(h−1) | m R_m−X R_m'.
The latter is nonzero since R_m has degree<D≤m and cannot vanish: R_m=0 would force P to be a monomial a X^d. With p∤a such a monomial cannot have value divisible by odd p. Thus the polynomial mR_m−X R_m' has degree exactly e=deg R_m, and we get the square/power-specific floor
                    e≥(h−1)d=e₀≥2.                (5)
Repeated roots of P cause no problem: a root of multiplicity t in P has multiplicity ht in X^m−R_m and at least ht−1≥(h−1)t after differentiation.

With x≥2B, the leading coefficient of T_m has absolute value≥1, and summing (3) over i<e yields lower-term magnitude ≤2 C a^m B^(m−e+1) x^(e−1)≤(2/K_h)x^e under (1). Hence |T_m(x)|≥(1−2/K_h)x^e. The other term in (4) has size≤(3/2)x a^m≤(3/2)x²/(K_h u^h)≤(3/2)x^e/K_h. Therefore (4) is a NONZERO integer.

For the upper bound sum (3) over all i<D to obtain
      |T_m(x)| ≤2 C a^m B^(m−D+1) x^(D−1)
                 ≤ (2/K_h) x^D/u^h.
The other term is ≤(3/2)x²/(K_h u^h)≤(3/2)x^D/(K_h u^h). Thus their sum has absolute value≤(7/2)x^D/(K_h u^h)<x^D/(2^h u^h)≤p^h, contradicting (4). This proves (1)–(2) without a zero-carry exponential classification.

## Asymptotic interpretation

For every fixed d,h with e₀≥2, on actual owners with log n=o(L), L=log p=o(n), any such polynomial dyadic representation with log u=o(L/d) must escape
             log(2H) ≥ (1−o(1)) L²/(d² n log2).
Indeed assuming logH below that threshold gives H=e^o(L), and |P(x)|≥p forces log x≥(L−log((d+1)H))/d so x≫H. Also log(a)≤log H=o(L), hence log x=(L+log u−log a)/d+o(1)=(1+o(1))L/d. Then m≈d n log2/L≫D, log C=O_{d,h}(log m)=o(L/d), and the logarithm of the left side of (2) is strictly below log x by a fixed fraction for a putative smaller compression. The condition p∤a is automatic in this regime. This is the same leading constant as the monic result because scaling the denominator a^m and the root bound B costs only (aB)^m≤(2H)^m, not a separate exponential coefficient factor.

The explicit (1) also covers growing h,d, with their full combinatorial cost C and multiplicity floor e₀. It provides a directly checkable arithmetic screen on actual high-power owner shapes without any cofactor assumption or multiplicative order distribution. Generic owners still remain possible.