# Arbitrary logarithmic exceptional savings in smooth-predecessor residue banks

31 December 2026. Quantitative strengthening of the density-one bank for both the quadratic and arbitrary fixed higher-power versions; no change in the exponent thresholds and no fixed-shift squarefree-infinitude claim.

Keep b,c, X=(log N)^w, L, and smooth-predecessor prime bank Q from those proofs, where s=|Q|=X^{1+o(1)}, q−1|L, L=N^{o(1)}. Let T=X^{1/2}/(log X)^A and discard primes for which r_q=ord_q(b)<T. The number discarded is at most ∑_{j≤T} log(b^j−1)/log X ≪_b T²/log X. Since the smooth-predecessor theorem gives s≫X/(log X)^C, choose A sufficiently large to discard o(s); retain s=X^{1+o(1)} and all r_q≥T. Each r_q divides q−1, so the multiplicity of any fixed integer order r is at most 2X/r by q≤2X and q≡1 mod r.

For h uniform modulo L let B(h)=#{q in the retained bank:b^h+c=0 mod q}. For any ordered J-tuple (with repetitions allowed) of primes q_i the joint event occurs on either no residue h or exactly one class modulo lcm(r_1,...,r_J). Indeed each separate equation is unsolvable or a single residue class modulo r_i and lcm divides L. Hence
 E_h B(h)^J ≤∑_{q_1,...,q_J} 1/lcm(r_1,...,r_J).

For fixed J the last sum is at most (X/T)^J X^{o(1)}. To prove this successively, let U=lcm of the already chosen orders (U=1 initially), so U≤(2X)^J. The ratio of new to old reciprocal lcm upon adjoining r is gcd(r,U)/r. Uniformly
 ∑_{q} gcd(r_q,U)/r_q ≤ 2X ∑_{T≤r≤2X} gcd(r,U)/r²
 = 2X ∑_{d|U} φ(d)∑_{T≤r≤2X, d|r}1/r²
 ≪ (X/T) τ(U)
 ≪ (X/T) X^{o(1)}.
The first bound uses order multiplicity. For the inner series, d≤T gives ≪1/(dT) by the tail of ∑m^{-2}; d>T gives ≪1/d². Multiplication by φ(d)≤d in either case costs O(1/T). The standard divisor bound τ(U)=X^{o(1)} is uniform for U≤(2X)^J at fixed J; it also holds when U=1. Iteration proves the moment estimate, including repeated primes.

Normalizing by s^J gives E(B/s)^J≪X^{-J/2+o(1)}. For any fixed 0<δ<1/2 call h good if B(h)≤s X^{-δ}. Markov yields a bad class fraction O(X^{-J(1/2−δ)+o(1)}). For any fixed M>0 choose J sufficiently large; the bad fraction is O((log N)^{-M}). All good h retain s(1−X^{-δ}) primes, so the original large-sieve counting exponents are unchanged. Consequently for any fixed M>0 and all parameters in the strict ranges of the original quadratic or higher-power bank, the number of exceptional indices in [N,N+N^θ] is O_M(N^θ/(log N)^M), uniformly for large N: the original good-class count O(N^{θ−η}) and the additive L error are both absorbed by that bound. The same applies to actual removed-power cofactors and the radical version.

In the robust subset theorem, take B(h)≤s/(2r_0), with r_0≤X^{δ} for some δ<1/2. The identical moment bound removes O_M(N/(log N)^M) rows in each [N,CN] at the bad-class stage, for arbitrary M. The good-class subset deletion has polynomial savings by the original uniform count, if r_0 is chosen in the strict ranges (and at the full relation-length scale under its strict τ<U/2 hypothesis). Thus all those short-subset/path restrictions may also hold after deleting O_M(N/(log N)^M) indices rather than merely o(N). No independence assumption on the retained orders is used; repetitions and CRT incompatibility are included.

All bounds concern arbitrary actual parity/power-free kernels below fixed polynomial thresholds. Higher-order square owners with large remaining cofactors are not excluded.

## Uniform increasing moments

The same recursion gives a stronger bound with a slowly growing moment, rather than merely arbitrary fixed-log savings. Let J=floor(a loglog X) for sufficiently small fixed a>0. The classical elementary maximum-divisor bound log τ(U)≪log U/loglog U, uniformly for U≥3, implies τ(U)≤X^{C a+o(1)} for every U≤(2X)^J, where C is absolute (for U≤X use τ(U)=X^{o(1)}; for X<U≤(2X)^J use loglog U≥loglog X). The per-step numerical factor in the recursion is absolute, so no fixed-J constant is introduced. Also X/(Ts)=X^{-1/2+o(1)}. Hence for fixed δ<1/2 the bad fraction is at most [X^{-1/2+δ+Ca+o(1)}]^J. Choosing a so Ca<(1/2−δ)/2 gives exp(−cδ log X loglog X), i.e. exp(−c loglog N·logloglog N). This remains valid for robust subsets since r_0≤X^δ for a fixed δ<1/2 when w>1. The polynomial good-class error and subpolynomial L error are both smaller for sufficiently large N. Thus the exceptional row count in every stated interval, and the number of deletions needed for robust subset properties, are O(N^θ exp(−c loglog N·logloglog N)) (θ=1 for the subset case), with the same strict polynomial-kernel thresholds.
