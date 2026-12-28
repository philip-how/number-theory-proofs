# Endpoint complement inverse screen at actual factorial owners
AI-assisted unconditional partial result, 28 December 2026. Narrow unconditional pointwise ordinary/square-owner exclusion using a smooth factor of p−1 or cyclotomic F(p) in the *reflected short factorial*. Related to [the prior cofactor inverse argument](factorial-cofactor-inverse-applications.md), which uses p²-owner inverse in n! itself. Here Wilson reflection passes to a much smaller h! marker and needs only p-depth inverse. No generic singleton exclusion.

Fix nonzero integer c, odd prime p∤c, and physical n=p−1−h, 0≤h<p. For any actual ordinary hit p|n!+c (hence every square owner), Wilson gives
    M=c(-1)^h h!−1 = p K, K∈Z.
This is the exact integer reflected marker, not synthetic lift. For h large M≠0.

## General one-depth inverse
Let F∈Z[T] nonconstant with F(0)=A∈{1,−1}, and D=gcd(h!,|F(p)|). Define integer polynomial B(T)=(F(T)−A)/(A T). Since p B(p)=F(p)/A−1 and p∤D (F(p)=A modp), one has K≡B(p) mod D, by pK=M≡−1 mod D.
If K=B(p), exact pK+1=c(-1)^h h! gives
    c(-1)^h h!=F(p)/A.                         (E)
Otherwise, integer K-B is a nonzero multiple of D, so
    |c| h!+1 ≥ |M|=p|K| ≥ p(D−|B(p)|).         (S)
The latter is useful whenever D>|B(p)|; if D≫p^{degF−1}, it improves h!≥D to h!≥(1−o(1))pD/|c|. In particular if full F(p)|h! and (E) impossible, h!≥(1−o(1))p^{degF+1}/|c| (when F monic), excluding h≤(degF+1−ε)log p/loglog p. This is one extra unit of logarithmic width beyond the necessary size h!≥|F(p)|, in that smooth-factor regime.

## Powers of p−1, and reflected prime endpoint exception
Take F(T)=(T−1)^a, a fixed positive integer. Put t=p−1; B(p)=-sum_{j=0}^{a−1}(-t)^j, so pB+1=(-t)^a and B=O(p^{a−1}). Exception (E) is c(-1)^h h!=(-t)^a. For fixed a≥2 and large h impossible: choose by Bertrand a prime q∈(h/2,h] not dividing fixed c; its valuation in left side exactly one, while in right divisible by a. Thus if (p−1)^a|h!, there is no actual ordinary or square owner in the interval of h between necessary factorial size roughly p^a and h≤(a+1−ε)log p/loglog p. Partial D=gcd(h!,t^a)≫p^{a−1} yields (S). For a=1, B=-1. The only nonzero marker exception with fixed c=±1 is K=-1, c(-1)^h=-1, and h!+1=p, a prime. Hence for c=+1, if p−1 divides h! and h!+1<p(p−2), then any actual square owner at n=p−1−h forces h odd and h!+1 prime (unless identity h=0): K positive or negative other than -1 would have |K|≥p−2. Under eventual nonsquarefreeness for +1 this is impossible for all sufficiently large h, as it exhibits a prime hence squarefree reflected row of that same shift. For c=-1 the reflected prime still gives +1, not same negative shift.
More generally if p≡1 mod 2^s, use D=2^{min(s,v2(h!))}. For c=±1, K≡−1 mod D; if h!+1<p(D−1), then either no physical owner or K=-1 and h!+1=p. This is an exact base-two carry exclusion without any unknown Wilson phase. Improvement is subpower in p when h logarithmic and D≤2^h, but full p−1 case doubles leading cutoff in the stated smooth regime.

## Cyclotomic factors
Take F=Φ_r for any fixed r≥3 (monic, constant 1). At odd p, v2(Φ_r(p))≤1: if r=2^k with k≥2, Φ_r(p)=p^{2^{k−1}}+1≡2 mod8; otherwise Φ_r(1) odd (equals a prime ℓ if r is its power, equals 1 otherwise), so Φ_r(p) odd. Thus exception h! = |F(p)|/|c| (if signs compatible) impossible for h large by comparison of 2-adic valuations. Here B=(Φ_r(p)−1)/p, nontrivial inverse explicit for prime r: sum_{j=0}^{r−2} p^j. If Φ_r(p)|h!, (S) yields h!≥(1−o(1))p^{φ(r)+1}/|c|. This extends ordinary/square endpoint exclusion beyond the bare size φ(r). Products of fixed such factors have bounded 2-adic valuation, same result with degree sum. For Φ_2=p+1, exception h!=p+1 for c=+1 sign etc can yield h!−1 prime; no universal exception removal.

