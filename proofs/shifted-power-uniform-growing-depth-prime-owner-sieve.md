# Uniform growing-depth exclusions for actual shifted-power prime owners

A conditional quantitative strengthening of the actual variable-depth residual. The only nonclassical hypothesis is Dirichlet GRH for the prime arithmetic progressions used below; the remaining inputs are the classical multiplicative large sieve and the direct weighted Matveev depth estimate in the companion proof. In particular it is uniform in a growing power divisor, not an unquantified fixed-depth diagonal. The complementary §§5–6 prove a stronger **all-depth** exclusion for every fixed γ<4/3, using a shared moving cofactor in the prime palette; this includes arbitrarily large prime depths through the real-logarithm cap. No arbitrary intermediate squareowner or fixed-shift squarefree-infinitude assertion.

## Theorem

Fix b≥2 an integer and c≠0 a nonzero signed integer. Fix 0≤λ<1 and γ<4/(3+λ), γ>0. Assume Dirichlet GRH. Then for some κ>0 the number of integer rows X<n≤2X with an actual relation

    b^n+c = p^e H,       p prime, e≥2, H≥1, H≤(2X)^γ,

and some integer m dividing e with 2≤m≤(log X)^λ is O_{b,c,λ,γ}(X^(1−κ)). For λ=0 this literal list is empty; the argument also applies to any fixed finite menu of m by taking arbitrarily small positive λ.

In particular take any λ>1/2 and γ<4/(3+λ). The weighted real logarithm bound gives e=O_{b,c,γ}(log X loglog X), so every composite e has a prime divisor at most √e≤(log X)^λ for large X. Outside a set of power-saving size all such actual near-maximal prime-power owners have prime depth e>(log X)^λ. Thus any prescribed γ<8/7 admits a λ>1/2 for which every composite depth in this complementary-cofactor range is excluded on density-one integer and relative-density-one prime rows. Prime depths larger than the cutoff are not ruled out.

## 1. A uniform genuinely smooth period palette with moving m

Take A satisfying 1+λ<A<2, close enough to 2 that

    γ(1+(λ+1)/A)/2 < 1.                                    (1)

This is possible by the assumed γ bound. Set Q=(log X)^A and choose fixed θ with 1/2<θ<1/A. For every m in the theorem put M=lcm(2,m), so M≤2(log X)^λ. We need a palette P_m of primes q∼Q with q≡1 mod M, (q−1)/M all of whose prime factors are ≤Q^θ, and cardinal

    t_m ≫ Q/(φ(M)log Q) ≥ (log X)^(A−λ−o(1)),             (2)

with a uniform constant. This follows from the uniform medium-prime argument, specialized to rational prime arithmetic progressions. Write μ=log M/log Q; thus 0≤μ≤λ/A+o(1). Choose ε>0 fixed so small that 2ε<θ−1/2, and set
    β0=1−μ−θ+ε,   β1=1−μ−θ+2ε.
Uniformly, β0 is bounded below by a positive constant since μ+θ<(λ+1)/A+o(1)<1; β1<θ and β1<1/2−μ by a fixed margin. For each prime ℓ∈(Q^β0,Q^β1] not dividing M, count primes q∼Q with q≡1 mod Mℓ.

The standard Dirichlet-GRH PNT in arithmetic progressions gives the prime count with main term [Li(2Q)−Li(Q)]/φ(Mℓ) and error O(√Q log^O(1)(QMℓ)) uniformly in reduced progressions and their moduli here. Summing over ℓ, the main term is

    (c_β+o(1)) Q/(φ(M) log Q),    c_β = log(β1/β0)>0,

uniformly bounded below; the O(1) prime divisors of M in the interval have negligible omitted reciprocal sum. The total error O(Q^(1/2+β1) log^O(1)Q) is negligible relative to Q/(φ(M)log Q) because β1<1/2−μ with a fixed gap. Each q is counted at most O(1) times, since its predecessor cannot have more than O(1/β0) prime factors of size ≥Q^β0. The product Mℓ divides q−1, with (q−1)/(Mℓ)≤2Q^(θ−ε), and ℓ itself<Q^θ. This proves (2) with the stated residual smoothness and no reliance on moving-modulus versions of a fixed-modulus smooth shifted-prime theorem.

