# Actual primitive-factor cutoffs on prime dyadic ranks

*AI-assisted proof note. This argument uses the Dedekind prime-ideal theorem under the [independently kernel-checked Dedekind ERH input](https://math.mit.edu/~drew/erh/index.html). The application below is not itself Lean-formalized. The cutoffs exclude actual prime factors through the stated size; larger ones are not controlled.*

## Theorems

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
