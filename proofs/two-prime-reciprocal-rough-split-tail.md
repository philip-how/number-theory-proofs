# Polynomial-height high-order common contacts at two prime reciprocal labels

December 30, 2026. Conditional on the named independently checked [Dedekind ERH](https://math.mit.edu/~drew/erh/). This supplies a restricted part of the missing native two-prime-label tail in [contact graph order sparsity, §§7–8](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/shifted-power-contact-graph-order-sparsity.md). Unlike the post-plateau argument, it includes actual common native factors (and even ordinary depth-one factors). The logarithmic-index transition is handled by imposing the roughness of the product of the two actual prime labels on a Kummer split-prime sieve. No arbitrary high-prime tail or individual squarefree row is claimed.

**Theorem.** Fix multiplicatively independent coprime positive integers a,b≥2, and ε∈{−1,+1}. For every fixed 0<δ<2/9, among pairs of primes r,t∈[N,2N], the number admitting any actual common prime p∤2ab of a^r+εb and b^t+εa with
    d=ord_p(a)>N,     p≤N^(2+δ)
is o(N²/log²N). In particular this counts all such actual common p² witnesses, regardless of their native depths. The same result holds for arbitrary further depth conditions at those primes. It does not yet give the full two-prime-label common-gcd total-variation law: common p>N^(2+δ), and depths with a large true lifted order but small tame order (the post-plateau case already addressed in the cited note), must be considered separately.

## 1. Exact reciprocal identity and split-prime input

All labels are odd for large N. Put b_*=−εb. Actual common contact gives a^r=b_* modp and b_*^t=a modp. Consequently d|rt−1, and write
    k=(p−1)/d,    λ=(rt−1)/d,    rt=1+λ(p−1)/k.             (1)
Both k,λ are positive integers. The case k=λ is impossible since it would give rt=p. If d>N, at most one pair of labels in [N,2N] is possible for each p: each original base has its target in a unique phase residue modulo its order d (the signed bases generate the same cyclic group). Use primes and omit coefficient support throughout.

We use the smoothed complete-split estimate of [all-rank index frontier, §1](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/all-rank-native-reciprocal-index-frontier.md), with
    K_k=Q(ζ_k,a^(1/k),b_*^(1/k)).
For p∼P (dyadic), the count of split primes is
    O_(a,b)(P/[k²φ(k)log P]+√P),                         (2)
uniformly for k≤P^C with arbitrary fixed C, under named ERH. Indeed [K_k:Q]≫k²φ(k), root discriminant log O(log(2k)) and the split-prime smoothed bound were established there, including sign choice. All actual providers split in K_k because p=kd+1 and both a and b_* lie in the order-d subgroup of F_p^×. We also use the elementary rank-two short relation inventory from [the reciprocal-tail note](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/dyadic-plus3-joint-reciprocal-square-log-tail.md): distinct p≥P with joint tame group order≤D have count O_(a,b)(D^(3/2)/log P). The product over all nonzero signed relation vectors of size O(√D) has nonzero numerator and log O(D^(3/2)), since each p has such a vector by pigeonhole and costs log P. No upper prime cutoff is needed in this latter bound.

## 2. Small primes, short tame orders and large index

Write T=log N. Fix e.g. B=3. Because of the one-pair-per-prime fact, all p≤N²/T^B cost O(N²/T^(B+1))=o(N²/T²). Hence below assume p≥N²/T^B, so log p≍T. Choose a small fixed ζ>0 with 3δ/2+ζ<1/3. All remaining primes with d≤N^(4/3−ζ) cost O(N^(2−3ζ/2)/T)=o(N²/T²) by the tame order inventory, counting primes over the entire remaining height range at once.

For the remaining d>N^(4/3−ζ), the index is ≤N^(2/3+δ+ζ). Choose fixed A>1, e.g. A=3. First dispose of k>T^A. For a fixed k every candidate p≤4kN²+1 by d|rt−1 and r,t≤2N. Summing (2) over dyadic P in the range N²/T^B≤P≤min(N^(2+δ),5kN²) gives total main count ≪N²/[kφ(k)T]. Indeed log P≍T and the sum of P is dominated geometrically by 5kN². Sum over k>T^A and use Σ_(k>K)1/(kφ(k))≪1/K (the elementary mean bound for k/φ(k) then partial summation). The result is O(N²/T^(1+A))=o(N²/T²). The error over every k up to N^(2/3+δ+ζ) and O(T) prime dyads is
    O(N^(5/3+3δ/2+ζ) T)=o(N²/T²).
This proves the entire large-index deletion; no special factorization of k is assumed.

In the remaining range k≤T^A we have also λ≤C k T^B≤C T^(A+B), since by (1) λ=k(rt−1)/(p−1). Moreover p≤5kN², so the remaining height range occupies only O(log T) dyads.

## 3. Small index: ordinary integer graph sieve

Fix 0<a_0<1, for example a_0=1/2. For k≤T^a_0 bound the prime pairs obeying (1) even without Kummer splitting. For fixed prime r and fixed k,λ, necessarily gcd(r,λ)=1 because λ|rt−1. Write t=t_0+λj with rt_0≡1 modλ. Then t and p are linear integer forms in j:
    t_0+λj,    1+k(rt_0−1)/λ+kr j.
Their cross determinant is λ−k≠0. The variable runs over an interval of length O(N/λ+1), with log length ≍T for polylogarithmic λ. Except for primes dividing 2 k λ r(λ−k), the two forms each have a distinct root and hence forbid exactly two residue classes. The standard two-dimensional Selberg upper sieve (e.g. the precise quadratic-weight expansion and singular-factor bound in [native first-phase two-marker mass, §5](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/native-first-phase-two-marker-mass.md)) gives
    O(N/(λ T²) (log T)^C)
such j with both forms prime. The omitted-prime inverse product is at most (log T)^C uniformly: the integer 2 k λ r(λ−k) is N^{O(1)}, split prime factors at log N and use Mertens below, while above that split their number is O(T/log T). One may use a fixed sufficiently small power of N as sieve level; squared weights are polynomially bounded in their support, and the ordinary lattice rounding term is then a power saving. Both t,p exceed that level. This is an upper bound only, not an assumption of a prime-pair asymptotic.

Sum over O(N/T) primes r, λ≤C T^(A+B) using Σ1/λ=O(log T), and k≤T^a_0. The result O(N² T^(a_0−3)(log T)^C)=o(N²/T²). In particular the small index count is independent of actual order-distribution assumptions.

## 4. The logarithmic transition: splitting plus a rough reciprocal product

It remains to treat T^a_0<k≤T^A. Fix k,λ and one prime dyad P. The integer
    F(p)=1+λ(p−1)/k
equals rt at every genuine hit. Since both labels are primes ≥N, F(p) has no prime factor <N. We sieve this roughness among split primes of K_k, all of which satisfy p≡1 modk.

Let f be squarefree with all prime divisors avoiding 2ab kλ(λ−k). For split primes, the condition f|F(p) is the single nonzero unit residue p≡1−kλ^(-1) modf (inversion is legitimate because gcd(f,kλ)=1 and the residue is a unit since gcd(f,λ−k)=1). The fields K_k and Q(ζ_f) have trivial intersection: K_k is unramified at all primes dividing f, whereas their inertia groups generate the entire Galois group of the squarefree cyclotomic field. Thus Frobenius is the single conjugacy class (identity, specified automorphism of Q(ζ_f)) in the direct product Galois group of the compositum. This gives exact main density 1/([K_k:Q]φ(f)), and we use the general conjugacy-class Chebotarev estimate under the same named Dedekind ERH, not a splitting formula for a nonidentity class. Namely [Grenié–Molteni, An explicit Chebotarev density theorem under GRH, Thm. 1.1](https://sites.unimi.it/molteni/research/papers-pdf/44-molteni-An_explicit_Chebotarev_density_theorem_under_GRH.pdf) on rational primes, with elementary partial summation and prime-power removal, gives
    # {p∼P split in K_k: f|F(p)}
      = (li(2P)−li(P))/([K_k:Q]φ(f)) + O(√P (log P)^C).    (3)
For clarity, the theorem bounds the Chebyshev-function error after multiplication by |G|/|class| by √P times O(log P log|disc|+[L:Q] log²P) plus terms no larger in our polynomial degree range. Here class size is 1, and the log root discriminant is O_(a,b)(log(2kf)) by the fixed Kummer bound and cyclotomic compositum; divide by [L:Q] and apply partial summation. One could also use a cruder polynomial-in-degree error and reduce the small fixed sieve level below. In our use k is polylogarithmic, f≤N^c for a fixed small c, and log P≍T uniformly.

Take Selberg weights on squarefree divisors h≤D0=N^η supported on primes ℓ≤z=D0^(1/C0) avoiding 2abkλ(λ−k), with η>0 a sufficiently small fixed constant, C0 fixed large. No genuine rt is lost by this roughness sieve. Equation (3) gives dimension-one local mass g(ℓ)=1/(ℓ−1). The usual Selberg denominator is at least a fixed proportion of the full product ∏_(ℓ≤z good)(1−g(ℓ))^(-1): normalize the Euler product, whose weighted mean log h is O(log z), and apply Markov by choosing C0 large. Mertens therefore gives inverse denominator ≪(log T)^C/T, since all omitted primes divide the integer 2abkλ(λ−k) of at most polylogarithmic size in N, with λ≠k. The standard bounded upper weights (or the explicit estimate |λ_h|≤h from the same Selberg formula) in the squared expansion cost at most D0^4 factors in the error; any larger fixed power is harmless by decreasing η. It follows that per fixed k,λ,P the genuine rough split-prime count is
    O( P (log T)^C/[k²φ(k)T²] + N^(4η) √P T^C ).        (4)
This uses only the actual roughness of two prime labels, not any guessed wild-digit distribution. 

For fixed k,P at most O(kN²/P) positive λ can occur by (1) (if the bound is <1 there is no candidate). Summing the main term of (4) over this menu gives ≤O(N² (log T)^C/[kφ(k)T²]). Then sum k>T^a_0 using the reciprocal totient mean bound, and O(log T) prime dyads in this polylogarithmic-index range. This is o(N²/T²). The error multiplied by the entire polylogarithmic k,λ,P menu is O(N^(1+4η) T^{C'}) because P≤5 T^A N²; choose η<1/8. It too is o(N²/T²). 

Together §§2–4 prove the theorem. Since all prime contacts are genuine and d>N makes each p belong to at most one pair, this controls actual exceptional prime tuples rather than formal reciprocal mass. The argument does not require native depths beyond the first, so native common square contacts in the stated polynomial height/order band are certainly deleted. Common primes outside the height bound and singleton primes confined to one of the two rows are not controlled. No fixed-shift squarefree infinitude is established.

## Structured larger-height extension (same named ERH)

The main theorem's unrestricted polynomial cutoff can be extended on a sizable structured residual-index sector. Fix 0<δ_0<1 and A>3. On each prime dyad
    N^(2+δ_0) ≤ P ≤ N^(3−δ_0)    (empty range allowed),
put T=log N and
    Y=√P T^A/N,       Z=N²/(√P T^A).
Assume a genuine common prime p∼P, d=ord_p(a)>N, residual index k=(p−1)/d, admits any integer divisor m|k with Y≤m≤Z. Then on density-one pairs of prime labels r,t∈[N,2N] no such p exists, uniformly over all the indicated dyads. In particular this deletes every such p with
    P^+(k) ≤ c N³/(P T^(2A))
for a sufficiently small fixed c>0.

Proof. Every actual k-provider splits completely in K_m for every m|k. Sum the smoothed split estimate (2) over ALL integers Y≤m≤Z. The degree-tail sum Σ_(m≥Y)1/[m²φ(m)]≪Y^(−2), from the elementary mean bound for m/φ(m), yields per prime dyad count
    O(P/(Y² log P)+Z√P)
      = O(N²/T^(2A+1)+N²/T^A).
There are O(T) dyads, so the total is o(N²/T²), and each p can contribute at most one actual prime tuple because d>N. For the smoothness sufficient condition, (1) gives k≥(P−1)/(4N²)≫P/N²≫Y uniformly since P≥N^(2+δ_0). Greedily multiply prime factors of k with multiplicity until their product first reaches Y. The result lies in [Y,Y P^+(k)], inside [Y,Z] when P^+(k)≤c Z/Y. Here Z/Y=N³/(P T^(2A))→∞ uniformly in the upper polynomial range. Thus the required divisor always exists. Such sectors complement the arbitrary k theorem; no conclusion for a large residual index having no balanced divisor. 

Finally, the high prime range log p≫T f(N) for any f(N)→∞ is already negligible unconditionally in this high-order two-label tail: charge one log p per p to the product of the first-edge actual values over prime labels r∈[N,2N], whose log is O(N²/T). This yields at most O(N²/[T² f(N)]) implicated tuples. The new structured extension controls some of the remaining range between polynomial heights 2+δ and 3−δ_0. Generic unstructured indices at intermediate prime heights (notably p between the unrestricted polynomial endpoint and an arbitrarily slowly superpolynomial cutoff) still prevent a full native common-gcd law or an individual squarefree-infinitude assertion.

## Corollary: truncated-prime full-depth common gcd law on independent prime labels

Under the same named ERH, fix δ∈(0,2/9) and put P_N=N^(2+δ). Let A_N be the actual common gcd of the two reciprocal signed rows at independent uniform prime labels r,t∈[N,2N], with primes dividing 2ab omitted. Let A_N^{≤P_N} retain all depths at rational primes p≤P_N, dropping the larger primes completely. Then A_N^{≤P_N} converges in total variation to the finite prime-Haar common gcd A_∞ of the reciprocal graph (independent Haar unit exponent coordinates), with the fixed coefficient primes omitted. Thus this includes arbitrary native plateaux and ordinary first layers, not just the post-plateau excess. No untruncated full-depth law for prime-label reciprocal pairs is asserted.

Here is the deduction, using the checked layer inventory and prime-Haar screen proof in [contact graph order sparsity](shifted-power-contact-graph-order-sparsity.md), §§7–8. At every supported p^h put D_{p,h}=ord_{p^h}(a²); both reciprocal base orders are between D_{p,h} and 2D_{p,h}, since the actual supported signed relation in both directions makes the squared bases generate the same cyclic subgroup. The inventory Σ_{supported,D_{p,h}≤Y} log p ≪Y^{3/2} holds by the two-generator monomial box. At a fixed support layer the two prime-Haar coordinates hit only if their individual phase residues are units modulo the respective orders, and then the joint probability is the reciprocal product of the two totients. Thus the limiting Haar log-weight tail over D>Y is O(Y^{-1/2}(loglog(Y+3))²) by dyadic summation, proving the limiting gcd is finite almost surely. 

For the empirical prime labels and Y<D≤√N, apply Brun–Titchmarsh to both reduced classes exactly as in the low-order part of §7; the same tail bound holds. For √N<D≤N use the integer count of each residue class, divided by the prime count ≍N/logN, giving total log-weight O(N^{-1/4}(log N)²)=o(1). These two portions of the §7 proof do not require three edges. They bound the probability of any such shared layer by the log-weight divided by log 3.

For genuinely high D_{p,h}>N, if the tame order d=ord_p(a) exceeds N and p≤P_N, the main theorem in this note deletes the entire actual common prime at once on all but o(1) of pairs, irrespective of h. Otherwise d≤N, so D_{p,h}>N necessarily lies beyond the native plateau (the square of a has tame order at most d). The high post-plateau probability tail is o(1) by the checked two-prime-label §8 of the graph proof. Thus no shared primitive prime-power layer with D>N and p≤P_N occurs outside o(1) probability.

For each fixed Y the low-order product of actual shared layers with D≤Y is a finite-period function, because the inventory implies only finitely many such layers exist. All its primes lie below P_N for sufficiently large N. PNT in fixed reduced residue classes therefore gives total-variation convergence of this fixed truncation to its prime-Haar counterpart. The probability that dropping layers above Y changes either the empirical truncated-height gcd or the limiting Haar gcd is O(Y^{-1/2}(loglog(Y+3))²)+o(1), by the tail bounds just proved. First send N→∞ then Y→∞. This proves the asserted total-variation convergence, with no claim of convergence of its log mean. The remaining obstacle to the untruncated law is the occurrence of actual large common primes above the polynomial height cutoff; the structured extension deletes the additional specified sectors but not all such primes.

The polynomial-height full-depth gcd law also has convergence of every fractional logarithmic moment of fixed order 0<z<1/3. To check this, take a_0=1/2 and A=B=3 in the high-order reciprocal count. That proof quantitatively bounds the probability of any shared p≤P_N with tame d>N by O(T^(−1/2)(log T)^C), T=log N: the small-index graph and intermediate-index rough sieve give this bound, and all the remaining pieces are smaller. Let W_N be the log mass of the common gcd contributed by these high tame-order primes up to P_N, including their complete actual multiplicities. Each such prime has at most one actual label pair in the sampling window even at depth one, and its entire common depth is bounded by its depth in the corresponding first-edge value. Charging distinct primes to the product of first-edge values over all prime labels gives Σ_{r,t} W_N(r,t)=O(N²/T). Dividing by the sample size ≍N²/T² yields E W_N=O(T). Hölder therefore gives
    E(W_N^z) ≤ (E W_N)^z Pr(W_N>0)^(1−z)
       ≪ T^{(3z−1)/2} (log T)^{C(1−z)}=o(1)
for every fixed z<1/3. No higher actual log moment is asserted by this argument.

The high-order layers with small tame order are post-plateau and have vanishing ordinary mean by the cited §8 high-order estimate. The intermediate-order empirical tail and the Haar tail of the preceding proof tend to zero in ordinary log mean as Y→∞, uniformly in the indicated double limit. They therefore also tend to zero for the z-th log moment, by concavity. Apply |x^z−y^z|≤|x−y|^z for nonnegative x,y and z∈(0,1), and convergence of the fixed finite-period truncation (bounded log mass). Sending N→∞ then Y→∞ gives convergence of E[(log A_N^{≤P_N})^z] to E[(log A_∞)^z]. This is a fractional-moment strengthening of the truncated-height law only; it still neither bounds the omitted larger-prime contribution nor proves unrestricted mean convergence.

## Full-height common repeated-part law under rational abc (no ERH required)

For the same coprime multiplicatively independent a,b≥2 and fixed sign ε, let r,t be independent uniform prime labels in [N,2N]. Let A_N be the actual common gcd of a^r+εb and b^t+εa, with primes dividing 2ab omitted. Define its repeated part
    R_N=A_N/rad(A_N)=∏_p p^(h_p−1)_+,  h_p=v_p(A_N).
Assume classical rational abc; in particular the standard named checked rational abc comparator implies the needed qualitative radical deficit for each fixed shifted family. Then R_N over **all prime heights and all actual depths** converges in total variation to the corresponding finite repeated part R_∞ of the prime-Haar reciprocal gcd. No Dedekind ERH or polynomial prime-height truncation is needed for this statement. Equivalently the full joint law of the common repeated prime factors (including multiplicities of the excess layers) converges. This is a shared-square law, not a law of individual row squarefreeness, and it omits the ordinary first valuation layers of common factors.

Proof: low and middle supported layers with true squared-base order D=ord_(p^h)(a²)≤N are treated exactly by the layer inventory and prime-Haar estimates in the preceding corollary (or [contact graph order sparsity, §§7–8](shifted-power-contact-graph-order-sparsity.md)). Removing the h=1 layers only reduces their tails, so the empirical and Haar probability tails over Y<D≤N vanish in the same double limit. Fixed finite layer truncations converge by the PNT in fixed reduced classes. In particular the limiting repeated part is almost surely finite.

For every p that appears in ANY actual shared higher layer with h≥2 and D>N, take its smallest such depth h_0 (this may simply be the larger of 2 and the first depth of order >N). The layer at this depth has unique phase classes for both original bases modulo their true orders, each at least D>N. Hence it occurs at at most one pair of labels in the length-N sampling window. All deeper supported layers are nested in that pair. Moreover D≤p^{h_0} and h_0≥2, so the pair has at least
    (h_0−1)log p ≥ h_0 log p /2 ≥ (log N)/2
in its repeated log mass at p. Charge that amount (or its full common excess if desired) to the actual repeated log mass of the first-edge row at that labelled r. Distinct p are charged independently and never exceed that row's actual radical deficit, because each is charged to at most one pair and one source row.

Classical rational abc gives uniformly along fixed a,b,ε
    log(|a^r+εb|/rad(|a^r+εb|))=o(r).
Indeed normalize any bounded fixed coefficient gcd out of the additive triple; with fixed support of the first two terms, the abc inequality with arbitrarily small fixed exponent slack bounds the radical deficit by an arbitrarily small fixed multiple of r for all sufficiently large r. In the present coprime setting no normalization beyond signs is needed. The sum of these deficits over the O(N/logN) prime source labels is o(N²/logN). Dividing by (logN)/2 gives o(N²/log²N) primes charged, hence o(N²/log²N) tuples with any such high repeated layer. This proves the required vanishing probability tail without any bound on the largest p, without a native versus ordinary distinction, and without any claim about a single-family owner.

Finally the difference between R_N and its fixed-order truncation to layers h≥2 with D≤Y occurs with probability bounded by the low/middle inventory tail plus o(1), and the analogous Haar tail tends to zero. Apply the finite-screen convergence, first N→∞ and then Y→∞, to get total variation as asserted. In particular for every fixed criterion depending on the common repeated part, including absence of any common prime square outside the coefficient support, its prime-pair frequency converges to the exact prime-Haar probability. We do not assert that this probability of absence is positive for every fixed signed pair; that is a separate compatibility question. No log-moment bound for the high repeated tail follows from qualitative abc alone. The ordinary common first layers do not contribute to the radical deficit, so this argument does not remove the high-height obstruction to the complete common-gcd law.
