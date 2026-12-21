# Uniform squarefree-tuple asymptotics at the square-root growth scale

**Scope.** This is an all-class quantitative refinement of the repository's [6 December sharp property-Q growth-scale proof](../source/squarefree-threshold.tex), which already establishes both directions of the exponential square-root threshold. The small-prime CRT idea goes back to [van Doorn–Tao, §4.2](https://arxiv.org/html/2512.01087v2), and uniform squarefree-tuple counting has classical antecedents, including [Tsang (1985)](https://doi.org/10.1112/S0025579300011049). We give a self-contained asymptotic in a concrete growing-cardinality range, including the actual shifted-factorial property-Q witness count. None of this proves that a fixed positive shift of the factorial sequence is squarefree infinitely often (the separate property-P question). AI-generated proof, independently checked by other AI reasoning passes; not a human-refereed result.

## 1. A uniform all-class asymptotic

Throughout, logs are natural. A finite set B of positive integers is admissible if its residue set modulo each prime square is not the entire residue ring. Put

    d_p(B) = |B mod p²|,
    D(B) = product over primes p of (1 − d_p(B)/p²).

The product is positive for finite admissible B.

**Theorem.** Let X tend to infinity, L=log X, and let B be any admissible subset of [1,X] of size K≤L²/256. Uniformly in B,

    #{1≤t≤X : t+b is squarefree for all b∈B} = (1+o(1)) X D(B).

More generally, if A is admissible, and K=|A∩[1,X]|≤L²/256 (possibly along just an unbounded sequence of X), put B_t=A∩[1,t). Then

    #{1≤t≤X : t+a is squarefree for every a∈B_t}
        = (1+o(1)) sum_{1≤t≤X} D(B_t).

All o(1) terms are uniform over the sets at the specified X. In particular, the singular series gives the count of witnesses, not just an existence statement. The explicit sufficient growth constant log a_j≥16√j infinitely often follows; the earlier proof already established the growth order with an unspecified absolute constant.

### Proof

We can take X integral, without loss. Empty B has D=1. First a uniform lower bound for the singular series is

    log D(B) ≥ −(2+o(1))√K     as K→∞.

Indeed, for any fixed ε>0 and p≤(1+ε)√K, admissibility bounds the local factor below by p^(-2). The logarithmic cost is at most 2 θ((1+ε)√K)=(2+2ε+o(1))√K by the prime number theorem. For larger p, d_p/p²≤(1+ε)^(-2)<1, so −log(1−d_p/p²)≤C_ε K/p². The prime-number-theorem tail sum over p>u is (1+o(1))/(u log u), making this second cost O_ε(√K/log K). Let ε decrease after the limit. For bounded K, the same splitting gives a positive lower bound depending only on K. Consequently at every cardinality K≤L²/256 and for all sufficiently large X, uniformly in B,

    D(B) ≥ X^(-0.126).                                             (1)

Set y=0.18 L, M=product_{p≤y} p², P=L^(21/10) and Z=X^0.14. For large X, y<P<Z. Write D_y for the local product up to y, and d_p=d_p(B). The residue classes avoiding all small primes consist of exactly M D_y classes modulo M. By PNT,

    log M=(0.36+o(1))L,
    μ=sum_{y<p≤P} d_p/p² ≤ K sum_{p>y} p^(-2)
      ≤ μ0=0.022 L/log L

eventually (the leading upper coefficient is 1/(256·0.18)<0.022). For every medium prime y<p≤P, α_p=d_p/p²≤1/(256·0.18²)<1/8. Hence the medium-prime product D_mid=product_{y<p≤P}(1−α_p) satisfies D_mid≥exp(−8μ0/7).

Let R be the smallest even integer at least 4μ0+log L. Thus R=(0.088+o(1)) L/log L. For a consecutive integer interval I of length H, and a subset J of medium primes, the count of t∈I passing all small-prime restrictions and failing every medium-prime restriction in J equals

    H D_y product_{p∈J} α_p + O(M D_y product_{p∈J} d_p).

This is exact CRT counting with at most one endpoint error per residue class. The same statement with an additional requirement t in one of the d_q bad classes at a prime q>P multiplies the main term by α_q and the error bound by d_q, independently. For example, an empty J causes no difficulty.

Bonferroni truncations at even degree R and odd degree R−1 bracket the count of t passing all the medium primes. In the independent model the two corresponding products differ by the R-th elementary symmetric function of the α_p, at most

    μ0^R/R! ≤ (e/4)^R = o(exp(−8 μ0/7)) = o(D_mid),

since 4 log(4/e)>8/7. Summing the absolute CRT errors through these degrees costs at most

    E=M(1+KP)^(R+1) ≤ X^(0.7208+o(1)),

because (R+1)log(1+KP)≤(0.088·4.1+o(1))L. Thus, uniformly for every interval I,

    S_med(I,B) = (1+o(1)) H D_y D_mid + O(E).                    (2)

