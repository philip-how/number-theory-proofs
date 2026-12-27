# Polynomial-height residual-index exclusions by aggregating signed prime-sieve coefficients

*AI-assisted proof note. This concerns actual new prime divisors of a fixed affine-exponential sequence on anchored prime-offset rows. The result is unconditional; it does not eliminate arbitrary larger residual indices, ordinary high singleton primes or all fixed-shift square owners.*

## 1. Statement and notation

Keep the hypotheses, parameters, and low survivor count of the [largest tame-rank corridor](dyadic-anchor-largest-tame-rank-corridor.md) and [signed CRT prime-offset sieve](dyadic-anchor-all-zero-weighted-crt-sieve.md). One may also impose the primary version of the [nearly linear global target-rank corridor](dyadic-anchor-near-linear-target-rank-corridor.md). Write x=log X,z=log x,Z=ζx,Y=κx²z², L≤X^ε, N=floor((X−n0)/L), R a small fixed positive constant times x/z, P=exp(Rz)<N/2, and D_surv=∏(1−w_q)≥exp(−R/1000). Low residue coordinates are disjoint prime-power moduli q or q²; their union weights w_q have maximum≤1/4 and sum λ=O(x/z), with the inherited deterministic choice R≥2000λ and 2exp(100Rz)≤N^{1/1000} also imposed when the newer low constraints are used. The low prime log-weight is (1+o(1))D_surv N/2, before the earlier high removals of weight o(D_surv N). We retain the complete prime-height freeze: for every q|L, q^{v_q(L)+1}>Y. All previously retained square-avoidance conclusions continue to hold on any further subset of survivors.

For an actual new prime divisor p outside fixed exceptions of the fixed affine sequence F(n)=A a^n+B on a retained prime offset r, n=n0+Lr, put

    D=ord_p(a^L),   k=(p−1)/D.

We call D fully rough if all its prime factors exceed Z. All q≤Z divide L. A new divisor with D≤P must have D>1 and one reduced contact class r mod D: if D=1 the target would equal 1 modp, an anchor divisor, and if D≤P<N/2<r, then r is a unit mod D.

**Theorem A.** Let K=o(x z²) be any positive integer-valued cap. One can exclude every actual new divisor with D≤P, k≤K, and gcd(D,L)>1 from the surviving rows at additional cost o(D_surv N). In particular any remaining such rank is fully Z-rough. No assumption on its prime factor count is needed.

**Theorem B.** For a single designated fixed affine sequence, let k be a fixed even positive integer and set

    S(k)=∏_{ell|k, ell>2 prime} (ell−1)/(ell−2),
    C_tw=∏_{ell>2 prime}(1−1/(ell−1)²),
    µ_k=2 exp(−EulerGamma) C_tw S(k).

If µ_k<1, then on a positive fixed fraction of the preceding survivors there is no actual new divisor of this sequence with D≤P and this residual index. The same is automatically true of odd residual indices within the range of Theorem A, since fully rough D is odd and kD+1 would be even >2. In particular no new divisor with D≤P has k≤2. This last conclusion excludes all actual small-residual-index primes p≤P (and for k=2, all p≤2P+1 with that exact index), a polynomial height in X with a fixed positive exponent, without any external roughness or rank-complexity condition.

More generally take a fixed finite menu of (sequence,k) pairs; one can impose the exclusions together when the sum of their µ_k is <1. Section 5 gives a finite quadratic-residue refinement to these constants, allowing for instance the simultaneous full exclusion of k≤4 for a fixed normalized target whose rational squareclass has an odd prime factor ≥5. The ordinary and nonordinary prime cases are treated together as actual prime contacts, not just as square contacts.

## 2. A full-stride-coordinate exclusion at polynomial height (Theorem A)

For M≤P, we use the exact-overlap version of the antecedent conditional upper bound. Removing all low coordinates whose underlying prime divides M gives

    C D_surv N g(M)/φ(M)+O(N exp(−35Rz)),               (2.1)
    g(M)=∏_{q|M, q low}(1−w_q)^{-1}.

