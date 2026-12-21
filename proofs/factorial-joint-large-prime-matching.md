# Joint distinct large prime matching for several bounded rational factorial shifts

AI-assisted proof note, 22 December 2026. We modify the phase argument of Convariance, [*Distinct prime divisors of polynomially shifted factorials*](https://hexagonmath.org/pdf/2612.01395v1), §§2–4. For the fixed-shift problem this gives distinct ordinary prime witnesses on moving multiplicative rays, not exterior lifts at a single fixed shift.

## Statement

Fix s≥1 and sequences f_{n,j} (1≤j≤s), each taking values in a fixed finite subset of Q\{0}, with |f_{n,1}|,…,|f_{n,s}| pairwise distinct at each n (no restriction on how the types depend on n). Let a be a fixed common denominator and M_{n,j}=a(n!+f_{n,j})>1 for all sufficiently large n. For each N, one can assign distinct primes p>N dividing M_{n,j} to all but o(N) of the sN labels (n,j), n≤N. The Hall deficiency bound is uniform: one such matching retains all but o(N) labels even on restriction to any subsequently chosen subset.

In particular for fixed squarefree a≥2, put f_{h,1}=−a and f_{h,2}=(-1)^h/a. This gives distinct primes jointly for h!−a and a h!+(-1)^h (the common denominator factor a is irrelevant for p>N). Hence at least (2−o(1))log X/loglog X distinct primes p≤X yield shifts c=ap with an internal bad row near p or near 2p. The two disjoint prime lists both have (1−o(1)) times this scale, and the endpoint offset is o(p) after deleting o(N) labels with p≤N B(N), any B(N)→∞ and B(N)=o(log N). Any finitely many distinct integer multipliers a≥2 can be incorporated jointly with their two families, since their magnitudes a and 1/a are all distinct.

## A simultaneous phase for s Taylor orders

Fix K≥1 for bounded relation exponents and 0<ε<1/10. Choose odd primes q_1<...<q_s, all q_i>K+3, separated by q_{i+1}>4q_i/ε, and with H_0=ceil(3q_s/ε)<q_1². This is possible by taking q_{i+1}≤8q_i/ε via Bertrand and then choosing q_1 large enough. We require the phase inequality only for 1≤k≤2q_i/ε and k≠q_i when targeting q_i.

Put b_i=iε/(4s) and choose δ>0 with δ log(2H_0)≤ε/(40s). Prescribe on primes ℓ≤H_0 the additive phase θ_ℓ=−δ log ℓ, plus b_i if ℓ=q_i. Extend additively to θ(k). If k≤2q_i/ε, it contains no larger boosted prime q_j (j>i), and contains at most one boosted prime factor counted with multiplicities since k<H_0<q_1². Thus:
* If k=q_i t with t≥2, θ(q_i)−θ(k)=δ log t>0.
* Otherwise any boost in k is smaller than b_i by at least ε/(4s), so θ(q_i)−θ(k)≥ε/(4s)−δ log(2H_0)>0.
All these finitely many differences are less than ε/2. Unique factorization makes the logs of the primes rationally independent. The continuous flow τ↦(τ log ℓ mod 1) is dense on the torus (integrate each nontrivial torus character over 0≤τ≤T). Approximate the θ_ℓ phases closely enough to obtain a single τ>0 and λ>0 such that 2λ < {τ log(q_i/k)} < ε/2 in every required case.

For n∈[εN,N] use φ(n)={τ log(n/N)+β}. An averaging choice of β lets us discard at most εN indices with φ(n)>1−ε. Let w=N/sqrt(log N). Choose a fixed fine grid G={jN/J:0≤j≤J} and remove indices within w of its points. The final set U loses at most 2εN+O(Jw)=2εN+o(N) indices.

For any nonempty index support T⊆U choose m maximizing φ(m). For each i, fixed c_i>0 sufficiently small ensures that |kn−q_i m|≤c_iN implies k≤2q_i/ε and |τ log(kn/(q_i m))|≤λ. For k≠q_i in this range,
 φ(n)≡φ(m)+{τ log(q_i/k)}+τ log(kn/(q_i m)) mod 1.
The increment is in (λ,ε), without wraparound, contradicting maximality. Thus the only active order near q_i m is q_i. Choose J in the preceding paragraph so large that q_iN/J+q_iw<c_iN for every i, for all large N. If (a_0,b_0) is the grid cell containing m, then for every i the interval [q_i a_0−q_iw,q_i b_0+q_iw] has only active order q_i, and no active level within q_iw of either endpoint q_i a_0,q_i b_0, by the grid deletions. The same cell serves every i.

## Bounded relations and the valuation matching

Suppose ∏_{n∈U,j≤s}(1+f_{n,j}/n!)^{e_{n,j}}=1 with integer |e_{n,j}|≤N^K, not all zero. Take logs and Taylor-expand. Let active n if its exponent vector is nonzero, and define C_{n,k}=∑_j e_{n,j}f_{n,j}^k. At a real cutoff u=q_i a_0 or q_i b_0, truncate at levels kn≤u. Every denominator divides a fixed constant times floor(u)!: indeed (n!)^k divides (kn)!, k≤O_{ε,q_s}(1) for retained terms, and all rational coefficient denominators divide a fixed power of a. The truncated sum is therefore zero or of magnitude at least exp(−u log N−O(N)). There are no levels in the surrounding gap q_iw. As n≥εN, the tail is at most exp(−(u+q_iw)(log N−O(1))+O_K(log N)), smaller than this rational lower bound. Thus both partial sums vanish. Subtracting isolates
 ∑_{n∈(a_0,b_0)∩U} C_{n,q_i}/(n!)^{q_i}=0
for each i. Each nonzero C_{n,q_i} has magnitude at least a^(−q_i), and all are O(N^K); since successive (n!)^(−q_i) have ratio O(N^(−q_i)), the first nonzero term would dominate. Hence every C_{n,q_i} in this cell vanishes.

For a given n, the s×s matrix (f_{n,j}^{q_i}) is nonsingular, because all q_i are odd, so signs factor by columns, and the remaining generalized Vandermonde on distinct positive |f_{n,j}| is nonsingular. One proof uses Descartes' rule: a nonzero linear combination with s monomials t^{q_i} has at most s−1 positive roots, so the rows cannot be dependent. Therefore every exponent at n=m is zero, contradicting m being active. This proves bounded-height injectivity.

For any subset S of labels and B=floor(N^K), distinct products with exponents in {0,…,B} restricted to retained labels number (B+1)^{|S_U|}. The coordinates at p≤N admit exp(O(N)) possibilities because s,K are fixed and each coordinate is O(N^{K+2}log N). For d distinct primes >N occurring in S, the numerator valuation coordinates are nonnegative (denominators a n! have no such prime), and have total O(N^{K+2}); if d≤sN their logarithmic number is at most (K+1)d log N+O(N) by stars and bars and d log(N/d)=O_s(N) from above. Thus
 K |S_U| log N ≤ (K+1)d log N+O(N).
If d>sN there is no deficiency. Uniformly in S, the Hall deficiency is bounded by 2sεN+sN/(K+1)+o_{s,ε,K}(N); first let N→∞, then ε→0 and K→∞. Hall's theorem with that many universal dummy targets gives the stated near-complete matching.
