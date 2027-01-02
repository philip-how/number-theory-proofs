# Actual repeated-owner small-residual exclusion at the sharp base-adic floor

2 January 2027. Extends the [universal ±1 base-floor theorem](shifted-power-maximal-base-residue-floor.md) to arbitrary moving signed residuals of small magnitude, with the same floor 2h+1 and an explicit exponent for the residual size. This is an elementary restriction on actual prime owners at both signs of any fixed shifted-power sequence (no native rank condition).

**Theorem.** Fix integers b≥2, signed c≠0 and integer h≥2. Put C=|c|, μ=h²+3h. There exists an effective constant κ=κ_(b,c,h)>0 such that every actual prime p with p^h|b^n+c≠0, every integer a>n/(2h+1), and every nonzero signed integer β≠p with p≡β mod b^a satisfy
    |β| > κ (b^a)^(1/μ).                                      (1)
In particular at depth two, if a>n/5, no actual owner has a nontrivial residue β of magnitude ≤κ b^(a/10). The β=p exclusion only avoids the tautological residue of a number modulo a larger radix. Equivalently for actual p at least the radix, its centered residue modulo b^a, when nonzero, cannot be that small; a zero residue is impossible once the radix is greater than 1 and smaller than p.

Fixing β gives back the sharp eventual floor v_b(p−β)≤floor(n/(2h+1)) for all fixed nonzero residuals, not merely ±1. The result covers arbitrary coindex magnitude or prime support. It does not say arbitrary owners have such small residuals.

**More explicit sufficient threshold.** In the proof one may take a sufficiently large effective K depending only on b,c,h, and obtain a contradiction whenever
    log_2 x > μ log_2 D + K,
where x=b^a, D=|β|≥1. For example a generous choice is K=1000(h+1)²(1+log_2 b+log_2 C+log_2 b·log_2 C). One can enlarge K harmlessly to replace any strict margin. Thus κ may be taken as 2^(-(K+1)/μ). All estimates below display the D exponent; the fixed K absorbs constants independent of D and n.

## 1. Exact setup and useful coefficient bounds

We may replace a by the maximal integer with b^a | p−β: this only increases x, preserves a>n/(2h+1), and strengthens the hypothesized small-residual threshold D≤κ x^(1/μ). Take p=A x+β. Since x>2D and p>0, p≠β forces A≥1; thus p≥x−D>x/2>D. Consequently gcd(A,β)=gcd(b,β)=1: any common prime would divide p and have size ≤D<p. Maximality also means b does not divide A.

Write n=ja+u, 0≤u<a, H=b^u≤x/2, g=a−u≥1. Then j≤2h. The actual nonzero row b^n+c must be positive since p^h>C. Also j≥h: if n<ha, then b^n+c≤x^h/2+C, while p^h≥(x−D)^h≥3x^h/4 since hD/x is tiny under our threshold. This contradicts actual divisibility.

For m=j or j+1 define
    U_m(p)=Σ_{i=0}^{h−1} binom(m,i)p^i(−β)^(m−i).
From A x=p−β the two exact binomial markers are
    R_1=c A^j+H U_j(p) ≡0 mod p^h,
    R_2=c b^g A^(j+1)+U_(j+1)(p) ≡0 mod p^h.              (2)
At p=β, truncated Pascal gives U_m(β)=±β^m binom(m−1,h−1), nonzero. Since p≥D, each summand is bounded using D^(m−i)p^i≤D^(m−h+1)p^(h−1), so
    |U_m(p)|≤2^m D^(m−h+1)p^(h−1).
The leading term has magnitude ≥D^(m−h+1)p^(h−1), and the rest totals ≤2^m(D/p) D^(m−h+1)p^(h−1). Under our x threshold the latter ratio <1/2 (m≤2h+1, log_2 x>(2h+3)+log_2 D+constant). Thus
    |U_m(p)|≥p^(h−1)/2.                                    (3)
These coefficient bounds apply for arbitrary signed β.

## 2. Small odd or even A: complementary marker

Let T=2^(2h+1) D^(h+1). Suppose A<T. If R_2=0, reduction modulo A gives A | β^(j+1) binom(j,h−1), hence A | binom(j,h−1), because gcd(A,β)=1. Reduction modulo b^g similarly gives b^g | binom(j,h−1), since p≡β mod b^g and gcd(b,β)=1. Therefore A,b^g≤2^j≤4^h. Equality R_2=0 would require
    |U_(j+1)(p)|=C b^g A^(j+1)≤C 2^(4h²+4h).