Omit primes dividing fixed bc (when needed). Let L_m be the least common multiple of q−1 over this palette. Because q−1=M k_q with all prime factors of k_q≤Q^θ and k_q≤2Q, prime-power support gives

    log L_m ≤ log M + Σ_(ℓ≤Q^θ prime) floor(log(2Q)/log ℓ) log ℓ
            ≪ log M+Q^θ=o(log X)

uniformly in m. The exponent may thus be frozen in only X^o(1) classes. Note that m itself may grow, but it is the common divisor M of all periods; its possible large prime factors do not impose a separate loss for each palette prime.

## 2. Actual owners have large roots and very few palette zeros

The direct weighted real-logarithm theorem (proofs/shifted-power-variable-depth-direct-real-logarithm.md; fixed b,c, leading coefficient a=1) implies

    e ≪ (1+log H)[1+log(1+min(log p,log H))]
      ≪_{b,c,γ} log X loglog X

on every actual relation in the theorem. Consequently

    log p = [log(b^n+c)−log H]/e ≫ X/(log X loglog X),

and p>2Q for every sufficiently large X. At each q∈P_m, choose a nontrivial character χ_q modulo q of exact order m (possible since m|q−1; any nontrivial character modulo the prime q is primitive). If q divides the row value, it must divide H since q≠p. There are at most log H/log Q=O(log X/loglog X) such distinct palette factors. This is o(t_m) by A−λ>1 in (2). In all remaining cases

    χ_q(H)=χ_q(b^n+c),

since χ_q(p^e)=1 when m|e. Within any exponent class modulo L_m, the values b^n+c modulo palette primes are exactly frozen (q∤b), as is the set of zero primes. Thus if the class has candidates at all, discard its common zero primes and retain at least t_m/2 fixed primes. Every distinct actual H in the class satisfies all their identical nonzero character conditions. It is not necessary for H to be m-free.

## 3. Multiplicative large sieve, independent of growing character order

Let B=ceil((2X)^γ) and D=√B. Put k=floor(log D/log(2Q)). For large X this is (γ/2+o(1))log X/log Q and is o(t_m), uniformly. For each subset of k distinct retained primes, form d=product q≤D, with character χ_d=product χ_q under CRT. Because every χ_q is primitive, this is primitive modulo d; distinct subsets give distinct moduli/characters. Thus there are

    G≥binom(floor(t_m/2),k)

such characters. Over the set S of distinct literal positive H≤B in a frozen class, every sum Σ_(H∈S) χ_d(H) has absolute value |S| by the common nonzero values. Apply the classical multiplicative large sieve in its ordinary rational Dirichlet-character form:

    Σ_(d≤D) [d/φ(d)] Σ_(χ primitive mod d)
       |Σ_(h≤B) a_h χ(h)|² ≪ (B+D²) Σ_(h≤B)|a_h|².

Take a_h=1_S(h). Each d/φ(d)≥1. This yields G|S|²≪B|S|, i.e. |S|≪B/G. There is no parameter in this estimate depending on m or the class number of a cyclotomic field.

Using (2), the binomial lower bound log G≥k(log(t_m/2)−log k) gives

    log G ≥ (γ/2)(1−(λ+1)/A−o(1))log X.

Hence each class contributes no more than

    X^[γ(1+(λ+1)/A)/2+o(1)]

distinct actual H. By (1) this is a power saving. The number of exponent classes is X^o(1), uniformly, and the number of allowed m is polylogarithmic.

## 4. Uniform actual physical row multiplicity, without a fixed-m S-unit constant

For a fixed m≥2 and positive H, consider actual rows b^n+c=H z^m, z≥1 integral (here z=p^(e/m)). Uniformly for large n,

    |z−H^(−1/m)b^(n/m)| ≪_{b,c} H^(−1/m)b^(−(1−1/m)n).

