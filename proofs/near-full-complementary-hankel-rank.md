# Near-full complementary Hankel rank for actual binary shifted-power cofactors

AI-assisted unconditional partial result, 29 December 2026. This is a direct integer constraint on the actual digits of a square-owner cofactor of 2^n+1. It uses neither generic digit-distribution heuristics nor approximate recurrence extension. It improves the long-block lower bound in the [earlier local Hankel rank theorem](shifted-power-actual-cofactor-hankel-rank.md) in the high-index, large-log-denominator regime, but does not count unrestricted square owners.

## Theorem

Let D>1 be an odd divisor of 2^n+1, with C=(2^n+1)/D, and set W=min(D,C). Write the n padded binary digits of C−1 in increasing significance, d_0,...,d_(n−1)∈{0,1}, and center them by e_i=2d_i−1. Extend to all integer indices by e_(i+n)=−e_i. This anti-periodic extension is defined from the actual finite word; up to reversal of the first half it is the centered reciprocal word of 1/D.

Fix 0<δ<1. There exists a constant K_δ depending only on δ such that for every positive integer N with

    N≤n,    N≤(1−δ) log_2 W,

and M=n−N+1, every complementary Hankel block

    H_(i,j)=e_(a+i+j),   0≤i<M, 0≤j<N

at any starting index a∈Z satisfies

    rank_Q H ≥ N−K_δ log(3N).                               (1)

The same lower bound with an additional loss one holds for the uncentered binary block, where the anti-periodic centered extension corresponds to complementing digits each half-period.

In particular for any actual native square owner p²|2^n+1, D=p², W=min(p²,(2^n+1)/p²), choose N=floor((1−δ) log_2 W) when positive. The result gives

    rank_Q H ≥ (1−δ)log_2 W − O_δ(log log(3W)).

For owners and cofactors both of exponential size in n, this is linear rank in n with an almost full-rank complementary rectangle; more generally it is linear in min(2log p,log C). The estimate applies equally to composite D and non-native square contacts. It does not imply that an arbitrary cofactor with high rank cannot exist.

## 1. Exact congruence from any full complementary block

Put

    E_0(Z)=Σ_(j=0)^(n−1) e_j Z^j.

By the actual integer identity 2^n+1=DC,

    E_0(2)=2(C−1)−(2^n−1)=C(2−D).                         (2)

For any shift a let E_a(Z)=Σ_(j=0)^(n−1)e_(a+j) Z^j. The signed cyclic shift gives E_a≡Z^(−a) E_0 modulo Z^n+1, where Z is invertible in that quotient (Z^n≡−1). At Z=2, since 2 is invertible modulo DC (an odd integer), (2) gives

    C | E_a(2),     E_a(2)/C ≡ 2^(1−a) (mod D).           (3)

In detail, 2^a E_a(2)≡C(2−D) modulo DC for a≥0; cancel the invertible power modulo DC (and reduce a modulo 2n if negative). Dividing the resulting congruence by C gives the displayed unit modulo D.

Suppose integers c_0,...,c_(N−1), not all zero, give a column dependence of H. Let

    R(Z)=Σ_(j=0)^(N−1)c_j Z^(N−1−j).

The coefficient of Z^(N−1+i) in R E_a is Σ_j c_j e_(a+i+j)=0 for all 0≤i<M. Because M+N−1=n, exactly all coefficients of degrees N−1,...,n−1 vanish. The remaining degrees lie in [0,N−2] or [n,n+N−2] since deg R≤N−1, deg E_a≤n−1. Reducing the second interval by Z^n≡−1 gives an integer polynomial S of degree at most N−2 and

    R E_a−S=(Z^n+1)T(Z),     T∈Z[Z].                       (4)

If max_j |c_j|≤A, coefficients of R are bounded by A and of S by 2NA (each product coefficient is a sum of at most N signed coefficients, and at most two such groups combine). The polynomial R is nonzero.

At Z=2, (3),(4) give C|S(2). If |S(2)|<C, then S(2)=0. In that case D|R(2), since E_a(2)/C is a unit modulo D. If |R(2)|<D, then R(2)=0 also. Thus R,S,T all have the integer factor Z−2: for T, this follows from (4) and 2^n+1≠0. Dividing (4) by Z−2 preserves an exact integer polynomial identity of the same form. This permits repeated cancellation, not only the first evaluation.

## 2. A low-rank block admits a small-coefficient relation

Write h=rank_Q H, and suppose s=N−h≥1. Take h linearly independent rows. For

    A=max(1, ceil((3N)^(h/s))),