But (3) gives |U_(j+1)(p)|≥p^(h−1)/2>(x/2)^(h−1)/2, contradicting log_2 x>(log_2 C+4h²+5h)/(h−1), covered by K. Thus R_2≠0, with |R_2|≥p^h. Its secondary term divided by p^h is ≤2^(2h+1) D^(h+2)/p≤2^(2h+2) D^(h+2)/x<1/2. Hence C b^g A^(j+1)≥p^h/2>(Ax/2)^h/2, and
    (j+1−h)log_2 A > (h−1)log_2 x−h−1−log_2 C.
But A<T gives left side <(h+1)[2h+1+(h+1)log_2 D]. This is impossible from our threshold because
    (h+1)^2/(h−1) ≤ h²+3h = μ
for every h≥2. All remaining fixed terms fit K. This excludes A<T.

## 3. Large A: nonvanishing by a deficient base prime

Suppose A≥T. If R_1=0, choose a prime λ|b with t=v_λ(A)<e=v_λ(b) by maximality. Since p−β=A b^a has valuation t+ea, U_j(p)≡U_j(β) mod λ^(t+ea). The latter has valuation v_λ(binomial(j−1,h−1))≤2h because β is a λ-unit; a>2h follows from the threshold. Thus the equality R_1=0 gives
    e u=v_λ(c)+jt−v_λ(binomial) ≤ log_2 C+2h(e−1),
hence H=b^u≤b^(2h+log_2 C).
Reducing the same equality modulo A yields A|H β^j binom(j−1,h−1), so A|H binom by gcd(A,β)=1. Therefore
    log_2 A≤L=(2h+log_2 C)log_2 b+2h.
But C A^j=H |U_j(p)|≥p^(h−1)/2 by (3). Since p>Ax/2, this forces
    (h−1)log_2 x < (h+1)L +log_2 C+h,
contrary to log_2 x>3L+log_2 C+2 (part of the fixed K margin). Thus R_1≠0.

Its secondary term divided by p^h is at most H 2^(2h) D^(h+1)/p ≤2^(2h)D^(h+1)/A ≤1/2. Hence
    C A^j≥p^h/2,      A^(j−h)≥(x−D/A)^h/(2C)≥x^h/(4C),
by Bernoulli hD/(Ax)<1/2. If j≤2h−1, p^h≤x^j(x/2)+C<x^(2h), so p<x² and A≤x (since D<x). Then A^(j−h)≤x^(h−1), contradiction as x>4C. Therefore j=2h, and the sharper pre-Bernoulli inequality yields
    p^h≥(x−D/A)^(2h)/(2C)≥x^(2h)/(4C).

## 4. Exact companion equation at the remaining floor

Set the actual positive integer W=(b^n+c)/p^h. We have W≤4C(H+C/x^(2h))≤2Cx+1. Modulo x, β^h W≡c because p≡β and gcd(β,b)=1. Thus
    β^h W=c+kx,     k∈Z,    |k|≤3 C D^h,
where the bound follows from |β^h W|≤D^h(2Cx+1), x>D^h+C. The sign of β^h, and hence of k, is not restricted.

If k=0, reduce the exact equality β^h W p^h=β^h(b^n+c) mod x² to get x|c h β^(h−1) A, hence x|ch A since β coprime to b. At a deficient λ with v_λ(A)<v_λ(b), this implies a≤1+log_2(Ch), contradictory to our fixed K margin. Thus k≠0.

Then |β^h W|=|c+kx|≥x−C≥x/2, so W≥x/(2D^h). Using the exact product,
    p^h≤2D^h(x^(2h)H+C)/x≤D^h x^(2h)+2D^h C/x<D^h x^(2h)+1 .
By integrality p^h≤D^h x^(2h), hence p≤D x² and A≤D x (as x>D). Also the lower bound on p^h gives
    H x^(2h)+c=W p^h ≥x^(2h+1)/(8C D^h),
so H≥x/(16C D^h) and b^g=x/H≤16C D^h.

Reducing (c+kx)(Ax+β)^h=β^h(H x^(2h)+c) modulo x², the coefficient after the constant cβ^h forces
    x | β^(h−1)(ch A+kβ).
Since β is a unit mod x, write ch A+kβ=m x. We have |m|≤Ch D+|k|D/x≤Ch D+1≤2Ch D, since x>3C D^(h+1) under μ≥h+1 and K margin.