This follows from the mean-value bound for (1+c b^(−n))^(1/m) near 1, with derivative bounded uniformly for m≥2. Suppose n_2>n_1 are congruent modulo m, with both in a subinterval where n_2≤(3/2)n_1. Then t=(n_2−n_1)/m is a positive integer, and the two estimates give

    |z_2−b^t z_1| ≪_{b,c} b^(n_2/m−n_1) ≤ b^(−n_1/4)·O_{b,c}(1)<1.

The left side is an integer. Therefore z_2=b^t z_1, which implies b^(n_2)+c=b^(mt)(b^(n_1)+c)=b^(n_2)+b^(mt)c, impossible since c≠0. Split X<n≤2X into two intervals with endpoint ratio at most 3/2. For each of the m residue classes at most one row occurs in each. Thus the actual row multiplicity at each fixed (H,m) is at most 2m, uniformly in H and all growing m, with no additional analytic input.

Multiply the preceding distinct-H count by 2m≤polylog X, sum over L_m frozen classes and all m≤(log X)^λ. The exponent remains strictly less than 1 by (1), proving the theorem.

## Scope

The real-logarithm bound caps e, and the new argument quantitatively eliminates all its small divisors up through any fixed power λ<1 of log X, for the stated γ tradeoff. In particular the elementary composite-e argument gives the advertised residual of prime depths larger than the cutoff when γ<8/7. This is conditional on Dirichlet GRH; it neither controls prime depths above that cutoff nor the complementary cofactors beyond the polynomial interval. Arbitrary depth-two owners with very large complement remain. The fixed-shift squarefree-infinitude questions are open.

## 5. All prime-power depths at a fixed strictly superlinear complement bound

There exists an absolute γ₀>1 such that, for every fixed b,c and every fixed 0<γ<γ₀, the number of rows X<n≤2X with any actual relation b^n+c=p^e H, e≥2 prime-power depth, H≤(2X)^γ, is O_{b,c,γ}(X^(1−κ)) for some κ>0, under Dirichlet GRH. Unlike the first theorem, this requires no bounded divisor of e and excludes even prime depths in this complement range.

We change only the palette construction. Write L=log X, W=log L. By the effective weighted real-logarithm bound, the actual depth e satisfies e≤C L W for a fixed C depending on b,c,γ. It suffices to build palettes for **all** m≤C L W; take m=e in the final argument. Put M=lcm(2,m) so M≤2C L W. Choose a sufficiently small fixed absolute ε>0 (determined by the absolute upper-sieve constant below), and set

    Q=M L^(1+ε),      Y=L/W².

We claim uniformly that a positive proportion of primes q∼Q, q≡1 mod M have P⁺((q−1)/M)≤Y. Under Dirichlet GRH the full progression has cardinal (1+o(1))Q/(φ(M)log Q). Indeed its error O(√Q log^O(1)(QM)) relative to this main is at most L^(−ε/2) times a fixed power of W, since M≤2C L W. In particular the full cardinal is ≫ L^(1+ε)/W.

If the quotient has a prime ℓ>Y, write q=Mkℓ+1, where 1≤k≤2Q/(MY)=2L^ε W². We use the classical uniform two-prime upper sieve, for example Banks, Harcharras and Shparlinski, “Smooth values of shifted primes in arithmetic progressions”, Michigan Math. J. 52 (2004), Lemma 6:
https://projecteuclid.org/journals/michigan-mathematical-journal/volume-52/issue-3/Smooth-values-of-shifted-primes-in-arithmetic-progressions/10.1307/mmj/1100623415.pdf
Take trivial progression, multiplier Mk (even), shift 1, and prime variable ℓ≤2Q/(Mk). The bound, with its absolute singular-factor constant absorbed, is

    #{ℓ≤2Q/(Mk): ℓ and Mkℓ+1 prime}
        ≪ Q/[φ(Mk) log²(2Q/(Mk))].

For completeness the usual singular factor ∏_{p|Mk,p>2}(p−1)/(p−2) is O(Mk/φ(Mk)), since the ratio is a convergent product ∏_{p>2}(1+1/[p(p−2)]). The restriction ℓ>Y implies 2Q/(Mk)≥Y and hence log(2Q/(Mk))≥(1−o(1))W uniformly. Summing over k gives the removed fraction relative to Q/(φ(M)log Q) at most

    C_1 [log Q/W²] Σ_(k≤2L^ε W²) φ(M)/φ(Mk)
        ≪ [log Q/W²] log(2L^ε W²)
        ≤ C_2 ε+o(1),

