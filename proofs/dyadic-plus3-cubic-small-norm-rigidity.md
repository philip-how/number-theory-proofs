# Small-norm rigidity, different class order and monogenicity in the cubic +3 family
28 December 2026. AI-assisted proof; no priority claim. This is a genuinely global restriction of early square owners, not an exclusion of arbitrary such owners.

Use the [earlier exact cubic field](dyadic-plus3-cubic-conductor-owner-transfer.md) M for A=2^n+3=T z², n=3k+u, u in {0,1,2}, k>=1. Let θ solve θ³+Hθ+K=0, H=9*2^(k+u), K=18*2^u. Put ε=1+2^(k-1)θ, real ε in (0,1), norm1. The identity
  (-θ)^3=K ε
holds exactly. The discriminants established previously give
  J=[O_M:Z[θ]]=3z,6z,24z respectively for u=0,1,2.
The constants below are absolute except thresholds depending on fixed δ>0.

## 1. Exact small-norm classification

Fix δ>0. For sufficiently large k, for any nonzero algebraic integer α∈O_M of absolute norm m=|N(α)| satisfying
  J³ m <= 2^((1-δ)k),
one has
  α = r θ^j for some r∈Q^× and j∈Z.
In particular all valuations of m at rational q>3 are divisible by 3. More strongly, its principal ideal has at any q>3 the same valuation pattern as a rational number: for each prime P over q, v_P(α)=e(P/q) v_q(r), since θ has norm supported at 2,3 and therefore is a unit at every P over q>3.

Proof. Let θ_0<0 be the real root and θ_+,θ_- the complex roots. From |θ_0|(H+θ_0²)=K one gets c 2^(-k)<=|θ_0|<=C 2^(-k), uniformly in u. The complex roots have Re θ_+=-θ_0/2, product θ_+ θ_-=H+θ_0², so |Im θ_+|=sqrt(H+3θ_0²/4) is bounded above and below by absolute constants times 2^(k/2). All differences between distinct θ_i are similarly comparable to 2^(k/2).

First multiply α by a power of ε to make log_2|α_real| belong to the interval centered at zero of length R=-log_2 ε=3k+O(1). Since log_2|θ_0|=-k+O(1), a further multiplication by θ^j for j in {-2,-1,0,1,2} brings the real log to [-k/2-O(1), k/2+O(1)] (choose nearest integer to its current log divided by -log_2|θ_0|, with sign chosen to reduce). If j is negative, multiply also by K^(-j) to restore integrality, because K/θ=-(θ²+H) is integral. This extra factor is bounded by K² absolute (K<=72), and the absolute norm changes by at most K^4. Denote the resulting algebraic integer by α', absolute norm m'<=C m. Its real embedding magnitude A0 satisfies
  c 2^(-k/2)<= A0 <= C 2^(k/2),
