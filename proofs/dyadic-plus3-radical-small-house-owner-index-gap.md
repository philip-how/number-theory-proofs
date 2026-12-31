# Sharp small-house gap and conditional owner-index height gap in actual +3 radical fields

31 December 2026. Partial theorem for the real norm-one radical family constructed in the preceding exact discriminant note. It is not a proof that the field is monogenic or that an original square owner cannot occur.

Retain n≥3, m=n−2, A=2^n+3=T z², J=Q√(3T), α=(3+z√(3T))/2, and positive primitive norm-one S-unit u=−α/barα with trace 2+3/2^m, dyadic valuations ±m and log u=O(2^{−m/2}). Let p be an actual exact depth-two owner, p²||A, and assume p>m (in particular p>n sufficient). Let k=p^a for any a≥1, v=u^{1/k}>1, L=Q(v), degree2k. Thus gcd(k,m)=1 and by the prior exact radical depth theorem, relative local order J_P[v] is maximal at EVERY odd prime P of J: away from p it is étale, and at p the shifted polynomial is Eisenstein of degree k because local v_J(u+1)=1 (h=2 unramified J). All assertions below hold along actual rows with log z=o(n), equivalently log T=(1−o(1)) n log2; the numerical lower bounds in terms of T also apply pointwise. This includes subexponential singletons z=p.

## 1. Fourier coefficient and split dyadic lattice constraints

Take any algebraic integer ψ∈O_L and let H=max |σ(ψ)| over all embeddings. Expand uniquely
   ψ=∑_{j=0}^{k−1} a_j v^j, a_j∈J.
The relative basis is maximal at every odd prime as above, so a_j∈O_J[1/2]. At the two split primes P_+,P_- over2, label them with u valuations +m,-m. Each local extension is totally ramified of degree k (gcd(k,m)=1). Since the fractional parts of j m/k are distinct, the K-adic valuations of nonzero terms a_j v^j are pairwise distinct modulo Z; cancellation cannot occur. Integrality forces
   v_{P_+}(a_j)≥−floor(jm/k),   v_{P_-}(a_j)≥ceil(jm/k).
For j=0 this makes a_0 integral at2 as well, hence a_0∈O_J. For every nonzero j≥1, the sum of those valuation lower bounds equals1 (jm/k noninteger), so N_J/Q(a_j) is an even nonzero rational INTEGER; no odd denominator because a_j odd-integral. In the chosen real embedding of J, conjugates of v above it are v ζ_k^r; in its conjugate embedding their moduli are v^{-1}. Inverse finite Fourier transform gives
   |a_j| v^j ≤ H,   |bar a_j| v^{-j} ≤ H,
in particular both coefficient absolute values ≤H u (since v^{k−1}<u), and |N(a_j)|≤H². The latter exact bound follows by multiplying the two sharper Fourier inequalities. The same Fourier bound gives house(a_0)≤H. A nonrational a_0∈O_J has house≥√(3T)/2 by conjugate difference, so a_0 rational integer whenever H bounded and T large.

## 2. Near-minimum house lower bound (unconditional within actual subexponential squarepart rows)

If H≥2 there is nothing to prove asymptotically. For H<2, every nonzero a_j, j≥1, has norm ±2 (by even norm and H²<4). Norm +2 impossible because 3 ramifies in J, a_j is a 3-unit, and its rational norm mod3 must be the square of its residue at the unique prime over3; 2 is nonsquare modulo3. Thus norm is −2. Write a=a_j and ξ=a²/2 (positive norm-one dyadic S-unit). From the exact norm −2, its two dyadic valuations must reach the previous lower bounds: if r=floor(jm/k), they are −r,r+1 for a. Thus d=v_{P_+}(ξ)=−2r−1 odd, |d|≤2m−1. Let g=gcd(m,|d|), odd. The element
   ω=ξ^(m/g) u^(−d/g)
is an ordinary norm-one positive unit (cancel dyadic valuations; ξ,u no odd support). Its class in J^×/J^(×2) is the rational class3: ξ class2, u class3·2^m, hence class 3^(−d/g) · 2^[(m/g)(1−d)], equal3 as d/g odd and 1−d even. The number3 is nonsquare in J since T>1 and 3∤T. Therefore ω≠1, and both ω,ω^{-1} have squareclass3. For ω_*=max(ω,ω^{-1})>1, write ω_*=3b². Since ω_* ordinary unit and (3)=P_3², the element β=3b is integral with norm ±3 and ω_*=β²/3. β nonrational (no rational square norm ±3). Hence its conjugates differ in absolute by at least √(3T); with |β|=√(3ω_*)>√3 and |barβ|<√3, we obtain |β|≥√(3T)−√3. Consequently
   |log ω|≥log T−O(1).
