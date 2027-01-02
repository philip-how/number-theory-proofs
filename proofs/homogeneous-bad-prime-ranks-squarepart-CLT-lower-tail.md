# Actual homogeneous squarepart amplification: Gaussian envelope and logarithmic lower-tail bound

2 January 2027. AI-assisted unconditional necessary conditions under a bad-prime-rank premise. This sharpens the leading density-one amplification in proofs/homogeneous-fixed-shift-B-free-density-squarepart-transfer.md. It does not prove the premise false or establish an upper bound on an unrestricted actual squarepart.

Fix a nonnegative color s with squarefree seed 2^(2^s)+1. Assume that for every sufficiently large odd prime r, the actual row 2^(2^s r)+1 is nonsquarefree. By the exact homogeneous rank criterion, this supplies a genuine base-two Wieferich prime p_r of tame order 2^(s+1)r, with p_r²|2^(2^s r)+1, for each such r. Take
    Q_s(m) = ∏_{p} p^floor(v_p(2^(2^s m)+1)/2)
for odd positive integer multipliers m (the actual largest square-root divisor). Write L=loglog X when m is sampled uniformly among odd positive integers ≤X.

**Theorem.** Under the premise above:

1. The normalized actual log excess has the Gaussian LOWER stochastic envelope
    limsup_(X→∞) P[ (log(Q_s(m)/m)−L²/2)/(L^(3/2)/sqrt(3)) ≤ z ] ≤ Φ(z)
for every real z, where Φ is the standard Gaussian CDF. Thus for example the actual lower quantiles of the log squarepart excess are at least the corresponding Gaussian quantiles at this second-order scale; no matching upper quantile claim is made. Also E log(Q_s(m)/m)≥L²/2−O_s(L).

2. For every 0≤ρ<1/2,
    P[ log(Q_s(m)/m)≤ρ L² ] ≤ exp(−(I(ρ)−o(1)) L)
where
    I(ρ)=sup_{t≥0} [1−(1−e^(−t))/t−tρ] >0
(with the continuous value 0 at t=0, and I(0)=1). Equivalently the relative count of these actual rows is O((log X)^(-I(ρ)+o(1))). At any fixed ρ<0 there is even an exp(−c_ρ L²+O_s(L)) upper bound. These are lower-tail upper bounds, not assertions of a matching large-deviation rate for actual Q_s. One can replace L by loglog m in both normalized statements, discarding m<X^(1/2) of negligible relative frequency.

Both conclusions hold simultaneously for any fixed finite menu of such colors under their respective bad-prime-rank premises, with the same Gaussian comparison variable (the ordinary divisor set of m drives the common lower envelope).

## 1. Uniform coindex deficit bound from the ordinary prime rank sieve

Put C=2^(s+1). For each sufficiently large odd prime r let k_*(r) be the least positive integer k for which an actual prime divisor p of exact native order Cr is p=1+Ckr. It can be defined as infinity if no such p exists; under our premise a squareowner guarantees existence. Define
    η_r=max(0, log((log r)/k_*(r))),
taking η_r=0 if k_*=∞. This deficit is nonnegative. For r in a dyadic interval [Y,2Y] and t≥0, the event η_r>t implies a pair of primes r, 1+Ckr with 1≤k≤e^(−t) log(2Y). The standard uniform two-linear-form upper-bound sieve, for each fixed k≤log(2Y), bounds its count by
    O_C[ Y/(log Y)^2 · (k/φ(k))² ].
One may use the previously audited prime-rank coindex quantile sieve. Its uniformity follows by sieving the two linear forms r, Ckr+1 on r∈[Y,2Y], with at most two residue classes per prime; the local density corrections at primes dividing Ck cost at most O_C((k/φ(k))²). The elementary mean bound ∑_{k≤K}(k/φ(k))²≪K holds via nonnegative squarefree divisor convolution with prime coefficient O(1/p). Summing and using the PNT gives the uniform dyadic prime-tail estimate
    #{Y≤r≤2Y prime: η_r>t} ≪_C e^(−t) Y/log Y,           (1)
including all t≥0 (if the k cutoff is below 1 the set is empty). No conjecture about Wieferich primes is used; ignoring native membership only enlarges the sieve count.

Integrate (1) to get both ∑_{Y≤r≤2Y} η_r≪Y/log Y and, for any fixed 0<λ<1,
    ∑_{Y≤r≤2Y} (e^(λη_r)−1) ≪_{C,λ} Y/log Y.
Indeed integrate λ e^(λt) times the tail. Dividing by Y and summing dyadic intervals yields
    ∑_{r≤X} η_r/r ≪_C L,
    ∑_{r≤X} (e^(λη_r)−1)/r ≪_{C,λ} L.                 (2)
