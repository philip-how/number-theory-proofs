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
