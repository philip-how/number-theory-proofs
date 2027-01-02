# Single-base native coindex sieve with a uniform Kummer zero-free strip

This is a deduction from the **announced fixed-width zero-free strip** in the OpenAI-029 Artin preprint (not independently verified here). It would be a substantial single-base improvement over the classical Murty–Petersen field-degree-loss barrier. The deduction is rigorous conditional on that named analytic input. Do not present the strip as a peer-reviewed or independently established theorem; no fixed-shift squarefree closure follows. The rest uses standard explicit formula, elementary Kummer degree/discriminant and sieve bounds.

## 1. Named input and uniform split-prime asymptotics

Input ZF: there is an absolute δ0∈(0,1/2) such that for every cyclotomic number field F containing μ12 and every finite-order Hecke character η of F, L_F(s,η) has no zero in Re s>1−δ0. This is stated as Theorem 1.2 in the OpenAI Math Release preprint *Primitive roots for every admissible integer base*, 4 October 2026, primary source https://github.com/openai/math/tree/main/preprints/Primitive-roots-for-every-admissible-integer-base-October-4-2026 ; the associated Open Maths exposition (course theorem numbering 5.3) explicitly states the same in Corollary 4.2, https://openmaths.org/courses/artins-primitive-root-conjecture/the-zero-free-strip.html (AI-written/self-checked, not independent review). The announced width is at least 10^-6; take smaller δ0 freely. We do not reprove or validate its nonstandard zero-free argument. All following conclusions can instead be read as conditional on ZF alone.

Fix C a positive integer (for plus-color s, C=2^(s+1)). For positive k and positive squarefree e coprime 2Ck put

    L_(k,e)=Q(ζ_(C k e), 2^(1/k)),    d_(k,e)=[L_(k,e):Q].

This is Galois. It embeds in T=F(2^(1/k)) with F=Q(ζ_lcm(12,Cke)); T/F cyclic since μ_k⊂F and T/L_(k,e) abelian by restriction to F. Artin/Hecke factorization yields ζ_T=product of Hecke L-functions over F, and ζ_T/ζ_L product of the nontrivial finite-order Hecke L-functions over L. The latter are entire. Thus ZF implies ζ_T and hence ζ_L zero-free in the stated strip, uniformly in both k,e. This is exactly the descent in the associated composite-level lesson (Proposition 3.2), now allowing the extra cyclotomic conductor: https://openmaths.org/courses/artins-primitive-root-conjecture/complete-splitting-at-composite-levels.html .

The degree satisfies

    d_(k,e)=d_(k,1) φ(e),   d_(k,1) ≥ (k/2) φ(Ck).                  (1)

Indeed L_(k,1) ramifies only at primes dividing 2Ck (cyclotomic discriminant and x^k−2 discriminant). Q(ζ_e) has disjoint ramification, and their intersection is unramified at every finite prime over Q, trivial by Minkowski. For the lower bound over E=Q(ζ_(Ck)), the cyclic radical extension degree m divides k and contains 2^(m/k)∈E as the fixed mth power of the radical. The field Q(2^(m/k)) has degree k/m by Eisenstein on x^(k/m)−2; since it is real and abelian-over-Q, all conjugates must be real, forcing k/m≤2. This proves (1), including small k.

Uniform root-discriminant bound

    log D_(k,e) ≤ d_(k,e) · O(log(2Cke))                            (2)

follows by tower: cyclotomic E=Qζ_(Cke) has D_E≤(Cke)^φ(Cke); over E cyclic radical degree m has monic minimal polynomial X^m−2^(m/k) (constant integral, all conjugates abs 2^(m/k)); relative discriminant norm divides the norm of its derivative at a root, at most exp(m[E:Q](log m+log2)), proving (2). All constants independent k,e.

Fix once a nonnegative smooth φ∈C_c^∞([1/2,3]) with φ≥1 on [1,2], write Φ(1)=∫φ(t)dt. For any Galois L/Q degree d and discriminant D with ζ_L zero-free in ZF strip, standard smooth explicit formula gives

    Σ_(prime ideals P,m≥1) log N(P) φ(N(P)^m/x)
     = x Φ(1)+ O_φ(x^(1−δ0)(log D+d)).

