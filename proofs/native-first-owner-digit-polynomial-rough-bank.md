# Actual first-owner wild digit: polynomial lower source bank

Setup: p odd, N=ord_p(2)≥3; h=v_p(2^N−1), c=log_p(2)/p^h mod p nonzero, and L_h(u)=log_p(u)/p mod p^h on p-units. No Wieferich assumption needed, but at a first square owner h≥2. For 1≤z<N, all 2^z−1 are p-units. The exact reflection identity and collision bound (independently audited earlier) give
Δ(z)=[L_h(2^{N−z}−1)−L_h(2^z−1)]/p^{h−1}=−c[z+N/(2^z−1 mod p)] in F_p.
Each fiber of Δ has O(√N) positions: for fixed 1≤d≤N−2, equality R(z+d)=R(z) gives d(sa−1)(a−1)=Na(s−1), where a=2^z mod p, s=2^d mod p. Quadratic leading coefficient ds≠0 because d<p; distinct z give distinct a. Thus for fiber A, |A|(|A|−1)/2≤2(N−2).

**Theorem.** There exist absolute θ>0 and c0>0 such that for every sufficiently large N=ord_p(2), at least c0 N^θ distinct rational primes q with d_q=ord_q(2)≥N^θ divide some actual lower 2^z−1, 1≤z<N, and satisfy L_h(q)≠0. Likewise at least c0 N^θ distinct d≥N^θ with d<N have L_h(Φ_d(2))≠0. This is a constraint on actual lower factors at the exact first-owner digit, not an upper bound on occurring p. In particular q need not be non-Wieferich to its own base p=q.

## 1. Uniform rough pairs

Let R=N^θ, and Σ be the z in [1,N−1] for which neither z nor N−z has an odd prime factor <R. Impose z odd if N even; impose z≡2 mod4 if N odd (then N−z is odd). Thus only the possible power of 2 in either number is 2 itself.

For any odd prime ℓ<R, the forbidden residue classes of z mod ℓ are 0,N, of cardinality ν(ℓ)=1 if ℓ|N and 2 otherwise. For squarefree odd d supported below R, CRT in the fixed parity progression gives
A_d = (N/g) ν(d)/d+O(ν(d)), g=2 or 4,
ν(d)=∏_{ℓ|d}ν(ℓ).
The local sieve density is g_s(ℓ)=ν(ℓ)/ℓ and g_s(2)=0, with multiplicative extension. Its dimension-two product condition has an absolute constant: the ratio (1−2/ℓ)/(1−1/ℓ)^2 differs from 1 by O(1/ℓ²), and the product of reciprocal (1−1/ℓ) over intervals satisfies Mertens uniform ratio. In particular
V_N(R)=∏_{3≤ℓ<R}(1−ν(ℓ)/ℓ) ≫ 1/log²R,
uniformly in N.

Use the fundamental lemma of the sieve, precisely Tao–Teräväinen, JEMS 2025, Lemma 5.1 (https://content.ems.press/assets/public/full-texts/serials/jems/27/4/13625437/online/10.4171-jems-1404.pdf), which under the product condition with dimension κ and constant K gives a relative O(e^{9κ−s}K^{10}) error plus O(∑_{d≤D}|r_d|), s=logD/logR sufficiently large. Apply the lemma to the nonnegative sequence counting odd parts of z(N−z) on the parity progression; this preserves every odd-prime divisibility predicate. Take D=N^{1/2} and θ a suitably small absolute constant, so s≥s0 and the relative error is less than 1/4. The aggregate CRT error is O(D log D) since ν(d)≤τ(d). This is o(N V_N(R)). Consequently
|Σ| ≍ N V_N(R) ≫ N/log²N,
uniformly in N.

For any d in [R,N^{1/2}] with no odd prime factor <R, we also have the uniform upper bound
#{z∈Σ:d|z} + #{z∈Σ:d|(N−z)} ≪ (N/d) V_N(R).
Indeed for the first write z=dk with 1≤k<N/d, dropping the parity restriction to obtain an upper bound. At each odd prime ℓ<R, d invertible so k avoids two classes 0,N/d or just one if ℓ|N. The same sieve sequence counts odd parts of (dk)(N−dk). Now D'=(N/d)^{1/2}, s'≥1/(4θ), still large; error O(D'logD')=o((N/d)V_N(R)) uniformly. The second follows by z↔N−z symmetry of the odd-prime predicates, dropping parity again. For d>N^{1/2}, the crude count of both multiples is at most 2N/d. Thus, conditioned on Σ, every possible d≥R has activation probability (d divides z or N−z) O(1/R): for d≤√N use O(1/d); for d>√N use O(log²N/d)=o(1/R). If d contains an odd prime <R, or 4|d, activation is impossible. 

## 2. Genuine source cover

All rational q dividing 2^z−1 are odd, with rank d_q dividing z and d_q>1. If d_q=2 then q=3, and by LTE v_3(2^z−1) is 1 when z even and zero otherwise on Σ, because 3 never divides z. Accordingly q=3 contributes a fixed value C to the full reflected log difference on Σ, with C=0 for N even and C=−L_h(3) for N odd. Every remaining active rank is ≥R.

Let T be the actual rational primes q with d_q≥R that divide a lower row and satisfy L_h(q)≠0. If no rank from T activates at z∈Σ, the full difference equals C. This can occur at most O(√N) times because the full difference is p^{h−1}Δ(z); if C not divisible by p^{h−1} modulo p^h it is impossible, otherwise one Δ fiber. Since |Σ|≫N/log²N, almost all z∈Σ have some rank from T active. The above uniform activation bound and the union bound imply 1−o(1) ≪ |T|/R. This proves the rational prime theorem.

For the cyclotomic version use 2^z−1=∏_{d|z}Φ_d(2), Φ_1(2)=1 and Φ_2(2)=3. Again d=2 contributes the same fixed C, all others have rank-activation threshold R, and nonzero Δ outside one fiber implies at least one active cyclotomic signature of d≥R. Identical covering proves the claim.

A stronger alternative form is available: either at least c√N/log²N such sources have ranks >√N, or the sources of ranks R≤d≤√N satisfy ∑1/d≫1, counted with multiplicity of their distinct source primes (and separately the distinct cyclotomic indices). Indeed the high-rank individual activation probability is O(log²N/√N); if fewer than sufficiently small c√N/log²N occur, they cover <1/4 of Σ, and the moderate-rank activation probability is O(1/d). This is a genuine pointwise constraint on every actual first-order exponent.

Limitations: no distribution assumption on p or its coindex; the elementary reflection is exact at all heights. The sieve is only to construct rough witnesses; no claim that any original row is squarefree, and no conclusion that source q itself is ordinary to base 2.
