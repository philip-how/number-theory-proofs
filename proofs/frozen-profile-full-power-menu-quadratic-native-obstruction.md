# Frozen repeat profile across a full power menu: quadratic-log unilateral native-bank obstruction

1 January 2027. This improves the prime-multiplier harmonic alternative by preserving an old exact profile via two independent fixed congruence coordinates. It uses neither a global repeat cap nor reciprocal bank sparsity, and makes no claim that the profile is nonaugmentable on the original fixed shift. Let a,C>=2 be fixed coprime integers, sign sigma=+1 or -1. Fix an actual positive-exponent row n0 of a^n+sigma C^u0 for a fixed positive integer u0, with nonzero value, and any selected finite exact repeated odd-prime profile p_i,e_i>=2 of that value. The profile may be empty. Let

    V(Y)=#{odd p<=Y, p∤aC : Q_p(a)=0, Q_p(C)!=0}.

There exist fixed moduli L,M (specified below) with the following unconditional implication. Among fixed power shifts C^u for u positive and u=u0 mod M, call u blocked if the actual integer progression n=n0 modL admits no additional repeated odd prime beyond the selected exact p_i profile at arbitrarily large positive n, for that fixed shift. If the blocked powers have positive upper natural density in this fixed progression, then

    limsup_{Y->infty} V(Y)/(log Y)^2 > 0.                         (1)

In particular if V(Y)=o((log Y)^2), almost every admissible power exponent u (natural density relative to the fixed progression) is unblocked: on its fixed shift a^n+sigma C^u there are arbitrarily large actual positive n=n0 modL preserving the chosen old profile at its exact depths and obtaining at least one new repeated odd prime. This is stronger than a harmonic prime-multiplier share under much smaller native-bank envelopes, but concerns a different menu of power shifts. The sparsity premise is unknown; no fixed original shift closure.

## 1. Independent congruence coordinates and primitive rows

Take D=lcm_i ord_{p_i^(e_i+1)}(a) (D=1 if empty). Write g=gcd(n0,u0). Choose fixed L divisible by D and, for every prime p dividing D n0 u0, by p^(1+max(v_p(n0),v_p(u0),v_p(D))). Then g divides L, and all n=n0 modL have the same valuation as n0 at these primes. Choose M divisible by L and all ord_{p_i^(e_i+1)}(C). The progression u=u0 modM has the same valuations as u0 at primes dividing L. Thus every n=n0 modL, u=u0 modM satisfies g|n,u, and the pair (n/g,u/g) has no common prime factor dividing L. These fixed congruences ensure that the old exact profile is retained, because each a^n and C^u modulo p_i^(e_i+1) equals its old residue. Every other odd prime in a blocked shifted row occurs at most once: if it repeated then order periodicity for it and the fixed old profile would transfer the same repeats with the exact chosen old depths to arbitrarily large positive exponents in the same n AP, contradiction.

Fix kappa with 0<kappa<min(1,log a/(2log C)), and consider n in [X,2X], u in [1,kappa X]. The resulting N=a^n+sigma C^u is positive for large X (including minus) and

    log N >= X log a - O(1),  N<=exp(O_(a,C)(X)).

Suppose along arbitrarily large X there are B_X>=delta X blocked u in [1,kappa X], for a fixed delta>0 (equivalent after constants to positive upper relative density in the progression, reparametrize X). Retain those labels with gcd(n/g,u/g)=1. For each fixed u the number of compatible n is at least

    (X/L) phi(u/g)/(u/g) - O(tau(u/g)).

Indeed for primes dividing u/g but not L, standard inclusion-exclusion in the fixed AP for n/g gives density the product of (1-1/p), and for primes dividing L there is no common factor by construction; omitting those only increases the product. The error is bounded by one O(1) per squarefree divisor. The original number of n per AP is X/L.

The elementary bound sum_{j<=X} j/phi(j)=O(X) follows by expanding j/phi(j)=sum_{d|j} mu²(d)/phi(d), since sum_d mu²(d)/(d phi(d)) converges (Euler product). Thus Cauchy-Schwarz implies sum over the B_X distinct u/g of phi(u/g)/(u/g) >= B_X²/O(X). The total divisor error is O(X log X) from summing tau(j). Consequently the number S_X of retained primitive pairs is at least c_L delta² X² for all sufficiently large X of this subsequence. No distribution assumption about the blocked u is used.

## 2. Actual factors on blocked labels are native only

