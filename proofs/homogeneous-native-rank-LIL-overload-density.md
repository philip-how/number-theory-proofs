# Native-rank overload beyond the law of iterated logarithm forces positive actual lower density

1 January 2027. AI-assisted proof note. This is a different structural sufficient condition for genuine fixed homogeneous shifted-power squarefreeness, requiring no raw or fractionally weighted reciprocal sum of the overloaded native ranks and no global Wieferich count. It allows the total reciprocal mass of the overloaded spectrum to be arbitrarily large. A classical integer prime-factor LIL/Kubilius transfer yields positive LOWER natural density, stronger than the previous log/upper density criterion. The condition on the actual native rank spectrum is not known unconditionally.

Fix a squarefree Fermat color and its exact odd forbidden modulus set B for ±1 or both signs, as in the homogeneous B-free theorem; the same proof works for any fixed even base with the appropriate homogeneous seed. Remove every nonsquarefree modulus by choosing squarefree odd multipliers m. Denote by S the remaining distinct squarefree forbidden moduli (deduplication or primitive reduction both allowed). Ordinary lifted periods have convergent reciprocal mass and may always be placed in the exceptional low-overload subbank below. The remaining S consists of actual native W orders in the fixed color (odd part of tame order).

Let P_1,...,P_t be ANY fixed finite menu of subsets of the odd primes, with
    μ_i(y)=Σ_(l≤y,l∈P_i) 1/l,
    ω_i(b)=#{l|b: l∈P_i}.
Allow both divergent and convergent μ_i(∞). Choose fixed ε>0. Suppose S is the union of a subbank S_0 with Σ_(b∈S_0)1/b<∞, and other ranks b which, for all sufficiently large b, each satisfy either
    ω_i(b) ≥ μ_i(b)+(1+ε) sqrt(2 μ_i(b) loglog μ_i(b))       (1)
for at least one i with μ_i→∞ (use b large enough to make the logarithm positive), or
    ω_i(b) ≥ K_i(b),  K_i(b)→∞                            (2)
for at least one i with μ_i bounded. K_i are fixed functions, not random. Then on a positive LOWER relative natural density of actual odd multipliers m the chosen homogeneous values are genuinely squarefree. More precisely the subset of odd m which are themselves squarefree and satisfy the target shifted squarefreeness has a natural relative density, positive and equal to its exact Haar probability. If the same overload/summability decomposition holds for ALL forbidden moduli including nonsquarefree ones, the full color has natural density, not just its squarefree-multiplier subset.

For the special choice P_1=all odd primes, Mertens gives μ(b)=loglog b+O(1) and (1) follows from the concrete sufficient condition (with any fixed ε>0)
    ω(b) ≥ loglog b+(1+ε) sqrt(2 loglog b · log_4 b)         (3)
for all large squarefree native ranks outside a summably reciprocal subbank (use a slightly smaller ε in (1)). Unlike the entropy-tilt prime-like spectrum criterion, (3) puts NO restriction on the number, multiplicity, or total reciprocal mass of such overloaded ranks. This is a conditional fixed-shift route through arithmetic normality of owner ranks; it is not asserted that actual Wieferich periods satisfy it.

## 1. Upper LIL in the Haar valuation model and positive avoidance

Under odd-integer Haar law, the indicators X_l=1_{l|U} for odd primes are independent Bernoulli with means 1/l. For a fixed P_i put S_i(y)=Σ_(l≤y,l∈P_i)X_l, its mean μ_i(y). If μ_i(∞)<∞, Borel–Cantelli (or finite expectation) implies S_i(∞)<∞ almost surely, so any b satisfying (2) and b|U is bounded for almost every U.

If μ_i→∞, the classical upper bound in the law of the iterated logarithm applies. Here is a short direct proof of exactly what is needed, avoiding any hypothesis on distribution of the subset P_i. For ordered finite prefixes of P_i, with running mean μ and running count S, the process
    M_theta=exp(θ(S−μ)−(e^θ−1−θ)μ),  θ>0,
