# Uniform repeated-depth polynomial radix obstruction via polynomial-adic blocks

2 January 2027. AI-assisted partial arithmetic theorem. Using P-adic block coordinates directly gives exact coefficient growth 2H, independent of polynomial degree and repeated depth. It applies to actual arbitrary integer power divisors, not only prime owners. No arbitrary high-coindex rarity or fixed-shift squarefree-infinitude conclusion.

**Theorem.** Let b≥2 be an integer, c∈Z\{0}, n,a≥1, h≥2, x=b^a, and P(T)∈Z[T] be of any degree d≥1 with coefficient height H=max_i|[T^i]P|≥1. Suppose x>4H, M=P(x)>0, b^n+c≠0, and
    M^h | b^n+c.
Then necessarily
    a/2 − (floor(n/a)+1) log_b(2H) ≤ log_b(8(1+|c|)).       (1)
In particular
    a² ≤ 2n log_b(2H) + 2a log_b(16H(1+|c|)).
There is no dependence on d or h. For fixed b,c and H≤(2n)^B this implies a=O_{b,c,B}(sqrt(n log(2n))) uniformly in all polynomial degrees and depths h≥2. For fixed d and such H, the actual integer divisor satisfies log_b M=O_{b,c,B,d}(sqrt(n log(2n))). The statement is nontrivial only for compressed radix-block representations (x much larger than coefficient height); p or M with arbitrary large coefficients is not controlled.

For homogeneous signed dyadic rows n=2^s r at odd prime multiplier r and fixed binary color, this excludes every actual squareowner p=P(2^a), including multi-block coindex patterns p=1+r Q(2^a), outside the stated threshold; it requires neither native order nor prime rank in its proof. It also directly applies to composite square-root divisors of general fixed signed shifted dyadic values. For h=1 the squarefree-binomial step fails, so no ordinary contact exclusion is claimed by this theorem.

## 1. Integral polynomial-adic multiplication

Let λ=[T^d]P. Since x>4H and M>0, leading term dominates, so λ>0 and
    M≥(λ/2)x^d≥x^d/2.
Indeed the lower-term absolute value is at most H(x^d−1)/(x−1)<x^d/2, and a negative leading term could not give positive M.

Represent the polynomial λ^m T^m modulo P(T)^h using h blocks of degree <d:
    λ^m T^m ≡ Σ_{i=0}^{h−1}P(T)^i B_{m,i}(T) mod P(T)^h,
where each B_{m,i}∈Z[T], deg B_{m,i}<d, and
    max_i ||B_{m,i}||_∞ ≤ (2H)^m.                          (2)
This is integral, without dividing by λ or P. Start B_{0,0}=1 and all other initial blocks zero. Suppose the m-th blocks are constructed. Let t_i=[T^{d−1}]B_{m,i}, with t_{−1}=0. Multiply the represented polynomial by λT and use
    λT B_{m,i} = (λT B_{m,i}−t_i P)+t_i P.
The first term has degree <d, and the second spills to the next P-adic block. Thus define
    B_{m+1,i}=λT B_{m,i}−t_i P+t_{i−1};
the spill from last block is a multiple of P^h and is discarded. The degree bound is preserved. If every old coefficient was bounded by A, then each nonconstant coefficient of the new block is bounded by (λ+H)A≤2HA, while its constant coefficient is bounded by (H+1)A≤2HA. This proves (2) by induction, uniformly in d and h, including d=1. The cancellation of highest terms is exact, not a bound on a generic P^h companion matrix.

## 2. Complementary scaled binomial at the actual row

Write n=ja+u with j=floor(n/a), 0≤u<a. If u≤a/2 choose
    F(T)=b^u T^j+c,       m=j.
If u>a/2 choose
    F(T)=T^{j+1}+c b^{a-u},       m=j+1.
In the first case F(x)=b^n+c; in the second F(x)=b^{a-u}(b^n+c). Thus M^h divides F(x), hence also λ^m F(x), and F is nonzero. For m>0 it is squarefree as a polynomial over Q because it is a binomial with nonzero constant and derivative a nonzero monomial; if m=0 it is simply a nonzero constant.

By (2), the polynomial G=λ^m F has a representation modulo P^h
    G(T) ≡ Σ_{i=0}^{h−1} P(T)^i C_i(T) mod P(T)^h,
with integral polynomials C_i of degree <d and common coefficient bound
    ||C_i||_∞ ≤ A := (1+|c|) b^{a/2}(2H)^m.               (3)
Indeed the leading binomial term uses (2) with scalar at most b^{a/2}; its constant term is assigned to block 0 and has absolute value at most |c| b^{a/2}λ^m. If m=0, add the two constants in block 0; the same bound holds. At least one C_i must be nonzero, since otherwise P^h divides G over Q[T], impossible for nonconstant P and h≥2 given the squarefree/nonzero-constant alternatives for G.

