# Rational Pell approximation obstruction at actual shifted dyadic square divisors

AI-assisted partial theorem, 31 December 2026. Extends the December 29 near-square Pell reduction from integer approximants (or dyadic scaling) to arbitrary primitive rational approximants to the actual cofactor square root. It supplies a pointwise continued-fraction obstruction on an actual entire cofactor; arbitrary singleton owners and fixed-shift squarefree infinitude remain unresolved.

## 1. Statement

Fix a nonzero odd integer c. Suppose
  2^n+c = z² M >0, n≥1, z>1, M>0 integers.
Put e=n mod2, X=2^{(n+e)/2}, D=2^e M, N=−2^e c, so X²−Dz²=N and z odd, gcd(X,z)=1. The hypotheses (1) below also force D nonsquare: if D=d² then b=|dv−u|(dv+u)≥dv+u>u, contradicting (1). Independently, for large n a square D is impossible by factoring the norm equation and bounding X+z√D≤|N|.

Let u,v≥1 be coprime integers (a primitive rational approximation u/v to √D), and
  B=Dv²−u²≠0, b=|B|≤u²/2,
  λ=u+v√D, E=λ²/b, L=λ/√b,
  q=floor(log((X+z√D)/√|N|)/log L), J=ceil(q/2), Q=b^J.
If b|4u² one may instead use Q=b/gcd(b,2u). Assume
  u > 20 b v² |N| Q².                                      (1)

For c>0, necessarily (u,v)=(X,z), B=|N|; that is, the sole permitted approximant is the exact actual Pell ratio. For c<0, the same trivial approximation (u,v)=(X,z), B=−|N| is possible, or else e=0, −c=s² an odd square and, with σ=sgn B,
  v|z, w=z/v, gcd(v,w)=1,
  X−σs=u w, b=2s u/w, w|u,
  w²|X−σs, v²|X+σs,
  w>40 s³ v² Q².                                           (2)
In particular, for a singleton square divisor z an odd prime, the nontrivial negative-shift branch forces v=1 and z² entirely inherited from half-index limb 2^{n/2}−σs. No such branch for positive shift. The integer near-square theorem is the v=1 special case; the new term v² in (1) precisely accounts for arbitrary rational denominator.

## 2. Norm reduction and integer gap

Assume D nonsquare. Norm λ=−B, Norm E=1, L>1. Let α=X+z√D>√|N|. For q=2j multiply α by E^{-j}; for q=2j+1 multiply α by λ E^{-(j+1)}. The resulting α_*=x_*+z_*√D has norm N_*=N (even) or −BN (odd), with
  1 ≤ α_*/√|N_*| < L.
This follows because λ or E shifts normalized logarithm by log L or 2log L respectively. Both x_*,z_*≥0 since α_*>0 and conjugate N_*/α_* has absolute value≤α_*.
Moreover α_*≤(u+v√D)√|N|, |N_*/α_*|≤√(b|N|), and Dv²≥u²/2, b≤Dv². Therefore |z_*|≤3v√|N|.

The coefficients of E^{-1}=(2u²+B−2uv√D)/b have denominators dividing b, so Q x_*,Q z_* integers. If b|4u², Tr E=4u²/b+2sgn(B) is integral; E±1 satisfy monic quadratic and every integral power lies in Z+Z E. The denominator of both coefficients of E divides b/gcd(b,2u), since gcd(u,v)=1 (indeed gcd(b,2u²,2uv)=gcd(b,2u)). Multiplication by λ integral, so smaller Q admissible.

Exact identity:
  (vQ x_*)²−(uQ z_*)² = Q² (B z_*²+v² N_*),
with absolute RHS≤10 b v² |N| Q². By (1), if z_*>0 then integer uQ z_*≥u, so any unequal integer square differs by ≥2u−1, too large. Thus v x_*=u z_*. This would imply α_*=(z_*/v)λ and normalized embedding exactly L (since its norm is −B(z_*/v)²), contrary to the strict upper bound. Hence z_*=0 and N_*=x_*²>0.

## 3. Odd normalization count, either shift sign

For q odd, N_*=−BN>0 implies sign B=sign c. Set s0=√(|N|/b)>0 rational and k=(q−1)/2. Inverting normalization gives α=s0 λ E^k. If k=0, X=s0 u and z=s0 v; gcd(X,z)=gcd(u,v)=1, so positive rational scale s0=1, yielding the stated trivial approximation and b=|N|.

For k≥1 put m=2k+1. Binomial expansion of rational coefficient gives
  X=(s0/b^k) Σ_{i=0}^k binom(m,2i)u^{m−2i}(u²+B)^i.
