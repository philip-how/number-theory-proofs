# Uniform actual power-free cofactor multiplicity for arbitrary positive-root multi-exponential sequences

2 January 2027. Elementary short-window determinant method removes all base-ratio restrictions and permits any fixed number of distinct positive integer bases. Only exact algebraic power subsequences are excluded. This supplies the missing actual multiplicity estimate for the smooth-predecessor (quadratic, cubic, ordinary) large sieves beyond binary recurrences.

## 1. Statement and structural exception

Fix s>=2, fixed distinct positive integers b_1>...>b_s>=1 and nonzero integer coefficients a_i with a_1>0. Set u_n=sum_i a_i b_i^n, eventually positive. Fix m>=2. For each residue r mod m, call the residue structural if there is a rational exponential sum H(k)=sum_j h_j R_j^k with positive rational bases R_j and rational coefficients h_j, and a positive rational scalar C, such that
    u_(mk+r)=C H(k)^m
identically as exponential sums. Otherwise call it nonstructural. Here identical means equality for all nonnegative integer k, equivalently equality of coefficients after grouping equal positive rational bases.

**Uniform determinant lemma.** For every nonstructural residue and every positive integer A, the number of n in [X,2X] in that residue with u_n=A z^m for positive integer z is O(1), uniformly in A and X (constants depend only on the fixed recurrence and m). In particular the same holds for the true m-power-free cofactor A, and no S-unit or subspace theorem is needed.

If the residue is structural, write C=T v^m with T the unique positive m-power-free integer rational class representative and v positive rational. Then u_(mk+r)=T (vH(k))^m for every k. On all sufficiently large k, vH(k) is nonzero rational, and its valuations are nonnegative because u_(mk+r) is integral and v_p(T)<m. Thus |vH(k)| is integral and the m-power-free kernel is identically T throughout the residue. Therefore a lower bound tending to infinity cannot hold there, and excluding this exact structural exception is necessary. There is no need to determine in advance if H has negative coefficients.

## 2. Uniform small-absolute-error expansion

Fix r. Write n=mk+r. Put A_i=a_i b_i^r, theta_i=(b_i/b_1)^m for i>=2, so 0<theta_i<1. For any actual z=(u_n/A)^(1/m), positive for all large k,
    z=(A_1/A)^(1/m) b_1^k (1+sum_(i>=2)(A_i/A_1) theta_i^k)^(1/m).
Choose a fixed integer L large enough that kappa=b_1 theta_2^(L+1)<1. The Taylor expansion through degree L about 1, with uniform remainder for sufficiently large k, gives
    z=sum_(j=1)^J c_j(A) R_j^k + O(kappa^k).
The finite set of distinct positive rational bases R_j consists of b_1 prod_(i>=2) theta_i^(e_i), with nonnegative e_i and sum e_i<=L, grouped if equal; coefficients are (A_1/A)^(1/m) times fixed rational numbers, and some may be zero. The constant in the remainder is uniform for all integer A>=1 because A^(-1/m)<=1. This is an absolute exponentially decaying error, not merely relative; the bases may be either above or below one. We may retain zero-coefficient bases. J,L and the denominators of the R_j are fixed.

## 3. Local determinant

Take a window k in [K,K+H] with H<=delta K, where delta>0 sufficiently small and fixed. At any J+1 distinct actual solutions write k_i=K+h_i, 0<=h_i<=H. Form the (J+1)x(J+1) matrix with rows
    (R_1^h_i,...,R_J^h_i,z_i).
