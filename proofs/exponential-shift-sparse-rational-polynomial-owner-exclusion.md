# Direct sparse-owner exclusions for fixed exponential shifts

AI-assisted elementary proof note, 30 December 2026, independently AI-checked. These are actual divisibility exclusions for structured repeated divisors themselves, with no assumption on their complementary cofactors. They are distinct from [near-square cofactor exclusions](shifted-dyadic-actual-near-square-cofactor-pell.md). The generic square-divisor case and Erdős #1102 remain open.

## Rational two-term dyadic divisors

**Theorem 1.** Let c be any fixed nonzero odd integer (either sign). Let k≥1, B=2^k. Let m be any positive odd integer represented by d m=b B+a with b,d positive odd integers and a a nonzero odd integer. Put M=max{|a|,b}. Write n=kt+r with t≥1 and 0≤r<k. If

    4(1+|c|)(t+1) d² M^(t+1) ≤ B ,

then m² does not divide 2^n+c. This includes genuinely composite square divisors, not merely ordinary or prime owners. For fixed a,b,d the hypothesis holds in particular for k≫√n with sufficiently large constant depending on those fixed parameters. More generally moving coefficients with (t+1)log₂ M+2log₂ d+log₂(t+1)+O_c(1)≤k suffice. In particular d=1 and c=3 admit the simple constant 16(t+1)M^(t+1)≤B. If t=0 and the same size condition holds, then m≥(7/8) B/d while d²≤B/[4(1+|c|)], so m²≥(49/64)4(1+|c|)B>B/2+|c|≥2^n+|c| and division is impossible for nonzero 2^n+c.

Proof for t≥1. Assume m² division. Expanding b^t 2^n=(d m−a)^t 2^r mod m² gives
    L + d t m (−a)^(t−1)2^r ≡0 mod m²,
where L=(−a)^t 2^r+c b^t. In particular L=m s for an integer s. Divide by m, multiply by a, and replace (−a)^t2^r by −c b^t modulo m. Obtain
    a s+c d t b^t ≡0 mod m.
No inversion or coprimality assumption is used.

The size hypothesis gives (t+1)|a|≤B/[4(1+|c|)]≤B/8, so m=(bB+a)/d≥(7/8)B/d. Also B≥8(1+|c|). Hence
    |a s| ≤ (|a|^(t+1) B/2+|c| |a| b^t) / m
          ≤ d M^(t+1) (B/2+|c|) / ((7/8) B)
          < d M^(t+1).
Thus |a s+c d t b^t| < d(1+|c|t)M^(t+1) ≤ B/(4d) < m. The congruence must be exact:
    a s=−c d t b^t .
Multiply by m and rearrange, using d m=b B+a:
    (−a)^(t+1) 2^r = c b^t [t b B+(t+1)a].
Since c,b,a odd and t+1<B, the 2-adic valuation on the right is ν_2(t+1)<k, so r=ν_2(t+1). Then the LHS absolute value is ≤(t+1)|a|^(t+1)≤B/8, whereas RHS absolute value is at least |c| b^t [t b B−(t+1)|a|] ≥ B−B/8. Contradiction.

No squarefree-infinitude closure; isolated owners without such sparse rational dyadic representations remain open. This direct elementary corridor differs from previous near-square restrictions on the complementary cofactor: here the repeated divisor itself has a two-term rational dyadic representation, while its cofactor is unrestricted.

## Higher depth for direct two-term owners

**Theorem 2.** For m=B+a>0 odd with a odd and |a|≤B/8, c fixed nonzero odd, n=kt+r,t≥1,0≤r<k, let h≥2, C=binom(t+h−2,h−1), D=binom(t+h−1,h−1). If

    D ≤ m/(8|c|), and |a|^(t+h−1) ≤ m^(h−1)/(8h),

then m^h∤2^n+c. For each fixed h, this gives the asymptotic large-k condition (t+h−1)log₂|a|≤(h−1)k−O_h(1) (with the displayed precise constants as stated), a genuine depth gain.

Proof: the polynomial truncation of (1−Y)^−t yields
    (m−a)^t Q ≡(−1)^t a^(t+h−1) mod m^h,
where Q=∑_(0≤j<h) binom(t+j−1,j)a^(h−1−j)m^j. Multiplying the assumed m^h divisibility by Q gives the integer congruence (−1)^t a^(t+h−1)2^r+cQ≡0 mod m^h. The lead coefficient in Q is C, and all preceding coefficients are positive at most C. Since |a|/m≤1/7, the sum of absolute lower terms is at most C m^(h−1)/6. Thus (5/6) C m^(h−1)≤|Q|≤(7/6) C m^(h−1). As C≤D, the second term has magnitude ≤(7/48)m^h. The first is ≤m^(h−1) B/(16h)≤m^h/(14h). The congruence therefore forces integer equality. Reducing Q modulo B gives Q≡a^(h−1)D mod B by the hockey-stick binomial identity. D≤m/(8|c|)<B, so ν_2(Q)=ν_2(D)<k, and equality forces r=ν_2(D), hence 2^r≤D. But D/C=(t+h−1)/t≤h. The first term is now ≤C m^(h−1)/8, contradicting |cQ|≥(5/6) C m^(h−1).

