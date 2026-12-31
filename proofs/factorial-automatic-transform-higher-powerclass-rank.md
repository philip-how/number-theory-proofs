# Automatic transform family: higher powerclass rank, uniformly growing primes

AI-assisted research note checked by a separate AI reviewer. Companion to the [squareclass rank of the actual transform family](factorial-automatic-power-transform-polynomial-squareclass-rank.md). Under its assumptions, let a=d², b=A, F=n!/|c|, and take all integer transforms
    M_m=(a^m F+epsilon_m b^m)/(p² b^m), epsilon_m=(-1)^m s,
for 1<=m<=M. Choose M=floor(n^kappa) where any fixed 0<kappa<delta is admissible for the smooth-factorial valuation margin, and M²=o(n). Let ell>=2 be a prime, fixed or varying with n, satisfying
    ell M²=o(n).
Then the classes of these M integers in Q_{>0}^×/Q_{>0}^{×ell} span dimension at least M−2 over F_ell, uniformly in actual p<=n^C and ell in any range with the stated little-o bound. For instance for any fixed lambda>=0 and positive kappa<delta with lambda+2kappa<1, it holds simultaneously for every prime ell<=n^lambda (and for each fixed ell when lambda=0). The stronger full-rank selected-parity square theorem is unchanged.

Proof. Take a relation vector e_m∈{0,...,ell−1}, not identically zero, and restrict initially to the two linear conditions over F_ell
    t=sum_m e_m≡0 mod ell,   U=sum_m m e_m≡0 mod ell.
In ordinary integers t>0 and t<=ell M, U<=Mt. If the product ∏M_m^(e_m) is an ell-th power, then so is the positive integer
    P(F)=product_m (a^m F+epsilon_m b^m)^(e_m),
because the denominator p^(2t)b^U is an integer ell-th power. The polynomial P(T) has degree t, leading coefficient a^U, and distinct roots −epsilon_m(b/a)^m for all participating m: magnitudes differ since a≠b. Their multiplicities e_m lie in 1,...,ell−1, so P is not an ell-th power in Q[T].

As ell|t,U write k=t/ell<=M and leading ell-th root B=a^(U/ell), a positive integer. For u_m=epsilon_m(b/a)^m and W=max(1,max |u_m|)<=p^(2M), use the analytic branch
    G(z)=product_m (1+u_m z)^(e_m/ell)=sum_{j>=0} c_j z^j, G(0)=1.
On |z|=1/(2W), |G(z)|<=(3/2)^k and hence |c_j|<=(3/2)^k(2W)^j. A common denominator for c_j divides ell^j j! a^(Mj). Indeed the coefficient terms from multivariate binomial expansion have denominator dividing ell^(sum j_m) product j_m! times a^(sum m j_m), and product j_m! divides (sum j_m)!. All are divisors of the stated common denominator. This proof is uniform in the exponent ell, requires no cancellation at small primes, and even works when e_m=0.

The rational truncated root polynomial
    R(T)=B sum_{j=0}^k c_j T^(k−j)
has common denominator L=ell^k k! a^(Mk). Since U/ell<=M k and ell=O(n), log L and all coefficient-height bounds of L R are O_C(M² logn). The uniform positive real root satisfies
    |P(F)^(1/ell)−R(F)| <= 2B (3/2)^k (2W)^(k+1)/F
                         = F^(−1+o(1)) < 1/L
for large n. Thus an integral ell-th root would force P(F)=R(F)^ell exactly.

But Q(T)=L^ell [P(T)−R(T)^ell] is a nonzero integer polynomial by the simple distinct root multiplicities above. Its coefficient log-height is O_C(ell M² log n + ell M log(M+1))=o(log F): P's coefficient sum is <=a^U(1+W)^t, multiply by L^ell; R's cleared coefficient sum is <=(k+1) times its max coefficient, raise to ell. Thus Cauchy's root bound implies every root of Q has magnitude F^o(1), contradicting this equality at F. No nonzero relation lies in the codimension-at-most-two subspace where t=U=0 over F_ell.

The linear relation space therefore has dimension at most two, proving rank at least M−2. Nothing about a generic distribution of square or other power factors has been assumed. The result is a forced Kummer inventory at the actual owner, not its exclusion.
