# Strong concentration of factorial valuation parity

This is standalone elementary theorem, strengthening the prior mean-square parity mass result. Let F=n!, v_p(F) usual valuation, and
M(n)=sum_{p: v_p(F) odd} v_p(F) log p.
For each fixed ε>0, the number of integers 1≤n≤X with |M(n)/log(n!)−1/2|>ε (omit n=1) is
O_ε(X exp(−c_ε log X/(loglog X)^2))
for some c_ε>0. Consequently the earlier factorial near-square cofactor exclusion for fixed c and δ holds with this substantially smaller exceptional set, because its Pell odd-orbit argument only requires M(n)>(1/3+constant)log(n!).

## 1. Uniform cancellation of a single prime parity

For odd prime p define a_p(n)=(-1)^{v_p(n!)} for n≥0. Legendre gives exact a_p(pr+s)=(-1)^r a_p(r) on 0≤s<p. Also a_p(r) is constant on r-blocks between successive multiples of p since no factorial valuation change occurs except at multiples p. On any consecutive integer interval I of length A, remove the first and last partial n-blocks at cost ≤2p. Complete n-blocks contribute p times alternating sum (-1)^r a_p(r) over consecutive r. Partition this into r-blocks of length p and at most two partial ones; each alternating sum has absolute value ≤1. Thus uniformly
|sum_{n∈I} a_p(n)| ≤ C(p+A/p)
for absolute C. This exact bound requires no assumption on parity of n or I endpoints.

## 2. Dyadic martingale of the weighted prime-sign sum

Take N=2^J, J integer, and probability space uniform integers n∈{N,...,2N−1}. Fix θ∈(0,1), define w_p=log p/(p−1) and
S(n)=sum_{odd p≤N^θ} w_p a_p(n).
We prove for every fixed η>0
P(|S(n)|>η log N) ≪_η exp(−c_η J/(log(2+J))²).
Indeed write S=∑_{j≥1} f_j, where f_j=sum_{odd primes 2^j≤p<2^{j+1},p≤N^θ} w_p a_p. There are at most J nonzero terms. Chebyshev ∑_{p≤x}logp≪x gives |f_j(n)|≤∑w_p≪1 uniformly. For i=0,...,J let E_i be averaging over the unique block of 2^i consecutive integers inside [N,2N) containing n, with block starts N+k2^i. E_0 is identity, E_J expectation; the associated sigma-algebras are decreasing as i increases. Put Δ_i=E_{i−1}−E_i for 1≤i≤J. The Δ_i S are martingale differences when read i=J,J−1,...,1, since E_i Δ_i=0.

If j<i, the single-prime cancellation bound above gives for either mesh 2^i or 2^{i−1},
|E_i f_j|+|E_{i−1}f_j| ≪∑_{p∈[2^j,2^{j+1})} w_p (p/2^i+1/p) ≪2^{j−i}+2^{−j}.
Therefore total contribution to |Δ_i S| from all j<i is bounded by an absolute constant (two geometric sums).

Let L=ceil(log₂(J+1)) and partition the remaining j into i≤j<i+L and j≥i+L. The first contributes O(L) by |f_j|≪1. For the second define the entire tail T_i(n)=sum_{p≥2^{i+L},p≤N^θ, p odd} w_p a_p(n). On any dyadic block of length 2^i, the difference between T_i's averages on the full block and on either half is at most its oscillation, which is at most its total variation along successive integer n in the block. At transition n→n+1, a_p can change only if p divides m=n+1. Its change is at most 2. For P=2^{i+L} we have
|T_i(m)−T_i(m−1)| ≤2∑_{p|m,p≥P} log p/(p−1)
 ≤(4/P)∑_{p|m}log p ≤4 log(2N)/P,
because the product of distinct prime divisors of m divides m. Summing over at most 2^i transitions bounds |Δ_i T_i|≪J 2^{−L}≪1, uniformly also when tail empty. Thus
|Δ_i S| ≤ C_0 log(2+J)
for an absolute constant C_0, every i,n.