On the other hand, both embeddings of a have magnitudes bounded by H u and norm abs2, so |log ξ|≤log(H²u²/2). Therefore
   log T−O(1) ≤ (m/g) log(H²u²/2) + (|d|/g) log u,
which implies H≥√2 T^(1/(2m)) exp(−O(1/m)) u^{−2}. Along log z=o(n) this is 2−o(1).

Every nonrational integral ψ either has a nonzero j≥1 coefficient, so the above applies if H<2, or lies in J and has house≥√(3T)/2 (much larger). The natural θ=2v is integral by the radical theorem and has house 2u^(1/k)=2+o(1). Hence the minimum house of a nonrational integral element of L tends to 2. No regulator bound is required for this part, and the result is uniform in a.

## 3. Conditional gap for actual-owner-index-free generators

Assume in addition J has no dyadic S-integer of norm −2. An explicit sufficient condition is some rational prime q|T with Legendre symbol (−2/q)=−1: q ramifies in J and a putative element of norm−2 is a q-unit, whose norm residue at q must be a square.

Then along the same subexponential squarepart rows, every integral generator ψ of L with index [O_L:Z[ψ]] not divisible by the ACTUAL owner p satisfies
   house(ψ)≥2√2−o(1).
Proof by contradiction: fix ε>0 and suppose H<2√2−ε infinitely often. The exact bound |N(a_j)|≤H²<8 implies each nonzero j≥1 coefficient has norm among ±2,±4,±6. Norm−2 excluded by hypothesis. Norm+2 and −4 excluded mod3 as above. Thus only +4,±6 remain. We show every coefficient reduces to a rational element mod p in all completions of J above p (and the same rational residue if split).

First note ordinary positive unit regulator R_J≥log(√(3T)−1)=(1/2−o(1))n log2 along these rows: any nontrivial unit with real abs>1 is nonrational, conjugate abs<1, conjugate difference≥√(3T). Since u is primitive modulo signs (previous note), for any positive norm-one dyadic S-unit ξ of valuation d at P_+, if ξ^m u^(−d)=1 then ξ=u^l for integer l and d=lm. Indeed write g=gcd(m,d), positivity gives ξ^(m/g)=u^(d/g); Bézout shows u is an (m/g)-th power unless m/g=1.

For N(a)=+4 let ξ=±a/2 chosen positive (norm1) and d=v_{P_+}(ξ). It is a dyadic S-unit and |d|≤m+1 by the two lower valuation bounds and total dyadic norm exponent2. Because both embeddings of a have absolute values ≤H u and norm abs4, |log ξ|≤log(Hu/2)<(log2)/2−c_ε for sufficiently large n. Thus the ordinary unit ξ^m u^(−d) has real logarithm of abs bounded by m[(log2)/2−c_ε]+(m+1)log u < R_J. It must be1, so ξ=u^l. Hence a=±2u^l. At actual p, u≡−1 mod p, so these residues are rational in both embeddings.

For N(a)=±6 let ξ=a²/6 positive norm1. At 3 the element a has valuation1 at the unique ramified prime, as rational norm contains3 exactly once, so 3 support cancels from ξ; again a dyadic S-unit. Now dyadic valuations of a sum to1, hence are exactly −r,r+1; d=−2r−1 odd, |d|≤2m−1. Bound |log ξ|≤log(H²u²/6)≤log(4/3)+o(1)<(log2)/2. Thus ξ^m u^(−d) is an ordinary positive unit of log abs <R_J and equals1. Primitivity gives d=lm. Since d odd and 0<|d|<2m, m must be odd and l=±1. Then a²=6u^{±1}. With u=α²/(3·2^m) and m odd, its square roots in J are ±2^{(1−m)/2}α for positive exponent, or their reciprocal scaled by6 for negative exponent. These are rational dyadic scalar multiples of α or barα (since α barα=−3·2^m). At owner p, α and barα both reduce to 3/2 (p divides z), so a again reduces to a rational element, same residue in both split components. In fact these square roots have norm −6, but no need for a separate exclusion of +6.

The constant a_0 small is a rational integer as in Section1. Therefore ψ=∑ a_j v^j has rational residue at all primes over the actual p, since v≡−1 in the residue field of its Eisenstein-shift local extension. If J split at p, the two distinct components of O_L/p have residue fields F_p×F_p and ψ has equal residues, so its generated algebra cannot map onto both independently. If J inert at p, the unique component has residue field F_{p²}, and ψ lies in F_p, so cannot generate the residue field. These are exactly the two possibilities as p²||A and p∤T. In either case Z_p[ψ] is a proper suborder of O_L⊗Z_p, so actual p divides its index, contradiction.

The extra local norm condition is explicit and not automatic for every row. No assertion that an actual owner cannot exist, or that the field must have a monogenic generator of low house; the conclusion is a sharp-sized restriction on physical algebraic integer generators, with a conditional larger gap for generators avoiding the actual owner in their index.

