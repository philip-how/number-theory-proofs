# Prime-rank provider reciprocal summability: low and structured residual index frontier for +3

30 December 2026. Conditional only on the named independently verified Dedekind ERH input in the Kummer estimates stated below. This is an exact restricted prime-rank harmonic-mass result, not unrestricted unit-phase positivity. It uses the existing smoothed complete-split estimate and graph sieve; no new Chebotarev theorem, no conjectural pair correlation, and no priority claim for those methods.

For odd prime ranks r let a provider p be a prime p>3 with ord_p(2)=ord_p(−3)=r. Write k=(p−1)/r, which is an integer. A **square provider** here means p²|gcd(2^r−1,3^r+1), automatically a tame provider of that rank (neither base is 1 modulo p, and −3 has order r). Every p has at most one rank r. The theorems below actually count all the specified tame provider PAIRS (r,p), and therefore bound the square providers individually, with multiplicity if several different p occur at one r.

**Theorem 1 (unrestricted index through the logarithmic endpoint).** For every fixed A>0,
    Σ_{(r,p) provider, p≤r^(4/3)/(log r)^A} 1/r <∞.             (1)
No smoothness, sparsity or primality condition is imposed on k in this range. In particular the entire set of square-contact phases supplied at such ranks/heights has summable unit local mass on every fixed anchor through a squarefree seed, after finitely many small ranks. A weaker cutoff with A>2/3 follows from summing directly over indices; the greedy divisor split saves the missing logarithm to reach every A>0.

**Theorem 2 (structured divisors above that range).** Work on dyads R≤r<2R, K≤k<2K, R tending to infinity, and fix positive constants in the following restrictions. Each of these three provider banks has convergent Σ1/r, with endpoints interpreted dyadwise.

(a) Balanced divisor: some m|k satisfies
    sqrt(K) (log R)^e ≤ m ≤ sqrt(R/K)/(log R)^B,
    e>1/2, B>2.                                                (2)
This reaches selected indices K as large as R^(1/2)/(log R)^(B+e), hence selected heights nearly r^(3/2).
(b) Smoothness in a higher polynomial range: k≤R^α, P^+(k)≤R^β, where α,β>0 and α+β<1/2. This includes every index satisfying those restrictions, not only a sparse prescribed menu.
(c) Fixed power divisor: fix integer j≥2, and assume some m=u^j|k (u any positive integer) has
    m≥K^(j/(3j−1))(log R)^e,
    e>1/(3−1/j),    K≤R^(j/(j+2))/(log R)^A,
    A>2j/(j+2).                                                 (3)
This reaches heights nearly r^(2(j+1)/(j+2)) on the specified repeated-component branch.

In the above restrictions the underlying dyad grid doubles R and K. Changing constant multipliers in the inequalities does not affect summability. All conclusions concern this actual fixed arithmetic bank; Theorem 2 is a rank-local harmonic transfer of the existing Kummer sparse-menu method.

## 1. Exact implication for actual unit-phase measure

Fix ANY n0≥1 such that 2^n0+3 is squarefree and any fixed H≥1. On n=n0+Ht use prime parameters and formal product Haar probability on profinite units. If p is a genuine square provider of odd prime rank r, its true square period for base 2 is exactly r, and −3 has order r modulo p². Both elements lie in the cyclic r-root subgroup, so there is exactly one square-hit class n≡a_p mod r. The seed excludes a_p≡n0 mod r. Except for finitely many ranks r|H, the genuine projected square class t≡(a_p−n0)/H mod r is a nonzero residue, of unit Haar measure 1/(r−1).

Consequently if
    Σ_{odd prime r: ∃p, p²|gcd(2^r−1,3^r+1)} 1/r =∞,          (4)
then the full square-avoiding formal unit measure on EVERY such fixed anchor is zero. Indeed on each such rank select just one actual forbidden unit residue; these events use independent prime coordinates. Their avoidance probability is the decreasing limit of products ∏(1−1/(r−1)), equal to zero by (4). This works for any squarefree seed, not merely n0=1. It is a necessary condition for positive formal unit measure, not for infinitely many sparse squarefree occurrences.

By (1)–(3), providers in the specified sectors contribute only a summable total of unit phase masses. Even if a rank has several providers, each contributes ≤1/(r−1), so these results concern the entire forbidden-phase mass of those sectors. If (4) diverges, ranks with a provider outside all the retained summable sectors must already have divergent reciprocal mass. This identifies the unresolved genuinely high and structurally unrestricted residual-index branch; no convergence assertion about that branch is made.