## 3. Every small evaluated digit vanishes separately

Suppose, toward contradiction, A<x/8. Evaluation at x gives for each block
    |C_i(x)| ≤ A (1+x+...+x^{d−1})
             ≤ 2A x^{d−1} < x^d/4 ≤ M/2
(since x≥2 and M≥x^d/2).
The actual divisibility M^h|G(x) now gives
    Σ_{i=0}^{h−1} M^i C_i(x) ≡0 mod M^h.
Reduction modulo M forces C_0(x)=0 because it is an integer of absolute value <M/2 divisible by M. Divide the resulting sum by M, reducing modulo M again, and iterate. Thus every C_i(x)=0. Since x is an integer and every coefficient of C_i has absolute value <x, this forces C_i=0 as a polynomial: reduce the evaluation modulo x to force the constant coefficient zero, divide the remaining evaluation by x, repeat. This contradicts the nonzero-block conclusion of §2.

Therefore A≥x/8, and (3) implies
    b^{a/2} ≤8(1+|c|)(2H)^m.
Use m≤floor(n/a)+1 and take base-b logs to prove (1). Multiply by 2a and use a floor(n/a)≤n to obtain the displayed quadratic inequality. Solving its positive-root inequality yields the stated a and fixed-degree M height bounds.

The proof used only actual integer divisibility and the squarefree binomial as a rational polynomial. In particular it works even if M is composite, and imposes no primality, coindex factorization, seed, or distribution hypothesis. The polynomial-adic block formulation is what makes the result uniform in both d and h rather than bounding the height of P^h by a degree-dependent expansion. It complements the sharper linear prime-power-coindex depth constants from the earlier single-monomial proof; for arbitrary multiblock representations the present criterion has no degree/depth loss.

The missing native sector consists of actual primes with no such compressed radix representation; nothing here forces high coindices into this structured class.


---

# Constant-unit and monic radix patterns: sharpened polynomial-adic squareowner threshold

2 January 2027. AI-assisted refinement of the degree/depth-uniform polynomial-adic block marker. The new feature is inverse polynomial-adic multiplication when the radix value is a unit at its underlying base. It improves the leading threshold constant from two to one in the common case of a unit constant coefficient, even with arbitrary leading coefficient. No generic high-index owner exclusion.

Use the preceding theorem's notation: b≥2, c≠0 signed integer, n,a≥1, h≥2, x=b^a>4H, P∈Z[T] degree d≥1, height H≥1, M=P(x)>0, M^h|b^n+c≠0. Leading coefficient λ>0 and M≥x^d/2. Put j=floor(n/a), u=n−ja, 0≤u<a. Assume gcd(b,c)=1 (so x is invertible modulo M^h) for the inverse statement.

Let ν=P(0)≠0 and define
    K_+ = λ+H,
    K_- = |ν|^h + H Σ_{k=0}^{h−1}|ν|^k.
Set C_c=log_b(32(1+|c|)). Then necessarily
    a ≤ max( (j+1) log_b K_+, j log_b K_-,
             hj log_b|ν|+(j+1)log_b λ ) + 2 C_c.           (1)
In particular if ν=±1,
    a ≤ (j+1) log_b(max(K_+,1+hH)) + 2C_c,
    a² ≤ n log_b(max(2H,1+hH))+
                          a (log_b(max(2H,1+hH))+2C_c).    (2)
This bounds arbitrary-degree actual square-divisor radix representations with a unit constant term. For fixed h and large H the main term is n log_b H with coefficient one (rather than 2). For example a genuine native W owner p=1+r Q(b^a) with Q(0)=0, fixed signed homogeneous color, true depth≥2, and coefficients bounded by H, meets this stronger threshold at h=2.

Even without gcd(b,c)=1 or ν≠0, the two-forward-marker argument gives the independent bound
    a ≤ (j+1) log_b(λ K_+) + 2 C_c.                        (3)
Hence for monic P this has the same leading coefficient one and NO dependence on h, even when the constant term is not a unit. The theorem is about actual repetitions of a compressed radix polynomial value, not arbitrary high-index owner primes.

## 1. Forward and inverse P-adic block multiplication

The preceding forward lemma writes λ^m T^m modulo P^h as Σ_{i<h}P^i B_i(T), deg B_i<d, with coefficient norms ≤K_+^m (sharpening 2H to λ+H). Indeed multiply by λT, let t_i=[T^{d−1}]B_i, and update each block to λT B_i−t_iP+t_{i−1}; constant coefficient bound H+1≤H+λ, other coefficients ≤H+λ.