The proof of (5.1)–(5.2) in the signed CRT note gives (2.1) before weakening g(M) to a power of M. This bounds the prime log-weight in one reduced residue class modulo M and in the low survivor set. We prove a summable upper bound for all candidate contacts with gcd(D,L)>1 in Theorem A.

Expand the nonnegative multiplicative factor

    g(D) D/φ(D)=∑_{h|D} a(h),

where a is supported on squarefree integers and

    a(q)= q/[(q−1)(1−w_q)] −1

for selected q, with w_q=0 elsewhere. Uniformly 0≤a(q)≤O(1/q+w_q)≤O(1). In the original low sieve q>Z, ∑ w_q/q≤λ/Z=O(1/z). If the primary newer target-rank cutoff is also imposed, its extra q≥sqrt(x) have bounded weights and sum of reciprocals over sqrt(x)<q≤x^20=O(1); its extra q<sqrt(x) have w_q≤η log q/z, giving ∑ w_q/q≪z^{-1}∑_{q≤x}log q/q=O(1). In either case

    ∏_q(1+a(q)/φ(q)) = O(1)                            (2.2)

uniformly in X; the terms from q not selected have convergent sum O(∑1/q²).

If q|L and q|D, then ord_p(a) contains q^{v_q(L)+1}, so p−1 is divisible by Q_q=q^{v_q(L)+1}>Y. For any fixed k≤K overcount the candidate primes p by all p≤KP+1 with kD=p−1 and Q_q|p−1. On such primes, expand a(h), so h|D imposes p≡1 modkh. Setting m=lcm(Q_q,kh), partial summation of Brun–Titchmarsh gives

    ∑_{p≤KP+1, p≡1 modm} 1/(p−1)
       ≪ (1+loglog(3KP+3))/φ(m) ≪ z/φ(m).            (2.3)

For this uniform estimate the possible first integer p=m+1 costs at most 1/m, and above p=m t+1, t≥2, Brun–Titchmarsh bounds the count by O(m t/[φ(m)log t]); integrate its reciprocal weight. If m>KP the sum is empty. The last inequality uses K=o(x z²), log P=O(x).

The rank weight contribution per (q,k) is therefore

    ∑ g(D)/φ(D)
       ≤ ∑_h a(h) k ∑_{p≡1 mod lcm(Q_q,kh)} 1/(p−1)
       ≪ z (k/φ(k)) q^{v_q(k)}/Q_q.

Here is the precise last estimate: m/φ(m)≤(Q_q/φ(Q_q))(k/φ(k))(h/φ(h)), and k/m=gcd(Q_q,kh)/(Q_q h)≤q^{v_q(k)} q^{v_q(h)}/(Q_q h). The factor Q_q/φ(Q_q)≤2. Summing a(h) q^{v_q(h)}/φ(h) over squarefree h gives a product bounded by (2.2) except the q factor becomes 1+q a(q)/(q−1)=O(1), so the same uniform bound holds.

For each q,

    ∑_{k≤K} (k/φ(k)) q^{v_q(k)}
       ≪ K(1+log K/log q).

Decompose k=q^j u, q∤u, and use the elementary mean ∑_{u≤V}u/φ(u)≪V (expand over squarefree divisors with coefficient 1/φ) and q/(q−1)≤2. Each j then contributes O(K), and there are at most 1+log K/log q values of j.

Since log L≤εx, there are O(x/z) prime factors of L and their reciprocal logarithms sum to O(x/z²). Indeed split at sqrt(x): the small side costs at most sqrt(x) terms for either bound, and the large side each costs at least z/2 in log L. Thus the total union main weight divided by D_surv N is at most

    ≪ z K ∑_{q|L} [1+log K/log q]/Q_q
    ≪ z K (x/z)(1+log K/z)/Y
    ≪ K x/Y = O(K/(x z²)) = o(1).                   (2.4)