Small primes can be omitted or assigned zero deficit without affecting these bounds.

## 2. Actual squarepart lower bound and exponentially light deficit

Choose one true squareowner p_r for each sufficiently large prime rank r. These primes are distinct because the order Cr specifies r. For every odd m divisible by r, the row inherits p_r² (the exponent quotient m/r is odd); therefore Q_s(m) is at least the product of these p_r over the distinct covered prime divisors of m. Since p_r≥r k_*(r),
    log p_r ≥ log r+loglog r−η_r.
Fix a large constant R_0 beyond the exceptional ranks. Define additive variables on odd m:
    W(m)=∑_{r|m prime,r>R_0} loglog r,
    E(m)=∑_{r|m prime,r>R_0} η_r,
    D(m)=log m−∑_{r|m prime,r>R_0} log r ≥0.
Thus the exact pointwise necessary inequality is
    log(Q_s(m)/m) ≥ W(m)−E(m)−D(m).                 (3)

For an odd integer divisor d≤X, its divisibility probability on uniform odd m≤X is 1/d+O(1/X) and is bounded by 3/d for large X. Accordingly (2) gives E E(m)=O_C(L) and E D(m)=O_{R_0}(1): the latter consists of all log-prime factors at finitely many omitted primes plus extra valuations j≥2 at other primes, whose expected sum converges ∑ log r/r².

There is a stronger tail bound for the combined deficit. For λ∈(0,1), e^(λ E(m)) has a nonnegative squarefree divisor expansion with prime coefficients e^(λη_r)−1. Summing the divisor expansion against divisibility probabilities bounded by 3/d gives
    E[e^(λ E(m))] ≤ 3∏_{r≤X}(1+(e^(λη_r)−1)/r) ≤ exp(O_C,λ(L)).
Similarly the multiplicative function e^(λ D(m)) has nonnegative divisor-convolution coefficients (its prime-power values are nondecreasing). For r>R_0 its first nonzero increment is at r², and its reciprocal-weight sum over positive exponents is O_λ(r^(λ−2)), summable over r for λ<1. At finitely many omitted primes the geometric reciprocal sum converges as well. Thus E[e^(λ D(m))]=O_{R_0,λ}(1). Combine by Cauchy–Schwarz with λ=1/4 (so 2λ<1), then Markov: for every fixed ε>0,
    P(E(m)+D(m)>εL²) ≤ exp(−(ε/4)L²+O_C,R_0(L)).     (4)
This is much smaller than any fixed negative power of log X. Also E+D=o_p(L^(3/2)) by the elementary expectation bounds, where o_p means convergence to zero in probability after normalization.

## 3. Weighted Erdős–Kac law (elementary moment replay)

Set Y=X^(1/L²) and
    W_Y(m)=∑_{R_0<r≤Y,r|m} loglog r.
Its independent model replaces the prime divisibility indicators by independent Bernoulli variables I_r of probabilities 1/r. Let μ_Y=∑_{R_0<r≤Y} loglog r/r and v_Y=∑ (loglog r)²(1/r−1/r²). Standard Mertens for primes with partial summation gives
    μ_Y=L²/2+O(L log L),
    v_Y=L³/3+O(L² log L).
Indeed loglog Y=L−2 log L, and the corresponding full sums through Y have leading terms (loglog Y)²/2 and (loglog Y)³/3. Lower finite cutoffs affect only constants.

For any fixed integer k, expand the kth centered moment of W_Y−μ_Y in ordered tuples of at most k prime coordinates. Repeated indicators simplify because I_r²=I_r, and centered products expand into at most 2^k ordinary products with coefficients bounded solely in k. For any subset of distinct coordinates, its odd product d≤Y^k=X^o(1), and the joint actual probability is 1/d+O(1/X), versus exactly 1/d independently. Thus the error between the centered kth moments in actual and independent models is O_k(L^k Y^k/X)=X^(-1+o(1)). It remains negligible after normalization by v_Y^(k/2).

The independent normalized moments converge to Gaussian moments: cumulants add, first centered cumulant zero, variance v_Y, and for each fixed j≥3 the centered jth cumulant at r has absolute value O_j((loglog r)^j/r), by expanding log(1+(e^t−1)/r) at t=0 (centering affects only the first cumulant). Their sum is O_j(L^(j+1)), by Mertens, so normalized cumulants tend to zero for j≥3, since L^(j+1)/L^(3j/2)→0. The moment–cumulant identities and Gaussian moment determinacy give the CLT for independent and actual truncated variables.