For precise uniformity, see the named preprint Lemma 9.2, and the associated exposition https://openmaths.org/courses/artins-primitive-root-conjecture/uniform-complete-splitting-in-kummer-fields.html Lemma 3.1: its displayed exact explicit formula before taking an upper bound gives this two-sided asymptotic. Group zeros in unit-height intervals with standard bound O(log D+d log(2+|t|)) from Hasanalizade–Shen–Wong (arXiv:2102.04663v3, Cor1.2); Mellin test decays arbitrarily fast, each zero contributes O(x^(1−δ0)), gamma integral O(d√x), giving the error with constant independent field. The pole at zero contributes O_φ(1). We only use x large.

For a Galois field, unramified prime ideals of degree one correspond exactly to rational primes splitting completely, each with d ideals. Other prime ideal powers with norm p^a in window have a≥2 and p≤√(3x); their total contribution ≤O_φ(d√x log²x) by bounding at most d ideals over each p, at most log(3x)/log p powers per ideal, each log norm≤log(3x). Ramified degree-one first powers do not occur in the window for L_(k,e) whenever x/2>max prime dividing 2Cke; their higher powers were already bounded. Hence from (2) the smoothed log-weighted rational split-prime count is

    Σ_{p split,L_(k,e)} (log p) φ(p/x)
       = x Φ(1)/d_(k,e)
          + O_φ(x^(1−δ0)log(2Cke)+√x log²x).                  (3)

This is uniform in k,e with the stated harmless window condition. It does not rely on a separate uniform Chebotarev BV theorem.

## 2. Prime-rank actual one-base coindices through subpolynomial range

Take r∈[X,2X] prime, p=1+C k r with ord_p2=C r, k≥1 (p odd, excludes finitely many base exceptions). Since k divides the residual index of 2, 2 is a kth power mod p and p≡1 mod k; hence p splits in Q(ζ_k,2^(1/k)). Its congruence p≡1 mod Ck makes it split L_(k,1). We count all such split primes, requiring t=(p−1)/(Ck) prime; the exact order and true square condition may be retained or dropped for upper bound.

For given k set x=Ck X (smooth interval [x,2x+1] covered by a fixed φ≥1 on [1,2+o(1)], take φ≥1 on [1,5/2] if desired). Sieve quotient t by primes ℓ≤z=X^b1, ℓ∤2Ck. Choose fixed b,b1>0 with b1 sufficiently small vs b and b≤δ0/10. Upper weights λ_e supported on squarefree e≤R=X^b on selected primes, |λ_e|≤1, with fundamental-lemma main product bounded by constant times ∏(1−g(ℓ)) for local g(ℓ)=1/(ℓ−1) and logR/logz fixed sufficiently large. Standard dimension-one upper sieve (Tao–Teräväinen JLMS 106 (2022), Lemma3.2 as in classical coindex proof). Actual r prime>X^b1 survives. For e|t divisibility is precisely p≡1 mod Cke, i.e. splitting in L_(k,e); equation (3) and (1) provide sieve main term xΦ(1)/(d_(k,1)φ(e)) and uniform error.

Mertens and deleting primes dividing 2Ck bound the product by O_C((k/φ(k))/log X). Indeed the local inverse factor (ℓ−1)/(ℓ−2)≤(1−1/ℓ)^−1(1+O(1/ℓ²)) for ℓ>3. Divide the log-weighted result by log X. For each k the main upper bound is

    ≪_C X f(k)/(k log²X),    f(k)=(k/φ(k))²,

