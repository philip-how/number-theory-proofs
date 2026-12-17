# A Ford-divisor saving in actual low-rank square witnesses

AI-assisted research note. This is an unconditional quantitative application of a shifted-prime divisor bound, not a solution of fixed-shift squarefreeness.

Put δ_F=1−(1+log log 2)/log 2=0.0860713... . For a supporting prime p≥5 with −3∈⟨2 mod p⟩, put d=ord_p(2)=|⟨2,−3 mod p⟩|. Call p ordinary if its order modulo p² is p d. All logarithms here are natural.

## Ingredients and the variable-width bound

1. The usual rank-two marker estimate is Σ log p≪D^(3/2) over primes with |⟨2,−3 mod p⟩|≤D. Indeed, a square box of (i,j)-products with side floor(sqrt D)+1 gives a nonzero relation at each such p, one of O(D) possible differences (u,v), each with cleared nonzero numerator of logarithmic height O(sqrt D). Multiplicative independence makes every candidate numerator nonzero. A rank-R independent fixed rational menu gives exponent 1+1/R by the same box argument.

2. Ford, *The distribution of integers with a divisor in a given interval*, Ann. Math. 168 (2008), pp. 371 and 378, Theorems 1(v) and 6, https://www.ford126.web.illinois.edu/wwwpapers/hxyz.pdf . For fixed nonzero λ and 1≤y≤sqrt(x), y+1≤z≤x, Theorem 6 gives H(x,y,z;P_λ) ≪_λ H(x,y,z)/log x when z≥y+(log y)^(2/3), where P_λ denotes integers of the form p+λ with p prime and H counts integers up to x with a divisor in (y,z]. The theorem instead gives x/log x times Σ_(y<d≤z)1/φ(d) in its short-interval range, which is not used here. When 100≤y≤sqrt(x) and 2y≤z≤y² and z≤x, Theorem 1(v) gives H(x,y,z) ≍ x u^δ_F/(log(2/u))^(3/2), with u=log(z/y)/log y. In our application y,z≈P^(1/3+o(1)), so the inequalities z≤y² and z≤x hold, and z−y≥(log y)^(2/3) holds with room.

Let w=w(P)≥0 with w=o(log P). Among p∈[P,2P), the number of supporting primes with d≤P^(2/3) exp(w) is at most
  ≪ (P/log P) · v(P)^δ_F / (log(2/v(P)))^(3/2),
where v(P)=(w(P)+log log P)/log P.
Split at D0=P^(2/3)/(log P)^2. The rank-two product counts ≪P/(log P)^4 primes below that order cutoff. For the remaining primes, the integer index (p−1)/d is a divisor of p−1 in (y,z] with y=P^(1/3)e^(−w)/4 and z=3P^(1/3)(log P)^2. Set x=2P, λ=−1. Then all Ford hypotheses hold eventually, u≍v(P), and the omitted lower-rank estimate is absorbed (since v≥loglog P/log P). Bound is uniform in w subject to w=o(log P), with absolute multiplicative constants for fixed rank and generators (take w≤e.g. 0.01 log P once P sufficiently large). A fixed constant in the upper rank cutoff is absorbed by adding its log to w. Thus switching from P to p on a dyadic band only changes harmless constants when w is one of the monotone profiles below.

* For d≤p^(2/3)(log p)^B with fixed B≥0, the bound is ≪_B P/[(log P)^(1+δ_F)(loglog P)^(3/2−δ_F)].
* For d≤p^(2/3) exp((log p)^(1−A)) with fixed 0<A<1, the bound is ≪_A P/[(log P)^(1+Aδ_F)(loglog P)^(3/2)].
* At rank R≥2 for any fixed independent generators replace the exponent 2/3 with R/(R+1). The residual divisor exponent is then 1/(R+1), still strictly below 1/2. The same proof works: below P^(R/(R+1))/(log P)^2 the rank-R marker bound ≪D^(1+1/R) is enough. This applies on simultaneous support of base 2 and multiple independent fixed shifts, wherever their joint group lies in ⟨2 mod p⟩.

## Consequence on actual rows

For 1≤n≤X<p, each ordinary prime square p² can hit at most one row, since any hit lies in one class modulo pd. On all but o(X) integer rows there is no ordinary squared prime X<p≤Y with one of the indicated actual rank bounds, provided respectively
  Y=o(X (log X)^(1+δ_F)(loglog X)^(3/2−δ_F)),
  Y=o(X (log X)^(1+Aδ_F)(loglog X)^1.5).
On all but o(X/log X) prime exponents the same conclusion holds at
  Y=o(X (log X)^δ_F(loglog X)^(3/2−δ_F)),
  Y=o(X (log X)^(Aδ_F)(loglog X)^1.5).