Let P be the fixed odd-prime palette consisting of all odd prime divisors of L and the selected old p_i (one can add any other fixed exceptions). Since a,C coprime and exponents positive, no factor of N divides aC. If a nonpalette odd p divides any blocked N, it is exact depth1 by blockage. If p is ordinary to a, its unique tame phase modulo d_p=ord_p(a) is compatible with the n AP (the actual n witnesses compatibility). As p∤L d_p, ordinary order lifting allows an additional square or any exact larger depth at p while preserving the fixed n AP, by choosing a wild digit modulo p and successive digits. Arbitrarily late positive exponents for this same FIXED u result, contradicting blockage. Thus Q_p(a)=0. If Q_p(C)=0 too, both a^n and -sigma C^u are Teichmuller units modulo p² with equal reductions, so they are equal mod p², again contradiction. Therefore all nonpalette odd factors belong to V and have exact depth1.

The total log mass of odd palette factors is O_P(1) per label because all selected old depths are fixed and every other factor is exact1. If both a,C are odd, the factor 2 could otherwise carry large mass. Freeze its exact valuation by including 2^(1+v2(a^n0+sigma C^u0)) in L and M before the construction above, making sure the valuations of n0,u0 at 2 are also fixed. This is compatible with the AP anchors and guarantees fixed v2 for all N. If exactly one base is even then N is odd. Thus total palette mass, including 2 if present, is O(X²). This refinement does not affect the primitive-pair count (all primes newly added to L are fixed and both valuations controlled).

## 3. Uniform rank-two lattice and low mass extraction

For a factor p of N, squaring the tame equality gives a^(2n)=C^(2u) modp independent of the sign. Put A0=a^(2g), C0=C^(2g). For the primitive pair (v,w)=(n/g,u/g), we have A0^v=C0^w modp. Let J_p=|<A0,C0 modp>|; the kernel lattice

    Lambda_p={(v,w) in Z² : A0^v C0^(-w)=1 modp}

has determinant J_p, since the map onto the generated cyclic group has that index. Multiplicative independence is immediate from coprimality of a,C. Every retained pair lies in the centered box |v|,|w|<=2X (using g>=1) and is primitive. Consequently the number of labels hit by a fixed p is O(1+X²/J_p), with absolute constant. Proof: if the box contains at most rank-one lattice vectors, there are at most two primitive integer vectors on that line; otherwise scale by X, choose shortest primitive lattice vector of length lambda, count parallel layers of spacing Delta/lambda where Delta=J_p/X²; since an independent vector lies in the fixed-size box, there are O(lambda/Delta) layers and O(1/lambda) points per layer, giving O(X²/J_p). No prime sieve or assumption on phases is needed.

The familiar two-generator collision inventory gives

    sum_{J_p<=T} log p <<_(a,C,g) T^(3/2),
    sum_{J_p<=T} log p/J_p <<_(a,C,g) sqrt T.

Indeed monomials A0^i C0^j with 0<=i,j<=ceil sqrt T must collide mod p when J_p<=T. After common factors are removed, their nonzero differences range over O(T) fixed integers of log size O(sqrt T); the product log size bounds the distinct prime mass. Dyadic summation gives the second bound. Thus the aggregate log mass of all nonpalette factors with J_p<=T across the entire retained primitive sample is at most

    O(X² sqrt T + T^(3/2)).

Take T=epsilon X² with fixed sufficiently small epsilon>0 depending on delta and all fixed data. The bound is O((sqrt epsilon+epsilon^(3/2))X³), while the sample total log size is >=c_L delta² (log a) X³-O(X²). The fixed palette has only O(X²) total log mass. More explicitly each pair lacking any nonpalette source J_p>T must pay its full log N>=X log a-O(1) from the low bank or palette. The count of such pairs is O((sqrt epsilon+epsilon^(3/2))X²+X), less than S_X/2 by choice of epsilon. Therefore >=c'_delta X² actual blocked labels have a genuine V source with J_p>T.

Each such source can occur on at most O(1+X²/T)=O_epsilon(1) retained labels by the lattice bound. Selecting one per label ensures >=c''_delta X² distinct actual native mismatch primes, all at height Y_X=exp(K X) for a fixed K large enough. Along this subsequence V(Y_X)/(log Y_X)^2>=c''_delta/K²>0, proving (1). The complement gives the stated full-density augmentation alternative.

No lower bound on the number of repeat primes on the original fixed shift is asserted. This result starts from arbitrary actual exact selected repeats on one row and either most admissible powers produce additional repeats preserving that profile, or the base-native mismatch bank has genuinely quadratic logarithmic-growth limsup. The actual menu exponents u vary but the native bank is fixed for the original fixed bases a,C. The proof is elementary apart from standard lattice counting and the elementary multiplicative average. No GRH, abc, or prior-art novelty assertion.