is a nonnegative supermartingale of initial value 1: each one-step factor has conditional expectation ≤1 by 1+p(e^θ−1)≤exp(p(e^θ−1)), p=1/l. Thus the probability that before mean M the centered count ever reaches level v is at most exp(−θv+(e^θ−1−θ)M), by the elementary maximal inequality (stop at first crossing, or use Ville). Take M_j=λ^j with fixed λ>1 close enough to 1. On the block μ∈[M_j,M_(j+1)), a crossing of (1) with ε'∈(0,ε) requires v=(1+ε')sqrt(2 M_j loglog M_j). Choose θ=v/M_(j+1)→0. The crossing probability is bounded by
    exp[−( (1+ε')²/λ−o(1)) loglog M_j]
       ≪ j^−a
for some a>1 when λ<(1+ε')². This follows by the Taylor bound e^θ−1−θ=(1/2+o(1))θ² and loglog λ^j=log j+O(1). Borel–Cantelli proves almost surely, for all sufficiently large y,
    S_i(y) < μ_i(y)+(1+ε')sqrt(2 μ_i(y) loglog μ_i(y)).     (4)
No assumption on rates of μ_i besides divergence. In fact the same argument gives an upper probability of any crossing after mean M bounded by a negative power of log M. For P_i=all primes this also follows from the classical Hall–Tenenbaum prime-factor LIL; we do not claim the LIL itself is new.

If b|U, then S_i(b)≥ω_i(b); hence (1) and (4), or (2), imply almost surely no sufficiently large overloaded rank b divides U. A finite menu is handled by intersection of probability-one events. For S_0, Borel–Cantelli with P(b|U)=1/b gives almost surely finitely many hits as well. Consequently the probability of at least one rank b∈S with b>T dividing U tends to zero as T→∞: the tail unions decrease to the event of unbounded hits, which has probability zero.

This already gives positive δ after restricting to m squarefree. Let A be Haar event U squarefree on odd prime coordinates, of probability ∏_{l odd}(1−1/l²)>0. Let E_T be avoidance of all squarefree forbidden ranks b≤T, and E'_T avoidance of all b>T. All are decreasing events. E_T has positive Haar probability since setting V_l=0 at its finite prime support suffices. For large fixed T, P(E'_T)>1/2. Harris yields
    P(A∩E_T∩E'_T)≥P(A) P(E_T) P(E'_T)>0.
Justify by finite-coordinate approximations and decreasing limits. Thus actual Haar density target (with squarefree multipliers) is positive. To obtain actual NATURAL density, rather than only logarithmic/upper density, one must additionally transfer the unbounded rank tail to uniform finite integer samples, done next.

## 2. Uniform finite integer transfer via the classical Kubilius vector model

Use the named unconditional Kubilius total-variation theorem for uniform n≤X and independent geometric valuations at primes p≤y, provided y=X^o(1). A primary statement: Tenenbaum, "Crible d'Ératosthène et modèle de Kubilius", https://tenenb.perso.math.cnrs.fr/PPP/EK.pdf ; the precise vector formulation and stronger bound are stated in Ford, "Poisson approximation of prime divisors of shifted primes", Theorem A, https://www.ford126.web.illinois.edu/wwwpapers/Kubiliusshift.pdf , p.2 eqs. (1.1) and Theorem A:
    d_TV((v_l(n))_{l≤y}, independent geom) ≪_ε u^(−u)+X^(−1+ε),
    u=log X/log y.
Only convergence to zero for u→∞ is needed. It remains true conditional on odd n, since the model includes the 2-coordinate, its odd event has fixed probability 1/2, and conditioning both laws on that same positive-probability event multiplies TV error by a bounded constant. No shifted-prime theorem is needed.

For each fixed divergent μ_i select one common slow function u=u(X)→∞ such that y=X^(1/u)→∞ and
    u=o(sqrt(μ_i(y) loglog μ_i(y))) for ALL divergent i.     (5)
Existence is elementary diagonalization: for each integer M large, choose X_M increasing so that for all X≥X_M every such μ_i(X^(1/M))≥M^4 and y≥M (use divergence and finite menu); on X_M≤X<X_(M+1) set u=M. Then u≤μ_i(y)^(1/4) and (5). If there is no divergent μ_i any standard u→∞ slowly suffices. For all primes one can simply take u=(loglog X)^(1/4). Every integer n≤X has at most u distinct prime factors larger than y, since their product is ≤X.

We show
    lim_(T→∞) limsup_(X→∞) P_{odd n≤X}( ∃b∈S, b>T, b|n )=0.        (6)
For S_0, the count of odd multiples of any odd b≤X is ≤O(X/b), with no rounding-overrun (floor(X/b) bounds total multiples), so the tail contribution ≤O(Σ_(b∈S_0,b>T)1/b)→0 uniformly.

For ranks satisfying (2), with μ_i finite, the actual expected total S_i(n,X)=Σ_{l≤X,l∈P_i}1_{l|n} is O(μ_i(∞)) uniformly among odd n by the same multiple bound. Markov gives uniform tail ≤O(μ_i(∞)/inf_(b>T)K_i(b))→0.

It remains to consider divergent μ_i and ranks satisfying (1). For b≤y, the event that some such b>T divides n depends only on prime valuations ≤y. Its actual probability is at most the Haar probability of any corresponding rank b>T dividing U plus o(1) by Kubilius, hence tends to zero in the double limit from §1. For y<b≤X, if it divides n then S_i(n,b)≥ω_i(b), and
    S_i(n,y)−μ_i(y) ≥ ω_i(b)−u−μ_i(y)
       ≥ (1+ε)sqrt(2 μ_i(b) loglog μ_i(b)) + μ_i(b)−μ_i(y)−u
       ≥ (1+ε/2)sqrt(2 μ_i(y) loglog μ_i(y))
for all sufficiently large X by (5) and monotonicity in b. This last event depends only on primes ≤y, and its independent Haar probability tends to zero by (4) or an elementary fixed-time Chernoff bound. Kubilius thus gives o(1) actual probability uniformly for all b>y at once, not a countable union bound. Sum the finite menu and all cases; ranks larger than X cannot divide n. This proves (6).

Finally the odd, squarefree, finite-rank-avoidance set has a natural relative density equal to its Haar probability: its finite residue part is CRT; the additional squarefree condition is approximated by finitely many prime-square exclusions with tail bounded by O(Σ_{p>P}1/p²) uniformly in X (and in Haar). Equation (6) shows the same finite-rank approximation now converges uniformly for the entire infinite rank spectrum S. Therefore odd squarefree multipliers satisfying every actual target exclusion have natural relative density P(A∩B-free)>0. This proves the claimed positive LOWER density for original actual rows in that color. If the full forbidden B, not just its squarefree part, satisfies the overload/summable decomposition, the identical proof omits A and gives full natural relative density. The pure Haar conclusion of §1 alone would give only log/upper density; the Kubilius step is what justifies lower density here.

## Scope

The theorem is a fixed-shift sufficient criterion in terms of prime-factor overload of actual native periods, localized to arbitrary finite prime-coordinate subsets. It imposes no additional analytic hypothesis (Kubilius and Mertens are classical unconditional inputs), but the stated overload/summability condition is unproved for the actual Wieferich rank spectrum of base two. It is deliberately distinct from the previous entropy-tilt criterion, which handles much more numerous normal-order ranks provided a weighted reciprocal bound, and from any varying-shift density argument. No unconditional closure of +1, +3, or factorial shift questions follows.
