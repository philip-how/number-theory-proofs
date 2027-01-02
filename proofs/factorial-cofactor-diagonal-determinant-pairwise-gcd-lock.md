# Shifted factorial actual cofactor diagonal determinant via pairwise gcd lock

Fix a nonzero signed integer c. Let n in (R,2R], N_n=n!+c>0, and an actual factorization N_n=P_n C_n with P_n=p² (p prime), or P_n=A^e for integer A>=2 and e>=2. Fix finite menus of nonzero signed cofactor-neighbor offsets a and root-neighbor offsets d. In arbitrary-depth variant allow only d=+1,-1 and split parity of e. In square variant arbitrary fixed d allowed. For each retained prime assign it to at most one actual nonzero neighbor C_n-a or A-d, count a retained prime-power divisor of that neighbor (max exponent assignment permits overlapping candidate supports). Let U be the squarefree radical of the retained divisors, U<=R^gamma. At primes q<=n assigned to root neighbors count only q-unit d, and cap retained valuation at v_q(n!). Other retained valuations are unrestricted. M is total retained log mass after these caps.

**Theorem.** For fixed 0<beta<1 and eta>0, suppose log C_n in [Z,2Z] where Z=R^beta, and M>=(1+eta)log C_n. If beta>1/2 then the number of physical rows with one or more such witnesses is at most R^{gamma+3-3beta+o(1)}. Thus this actual shifted-factorial sector has power-saving density zero when beta>(2+gamma)/3. No native rank, primality of A, fixed depth, cofactor own-support or prior graph census is necessary (the root-neighbor menu restriction for arbitrary e remains). This is not a theorem that an arbitrary actual high square owner has sufficient retained mass.

## 1. Pairwise shared mass

For distinct n<m in a short bin of width H<=R let K=m!/n!=prod_{n<j<=m} j. The exact integer identity

    N_m-K N_n=c(1-K)

gives gcd(N_m,N_n)|c(K-1). Since K>1,

    log gcd(N_m,N_n) <= log|c| + (m-n)log(2R)
                      <= O_c(H log R).                    (1)

This includes all prime powers, all primes, and arbitrary fixed c. Hence gcd(C_n,C_m) has the same bound. For any positive integers C_1,...,C_k, prime valuation comparison gives

    log lcm(C_1,...,C_k) >= sum log C_i - sum_{i<j}log gcd(C_i,C_j).

Indeed for any fixed q write exponents descending a_1>=...>=a_k>=0: sum minus max is a_2+...+a_k and pairwise min sum is a_2+2a_3+...+(k-1)a_k. Consequently k distinct actual cofactors in one H-bin each with log C>=Z have lcm log mass at least k Z-O_c(k² H log R).

Choose H=floor(delta_0 Z²/(R (log R)²)), where fixed delta_0>0 is small enough depending only on c and the uniform relation-height constant below. For beta>1/2, H tends to infinity and H=R^{2beta-1+o(1)}. The choice also satisfies H log R=o(Z).

## 2. Exact three-coordinate relation

Partition n into bins of width H, log C into finitely many boxes of length <=delta Z for small fixed delta, and retain support U and assignment. Trim retained masses to between (1+eta)log C and that number +log U by deleting prime factors; then round downward on mesh delta Z/(1+omega(U)). The grid/assignment entropy is O_{eta,menu}(1)^omega(U)=R^{o(1)}. There are R^{gamma+o(1)} such groups per exponent bin.

Let n_0 be the smallest integer in a fixed exponent bin. For the actual vector (1,PC,C)=(1,n!+c,C), the archimedean log sum is log(n!)+log C+O_c(1). At every q<=n_0 use the local basis (1,n!,C), gaining v_q(n_0!). If that prime is assigned to cofactor neighbor C-a use (1,n!,C-a) to gain its retained valuation simultaneously. If assigned to root neighbor A-d with q-unit d, use (1,n!,C-c/d^e). This basis has q-integral coefficients and unit determinant. The exact identity

    d^e(C-c/d^e)=n!-(P-d^e)C

implies its last coordinate has valuation >=min(v_q(n!),v_q(A-d)). Thus the available gain includes the capped retained valuation as specified. At q>n_0 no base valuation is counted, and an assigned root neighbor uses (1,C,PC-d^e C), or an assigned cofactor neighbor uses (1,PC,C-a), all integral determinant-unit bases. For q between n_0 and n our cap can only decrease the guaranteed gain relative to this root-neighbor basis, so no loss is introduced. The base sum across q<=n_0 is exactly log(n_0!). All coefficients are fixed within a parity class (in square case e=2). If q is not assigned a retained neighbor, only the base gain if present matters.

Use common maxima of arch logs and minima of guaranteed local valuations in each grouped bin. Since log(n!)-log(n_0!)=O(H log R)=o(Z), and rounding and log C box losses total O(delta Z), the arch sum minus local gains is <=-eta Z+O(delta Z)+o(Z). Choose delta sufficiently small. Any determinant of three actual vectors in this group must vanish: if nonzero integer, expand at infinity (factor at most 3!) and factor out common local prime-power divisibilities after determinant-unit row changes, yielding an absolute value smaller than its guaranteed integer divisor, impossible.

Every group thus has rank<=2. Rank one fixes n (first coordinate 1). In rank two choose the actual cross-product relation from two distinct physical vectors. Its integer coefficients have log absolute height <=K_1 R log R for a fixed constant K_1, since all vector coordinates are <=exp(O(R logR)). Writing relation as u n!+v C+w=0 gives exact divisor lock

    C(uP+v)=c u-w=:D.

D has log absolute height <=K_2 R log R if nonzero, with fixed K_2.

## 3. Actual row capacity and total count

If D=0 then u!=0 in a nonempty group, else v=w=0. Thus P is fixed. But log P=log(n!+c)-log C asymptotic to n log n, and two distinct rows sharing this P would contradict (1), since H log R=o(R log R). Hence there is at most one n.

If D!=0 then every C divides |D|. Suppose the group contains k_0=ceil(4 K_2 R log R/Z) distinct physical rows (enlarge K_2>=1 if necessary). Their lcm divides D. By §1 its logarithm is at least k_0 Z-O_c(k_0² H log R). The chosen H with sufficiently small delta_0 makes the second term <= k_0 Z/2: indeed k_0 H log R/Z is bounded by O(K_2 delta_0). Thus log |D| >= k_0 Z/2 >=2 K_2 R log R, contradiction. Every group has O(R log R/Z) rows. The number of exponent bins is O(R/H)=R^{2-2beta+o(1)}. Multiplying by R^{gamma+o(1)} support/grid/parity groups and R^{1-beta+o(1)} row capacity proves R^{gamma+3-3beta+o(1)} as claimed.

This is the actual factorial analogue of the shifted-power private period-layer determinant, using pairwise gcd logarithmic height rather than a periodic factorization. In fact the same elementary pairwise bound for b^n+c is O(H), but that family has the stronger exact-layer method.