The nonnegative omitted tail W−W_Y has expectation O(L log L), using the Mertens reciprocal mass from Y to X and the divisibility error O(L π(X)/X). Hence the omitted tail divided by L^(3/2) tends to zero in probability. The same is true for the centering error μ_Y−L²/2. Slutsky gives the precise actual law
    (W(m)−L²/2)/(L^(3/2)/sqrt(3)) ⇒ N(0,1).              (5)
Combining (3), (5) and E+D=o_p(L^(3/2)) gives the asserted CDF upper bound (add an arbitrary small positive slack to z, then let it decrease to zero). Taking expectations in (3), using Mertens through X for W and (2), gives the mean lower bound. For finitely many colors use the same W and the sum of their light deficits, which is still o_p(L^(3/2)).

## 4. Lower large deviations by random thinning and the upper-bound sieve

Now only an upper bound on the actual probability of small W is needed. For fixed t≥0 and primes R_0<r≤Y define w_r=exp(−t loglog r/L)∈(0,1]. Select each such prime independently into a test sieve collection J with probability 1−w_r. For every m,
    ∏_{r|m,R_0<r≤Y} w_r = P_J(m avoids every selected divisor r).
Fix any selected J. The ordinary dimension-one upper-bound sieve on odd integers m≤X, sieving only the selected primes in [R_0,Y], gives
    P_m(no selected r divides m) ≪ ∏_{r∈J}(1−1/r)+X^(−1+o(1)),
uniformly in J. To justify this bound, use upper sieve weights supported on squarefree d≤Y^A for a sufficiently large fixed A, with |λ_d|≤1; their upper main product is an absolute constant multiple of the sieve product by the fundamental lemma (dimension ≤1 uniformly for any subcollection of primes). The divisibility error O(1/X) summed over d≤Y^A is X^(−1+o(1)). The condition for dimension one holds uniformly since dropping factors can only decrease the inverse product over each prime range. One can alternatively take standard Selberg upper weights and the same growing subpower level. The known ordinary sieve used in the coindex estimate suffices.

Average this bound over independent selection. As W≥W_Y and t≥0,
    E_m exp(−tW/L)
      ≤ E_m exp(−tW_Y/L)
      ≪ ∏_{R_0<r≤Y}[1−(1−w_r)/r]+X^(−1+o(1))
      ≤ exp(∑_{R_0<r≤Y}(w_r−1)/r+O(1))+X^(−1+o(1)).
Mertens and partial summation give
    ∑_{R_0<r≤Y} [exp(−t loglog r/L)−1]/r
        = L ∫_0^1 (e^(−t v)−1) dv + o(L)
        = L[(1−e^(−t))/t−1]+o(L),
for fixed t (continuous at zero). To see the first equality, reciprocal prime measure has cumulative mass loglog z+O(1), so after changing variable loglog z/L it is L times Lebesgue measure to bounded endpoint error; loglog Y/L→1. The product term is exp(−O_t(L)), so the X error is negligible.

For any fixed α≥0, Markov applied to exp(−tW/L) gives
    P(W≤α L²) ≤ exp(L[tα+(1−e^(−t))/t−1]+o(L)).
For α<1/2 take the supremum over fixed t≥0 in the negative exponent. The function I(α) in the theorem is positive on [0,1/2), by the expansion (1−e^(−t))/t=1−t/2+O(t²), and I(0)=1 by t→∞. It is continuous on (0,1/2) as a finite convex supremum, and right-continuous at zero because for each fixed t the expression tends to its α=0 value and 0≤I≤1. Thus
    P(W≤α L²) ≤ exp(−(I(α)−o(1))L).
Formally the limsup normalized log bound follows by fixing t, taking X→∞, then taking the supremum; no uniform t error is assumed.

Finally by (3), for any ε>0 with ρ+ε<1/2,
    P(log(Q_s(m)/m)≤ρ L²)
        ≤ P(W≤(ρ+ε)L²)+P(E+D>εL²).
The second term is exp(−cεL²+O(L)) by (4), negligible relative to exp(−O(L)). Let ε↓0 to get the stated exponent. If ρ<0, W≥0 directly forces E+D≥|ρ|L², giving the stronger bound from (4). This proves all claims.

No theorem bounding the actual squarepart from above is proved. In particular an eventual bad-prime-rank spectrum is consistent with every lower bound here. The new quantitative statements isolate how rarely a comparatively small actual squarepart could occur under that spectrum; to obtain a fixed-shift squarefree-infinitude result would still need a contradictory upper-sector estimate or exclusion of the unrestricted native high-height owners.