## 2. Arithmetic and named analytic inputs

Use the existing complete-split estimate from [moving prime-power index divisors](plus-three-moving-prime-power-index-divisors.md), (1), or [smooth-index lifted-order cutoffs](shifted-powers-smooth-index-lifted-order-cutoffs.md), (1). For
    K_m=Q(ζ_m,2^(1/m),(−3)^(1/m))
the Kummer degree is ≫m²φ(m) and the logarithmic root discriminant O(log(2m)). The smoothed prime-ideal explicit formula, under the [independently kernel-verified extended Riemann hypothesis](https://math.mit.edu/~drew/alpoge-anon-claude/projects/14-l-function-zeros/index.html), gives, uniformly for m≤P^C with fixed C,
    #{p∼P: p splits completely in K_m}
        ≪ P/(m²φ(m)log P)+sqrt P.                              (5)
This is exactly the prior smoothed estimate, derived by dividing the prime-ideal count by field degree; it has no extra logarithmic factor on the sqrt P term. The primary analytic input used there is Grenié–Molteni, Theorem 1.1, https://arxiv.org/abs/1312.4465. We invoke the prior checked estimate, not a new derivation or local Lean replay of ERH.

At a genuine tame provider p=1+kr each m|k gives p≡1 mod m and both 2 and −3 m-th power residues modulo p, since each lies in the subgroup of size r. Away from the fixed bases this is exactly complete splitting in K_m. Thus (5) upper bounds all candidate providers in any divisor menu without requiring native depth. For r∼R,k∼K, p lies in [RK,4RK+1], covered by a fixed number of dyadic windows P∼RK. In all ranges considered below log P≍log R, and all chosen m are at most a fixed power of P.

Standard totient bounds and the convergent mean of n/φ(n) yield
    Σ_(m≥Z) 1/(m²φ(m)) ≪ Z^−2,
    Σ_(prime m≥Z) 1/(m²φ(m)) ≪ 1/(Z² log(2Z)).               (6)
For example expand n/φ(n)=Σ_(d|n) μ²(d)/φ(d); its sum up to X is O(X) since Σ_d μ²(d)/(dφ(d))<∞. Dyadic summation against m^−3 gives the first bound. The second uses φ(m)=m−1 and the prime number upper bound. A sufficiently small fixed Z has a harmless finite cost.

Finally use the unconditional bounded-degree, polylogarithmic-coefficient branch of [rational prime-rank graph sieve](fermat-rational-prime-rank-graph-sieve.md), §5, (7), for k≤(log R)^γ with fixed 0<γ<1. Its nonmonomial branch uses only that r and U(r)/V(r)>r are primes, not the additional Fermat primitive-order condition needed for monomial graphs. Here U(T)=1+kT, V=1. The menu has O(log^γ R) such functions; the proof bounds the pair number by summing the separate graphs, so for any 0<η<1−γ it gives
    O(R/(log R)^(2−γ−η)+sqrt R (log R)^γ)                     (7)
actual tame pairs in this small index range. The result is unconditional with the stated Siegel ineffectivity; no p-height condition beyond the graph is needed. Dividing by R and summing R in powers of two already gives convergence.

## 3. Direct index sum and the greedy boundary refinement

Fix A>0. Up to constants (1) means k≪R^(1/3)/(log R)^A. For k in a dyad K≥(log R)^γ, the direct sum of (5) with m=k, using (6), costs
    O(R/(K log R)+sqrt R K^(3/2)).                            (8)
Thus summing geometrically through K≤R^(1/3)/(log R)^C with any fixed C>max(2/3,A) gives
    O(R/(log R)^(1+γ)+R/(log R)^(3C/2)),
already summable after division by R. The constant in the upper endpoint k≪R^(1/3)/(log R)^A can be absorbed in all subsequent bounds.

It remains to cover the boundary dyads from R^(1/3)/(log R)^C to O(R^(1/3)/(log R)^A), only O(loglog R) in number. In each such dyad put
    L=sqrt K/(log R)^b, Z=sqrt K (log R)^a,
    0<a<b<1/2,
with fixed a,b. Both L and Z are polynomial in R up to logarithmic factors.

If k has a prime divisor m≥L, select that prime. It lies ≤2K; summing (5) over primes L≤m≤2K gives by (6) and π(2K)≪K/log R:
    O(RK/(L² log L log R)+sqrt(RK) K/log R)
      ≪ R/(log R)^(2−2b)+R/(log R)^(1+3A/2).               (9)
If instead all its prime factors are <L, greedily multiply them with multiplicity until the product first reaches Z. This is possible because k≥K≫Z. The chosen divisor m=u q with q<L prime and u<Z satisfies Z≤m<ZL. The number of candidate m is ≤Zπ(L)≪K(log R)^(a−b−1). (Repetitions in the product description only increase the upper count.) By (5) and the full integer tail in (6), this branch costs
    O(RK/(Z² log R)+sqrt(RK) Zπ(L))
      ≪ R/(log R)^(1+2a)+R/(log R)^(1+3A/2+b−a).          (10)
All four logarithmic exponents in (9)–(10) exceed one because A>0 and 0<a<b<1/2. Multiplication by O(loglog R) boundary dyads still gives convergence after dividing by R and taking R powers of two. Together with (7)–(8) this proves (1), including the full stated logarithmic endpoint. The proof does not count or assume the native lift, which makes the mass conclusion apply a fortiori to every genuine gcd-square provider.

## 4. Structured divisor frontiers

In a dyad (R,K), if the divisor m must belong to an integer menu of at most J possibilities, each ≥M, the same argument gives a main term from the indicated reciprocal Kummer-degree sum, and a floor error O(J sqrt(RK)). We retain this additive error rather than assuming pair correlation.

For (2), take M=sqrt K(log R)^e and the full integer menu up to V=sqrt(R/K)/(log R)^B. The main term by (6) is O(R/(log R)^(1+2e)); the error O(V sqrt(RK))=O(R/(log R)^B). The interval is nonempty only for K≤sqrt R/(log R)^(B+e), so there are O(log R) possible dyads. The resulting total pair count is O(R/(log R)^(2e)+R/(log R)^(B−1)); both powers exceed one by hypothesis. Dividing by R gives the desired summable dyads. This proves (a).

For (b), use M=sqrt K(log R)^e with any fixed e>1/2. First cover k≤(log R)^γ by (7). If k≥M, greedily multiply prime factors until reaching M (counting with multiplicity). The divisor selected is at most M R^β; for the few bands K<M the condition implies K≪(log R)^(2e), and one may instead use the direct bound (8) through that polylogarithmic range, starting above the small-index sieve cutoff. More explicitly k≥M for every k≥(log R)^(2e+1), and direct sum (8) for the intervening polylogarithmic bands is summable after division by R. For the greedy range the main term is again O(R/(log R)^(1+2e)), while the integer menu up to M R^β has error
    O(sqrt(RK) M R^β)=O(sqrt R K R^β (log R)^e)
       ≪R^(1/2+α+β)(log R)^e.
The exponent is less than one. Summing O(log R) dyads is harmless for the error and leaves main exponent 2e>1. This proves (b).

For (3) let M=K^(j/(3j−1))(log R)^e. The possible m=u^j lie in [M,2K]. From φ(m)≫m/loglog(3m),
    Σ_{u^j≥M, u^j≤2K} 1/((u^j)^2 φ(u^j))
      ≪ (loglog(3R)) M^(1/j−3),
since Σ_{u≥M^(1/j)}u^(-3j)≪M^(1/j−3). The main term via (5) is
    O(R(loglog(3R))/(log R)^(1+e(3−1/j))).
There are O(log R) index dyads, leaving reciprocal summability because e(3−1/j)>1. The floor error per dyad is O(sqrt R K^(1/2+1/j)), using at most O(K^(1/j)) choices of u. The geometric sum up to the stated cutoff K≤R^(j/(j+2))/(log R)^A is O(R/(log R)^(A(1/2+1/j))), with exponent greater than one. This proves (c). The sparse-menu idea is already in the cited moving-prime-power divisor note; this specialization allows any perfect j-th power divisor and makes the full prime-rank harmonic sum quantitative. No claim that it covers all high indices.

## 5. Remaining actual arithmetic obstruction

In particular, none of these estimates controls an arbitrary k beyond the unrestricted cutoff, e.g. k formed from a fixed small factor times one large prime with no balanced divisor. The independent-base rank product inventory (and its named ABC repeated-depth improvement in [explicit signed-depth ranks](shifted-powers-explicit-abc-signed-depth-ranks.md)) only gives O(R^(3/2)/loglog R) weighted log mass on common native rank≤R; individual log p≪sqrt R/loglog R. This does not exclude even one actual square provider per prime rank in a reciprocally divergent bank. An unrestricted upper estimate of (4), let alone control of all composite-rank phases, remains missing. The unit Haar obstruction is exact, but its divergence is not asserted, and positive unit measure would itself still leave the separate arbitrary early singleton phase obstruction. Thus no fixed-shift squarefree recurrence or solution of #1102 follows.

## 6. Short relation lattice branch at unrestricted provider height

This optional extension concerns the actual square-provider bank of the prime-rank reciprocal-index frontier, with no height or residual-index cap. It transfers the existing signed-depth marker estimate into a harmonic rank bound; the marker method itself is not new.

At a square provider p of prime rank r, define H_p to be the minimum height of a nonzero integer vector (u,v) with 2^u3^v≡±1 modulo p². In detail, the height of that vector is h(2^u3^v)=max(|u|log2,|v|log3,|u log2+v log3|), using the coprime numerator and denominator of the rational monomial. The signed relation lattice has index r, since ord_(p²)(2)=ord_(p²)(−3)=r and quotienting by signs identifies the group generated by 2,3 with that generated by 2,−3 of odd order r. In particular Minkowski gives H_p≪√r, but there is no uniform lower bound of comparable size.

**All-height branch.** Under the named independently verified rational ABC theorem [as used in the explicit repeated-depth rank note](shifted-powers-explicit-abc-signed-depth-ranks.md), for each fixed ε>0 the provider pairs satisfying
    r log p ≥ H_p^3 log(2H_p) (loglog(3H_p))^ε                 (11)
have convergent reciprocal rank sum Σ1/r. In particular for every fixed η>0 and C>0 the subbank
    H_p ≤ C r^(1/3)/(loglog r)^η
is reciprocal-summable, with no restriction on the actual prime height p or on k=(p−1)/r. For any fixed 0<γ≤1/2 the subbank log p≥r^γ and H_p≤r^((1+γ)/3)/[log r (loglog r)^η]^(1/3) is likewise reciprocal-summable if η>0 (choose ε<η and absorb fixed constants or decrease the power of loglog slightly). These are restricted skew/short-relation conditions, not assertions about all providers.

Proof. Partition H_p into dyads T≤H_p<2T, where T=2^m tends to infinity; bounded H_p supplies only finitely many primes. For each provider choose one shortest signed relation and assign it to the corresponding nonzero marker U−V or U+V, where 2^u3^v=U/V in lowest positive terms. Both differences are nonzero for a nonzero vector by multiplicative independence. There are O(T²) possible vectors with height <2T. Every assigned p contributes log p to the marker's repeated-factor log deficit, since p² divides that marker, and any p is assigned only once (its rank r is unique). The exact checked rational ABC rate gives each such marker repeated deficit O(T/loglog T), uniformly as proved in the cited signed-depth note, §1. Thus the total assigned log weight in the dyad is O(T³/loglog T). From (11), each assigned 1/r is at most O(log p/[T³ log T(loglog T)^ε]), so the dyadic reciprocal mass is O(1/[log T (loglog T)^(1+ε)]). Its sum over dyadic T converges. This uses the actual depth-two relation, not a native-order profile in a random model.

For the first consequence, p≥r+1, and inserting the displayed H_p bound into the right of (11) gives O(r log r/(loglog r)^(3η−ε)), which is smaller than r log p for sufficiently large r if ε<3η. For the second consequence insert its H_p bound to get O(r^(1+γ)/(loglog r)^(η−ε)), again smaller than r log p if ε<η. Finitely many small ranks have finitely many providers. All claims thus hold simultaneously with the low-index and structured-index screens.

The same argument without ABC uses the trivial total marker log budget O(T³) and proves the **unconditional** version with
    r log p ≥ H_p^3 (log(2H_p))^(1+ε).
In particular H_p≤C r^(1/3)/(log r)^η is then sufficient for any fixed η>0, by taking ε<3η. These criteria can apply at superpolynomial p; they do not exclude providers whose shortest relation occupies the generic √r scale. No unrestricted first-phase or rank count follows.