## Limits
Conditions such as p−1|h! or Φ_r(p)|h! require very smooth neighboring values; not asserted to hold at most primes or generic owner. Full smooth-factor ordinary converse is a restricted actual endpoint regime and avoids the unknown Wilson digit entirely. No density theorem for the set of smooth primes is needed. The prior cofactor inverse theorem has degree+2 for genuine p² cofactor of n!+c with F(p)|n!, which is different from this degree+1 reflected ordinary marker with F(p)|h! (h potentially logarithmic). Both exploit exact inverse; novelty only in this endpoint transfer and reflected prime consequence. No priority claim.

## Explicit binary cutoff refinement
If v2(p−1)≥v2(h!), then D=2^{v2(h!)}. Excluding the reflected prime K=-1, the bound |c|h!+1≥p(D−1), for fixed c, gives
 log p≤ h(log h−1−log 2)+O(log h),
since v2(h!)=h−s_2(h)=h+O(log h). Let L=log p, l=log L. Inverting at h~L/l, the threshold is
 h≥ L/l + L(log l+1+log 2)/l² + O(L(log l)^2/l³),
where the inequality means the right-hand expansion with an error bounded in absolute value by the indicated O-term. The bare endpoint marker size only has coefficient log l+1 at second order. More uniformly if min(v2(p−1),v2(h!))≥θ h−O(log h), 0≤θ≤1, the additional coefficient is θ log 2. This is a pointwise refined strip in the high 2-adic predecessor regime; no claim about abundance of such primes. For p≡1 mod2^s with modest s, the exact inequality instead gives direct additional endpoint offset room of about s log 2/log h near the bare threshold.

## Actual square-depth extension: extra deg F units of endpoint uniqueness
Now use genuine square contact p²|n!+c. Wilson reflection at depth two gives exact digit relation
     W_p≡ H_h−K mod p,
where W_p=((p−1)!+1)/p, H_h=sum_{j=1}^h 1/j and K=(c(-1)^h h!−1)/p. Assume FULL F(p)|h!, F(0)=A=±1, degree d≥1, fixed polynomial. Then inverse congruence above gives K=B(p)+F(p)J with J∈Z exactly. As B(p)≡F'(0)/A modp and F(p)≡A modp,
     W_p≡ H_h−F'(0)/A−A J mod p.               (W)
This is the actual raw Wilson digit; no fake lift.
Fix ε>0 and h≤(d+2−ε)log p/loglog p. Then h!≤p^{d+2−ε+o(1)} and |J|≤(|K|+|B(p)|)/|F(p)|≪p^{1−ε+o(1)}+O(p^{-1}). The rational representative in (W) has denominator dividing lcm(1,…,h)=p^{o(1)} and numerator after multiplying that denominator has absolute value <p^{1−ε+o(1)}. (For ε≥1 use a smaller fixed positive slack, or trivial smaller band.) Consequently any two eligible actual square contacts h,h' for the same p, within their respective degree-extended intervals, would have literal rational equality of these representatives, after clearing their common denominator. This holds even across a fixed finite set of F choices and fixed signed shift menu; all denominator sizes remain p^{o(1)}.
The rational fractional parts of H_h and H_{h'} are unequal for all distinct h,h'≥1: for h≥2 the reduced denominator has exact 2-part 2^{floor(log_2 h)}, by the unique maximal-denominator harmonic term; equal fractional parts require those exponents equal. If h<h' in same dyadic cell, h'<2h and 0<H_{h'}−H_h<1. For h=1 H_1 integer while every h≥2 noninteger. Fixed nonconstant F(p)|h! implies h≥2 for large p. Thus W reps equal is impossible for different h. At same h distinct fixed shifts cannot both give p² contact. We conclude at most ONE eligible true square-owner pair (h,c) in the extended (deg F+2−ε) logp/loglogp band per prime (or union over a fixed finite F choices).
Likewise since H_h noninteger, every representative w∈Z of W modulo p differs from the rational R in (W) by nonzero multiple of p/L_h, L_h=lcm(1,…,h). Hence centered |w|≥p/L_h−|R|=p^{1-o(1)}. This extends the earlier two-unit Wilson centered-magnitude/uniqueness strip to d+2 conditional on full F(p)|h!. For F=(p−1)^a, exact repr is H_h+a−(-1)^a J and band a+2. For products of cyclotomic factors, same with F'(0)/A constant. This new argument is directly depth two and stronger than the preceding ordinary inverse screen, but applies only the stipulated smooth divisor.
Partial version: D=gcd(h!,|F(p)|), K=B(p)+D J. If centered Dbar≡D modp obeys |Dbar|≤p^α, D≥p^γ with fixed α+d−1−γ<1 (in particular γ≥d−1 and α<1 suffice), then W repr H_h−F'(0)/A−Dbar J has small size p^{1−η} for some η>0 whenever h≤(γ+2−α−ε)logp/loglogp and fixed ε>0. Indeed |Dbar J|≪p^α(h!/p +p^{d−1})/p^γ, with both exponents strictly<1 under the stated strict inequality. Same harmonic fractional-part comparison applies uniformly. Full F has γ=d+o(1), α=0.