For inverse multiplication let W(T)=(P(T)−ν)/T, degree d−1. In Z[T,T^{-1}] modulo P^h the exact telescoping identity is
    ν^h T^{-1} ≡ −W(T) Σ_{k=0}^{h−1} ν^{h−1-k} P(T)^k.
Indeed T W=P−ν, and (P−ν)Σ ν^{h−1-k}P^k=P^h−ν^h. Thus for each m≥0,
    ν^{hm} T^{-m} ≡ Σ_{i=0}^{h−1} P^i D_{m,i}(T) mod P^h
in the Laurent polynomial ring, with integral D_{m,i} of degree <d and maximum coefficient norm ≤K_-^m. To see it, start D_{0,0}=1, the rest zero. If old blocks are t_i+T E_i with t_i their constant terms, multiplying by ν^h T^{-1} gives the new block
    ν^h E_i − W(T) Σ_{j=0}^i ν^{h−1-(i−j)} t_j.
Its degree <d and coefficient bound ≤K_- times the old maximum. This proves the claimed estimate, including negative ν.

All the polynomial-adic congruences may be evaluated modulo M^h, including Laurent ones because gcd(x,M)=1 under the stated gcd(b,c)=1 premise. No inversion of λ or ν modulo M^h is ever required.

## 2. Inverse-left and forward-right complementary markers

Suppose contrary to (1) that
    a > max( (j+1)log_b K_+, j log_b K_-,
             hj log_b|ν|+(j+1)log_b λ ) + 2 C_c.
If u≤a−hj log_b|ν|−C_c, use the Laurent marker
    ν^{hj}(b^u + c T^{−j}),
obtained from b^u x^j+c at x by multiplying with unit x^{−j} and integer ν^{hj}. It evaluates to 0 modulo M^h. Its P-adic blocks have max coefficient norm at most
    |ν|^{hj} b^u + |c| K_-^j
        ≤ (1+|c|) b^{a−C_c} = x/32.
If instead u>a−hj log_b|ν|−C_c, use the ordinary marker
    λ^{j+1}(T^{j+1}+c b^{a-u}),
whose actual evaluation also vanishes mod M^h (original value multiplied by b^{a-u}λ^{j+1}). By the overlapping inequality assumed for a, u>(j+1)log_b λ+C_c, so its P-adic block coefficients are bounded by
    K_+^{j+1}+|c| λ^{j+1} b^{a-u}
        ≤(1+|c|) b^{a−C_c} = x/32.
The two cases exhaust all u, including j=0.

In either marker at least one block polynomial is nonzero. For the ordinary binomial this follows because a squarefree nonzero binomial (or nonzero constant) cannot be divisible by P^h over Q[T] for h≥2. For the Laurent marker, multiply by T^j: since P(0)≠0, gcd(P,T)=1 over Q[T], so divisibility by P^h in Q[T,T^{-1}] would imply divisibility of the squarefree/nonzero-constant polynomial b^u T^j+c by P^h in Q[T], impossible. If j=0, the Laurent marker is a nonzero constant because b^n+c≠0.

But every evaluated block has absolute value <2(x/32)x^{d−1}≤M/2. The vanishing actual sum modulo M^h, with blocks times M^i, forces sequential block evaluations zero by reduction modulo M and division. Their integer coefficients <x then imply each block polynomial identically zero by reduction modulo x and division. Contradiction. This proves (1). Substituting ν=±1 gives K_-=1+hH and the final maximum is at most (j+1)log_b(max(K_+,K_-)); multiplication by a gives (2).

## 3. Monic or small-leading alternative without inverse

The same argument using ONLY forward blocks gives (3) even if ν=0 or gcd(b,c)≠1. Suppose a>(j+1)log_b(λ K_+)+2C_c. If u≤a−j log_b K_+−C_c, use λ^j(b^u T^j+c), with max block bound
    b^u K_+^j+|c|λ^j ≤ x/32.
Otherwise u>a−j log_b K_+−C_c>(j+1)log_b λ+C_c. Use λ^{j+1}(T^{j+1}+c b^{a-u}) with max block bound
    K_+^{j+1}+|c|λ^{j+1} b^{a-u}≤x/32.
Both binomials are nonzero, squarefree when nonconstant, and evaluate to multiples of M^h; the exact digit descent of §2 again contradicts nonzero blocks. This proves (3). For λ=1, K_+=H+1 and (3) is a universal monic bound, independent of degree and h.

In conclusion the special true high coindex structure p=P(b^a) with constant unit or monic P admits a sharpened exact block threshold. No property of arbitrary HIGH roots forces either radix structure, and the principal isolated-owner obstruction remains open.