## Rational polynomial-shaped divisors for arbitrary bases

**Theorem 3.** Let a0≥2 be an integer base, c any nonzero integer, F a nonconstant integral polynomial of degree d≥1 and positive leading coefficient b, height M≥1. Let D≥1 be an integer denominator. Let k≥1,B=a0^k, n=kt+r,t≥1,0≤r<k, and m=F(B)/D be a positive integer. Define M2=(d+1)M², H=(b²+M2)^t, J=D²H. If

    B ≥ 100(1+|c|)(d+1)² M⁴ J² ,

then m²∤a0^n+c. No assumption that m is prime, odd, or coprime to any parameter; F(0) may vanish. The cofactor is unrestricted. In particular for fixed a0,c,F,D the condition holds once k sufficiently exceeds √n with suitable constant depending only on those fixed inputs.

Proof. Build integral pseudoremainders R_j of degree<2d representing b^(2j) X^j modulo F² in Z[X]: start R_0=1, then
    R_(j+1)=b² X R_j−u_j F²,
where u_j is the coefficient of X^(2d) in X R_j. The degree falls below 2d because F² has leading coefficient b². Its height is at most M2, so each step multiplies height by at most b²+M2. Put R'=D² R_t, height≤J, and C=c D² b^(2t), |C|≤|c|J, C≠0. We have R'≡D² b^(2t) X^t mod F².

Under the large-B hypothesis B≥20 max{M,M2}, so |F(B)−bB^d|<2M B^(d−1), hence F(B)>0.9 B^d. Also |R'(B)|≤2J B^(2d−1). If m² divides a0^n+c=B^t a0^r+c, then F(B)²=D² m² divides D² b^(2t)(a0^n+c). Using the pseudoremainder gives an integer s with
    a0^r R'(B)+C=s F(B)^2.
Since a0^r≤B/2 and B≥|c|, the left magnitude ≤J B^(2d)+|c|J≤2J B^(2d), so |s|≤3J. Reduce modulo a0^r: s f0²≡C, where f0=F(0).

If s f0²≠C as integers, then a0^r≤3J M²+|c|J. Consequently
    |a0^r R'(B)+C| ≤ 2J²(3M²+|c|)B^(2d−1)+|c|J < 0.81 B^(2d) < F(B)^2
by the large-B hypothesis. Thus s=0 and R'(B)=−C/a0^r, an integer. The integral polynomial R'+C/a0^r has height ≤(1+|c|)J and vanishes at B. Because B>2(1+|c|)J+1, this forces identity: for any nonzero polynomial of this height at such a large argument, its integer leading term dominates the sum of lesser terms. Hence F² divides D² b^(2t) X^t+C/a0^r in Q[X]. Impossible, because t≥1 and the constant C/a0^r≠0, so this polynomial is squarefree by its derivative.

If s f0²=C, then s and f0 are nonzero. Put Q=(F²−f0²)/X, an integral polynomial of degree 2d−1 with leading coefficient b² and height≤M2. The exact equality gives R'(B)=λ Q(B) with λ=a0^(k−r)s a nonzero integer. The size bound Q(B)>0.9 B^(2d−1) and |R'(B)|≤2J B^(2d−1) gives |λ|≤3J. The polynomial R'−λQ of height≤J+3JM2 vanishes at B. Since B>2(J+3JM2)+1, leading term dominance again forces it to vanish identically. Modulo F² we obtain D² b^(2t) X^(t+1)=X R'≡λ(F²−f0²)≡−λ f0². This would require F² to divide D² b^(2t) X^(t+1)+λ f0², again squarefree because t+1≥1 and the constant is nonzero. Contradiction.

This proof includes monic dyadic variants and applies to a broad elementary structured-owner sector, but the height hypothesis does not cover all m and gives no fixed-shift squarefree infinitude.

### Moving coefficient and degree corollary

Fix A>0, the integer base a0≥2, and shift c≠0. Consider any sequence n→∞, k with k/√(n log n)→∞ and t=floor(n/k)≥1. Let F have positive leading coefficient, degree and integral coefficient height at most n^A; let D≥1 be an integer with log D=o(k). Then every positive integer m=F(a0^k)/D avoids the square-divisor condition m²|a0^n+c for all sufficiently large n. Indeed log J=2log D+t log(b²+(d+1)M²)=o(k), while log[(d+1)²M⁴]=O(log n)=o(k). Thus the explicit large-B requirement of Theorem 3 follows. This permits growing polynomial degree and coefficient height, but remains a sparse representation hypothesis rather than a density statement about unrestricted owners.