At any odd prime ℓ|c, let aℓ=v_ℓ(|c|)>0, bℓ=v_ℓ(b)≥0. If bℓ=0, s0 has positive valuation aℓ/2, binomial numerator integral, contradiction since X is power of two. If bℓ>0, norm equation implies D and z are ℓ-units; Dv²≡u² mod ℓ and gcd(u,v)=1 then make u,v both ℓ-units. Binomial numerator ≡2^{m−1}u^m nonzero modulo ℓ, so valuation zero of X gives aℓ=m bℓ. At odd primes outside c, square condition for s0 forces exponent in b even. Thus |c|=C^m for positive odd integer C (including C=1), and b=2^{e+2t} C R² for an integer t and positive odd integer R. The power e+2t is nonnegative because b integer. Put T=u/(2^tR)>0 rational, σ=sgn B. Scaling α=s0 λ^m/b^k gives
  2^{e k}X=P_m(T):=Σ_{i=0}^k binom(m,2i) T^{m−2i}(T²+σ2^e C)^i.
P_m∈Z[T], leading coefficient 2^{m−1}, zero constant term. The equation P_m(T)−2^{e k}X=0 has nonzero constant a signed power of two. Rational root theorem gives T=2^r, r integer. From b≤u²/2, T²≥2^{e+1}C≥2, hence r≥1, and radicand T²+σ2^e C positive with 2-adic valuation exactly e. The term i=k has uniquely smallest valuation r+e k, since coefficient m odd and every preceding term has valuation at least r+e k+(k−i)(2r−e)>r+e k. Thus v₂(X)=r and X=T. But final term after division by 2^{e k} is ≥mT, since radicand≥2^e; all terms positive. Contradiction m≥3. This excludes every nontrivial odd count, for either sign.

## 4. Even normalization count

For q even the reduced norm N must be positive square, hence c<0, e=0 and −c=s² with s positive odd integer. The inverse transformation is α=s E^k, k=q/2≥1 because z>0. Put Y=Tr(E)/2=2u²/b+σ≥3. Its trace at power k is C_k(Y)=X/s where C_k integer polynomial from C_0=1,C_1=Y,C_{k+1}=2Y C_k−C_{k−1}. Exactly the integer near-square orbit's rational Chebyshev argument applies independently of v:
- If k even, X/s+1=2 C_{k/2}(Y)², impossible since LHS has 2-adic valuation zero and RHS odd valuation.
- If k odd, rational root theorem in s C_k(Y)−X implies Y=2^r/S, S odd divisor of s, r integer. For every odd ℓ|s, necessarily v_ℓ(Y)<0; leading term of C_k has ℓ-unit coefficient and uniquely minimal valuation, so v_ℓ(s)=−k v_ℓ(Y), yielding s=S^k. Since Y≥3, 2^r≥3S and r≥2. Expand X=Σ_{i=0}^{(k−1)/2} binom(k,2i)2^{r(k−2i)}(2^{2r}−S²)^i. Final term uniquely minimizes valuation to r, forcing X=2^r; for k>1 same positive final term exceeds X. Thus k=1.
Consequently α=sE gives X=s(2u²/b+σ), z=2suv/b, so v(X−σs)=uz. Since u,v primitive, v|z, w=z/v and X−σs=u w; b=2s u/w. The norm identity z²|X²−s² implies gcd(z,2s)=1. Since b integer, w|u; hence gcd(w,v)=1. Primes of w divide the selected limb X−σs and not opposite (gcd limbs divides 2s), while primes of v cannot divide selected limb uw, by gcd(u,v)=gcd(w,v)=1. Therefore w²|X−σs and v²|X+σs. Substituting b=2s u/w into (1) gives w>40s³v²Q². If z is prime, v=z would force w=1, impossible; hence v=1 and inherited divisor z² of selected half-index limb. This proves (2).

## 5. Cofactor-size and continued-fraction corollary

Suppose positive fixed odd c and actual cofactor D≥2^{λ n} for fixed λ>0. For fixed 0≤ν<1/2 and ε>0 choose
  ν+ε(2+1/[λ(1−ε)]) < 1/2,
in particular ε<1. Consider primitive u/v with v≤D^ν and 0<b≤D^ε. Since u²=Dv²−B≥D−D^ε, b≤u²/2 automatically for large D. We have log u≥(1/2)log D+log v+o(1). Also log α≤log(2X+√|N|)=(n/2)log2+O_c(1), log L≥log u−(1/2)log b. Thus
  q ≤ [1/(λ(1−ε))]+o(1),  2J≤q+1.
The logarithm of right side of (1) divided by log D is at most 2 log_D v + ε(2+q)+o(1); left side ≥1/2+log_D v+o(1). Strict inequality follows uniformly by displayed choice. Hence every such approximant must be exact actual (u,v)=(X,z). If also log D/(n log2)→λ and λ<1/(1+2ν), then z²=2^e(2^n+c)/D implies log_D z→(1−λ)/(2λ)>ν, ruling out even trivial approximation in that denominator range.

For a convergent u/v of √D with next partial quotient A_next, standard convergent inequality |√D−u/v|<1/(A_next v²) gives b=|Dv²−u²|≤(2√D+1)/A_next, since u/v≤√D+1. Thus next quotient A_next≥3 D^{1/2−ε} forces b≤D^ε for large D. Any such convergent with v≤D^ν is excluded under the above assumptions unless exact owner ratio. This is an actual rational-approximation profile restriction, extending integer near-square gaps and allowing denominators growing as powers. There is no assertion that an arbitrary cofactor has such an approximant, so no general fixed-shift squarefreeness conclusion.