This follows by summing the dyadic candidate bounds geometrically (log P≍log X throughout these ranges) and charging at most one actual row per ordinary prime. The integer endpoint is genuinely above n log n on interior rows n≍X; prime endpoint is superlinear. It clears only the low-rank branch. At common Wieferich primes the square-hit period can be d, so no analogous row-count transfer follows from this proof.

## Log improvement in the full reciprocal-order weighted sum

Uniformly for all supporting p on a dyadic band:
  Σ_(P≤p<2P) log p/d ≪ P^(1/3) / ((log P)^(δ_F/3)(loglog P)^1/2).
For dyadic order bins d∈[D,2D) with P^1/2≪D≪P^3/4, the residual divisor (p−1)/d lies between P/(4D) and 3P/D, a fixed-ratio interval. Its lower endpoint is ≤sqrt(2P) and all logarithms of endpoints are comparable to log P. Ford bounds the log p count in the order bin by Z=P/[(log P)^δ_F(loglog P)^1.5]. Rank-two independently bounds it by O(D^1.5). Therefore the contribution is bounded by (a constant times) Σ min(D^1.5,Z)/D over power-of-two D, which is O(Z^1/3) by splitting at Z^(2/3) and summing the two geometric tails. Values d below the intermediate range contribute O(P^1/4) by the rank-two estimate alone, and d above contribute O(P^1/4) by the trivial total log p bound. Tiny endpoint overlaps in the dyadic bins are absorbed by fixed factors. Summing dyadically also bounds the tail sum of 1/(p d) over supporting p>U by O(U^(−2/3)/[(log U)^(1+δ_F/3)(loglog U)^1/2]).

## Literature and remaining gap

Pappalardi, *On the Order of Finitely Generated Subgroups of Q* (mod p) and Divisors of p−1*, J. Number Theory 57 (1996), https://www.sciencedirect.com/science/article/pii/S0022314X9690044X , already combined scarce shifted-prime divisors with group rank to sharpen the almost-all lower bound for subgroup orders. Do not claim this strategy or generic subgroup-order phenomenon as new. The calculation here records the explicit Ford rates and transfers them to actual fixed +3 ordinary square-hit rows. The same modern primary sources permit the wider τ profile recorded above. This supplies no Fourier cancellation and does not treat generic larger d or large common-Wieferich ranks. Corvaja–Zannier/Hernández–Luca already supply the ineffective pointwise strengthening d/(log p)^2→∞ for the rank-two group, via gcd bounds at two independent S-unit points; although that can slightly increase the carry majorant bandwidth, it does not settle the needed distribution either.

## Unconditional Fourier comparison with the residue mismatch

Keep a_p in [0,d) and t_p in [0,p) from the [short-frequency carry note](plus-three-exact-lifted-carry.md), with the real lifted carry j_p in [0,p) specified by a_p+d j_p≡t_p mod p. There is a unique integer k∈[0,d) such that a_p+d j_p=t_p+k p (the two sides before adding kp are nonnegative and a_p+d j_p<pd). Modulo d this gives k=(a_p−t_p) mod d, since d|p−1. Consequently j_p/p=k/d+(t_p−a_p)/(p d) and the phase difference is <1/d. If p>X, an actual early hit is exactly k=0 and 1≤t_p≤X: then a_p+d j_p=t_p, and if k≥1 that representative is ≥p. Thus this mismatch is an exact arithmetic gate, although merely being zero does not guarantee the physical size of the exponent.

For D(P)= (log P)^(1+δ_F/3)(loglog P)^.5, the harmonic bound just proved gives per-frequency comparison
  |Σ e(h j_p/p)−Σ e(h k_p/d_p)| ≪ |h| P^(1/3)/D(P),
all sums over supporting ordinary p in the same band. It remains true after retaining any subset, including actual tame support a_p≤X. This follows from |e(u)−e(v)|≤2π|u−v| and summing 1/d. At H_P=max(1,ceil(L P/X)) with polylogarithmic L, the per-frequency error is o(sqrt(P/log P)) uniformly for X/log X≤P≤X^(6/5−ε). More generally the aggregate error in the normalized Fejér signed means is at most
  O((Y^(1/3)+(L/X)Y^(4/3))/[(log X)^(1+δ_F/3)(loglog X)^.5])
for polynomial Y, by summing each H_P P^(1/3)/D(P) geometrically. It is in particular o(X/log X) through Y≤X^(3/2−ε). Thus in these windows the carry criterion can be expressed in terms of the normalized single residual mismatch k_p/d_p with negligible unconditional comparison error. No equidistribution for k_p/d_p is established. Unlike nonzero b_p/p, the new fractions need not have distinct denominators.