---

## Principal dyadic ideal obstruction for low-house actual-owner-index-free generators

31 December 2026. Strengthening of separately pinned radical-root small-house theorem. Same hypotheses: n≥3, A=2^n+3=T z², log z=o(n), m=n−2, J=Q√(3T), α=(3+z√(3T))/2, u=−α/barα positive primitive norm-one S-unit with dyadic valuations ±m. Actual p²||A with p>m, k=p^a, root field L=Q(u^{1/k}) degree2k. Let P_+ be dyadic orientation carrying α (hence u). ε positive fundamental unit of J (norm+1, since ramified3 excludes norm−1).

**Theorem.** Unless BOTH P_+ is principal and ε has squareclass3 in J^×/J^(×2), every integral generator ψ of L with p∤[O_L:Z[ψ]] must have house at least 2√2−o(1). This removes the separate explicit norm−2 impossibility hypothesis from the earlier theorem except for a sharply specified possible class/unit case. No assertion that either case cannot actually occur.

Proof. Fix δ>0 and suppose house H<2√2−δ. Use the earlier Fourier and split-dyadic coefficient argument, ψ=∑_{j=0}^{k−1} a_j v^j, v=u^{1/k}, so a_0 is rational integer for large T; all other nonzero a_j dyadic S-integers with even integral norm abs≤H²<8. Norm+2 and −4 excluded by ramified3 unit-norm square residue. Norm+4 and ±6 coefficients reduce to rational residues at p by the primitive-unit argument in the preceding note. If no coefficient has norm−2, all coefficients reduce rationally (same residue in both split components), v≡−1 mod p, and ψ cannot generate full owner residue algebra, so p divides index. Thus a p-index-free ψ of this house must contain a norm−2 coefficient a=a_j.

Write r=floor(jm/k), so the two dyadic valuations of a are −r,r+1 exactly. Set ξ=a²/2 positive norm-one S-unit, d=v_{P_+}(ξ)=−2r−1 odd with |d|<2m, g=gcd(m,|d|) odd. The ordinary unit ω=ξ^(m/g)u^(−d/g) has squareclass3, as in the preceding proof. Its absolute logarithm is ≥log T−O(1): invert if below1, represent as β²/3 with β integral of norm ±3, then conjugate difference yields β≥√(3T)−√3 in abs. On the other hand Fourier coefficient bounds give
   |log ω|≤(m/g) log(H²u²/2) + (|d|/g) log u
            ≤ (m/g)(log4−c_δ)+o(1).
Since log T=(1−o(1)) m log2, this is impossible if g≥3. Hence g=1.

Let t be the ordinary class order of P_+. The actual α ideal relation (α)=P_3 P_+^m gives t|2m since ramified P_3 has order dividing2. The principal ideal (a)=P_+^(−r) P_-^(r+1) gives t|(2r+1)=|d|. Since d odd and gcd(m,d)=1, t=1. Thus P_+ is principal.