All constants are uniform in K in this range; log K=O(z). For the conditional errors, apply (2.1) once per candidate prime/sequence, not once per expansion term. There are at most KP+1 candidate primes per fixed sequence, and KP exp(−35Rz)=o(D_surv). This proves Theorem A simultaneously for any fixed finite menu, since the number of families is fixed. No probabilistic independence of the ranks or actual residues is used.

## 3. Exact mass of fully rough ranks at fixed residual index

For fixed even k, use the hybrid sieve (8.1)–(8.2) of the [selective multirank corridor](dyadic-anchor-selective-multirank-high-divisor-corridor.md). In particular, uniformly in an arbitrary even slope m and W≤P, it gives

    ∑_{1<d≤W, d fully Z-rough, md+1 prime}1/d
       ≪ S(m) [1/z + loglog(3W)/z] ≪ S(m).            (3.1)

The bound includes the entire range of rank factor counts, and the d=1 term, if relevant, costs at most 1 separately.

For fixed k we can replace this constant upper bound with a sharp harmonic mass asymptotic. Let

    A_k(t)=#{1≤d≤t: d fully Z-rough, kd+1 prime}.

For t≥t0=exp(z²), the primality plus small-factor condition gives

    A_k(t)=(1+o(1)) (k/φ(k)) t/log t * V_k(Z),        (3.2)
    V_k(Z)=∏_{ell≤Z, ell|k}(1−1/ell)
           ∏_{ell≤Z, ell∤k}(1−1/(ell−1)),

