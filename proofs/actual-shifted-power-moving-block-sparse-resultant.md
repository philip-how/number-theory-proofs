# Quantitative moving-coefficient and small-multiple sparse divisor exclusion by algebraic block resultants

2 January 2027. AI-assisted unconditional partial arithmetic result; independently proof-checked within this project. No priority claim. Extends the repository's signed-unit-weight theorem ([general-base algebraic divisor rigidity](general-base-algebraic-divisor-rigidity.md)) to arbitrary moving short coefficients and small multiples of actual divisors. Unlike the exponential-height moving S-unit theorem, it has an explicit subexponential scale and directly restricts the actual cofactor left by low or high square divisors. No generic singleton-owner or fixed-shift squarefree-infinitude claim.

**Theorem.** Fix coprime integers b≥2,c≠0, |c|>1. Assume gcd of all nonzero prime valuations of c/b^n is 1 (in particular valid for all n if |c| is not a perfect power, including c=±3 with b=2). Take n large enough that N=b^n+c>0 and log_b N≤n+1. Let 1<U<N be any actual positive proper divisor, V=N/U, L=log_b U, R=log_b V. Suppose
    A U=Σ_{i=1}^t c_i b^{e_i},    A∈Z\{0}, c_i∈Z, e_i≥0,
    |A|,|c_i|≤H,  H≥2,
where the exponents, coefficients, term count and multiplier may all move. Define
    D_0=ceil(log_b(2tH)),   C=max(2,|c|),
    K=ceil(4n/R),    Z=ceil(8n/L).
Then at least one of the following holds:
    R < 2(t D_0+1);                                    (a)
    K Z^(t−1) log_b(C t H) ≥ 3L/4.                    (b)
The theorem holds with redundant cancellations and arbitrarily oversized exponents in the input; normalization below removes them. It requires no bound on order or ordinary/native status and applies to composite divisors.

For an actual prime owner p with p²|N, take U=p, or more generally a square-root divisor U^2|N. Then L≤(n+1)/2 and R≥(n−1)/2, so K=O(1). With fixed t and varying H, the theorem implies
    L^t ≪_{b,c,t} n^(t−1) log(2H).
Indeed if (a) applies, log H≫_t n, so the estimate follows from L≤n; otherwise (b) and Z≪n/L prove it. Thus fixed sparse blocks with moving log H≤n^β cannot produce actual owner height L≫ n^((t−1+β)/t), for β<1. The bound even restricts first-power owner divisors U≤sqrt N.

For the actual cofactor U=N/p^h, h≥2, with p→∞ and h log_b p=o(n), take L=n−h log_b p+o(1)∼n and R=h log_b p. Then Z=O(1), K=O(n/R), and either alternative implies
    h log_b p ≪_{b,c,t} log(2H)                     (fixed t).
Consequently no such unbounded actual cofactor has a bounded number of arbitrary spaced signed power terms even AFTER multiplication by A when all |A|,|c_i|≤p^{o(1)}. This is a genuine subexponential-height restriction; e.g. p→∞ arbitrarily slowly so long as h log p=o(n). For arbitrary moving t, (a)–(b) retain explicit logarithmic complexity costs. All constants are elementary and effective.

## 1. Normalization of arbitrary moving exponents

Discard zero coefficients and, if necessary, change all signs so A>0. Sort the exponents without requiring distinctness. Partition into consecutive clusters where adjacent exponent gaps are at most D_0; remove any cluster whose entire evaluated sum is zero. At least one remains since A U≠0. Let e_min be the smallest exponent of the top remaining cluster. Its evaluated sum is b^{e_min} times a nonzero signed integer, of absolute value at least b^{e_min}. Every exponent of lower clusters is <e_min−D_0 (if any lower clusters remain), so their total absolute value is at most tH b^{e_min−D_0} ≤b^{e_min}/2. By the reverse triangle inequality,
    A U≥b^{e_min}/2.
The largest exponent E of the top cluster is at most e_min+(t−1)D_0. Since log_b(2A)≤D_0, this yields E≤L+t D_0. Removing zero clusters did not alter the represented integer. As gcd(U,b)=1 (follows from gcd(b,c)=1 and U|N), b^{e_*} divides A, where e_* is the smallest exponent among the remaining terms. Divide the whole equality by that power; this leaves a nonzero integer A' with |A'|≤H, preserves coefficient bounds, and makes one exponent zero. All new exponents remain ≤E and nonnegative. We may retain t as the original bound (the number of terms can decrease). Thus without changing the claims assume one exponent is zero, maximum E≤L+tD_0, and A'U equals the sum.

Assume (a) fails. Then
    E≤L+tD_0≤n+1−R+tD_0≤n−R/2.
This gap ensures that the algebraic block polynomial built below has degree strictly less than the target binomial degree.

## 2. Simultaneous approximation and algebraic encoding