Its determinant D is rational, with denominator dividing product_j den(R_j)^floor(H). On the other hand subtract from its final column the real linear combination of the first J columns with coefficients c_j(A) R_j^K. The last column now has entries O(kappa^K). Every other column is bounded by max(1,R_j)^H. Expanding the determinant in permutations gives
    |D| <= C kappa^K exp(C' H).
If D is nonzero, its absolute value is at least exp(-C'' H), where C''=sum_j log den(R_j). Choose delta so (C'+C'')delta< -log(kappa)/2. Then for all large K the upper and lower bounds conflict. Thus every such minor is zero. Constants are uniform in A, including A depending on X.

For any J distinct solution offsets the JxJ matrix of rational powers (R_j^h_i) is invertible. Indeed generalized Vandermonde matrices with ordered distinct positive bases and distinct real exponents are nonsingular: a nonzero linear combination of J exponential functions exp(h log R_j) has at most J-1 distinct real zeros, by induction using Rolle after division by the exponential of the smallest rate. Consequently if there are at least J solutions, solve for unique rational numbers l_j from their integer z-values; vanishing of every augmented determinant gives
    z_i=sum_j l_j R_j^h_i
at every solution in the window, including the original J. If fewer than J solutions, the desired O(1) count already follows.

## 4. Finite exponential identity

Consider the exponential polynomial in a real variable h
    V(h)=sum_i A_i b_i^(mK) (b_i^m)^h - A (sum_j l_j R_j^h)^m.
Its grouped positive rational bases belong to a fixed set (the b_i^m and products of m members of the finite R-list); there are at most B0=s+binom(J+m-1,m) terms, depending only on the recurrence and m. It vanishes at every actual solution h_i. The same exponential Chebyshev argument gives at most B0-1 distinct real zeros unless V is identically zero. If identically zero, set H_0(k)=sum_j l_j R_j^(-K) R_j^k. Its coefficients and bases are rational, and it witnesses the structural exception with C=A. This is impossible in a nonstructural residue. Hence there are at most max(J-1,B0-1) solutions in each short window. The interval n in [X,2X] within each residue can be partitioned into O_delta(1) such windows for large X, proving the uniform determinant lemma.

This argument relies crucially on integral roots z, not an inequality approximation alone. Local normalization of the rational-base columns removes enormous n-dependent denominators. No height or field-discriminant dependence on A arises.

## 5. Effective structural test

Let p_1,...,p_d be the rational prime factors of all b_i. The positive rational bases R_j above are generated by these primes. For residue r form the Laurent polynomial
    F_r(Y)=sum_i A_i prod_(ell=1)^d Y_ell^(m v_(p_ell)(b_i)).
Distinct Laurent monomials evaluate at Y_ell=p_ell^k to distinct positive rational bases. Hence an identity F_r=C G^m with G in Q[Y_1^+-1,...,Y_d^+-1] gives exactly a structural witness. Conversely any structural exponential sum with additional prime generators can be regarded as Laurent polynomial in the combined prime set; if G^m belongs to the Laurent polynomial ring in the original variables, then G also does, up to at most a monomial in the extra variables. More directly, viewing G as a Laurent polynomial in any extra variable over the integral domain of the others, its lowest and highest degrees multiply by m on raising to the mth power, so if G^m has degree range {0}, G itself has degree range {0}. Thus no extra variable is present. By unique factorization in the Laurent polynomial ring over Q, the structural condition is equivalent to all nonunit irreducible factor multiplicities divisible by m and the unit's exponent vector divisible by m. The rational scalar need not be an mth power. This makes the exception effectively checkable, without assuming multiplicative independence of the original b_i.

## 6. Application to actual kernel sieves

For fixed m, use the smooth-predecessor prime palette in (Q,2Q], q=1 mod m, Q=(log X)^alpha with 1<alpha<1/beta0, beta0=15/(32 sqrt(e)), q-1 Q^beta-smooth, beta>beta0 and alpha beta<1. The fixed-modulus theorem of Jha, Nath and Tron (Theorem 5.1, https://www.impan.pl/shop/en/publication/transaction/download/product/116623#page=12) supplies t>>Q/(log Q)^C such primes; discard primes dividing m prod_i a_i b_i. For m=2 use Lichtman directly, arXiv:2211.09641 Theorem 1.1. The common exponent modulus M=X^o(1) freezes all row residues and is divisible by m (since all q=1 mod m); each exponent class belongs to one residue r.

Call n bad-zero if more than (1-1/(2s))t primes divide u_n. Any s such exponents n_1<...<n_s share at least t/2 palette primes. For each shared q, the vector (a_i b_i^n_1)_i is nonzero mod q and lies in the kernel of the matrix (b_i^(n_j-n_1))_(j,i), so q divides its integer determinant. That determinant is nonzero by the same positive exponential Vandermonde argument. If the exponents lie in a window of length H, its absolute value is bounded by s! b_1^(sH). The product of the shared primes exceeds Q^(t/2), a contradiction if H<c t log Q for sufficiently small fixed c. Therefore any such short interval has at most s-1 bad-zero exponents, and the total number in [X,2X] is O(X/(t log Q)+1)=o(X/log X), including on prime exponents. Every other class retains at least t/(2s) nonzero q. Replacing a fixed retained fraction by t/(2s) does not change any exponent in the existing character sieve counting.

On each good class count distinct candidate actual m-free kernels up to B=(2X)^gamma using:
- m=2: Heath-Brown's quadratic large sieve, conductor bound D=B, squarefree candidate support split by parity. This gives O(X^(gamma/alpha+epsilon)) candidates per good class for any fixed small epsilon>0, as in the checked binary proof.
- m=3: Baier-Young's cubic large sieve, candidate split T=A_1 A_2^2, fixed A_2 and conductor cutoff (B/A_2^2)^(3/5). The convergent A_2 sum gives O(X^(gamma(2/5+3/(5alpha))+epsilon)) candidates, as in the cubic proof.
- Any fixed m>=2: the ordinary Dirichlet character large-sieve argument using products up to sqrt(B), one character per palette prime of exact order m; each good class has O(X^(gamma(1+1/alpha)/2+epsilon)) candidates up to B. This is the arithmetic sieve bound, and no squarefree input is required.

Using the uniform determinant multiplicity instead of the binary S-unit lemma, and summing M=X^o(1) classes, gives power-saving count for small kernels in good nonstructural classes, for respective gamma thresholds 1/beta0=3.517..., 5/(2+3beta0)=1.7525..., and 2/(1+beta0)=1.557... (epsilon chosen sufficiently small). Adding bad-zero classes gives density-one lower bound on every nonstructural residue, or on all exponents if all residues are nonstructural. Prime relative density holds in every residue admitting a positive relative density of primes, and global prime relative density when their residue classes are all nonstructural. For actual prime-root equations u_n=A p^m with A polynomial in n, p is exponential, so every zero q divides A. There are only O(log X/log Q)=o(t) such primes and the class is good. The genuine kernel is <=A, yielding full O(X^(1-kappa)) exceptional count on nonstructural residues, without bad-zero exceptions.

The quadratic, cubic and ordinary LS steps are previously checked named analytic inputs; the new content is the elementary uniform multiplicity and zero-rich determinant argument for any fixed number of distinct positive integer roots. This does not prove full squarefreeness of even binary rows, and it makes no priority claim.