by x=CkX and d_(k,1)≥k φ(Ck)/2. Error per k ≤O(R x^(1−δ0) log(2CkR)+R√x log²x) before division (overestimate removing log X harmless). For k≤X^a, fixed a≤δ0/10, sum over k ≤X^a gives exponent ≤a+b+(1+a)(1−δ0)≤1−δ0/2 (absorbing logarithms with slack), likewise square-root term much smaller. Ramification condition holds for all e≤R, since their largest prime≤R<X≪x. Since f bounded in mean by positive squarefree divisor expansion, partial summation gives Σ_{k≤K} f(k)/k≪log(2K). Consequently, under ZF,

    # actual pairs (r,p), r prime∼X, ord_p2=C r, k≤K
        ≪_C X log(2K)/log²X + O_C(X^(1−c δ0))                 (4)

uniform 1≤K≤X^a for fixed sufficiently small absolute a>0 and c>0. All errors and implied constants may depend on δ0, C, smoothing and sieve parameters (fixed). Thus for every K(X)=X^o(1), on relative-density-one prime r no actual native prime, including squareowner, has coindex ≤K(X). In fact using K=X^a' for sufficiently small fixed a'>0 (depending on the fixed implied main constant) gives a positive relative proportion of prime ranks with no such owner, since main relative upper bound is O_C(a'). This applies jointly to finitely many fixed seed colors by union bound. For squarefree seeds, no square contacts at all in these corridors by ordinary LTE on seed factors. This is not a result for coindices beyond the small polynomial cutoff.

Contrast the unconditional classical one-base Murty–Petersen BV route: level shrinks like 1/φ(k), canceling Kummer gain; the named fixed strip permits e≤X^b independent k, preserving full 1/k saving. This is conditional on the announced ZF, not a consequence of classical zero-free regions.

## 3. Weighted anatomical extension: stretched-exponential low-coindex tails on actual integer multipliers

Let C fixed (single plus/minus binary color). For odd rank d with ord_p2=C d and p=1+C k d, retain actual coindex k. For minus colors with several binary order parts apply separately for each fixed C. Fix a logarithmic p-height band y²≤p<y⁴, K=K(y)=y^o(1) a coindex cutoff; then d>y for large y. Set Ω_y(d)=Σ_{ℓ≤y}v_ℓ(d), 0<t<1 fixed. For y≤T≤y^5, we claim uniformly k≤K(y),

    Σ_{y<d≤T, p=1+Ckd prime, ord_p2=C d} t^{Ω_y(d)}
       ≪_{C,t} f(k) T/[k (log y)^(2−t)].                     (5)

Proof: split variable d into dyads (D,2D], y≤D≤T (truncate last dyad by overcount). Set x=CkD and use φ as above. For all actual p, splitting in L_(k,1) holds. Independently for each prime 3<ℓ≤z=y^b1, ℓ∤2Ck, exclude residue d≡0 with probability 1−t, otherwise no exclusion. Every actual d has expected survival at least t^{Ω_y(d)}, because Ω counts multiplicity and all smaller primes, whereas selected distinct factors are a subset. For each outcome apply dimension≤1 upper sieve at level R=y^b, logR/logz fixed (b small vs δ0), with local densities 1/(ℓ−1) from (3); error uniform over outcomes. Averaging local main-product factors gives

    ∏_{3<ℓ≤z, ℓ∤2Ck} (1−(1−t)/(ℓ−1))
         ≪_{C,t} (k/φ(k))/(log y)^(1−t).

The correction for omitted primes is bounded by the same convergent 1+O(1/ℓ²) factor as §2. Then x/d_(k,1)≪D/φ(k) and division by log y yield main ≪ f(k)D/[k(log y)^(2−t)]. Error per dyad before or after log division ≤ y^b[(kD)^(1−δ0)log(2Ck y^b)+(kD)^.5 log²(kD)] ≤D y^(−δ0/2+o(1)), since D≥y, k=y^o(1), b≤δ0/10. This is absorbable even relative to main factor 1/k=y^-o(1). Ramification condition holds as before e≤y^b<D. Sum the geometric dyads (each main proportional D) to give (5); harmless truncated bottom interval can use same fixed φ cover. The constants remain uniform for any prescribed K=y^o(1) for all sufficiently large y.

Now repeat the weighted anatomical divisor-multiple argument of the already audited classical proof (native-low-coindex-shifted-prime-tail.md), replacing its weighted sieve by (5). For completeness take a physical odd multiplier m≤X' and if any d|m witness in this band write m=d v. Let L=loglog y. Outside an exception O(X' exp(−Q(1+ε)L)) [Q(u)=1−u+u logu], Ω_y(m)≤(1+ε)L by positive divisor-convolution Markov. On remaining m, multiply count by t^{−(1+ε)L}, and sum t^{Ω_y(d)} t^{Ω_y(v)} over witnesses, dropping the band inside positive sums. For X'≥y^5, weighted v-sum ≤X'/(d (log y)^(1−t)) (ordinary random-thinning sieve); partial summation of (5) over y<d≤y⁴ gives ≪f(k)(log y)^(t−1)/k. For y<X'<y^5, swap v,d; (5) with T=X'/v and weighted harmonic sum Σ_{v≤X'/y} t^{Ω_y(v)}/v≪(log y)^t give same bound. Thus the band union count, uniformly all X', is at most

    C X' [exp(−Q(1+ε)L) + log(2K) exp((−β+ε log 2)L)],      (6)

taking t=1/2, β=1−log2, and Σ_{k≤K} f(k)/k≪log(2K).

Set K for actual coindex k≤exp((log p)^α), any α<β, so logK≪(log y)^α and K=y^o(1) as required. Fixed sufficiently small ε yields geometric saving in L in (6). Sum logarithmic p bands y=exp(2^(j−1)) exactly as classical proof: for any sufficiently large P0, uniformly all X' the number of multipliers with a genuine native contact p>P0 below this stretched-exponential coindex threshold is

    ≪ X'/(log P0)^γ' for some γ'>0.                          (7)

This includes actual W squareowners and does not assume ordinary depth. Moreover near-endpoint choose

    k≤exp((log p)^β · exp(−C0 sqrt(loglog p · logloglog p))),
    C0>sqrt(2)log2,

so logK is precisely the previous near-endpoint K, and the same ε=a sqrt(log L/L), sqrt2<a<C0/log2 gives summable L^-γ0 error, tail ≪X'/(loglog P0)^γ'. All analytic input beyond classical weighted anatomy is the named fixed strip ZF; these stretched-exponential thresholds are strictly beyond the older all-multiplier log-power cutoffs. They imply, for a squarefree seed, positive natural density of odd multipliers avoiding ordinary squares and all low-coindex W squares below the stated stronger threshold by finite CRT/Harris and uniform tail arguments from the previous proof. Still no all-height high-coindex closure; the coindex of an actual W owner can be much larger than these bounds.

## 4. Scope

The classical single-base proof still only gives low-coindex tails at log-power scale unconditionally without ZF. The OpenAI-029 preprint's fixed zero-free strip is a very strong announced result (would in particular force a common positive-width zero-free strip for Dirichlet L-functions via cyclotomic base change); its self-checked course exposition is not independent certification. These deductions should remain marked as named-input conditional until that theorem is independently established. No numerical evidence can substitute. The actual rarity statements concern partial coindex sectors, not arbitrary isolated high-index p nor squarefree infinitude.

## 5. Sparse product measure: almost-polynomial actual coindex cutoff under ZF

There is a complementary sparse-exponent consequence stronger than the natural-density stretched-exponential threshold (7). Let K_j≥1 be actual fixed-color coindex cutoffs on logarithmic prime-height bands 2^j≤log p<2^(j+1), with

    Σ_j log(2K_j)/2^j <∞.                                      (8)

Then for any set S of odd primes with divergent reciprocal sum there is a profile 0<θ_ℓ≤1 for ℓ∈S, θ_ℓ→0, Σ_{ℓ∈S} θ_ℓ/ℓ=∞, such that the weighted actual native rank mass is summable:

    Σ_j Σ_{p in band j, ord_p2=C d, k=(p−1)/(C d)≤K_j} a(d)/d <∞,

where d odd and a completely multiplicative, a(ℓ)=θ_ℓ on S and zero on odd primes outside S. This includes all actual W owners in that sector. In particular (8) holds for

    k ≤ exp(log p / [loglog p · (logloglog p)^(1+ε)])
      = p^(1/[loglog p · (logloglog p)^(1+ε)]),   ε>0.          (9)

This is near-polynomial rather than merely stretched-exponential in p. Again the claim is conditional solely on named ZF together with standard sieve and finite-product arguments, not its independent proof.

Here are details. Condition (8) implies log K_j=o(2^j), hence K_j=y^o(1) for y=exp(2^(j−1)). Integrate the random thinning of §3 with probabilities 1−θ_ℓ instead of 1−t. Write μ(y)=Σ_{ℓ≤y,ℓ∈S}θ_ℓ/ℓ. At selected ℓ for each actual d, survival probability is at least a(d), since omitted primes and higher multiplicity can only lower a(d), including zero factors. The averaged local product in §3 now obeys

    ∏_{3<ℓ≤z,ℓ∤2Ck}(1−(1−θ_ℓ)/(ℓ−1))
      ≪_C (k/φ(k)) exp(μ(y))/log y.

Indeed log of each full factor is −1/ℓ+θ_ℓ/ℓ+O(1/ℓ²) uniformly, with omitted-prime correction as earlier and log z≈log y. Thus same smoothed split-prime sieve with uniform errors absorbable for k=y^o(1) gives, for y≤T≤y⁴,

    Σ_{y<d≤T, 1+Ckd prime, ord_(1+Ckd)2=C d} a(d)
       ≪_C T f(k) exp(μ(y))/[k (log y)²].

Partial summation on y<d≤y⁴ gives weighted reciprocal sum per k ≪f(k)exp(μ(y))/(k log y). Sum k≤K_j and all bands: upper bound is C Σ_j [log(2K_j)/2^j] exp(μ(exp(2^(j−1)))). Choose nondecreasing g(j)→∞ so Σ_j w_j exp(g(j))<∞ for w_j=log(2K_j)/2^j (a slow blockwise function exists by summability of w_j). Choose increasing prime cutoffs Y_i so g(floor(log_2 log y))≥i for all y≥Y_i, and each successive block of S primes [Y_i,Y_(i+1)) has reciprocal sum H_i≥i. This is possible by divergence, enlarging Y_(i+1) also to meet next g threshold. Take θ_ℓ=1/H_i on block i, arbitrary positive ≤1 for finitely many earlier primes. Then θ_ℓ→0, μ adds exactly one per completed block, and μ(y)≤g(floor(log_2 log y))+O(1). The displayed series converges. A shift of g's index by a fixed constant in the initial slow selection accommodates the band y=exp(2^(j−1)) directly. This proves the weighted mass criterion.

For a fixed signed color with squarefree seed, choose independent Bernoulli inclusion of ℓ∈S with probability θ_ℓ/(ℓ+θ_ℓ). Almost surely infinitely many primes included (sum probabilities divergent). For any odd integer d, probability it divides the associated squarefree prime set is ≤a(d)/d, with probability zero for nonsquarefree d. Ordinary forbidden square labels p d_p have summable unweighted reciprocal mass (previous classical proof), and low W labels have summable weighted mass by the above. All labels ≥3 since seed squarefree, so each forbidden event has probability strictly below one. Finite Harris inequality for independent inclusions gives joint avoidance probability ≥product of their individual complements; the infinite product is positive by summability. Hence with positive probability an infinite subset avoids every such label, and its finite initial products are genuine unbounded positive odd integer multipliers avoiding every ordinary and stated low-coindex W square. If the DISTINCT remaining high W rank labels supported on S also have summable weighted reciprocals a(d)/d (optionally after excluding finitely many small primes by intersection with their avoidance events), full squarefree infinitude for this color follows. No assertion that this last high-sector criterion holds. The proof simply substitutes log K_j for K_j in the previously audited sparse-product argument, made possible by the named field-independent split distribution.


AI-generated mathematical note with independent internal checks. This does not claim an unrestricted fixed-shift squarefree-infinitude result or a refereed theorem.