and complex embedding magnitude A1=sqrt(m'/A0)<=C sqrt(m) 2^(k/4).

Write α'=(a+bθ+c0 θ²)/J for integers a,b,c0, using J O_M⊂Z[θ]. By Vandermonde interpolation of the quadratic polynomial at the three roots,
  |c0| <= C J(A0+A1)/2^k
        <= C(J 2^(-k/2)+J sqrt(m) 2^(-3k/4)).
Indeed the denominators of the leading interpolation coefficients are (θ_i-θ_j)(θ_i-θ_l), of magnitude comparable to 2^k. Under J³m<=2^((1-δ)k), the first summand is at most C 2^(-(1/6+δ/3)k), and the second at most C 2^(-(1/4+δ/2)k) since J sqrt(m)<=sqrt(J³m). Thus c0=0 for sufficiently large k.

Now the imaginary part gives |b|<=C J A1/2^(k/2)<=C J sqrt(m) 2^(-k/4). Hence |b θ_0|<=C J sqrt(m) 2^(-5k/4)=o(1). If a=0, then α' is a rational multiple of θ. If a≠0, the integer a and last bound imply A0>=1/(2J). Consequently A1<=C sqrt(Jm), and the imaginary bound sharpens to
  |b| <= C J^(3/2) sqrt(m) 2^(-k/2) <= C 2^(-δ k/2) < 1.
Thus b=0 and α' is rational. Finally the transformations from α to α' use powers of ε, θ, and rational K, and ε=(-θ)^3/K, so α is rational times an integer power of θ. This proves the classification.

No need for ε to be fundamental: its explicit unit powers suffice for reduction. No assumption z=p or m a prime power; pointwise norm threshold is J³m, with J comparable to z. The result does not classify large-norm elements above that threshold.

## 2. Actual erased owner ideal class order lower bound

Let q>3 be any actual prime dividing A (even or odd valuation). The cubic local factorization has a degree-1 simple component and a distinct quadratic component, hence at least two prime ideals over q in M. Let P be any one of these prime ideals with residue degree f=1 or2, and t its ordinary ideal-class order. If P^t=(α), then α is integral and |N α|=q^(ft). If J³ q^(ft)<=2^((1-δ)k), section 1 forces α=r θ^j. But θ is a unit at every prime over q, so the valuations of α at all primes over q are proportional to their respective ramification indices. This cannot equal the valuation pattern of the single prime ideal power P^t, since there is another prime over q and t>0. Therefore necessarily
  3 log_2 J + f t log_2 q > (1-δ) k.
In particular for a singleton exact square owner z=p, J<=24p,
  t > ((1-δ)k-3 log_2(24))/(f log_2 p)-3/f.
For any actual early owner p polynomially bounded in n and singleton z=p, t≫ n/log n for EVERY prime above p. This is a genuine exact nonlocal class-order lower bound applying even when p's class order is divisible by 3. More generally z subexponential and q subexponential gives t tending to infinity if q is sufficiently small relative to n.

Even without splitting of q, the norm consequence of section 1 says if an ideal P of norm q^f has order t with J³q^(ft)<=2^((1-δ)k), then 3 divides f t, for any q>3. The stronger lower bound above uses the actual simple+quadratic factorization to rule out all principal powers below the height threshold.

More generally no fractional ideal relation among primes over q with a nonrational valuation pattern can be small under section 1: multiply by a rational q-power to make every valuation nonnegative, then apply the integral statement. For example, if actual erased owner p splits completely in M, with primes P1,P2,P3, then the (L+1)^2 classes [P1]^a [P2]^b, 0<=a,b<=L, are pairwise distinct whenever J³ p^(3L)<=2^((1-δ)k). If two coincide, differences d1,d2∈[-L,L]; multiply fractional relation by p^M, M=max(0,-d1,-d2), to get principal integral norm p^(d1+d2+3M), exponent at most 3L. Rigidity forces equal valuations on all three primes, hence d1=d2=0. Thus an actual split owner gives an explicit two-dimensional class packing of scale n/log p (in polynomial p regime). No assertion of true asymptotic group rank, only bounded-relation exclusion.

## 3. Fixed 2/3 class consequence

When u=0,1, 2 and3 each totally ramify in M with primes P2,P3, class orders dividing3. The principal ideal of θ is P2^(u+1) P3^2 (Norm θ=-2^(u+1)3²). If J³*3<=2^((1-δ)k) (in particular subexponential z), neither P2 nor P3 can be principal: a generator of norm 2 or3 would by section 1 have norm equal to |r|³ K^j, whose pair of 2-/3-adic valuations modulo3 is j(u+1,2), and neither (1,0) nor (0,1) is such a pair because u+1∈{1,2}. Hence their classes each have exact order3 and the θ relation shows they generate the same C3 subgroup, in particular 3 divides h(M). Combined with the [everywhere-unramified quadratic construction](dyadic-plus3-unramified-quartic-class-character.md), h(M) is divisible6 for sufficiently large n=0,1 mod3 and subexponential z.

For u=2, P3 principal because θ/2 is integral globally and has ideal P3² (norm -9); P3³=(3) gives a generator P3. At 2 the field splits as a simple and an unramified quadratic component, and θ=2y with y unit locally. The same principal-power rigidity applies at 2 after accounting for θ's valuation equal to the rational 2 at both components: α=rθ^j has equal valuations at the two primes over2, so neither single prime ideal power can be principal in the small norm range J³ 2^(f t)<=2^((1-δ)k). This forces dyadic class order ≫n for subexponential z in u=2.

## 4. Remaining gap

The actual owner p ideal class order and local class packing are now quantitatively large, not merely a nontrivial ray condition. However the cubic class number itself can be exponentially large in n (field discriminant ~2^n/z²), so the class-order lower bound does not contradict known upper bounds. Need a genuinely independent relation forcing a small class order or small principal relation for actual p, rather than further local index/character conditions. The explicit ε±constants principal norm relations include large cofactor T and fall well above the small-norm threshold; no elimination of T found. No generic singleton owner exclusion, no squarefree-infinitude claim.

## 5. Different class order and nonmonogenicity forced by actual small square part

Let R=Z[θ] and let f=(R:O_M) be its conductor, an O_M ideal. A standard trace-dual identity gives
  f = F'(θ) D_M^{-1}
as fractional O_M ideals, where F is the defining monic cubic and D_M is the maximal different. For completeness, the trace dual R^vee is F'(θ)^{-1}R. Then x O_M⊂R iff (x/F'(θ)) O_M⊂R^vee, which by definition of trace dual and the inclusions 1∈R⊂O_M is equivalent to Tr((x/F'(θ)) O_M)⊂Z, i.e. x/F'(θ)∈D_M^{-1}. Thus [f]=[D_M]^{-1}. Also N f=J² since |N F'(θ)| is |disc F| and N D_M=|disc M|.

At any actual prime p>3 with v_p(A)=h>=2 and a=floor(h/2)>=1, R_p=Z_p×(Z_p+p^a O_Q) in the local simple+quadratic decomposition. Its conductor is the full unit ideal at the simple component and p^a O_Q in the double component. This valuation pattern is not proportional to the valuations of rational p. If f^t is principal, its generator has norm J^(2t). Section 1 would force rational valuation patterns at every q>3 if J^(3+2t)<=2^((1-δ)k), contradiction at p. Thus, whenever z>1, the different class order satisfies
  t=ord([D_M])=ord([f]) > ((1-δ)k/log_2 J-3)/2
for k sufficiently large. In particular whenever J^5<=2^((1-δ)k), any z>1 forces [D_M] nonprincipal. Hence the cubic field M is not monogenic: if O_M were generated as an order by a single integral element, its different would be principal by the monogenic trace-dual formula. For actual singleton p polynomially bounded in n this proves a different class order ≫n/log n, and gives an explicit obstruction to monogenicity. It is not an assertion that M was otherwise expected to be monogenic.

## 6. Exact monogenicity equivalence in n=1 or2 mod3 (within the small-index range)

When u=1, the integral element β=θ²/6 satisfies
  β³+3*2^(k+1)β²+9*2^(2k)β-6=0.
Indeed if θ³+Hθ+K=0, θ² has polynomial X³+2H X²+H² X-K², so scaling by 6 yields the displayed monic integer polynomial. Its degree is 3 (θ² nonrational, since otherwise θ would have degree <=2). Furthermore disc(θ²)=disc(θ)*K², because each difference of squared conjugates introduces θ_i+θ_j=-θ_l and the product of squares of these is K². Hence
  [O_M:Zβ]² = J²*K²/6^6 = z²
using J=6z,K=36. Thus [O_M:Zβ]=z.

When u=2 let y=θ/2, integral with polynomial y³+9*2^k y+9, index 3z. The element β=y²/3 satisfies
  β³+6*2^k β²+9*2^(2k)β-3=0.
The same discriminant transformation gives index²=(3z)²*9²/3^6=z². Thus again [O_M:Zβ]=z.

Consequently for u=1,2 and z=1, M is monogenic, with explicit β generator. For z>1 satisfying J^5<=2^((1-δ)k) and k large, section 5 proves M nonmonogenic, even though the defining β has exact index z. In this subexponential (or more generally sufficiently small exponential) square-part regime for n=1,2 mod3, monogenicity of the cubic field is equivalent to squarefreeness of the actual row A. This is a genuine pointwise arithmetic equivalence, not a proof of squarefreeness: existing monogenicity of trinomials by checking squarefree discriminants would simply be circular.

For u=0 and z=1, J=3 and conductor norm 9. Section 1 prevents an element of norm 9 because its 2-/3-adic valuation vector modulo3 is (0,2), not a multiple of the θ norm vector (1,2). Therefore [D_M] nonprincipal and M nonmonogenic even in this squarefree case for sufficiently large k. Equivalently the conductor is P3² and the earlier class argument gives order3. For u=0, z>1 under the same small-index threshold, section 5 also proves nonmonogenicity.

No generic owner exclusion from these equivalences without independent monogenicity evidence. They do isolate an exact arithmetic field-theoretic property equivalent to the original squarefree condition in the specified residue classes and small-square regime.


## 7. Stronger conductor class-order and monogenicity threshold inside Z[θ]

As before n=3k+u (k>=1, u=0,1,2), A=T z², θ³+Hθ+K=0 (H=9*2^(k+u), K=18*2^u), R=Z[θ]⊂O_M, J=[O_M:R]=3z,6z,24z, and ε=1+2^(k-1)θ, norm1 unit with (-θ)^3=K ε. The conductor f=(R:O_M) lies inside R itself, and equals F'(θ)D_M^(-1) for the maximal different D_M by the trace-dual identity. N f=J², [f]=[D_M]^(-1).

### Restricted-order norm rigidity has no index factor

The proof of the earlier small-norm theorem applies with J_eff=1 whenever α∈R (rather than arbitrary O_M). Indeed multiplying by the explicit unit ε^j preserves R also for negative j, since ε is an algebraic unit with integer monic minimal polynomial of constant term -1, so ε^(-1)∈R. Multiplying by θ^j for bounded j and clearing denominator K powers likewise stays in R because K/θ=-(θ²+H)∈R. Thus in the reduced archimedean regime, α'=a+bθ+cθ² with integer coefficients and no denominator. The same Vandermonde/imaginary argument gives α=r θ^j whenever |N α|<=2^((1-δ)k), for any fixed δ>0 and k sufficiently large.

If z>1, choose an actual prime p>3 with v_p(A)=h>=2, a=floor(h/2)>=1. Its local algebra is Z_p × O_Q, and R_p=Z_p × (Z_p+p^a O_Q); conductor f is unit on the degree-1 simple component and p^a O_Q on the double quadratic component. For a principal power f^t=(α), α∈f^t⊂f⊂R, absolute norm J^(2t). If J^(2t)<=2^((1-δ)k), restricted rigidity forces α rational times θ-power, impossible at p due its unequal simple/double valuations and θ a p-unit. Therefore necessarily
  2t log_2 J > (1-δ)k
for all k sufficiently large. This improves the prior bound with 3+2t by removing the index denominator.

In particular if z>1 and J²<=2^((1-δ)k), f is nonprincipal, hence D_M nonprincipal and M NONMONOGENIC. In u=1,2 the explicit earlier generator β has index exactly z (β=θ²/6 for u=1, β=(θ/2)²/3 for u=2). Thus for sufficiently large n in these two residue classes, within the uniform range z<=2^((1/6-η)n) for any fixed η>0, M is monogenic if and only if z=1 (actual A squarefree). This is a strengthened exact equivalence, not an independent proof of infinite monogenicity. For u=0,z=1 the norm-9 conductor is nonprincipal by restricted norm rigidity as before.

### Stronger different-class order once nonprincipal

For any α∈R of absolute norm m, first perform the same ε reduction and bounded θ reduction, preserving R and increasing absolute norm by at most a constant. Then real embedding has magnitude between c2^(-k/2) and C2^(k/2), complex magnitude <=C sqrt(m) 2^(k/4). Vandermonde interpolation yields
  |c|<=C(2^(-k/2)+sqrt(m) 2^(-3k/4))
for α'=a0+bθ+cθ². Hence whenever m<=2^((3/2-δ)k), c=0 for large k, i.e. α' is linear in θ. No need to force b=0 here.

Suppose f^t principal for t>=2 and z>1, and J^(2t)<=2^((3/2-δ)k). At an actual square-part p>3 the reduced α'=a0+bθ remains of simple-component valuation 0 and double-component valuation a*t (normalization v_p(p)=1), because ε,θ,K are p-units. Since the double component valuation is positive, if b were divisible by p then a0 would also be divisible by p, contradicting simple valuation 0. Thus b is a p-unit. In an algebraic closure of Q_p, the two conjugate double-component values differ by b*(θ_2-θ_3), whose valuation is exactly h/2=a for h even, a+1/2 for h odd (local quadratic discriminant exponent h). Yet both individual values have valuation a*t, so their difference must have valuation at least a*t>=2a, strictly greater than h/2 for a>=1. This contradiction proves
  2t log_2 J > (3/2-δ) k    for principal conductor power t>=2.
In particular within nonmonogenicity range J²<=2^((1-δ')k), the different class order exceeds (3/2-δ)k/(2 log_2 J) (after ensuring t is not 1). For polynomial singleton p this is a larger explicit constant in the growing bound t≫n/log n.

A similar strengthening for a fully split erased p's single double-component prime ideal is possible: a linear element with p-integral coefficients cannot vanish at exactly one of the two double roots modp, because they coincide in residue. For a quadratic inert double component, a linear element with b p-unit cannot have valuation>=2 there because its conjugates differ with valuation1. These are local basis refinements, not a new independent class-order upper bound.

### Barrier in the remaining conductor-principal band

If f principal and its norm J² above the first threshold but below the relaxed linear threshold 2^((3/2-δ)k), the preceding method shows a reduced generator in R must be a0+bθ. With singleton z=p this gives
  a0³+H a0 b²-K b³ = C' p²
where C' is one of finitely many signed constants from J/z and norm changes under bounded θ reduction. Since its double-root valuation is 1 and simple valuation 0, b is a p-unit and a0*2^k≡3b modp (the repeated root is -3*2^(-k) modp). Write L=(a0*2^k-3b)/p. Using original 2^n=A-3 gives the exact identity
  3 C' = a0³ T - 2^u L²(9b+pL).
This still contains the large actual cofactor T and does not force a small principal relation. The small-norm theorem already excludes the principal case for polynomial p. No additional contradiction from the binary cubic norm form in the intermediate band found.

The above is a stronger rigorous exclusion of the monogenic sector, not a proof that actual square owners are impossible. No independent monogenicity theorem for infinitely many such n has been found, and generic class-order upper bounds are too large.


## 8. Exact low-index generator spectrum and exponential index gap

Use actual cubic M and notation n=3k+u, A=2^n+3=T z², θ³+Hθ+K=0 with H=9*2^(k+u), K=18*2^u, J=[O_M:Zθ]=3z,6z,24z. Earlier small-norm rigidity, with denominator 1 for Zθ, says: for any fixed δ>0 and all sufficiently large k, α∈Zθ nonzero, |Nα|<=2^((1−δ)k) implies α=r θ^j, r∈Q^×, j∈Z. (Proof in §§1 and 7.)

### Linear powers of θ are only j=0,1,3

For all sufficiently large k, uniformly in u, if θ^j∈Q+Qθ, j∈Z, then j=0,1,3. The converse is immediate from θ³=-Hθ-K.

Write c_j for coefficient of θ² when θ^j is expressed in the Q-basis 1,θ,θ². Vandermonde interpolation gives
  c_j = sum_{i=0,+,−} θ_i^j/F'(θ_i),
where θ_0 real negative, θ_± complex conjugates. Uniform root bounds from prior rigidity proof give |θ_0|≈2^(-k), |θ_±|≈2^(k/2), and |F'(θ_i)|≈2^k since each derivative is product of two root differences comparable to 2^(k/2). Thus for j<=-1 the real term strictly dominates the sum of the other two in absolute value (by a factor >=c 2^(3k|j|/2)), so c_j nonzero.

For j>=1 and c_j=0, dividing by θ_-^j/F'(θ_-) gives
  η^j ξ +1 = - (θ_0/θ_-)^j * F'(θ_-)/F'(θ_0)
with η=θ_+/θ_-, ξ=F'(θ_-)/F'(θ_+). Both η,ξ lie on unit circle, degree <=6 in the S3 normal closure, logarithmic heights O(k): h(θ_i)=O(k) by root bounds, derivative evaluation height O(k). The RHS is nonzero with magnitude at most C(C'2^(-3k/2))^j. Form the purely imaginary linear form
  Λ=j log η + log ξ - (2m+1) log(-1)
using principal arguments and integer m=O(j+1) chosen so |ImΛ|<=π. Then Λ nonzero since expΛ−1=−(η^j ξ+1) nonzero, and |Λ|≤(π/2)|η^jξ+1|. Apply the classical complex Baker–Wüstholz lower bound (A. Baker and G. Wüstholz, Logarithmic forms and group varieties, J. reine angew. Math. 442 (1993), 19–62, https://doi.org/10.1515/crll.1993.442.19). The degree and number of logarithms are fixed, modified heights of η,ξ are O(k) and of −1 absolute, coefficients O(j+1). Omit any zero logarithm if present. The nonzero form bound is log|Λ|>=−C_0 k² log(j+2), with absolute C_0. Comparison to the upper bound yields j k <= C_1 k² log(j+2), hence j=O(k log k). No independence assumption on the two logarithms is necessary, only nonvanishing.

For j>=2, the recurrence θ³=-Hθ-K and initial c_0=0,c_1=0,c_2=1 give formal generating function
  sum c_j X^j = X²/(1+H X²+K X³).
For m=j−2, its coefficient is the sum over nonnegative integer a,b with 2a+3b=m of (-1)^(a+b) binom(a+b,b) H^a K^b. For m=0 or m>=2 take b0=0 if m even, b0=1 if m odd, and a0=(m−3b0)/2>=0. This leading term has maximal H-power; all other pairs b=b0+2r, a=a0−3r, r>=1. Their magnitude relative to the leading term is at most j^(2r+1)/B^r, B=H³/K²=9*2^(n-2), using the elementary binomial upper bound j^b and leading coefficient at least 1. Total tail relative magnitude <=j³/(B−j²), which tends to zero uniformly for j=O(k log k). Thus c_j nonzero for m=0 or m>=2; m=1 (j=3) has no pair and gives zero. This proves the classification.

### Exact index form and low-index spectrum

For any integral primitive ψ∈O_M write ψ=(d+aθ+bθ²)/J, a,b,d integers. Pair differences are
  ψ_i−ψ_j=(θ_i−θ_j)(a−bθ_l)/J,
where l is remaining index since trace θ=0. Discriminant comparison yields
  I(ψ)=[O_M:Zψ]=|N(a−bθ)|/J².
Indeed disc(ψ)=disc(θ) N(a−bθ)^2/J^6 and disc(θ)=J² disc(M).

If J² I(ψ)<=2^((1−δ)k), then α=a−bθ∈Zθ has sufficiently small norm for restricted rigidity, hence α=rθ^j. By the linear-power classification, j=0,1,3. In particular ψ has one of the forms
  (d+r θ)/J;
  (d−r θ²)/J;
  (d+r(Hθ²−Kθ))/J,
respectively, with rational r nonzero.

Let p>3 divide z, so F mod p has simple root s=-2r0 and double root r0=-3*2^(-k) (use actual A=0 modp). Both r0 and s-r0 are p-units. The p-adic embeddings of θ reducing to these roots give transform-value differences that are p-units in each case: θ difference s−r0; θ² difference (s−r0)(s+r0); P=Hθ²−Kθ difference (s−r0)(H(s+r0)−K)=(s−r0)*9*2^u. Since ψ integral, subtracting two such embeddings forces r/J p-integral. Hence v_p(r)>=v_p(J)=v_p(z). For q>3 not dividing z, r is q-integral because a,b integers: immediate in j=0,1 cases; in j=3, a=-rK,b=rH and H,K supported on 2,3. The index formula is I=|r|³ K^j/J², so for all q>3,
  v_q(I)=3v_q(r)-2v_q(z)=v_q(z)+3(v_q(r)-v_q(z)).
Consequently z divides every low-index I, and I/z has cube exponents at all primes >3. This holds for arbitrary square-depth z, not only exact singleton, within the low-index threshold.

In particular any generator whose index is coprime to an actual square-part prime p must have
  I > 2^((1−δ)k)/J².
For polynomial singleton p, this is an exponential lower bound of order 2^((1−δ)n/3)/p², despite p>3 never being a common index divisor of a cubic field. No contradiction with known existence of huge-index generators.

### Exact minimal index in small-square regime

For u=1,2, the explicit β generators in §6 have index z. If J² z<=2^((1−δ)k), any generator of lower index would be covered by the index spectrum and divisible by z, impossible. Thus minimal index of M is exactly z.

For u=0, the integral generator β=θ²/3 has polynomial X³+6*2^k X²+9*2^(2k)X−12 and index 2z by discriminant transformation. Show that any low-index generator from the index spectrum just proved has index divisible by 2z or 3z. Here J=3z, K=18, both 2 and3 totally ramified, valuations normalized by v_P(P)=1, v_P(r)=3v_p(r) for rational r.
- j=0: θ has valuation2 at unique prime over3. The coefficient r/J times θ has valuation congruent2 mod3, while d/J rational has valuation multiple3, so a negative term cannot cancel. Hence 3v3(r/J)+2>=0, v3(r)>=1, and v3(I)=3v3(r)-2>=1. Together with z|I, 3z divides I.
- j=1: θ² has valuation2 at unique prime over2. Same noncancellation yields v2(r/J)>=0, hence v2(r)>=0. Norm θ has v2=1, J odd, so v2(I)=3v2(r)+1>=1. Thus 2z divides I.
- j=3: P=Hθ²−Kθ has valuation 8 at unique prime over3, because H and K valuations there are 6, θ valuation2, so term valuations 10 and 8 distinct. Again 8 not divisible3, no cancellation against rational d/J. Integrality implies 3v3(r/J)+8>=0, v3(r)>=-1. Then v3(I)=3v3(r)+3v3(K)-2v3(J)>=-3+6-2=1. Thus 3z divides I.

Hence every low-index generator has I>=2z for u=0. If J²*2z<=2^((1−δ)k), the explicit β realizes the minimum 2z.

In particular for any fixed η>0 and all large n in square-part range z<=2^((1/9−η)n), the minimal index of M is exactly z for n=1,2 mod3 and 2z for n=0 mod3, and all generators of low index have a precise three-transform classification. No assumption of z prime or squarefree. The earlier monogenicity equivalence for u1,2 holds in the larger z<=2^((1/6−η)n) range.

### Limitation

This sharp spectrum follows from actual cubic shape and norm rigidity, and gives large quantitative p-index gaps without any independent assumption on the class group. It still does not contradict the possibility of nonmonogenic fields of large discriminant and minimal index z; cubic fields with unbounded minimal index are known. Standard Hunter bounds produce a small generator but do not impose a chosen prime p-index-free condition; the short generator can have exactly index z. No independent infinite monogenicity or generic square-owner exclusion.


## 9. Complete low-index spectrum (not merely the minimum)

The three-transform classification can be made exact over Z, including primes 2 and3. Let P0=θ, P1=θ² (absorb sign into scalar), P3=Hθ²−Kθ. Define the constants D_j by
  u=0: (D0,D1,D3)=(1,3,18);
  u=1: (D0,D1,D3)=(1,6,36);
  u=2: (D0,D1,D3)=(2,12,144).
Every generator ψ satisfying the low-index threshold of §8 is of the form
  ψ=d0+t*(P_j/D_j), d0,t∈Z, t nonzero, j∈{0,1,3}.
Conversely each such element is integral and primitive and has the index formula below (whether or not it is below the threshold).

Proof: Section 8 gives ψ=d/J+s P_j with rational s=r/J. At every q>3, s is q-integral. At total ramified primes 2 or3, if v_P(P_j) is not divisible by3, the term s P_j cannot cancel a negative valuation against the rational term d/J, whose valuation is a multiple of3; thus integrality requires v_q(s)>=-floor(v_P(P_j)/3). For u=0,1 at3 the three transform valuations are 2,4,8 respectively (P3 terms valuations10 and8, distinct). These give possible denominator powers 1,3,9 of 3. For u=0 at2 the valuations are 1,2,4 (P3 terms 3k+2 and4, distinct); possible denom powers 1,1,2 of 2. For u=1 at2 the valuations are 2,4,8 (P3 terms 3(k+1)+4 and8, distinct for k>=1); possible denom powers 1,2,4 of 2. Combining gives stated constants for u0,1.

For u=2 at3 the same valuations 2,4,8 apply. At2, y=θ/2 integral and its residues over F4 are the three distinct roots 1,ω,ω² from the separable reduction (y+1)(y²+y+1). Thus P0/2=y and P1/4=y² each have pairwise-distinct residues; P3/16=9*2^k y²−9y is integral and likewise has distinct residues since k>=1. Therefore if the scalar s has v2 below -1,-2,-4 respectively, subtracting two embeddings of ψ into an unramified 2-adic field gives a nonintegral difference, contradiction. Combining these exact dyadic denominator bounds with the 3-adic ones gives D0=2,D1=12,D3=144.

Each normalized P_j/D_j is integral at all finite primes by the same valuation bounds (at total ramified primes term valuation nonnegative; at u2 dyadic explicit expressions; elsewhere denom unit). Thus s=t/D_j for an integer t, and d/J=ψ−t(P_j/D_j) rational integral, hence integer d0. All three normalized transforms are nonrational (each contains a nonzero θ or θ² coefficient in the Q-basis), hence primitive in degree3, as are their nonzero integer multiples and integer translates.

The index formula of section 2 gives I(P0/D0)=J/D0³; I(P1/D1)=JK/D1³; I(P3/D3)=J K³/D3³. Substitution of J,K,D_j yields:
  u=0: I values 3z,2z,3z;
  u=1: I values 6z,z,6z;
  u=2: I values 3z,z,3z.
A nonzero integer scaling by t multiplies index by |t|³, and integer translation preserves it. Consequently the exact spectrum among indices below the stated threshold is
  n=0 mod3: {2z |t|³, 3z |t|³};
  n=1 mod3: {z |t|³, 6z |t|³};
  n=2 mod3: {z |t|³, 3z |t|³},
each restricted to J² I<=2^((1−δ)k), with t any nonzero integer. This sharpens the minimum statement and gives a complete classification of low-index generators up to integer translations, without any extra analytic input beyond the linear-power classification in §8. No classification of large indices is claimed.


## 10. Matching exponential upper bound for a p-index-free generator

Let any actual square-part prime p>3 have h=v_p(A)>=2, a=floor(h/2)=v_p(z). There exists an explicit primitive integral generator ψ with p not dividing I(ψ) and
  I(ψ) <= C J*(1+2^k/p^(2a))
for absolute C. Consequently, in any sequence of actual rows with z=2^o(n) and any chosen square-part prime p, the least p-index-free generator index is exactly 2^(n/3+o(n)) on a logarithmic scale as n tends to infinity. Lower bound from the exact low-index spectrum: any such index must exceed 2^((1−δ)k)/J² for each fixed δ>0 and all sufficiently large k, since otherwise z divides I. Upper bound below is <=C J(1+2^k)=2^(k+o(n)), and k=n/3+O(1). This proves a sharp exponential index gap and shows why a putative uniform subexponential p-index-free generator bound cannot hold on such rows.

Construction. In Q_p let r*=-3*2^(-k), a p-adic unit. Then F(r*)=-9*2^(-3k) A and F'(r*)=9*2^(-2k) A, both of exact valuation h. Expanding at r*,
  F(r*+Y)=F(r*)+F'(r*)Y+3 r*Y²+Y³.
The Newton polygon in Y has a segment of slope -h/2 and length 2 followed by slope 0 length 1; hence the double-component roots each differ from r* by valuation h/2>=a. Also F(-2r*)=72*2^(-3k)A of valuation h, and F'(-2r*) is a p-unit since modulo p, 12+2^n=9. Thus the simple root is congruent to -2r* modulo p^h.

Choose an integer r congruent to r* mod p^a with |r|<=3p^a and v_p F(r)=2a. This is always possible:
- if h=2a+1, take r-r* of exact valuation a (avoid one bad lift modulo p^(a+1)); then the quadratic Taylor term has strictly lowest valuation 2a.
- if h=2a, write r-r*=p^a t. The reduction of F(r)/p^(2a) mod p is a nonzero constant plus 3r* t², so avoid at most two bad t values. Starting from the least nonnegative representative mod p^a, the three candidates obtained by adding 0,1,2 multiples of p^a have distinct t modp and at least one works (p>3).
In either case the bound on |r| follows.

Set
  ψ=(θ-r)(θ+2r)/p^a = (θ²+rθ-2r²)/p^a.
This is integral: in the double local quadratic component the first factor is divisible by p^a by the Newton root bound, in simple component the second factor is divisible by p^a by Hensel congruence; elsewhere denominator p is a unit. It is primitive because its θ² coefficient nonzero in the cubic basis. By the pair-difference index formula,
  I(ψ)=J |N(r-θ)|/p^(3a)=J |F(r)|/p^(3a).
This integer has v_p(I)=a+2a-3a=0. The arch bound |r|<=3p^a gives |F(r)|<=C(p^(3a)+2^k p^a), since K is bounded and H≈2^k, proving the upper estimate.

This construction is unconditional for all actual square-part primes; the asymptotic two-sided gap uses z subexponential and the low-index classification. It is a method barrier, not a squarefree-infinitude claim: an independent p-index-free generator with much smaller index cannot exist for these actual owners, and the explicit large-index generator is compatible with the ordinary non-common-index-divisor property.