The positive unit ω=ε^j for some nonzero integer j. Because ω has nonsquare squareclass3, j is odd and ε itself has squareclass3. Its regulator log ε then has lower bound log T−O(1) by the same integral norm-three generator argument. The upper estimate for |log ω| with g=1 is (2−δ') log T for some fixed δ'>0 and sufficiently large n, so |j|=1. In particular every possible norm−2 coefficient at this house forces the EXACT primitive basis relation
   ξ^m u^(−d)=ε^±1,
and consequently its dyadic valuation is coprime to m.

These necessary conditions require log z=o(n); no unproved regulator estimates enter. They strengthen the preceding conditional p-index-free generator gap and give a concrete exact relation in its exceptional class/unit case. No contradiction with actual singleton square ownership has been derived.

---

## Exponential and logarithmically sharp house gap for odd-index generators of actual +3 radical fields

31 December 2026. Strengthens the audited small-house theorem by using the dyadic index, not only the actual odd owner in the index. No square-owner exclusion is asserted.

Retain n≥3, m=n−2, A=2^n+3=T z² with T squarefree, D=3T≡1 mod8, J=Q√D, α=(3+z√D)/2, and u=−α/barα>1 norm-one primitive S-unit with dyadic valuations ±m and log u=O(2^{−m/2}). Let p²||A, p>m, k=p^a for a≥1, v=u^{1/k}, L=Q(v), degree2k. Then gcd(k,m)=1. By the earlier exact discriminant theorem the relative basis 1,v,…,v^{k−1} is maximal over J at every odd prime: away from p étale, at p shifted Eisenstein (exact owner depth two). At 2 there are exactly two totally ramified degree-k local fields over Q_2, corresponding to the two split primes P_+,P_- of J, labeled so u valuations are +m,−m. These have residue fields F_2.

**Theorem.** Any integral field generator ψ of L with 2∤[O_L:Z[ψ]] has house H≥(√D+1)/2. Conversely there exists such an odd-index generator with house O(2^{n/2}), with an absolute constant. Thus along actual rows with log z=o(n), the minimum house among odd-index generators satisfies log H=(1/2+o(1)) n log2. In particular every monogenic generator, if any, has exponential house despite the natural integral generator 2v having house→2. We do not assert that the constructed odd-index generator has index prime to other primes.

## Lower bound

Write ψ=∑_{j=0}^{k−1} a_j v^j uniquely, a_j∈J. Odd-place maximality gives a_j∈O_J[1/2]. At either dyadic branch, the fractional parts of valuations of the terms are distinct modulo Z, because k and m coprime. Integrality thus forces every term integral separately:
 v_{P_+}(a_j)≥−floor(jm/k),    v_{P_-}(a_j)≥ceil(jm/k).
For j=0 this makes a_0∈O_J. For j≥1 the dyadic valuations of a_j v^j at BOTH branches are strictly positive whenever the term nonzero: integral and nonintegral fractional part. Consequently the two dyadic residues of ψ are exactly the respective residues of a_0.

Odd index requires Z_2[ψ]=O_L⊗Z_2, hence ψ must separate the two F_2 residue fields (otherwise the image in their product is contained in diagonal F_2). In O_J=Z[(1+√D)/2], an element a_0=(A+B√D)/2 has residues differing by B modulo2, since the two residues of (1+√D)/2 differ by1. Thus B is odd, A is odd by integrality, and
  max(|a_0|,|bar a_0|)=(|A|+|B|√D)/2 ≥(1+√D)/2.
Fourier averaging over the k embeddings above each J embedding gives |a_0|,|bar a_0|≤house(ψ), proving the lower bound.

## Constructive upper bound

Let ω=(1+√D)/2, with distinct residues in F_2 at the two split dyadic primes. Choose j in {1,…,k−1} such that jm≡1 modk, and l=k−j. They are distinct since k odd. Let r=floor(jm/k), r'=floor(lm/k)=m−r−1. We construct coefficients a_j,a_l with precise dyadic valuations (−r,r+1) and (−r',r'+1) respectively and integral away2, with houses O(2^{n/2}).

First handle whichever of r,r' is smaller, say r≤(m−1)/2, exchanging labels if needed. In J_{P_-}=Q_2 choose a rational integer A_0 so β=A_0+ω has EXACT valuation 2r+1: take the required congruence modulo 2^{2r+1}, and choose the one of its two lifts modulo 2^{2r+2} that is not a zero at the next depth. Choose the representative |A_0|≤2^{2r+1}. At P_+ this β is a unit because ω has opposite residue there. Then a_j=β/2^r has dyadic valuations (−r,r+1) and is integral away2. Its house is at most 2^{r+1}+(1+√D)/2^{r+1}, hence O(2^{n/2}) because r≤m/2 and D=3T≤3(2^n+3). Form a_l=u^{-1} bar a_j; its dyadic valuations are (r+1−m, m−r)=(−r',r'+1), it is integral away2, and its house bounded by u times that of a_j, with u uniformly bounded. If r' smaller construct a_l first in the same way and set a_j=u^{-1} bar a_l; the map a→u^{-1} bar a is involutive by norm-one u.

Set
   ψ=ω+a_j v^j+a_l v^l.
It is integral everywhere: at odd primes all coefficients and v integral (v unit), and at2 both nonconstant terms have positive valuations. At P_+, their absolute normalized 2-adic valuations are 1/k and (k−1)/k, respectively; at P_- reversed. Thus ψ−ω is a uniformizer at each of the two degree-k totally ramified local fields. The element ω in each completion of J is a scalar in Z_2, and adjoining ψ is equivalent there to adjoining ψ−ω. A uniformizer of a totally ramified degree-k local extension generates its maximal order over Z_2 (Eisenstein minimal polynomial). In the two components the monic minimal polynomials of ψ have reductions (X−r_+)^k and (X−r_-)^k for distinct r_±∈F_2, so they are relatively prime over Z_2. The Chinese remainder theorem gives Z_2[ψ] equal to the full product of the two maximal local integer rings. Consequently Q(ψ)=L (its local generated algebra already has dimension2k) and its global index is odd.

Finally |σ(v^j)|,|σ(v^l)|≤u, uniformly bounded, so the constructed house is O(2^{n/2}). Combined with lower bound √(3T)/2 and log T=(1−o(1))n log2 this proves the sharp logarithmic exponent. All steps hold for k=p^a arbitrary, no ordinary-to-base-2 condition, and only exact original h=2 and p>m as above. This identifies a genuine dyadic obstruction to small-house monogenic generators, not an obstruction to existence of the original p² owner.