where C_1,C_2 are absolute constants (restrict ε<1), since φ(M)/φ(Mk)≤1/φ(k), Σ_{k≤Z}1/φ(k)≪log(2Z), and log Q≤(2+ε+o(1))W. The latter harmonic inequality follows directly from k/φ(k)=Σ_{d|k} μ²(d)/φ(d). Choose ε>0 so small that this upper bound is less than 1/2 eventually. This proves the claim. The absolute ε is independent of b,c,γ and the range constant C, which affects only sufficiently large thresholds.

The resulting palette has

    t_m ≫ L^(1+ε)/W

uniformly in m. Its period has logarithm o(L): every q−1=M k_q with k_q≤2L^(1+ε) and P⁺(k_q)≤Y, so

    log lcm(q−1) ≤ log M + π(Y) log(2L^(1+ε)) ≪ W+Y = o(L).

The roots p under the actual hypothesis are much larger than 2Q by the real-logarithm depth bound, so the zero-prime count remains O(L/W)=o(t_m). Apply exactly the primitive character products and congruence freeze of §§2–3, with any m in the new range, k=floor(log B/(2log(2Q))) and B=ceil((2X)^γ). In particular

    k ≥ (γ/[2(2+ε+o(1))]) L/W,
    log(t_m/2)−log k ≥ (ε−o(1))W,

so log G≥(γ ε/[2(2+ε)]−o(1))L. The multiplicative large sieve gives the distinct-H exponent

    γ [1−ε/(2(2+ε))]+o(1).

Define γ₀=1/[1−ε/(2(2+ε))]=(4+2ε)/(4+ε)>1. For γ<γ₀ the exponent is strictly below 1. The freeze has X^o(1) classes, the row multiplicity from §4 is at most 2m, and there are O(L W) allowed m. All these costs are subpowers. Summing and choosing m=e proves the all-depth theorem.

This argument deliberately uses a small absolute ε from the uniform two-prime sieve; no optimized numerical value of γ₀ is claimed. Its utility is that the complement bound is a fixed power strictly greater than n for **every** genuine prime-power depth, including all large prime depths, with a power-saving exceptional count. The first theorem can give larger γ for the smaller divisor sector. The remaining large complementary factors at depth two and other intermediate heights are not excluded.

## 6. All nontrivial local powers: uniform cutoff γ<4/3

**Strengthened theorem.** Under the same Dirichlet GRH hypothesis, for every fixed 0<γ<4/3, the count of rows in the main theorem with *any* depth e≥2 is O(X^(1−κ)). No assumption on the arithmetic factorization of e is needed.


