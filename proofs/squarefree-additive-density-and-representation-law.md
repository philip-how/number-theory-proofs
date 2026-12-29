# Limiting law of normalized squarefree additive representations

AI-assisted research note, 29 December 2026. This is a distributional strengthening of a known finite-cover equivalence in the dyadic case. Sun and Zhao, [The optimal scale in Linnik's microsquare problem for almost all integers](https://arxiv.org/abs/2609.13894), Theorem 6.2, already proved that no finite covering by the orders of 2 modulo odd prime squares is equivalent to almost-all odd integers being a squarefree number plus a positive power of two. We do not claim that equivalence as new. The conclusions below concern a limiting probability law and arbitrary fixed additive sets; they do not prove no finite cover, all large representations, or a fixed-shift squarefree-infinitude theorem.

## 1. Arbitrary fixed set plus squarefree numbers: exact density

Let A be a nonempty set of positive integers, SF the positive squarefree integers, and let S be the closed profinite subset of Zhat having nonzero residue modulo p² for every prime p. Put K=closure(A)+S in Zhat, with normalized Haar measure μ. Then

    d(A+SF)=μ(K),                                                    (1)

where d is natural density. In particular the density exists for every such A. The analogous formula holds for k-free integers, replacing every p² by p^k for fixed k≥2.

For Y≥2 let M=prod_(p≤Y) p² and let K_Y be the cylinder of residues r mod M for which at least one a∈A has r−a nonzero modulo every p² with p≤Y. Each such a may depend on r. The cylinders decrease to K: in the forward direction this follows from the projections of closure(A)+S; conversely the closed sets of a∈closure(A) satisfying these finite requirements are nested nonempty, hence have common point by compactness. Thus μ(K_Y)↓μ(K).

Choose one actual integer a_r∈A for each locally admissible r mod M and let B be the maximum chosen a_r (or zero if no such r). For n>B, n≡r mod M, failure of n∈A+SF implies that some p>Y with p≤sqrt(X) has p²|n−a_r, if n≤X. As gcd(M,p)=1, for each such p its candidates in that progression number ≤X/(M p²)+1. Summing over at most M admissible r gives at most

    X sum_(p>Y) 1/p² + M sqrt(X) + B

integers n≤X in K_Y but not A+SF. On the other side every A+SF integer belongs to K_Y, for all Y. For fixed Y this gives lower density ≥μ(K_Y)−sum_(p>Y) 1/p² and upper density ≤μ(K_Y). Let Y→∞ to obtain (1). The k-free proof is identical with X^(1/k) and the convergent reciprocal p^k sum. No uniform bound on a_r is needed for this qualitative conclusion; Y is fixed before X tends to infinity.

The same count works relative to any fixed residue progression by replacing M by its least common multiple with the progression modulus and taking Y large enough to contain that modulus's prime support, then restricting to the compatible residues. In particular for odd n and A={2^j:j≥1}, the local failure cylinder is exactly the existence of a finite cover of the exponent integers by classes modulo ord_(p²)(2) assigned to odd p according to the residue r. The no-finite-cover equivalence for almost-all odd n is Sun–Zhao Theorem 6.2, as noted above; (1) gives the exact density of nonrepresentable integers even if a cover exists, and extends to arbitrary A.

## 2. A normalized representation law for powers of two

Let X_K=2^K. Choose n uniformly from the odd integers in (X_K,2X_K]. Write

    R_K(n)= (1/K) #{1≤j≤K : n−2^j is positive squarefree}.

All allowed positive powers in this interval are exactly j=1,...,K, so this is the full representation count divided by K. Let C be a random profinite integer conditional on being odd; its odd-prime squared residues are independent uniform residues. Let t be an independent Haar point in Zhat. For p odd, 2^t modulo p² is well-defined from t modulo ord_(p²)(2). Define

    δ_Y(C)= int_Zhat prod_(3≤p≤Y) 1_{C≠2^t mod p²} dt,
    δ(C)=lim_(Y→∞) δ_Y(C).

The limits exist by monotonicity; δ(C) is a measurable random variable in [0,1]. Then

    R_K converges in law to δ(C); more strongly, in Wasserstein distance W_1.  (2)

All positive real moments converge, since these variables lie in [0,1]. For integer k≥1 the limiting moments are explicitly

    E δ(C)^k
       = int_(Zhat)^k prod_(p odd) (1−ν_p(t_1,...,t_k)/p²) dt_1...dt_k,    (3)
    ν_p(t_1,...,t_k)=|{2^(t_i) mod p²:1≤i≤k}|.

All products in (3) converge by ν_p≤k; repeated residues are counted once. In particular

    E δ = prod_(p odd)(1−1/p²)=8/π².

Proof of (2). For fixed Y, truncate squarefreeness of n−2^j to primes ≤Y and denote the normalized count by R_{K,Y}(n). Every term is odd so p=2 is automatic. For each n the indicator in j is periodic of period dividing L_Y=lcm_(3≤p≤Y) ord_(p²)(2). The difference |R_{K,Y}(n)−δ_Y(n)| is uniformly ≤L_Y/K. The law of n modulo the fixed M_Y=2 prod_(3≤p≤Y)p² tends in total variation to its uniform odd residue law, by complete cycles. Hence R_{K,Y} tends in W_1 to δ_Y(C).

On the other hand, for each j and p>Y odd with p≤sqrt(2X_K), there are ≤X_K/(2p²)+1 odd n in the indicated interval and class n≡2^j mod p². (For K≥1 the interval has exactly X_K/2 odd integers.) Summing this bound over j and p, dividing by K and X_K/2, gives

    0≤ E(R_{K,Y}−R_K) ≤ sum_(p>Y) p^−2+O(X_K^−1/2).                 (4)

The joint comparison uses the same n, so it bounds the W_1 distance. Similarly, conditioning on the finite low residues of C and integrating in t, the independent tail residues give

    E(δ | {C mod p² : 3≤p≤Y})
       = δ_Y(C) prod_(p>Y)(1−1/p²).                                (5)

To see this, first use finite further cutoffs, whose probability factors at each fixed t, then let the cutoff tend to infinity by bounded convergence. Thus E(δ_Y−δ)≤sum_(p>Y)p^−2. The triangle inequality for W_1 gives (2) by first letting K→∞ for fixed Y and then letting Y→∞. Formula (3) follows from Fubini with k independent exponent coordinates, finite prime products, and bounded convergence. Every continuous function on [0,1], in particular every x^s for fixed real s>0, has convergent expectation under (2).

There is also an unconditional quantitative version of (2), using the companion [uniform congruence sieve transfer](congruence-sieve-subexponential-DNF-transfer.md). In the truncated exponent tests for R_{K,Y}, every period ord_(p²)(2) is at most D=floor(Y²). Take Y=floor(exp(c0(log K)^(1/3))) for a sufficiently small absolute c0>0. The companion theorem uniformly bounds |R_{K,Y}(n)−δ_Y(n)| by D^−1+O(K^−1/2)+exp(−c(log D)^4). Indeed choose c0 so the exp(C(log D)^3)/K term is at most K^−1/2. Also log M_Y=O(Y log Y)=o(K), so the total variation of empirical odd residues on (2^K,2^(K+1)] from the uniform odd residues modulo M_Y is exponentially small in K. The tail sums in (4) and (5) are O(1/Y). The same triangle inequality gives, for some absolute c1>0,

    W_1(law(R_K),law(δ))=O(exp(−c1(log K)^(1/3))).

No corresponding rate for the mass of the zero atom is claimed. This is a metric rate for the normalized law, not a bound on bad odd integers under Conjecture 2.

This is a genuinely nondegenerate limiting law. At p=3 the subgroup generated by 2 modulo 9 consists of all 6 units. The variable δ_3 is 5/6 with probability 2/3, and 1 with probability 1/3; its variance is 1/162. From (5) with Y=3, E(δ|C mod9)=δ_3·9/π². The variance decomposition therefore gives

    Var(δ)≥1/(2π⁴)>0.

Granville–Soundararajan's earlier normal-order theorem already implies absence of a constant normal order for dyadic representations; this bound and the full limiting law specify that nonconstant behavior.

## 3. Zero atom, finite covers, and uniform-gap conjecture

A finite cover for a profinite shift C means that δ_Y(C)=0 for some finite Y, equivalently that every exponent is covered by the congruence classes determined by its finitely many odd-prime squared residues. This event implies δ(C)=0 pointwise. The converse holds almost surely: for δ_Y(C)>0, by (5) and conditional Markov applied to (δ_Y−δ)/δ_Y,

    Pr(δ=0 | {C mod p²:3≤p≤Y}) ≤ 1−prod_(p>Y)(1−1/p²).

Thus Pr(δ=0 and δ_Y>0) is at most the same tail, tending to zero. Since the event δ=0 with no finite cover is contained in all these events, it has probability zero. In particular

    Pr(δ=0)=Pr(some finite cover).                                 (6)

This identifies the zero atom by the exact failure density in (1). It is useful to distinguish two formerly different-looking covering hypotheses. Granville–Soundararajan, [A binary additive problem of Erdős and the order of 2 mod p²](https://dms.umontreal.ca/~andrew/PDF/wieferich.pdf), Conjecture 2 is equivalent to absence of any finite cover, hence by (6) to the absence of an atom at zero. Their stronger Conjecture 3, a fixed positive lower bound on uncovered density for every finite covering attempt, is equivalent to ess inf δ>0. Indeed a uniform lower bound persists in δ_Y↓δ. Conversely any finite phase assignment yielding δ_Y<c occurs on a positive-measure cylinder of C (choose C≡2^a mod p² by CRT for each assigned class; unassigned primes within Y can be made noncontacts by C≡0), so δ≤δ_Y there and ess inf δ<c. This recovers their distinction without requiring any uniform gap to deduce (6). Sun–Zhao already established the qualitative almost-all equivalence with Conjecture 2. No claim is made here about the truth of either conjecture, or a quantitative convergence rate uniform over the low profiles.

## 4. General limiting-residue sequences

Let A⊂positive integers be infinite and assume that the uniform empirical probability measures on A∩[1,X] converge in every fixed residue quotient to consistent finite distributions, defining a probability measure ν on Zhat. (For A of powers of two, ν is concentrated at 0 in its 2-adic coordinate and in the odd-prime coordinates is the pushforward of exponent Haar under the compatible power maps.) Let n be uniform in (X,2X], and consider only the representations using a∈A with a≤X, normalized by A(X)=|A∩[1,X]|. Then the same argument gives a limiting law in W_1

    |{a∈A:a≤X, n−a squarefree}|/A(X)
        →_law  ∫_Zhat 1_{C−a∈S} dν(a),

where C is uniform Haar on Zhat. Fixed residue truncations now converge by the assumed convergence of ν_X over the finitely many residues modulo M_Y; tail estimate (4) holds because summation over a cancels A(X). Conditional tail expectation (5) and zero-atom characterization remain valid with ν in place of exponent Haar. Here a finite obstruction to positive ν-measure means the ν-measure of local admissible a vanishes, which need not exclude every actual a∈A (the law zero atom need not equal nonrepresentation density in (1)). The full representation count involving a∈(X,n) is also covered if A(2X)−A(X)=o(A(X)), since its maximal normalized extra count tends to zero. A fixed congruence restriction on n is handled by conditioning C and choosing Y to include its prime divisors.

No limit law for any one fixed shift follows from these averaged statements. The original fixed-translate squarefree question for factorials or powers of two is distinct and remains open.