The mean is O(1): from the single-prime bound, |E_J f_j|≪2^{j−J}+2^{−j}, summable. For sufficiently large J, η log N/2 exceeds |E_J S|. Azuma-Hoeffding for the J martingale differences yields
P(|S−E_J S|>η log N/2) ≤2 exp(−(η log N/2)^2/[2 J C_0² log²(2+J)])
 ≤2 exp(−c η² J/log²(2+J)).
Here the standard martingale inequality follows directly by conditional Hoeffding: any centered variable with |D|≤B has E(exp(tD)|past)≤cosh(tB)≤exp(t²B²/2), since its exponential is bounded by the chord joining ±B. Iterate conditional expectations through differences, apply Markov, optimize t. This proves the asserted concentration. All constants uniform in fixed θ, η after N sufficiently large.

## 3. Conversion to valuation mass

For n∈[N,2N), Legendre v_p(n!)=n/(p−1)+O(logN/logp) uniformly p≤N^θ. Thus total valuation mass over these odd p equals
n W_N + O(N^θ log N), W_N=∑_{odd p≤N^θ}w_p=(θ+o(1))logN
by prime number theorem and partial summation. Odd-valuation mass in same range equals
(n/2)(W_N−S(n))+O(N^θ log N).
The discarded p=2 contributes O(n); all remaining above N^θ have total valuation mass (1−θ+o(1))log(n!), because log(n!)=(1+o(1))n logN uniformly. Therefore outside the exceptional set in Section 2, truncated odd-mass ratio is θ/2+O(η)+o(1) and full ratio lies between θ/2−η/2+o(1) and 1−θ/2+η/2+o(1). Given fixed 0<ε<1/2 choose θ arbitrarily fixed close enough to 1, e.g. θ=1−ε/2, and η=ε/2; for all sufficiently large N the ratio differs from 1/2 by at most ε.

