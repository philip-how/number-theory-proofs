# A quadratic lower bound for primitive odd kernels on Fermat prime-power layers

AI-assisted research, 28 December 2026. Unconditional upper-tail exclusion for actual repeated primitive factors, not a proof of squarefree infinitude.

## Theorem

Let s≥0, j≥1 and let r≥10000 be prime. Put A=2^s r^j, B=A/r,

    M=(2^A+1)/(2^B+1)=Φ_(2A)(2),
    D=∏_(q: v_q(M) odd) q.

Then D≥A²/746496, uniformly in s,j. If r∤2^(2^s)+1 the constant improves to D≥A²/20736. In particular for any actual prime p with even exact depth h=v_p(M)≥2,

    p^h ≤ M/D ≤ 746496 M/A²,

with the corresponding improved constant in the nonexceptional case. For s=0,j=1 and every prime r>3, the sharper exact estimate is D≥(r−4χ_−3(r))²/36, where χ_−3(r) is the Legendre symbol (−3/r). Hence a square owner of exact depth two satisfies p≤6√((2^r+1)/3)/(r−4χ_−3(r)).

## 1. Primitive Jacobi signature

Write x_m=2^m−1. Every prime q|M other than a possible q=r has ord_q(2)=2A: otherwise its rank is 2^(s+1)r^i for i<j, and LTE gives its exact valuation in the quotient M as v_q(r). Thus the exceptional prime r occurs to exact depth one iff r|2^(2^s)+1. Every other q≥2A+1. Granville's primitive odd-exponent theorem, Theorem 3 of [Primitive prime factors in second-order linear recurrence sequences](https://arxiv.org/abs/1212.6306), applied to x_m at rank 2A>6, guarantees a native prime of odd depth. Consequently ord_D(2)=2A even in the exceptional case.

For N≥3 and u prime to N define σ_N(u) as +1 when the least positive residue of u mod N is below N/2, and −1 when above. Set σ_1=σ_2=1 for odd exponents. The Lenstra–Granville identity (Theorem 4 and Corollary 6 of the same paper) gives, for gcd(m,N)=1,

    Jacobi(x_m,x_N)=σ_N(u),  u=m^(-1) mod N.

For N=2 the formula is immediate for odd m. Since M=x_(2A)x_B/(x_A x_(2B)), the exact symbol for gcd(m,2A)=1 is

    Jacobi(x_m,D)=Jacobi(x_m,M)
      =σ_(2A)(u)σ_A(u)σ_(2B)(u)σ_B(u)
      =F_A(u)G_B(u),   u=m^(-1) mod 2A,

where F_A(u)=sign cos(πu/A), and G_B(u)=sign cos(πu/B) for B≥4, G_1=1, G_2(u)=+1 on u≡1 mod4 and −1 on u≡3 mod4. In the case j=1 the only B smaller than 4 are 1,2; j≥2 has B≥r. No ambiguity at sign boundaries occurs for the allowed residues.

## 2. Forced correlation

Choose t=3 except when B=8, where t=7. Assume r≥10000; then gcd(t,2A)=1. Let P_t(X)=1+X+···+X^(t−1), K=<4> mod D and

    S = Σ_(h∈2K) Jacobi(P_t(h),D).

The A points of this coset are h=2^m for m odd mod 2A. For m prime to r, x_(tm)/x_m=P_t(2^m). Using the exact signature and changing variables u=tv in the inverse exponent, the corresponding character sum equals the sum over odd v prime to r of L_A(v)K_B(v), where

    L_A(v)=F_A(v)F_A(tv),    K_B(v)=G_B(v)G_B(tv).

The slow step function L_A has at most 2t+2 jumps per period 2A and continuous mean μ_t=(-1)^((t−1)/2)/t. Indeed the sign product sign(cos θ cos(tθ)) is even and π-periodic; integrating the alternating sign intervals of cos(tθ) on [−π/2,π/2] gives that mean. At discontinuities choose either sign (the ambiguous positions are multiples of r and excluded from the exact signature).

The fast function K_B has period 2B. Its mean ν on the B odd positions in a period for j=1 is:
- B=1, t=3: ν=1;
- B=2, t=3: ν=−1;
- B=2^s, even s≥2, t=3: ν=−1/3−8/(3B);
- B=8, t=7: ν=−1;
- B=2^s, odd s≥5, t=3: ν=−1/3+8/(3B).

For B≥4,t=3, the positive intervals on [0,2B) are [0,B/6), (5B/6,7B/6), (11B/6,2B). Count odd integers in these intervals to obtain the formulas; for B=8 multiplication by 7 reverses the sign at each of the eight odd residues mod 16. Thus |μ_t ν|≥1/12. For j≥2, B≥r, and the same three intervals with t=3 give ν=−1/3+O(1/B) with error at most 6/B (each odd count differs from half its interval length by at most one; arbitrary signs at boundaries can be absorbed by the endpoint count). Again |μ_t ν|≥1/12.

On any interval of odd positions on which L_A is constant, divide into complete B-position periods and one remainder: the sum of K_B differs from ν times the number of positions by at most 2B. There are at most 2t+3 such intervals. The sum of L_A itself on all A odd positions differs from Aμ_t by at most 2t+3 by interval counting (equivalently distribute endpoint half-open conventions). Delete the B positions divisible by r and restore the corresponding actual character values in S; this costs at most 2B in total. Therefore

    |S−Aμ_tν|≤2B(2t+3)+(2t+3)+2B≤53B.

For r≥10000 this implies |S|≥A/24.