Apply Dirichlet pigeonholing to fractional parts of q K e_i/n for all exponent coordinates other than the one fixed at zero, partitioning their unit cube into Z subdivisions in each dimension. Compare q=0,…,Z^(t−1); if fewer terms remain, use the smaller dimension, which only improves the bound. Some 1≤q≤Z^(t−1) and integers j_i give, with m=Kq,
    |m e_i/n−j_i|≤1/Z.
For the omitted coordinate use j_i=0. Each j_i≥0 because e_i≥0 and 1/Z<1. Also
    j_i≤m−mR/(2n)+1/Z≤m−2+1/Z<m
since K≥4n/R. Put θ=b^(1/m), B=θ^n, Δ_i=m e_i−n j_i, and s_0=−min Δ_i≥0 (one Δ_i=0). Since |Δ_i|≤n/Z, we have 0≤s_0+Δ_i≤2n/Z.

In the ring of algebraic integers of K_1=Q(θ), define
    F(T)=T^m+c,
    f(T)=Σ_i c_i θ^(s_0+Δ_i) T^{j_i}.
Then F(B)=N and f(B)=θ^s_0 A'U≠0 are both divisible by U in that ring; f is nonzero and deg f<m. No primality assumption on U and no need m,n coprime.

## 3. Coprimality in the algebraic block field

For completeness use the general-base proof of the cited predecessor, which works unchanged with arbitrary signed integral coefficients. Let E be a splitting field of F over Q enlarged to contain μ_m, and δ=[E(θ):E]. The extension is cyclic Kummer, δ|m, θ^δ∈E; the powers θ^j, 0≤j<δ, are linearly independent over E. Set h=δ/gcd(n,δ), so δ|nh, h|m. For any root ζ of F define γ=ζ^h/θ^{nh}∈E, D=m/h. Then γ^D=−c/b^n. If d=[Q(γ):Q], the rational norm gives D|d v_ℓ(c/b^n) for all primes ℓ. By the hypothesis on valuation gcd, D|d, and the binomial gives d≤D. Hence d=D.

Collect A_j=Σ_{i:j_i=j} c_i b^{e_i}∈Z. Their sum A'U≠0, so not all vanish. The exact identity
    θ^(−s_0)f(ζ)
      =Σ_{j_0=0}^{h−1} ζ^{j_0} θ^(−nj_0)
         (Σ_{j≡j_0 mod h} A_j γ^((j−j_0)/h))
is obtained by grouping each term according to j mod h. The indices −n j_0 are distinct mod δ, so the displayed powers of θ are E-linearly independent. Each nonzero inner polynomial has degree <D because j<m=hD. Such a polynomial cannot vanish at γ, whose degree over Q is D. At least one inner polynomial is nonzero. Hence f(ζ)≠0 for every root ζ of F. This proves coprimality.

## 4. Integral resultant and norm contradiction

The resultant R_alg=Res(F,f) is a nonzero algebraic integer in K_1. Its integral Bézout identity evaluated at B gives R_alg∈U O_{K_1}, since F(B),f(B) are multiples of U. Therefore its nonzero integer norm has
    |Norm_{K_1/Q}(R_alg)|≥U^[K_1:Q].
Every conjugate of θ has modulus b^(1/m), and each complex root of F has modulus |c|^(1/m). The monic resultant root product, for every embedding σ of K_1, therefore yields
    |σ(R_alg)| = Π_{F(ζ)=0}|f^σ(ζ)|
               ≤ (C t H b^(2n/(mZ)))^m,
because j_i<m and 0≤s_0+Δ_i≤2n/Z. Multiply over all actual embeddings, take base-b logarithms and divide by [K_1:Q]. We obtain
    L≤2n/Z + m log_b(CtH) ≤ L/4 + K Z^(t−1)log_b(CtH).
This proves (b) and the theorem.

The proof is robust to small multiples, arbitrary moving coefficient values, and large input exponents canceled before normalization. The novel content relative to the general-base signed-weight result is exactly that moving-multiple generalization, including the explicit dependence on both actual factor and complement scales. It neither assumes nor proves that generic actual cofactors admit such low-term representations. The subexponential cofactor conclusion requires coefficient heights o(log p), a substantially stronger hypothesis than the earlier exponential-owner moving sparse theorem, because a slowly growing p permits the tautological expression m=(b^n+c)/p^h with coefficient height comparable to log p.

## 5. Homogeneous signed shifts on prime or rough exponent rows

The same moving-multiple theorem (a)–(b) holds for b≥2 not a proper power, c=±1 and prime n=r, with the harmless enlargement C=max(b,2,|c|) in (b). Indeed if K Z^(t−1)≥r, (b) already holds because log_b(CtH)≥1 and L≤r+1. Otherwise the constructed m≤K Z^(t−1)<r is coprime to r. In §3 the relevant norm relation is γ^D=∓b^(−r), D=m/h divides m. For d=[Q(γ):Q], the norm gives D|d r v_ell(b) for every prime ell|b. Since gcd_{ell|b}v_ell(b)=1 and gcd(D,r)=1, this implies D|d, hence d=D as needed. All other steps are unchanged; gcd(U,b)=1 automatically. No native rank or primitive-divisor assumption is introduced. In particular for b=2, an actual prime-square owner of 2^r±1 with r prime and log p=o(r) still has the subexponential sparse-cofactor obstruction with |A|,|c_i|≤p^{o(1)} and fixed t.