The multiplicative error is uniform and the additive error remains meaningful even for a very short I.

For P<q≤Z, the even Bonferroni upper bound with the additional bad-q requirement gives

    #{t∈I passing small and medium restrictions, failing q}
      ≤ (1+o(1)) H D_y D_mid α_q + O(K E).

Summing over all such q removes o(H D_y D_mid)+O(K Z E), since sum_{q>P} α_q≤K sum_{n>P} n^(-2)=O(K/P)=o(1). This argument conditions on the preceding sieve, which is important because D_y D_mid can be small. Also D(B)=(1+o(1)) D_y D_mid, since the same bound controls its remaining Euler product.

The remaining p>Z cannot exceed √(2X) when t,b∈[1,X]. Counting directly for each b gives an error across [1,X] of at most

    K sum_{Z<p≤√(2X)} (X/p²+1)
      = O(K(X/Z+√X)) = X^(0.86+o(1)).

For the fixed B, (1) makes X D(B)≥X^0.874, whereas E K Z≤X^(0.8608+o(1)). Equations (1)–(2) and the two tail estimates yield the first assertion.

For varying prefixes, partition [1,X] into at most K+1 consecutive integer intervals on each of which B_t is constant (a new element a enters at t=a+1). Apply the same estimates to that fixed prefix and sum. The extra factor K+1 on the CRT errors is X^o(1). The large-prime error may be bounded globally using the entire A∩[1,X], independently of the partition. The main sum is at least X^0.874 by (1); all additive errors are o of this sum, proving the second assertion.

If log a_j≥16√j for infinitely many j, take X=a_j on those indices. The entire prefix A∩[1,X] has at most L²/256 elements, and the first assertion already yields a positive proportion in the singular-series scale. In fact the same proof on [X/2,X] gives ≈(X/2)D(A∩[1,X]) witnesses; the counts tend to infinity and the witnesses are unbounded. This is an explicit-constant version of the earlier sufficient growth theorem, not a new growth-order threshold.

### Short-interval extension for general admissible sets

For each fixed 0<ε<2/3 there exists δ_ε>0 such that the same all-class asymptotic holds on any consecutive integer interval I⊂[X,2X] of length H≥X^(1/3+ε), for any admissible B⊂[1,2X] with K≤δ_ε(log X)²:

    #{t∈I : t+b squarefree for every b∈B} ∼ H D(B).

The variable-prefix version on I holds under the same bound for K=|A∩[1,2X]|, with main term sum_{t∈I}D(B_t). In particular it holds for K=o((log X)²).

Here are the parameter adjustments to the proof. Take y=ε L/40, μ0=100δ_ε L/(ε log L), R the least even integer ≥4μ0+log L, P=L³, and now Z=X^(1/3). For δ_ε sufficiently small, max α_p≤1/8, the prime-tail bound gives μ≤μ0, and the same Bonferroni bracket has relative error o(1). The CRT error E has exponent at most ε/20 + 2000δ_ε/ε + o(1), which is <ε/4 on decreasing δ_ε. Summation over P<q≤Z increases that error by at most KZ; relative to H D(B)≥X^(1/3+3ε/4) eventually, it is negligible. The latter inequality follows from the singular-series lower bound by taking 3√δ_ε<ε/4. The conditional loss in the main term is still O(K/P)=o(1).

For q>Z use the square-divisor inversion: if q² divides t+b for t∈I and b≤2X, then t+b=d q², d≤4X/Z²; the admissible q interval at fixed d has length O(H/√(dX)). Summing (length+1) over d bounds the number of such pairs by O(H/Z+X/Z²), which is also valid if q is restricted to primes. Multiplying by K gives o(H D(B)), because X/Z²=X^(1/3), H≥X^(1/3+ε), and D(B)≥X^(-ε/4). This also bounds the loss globally with variable prefixes. Partitioning I into at most K+1 constant-prefix intervals costs only X^o(1) in the CRT errors, and the main sum has the same lower bound. This proves both short-interval assertions. 

## 2. Actual factorial menus and a simpler Euler product

Fix a nonempty finite integer shift menu C of size m. Let A be the set of positive integers of the form n!+c, n≥1 and c∈C. Define

    ν_p=|A mod p²|,   D_*(Y)=product_{p≤Y}(1−ν_p/p²).

Since p² divides n! as soon as n≥2p, all residues are represented by the rows n<2p together with the fixed shifts c, whose positive representatives can be taken at an index max(2p,O_C(1)). Hence ν_p≤2mp+O_C(1). If A is not admissible, finitely many members cover all residues modulo one prime square, and only finitely many Q witnesses exist. Assume admissibility below. Mertens' theorem yields D_*(Y)≫_C (log Y)^(-2m): after finitely many primes, log(1−ν_p/p²)≥−2m/p−O_C(p^(-2)).