Substitute A=(m x−kβ)/(ch) and H=x/b^g into the exact product. This yields P(x)=0 for the integer polynomial
    P(X)=b^g(c+kX)(mX²−kβX+βch)^h
            −β^h(ch)^h X^(2h+1)−b^g β^h c(ch)^h.
It is nonzero: if an identity held, the nonconstant factor mX²−kβX+βch (nonconstant since kβ≠0) raised to h≥2 would force a repeated root of X^(2h+1)+b^g c, which is squarefree (c≠0). This remains true when m=0.

Its coefficient norm satisfies
    ||P||_1
      ≤b^g(C+|k|)(|m|+|k|D+DCh)^h
          +D^h(Ch)^h(1+b^g C)
      ≤64 C² D^(2h) (6Ch D^(h+1))^h
          +17 C² D^(2h)(Ch)^h
      ≤81 C² (6Ch)^h D^(h²+3h).
Indeed b^g≤16C D^h, |k|≤3C D^h, |m|≤2Ch D. The fixed K margin ensures every earlier inequality, including x>3 C D^(h+1), x>2C D^h, hD/x<1/4, and the leading coefficient estimates, as μ=h²+3h dominates the stated powers of D.

Cauchy's elementary root bound for nonzero integral polynomial with leading coefficient modulus ≥1 yields
    x≤1+81 C² (6Ch)^h D^μ,
so log_2 x≤μ log_2 D+h log_2(6Ch)+2log_2 C+8, contradicting the assumed threshold. This proves (1).

**Scope.** This gives a genuine growth restriction on the least nontrivial residue of actual high-adic-coordinate repeated owners, with exponent 1/10 at depth two, not just exclusion of finitely many residual values. But actual native owners may have no such small-residual profile at all. Nothing here bounds all unknown Wieferich owners or proves either fixed-shift squarefree-infinitude claim.


## 5. Collective divisor extension

The extension uses the same fixed b,c,h and μ=h²+3h. The proof of that result depends on primality only to obtain gcd(A,β)=gcd(b,β)=1 from p>D. Once these gcds hold, all remaining congruences, divisibility size bounds, zero exclusions and polynomial contradiction apply to an arbitrary positive integral owner d with d^h|b^n+c.

Consequently let d be any positive integer coprime to b, d^h|b^n+c≠0, and let nonzero β≠d satisfy d≡β mod x=b^a with a>n/(2h+1). Then
    |β|/gcd(d,β) > κ x^(1/μ).
Indeed put g=gcd(d,β), d'=d/g, β'=β/g. Since gcd(g,b)=1, x|(d'−β'), and d'^h|b^n+c. Also gcd(d',β')=1, gcd(d',b)=1. In the hypothesized small-residual sector, x>2|β'| forces d'=A'x+β' with A'≥1 and d'>x/2; gcd(A',β')=gcd(β',b)=1 as required. Every step of the preceding theorem applies to d' (including the small A'=1 case, which uses complementary-marker nonvanishing rather than LTE), giving the displayed inequality. If β' were not small relative x, the claimed inequality is already immediate with the same sufficiently small κ. Maximality of a may be restored for d'−β' just as before.

In particular for b=2 and c odd, every actual d whose h-th power divides 2^n+c satisfies this result, allowing arbitrary collective products of true square or higher-power owner primes, not only singleton primes. No support-size or height restriction on d is imposed beyond the stated nontrivial residual.

For arbitrary fixed b,c and sufficiently large n, the b-supported part d_b of d is uniformly bounded: at every λ|b, v_λ(b^n+c)=v_λ(c) once n v_λ(b)>v_λ(c), hence h v_λ(d)≤v_λ(c). Set t=max_{λ|b} ceil(v_λ(d_b)/v_λ(b)), also bounded uniformly. Suppose a>n/(2h+1)+t, enlarged if needed by a fixed constant so a v_λ(b)>v_λ(d_b) for all λ|b. Since d≡β mod b^a, the integer β has the same b-supported valuations as d, so d_b|β. Divide both by d_b, preserving the congruence modulo b^(a−t), and normalize their common gcd as above. Thus
    |β|/gcd(d,β) > κ b^((a−t)/μ).
This gives the same exponential residual exponent with at most a fixed base-adic floor shift for arbitrary c. It still says nothing about arbitrary collective square divisors with no small-residual profile, and no fixed-shift squarefree-infinitude follows.
