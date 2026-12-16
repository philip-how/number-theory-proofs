# General norm-field structural theorem for actual squared primes

Let f be a fixed monic irreducible integer polynomial of degree d≥2, α a root, K=Q(α), and L the Minkowski lattice O_K in its embedding real vector space with coordinatewise multiplication (one coordinate per real place and one complex per complex place, viewed over R). Put z=X−α, X a large positive integer. Suppose a prime p outside the fixed discriminant divisors satisfies p²|f(X). Exactly one ideal q above p divides z: modulo p a prime ideal containing z has necessarily α=X, and the distinct root factorization of f at unramified good p then identifies the single degree-one ideal. Hence q² | (z) and Nq=p.

For each ideal class preselect an integral ideal C in its inverse class and s=N(C)², so (s)⊂C². Choose π with (π)=qC, and multiply π by a unit so each |σπ|≍p^(1/d). This is possible by subtracting a logarithmic unit lattice vector to a bounded fundamental parallelepiped on the weighted trace-zero hyperplane, by Dirichlet's unit theorem. The norm relation gives product ∏|σπ|^(weight)=p N(C), and finitely many C give uniform field constants. Define β=sz/π²∈O_K; each |σβ|≍X/p^(2/d). Here all constants are allowed to depend on f. We always have p^(2/d)≪X directly by norm |f(X)|.

For every nonzero v∈O_K, write H=||v|| and W=dist(v,Rπ) in the real Minkowski space with its standard Euclidean norm. There are constants c,a>0 such that
     H≤c p^(1/d) implies H W ≥ a p^(2/d)/X.
Equivalently H² times the sine of the angle from v to π is ≫ p^(2/d)/X. This is a necessary restriction for *actual* primes, not an exclusion of all prime squares.

Proof. Project by P orthogonally off the diagonal line R·1. P(L) is discrete: 1 is primitive in L, can extend to a Z basis, and projected remaining basis is a real basis of the quotient. For λ giving closest point λπ, if W≥δH for small field constant δ the desired inequality follows from H bounded below and p^(2/d)≪X. Otherwise |λ|≍H/p^(1/d). Writing v²=λ²π²+O(HW) coordinatewise gives
    ||P(v²β)|| ≪ H²/p^(2/d) + X H W/p^(2/d),
since P(sz)=−sP(α) is bounded. If this projection is nonzero, discreteness and choosing c small absorb the first term.

If P(v²β)=0, write v²β=R·1 for real R. For each embedding, (σv/σπ)²=R/[s(X−σα)]. Each ratio σv/σπ lies within O(δ|λ|) of the common nonzero real λ, by uniform balancing of π. Hence R/(sX) is positive and comparable to λ² (it is real and close to λ²); the ratios choose the same analytic branch near λ:
    σv/σπ = t (1−σα/X)^(−1/2)
with real t of λ's sign and |t|≍|λ|. Thus W≤||v−tπ||≪H/X. The lattice exterior square gives v∧π in a discrete lattice, while
    ||v∧π|| = ||π|| W ≪ H p^(1/d)/X ≪ H/p^(1/d).
For smaller c this forces v∧π=0 and v=λπ, contrary to P(v²β)=P(λ² s z)≠0. This proves the theorem.

Application to actual 2^n+3: fix any e≥2, restrict n=e m and use f(U)=U^e+3 (Eisenstein at 3), X=2^m. Every p≥5 outside finite discriminant exceptions has a balanced qC-generator π. For a fixed direction v, p² witnesses with angle sine ≪ p^(−γ) must satisfy p ≪ 2^[n/(2+eγ)], any γ>0. For sine ≪ p^(−1/e+θ), this becomes p ≪ 2^[n/(3−eθ)] when θ<1/e, extending the quadratic angular exponent. For e>2 this statement limits close simultaneous alignments, not all orientations; no density or singleton exclusion in the generic high-order case follows.
## Composite square part extension

In both notes replace p by any positive integer Q coprime to the fixed discriminant and satisfying Q²|f(X). For each prime ℓ|Q use the same unique degree-one ideal q_ℓ dividing z. Set J=∏ q_ℓ^v_ℓ(Q), norm Q, with J²|(z), and use an inverse-class C for J instead. All proofs carry over verbatim with Q instead of p, including the odd/even quadratic fields (there allow Q coprime to 6). The final inequality also holds for every sub-divisor of the square-root part. Conjugating one prime ideal need not preserve divisibility of z, so signed differences of subset angles do not follow.
