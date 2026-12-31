# Near-full exponential noncancellation of genuine cross-base native coindex portfolios

31 December 2026, Consequence of the [exact cross-base cyclotomic coindex tower](plus3-exact-cross-base-cyclotomic-coindex-towers.md). For a fixed actual ordinary square owner, a signed family of actual prime coindex sums cannot remain simultaneously small in the usual archimedean absolute value, despite their p-adically synchronized limits. The available exponent tends to one as the original owner p grows. This is an asymptotic in a subsequent amplification level j with p,n fixed; it does not assert a uniform j-threshold or exclude arbitrary owners.

Fix actual p>5 ordinary to base 2, n>5 prime with n<p, h=v_p(2^n+3)>=2 finite. Write s=−3, d=ord_p(2), D=ord_p(s), so D|d. Let ω be the Teichmüller lift of s, a primitive Dth root of unity. Assume D>2, automatic p>5 since s²−1=8. Put m=1+phi(D)/2. There exists a finite collection of exactly m distinct positive integer labels L, each either 1 or an auxiliary odd prime not dividing d n p, such that for every sufficiently large j all prime factors of the three actual positive integers
 Phi_{L n p^j}(2), Phi_{L p^j}(2), Phi_{L p^j}(−3)
are native. Define B_j(L) to be the signed sum of actual prime coindices (q−1)/p^j from these three banks, with signs +,+,− and actual factorization multiplicities, exactly as in the first theorem. Then for every fixed epsilon>0,
 max over selected L of |B_j(L)| > p^[(1−1/m−epsilon) j]          (1)
for all sufficiently large j. In particular the correlated cross-base coindex differences cannot all be of bounded magnitude or even grow with exponent distinctly below 1−1/m. Since D>=log_3(p+1), except harmless small p normalization, and phi(D)>>D/loglog(3D), the exponent 1−1/m equals 1−O(logloglog(large p)/log p). Only the exponent, not the eventual threshold, is uniform in this sense.

## 1. Enlarge the label set in the depth-recovery theorem

Take L=1 or an odd prime ell not dividing d n p. Since D|d, the values Phi_L at the Teich lifts of a=2 and s are p-units: for L=1 because both bases differ from 1 modp, and for L=ell because Phi_ell(X)=(X^ell−1)/(X−1) and ell is a unit modulo both orders. Also Phi_{Ln}(2)=Phi_L(2^n)/Phi_L(2) is a p-unit because actual 2^n=s modp. For fixed L all primes dividing the three cyclotomic values at rank L n p^j or L p^j are native for sufficiently large j. The elementary imprimitive fact used in the prior theorem allows only q dividing the index, with order equal to index stripped of its q-power. The q=n exception in the n-bank is impossible since the remaining rank contains p^j>n−1. The q=p exception would force d=Ln or d=L (respectively the marker order D=L), impossible for L=ell because ell∤d; for L=1 it would force s=1 modp in the n-bank or a fixed base=1 in the marker. For q=L=ell the remaining rank contains p^j, impossible for j>v_p(ell−1). The bases' own prime factors do not divide the cyclotomic value, and for the odd base −3 the prime 2 is absent by Phi_N(1) mod2 as N has odd factor p. These are all possibilities.

The logarithmic expansion of the preceding theorem works for every such L, even if derivative D_L(ω)=ω Phi'_L(ω)/Phi_L(ω) is divisible by p. We recall only the uniform statement needed. With Δ=log_p(2^n/s), v_p(Δ)=h>=2, its Taylor calculation shows
 p^(−j) log[Phi_{Ln p^j}(2) Phi_{L p^j}(2) / Phi_{L p^j}(s)]
 = ((p−1)/p) D_L(ω) Δ + O_p(p^(h+j−1)).
There is no need for a unit derivative in this estimate: c_m coefficients of log(Phi_L(ω exp Y)/Phi_L(ω)) satisfy v_p(c_m)>=−v_p(m!), so the m>=2 difference terms have valuation >=h+2j−1 before dividing by p^j, exactly as in the earlier proof. Therefore original exact-depth conclusion for L=1,2,4 might not hold for all additional L at small j, but the congruence holds regardless. When all prime factors are native, log(q)/p^j≡(q−1)/p^j modp^j, since q≡1 modp^j, giving
 B_j(L) ≡ Λ D_L(ω) mod p^j,       Λ=((p−1)/p)Δ ≠0.             (2)
All D_L here are algebraic and p-integral, and Λ independent of L. This is the needed synchronized portfolio.

## 2. Rank of derivative values via elementary character decomposition

Let G=(Z/DZ)^*, K=Q(ω), embedded both into an abstract complex realization by ζ=exp(2πi/D) and into Q_p by the fixed Teich ω. For a in G set f_a=ω^a/(ω^a−1). We show the Q-linear span of these values has dimension exactly m=1+phi(D)/2.