Strengthen the test character family: for each q retain all m−1 nontrivial powers of the chosen order-m character. Every such local character is primitive because q is prime, even if its order is a proper divisor of m. The known mth-power residue value prescribes all their evaluations on H. Products across k distinct q give distinct primitive characters (CRT), now of total number

    G=(m−1)^k binom(t',k).

The dual large sieve is unchanged, since it sums over primitive characters, including several at one modulus. Its coefficient squared norm is G and each actual H gives weighted sum G exactly. Consequently the new logarithmic lower bound on G improves with m. Write λ_m=log m/log L. For the quotient palette Q=M L^(1+ε), log Q=(1+ε+λ_m+o(1)) log L, t'≫L^(1+ε)/log L, and k=floor(log B/(2 log(2Q))). Uniformly m≥L^λ for any fixed λ>0,

    log G ≥ k log((m−1)t'/k)
          ≥ [γ(ε+λ)/(2(1+ε+λ))+o(1)]L.

Here the function u/(1+u) is increasing. The admissible H count exponent is therefore at most γ[1−(ε+λ)/(2(1+ε+λ))], which approaches (3/4)γ from below as λ→1 (ε fixed positive).

For the smaller depths m≤L^λ with fixed λ<1, choose fixed A with 1+λ<A<2, and θ∈(1/2,1/A). Put Q=L^A and M=lcm(2,m). The following uniform GRH medium-prime palette supplements §5. Write μ=log M/log Q≤λ/A+o(1). Choose an absolute fixed η>0, depending on A,λ,θ, with 4η<min(θ−1/2,1/2−λ/A). Consider primes ℓ in the interval

    Q^(max(0,1−μ−θ)+η) < ℓ ≤ Q^(max(0,1−μ−θ)+2η).

Omit ℓ|M; there are only O_η(1) such primes and their reciprocal mass tends to zero. The interval's reciprocal prime sum is bounded below uniformly: its exponent width is η, endpoints bounded above by 1, and Mertens' theorem applies uniformly since lower exponent ≥η. The total Dirichlet GRH error for progressions q≡1 mod Mℓ is at most sqrt(Q) polylog(Q) times the upper ℓ bound, hence o(Q/(φ(M) log Q)) uniformly because the upper exponent is strictly less than 1/2−μ by fixed slack. The summed main term is ≫Q/(φ(M)log Q). Each q~Q can contain only O_η(1) distinct ℓ in this interval, so there are t≫Q/(φ(M) log Q) distinct q, each with ℓ|((q−1)/M). This ℓ is ≤Q^θ, and Mℓ≥Q^(1−θ+η), so the residual (q−1)/(Mℓ) is ≤Q^θ. Therefore (q−1)/M is Q^θ-smooth. The period has log P≤log M+π(Q^θ)log(2Q/M)=o(L) since Aθ<1. This reproduces the same fixed residue, zero-discard, and character sieve proof.

Now t'≳L^A/(φ(M)log L), k≈γ L/(2A log L), and (m−1)/φ(M)≫1 uniformly m≥2. Hence

    log G ≥ k log((m−1)t'/k)
          ≥ [γ(A−1)/(2A)+o(1)]L.

The H count exponent is ≤γ(A+1)/(2A). Given any fixed γ<4/3, choose λ<1 sufficiently close to 1 that the large-depth exponent above is <1; then choose 1+λ<A<2 sufficiently close to 2 that γ(A+1)/(2A)<1 as well. The two uniform palettes cover every 2≤m≤C L log L, so the all-depth union and uniform row multiplicity of §4 prove the theorem with every fixed γ<4/3 in place of 1+δ. Character family expansion costs no extra factor in the large sieve: its duality estimate includes all primitive characters and each coefficient has absolute value one. This is still conditional on Dirichlet GRH and only excludes small complements H, not arbitrary owners.


## 7. Sparse-support composite integer roots

The strengthened theorem in §6 also holds for arbitrary positive integer roots (Age2), not necessarily prime, provided
[
 omega(A)le(log X)^{1+delta}
]
for a sufficiently small fixed (delta>0) depending on (gamma<4/3). Here (omega) counts distinct prime divisors, and the actual equation is (b^n+c=A^eH), (Hle (2X)^gamma). There is no coprimality or squarefreeness hypothesis on (A).

Indeed, the weighted logarithm estimate quoted in §4 and §5 applies to arbitrary integer (A), so the depth cap (ell log Xloglog X) remains valid. Fix the parameters (lambda,A_0,arepsilon) of §6 (using (A_0) for its small-palette exponent to distinguish it from the integer root). Choose (0<delta<min(A_0-lambda-1,arepsilon)). Then both palettes have cardinality (gg L^{1+eta}/log L) with (eta=min(A_0-lambda-1,arepsilon)>delta). In any nonempty frozen residue class, every palette prime of zero value of (b^n+c) divides the actual root or its complementary factor (H). The total number of such zero coordinates is thus at most (omega(A)+log B/log Q=o(t)). The set of zero coordinates is determined by the frozen class, so use all remaining primes for every admissible (H) in that class. Each surviving coordinate sees an actual unit (m)-th power (A^emod q); all character prescriptions and the estimate for (G) in §6 remain unchanged. The integer-root row multiplicity argument in §4 never uses primality of the root. Summing as before proves the same power-saving exceptional estimate. Arbitrary composite roots with unboundedly larger prime-divisor count are not covered.