uniformly t0≤t≤P. We detail a short Bombieri–Vinogradov plus Bonferroni proof to make this moving rough threshold precise. For p=kd+1 prime, d divisible by a squarefree j product of primes ≤Z is exactly p≡1 modkj. Relative to all primes p≤kt+1 in the 1 modk class, the main divisor density is φ(k)/φ(kj), multiplicative in j with local density 1/ell for ell|k and 1/(ell−1) otherwise. The sum of these prime densities is O_k(loglog Z)=O(log z), and for even k their product of complements is V_k(Z)∼constant/log Z. Truncate signed inclusion-exclusion at even and odd consecutive lengths s,s−1 with s a sufficiently large even constant multiple of log z. The elementary symmetric sum remainder in the main product is ≤λ_0^s/s! = o(1/z) for λ_0=O(log z), by choosing that constant large. All moduli kj are ≤k Z^s=exp(O(z log z))≤t^{1/3} for all t≥t0. They are distinct as j varies, and coefficients are ±1. The [Bombieri–Vinogradov theorem](https://wiki.epfl.ch/tan-tnt/documents/TNT%202014-2015/Maynard_Chap_3.pdf) thus bounds the total error by O_{k,A}(t/log^A t) for any fixed A; this is o(t/(log t log Z)). The prime count Li(kt+1) has its usual uniform asymptotic. Bonferroni brackets the true count and proves (3.2). This argument requires no independence assumption for divisibility of D beyond the prime-distribution theorem.

Mertens' product gives

    (k/φ(k)) V_k(Z)=(1+o(1)) µ_k/log Z.

To verify the constant, divide the local terms by 1−1/ell. For ell∤k odd the ratio is 1−1/(ell−1)². For ell|k, including ell=2, the ratio is 1. Multiplication by k/φ(k) gives the factor 2 and (ell−1)/(ell−2) at each odd ell|k in the displayed µ_k.

The contribution of d≤t0 to the reciprocal sum is o(1) by (3.1), since loglog t0=2log z=o(z) (and d=1 is excluded). Partial summation of (3.2) from t0 to P yields

    ∑_{1<d≤P, d fully Z-rough, kd+1 prime}1/d
       = µ_k * (loglog P−loglog t0)/log Z +o(1)
       = µ_k+o(1),                                   (3.3)

because loglog P=z+O(1) and log Z=z+O(1). The boundary terms are negligible. This upper overcount includes all potentially soluble contacts without requiring their rank actually equals d.

For fully rough D≤P, we also have D/φ(D)=1+o(1) uniformly, since ω(D)≤log P/log Z=O(x/z) and ∑_{q|D}1/q≤ω(D)/Z=O(1/z). In the exact overlap g(D), only low q>Z can matter. Write g(D)=∑_{h|D} g_1(h) on rough D, with squarefree multiplicative g_1(q)=w_q/(1−w_q) on these low q and zero elsewhere. Then ∑_{h>1}g_1(h)/h=O(1/z) since ∑_{q>Z}g_1(q)/q=O(λ/Z)=O(1/z). In fact S(h)≤2 uniformly on the considered rough h≤P, by the same reciprocal-prime estimate. The h>1 contribution to ∑g(D)/D over the candidate ranks in (3.3), after writing D=hd, is O_k(1/z): for d>1 apply (3.1) with slope kh and S(kh)≤S(k)S(h), and for d=1 the inner term costs at most 1. Thus

    ∑_{D rough, 1<D≤P, kD+1 prime} g(D)/φ(D)
       = µ_k+o(1).                                   (3.4)

A further uniform estimate is crucial. For any prime q>Z,

    ∑_{D in (3.4), q|D} g(D)/φ(D) ≪_k 1/q.          (3.5)

Write D=qe, then g(D)≤g(q)g(e) with g(q)≤4/3. Use D/φ(D)=1+o(1), so the left side is at most O(1/q) times the corresponding hybrid sum of g(e)/e with slope kq. Expand g(e) by h as before, include e=1 if needed, and use S(kqh)≤S(k)S(q)S(h)≪_k1 for rough h≤P; this proves (3.5). All these bounds remain valid over subsets of candidate D.

## 4. Aggregate primitive-character coefficients, not their per-modulus absolute upper bounds

For each actual candidate prime p=kD+1 with D fully rough and D≤P, any tame contact has at most one reduced class modulo D. Fix that class if it exists. Drop low primes dividing D to give an upper bound on the number of actual contacts inside the low survivor set. Apply exactly the even Bonferroni and primitive-character expansion of the signed CRT theorem for each external modulus M=D, but then sum their signed expressions before estimating zeros.

For each D the full principal coefficient is D_surv g(D)/φ(D). The full coefficient of a primitive character χ of conductor f is zero unless f=f_M f_l with f_M|D and the remaining f_l supported on low coordinate primes not dividing D, with allowed prime-power exponents. Otherwise its absolute value is bounded by

    [D_surv g(D)/φ(D)] ∏_{q|f_l} w_q/(1−w_q).        (4.1)

This is exactly the factorization of (5.1) in the antecedent; the external reduced class contributes just a character phase of modulus one. The uniform truncation coefficient error is e^{−5R}/φ(D). Since ∑1/φ(D)=O_k(1) over these candidates by (3.3), its total weighted explicit-formula error is O_k(N e^{−5R})=o(D_surv N) using the global weighted zero sum already proved there. The explicit-formula progression errors per external modulus are O(N exp(−35Rz)), and their sum over ≤P moduli is also o(D_surv N). If one D has no soluble contact, omit it; neither bound increases.

Now fix any primitive χ among the relevant conductors f≤U=2exp(100Rz). In the terms with f_M>1, some prime q|f divides the rough external D, so q>Z. Even discarding the low-coordinate suppression, (3.5) bounds the aggregate absolute coefficient of all these terms by

    ≪_k D_surv ∑_{q|f, q>Z} 1/q
       ≪_k D_surv log U/(Z log Z) = O_k(D_surv/z).    (4.2)

This is uniform even when the decomposition f_M f_l varies with D. The weighted zero total is O(N) across all primitive characters, so this entire component is o(D_surv N).

In the other terms f_M=1, the primitive conductor comes wholly from low coordinates. Summing (4.1) over the external D multiplies the common low-coordinate suppression by at most O_k(D_surv), from (3.4). If f=f_*, these terms are absent because the low sieve omitted a Page factor. For all other zeros with conductor and height ≤exp(sqrt x), the old Page gap and weighted zero-tail bound apply. Larger heights have a denominator saving, and larger conductors require at least sqrt(x)/(40z) low-coordinate primes, giving the same exponential factor (1/3)^{sqrt(x)/(40z)}. Thus these zero terms too sum to o(D_surv N), including any exceptional conductor whose appearance might have been possible in the first component (already bounded by (4.2)). This avoids assuming uniform relative PNT asymptotics for the individual moduli D.

The principal contribution, by (3.4), is at most

    (µ_k+o(1)) D_surv N/2.

After all errors and zero contributions this is therefore an actual upper bound for the log-weight union of these contacts in the low survivors. If µ_k<1, a positive fixed fraction remains. With Theorem A, the nonrough contacts of this k cost o(D_surv N), and all earlier high direction/ordinary/diagonal losses are still o(D_surv N). This proves Theorem B, and also its finite-menu version by the union bound, using the corresponding constants per designated sequence and k. Odd k cannot contribute a fully rough new rank D>1 for large X (D odd), and its nonrough branch is removed by Theorem A.

In particular k=2 has µ_2=2 exp(−EulerGamma) C_tw<3/4<1. For an exact elementary certificate of the stricter bound 3/4, useful below, take the finite product of twin factors up to 200 and H_{200}=∑_{j≤200}1/j. EulerGamma>H_{200}−log201 and exp(H_{200}) exceeds its first fifty Taylor terms. The following rational check certifies the strict upper bound:

    from fractions import Fraction as F
    from math import factorial, isqrt
    h=sum(F(1,j) for j in range(1,201))
    c=F(1)
    for q in range(3,201,2):
        if all(q%d for d in range(2,isqrt(q)+1)):
            c*=F(q*(q-2),(q-1)**2)
    e=sum(h**j/factorial(j) for j in range(50))
    assert 2*201*c/e < F(3,4)

The omitted positive twin factors are less than one, so this indeed upper bounds µ_2. No density hypothesis on ordinary/Wieferich primes enters.

## 5. A finite quadratic-character refinement

If u=−B/(A a^{n0}) is a nonzero nonsquare rational normalized target with associated quadratic character χ_u (the Kronecker character of its squareclass), then on a fully rough D>1 contact with D≤P, d_target=D is odd, hence χ_u(p)=1. The same filtering is automatic for a rational square with constant character 1. We can impose this necessary condition in the sharp mass count and gain a finite explicit ratio ρ_k≤1.

Let F_χ be the character conductor, and choose any fixed positive modulus M divisible by F_χ and k∏_{ell|kF_χ}ℓ, with even k as before. Let ℰ be the reduced residue classes b modulo M satisfying b≡1 modk and

    gcd((b−1)/k, rad(kF_χ))=1.

Here b≡1 modk so the quotient condition is well-defined modulo the indicated primes since M is a multiple of their products with k. For sufficiently large X all primes dividing kF_χ are below Z, so these finite conditions are exactly the roughness constraints at those primes. Let ℰ^+ be the subclass with χ_u(b)=1. If ℰ is empty, there are no candidate primes, otherwise put ρ_k=|ℰ^+|/|ℰ|.

For the remaining roughness primes ell∤M, use the same truncated inclusion-exclusion proof of (3.2), now for p modM in ℰ or ℰ^+. A squarefree divisor j of these remaining primes gives one progression modulo Mj per b by CRT, with local density 1/(ell−1), and the number of b is fixed. Bombieri–Vinogradov applies to distinct Mj and finitely many b with the same error order. Therefore the count of filtered rough ranks is (ρ_k+o(1)) times the unfiltered main count of (3.2), and its reciprocal mass is ρ_k µ_k+o(1). The overlap, aggregate coefficient and uniform hybrid bounds remain true because they only used upper bounds over the larger unfiltered sets. Thus Theorem B holds with ρ_k µ_k replacing µ_k, and finite menus can be imposed under a sum of these refined constants <1. The characters and residue ratios are entirely finite and elementary; no Chebotarev input for nonlinear residue conditions is required.

For example, if the target squareclass has an odd prime factor ell≥5, take k=2,4. In the finite rough residue model above at that ell (which divides F_χ but not k), the allowed p residues are uniformly distributed over nonzero elements other than 1. In the quadratic character, the factor (p/ell) has conditional mean −1/(ell−2) on these residues, independently of the other CRT components by quadratic reciprocity. Thus the absolute mean of χ_u is at most 1/3 and ρ_k≤2/3 for each k=2,4. Since µ_4=µ_2<3/4 by the exact certificate, we obtain

    ρ_2 µ_2 + ρ_4 µ_4 ≤ (4/3) µ_2 <1.

All actual new prime divisors of this sequence with D≤P and residual k≤4 are therefore excluded on a positive fixed fraction of the surviving rows (odd k eliminated as before). For other targets the exact finite residue calculation may give different or no improvement. This is a polynomial-height small residual-index screen, not an arbitrary-rank squarefree theorem.


## 6. Fixed Kummer-membership refinement, including k≤22 for +3

There is a stronger finite-scope version of §5 using fixed-degree Chebotarev rather than just quadratic residues. It invokes the unconditional Murty–Murty Bombieri–Vinogradov theorem for a fixed Galois field, with any fixed positive level less than min(1/2,2/|G|): see [Murty–Murty, *A variant of the Bombieri–Vinogradov theorem* (1987)](https://mrammurty-ai.github.io/variant.pdf) and its explicit restatement [Vatwani–Wong, Theorem 4.1 and formula (4.1)](https://www-math.nsysu.edu.tw/~pjwong/stuff/chebotarevprimes.pdf#page=8). Only moduli coprime to that field's discriminant are used. No GRH or Artin conjecture is assumed.

For fixed even k and nonzero rational target u, define E=Q(ζ_k,u^{1/k}), the Galois splitting field of T^k−u. If an actual contact occurs with kD=p−1, then the target belongs to the subgroup of order D, so is a k-th power modulo p. Outside the finitely many ramified and fixed exceptional primes this is exactly complete splitting of p in E: p≡1 modk already, and one root of T^k−u then means all roots are in F_p.

Choose a fixed modulus M divisible by k times the radical of k disc(E), and by the conductor of the quadratic character if that refinement is also requested. As in §5 let B be the reduced classes b mod M with b≡1 modk and gcd((b−1)/k,rad M)=1; if necessary enlarge M to be divisible by k rad M, which introduces no additional prime factors. These classes impose all roughness conditions at primes dividing M. Write J=E∩Q(ζ_M) and K=E Q(ζ_M). Let B_E consist of the b∈B whose cyclotomic automorphism fixes J. For each b∈B_E there is exactly one automorphism of K whose restrictions are identity on E and that b-automorphism on Q(ζ_M): the restrictions agree on J, which gives the usual Galois fiber-product description. It is central (conjugation changes neither restriction) and hence its conjugacy class is a singleton. The simultaneous splitting and b-residue condition is the Chebotarev set for that singleton. All other b are incompatible. Define

    ρ'_k = (|B_E|/|B|)/[E:J]       (zero if B is empty).

For rough sieve primes ell∤M, use the same Bonferroni truncated at O(log z) prime factors as in §3, on this fixed finite union of singleton Chebotarev sets. For each squarefree divisor j formed from these primes, the roughness divisor condition is p≡1 modj. All prime factors of disc(K) divide M, so j is coprime to disc(K). The Chebotarev BV theorem applies for all j≤Z^{O(log z)}=exp(O(z log z))≤t^θ for any fixed θ>0 and all t≥exp(z²) sufficiently large, with t the outer count variable. Use the common exact count π_P(kt+1) of each fixed Chebotarev set as the main multiplier of 1/φ(j) throughout both Bonferroni sums, and apply its Chebotarev PNT only to the final main product. This avoids summing individual PNT errors over divisors. The unfiltered progression count on B has main density |B|/φ(M); the corresponding split count has main density |B_E|/[K:Q]. Their ratio is exactly ρ'_k. The Chebotarev PNT in the fixed field gives the expected main term for the finite union, and the BV error sums O_A(t/log^A t) as before. All remaining local densities are 1/(ell−1), equally for the split and unfiltered prime sets. Therefore the sharp harmonic mass of the new candidate subset is ρ'_k µ_k+o(1). The hybrid, overlap, and primitive-zero bounds in §§3–4 remain upper bounds on this smaller subset. Theorem B's finite-menu condition may thus use these refined constants, which satisfy

    ρ'_k ≤ 1/[E:J] ≤ 1/[E:E^ab],

where E^ab is the maximal abelian subextension (fixed by the derived group). This is a finite fixed-k theorem and does not claim a Chebotarev estimate uniform in growing degrees k.

**An explicit application to the actual +3 shift.** Take a=2,F(n)=2^n+3, n0=2 with F(n0)=7 squarefree, u=−3/4. On the fully rough rank branch D is odd and not divisible by 3. Thus p=kD+1 must have k even. If 3∤k then p≠1 mod3, and since p is a large prime p≡2 mod3. But an odd target rank requires (u/p)=(−3/p)=(p/3)=1, impossible. All such k are therefore excluded without spending any harmonic mass. More generally, on removing the nonrough candidates by Theorem A for any growing K=o(x z²), every remaining actual new +3 divisor with D≤P and residual k≤K must have 6|k; this growing divisibility restriction does not require the subsequent fixed-field estimate.

The only remaining k≤22 are 6,12,18. For each fixed even k with these values write k_o for its odd part and E_k=Q(ζ_k,u^{1/k}). We prove that |Gal(E_k/Q)'| is divisible by k_o. In Q(ζ_k), at a prime above 2 the valuation of u=−3/4 is −2e_2, with e_2 a power of 2 (the odd cyclotomic level is unramified there). For an extension containing u^{1/k}, the ramification index must thus be divisible by k_o, because the valuation of that root must be integral. In particular the cyclic radical kernel Gal(E_k/Q(ζ_k)) has order m divisible by k_o. A lift of complex conjugation acts on that cyclic kernel by inversion: an automorphism sending u^{1/k} to ζ_k^j u^{1/k} is conjugated to the opposite exponent when the roots of unity are conjugated. Hence the derived group contains the squares of the kernel, of order divisible by its odd part, and thus by k_o.

For k=12 we can also exhibit a factor 2 in the derived group. The field E_12 contains F_4=Q(i,u^{1/4}) since 4|12. Writing v=u^{1/4}, the polynomial of 2v is X^4+12, Eisenstein at a prime above 3 even over Q(i) (3 is unramified there and v(12)=1). Thus F_4/Q(i) is cyclic of degree 4, generated by v→iv. Complex conjugation inverts this generator, so their commutator is the nontrivial order-two square of that generator. F_4/Q is Galois, and E_12/Q surjects onto its Galois group, so the derived group of E_12 has order divisible by 2 as well as 3. Consequently

    [E_6:E_6^ab]≥3,    [E_12:E_12^ab]≥6,    [E_18:E_18^ab]≥9.

All three µ_k are 2µ_2, as the only odd prime factor is 3. Their total refined reciprocal mass is bounded by

    2 µ_2(1/3+1/6+1/9) = (11/9) µ_2 < 11/12 <1.

Therefore the actual fixed +3 shift admits the same prime-offset survivor count with **every new prime divisor of D≤P and residual index k≤22 excluded**. This includes the full range of prime heights p≤P for such indices (or p=kD+1 at any of the individual selected cutoffs), without an external roughness or rank-complexity assumption, since Theorem A removes all nonrough ranks at o(1) relative cost. Arbitrary larger residual indices and larger surviving ranks, in particular unrestricted singleton ordinary and simultaneous-Wieferich square owners, are still unresolved. The assertion is confined to selected actual exponent rows of the one fixed shift, and is not a squarefree-infinitude theorem.