Consider the matrix over C of all Galois embeddings of the f_a. Its entries are F(ab), where F(a)=ζ^a/(ζ^a−1). Up to permutation by group inversion, this is a circulant convolution matrix on finite abelian group G. Its rank is the number of nonzero character transforms ∑_{a∈G}χ(a)F(a), and equals the Q-linear rank of the f_a (the embedding matrix of any Q-basis of K is invertible). Here F(a)+F(−a)=1, so every even nontrivial character has transform zero, while the trivial transform is phi(D)/2 nonzero. For an odd Dirichlet character χ modulo D (possibly imprimitive), use
 F(a)=1/2 − (i/2) cot(π a/D).
The standard partial fraction expansion of the cotangent, summed over the finitely many a, yields
 sum_{a∈G} χ(a) cot(π a/D) = (2D/π) L(1,χ).
Indeed π cot(π a/D)=D times the symmetric sum over integers z≡a modD of 1/z; the oddness χ(-z)=-χ(z) makes positive and negative halves identical, and the periodic nonprincipal character has a convergent Dirichlet series at 1. Changing the endpoints by a bounded number of terms in each residue class has vanishing effect; this justifies the symmetric partial fractions. Classical Dirichlet nonvanishing L(1,χ)≠0 covers primitive and imprimitive odd characters (the latter also by finite Euler factors from their primitive characters). Hence every odd transform is nonzero. Because D>2, exactly half of all characters are odd. This proves the asserted rank with only the standard unconditional Dirichlet L(1) nonvanishing.

Now D_1(ω)=f_1. For an odd prime ell not dividing d n p,
 D_ell(ω)=ell f_{ell mod D}−f_1.
For every a∈G there exists an a' unit modulo d lifting a: the map (Z/dZ)^*→(Z/DZ)^* is surjective by prime-power CRT when D|d. Choose ell≡a' mod d, ell>max(p,n,2), prime by Dirichlet's theorem for the reduced class. Each such f_a lies in the Q-span of D_ell and D_1. Conversely all these D values are linear combinations of f_a. Select m linearly independent labels from this finite collection (include all classes a initially). Constants p,n,d,D and labels are fixed here; no uniform bound on auxiliary prime L is needed.

## 3. Archimedean noncancellation via the p-adic Subspace theorem

Write D_i=D_{L_i}(ω) for the independent selection, and X_j=(B_j(L_1),...,B_j(L_m))∈Z^m, H_j=max(1,max_i |B_j(L_i)|). Formula (2) gives X_{j,i}-ΛD_i divisible by p^j in the p-adic ring. Since Λ≠0 and each D_i≠0, the vectors are nonzero for all large j, and H_j→∞: otherwise a bounded integer vector would recur along a subsequence, whose p-adic limit has coordinates ΛD_i. That would make all D_i rationally proportional (since the limit components would be nonzero integers), contrary to m>=2 and independence.

Apply the classical p-adic Subspace theorem for rational integer vectors and finitely many independent algebraic linear forms at the archimedean and a fixed p-adic place. At infinity use the m coordinate forms. At p use X_1 and the m−1 forms D_1 X_i−D_i X_1 for i=2,...,m. The latter m forms are independent because D_1≠0. Every D_i is p-integral, so by (2) these cross forms are p-adically <=p^−j in modulus, while |X_1|_p<=1. Hence the product of the archimedean absolute forms and p-adic absolute forms is <=H_j^m p^{−(m−1)j}.

If there were infinitely many j violating (1), with 0<epsilon<1−1/m, this product would be <=p^{−m epsilon j}<=H_j^{-δ} for some positive fixed δ (take δ small compared with m epsilon). The usual homogeneous form of the Subspace theorem gives that such rational vectors lie in finitely many proper rational subspaces. If one uses a version only for primitive integer vectors, divide by their integer gcd first: the product of absolute form values is scaled by (g|g|_p)^−m<=1 and the height only decreases, so the inequality persists. Thus infinitely many violations yield a fixed nonzero rational linear relation ∑ b_i X_{j,i}=0 along a subsequence. Taking the p-adic limit in (2), fixed Λ≠0, gives ∑ b_i D_i=0, contradicting independence. This proves (1). For larger epsilon it follows automatically from H_j→∞ (or monotonicity in the exponent).

This is solely a geometric linear-forms use of the standard Subspace theorem. It proves no quantitative threshold in j and does not rely on a conjectured irrationality measure for a p-adic logarithm.

## Scope

These are exact signed coindex sums with actual multiplicities in their true native cyclotomic factors. The theorem prevents simultaneous archimedean cancellations to nearly p^j scale, despite every coordinate furnishing a p-adic approximation to the original cofactor logarithm. It does not bound those sums from above, does not establish that any source repeats, and does not rule out the original square owner.