The resulting exceptional count on [N,2N) is O_ε(N exp(−c_ε logN/(loglogN)^2)). For arbitrary X, split into dyadic intervals (N powers of two), absorb the rows below sqrt X into O(sqrt X), and note for N≥sqrt X that logN≥(1/2)logX and loglogN≤loglogX. Sum N geometrically, obtaining claimed O_ε(X exp(−c'_ε logX/(loglogX)^2)). No pointwise assertion follows. The theorem is for actual factorial valuation parity, not a squarefree density claim on shifted factorials.

## 4. Immediate implication for near-square cofactor Pell exclusions

In the prior factorial near-square cofactor proof, the bounded rational orbit identity X=K^{-k}P_m(T;K), X=K V, F=K V², odd m=2k+1≥3, forced at every p|K, p>m, v_p(T)=(v_p(F)+1)/2 and bounded denominator; the identity gives log T=(1/(2m)+o(1))logF. The finitely many omitted primes contribute O_m(n), so if M(n)> (1/3+constant)logF this contradicts any bounded m≥3. Hence for fixed positive squarefree c and δ∈(0,1/2], the exceptional count in that prior theorem (actual F+c=z²(K t²+d), z>1,t≥F^δ, |d|≤t^{δ/2}) improves from O_{c,δ}(X/logX) to O_{c,δ}(X exp(−c_0 logX/(loglogX)^2)) by taking ε<1/6, with some c_0>0. The same strength applies to signed/arbitrary fixed shift extensions if their signed Pell orbit argument has been established separately. Still no exclusion of arbitrary cofactor shape.

Audit note: the large-prime variation tail is the crucial direct improvement over the previous mean-square method. It uses actual valuation transitions at p|m and elementary prime product ≤m, not independence or any unproved distribution beyond ordinary PNT for the mass normalization.

## 5. Uniform residue-mass concentration, even for growing moduli (elementary; subsumes parity)

For integers m≥2, 0≤a<m, define
M_{m,a}(n)=∑_{p:v_p(n!)≡a mod m} v_p(n!)log p.
For any fixed ε∈(0,1), all but
O_ε(X exp(−c_ε (log X)^{1−2α}/(loglog X)^2))
rows 2≤n≤X satisfy simultaneously (for any fixed 0<α<1/2)
|M_{m,a}(n)/log(n!)−1/m|≤ε/m for every 2≤m≤(log X)^α and all residues a. The constants may depend on α as well. One may instead take m≤sqrt(log X)/(loglog X)^2, with exceptional count O_ε(X exp(−c_ε(loglog X)^2)). No prime number theorem is required for this strengthened theorem; elementary Chebyshev estimates suffice.

Proof. Replace a_p(n) by g_{p,m,a}(n)=1_{v_p(n!)≡a mod m}−1/m, a centered indicator bounded by one, including p=2. From v_p((pr+s)!)=r+v_p(r!), the same complete n-block partition applies: for consecutive r in each p-block between multiples of p, v_p(r!) is constant; residues r+constant cycle through m classes, so the sum of g over that r-block (even if partial) deviates from zero by at most one, uniformly in m,a and block length. Thus |∑_{n∈I}g_{p,m,a}(n)|≤C(p+A/p), exactly as Section 1, with absolute C and no dependence on m. The function changes only at p|n+1, with jump size ≤1; the dyadic proof of Section 2 therefore applies verbatim with uniform constants. Include all primes p≤2N rather than only p≤N^θ: f_j now has j=1,...,J (including p=2), the mean and coarse sums still geometric O(1), middle and tail variation bound unchanged, no θ needed.

Let S_{m,a}(n)=∑_{p≤2N} w_p g_{p,m,a}(n). The exact azuma bound is
P(|S_{m,a}−E S_{m,a}|>u)≤2 exp(−u²/[C J log²(2+J)]), |E S_{m,a}|≤C,
with absolute C and J=log₂N. For every p≤2N, Legendre error |v_p(n!)−n/(p−1)|≪log(2N)/log p: valid also for p>n since then n/(p−1)≤2; multiplying by log p costs O(logN) per prime, and elementary Chebyshev π(2N)≪N/logN gives O(N) total. Hence uniformly in m,a and n∈[N,2N),
M_{m,a}(n)=n(W_N/m+S_{m,a}(n))+O(N), W_N=∑_{p≤2N} w_p.
Apply the same summed Legendre estimate at n=2N to ∑ v_p((2N)!)logp=log((2N)!) to see W_N=logN+O(1). Stirling or elementary integration also gives log(n!)=n logN+O(N) uniformly. Thus
M_{m,a}(n)/log(n!)−1/m=S_{m,a}(n)/logN+O(1/logN),
where the denominator replacement error is O(1/logN) since |S_{m,a}|≤W_N≪logN. Consequently for m≤M=o(logN), fixed ε and large N, exceeding ε/m requires |S−E S|>ε log N/(2m) once absolute O(1) errors absorb the gap (adjust 2 to 4 if desired). Its probability is ≤2exp(−c ε² logN/[m²(loglogN)^2]). Union over m≤M and all residues incurs ≤M² factor, which is absorbed by a reduction of c when M=(logN)^α, α<1/2, or M=sqrt(logN)/(loglogN)^2. For arbitrary X use M=(log X)^α (or the stated alternative) on all dyadic N≥sqrt X; comparable logs preserve estimates with constant changes. The rows n<sqrt X contribute negligibly. This proves the simultaneous theorem.

The parity M(n) of Section 3 is the m=2,a=1 specialization. In particular its concentration and the near-square corollary can be derived with no PNT, since this proof uses only elementary Chebyshev upper bounds and Legendre. The previous separate pointwise exclusions for m≥9 still use the classical short-interval PNT; those are distinct from this almost-all mass balance.