More generally for composite n the exact same proof of (a)–(b) is valid whenever the least prime factor of n exceeds K Z^(t−1), because all constructed m are then coprime to n. Without this roughness condition the norm may only force a smaller degree; no general composite homogeneous-row claim is made. For c=±1 the possible n=1 row is finite and irrelevant. This signed-one extension also applies to any fixed t moving over the indicated prime ranks, using the same explicit inequalities.

## 6. Digit-run companion: uniform square-root-n coefficient cost for non-tautological large cofactors

For every actual proper divisor U with V=N/U and gcd(b,V)=1 in the preceding setting, and any moving-multiple sparse representation A U=Σ_{i≤t}c_i b^{e_i}, assume V∤A (so the multiplier has not already canceled the actual complementary divisor). Changing signs if necessary take A>0. Set
    k=ceil(Ac/V),    Q_0=⌊A b^n/V⌋=AU−k.
Here |k|≤H|c|+1. Every coefficient c_i of absolute value ≤H can be expanded using O_b(1+log_b H) signed powers of b by its ordinary base-b expansion and repetition of each digit; similarly k uses O_{b,c}(1+log_b H) terms. Therefore Q_0 has a signed-power expression of weight w≪_{b,c}(t+1)(1+log_b H). There is no dependence on exponent spacing, and the signs of the original shift and coefficients are harmless.

The last n digits of Q_0 (padded with leading zeroes within that suffix) are exactly the first n fractional base-b digits of A/V, since ⌊b^n A/V⌋=b^n⌊A/V⌋+⌊b^n{A/V}⌋. The reduced fractional denominator is Q=V/gcd(A,V)>1, coprime to b. Long division has every remainder nonzero, between 1 and Q−1. A run of ℓ zero digits multiplies its initial positive remainder by b^ℓ and leaves it below Q; a run of ℓ maximal digits b−1 does the same to the positive deficit from Q. Thus every constant extreme-digit run has length at most ⌈log_b Q⌉.

For a padded digit word let I count intermediate digits 1,…,b−2 and T count adjacent differing pairs consisting of extreme digits 0,b−1. A signed power expression of nonnegative integer Q_0 with weight w gives I+T≤4w by the standard digit-run argument in the cited general-base signed-weight note: start from zero, add all positive terms then subtract all negative terms, keeping intermediate integers nonnegative (the final integer is nonnegative). A common padded width fits every step. Adding/subtracting one b-power flips one uniform maximal/zero run and changes a single endpoint digit, or changes just one digit when no carry/borrow occurs, so I grows by at most 1 and T by at most 3 (only the run boundaries and endpoint interfaces). Passing to the final n digits cannot increase I or T. The number of constant extreme-digit runs in that suffix is at most I+T+1, since each begins either at the start, following an intermediate digit, or after an extreme-to-extreme transition. Hence
    n≤ I+(I+T+1)⌈log_b Q⌉
      ≪_{b,c}(t+1)(1+log_b H)(1+log_b Q)
      ≪_{b,c}(t+1)(1+log_b H)(R+1).                   (5)
This is an unconditional digit bound for every moving-multiple representation with V∤A, even if binomial irreducibility fails.

Combine (5) with the resultant theorem (a)–(b) under its hypotheses, and fix t and any ε>0 with L≥ε n. Then Z=O_ε(1) and K≪_b n/R because 0<R≤n+1 and R≥log_b 2. In either (a) or (b) it follows that
    R ≪_{b,c,t,ε} 1+log_b H.
Together with (5), and since H≥2 and R is bounded below by log_b 2, this implies
    log H ≫_{b,c,t,ε} max(R, n/(R+1)) ≫_{b,c,t,ε} sqrt n.   (6)
For the last inequality, if R≥sqrt n the first term suffices; otherwise n/(R+1)≥n/(sqrt n+1). Thus every actual proper large divisor (log_b U≥εn) represented by a bounded-term moving signed-power sum after multiplication by A must either be tautological in the precise sense V|A (and necessarily H≥V), or incur coefficient/multiplier height at least exp(c_{b,c,t,ε} sqrt n). In particular for actual square cofactors U=N/p^h in the large-cofactor range, no representation with bounded t, H=exp(o(sqrt n)) and multiplier not divisible by p^h can occur, uniformly across ALL owner heights. This includes c=±1 and prime ranks in §5, or its stated rough-composite condition. It does not prohibit the tautological A=V, AU=N representation or claim all owner/cofactor profiles are compressible.