there are (A+1)^N column coefficient vectors in {0,...,A}^N. Their dot products with the h selected rows have at most (2NA+1)^h possible tuples of integer values. Since (A+1)^s>(3N)^h≥(2N+1)^h when h>0, the number of vectors exceeds the number of tuples. If h=0 the same conclusion is immediate. Subtracting two coincident tuples gives a nonzero integer relation with |c_j|≤A; every unselected row is a rational linear combination of selected ones, so the relation holds on all M rows. In particular

    log A≤log 2+(h/s) log(3N) ≤ log 2+(N/s) log(3N).      (5)

This uses no coefficient-height hypothesis on an externally proposed recurrence.

## 3. Repeated cancellation and entropy bound

Let a0 be the exact multiplicity of the root Z=2 in the nonzero R. Removing any initial power Z^k, the first nonzero coefficient of R is (−2)^a0 times a nonzero integer (the constant coefficient of the remaining quotient). Consequently

    a0≤log_2 A.                                            (6)

For every integer 0≤j≤a0, regardless of whether the division of S has yet been proved, the j-th Taylor coefficients at 2 obey

    |R^(j)(2)/j!| ≤ A · 2^N binom(N,j),
    |S^(j)(2)/j!| ≤ 2NA · 2^N binom(N,j).                  (7)

Indeed each Taylor coefficient is a sum of original coefficients times binom(i,j)2^(i−j), and summing 2^(i−j) over i≤N−1 gives less than 2^N. If S is zero, use the same bound trivially.

Choose K sufficiently large in terms of δ that ρ=2/(K log 2)<1/2 and

    1/K + H_bin(ρ) < δ log 2/4,

where H_bin(x)=−x log x−(1−x)log(1−x). Suppose s≥K log(3N). By (5),(6), for all sufficiently large N (depending on K), we have log A≤N/K+log 2 and a0/N≤ρ. The usual binomial entropy estimate gives binom(N,j)≤exp(N H_bin(ρ)) for every 0≤j≤a0. As N≤(1−δ)log_2 W, we have

    log W−N log 2 ≥ δ N log 2.

Consequently all quantities in (7) are strictly smaller than W for sufficiently large N: their logarithms are bounded by N log 2+N/K+N H_bin(ρ)+O(log N), strictly below log W.

Apply the evaluation argument in §1 to (4). The bounds imply R(2)=S(2)=T(2)=0. Divide by Z−2. At step j, the evaluated divided polynomials are exactly R^(j)(2)/j! and S^(j)(2)/j! by the preceding divisibility. The same identity and bounds force both to vanish again. Iterate to j=a0; this forces R^(a0)(2)=0, contrary to exact multiplicity a0. Therefore s<K log(3N) for sufficiently large N. Enlarging K_δ to cover bounded N proves (1) for every admissible block. ∎

## 4. Why the arbitrary shift matters

For the unshifted uncentered padded quotient word, a triangular minor from the highest nonzero digit and its following zeros already gives full column rank when the digit length lies between N and M. That simple argument does not apply to arbitrary shifted centered words.

Indeed, take an integer L≥2, n=4L−1, x=2^L and the odd candidate C=x²−x+1. The n digits of C−1 have a single run of L ones at indices L through 2L−1. Center and anti-periodically extend these bits as above, and set a=3L−1. The resulting n-symbol word consists, in order, of L minus ones, L plus ones, L minus ones, and L−1 plus ones. In this whole block each symbol at distance L from an earlier symbol is its negative. Thus its complementary Hankel rank is at most L, independently of N. Meanwhile log_2 C=2L+O(1), and log_2((2^n+1)/C)=2L+O(1), so any fixed 0<δ<1/2 permits N=(1−δ)2L−O(1) and a rank defect linear in L. This length-and-padding pattern is consistent with odd candidate C but not with the actual divisor identity: 2(2^n+1)=x⁴+2≡2−x modulo x²−x+1, a nonzero residue for x≥4. Hence actual divisibility in the arbitrary-shift theorem is essential.

## Scope

The proof uses the actual cofactor identity (2), not a random model for binary digits. It applies to a genuine square contact by taking D=p². In the native high-index regime the earlier compulsory cyclotomic denominator gives a different lower bound on infinite recurrence order, and its local finite-block bound can be stronger for very short windows; the present theorem concerns complementary rectangles using exactly one half-period and gives near-full column rank even when the owner is of exponential height. It is a profile obstruction to short linear descriptions of the actual cofactor, not an arbitrary-owner exclusion, and does not solve fixed-shift squarefree infinitude.