For s=0,j=1, t=3 works for every r>3. The three positive intervals above with B replaced by r contain 2a+1 odd positions whether r=6a+1 or r=6a+5. The sign sum on all r positions is (−r+4χ_−3(r))/3. The deleted position v=r has sign +1; the restored actual point h=−1 has P_3(−1)=1, also sign +1. Thus S=(−r+4χ_−3(r))/3 exactly.

## 3. Complete character sums

For the full group G=(Z/DZ)^× the coset indicator is

    1_(2K)(x) = [G:K]^(-1) Σ_(ψ|K=1) conjugate(ψ(2)) ψ(x).

By character orthogonality and the CRT,

    |S| ≤ max_ψ ∏_(q|D) |Σ_(x∈F_q^×) ψ_q(x) χ_q(P_t(x))|.

For every q|D, q>t; P_t has t−1 distinct nonzero roots over an algebraic closure. If ψ_q is nontrivial, express both multiplicative characters as powers of one generator: the product is that generator evaluated on x^a P_t(x)^((q−1)/2), which is not a (q−1)-th power and has at most t distinct roots. Weil's multiplicative character bound gives (t−1)√q. If ψ_q is trivial, apply the bound to P_t with t−1 distinct roots and omit x=0, giving at most (t−2)√q+1≤(t−1)√q. This completion uses the full product group; no independence of component cyclic subgroups is assumed. Hence |S|≤(t−1)^ω(D)√D.

If D≥A² there is nothing to prove. Otherwise there is at most one native prime in D since each exceeds 2A, and at most one additional nonnative prime, namely r. Thus ω(D)≤2. Combining with |S|≥A/24 and t−1≤6 gives √D≥A/(24·36)=A/864, hence D≥A²/746496. Without the exceptional r, ω(D)=1 in this case, so √D≥A/144, as claimed. For s=0,j=1, no exceptional r occurs for r>3, and t=3; if D<r² then ω(D)=1, so the exact sum gives |−r+4χ_−3(r)|/3≤2√D. This gives the sharper inequality (also immediate if D≥r²).

Finally p of even depth h is absent from D, so D p^h divides M, proving the upper-tail exclusion. In the exceptional case we bound the odd kernel of the whole primitive quotient, not necessarily its native-only part. No exclusion of arbitrary-size repeated prime factors, or of a fixed shift being eventually nonsquarefree, is asserted.

## 4. Extension to every odd prime, including fixed small primes

The requirement r≥10000 can be replaced by A≥10^8, with a larger constant. In fact D≥A²/10,240,000 for every odd prime r and every such A=2^s r^j; without the exceptional rank prime r, D≥A²/640,000.

It suffices to treat B=A/r≥10000, since for smaller B and A≥10^8 the preceding theorem applies. Choose t=3 if r≠3 and t=5 if r=3; gcd(t,2A)=1. Now both slow and fast signatures are cosine signs. Write g(x)=sign cos(πx), and define H(x)=g(x)g(tx)g(rx)g(rtx). This function has period one because r,t are odd. Over x=v/A the correlation sum restricted to odd v not divisible by r is precisely H(x), by the signature in §1.

For t=3, g(x)g(3x)=+1 on the interval [−1/6,1/6] modulo one, and −1 outside. Call this interval I. The continuous mean of H is consequently 4|I∩r^(-1)I|−1/3. If r=6a+1, the substitution y=rx sends I to [−a−1/6,a+1/6], containing 2a+1 complete positive intervals each of length 1/3. If r=6a+5, it sends I to [−a−5/6,a+5/6], again containing 2a+1 complete intervals (the next ones touch only at endpoints). Hence the continuous mean is (r+8)/(9r) when r≡1 mod6 and (r−8)/(9r) when r≡5 mod6. For r=3,t=5 the product is the same as r=5,t=3, so the mean is −1/15. In all cases the absolute mean is at least 1/33 (the minimum occurs at r=11).

On [0,2A), the sign product H(v/A) has at most 2(1+r)(1+t) possible sign boundaries by counting zeros of its four cosine factors. At each constant-sign interval of length L, the count of odd integers v with r∤v differs from (1−1/r)L/2 by at most two, by subtracting the odd multiples of r. Endpoints where a cosine is zero are among the excluded v divisible by r or can be assigned half-open intervals (in fact for the allowed odd residues none of the signatures is ambiguous). Thus the restricted sum S_* differs from A(1−1/r) times the mean by at most 2[2(1+r)(1+t)+1]≤50r. Since B≥10000, we have |S_*|≥A/100.

In contrast to restoring missing points in §2, complete the restricted sum as a difference of two complete coset sums. The original odd-exponent coset is 2<4> mod D, and the odd exponents divisible by r form the subcoset 2^r<2^(2r)> of size B. Inversion on the exponents prime to 2A is a permutation, so the difference of character sums over these cosets is exactly S_*. The bound from §3 applies separately to both cosets (the proof only needs q∤t, which also holds for the possible exceptional q=r=3 and t=5). Hence

    A/100 ≤ |S_*| ≤ 2(t−1)^ω(D)√D.

As before, D<A² implies ω(D)≤2, or ≤1 without the exceptional rank prime. Since t≤5, this yields √D≥A/3200, respectively ≥A/800. The lower bounds follow, and still imply p^h≤M/D for every actual even-depth owner. Thus the bound now covers every sufficiently large layer along every fixed odd prime ray, not just large prime ranks. It remains an extreme upper-tail bound, not an unrestricted square-owner exclusion.
