# Multiblock digital gaps in actual divisors of shifted powers

*AI-assisted research note, 1 January 2027. No priority claim. The first theorem applies to every actual proper divisor, not merely a prime-square cofactor, with arbitrarily many signed blocks. It is an elementary digit-profile restriction, not a proof of squarefree infinitude.*

## Part I. Proper divisors and small multiples, all signed fixed shifts under binomial irreducibility

Fix integer b≥2 and fixed nonzero integer C with gcd(b,C)=1. Assume that for all integers e≥1 and j∈Z, the polynomial T^e+C b^j is irreducible over Q. Sufficient conditions:
(i) gcd_{q|C} v_q(|C|)=1 (equivalently the positive |C| is not any proper perfect power); elementary valuation proof: since q∤b, all roots have v_q=e_q/e, so a rational factor of degree f requires e|f e_q for all q, forcing e|f. This is sign independent.
(ii) C>1 positive odd, neither a proper odd power nor a fourth power; or C>1 even, b odd, C neither a proper odd power nor 4u^4 for a positive integer u. These are sufficient, not optimal.
For (ii), use classical Vahlen–Capelli binomial criterion (stated e.g. Theorem 1 in the primary paper https://arxiv.org/abs/2006.03787, an alternate elementary proof; also in K. Yu, Linear forms in p-adic logarithms II, https://www.numdam.org/article/CM_1990__74_1_15_0.pdf). It states X^e−A irreducible over Q iff A is not an l-th rational power for any prime l|e and, when 4|e, A not of form −4z^4. Here A=−C b^j. Since C positive, an even power is impossible. An odd-prime power would force all valuations at primes q|C divisible by that prime (q∤b), ruled out by assumption. For C odd, the −4 exception would require every valuation v_q(C) divisible by4; thus C a fourth power, excluded. For C even and b odd, valuations at 2 and the odd primes dividing C are unaffected by b^j, so the exception instead requires v_2(C)≡2 mod4 and every odd valuation divisible by4, equivalently C=4u^4, excluded. Negative C=−D with D>1 not a proper perfect power is handled by (i), and also directly by the criterion since A=D b^j positive and not a prime power rational. In particular all signs of ±3 are covered.

Let N=b^n+C>0. Suppose M is an actual proper positive divisor, 1<M<N, and for some positive integer t we have
    F(B)=tM<N,       B=b^m,
where F∈Z[T] nonconstant, arbitrary moving degree d with positive leading coefficient a, and H=max(2,|C|,||F||∞). The case t=1 is every actual proper divisor M with the block representation; p² or (b^n+C)/p² are both special cases. For n=k m+r, k≥0, 0≤r<m, the exact exclusion is:
    (k+2) log_b(2H)+log_b t ≤ (1/2−η)m
is impossible for any fixed η>0 when m large. This includes a non-asymptotic sufficient regime with RHS m/4, for all m sufficiently large depending only on b and fixed C.

Proof. Construct the degree<d integral pseudoremainders R_0=1, R_(j+1)=a T R_j−b_j F where b_j is coefficient of T^(d−1) in R_j. Then R_j≡(aT)^j mod F and ||R_j||∞≤(2H)^j. Since M divides both N and F(B), the two marker congruences modulo M are
    M|G(B),     G(T)=b^r R_k(T)+C a^k,
    M|G'(B),    G'(T)=R_(k+1)(T)+C a^(k+1)b^(m−r).
Choose G for r≤m/2, G' otherwise; selected coefficient norm ≤(2H)^(k+2)B^(1/2). Both markers degree<d. The stated smallness inequality implies coefficient bound ≤B^(1−η)/t. Also H≤B^((1/2−η)/2) because k+2≥2 and t≥1, so F(B)≥B^d−H(B^d−1)/(B−1)≥(3/4)B^d uniformly for large B. Consequently
    |marker(B)|/M ≤ (4/3)t·||marker||∞/(B−1) = O(B^(−η))<1.
Divisibility forces marker value zero. Its integer coefficients all have magnitude <B, so reducing successively modulo B gives the polynomial identity marker=0.

By pseudoremainder congruence, F divides b^rT^k+C or T^(k+1)+C b^(m−r) over Q. A constant first marker when k=0 cannot be divisible by nonconstant F. Otherwise the assumed irreducibility applies after dividing first by b^r. The two unnormalized binomials are primitive in Z[T] (gcd(b^r,C)=1, or monic), and F integral with positive leading coefficient, so F must be a positive integer scalar of the entire binomial. Its value at B is at least N in the first case, at least b^(m−r) N in the second case, contradicting F(B)<N. This proves the exact criterion.

For t=1, the numerical inequalities are immediate:
if m≥16 log_b(2H), then n>m²/(8 log_b(2H)); and for any actual sequence with m→∞ and log_b(2H)=o(m), n≥(1/2−o(1))m²/log_b(2H).
If t>1, the criterion explicitly budgets log_b t in the block gap. For example when log_b(2H)+log_b t=o(m), the same asymptotic inequality follows. It applies to a small positive multiple of a proper square cofactor, or of the owner itself, whenever that represented multiple remains below N. This is not a general lattice approximation claim: allowing t large could destroy the marker saving, and F(B)<N must be verified.

If C shares base primes but its prime valuations outside b have gcd one, the irreducibility proof still holds. The first marker has content g=gcd(b^r,C)≤|C|; a polynomial identity then gives F(B)=λ N/g with λ positive integer. For t=1, this allows a proper divisor only when complementary quotient N/M≤|C|; actual unbounded square quotient p² is excluded. The second binomial monic is unchanged. For t>1 the analogous complementary quotient satisfies N/M≤t|C|. This optional statement does not rule out base-supported small divisors and does not claim all signed shifts under base-sharing hypotheses.

## Part II. Two-block square-cofactor refinement for positive odd shifts

Let actual odd prime p satisfy
    2^n+C = p² M,       M=a 2^m+d >0,
where m≥1, a positive odd integer, d nonzero odd signed integer, and gcd(a,d)=1. The coprimality restriction may be removed entirely when C is not a proper odd power (in particular C=3), or when d<0. Write H=max(2,a,|d|,C).

**Theorem:** for every sufficiently large m (depending only on fixed C), if m≥16 log₂ H then
    n > m²/(8 log₂ H).
More precisely, along any actual sequence with m→∞ and log₂ H=o(m),
    n ≥ (1/2−o(1)) m²/log₂ H.
(The equivalent quantified assertion: for each fixed ξ>0 and sufficiently far along the sequence, n>(1/2−ξ)m²/log₂ H.) Hence such an actual cofactor is impossible if m exceeds a fixed suitable multiple of sqrt(n log₂ H). The same statement holds for a fixed integer square divisor t² with t≥2 in place of prime p; no ordinary assumption.

Proof. Put B=2^m and divide n=k m+r, k≥0, 0≤r<m. Since M divides the actual row and aB≡−d modulo M, there are two exact congruences:
    M | A=(-d)^k 2^r+C a^k,
    M | A'=(-d)^(k+1)+C a^(k+1) 2^(m−r).
The first is obtained by multiplication by a^k; the second by multiplying the first by a 2^(m−r). No inversion is needed. For r≤m/2 use A, otherwise use A'. In either case the selected marker has absolute size at most
    2 H^(k+2) 2^(m/2).
Thus if (k+2)log₂ H≤m/4 it is <M for all large m: indeed M≥B−|d|≥2^m−2^(m/4). Similarly for the refined assertion, whenever (k+2)log₂ H≤(1/2−η)m with fixed η>0 and log₂ H=o(m), the marker size is ≤2·2^((1−η)m)<M. Divisibility forces the marker to vanish.

In the second case A' is odd plus even, because a,d,C odd and m−r≥1, so cannot vanish. In the first, A=0 requires r=0 by parity and k≥1 since C>0. The equation is (-d)^k=−C a^k. Coprimality gives a=1, and then d>0, k odd, d^k=C. Since C>1, d≥3 and k is bounded in terms of C, and there are only finitely many such exceptional pairs. Therefore n=k m and the actual p² quotient equals
    P_k(B)=(B^k+d^k)/(B+d)=∑_{j=0}^{k−1}(-d)^j B^(k−1−j).
For k=1 this equals1, impossible. For odd k≥3, P_k is a monic even-degree non-square polynomial over Q: its roots are −dζ for kth roots of unity ζ≠1, all simple. An even-degree monic rational polynomial which is not a square is not an integer square at any sufficiently large integer B. Indeed its positive real square root has a convergent Laurent series at infinity; take the rational polynomial part G(B), with fixed common denominator D. There is a first nonzero negative-power term, since otherwise P_k=G² identically. The difference sqrt(P_k(B))−G(B) is nonzero for all sufficiently large B, tends to zero, and is <1/D in absolute value. If sqrt(P_k(B)) were integral, G(B), whose denominator divides D, would have to be integral; their nonzero difference then cannot have magnitude <1. This disposes of all finite exceptional pairs for m sufficiently large.

Consequently the marker-small regime is excluded. If n≤m²/(8 log₂ H) and m≥16 log₂ H then (k+2)log₂ H≤m/8+2log₂ H≤m/4, contradiction. For log₂ H=o(m), n≤(1/2−ξ)m²/log₂H implies (k+2)log₂H≤(1/2−ξ)m+o(m)≤(1/2−ξ/2)m eventually, likewise contradiction.

Noncoprime extension. If a,d have common divisor g, then g odd and M'=M/g=a'B+d' also divides the row, with a',d' odd coprime and H'≤H (retain the same H and the marker bounds). The preceding zero-marker reduction applies to M' and still forces a'=1, r=0, odd k≥1, d'^k=C. If d<0 this is impossible. If C is not a proper odd power, k=1 necessarily, d'=C, so (2^n+C)/M'=1 and p²=(2^n+C)/M=1/g, impossible. Thus no coprimality restriction for the fixed +3 problem. If C is a proper odd power and g moving, the residual polynomial value divided by g need not be a square-free polynomial, so no unrestricted assertion is made there.

Interpretation and scope.
- Fixed a,d: actual binomial cofactor in this branch must have log₂ M=m+O_a(1)=O_C,a,d(sqrt n). Thus excludes the entire band log₂ M≫sqrt n, even where log₂ M=o(n) and p=2^(n/2−o(n)), beyond the sparse-factor torus result that only excludes p≤2^((1/2−δ)n) for fixed δ>0. For C=3 no gcd issue.
- Growing dense blocks: log₂ a and log₂|d| may both be ≤m^β with fixed β<1, and d can be negative. Then actual m=O_C(n^(1/(2−β))) in this profile. Hence actual cofactors with two short dense binary blocks and a long central zero-gap (d>0), or complemented long one-gap (d<0), are excluded well into the high near-root range. Equivalently when m≥16 log₂H, at least one of the two block logarithmic heights or the fixed C height must exceed m²/(8n). This is a digit-gap constraint; neither block is required sparse inside itself.
- The prior shifted-dyadic-actual-near-square-cofactor-pell theorem screens cofactors near t² with small offset on t≥2^(δ n) windows; the present argument does not use Pell or assume the leading exponent parity, and covers the distinct logM=o(n), logM≫sqrt n range. The existing dyadic sparse-factor torus theorem addresses fixed Laurent representations and fixed linear gap below square-root p; the present elementary marker bound is explicit in the growing coefficient heights and works for arbitrary actual binary blocks. Neither prior is being strengthened for general cofactors. No claim that every cofactor has this gap, so the unrestricted high singleton branch remains open.



## Part III. Reducible binomial markers: uniform square-root gap on selected slices

### 1. Degree-uniform elementary square-value gap

Fix R≥1. There is a constant K_R such that if G∈Z[T] is a monic nonconstant squarefree polynomial of even degree 2l and all its complex roots have magnitude ≤R, then G(B) is not an integer square for any positive integer B≥exp(K_R l). All constants independent of the polynomial.

Proof: G(T)=T^(2l)∏_{i=1}^{2l}(1−α_i/T). Near z=0 take analytic S(z)=∏(1−α_i z)^(1/2) with S(0)=1. Its square is an integral polynomial with constant 1. Write S(z)=∑ s_j z^j. Each s_j has denominator dividing 4^j: expand via ∑ binom(1/2,h)(S²−1)^h, using denominators of binom(1/2,h) dividing 4^h (for h≥1, binom(1/2,h)=(-1)^(h-1) Catalan_(h−1)/2^(2h−1)). On |z|=1/(2R) we have |S(z)|≤(3/2)^l, so Cauchy's coefficient bound gives |s_j|≤(2R)^j (3/2)^l uniformly.

Let Q(T)=∑_{j=0}^l s_j T^(l−j) be the polynomial part of the real positive square root at infinity and D=4^l. Thus DQ integral and coefficient magnitudes of Q ≤(3R)^l. Since G monic squarefree nonconstant, A=G−Q² is not zero, and deg A≤l−1 from matching the Laurent square-root terms through the constant. The nonzero integer polynomial D² A has coefficient magnitude ≤exp(O_R(l)): G coefficients ≤(1+R)^(2l); Q² coefficients ≤(l+1)(3R)^(2l). By the elementary Cauchy root bound it has no root B≥exp(K_1 l) with K_1 large depending only on R. At such B, Q(B)≥B^l/2 since lower coefficients are exponentially bounded in l. Hence G(B)>0 (also from roots), and
    0<|sqrt(G(B))−Q(B)|=|A(B)|/(sqrt(G(B))+Q(B))
       ≤ exp(O_R(l))/B.
For a larger K_R this is <1/D. If sqrt(G(B)) were integer, Q(B)∈D^-1 Z implies Q(B) integer; their nonzero difference of magnitude <1 then impossible. This proves the uniform statement. If G has odd degree e and B is itself a square U², apply the theorem to monic squarefree G(T²) of degree 2e (roots nonzero to retain squarefreeness, radii ≤max(1,sqrtR)); thus absence of square values for B≥exp(O_R(e)). The same substitution works for any degree when all roots nonzero.

### 2. Actual r=0 factorial-radix-style dyadic subcase

Let b≥2, C fixed nonzero integer, gcd(b,C)=1, B=b^m, and n=k m, k≥1. Suppose actual
    b^n+C = p² F(B),
with integer p≥2 and arbitrary moving nonconstant F∈Z[T] positive leading coefficient, satisfying the prior multiblock small-marker regime (with H=max(2,|C|,||F||∞) and (k+2)log_b(2H)≤m/4 sufficient). No irreducibility assumption on T^k+C. The same pseudoremainder argument (r=0, first marker) gives F|T^k+C over Q. Write F=a F_0, with F_0 primitive and a its positive content. Since T^k+C is monic primitive, Gauss implies F_0 monic, G=(T^k+C)/F_0 monic integral. If deg G=0, then G=1, impossible as a p²=G(B). Otherwise G is squarefree (the binomial is) with all roots nonzero of magnitude |C|^(1/k)≤max(1,|C|). The exact identity is
    G(B)=a p².
When a is a perfect square (including a=1, monic F) and either deg G is even or B is a square, this is impossible for m≥K_{b,C} k, by the degree-uniform gap in §1 with degree≤k. Thus for m large and k=o(m), no actual squareowner cofactor can have this r=0 multiblock profile under the prior small-marker bound, square content, and the parity or square-radix condition. This covers the perfect-power C exceptions in those subcases without requiring any irreducibility of the marker. It even permits quotient degree growing with k. No assertion for nonsquare content a, odd quotient degree with B nonsquare, or r>0 reducible marker.

The square-content condition is essential to this particular rational Laurent argument: general a introduces a square root of a moving non-square integer as coefficient, and the denominator-grid argument breaks. The original irreducible marker proof of course needs neither square content nor this parity restriction. These are explicit partial structured actual restrictions, no general high-tail or #1102 closure.
