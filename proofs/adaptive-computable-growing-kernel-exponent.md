# A computable adaptive growing exponent for actual power-free kernels

The arbitrary fixed-exponent theorem implies an unspecified diagonal exponent even without this note. Here the elementary Kummer dual estimate removes the need for an ineffective uniform analytic threshold: we give an explicit finite-test algorithm defining an unbounded exponent j(n). It is not a closed-form lower growth rate and may be computationally impractical. It uses the checked arbitrary smooth-predecessor supply in p≡1 mod fixed modulus; at m=2 and rational bases only the original formalized supply is needed.

Fix m>=2 and a recurrence in the scope of the Kummer dual theorem. Retain its fixed field, modulus A0 divisible by m and any abelian splitting conductor, finite bad support, good-class retention fraction 1/c0>0, class number h of Q(zeta_m), and exponent K0=d(2+2d(m−1)) in the elementary Kummer Gram. These constants may be chosen effectively from the recurrence and m, for example use the explicit uniform S-unit zero bound to choose c0 in an algebraic multiexponential case. The recurrence is restricted to nonstructural residues as necessary. All parameter tests below involve only integer arithmetic, prime enumeration and finite factorization.

## 1. Tests at a dyadic scale

For integer r>=2 put X=2^r. Consider positive integers j with 2^(j²)<=r (a finite set, j<=sqrt(log_2 r)). Define fixed-for-that-j integer a_j=16 K0 j+2, Q_j=r^a_j, and enumerate the palette

    P_j={q prime in [A0 Q_j+1,2A0 Q_j+1]: q≡1 mod A0,
                          P^+(q−1)<=floor(sqrt r),
                          q not in fixed bad support}.

For the original m=2 rational-base supply use [2Q_j,5Q_j] and omit the progression restriction other than odd q, which every prime in the interval satisfies. In either case fix an integer C_A0>=2A0+2 (or 5 in the original case) with q<=C_A0 Q_j. Every rational prime in the chosen palette splits as required.

Put t_j=|P_j|, B_j=(2X)^j, D_j=B_j^K0. Let k_j be the largest nonnegative multiple of h such that (C_A0 Q_j)^k_j<=D_j (compute by repeated multiplication). Put

    t'_j=floor(t_j/(c0 h)),
    G_j=binom(t'_j,k_j)

when 1<=k_j<=t'_j, otherwise declare test failed. This conservatively counts the principal palette products available in any good frozen residue class, after retaining 1/c0 of nonzero primes and pigeonholing one ideal class. If c0 is noninteger take fixed integer ceiling enlarged arbitrarily. The palette P_j passes the finite test if all of:
    (i) t_j>=r²;
    (ii) 1<=k_j<=t'_j;
    (iii) G_j^4 X >= D_j^4.
These conditions are exactly t/log and entropy bounds required below; (iii) is D_j/G_j<=X^(1/4). All quantities are integral after harmless rounding of fixed c0. Let j_r be the largest passing j, or 0 if none. Define gamma(n)=j_r for 2^r<=n<2^(r+1). No monotonicity is asserted.

For each fixed j all tests pass eventually. Indeed the named supply at x=Q_j with fixed delta=1/(2a_j) gives P^+(q−1)<=Q_j^delta=sqrt r, exactly the cutoff; after fixed bad primes, t_j>=Q_j^(1−sigma) for sigma=1/(16K0 j+2), choosing a smaller supply sigma first to absorb constants. Since a_j(1−sigma)>2, (i) holds eventually. Also k_j~log D_j/log Q_j=O_j(r/log r), so (ii). As in the entropy proof, log G_j≥(1−sigma−1/a_j−o(1))log D_j. Therefore

    D_j/G_j <= X^(K0 j(sigma+1/a_j)+o(1)) <= X^(1/8+o(1)),

which implies (iii). The cap 2^(j²)<=r eventually includes every fixed j. Thus j_r→infinity. No effective threshold for the supply theorem was needed to define or prove this unbounded algorithm.

## 2. Uniform row count at the adaptive j

Choose the passing palette for j=j_r, eventually positive. Its common exponent period M0 (including any fixed torsion and residue periods) satisfies a UNIFORM bound regardless of how j varies: every q−1 is at most C_A0 r^a_j and supported on primes <=sqrt r. Hence

    log M0 <= O(1)+pi(sqrt r) log(C_A0 r^a_j)
            ≪ a_j sqrt r
            ≪_m sqrt(r log r)=o(r)

by j<=sqrt(log_2 r) and the elementary prime-counting estimate. Thus M0=X^o(1) uniformly, without another test.

In every good frozen exponent class, the Kummer dual argument gives at most O_m(D_j/G_j)≤O_m(X^(1/4)) distinct m-free kernels <=B_j by test (iii). Its elementary Gram bound depends only on the fixed m and field, not j, D, alpha, delta or the source-theorem constants. The binary uniform cofactor multiplicity exp(O(1+omega(T))) remains X^o(1) uniformly for T<=B_j: since omega(T)≪log(2T)/loglog(3T), the worst logarithmic bound is O(j r/log r)=o(r) as j<=sqrt(log_2 r). Alternatively determinant multiplicity on a fixed nonstructural residue is already O(1) uniformly. Therefore all good rows with m-free kernel <=n^j number X^(1/4+o(1)), summing over M0 frozen classes and fixed signs/residues.

Shared-zero bad exponents have fixed-gap estimate O(1+X/(t_j log Q_j)) for the supported recurrence, via binary common zeros or rank-full ESS determinant norm. The constants depend only on fixed recurrence, not j. Test (i) gives O(X/r²+1), which is o(X/log X). Combining, the m-free kernel exceeds n^gamma(n) outside O(X/(log X)² + X^(1/4+o(1))) rows in each dyadic, and summing dyadics gives density-one integer and relative-density-one prime exponents. gamma(n) is the computable unbounded finite-test function above, not an explicit closed-form function of n.

For actual |u_n|=H p^m with H<=n^gamma(n) and p prime, nonstructural recurrence growth gives p>=exp(c n) for all sufficiently large n, since log H<=O(j_r r)=o(n). Palette primes satisfy log q=O(a_j log r)=O((log r)^(3/2)), so p>>palette. Each zero palette prime divides H and there are at most O(j_r r/log Q_j)=O(r/log r)=o(t_j) of them by test (i). All such rows are good. Their true m-free kernel divides H, so the same power-saving count X^(1/4+o(1)) holds at the adaptive threshold. This also shows the earlier fixed-polynomial physical exception exponent can be taken near 1/4 in this method (upon selecting sufficiently rich palette), but no claim is made about optimality.

The construction is mathematically effective in the sense that at any given n one can compute gamma(n) by bounded finite enumeration; it does not give a practical running time or a computable uniform threshold N(J) for gamma(n)>=J forever, and does not turn into an explicit monotone lower rate without further smooth supply estimates. It also does not establish squarefree infinitude, since arbitrary intermediate/high-cofactor owners remain outside these bounds.
