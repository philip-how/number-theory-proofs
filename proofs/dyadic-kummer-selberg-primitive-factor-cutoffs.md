# Actual primitive-factor cutoffs on supported and almost-prime dyadic ranks

*AI-assisted proof note. This argument uses the Dedekind prime-ideal theorem under the [independently kernel-checked Dedekind ERH input](https://math.mit.edu/~drew/erh/index.html). The application below is not itself Lean-formalized. The cutoffs exclude actual prime factors through the stated size; larger ones are not controlled.*

The starting prime-rank estimates recapitulate the [single-layer polynomial cutoff](fermat-prime-power-rank-cutoffs.md) and the [simultaneous-color cutoff](dyadic-grh-primitive-prime-cutoffs.md). The extensions here keep the full residual-factor menu for a growing multiplier, rather than just [structured sparse menus](dyadic-positive-density-packed-rank-sieve.md), and use that uniformity to treat every divisor rank on large almost-prime families. The last section is unconditional.

## Prime-rank input

1. Fix an integer color e≥3 and let r be an odd prime. If 0<a<1/4 and 0<theta<4a/3, the limsup proportion of prime r in (X,2X] for which some actual prime p≤2^e r^(1+theta) has ord_p(2)=2^e r is at most
       I(a,theta) = log((1+theta)/(1−3theta/(4a)))/(a+3/4).
   The same bound holds for the first moment, counting multiple such contacts per r. As a tends to 1/4, I tends to log((1+theta)/(1−3theta)), so any theta<(exp(1)−1)/(3exp(1)+1)=0.1876909699 gives a positive relative density of no-contact rows. Taking the infimum over fixed a<1/4 gives at least 1−log(7/3)>15.27% good prime ranks through 2^e r^(7/6), at least 1−log(13/5)>4.44% through 2^e r^(13/11), and a positive proportion through 2^e r^(19/16). For any H=X^o(1), the cutoff p≤2^e r H(r) gives density one under the same input.
2. Uniformly over EVERY plus color, the limsup fraction of prime r in (X,2X] having an actual p≤r exp(c√log r) of order 2^e r for at least one e≥1 is at most c²/(2a log 2) for each fixed 0<a<1/4. Thus any c<√(log 2/2) gives positive relative density simultaneously all colors, and H=exp(o(√log X)) gives simultaneous density one. For example c=1/2 leaves a lower relative density at least 1−1/(2 log 2)>27.86%. The smaller colors e=1,2, and also e=0 (Mersenne rank r), make only o(1) contribution in this uniform theorem. For all growing colors this refers to the actual primitive cyclotomic layers, not to whether pre-existing Fermat seed factors are squarefree.

For the remaining dyadic question in Erdős #1102, take e=3 (Fermat seed 17), or any verified squarefree seed F_(e−1). A square owner of 2^(2^(e−1)r)+1, outside the finitely many r dividing its seed, must have exact order 2^e r and be genuine Wieferich. Hence each cutoff applies to all square owners through that size. Larger p are untouched. In particular, eventual nonsquarefreeness at the fixed +1 shift would force a distinct base-2 Wieferich prime of order 8r on each of a positive-density set of prime ranks r, with p>8r^(13/11) and hence order O(p^(11/13)). Finiteness of Wieferich primes of such small relative order would suffice, together with the sieve input; it is not proved here. These are not arbitrary integer exponent or quartic almost-prime statements.

## Exact splitting filter (including the factor of two)

Put L=2^e. For p of exact order Lr, write p=1+L k r. Since e≥3, p≡1 mod 8, so 2 is a quadratic residue and Lr|(p−1)/2. Thus k is necessarily even. In the cyclic group F_p^× the condition ord_p(2)|Lr is exactly that 2 is a k-th power. The additional requirement v2(ord_p(2))=e means that 2 is NOT a (2k)-th power. For prime r, the only possible missing order factor in this filter is r itself, yielding exact order L instead; those finitely many p can simply be retained in the upper bound (this also safely overcounts if e grows).

For each squarefree positive d (the sieve divisor below), construct
     K_(k,d)=Q(zeta_(Lkd),2^(1/k)),
     K'_(k,d)=Q(zeta_(Lkd),2^(1/(2k))).
They are Galois. At an unramified prime, splitting of K is precisely p≡1 mod Lkd and 2 a k-th power, and splitting of K' imposes the analogous 2k-th power. Both cyclotomic bases contain sqrt(2) and all needed roots of unity. The two degrees are (k/2) phi(Lkd) and k phi(Lkd), respectively. To see this exactly, over the common cyclotomic base B the group for positive N-th root alpha (N=k or 2k) embeds in mu_N, and if its size is t then alpha^t∈B. Since B is abelian over Q it contains no positive pure root 2^(1/j), j>2: X^j−2 is Eisenstein, and the generated real field is not Galois for j>2. Thus t≥N/2, and sqrt(2)∈B yields equality t=N/2. The minimal polynomial is X^(N/2)−sqrt(2), so the relative polynomial discriminant bounds the absolute root discriminant by O(N Lkd), uniformly. This last direct bound avoids any coprimality assumption on the compositum.

Let A_k be the integers r' in (X,2X] such that p=1+Lk r' is prime with k-th but not 2k-th power condition. For d|r', the exact split-prime count difference lies in the interval Y_1=1+LkX to Y_2=1+2LkX. Main mass is
     A_(k,d) = Z_k g_k(d)+R_(k,d),
     Z_k = (Li(Y_2)−Li(Y_1))/(k phi(Lk))
         = (1+O(1/log X)) X/(phi(k) log(LkX)),
     g_k(d)=phi(Lk)/phi(Lkd).
Here phi(Lk)=L phi(k) for even k. The field degrees in the difference (and not just membership in K) are why Z_k has coefficient 1. g_k is multiplicative on squarefree d and its value at ell is 1/ell if ell|Lk and 1/(ell−1) otherwise. In particular g_k(2)=1/2.

By the Dedekind GRH prime ideal theorem, each complete split prime count has error O(√(LkX) log^C(XLkd)) for some absolute C. Indeed, the GRH estimate for ψ_F(T) is O(√T(log Δ_F+[F:Q]log T)log T), and for Galois F the degree-one rational primes are precisely completely split, each contributing [F:Q] prime ideals. Remove prime powers and residue degrees ≥2 at cost O([F:Q]√T log²T), then partial summation. Ramified primes divide 2Lkd; their contributions after division by the degree are within the same bound, and for d≤z² below they lie outside the candidate interval anyway. Divide by [F:Q] and use the direct root discriminant estimate. See e.g. Grenié and Molteni, “An explicit Chebotarev density theorem under GRH,” https://sites.unimi.it/molteni/research/papers-pdf/44-molteni-An_explicit_Chebotarev_density_theorem_under_GRH.pdf , identity Frobenius or the underlying ψ_F estimate.

## Upper-bound sieve and the exact constant

Apply Selberg upper-bound sieve to r', restricting no prime divisors ≤z for r' (true for prime r'>X and z<X). With squarefree d≤z, the optimal weights have |lambda_d|≤1 as seen from the standard formula
     lambda_d=mu(d) prod_(ell|d)(1−g_k(ell))^−1 G_(k,d)(z/d)/G_k(z),
where G_(k,d) only sums over integers coprime to d. The numerator ≤G_k(z) because expanding its product over divisors of d and multiplying each n≤z/d by a divisor of d stays ≤z. Squaring sum_(d|r')lambda_d gives the upper bound
     # prime-r contacts for k ≤ Z_k/G_k(z) + O(z² √(LkX) log^C(XLkz)).
Here G_k(z)=sum_(d≤z) mu²(d) prod_(ell|d) g_k(ell)/(1−g_k(ell)). For reference on the elementary Selberg sieve, see https://web.math.princeton.edu/~gyujino/Selbergsieve.pdf , or any standard Selberg upper sieve derivation. Can prove the main quadratic form exactly by diagonalizing with 1/g multiplicativity.

Write h_k(ell)=g_k(ell)/(1−g_k(ell)). Its Dirichlet series, divided by zeta(s+1), has factors (1+h_k(ell) ell^(−s))(1−ell^(−1−s)). Since h_k(ell)−1/ell=O(ell^−2) uniformly, the absolute sum of the latter Dirichlet coefficients weighted by n^(1/4) is O(1), independent of k. Convolving with 1/n gives uniformly
     G_k(z)=C(k) log z+O(1),  C(k)=prod_(ell>2,ell∤k) (1+1/[ell(ell−2)]).
In particular no implied constant grows with k.

The second exact identity is
     sum_(k≤K, 2|k) 1/[phi(k) C(k)] = log K +O(1).
Indeed invert C(k) as twin-prime constant prod_(ell>2)(1−1/(ell−1)^2) times prod_(ell|k,ell>2)(1−1/(ell−1)^2)^−1. At each odd ell the sum over positive powers after this latter local correction is (ell−1)^2/[ell(ell−2)]·ell/(ell−1)^2=1/(ell−2). Dividing the series by zeta(s+1) therefore gives an odd local factor at s=0 of (1−1/ell)(1+1/(ell−2)), exactly inverse to the twin-prime factor. At 2, requiring positive valuation gives (1−1/2)·sum_(j≥1)1/phi(2^j)=1. The coefficient of log K is 1, and the O(1) follows by the same absolutely convergent convolution (at 2 a single convergent local series with zero constant term).

## Summation

For a fixed e take z(k)=X^a k^(−3/4). All sieve errors sum to O_L(X^(1/2+2a) log^C X ·sum_(k≤K)1/k), hence o(X/log X). At k≤K=(2X)^theta, log z≥(a−3theta/4+o(1))log X, and prime r>X exceeds z. Divide the main by X/log X and use the exact weighted harmonic identity by partial summation. Its limit is
     integral_0^theta dt/[(1+t)(a−3t/4)]
       = log((1+theta)/(1−3theta/(4a)))/(a+3/4).
This proves the first assertion; the allowed k upper bound from the exact cutoff r^theta is (2X)^theta, harmless asymptotically. The same calculation gives an o(1) main for subpolynomial K (plus an O(1/log X) error at its lower endpoint).

For simultaneous colors set H=exp(c√log(2X)), K_e=H/2^e, and use z(k,e)=X^a(2^e k)^(−3/4). Summing errors over e,k costs sum 1/(2^e k)=O(log H), so still o(X/log X). Uniformly 2^e k≤H, log(LkX)=(1+o(1))log X and log z=(a+o(1))log X. Thus main relative total ≤(1+o(1)) sum_(e≥3) (log(H/2^e))_+/(a log X) +o(1) = c²/(2a log2)+o(1); if log H=o(√log X) this tends to zero. For e=0,1,2 one may simply omit the subtraction and parity restriction, using p≡1 mod 2^e k and the k-th-power splitting criterion. The degree is ≥(k/2)phi(2^e k), and using only odd sieve d avoids changes to the intersection with Q(sqrt(2)); for odd d the exact relative degrees are phi(2^e k d)/phi(2^e k). Removing 2 from the sieve costs a bounded factor. The harmonic sum O(log(2H)) gives relative contribution O(log H/log X)=o(1). This handles all colors as claimed.

## Prior comparisons and limitations

The FGKMT/Wagstaff residue-class construction gives infinitely many ranks with a much shorter q≡1 (mod r) exclusion; it uses no power-residue filter. Prior structured residual cones (pure powers, Pell, supported residues, local covers) do not by themselves give every residual k up through a fixed power of r on a positive relative proportion of actual prime ranks. The present Kummer–Selberg count handles all k up to that scale, retains the exact dyadic valuation of the order, and uses only Dedekind ERH, not a Wieferich distribution hypothesis. It is compatible with the opposite large p remainder. The true remaining obstacle is p larger than the cutoff and the genuine p-adic lift to p²; this first-power argument provides no control there.

## Supported ranks

Let R≥1 be odd, potentially growing as a small power of X, with e≥3 still fixed. Replace target rank r by Rr and p by 1+L R k r. Exact order still implies even k and lies in the difference of the k-th and (2k)-th power splitting conditions. Use cyclotomic conductor LRkd. All formulas hold with Lk in the conductor replaced by LRk. In particular the main Z becomes
     (1+O(1/log X)) RX/[phi(Rk) log(LRkX)].
The sieve's G uses C(Rk), since d-primes already dividing LRk have g(ell)=1/ell. The uniform harmonic identity is
     sum_(k≤K, even) R/[phi(Rk) C(Rk)]
       = (R/phi(R)) (log K + O(1)).
At odd ell|R, its local factor R/phi(Rk) is [ell/(ell−1)]ell^(−v_ell(k)). There is no twin factor there, so after dividing by zeta(s+1) the geometric series cancels exactly, leaving ell/(ell−1); extract these finitely many factors first. At all other ell the original Euler factors are unchanged. This also proves the O(1) inside parentheses uniformly in R by the same absolutely convergent convolution.

Set z=X^a(Rk)^(−3/4), u=log R/log X, j_a(v)=log((1+v)/(1−3v/(4a)))/(a+3/4). Uniformly when u+theta(1+u) is bounded below 4a/3, all sieve errors for a fixed R sum to O_L(X^(1/2+2a)log^C X/R). Therefore the relative upper bound among prime r∈(X,2X] with a contact p≤L(Rr)^(1+theta) is
     (R/phi(R)) [j_a(u+theta(1+u))−j_a(u)+O(1/log X)] +o(1).
The variable t=log k/log X adds to u because both log(LRkX) and log z see R. We need no restriction on the multiplicative shape of R for this counting argument, though interpreting the exact primitive factor as a row-owner problem requires the remaining ranks separately.

## Optimal-order semiprime count by aggregating the small factor

The supported-rank proof is uniform as u→0: the harmonic O(1) stays uniform after extracting R/phi(R), sieve errors are O(X^(1/2+2a)log^C X/R), and the integral denominator is uniformly positive in any compact u-range satisfying u+theta(1+u)<4a/3. Thus replace the one small-factor box by:
     theta=1/10,  (log T)^2 ≤ q ≤ T^(1/40),  X=T/q,  X<r≤2X.
All q,r are prime, q<r. Keep only q for which the rank-q cutoff is clean through L q^(11/10), a relative fraction at least 1−log(11/7) asymptotically in each dyadic q interval. Their reciprocal sum is ≫loglog T: summing the PNT lower bound on each dyadic block gives harmonic mass from log log(T^(1/40))−log log((log T)^2), which is of order loglog T.

For each such q set R=q so u=log q/log X≤1/39 and q/phi(q)=1+o(1) uniformly. j_a'(v) is increasing for v≥0 on the interval here, so the supported difference is increasing in u. At a↑1/4 its maximum is
     j_(1/4)(5/39)−j_(1/4)(1/39)
       = log(11/6)−log(10/9)=log(33/20).
The single-rank r upper fraction is log(11/7). Their sum log(363/140)<1, with uniform margin. Choose one fixed a<1/4 sufficiently close to 1/4 for the strict margin on the whole interval. Also remove r≡1 mod q at cost O(X/q+1)=o(X/log X), uniform since q≥(log T)^2. For each retained q there are ≫X/log X=≫T/(q log T) prime r with clean rank-r and rank-qr cutoffs as well. The smaller/larger factor representation is unique, so after summing q there are ≫T loglog T/log T distinct semiprime u=qr∈(T,2T] with all three actual primitive layers free of primes through their individual L d^(11/10) cutoffs. This is the order of magnitude of the full semiprime population, under the checked Dedekind ERH input. When the seed is squarefree, every remaining square witness is genuine Wieferich above the cutoff for its own rank, as in the general fixed-almost-prime argument below.


## Full-order fixed-almost-prime families

For every fixed t≥2 and every fixed θ>0 with
     2^(t−1) log((1+θ)/(1−3θ))<1,
there are ≫T(loglog T)^(t−1)/log T squarefree t-almost-prime exponents u∈(T,2T] such that every actual primitive layer of any odd rank d|u, d>1, has no prime factor p≤L d^(1+θ). Here squarefree applies to the exponent u. If the fixed Fermat seed F_(e−1) is squarefree, all remaining square witnesses of the corresponding power plus one are genuine W and above their rank-dependent cutoffs.

Choose t−1 small primes q_i from ordered separated ranges
     exp((log T)^(a_i)) < q_i ≤ exp((log T)^(b_i)),
     0<a_1<b_1<a_2<b_2<...<a_(t−1)<b_(t−1)<1.
After any earlier choices, for each next q_i, every product R of an earlier subset fulfills log R/log q_i=o(1) uniformly and R/phi(R)=1+o(1). The supported theorem says the relative bad fraction for rank Rq_i in each dyadic block is at most j_a(θ)+o(1), with a fixed a<1/4 chosen sufficiently close to 1/4. There are at most 2^(t−1) constraints, so their union leaves positive density uniformly. Discard q_i≡1 mod an earlier prime at o(1) additional relative cost because every earlier prime is ≫log T by the lower ends of the ranges. Summing the dyadic fractions as above gives ≫loglog T harmonic mass of valid q_i conditional on any earlier choices.

With R_all=product_(i<t) q_i, choose final prime q_t in (T/R_all,2T/R_all]. Every subset product R of earlier primes again satisfies log R/log(T/R_all)=o(1) uniformly, so corresponding q_t constraints leave ≫T/(R_all log T) choices. The same congruence exclusions have o(1) relative cost. Any nontrivial divisor d of u has a largest constituent chosen at one of these stages, so all rank cutoffs hold. If an exponent prime q_j were an ordinary owner of rank d>1 in a plus row it would require d|q_j−1; one factor of d is smaller than q_j and would violate the pair congruence exclusions. Seed factors were already squarefree and do not divide u once T is large. Distinct increasing prime choices are uniquely determined by u. Nested reciprocal sums over the small-prime slots give the stated Landau-order abundance. The optimized θ threshold is (exp(2^(−(t−1)))−1)/(3exp(2^(−(t−1)))+1), asymptotic to 1/(4·2^(t−1)) as t grows, though the theorem only asserts each fixed t separately.

## Supported all-color cutoff

The supported counterpart of the all-color theorem holds for target rank d=Rr, r prime in (X,2X], R odd, u=log R/log X bounded by a compact subset of [0,4a/3). Set H=exp(c√log(2RX)), and put L=2^e. The full cutoff p≤Rr exp(c√log(Rr)) implies k≤H/L, independent of R except via H. Use z=X^a(LRk)^(−3/4). The total errors for each R are O(X^(1/2+2a)log^C X/R) times Σ_(e,k)1/(Lk)=O(log H), still negligible. Uniformly log(LRkX)=(1+o(1))log(RX), log z=(a−3u/4+o(1))log X. Summing the harmonic main over e≥3 gives
     (R/phi(R)) ((log H)^2/(2log 2)+O(log H)).
Hence the relative upper bad count for all colors simultaneously is
     (R/phi(R)) c²/[2(a−3u/4)log2]+o(1)
when R/phi(R) is bounded (or make the error relative to that factor in general). The smaller colors e=0,1,2 add o(1) for bounded R/phi(R), by using splitting alone and sieving odd d, as above.

In the fixed t staged construction with separated loglog ranges, every earlier subset product has u=o(1), R/phi(R)=1+o(1). Since there are at most 2^(t−1) such products at any stage, for any fixed c<√(log2/2^t) one can choose a<1/4 sufficiently near 1/4 that the **simultaneous all-color** constraints leave positive conditional proportions. Thus ≫T(loglog T)^(t−1)/log T exponents u with t distinct odd prime factors have, at **every** divisor rank d>1 and **every** dyadic color e≥0, no genuine prime of order 2^e d up through d exp(c√log d). One may impose this separately from the polynomial cutoff; a joint version follows whenever the sums of the relative bounds leave a positive margin.

For removal of ordinary prime squares in all colors with squarefree seeds, discard each candidate exponent prime whose order of 2 is a pure power of two. There are only O(√X) such primes up to X: for orders 2^e≤√X their product divides a product of Fermat seeds of total log size O(√X), and for orders >√X they lie in 1 mod 2^e, giving Σ_(2^e>√X) O(X/2^e+1)=O(√X). This excludes seed primes from the exponent simultaneously, including for growing colors. Removal of pair congruences as before prevents exponent primes owning a nonseed divisor rank. Every square witness in a color with squarefree seed is therefore genuine Wieferich above the cutoff for its rank, but the square status of growing seeds is not asserted.

## Unconditional logarithmic transfer

An unconditional parallel application uses conventional BV and the Selberg bound in the [earlier prime-layer sieve](fermat-prime-power-rank-cutoffs.md) rather than further Kummer fields. For supported d=Rr as above with R product of at most t−1 large odd primes and R=X^o(1), fix k≤c log(2RX) and sieve prime r∈(X,2X] against primality of 1+LRk r. The local forbidden density at odd ell not dividing LRk is 1/(ell−1) and is zero when ell divides the coefficient. BV is applied to the r variable with moduli given by least common multiples of sieve divisors (and a fixed 4 when needed), not multiplied by Rk. Thus the existing exact upper constants apply uniformly: the singular-factor increase G(Rk)/G(k) is at most G(R)=1+o(1) since R has boundedly many growing prime factors. The necessary parity condition k even halves the harmonic-free k average for e≥3; at e=1 the one r class modulo 4 for k odd and the forbidden v2(k)=1 class give total weight 1/2, and e=2 may use weight one. The relative bad fraction after summing k is ≤4c+o(1) for e=1 or e≥3, and ≤8c+o(1) for e=2. Uniform BV error uses exactly the same weighted lcm sum as the published first-layer proof since max over all r residue classes is built into BV. The staged construction therefore yields the same optimal-order count with **unconditional** simultaneous logarithmic cutoffs L d·c log d on every nonseed divisor rank for a fixed color (require 2^(t−1)·4c<1 for e≠2, and 2^(t−1)·8c<1 for e=2). This counts actual p by necessary primality/parity only. Here the distribution theorem is applied at the scale of the variable r rather than at the larger scale of the candidate prime p.


### Complete unconditional supported-rank sieve and leading constant

Fix e≥3, L=2^e. Let X→∞, R odd, R=X^o(1) uniformly and R a product of at most t distinct odd primes whose minimum tends to infinity (also allow R=1). Put A=LRk, K=⌊c log(2RX)⌋. A contact p=Ar+1 of exact order LRr has k even, by the quadratic-residue argument used above. We count prime r in (X,2X] with p prime, imposing only that parity. Fix k. For odd squarefree d coprime to A the simultaneous sieve conditions d|Ar+1 mean one reduced residue class of r modulo d, with main term
     X_0/phi(d), X_0=Li(2X)−Li(X)∼X/log X.
Primes dividing A are omitted, since they cannot divide Ar+1. Standard Selberg square weights supported on odd squarefree d≤Z, (d,A)=1, with |lambda_d|≤1, give upper main X_0/G_A(Z), where
     G_A(Z)=sum_(d≤Z, (d,2A)=1) mu²(d) prod_(ell|d)1/(ell−2).
The same elementary weight formula and absolute bound as above apply. Take Z=X^(1/4)/(log X)^B for a sufficiently large fixed B.

For clarity the BV normalization is the classical prime counting version:
     sum_(q≤X^(1/2)/(log X)^B0) max_(a,q)=1 |π(2X;q,a)−π(X;q,a)−X_0/phi(q)| ≪_N X/(log X)^N,
with B0 depending on arbitrary N. This follows from the usual maximal covered-endpoint form of Bombieri–Vinogradov by choosing cutoff at 2X and partial summation; see, for example, Theorem 0.1 in Murty–Petersen, https://www.math.fsu.edu/~aluffi/archive/paper443.pdf. Importantly the BV moduli here are only [d_1,d_2], or 4[d_1,d_2] if one fixed odd class of r modulo 4 is imposed; they are NOT multiplied by A. Consequently the estimate is uniform in R. For squarefree q≤Z² each lcm occurs at most 3^omega(q) times in the square expansion. Write E(q) for the maximum BV error above. Because trivially E(q)≪X/phi(q), Cauchy–Schwarz yields
     sum_(q≤Z², squarefree)3^omega(q)E(q)
       ≤ (sum_q E(q))^(1/2) (sum_q 9^omega(q) E(q))^(1/2)
       ≪ X (log X)^((9−N)/2).
The second factor uses the Euler product bound sum_(q≤Z²)mu²(q)9^omega(q)/phi(q)≪(log X)^9. With a mod-4 restriction use E(4q) throughout, bounded by the same measures with constants. Choosing N sufficiently large and 2B>B0 gives o(X/log² X) per k, even after summing k≤O(log X).

The exact denominator asymptotic is
     G_A(Z)= [log Z/(2 C_tw)] prod_(ell|A, ell>2)(ell−2)/(ell−1)
           +O((loglog X)^2),
     C_tw=prod_(ell>2)(1−1/(ell−1)^2).
To see the uniform O-term, divide its coefficient Dirichlet series by ζ(s+1). At an ordinary odd ell not dividing A the remaining Euler factor is (1+ell^(−s)/(ell−2))(1−ell^(−1−s)), with nonconstant coefficients O(ell^−2). At ell|2A it is just (1−ell^(−1−s)). Thus the absolute sum of the remaining coefficients weighted by 1+log n is bounded by
     O( prod_(ell|2A)(1+1/ell) · (1+sum_(ell|2A)(log ell)/ell)).
For the bounded collection of growing primes dividing R these factors are 1+o(1) and o(1) respectively; for primes dividing k≤O(log X) they are each O(loglog X) by Mertens and partial summation. Convolve with the harmonic sequence: the truncated convolution introduces at most this log-weighted absolute sum in the error (including the omitted prefix-to-full constant tail). Evaluating the Euler product at s=0 gives the displayed main. Its size ≫log X/loglog X makes the O-term negligible uniformly. Therefore the prime pair count for fixed k is at most
     (8 C_tw + o(1)) X/log² X · ∏_(ell|Rk,ell>2)(ell−1)/(ell−2).
The factor from R is 1+o(1) uniformly. For the even k sum, define G(k)=∏_(ell|k,ell>2)(ell−1)/(ell−2). Then
     sum_(k≤K,2|k) G(k) = (C_tw^−1+o(1)) K/2.
Indeed expand by odd squarefree divisor d with local coefficients 1/(ell−2) and use dominated convergence since their series weighted by 1/d is C_tw^−1. This also gives identical means on each fixed 2-adic residue class after accounting for its natural density. Summing k through K=(c+o(1))log X proves relative upper fraction 4c+o(1).

For e=1, if k is odd then p=1+2Rkr must have 2 nonsquare (its order has full 2-part); so p≡3 mod8, which fixes a single odd r class modulo 4 because Rk is odd. In that class the unsifted prime main becomes X_0/2 and local odd sieve densities are unchanged. The class v2(k)=1 is impossible for odd r because p≡5 mod8 with exact order of 2-adic valuation one, whereas nonsquare means its valuation would have to be two. All 4|k may be retained with no extra restriction. Hence total weight (1/2)(1/2)+1/4=1/2 again. At e=2 simply retain all k, yielding 8c+o(1). The staging argument under the same bounded factor and separated range conditions gives the stated unconditional optimal-order fixed-almost-prime families. The first-power count does not impose Wieferich-specific restrictions beyond the cutoff.

### Uniform unconditional common logarithmic cutoff in all colors

For d=Rr use a common target P=d H with H=c log d rather than L d·c log d. Then color e≥1 sees k≤H/2^e. The unconditional supported upper coefficients from the preceding paragraph sum to
     4c/2 + 8c/4 + 4c Σ_(e≥3)2^(−e) = 5c.
This is uniform in growing colors: classical BV is at the r scale, the coefficient's odd prime factors lie in Rk independently of the dyadic size, and there are O(log X) k-tests overall. For a fully rigorous asymptotic, keep e≤E fixed first and note that the remaining main upper bound is O(H∑_(e>E)2^(−e)) by the uniform bounded average of G(k); then let E→∞. For the optional Mersenne color e=0, primitive exact odd order d can be written p=1+2a d. Its parity weighting is also 1/2, with p≡7 mod8 rather than 3 mod8 when a odd (2 must be square); v2(a)=1 impossible, and 4|a retained. This adds 4c/2=2c, for total 7c including Mersenne. With the staged full-order t-almost-prime construction, unconditional common cutoffs d·c log d hold simultaneously in all plus colors for every divisor rank d>1 when 2^(t−1)·5c<1, or simultaneously including Mersenne when 2^(t−1)·7c<1. Ordinary exponent owner removal works uniformly as before. The constants are upper-count bounds, not optimality claims.

For tighter restrictions on primes shared with other sequences, see the [multiple-base support bounds](dyadic-multibase-cross-support-obstructions.md).

## A growing number of selected prime factors

This quantitative variant of the supported-rank argument uses the independently checked Dedekind ERH input. It is a lower count of selected exponents, not a uniform asymptotic for all t-almost-primes.

Let Λ=loglog T and 2≤t≤Λ/(100 log Λ), with t integral and permitted to grow. There are constants c_0,c_1,c_2>0 such that at least
     [c_0 T/log T] · (c_0 Λ/t)^(t−1)
squarefree exponents u∈(T,2T] with exactly t prime factors simultaneously satisfy:
- at any one prescribed fixed plus color e≥3, no primitive factor at any nonseed divisor rank d|u, d>1, has p≤2^e d^(1+c_1 2^(−t));
- in **every** color e≥0, no primitive factor of any such rank has p≤d exp(c_2 2^(−t/2) √log d);
- ordinary p-square owners are absent in every plus color whose seed is squarefree.

Proof uses the same staged choices, with loglog interval [(2j−1)Λ/(4t), 2jΛ/(4t)] for prime q_j, j≤t−1. In any wholly contained dyadic block (X,2X] inside slot j, an earlier subset product R has log R/log X≤t exp(−Λ/(4t))=O(Λ^−24), and R/phi(R)=1+o(1), since each prior prime is at least exp(exp(Λ/(4t)))≥exp(Λ^25). In final slot X=T/(product earlier) we have log X∼log T and log R≤t exp(Λ/2).

Choose fixed a=1/5 in the ERH sieve radius. Uniformly for 0≤theta≤0.05 the fixed-color upper bad fraction is O(theta+1/log X)+O(X^−eta log^C X): use log Z≫log X, the harmonic bound O(1+log K) with K≤(2RX)^theta, and the X^.9 geometric error sum. This remains true if K is near 1. With H=exp(c√log(2RX)) and c≤1, the all-color upper fraction is O(c²+c/√log X+1/log X)+the same power error: sum per-color harmonics O(1+log(H/2^e)) over 2^e≤H and divide by log X, including e=0,1,2 by their coarse bounds. These estimates are uniform even if c√log X is tiny.

At stage j use theta=c_1 2^−t and c=c_2 2^(−t/2). There are at most 2^(j−1) earlier subsets. The main terms total O(c_1+c_2²). The remaining terms summed over subsets are o(1): in the small stages log X≥exp((2j−1)Λ/(4t))≥Λ^(25(2j−1)), hence 2^j/log X=o(1) and 2^j c/√log X≤2^(j/2)/√log X=o(1) uniformly; final stage easier. Thus choose c_1,c_2 small enough to retain a uniform positive fraction of prime choices satisfying both conditions. Remove class q_j≡1 mod any earlier prime and primes of pure dyadic order at o(1) relative cost: t log T/min q_i≪t exp(Λ−Λ^25)→0, and the dyadic-order count is O(√X).

Each slot j<t contributes conditional reciprocal mass ≫Λ/t by summing dyadic blocks and the PNT, as loglog width Λ/(4t)→∞ uniformly, so boundary blocks cost negligible. The final slot contributes ≫T/(R log T), R product of earlier primes. Orders of q factors are unique, and every nontrivial divisor rank has a largest factor chosen at some stage. This yields the displayed lower count. For fixed t it matches the order of Landau's scale; for growing t it loses factors exponential in t and is only a lower bound for this particular selected family. Neither cutoff excludes arbitrarily large generic Wieferich primes.