**Corollary.** The actual factorial Q count satisfies

    #{1≤t≤X : t+a is squarefree for every a∈A, a<t}
      ∼ X D_*((log X)/10).                                      (3)

Thus the natural density exists and equals the possibly-zero infinite product of the local factors. It is positive precisely when sum_p ν_p/p² converges; even if it is zero, the count is ≫_C X/(loglog X)^(2m).

Proof: for t≥X/(loglog X)^B with B>2m, the entire residue set of A modulo p² appears among a<t whenever p≤z=(1+o(1))log X/(2 loglog X), by Stirling's formula and the stabilization just proved (choose a slightly smaller z if necessary). Also |A∩[1,X]|=O_C(log X/loglog X) and D(B_t) lies between D_*(y)(1−o(1)) and D_*(z), for y=(log X)/10: the lower bound follows by including all A residues for p≤y and bounding the tail of D(B_t) by O(|B_t| sum_{p>y}p^(-2))=o(1). The upper bound follows by saturation up to z. Mertens' theorem gives D_*(z)/D_*(y)=1+o(1), since log z/log y→1 and ν_p=O_C(p). The discarded t below the threshold contribute at most X/(loglog X)^B=o(X D_*(y)). The prefix theorem proves (3).

For the actual menus {-1}, {+1}, and {-1,+1}, admissibility holds: for p=2 the pooled positive residues are among 1,2,3; for p=3 direct checking of n=1,...,6 leaves residue 6 missing; for p≥5 at most 4p residues occur, fewer than p². Thus (3) applies to these examples.

### Uniform local factorial witness counts

For every fixed ε>0, uniformly for consecutive integer intervals I⊂[X,2X] with H=|I|≥X^(1/3+ε),

    #{t∈I : t+a is squarefree for every a∈A, a<t}
      ∼ H D_*((log X)/10).                                      (4)

For a lower bound, impose all small-prime full-A residue restrictions up to y=θ log X, with fixed θ>0 so small that 2θ<ε/2. The number passing is H D_*(y)+O(M D_*(y)), with M=product_{p≤y}p²=X^(2θ+o(1)). There are K=O_C(log X/loglog X) members a≤2X; for y<p≤P=X^(1/3), CRT and a union bound remove at most

    O(D_*(y) K (H/(y log y)+M P)) = o(H D_*(y)).

Indeed the first relative saving is K/(y log y)=o(1), and the additive relative error tends to zero by the choice of θ. For p>P, write t+a=d p², with d≤4X/P². For each fixed d, since X≤t+a≤4X, the interval of possible positive p has length O(H/√(d X)). Counting all integers in it, not just primes, and summing over d gives O(H/P+X/P²) for each a. Multiplication by K costs o(H D_*(y)). Therefore all the required squares are excluded for at least (1−o(1))H D_*(y) points.

For the upper bound every t∈I contains the A-prefix with a<X; the full residues for p≤z=(1+o(1))log X/(2 loglog X) are represented there. Its CRT modulus is exp(O(z))=X^o(1), so the upper bound is (1+o(1))H D_*(z). Mertens as above compares both D_*(z) and D_*(y) to D_*((log X)/10). This proves (4), and gives a Q-witness gap bound O_ε(X^(1/3+ε)) at height X.

A further fixed-cutoff variant is

    #{1≤t≤X : t+a squarefree for all a∈A with a≤X^γ}
      ∼ X D_*((log X)/10)       (0<γ<3 fixed).

For the proof put β=max(1,γ)/3<1 and take Z=X^β. Use y=θ log X with 2θ<1−β, M=X^(2θ+o(1)), K=O_C,γ(log X/loglog X), and medium primes y<p≤Z by small-residue CRT (lost main fraction O(K/(y log y)), error O(D_*(y) K M Z)). For a>X, the numbers t+a lie between a and a+X≤2a. Inverting t+a=d p² as in (4), p>Z costs O(X/Z+a/Z²) pairs for this a. For a≤X, direct counting costs O(X/Z+√X) pairs. Summation over all K gives o(X D_*(y)), as a≤X^γ, γ−2β≤β<1, and √X=o(X/polylog X). For the upper bound use residue saturation at z=(γ+o(1))log X/(2loglog X), and compare the products by Mertens. For kth-power-free integers (fixed k≥3), replacing p² by p^k and stabilization 2p by kp in the direct CRT proof at least gives the corresponding asymptotic for 0<γ<k: use a small constant multiple of log X for y and count very large p up to (X+X^γ)^(1/k)=o(X) by a polynomial margin. In that case the infinite product converges positively whenever the menu is k-admissible, since ν_{p,k}=O_C,k(p).

Again, these quantify varying translating integers testing finite prefixes, not the existence of a single fixed translating integer that succeeds on infinitely many factorials.
