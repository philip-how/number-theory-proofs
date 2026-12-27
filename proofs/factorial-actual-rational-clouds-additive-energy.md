# Actual factorial factor sets escape adaptive low-degree polynomial clouds and small additive doubling

AI-assisted partial result, 27 December 2026. The argument concerns genuine divisors of fixed shifted factorials, not random congruence models. The coefficients of the parameterization can depend on the entire owner set and have arbitrary size. There is no upper bound on the factor heights. This does not exclude general scattered singleton prime-square owners, and neither fixed-shift case of Erdős #1102 P follows.

## 1. Setup and finite multivariate theorem

Fix a nonzero integer c, g=|c|, s=c/g in {-1,1}, integers A>=2 and L>=1. Suppose g divides A! and A!>3g. Put M=A!/g and T=A+L. For each selected distinct row n in [A,T], let

    Y_n=(n!+c)/g = U_n V_n,  U_n,V_n positive integers.

These are actual factorizations; for sufficiently large A every fixed prime dividing g has valuation in A! larger than in g. (Only the congruence below is needed.) In particular

    U_n V_n ≡ s (mod M),  gcd(U_n V_n,M)=1,
    0<Y_n≤2 M T^L,
    Y_m/Y_n≥(A+1)^(m−n)/2 for A≤n≤m≤T.

Suppose that for each selected row there is x_n in {0,...,H}^k such that U_n=f(x_n)^h, where h,k,d>=1 are integers, H>=0, f=G/J is a single rational function in k variables, with numerator G and denominator J rational polynomials of total degree at most d (possibly constant), J(x_n)≠0, and each f(x_n) is a positive integer at least P>0. The polynomial case is J=1. The numerator and denominator coefficients and the parameters may be selected adaptively. No upper limit is imposed on f(x_n). In the actual prime-square application take h=2, f(x_n)=p_n prime exterior to T and g, and use the normalized cofactor V_n. For the dual cofactor application take h=1, f(x_n)=(n!+c)/(g p_n^e) at a genuine prime-power owner; the other factor is p_n^e.

Set D=hd and Delta=h log P−L log T−log 2. Assume Delta>0; if Delta>log M there are no selected rows because V_n≤M exp(−Delta)<1.

For t>=D let R=binom(t+k,k), R'=binom(t+D+k,k) and C=R' R'! (H+1)^((t+D)R'). Suppose

    Delta > [1−binom(t−D+k,k)/binom(t+k,k)] log M
            +2t log(H+1)+2 log(2R).                         (1)

Then the number of selected distinct rows obeys

    N ≤ R (R')² [1+(2 log C+log 2)/log(A+1)].               (2)

All bounds are deterministic and uniform over the actual parameterization. The same statement holds for real coefficient G,J producing the stated integer values on the finite sample: the equations G(x_n)=f(x_n)J(x_n) are rational homogeneous linear equations in the coefficients. Rational points are dense in their real solution space, so a rational point can be chosen outside the finitely many denominator-zero hyperplanes, replacing G,J with identical sampled f values.

## 2. Rank growth on arbitrary degenerate parameter sets

On any nonempty subset of the selected rows, let E_j be the rational column span of the evaluation vectors x^alpha=(x_n^alpha)_n for |alpha|≤j, let r_j=dim E_j, and let Lambda_j=E_j∩Z^N. The latter is a saturated integer lattice (a primitive submodule in the ambient lattice). The ranks may be arbitrarily smaller than the full monomial counts, so a full-rank assumption is not made.

Use a graded multiplicative monomial order and greedily select evaluation vectors independent of the earlier vectors. The selected monomials form a downset: if x^alpha is dependent on earlier monomials, then multiplying the entire evaluation identity by x^beta shows that x^(alpha+beta) is dependent on monomials preceding it. Hence a standard monomial can have no nonstandard divisor.

The fraction of degree-j monomials in this downset is nonincreasing with j. To see this, sample uniformly an exponent vector alpha of degree j, then delete one unit from coordinate i with probability alpha_i/j. For any fixed beta of degree j−1 the resulting probability is

    sum_i (beta_i+1)/(j binom(j+k−1,k−1))
      = 1/binom(j+k−2,k−1).

The predecessor is therefore uniform; membership in the downset passes to it. Averaging the decreasing proportions with the positive degree-count weights shows that r_j/binom(j+k,k) is nonincreasing. In particular

    r_(t−D)/r_t ≥ binom(t−D+k,k)/binom(t+k,k).             (3)

This argument applies afresh on every subset, with the same uniform lower ratio.

## 3. Saturated local-lattice determinant

Write r=r_t, R_0=r_(t−D), and select any monomial evaluation basis B for E_t (matrix with r columns), all entries of absolute value at most (H+1)^t. Form the integer matrix [B, diag(V_n)B].

Every 2r-row minor of this matrix is divisible by M^R_0. Proof prime by prime: for ell|M, work over Z_ell. The map diag(U_n) is an invertible diagonal matrix over Z_ell because all U_n are units. To handle the denominator without any valuation loss, define rational subspaces

    E_Z=diag(J(x_n)^h) E_(t−D),
    E_W=diag(G(x_n)^h) E_(t−D).

Both have rank R_0 (all sampled G,J values are nonzero) and lie in E_t by the numerator/denominator degree bounds. The exact diagonal map diag(U_n) sends E_Z bijectively onto E_W. For any rational subspace E, the saturation E∩Z^N tensored with Z_ell is precisely (E tensor Q_ell)∩Z_ell^N, by a saturated integer basis extended to a basis of the ambient lattice. Consequently the local unit diagonal map sends the saturated Z-lattice of E_Z bijectively onto that of E_W. Choose a local saturated basis u_j of E_Z, j=1,...,R_0; its mapped images w_j=diag(U_n)u_j are a local saturated basis of E_W and therefore independent mod ell in the ambient row module. All u_j,w_j lie in Lambda_t tensor Z_ell, and the w_j extend to a Z_ell basis W of Lambda_t. This argument uses saturation in both numerator and denominator evaluation subspaces and is valid even if J(x_n) has arbitrarily large valuations at primes of M when G,J are taken with integer coefficients.

In the second W-block subtract s u_j from diag(V_n)w_j for every j≤R_0. Each difference is in M Z_ell^N by the genuine congruence U_n V_n≡s mod M; the subtracted u_j are combinations of the first W-block over Z_ell. The determinant-preserving column operations prove divisibility by ell^(v_ell(M)R_0) for every minor of [W,diag(V_n)W]. The monomial basis B has integral local coordinates in W, so the same divisibility holds for [B,diag(V_n)B]. Combining the primes of M proves the claim. Notice that no leading coefficient of f is assumed a unit; this is exactly why the saturation step is useful.

If there are fewer than 2r rows, rank is already below 2r. Otherwise, the archimedean bound on each such determinant is

    (2r)! (H+1)^(2tr) (M exp(−Delta))^r.

Using (3) and log((2r)!)/r≤2 log(2R), hypothesis (1) makes this strictly smaller than M^R_0. All minors vanish. Consequently, on this subset, there are polynomials a,b of degree at most t, obtained from a nonzero real null vector of the two-block matrix with respect to its independent monomial basis, with

    a(x_n)V_n+b(x_n)=0.                                  (4)

At least one of a,b is not identically zero as an evaluation vector on the subset; otherwise the independence of B would force the null vector to vanish. Since V_n>0, their zeros on the subset coincide. Thus their common-zero subset has strictly smaller degree-t evaluation rank. On the nonzero subset use

    J(x_n)^h a(x_n)Y_n+G(x_n)^h b(x_n)=0.                           (5)

This is a ratio of two polynomial evaluation functionals of degree at most t+D and is a relation for the actual normalized factorial, not merely the cofactor. Multiplying by J^h and G^h introduces no new zeros on the sample. The identity avoids any need to bound the multiplicative span of the owner heights.

## 4. Uniform bands for arbitrary evaluation functionals

Here is a coefficient-free elementary estimate. Let z_i be any finite list of integer vectors in Z^m with coordinates bounded in absolute value by B_0>=1. For every real linear functional lambda, its nonzero absolute values on these vectors are contained in at most m intervals of the form [w,C_0 w], C_0=m m! B_0^m.

Indeed, process vectors in increasing |lambda(z_i)|, greedily keeping independent vectors. For any dependent vector, express it in the previous independent vectors; restricting to a nonzero integer minor of their coordinate matrix and applying Cramer's rule bounds each coefficient by m! B_0^m. Thus a nonzero value is at most C_0 times the largest previously selected absolute value and at least that selected value. If that largest previous value were zero, the dependent vector would also have zero value. An independent vector supplies a new band of its own. There are at most m independent vectors. This proof also works with repeated vectors and arbitrary rank.

Apply the estimate to the vectors of all monomials of degree at most t+D and both functionals in (5); here m=R', B_0=(H+1)^(t+D), C_0=C. On their nonzero subset, Y_n is the ratio of their absolute values. Thus Y_n is contained in at most (R')² multiplicative bands, each of width factor C². In any such band the factorial ratio bound in Section 1 gives at most

    1+(2 log C+log 2)/log(A+1)

distinct physical rows. Remove all nonzero rows and apply Sections 2–4 to the common-zero subset. Its degree-t evaluation rank drops strictly, so after at most R repetitions the subset is empty. This gives (2) without any generic-position premise.

For reference a convenient consequence of the product formula for binomial coefficients is

    1−binom(t−D+k,k)/binom(t+k,k)
       ≤ kD/(t+1),                                       (6)

by 1−prod_j(1−D/(t+j))≤sum_j D/(t+j).

## 5. Sharper one-parameter result, including growing degree

For k=1 the same congruence gives a stronger bound. First note that the left factors U_n are distinct when Delta>0: if two equal U values occurred, U is a unit modulo M, so their positive V values would be congruent mod M; both are <M, so V and then Y are equal, impossible for distinct rows. Hence all sampled x_n are distinct.

For t>=D suppose

    (t+1) Delta >
         D log M+t(t+1)log(H+1)+log((2t+2)!).             (7)

If the number of rows is at most t, the bound below is immediate. Otherwise the usual univariate Vandermonde gives rank t+1 and lower rank t−D+1, and the sharper product of column heights in Section 3 is (H+1)^(t(t+1)), proving (4). This still works if fewer than 2t+2 rows are present (automatic rank deficiency). If either polynomial in (4) is identically zero, nonzero degree gives at most t rows. Otherwise discard every integer x within distance strictly less than one of a complex root of a, b, G or J. At most 4t+4d distinct coordinates are discarded; each root excludes at most two real integers.

For any two remaining coordinates every root distance of each polynomial is at least one; the distance ratio, in either direction, is at most H+1. Factoring the polynomials and canceling leading coefficients gives

    Y_m/Y_n ≤ (H+1)^(2t+2hd)

for any two remaining rows, using (5). Thus

    N ≤ 4t+4d+1+[(2t+2hd)log(H+1)+log 2]/log(A+1).       (8)

For a polynomial f (J=1), the tighter root count 4t+2d and exponent 2t+hd apply. This extends the previous absolute-prime-width corridor theorem to arbitrary moving low-degree rational parameterizations with unbounded coefficients and with no upper owner-height or fixed multiplicative-band restriction. In particular even an arithmetic progression with huge arbitrary step works; the step need not be coprime to A!.

An asymptotic growing-degree consequence: fix h and 0<rho<h, suppose

    sqrt(A) log A=o(Psi),    Psi=o(A log A),
    log P≥Psi,  L=(rho+o(1))Psi/log A,
    H≤A^B for fixed B>0,
    d=o(Psi²/[A (log A)²]), d≥1.

Choose t=ceil(C_h,rho d A log A/Psi) with a sufficiently large fixed constant; then t>=hd for large A, Delta≥(h−rho+o(1))Psi, and (7) holds strictly. In fact its main d log M term is dominated by choice of C_h,rho, its t² log(H+1) term is o(t Delta) by the degree restriction, and its determinant factorial term is also o(t Delta). Moreover t=o(Psi/log A)=o(L). Formula (8) therefore gives N=o(L) uniformly even for growing degree and arbitrary sampled f coefficients. For the concrete scale Psi=A^beta log A, 1/2<beta<1, this excludes dense high-factor covers by any moving rational function with numerator and denominator degrees o(A^(2beta−1)) in an integer parameter of polynomial height. One may use x_n=n−A, but the theorem permits adaptive parameter assignments unrelated to the row index.

## 6. Multivariate asymptotic ranges and the additive structure obstruction

For fixed k,d,h, 0<rho<h and beta<1 set

    Psi=A^beta log A,  log P≥Psi,
    L=(rho+o(1)) A^beta, log(H+1)=O(A^gamma log A), gamma≥0.

If

    (4k+1)(1−beta)+gamma<beta,                           (9)

choose t=ceil(C A^(1−beta)) with sufficiently large fixed C depending on k,d,h,rho. By (6), the first term of (1) is strictly smaller than the lower Delta by a fixed positive margin; the remaining terms are o(Psi) as (9) implies 1−beta+gamma<beta. Formula (2), R'≪t^k, and log C≪R'[(t+D)log(H+1)+log R'] now give N=O(A^((4k+1)(1−beta)+gamma))=o(L). Thus even parameter clouds spanning widely separated prime heights cannot cover a positive fraction in this range. For polynomial H one needs beta>(4k+1)/(4k+2). This bound may not be optimal.

A useful stronger-height regime is
    Psi=A log A/(log A)^B, B>0 fixed,
    log P≥Psi, L=(rho+o(1))Psi/log A, 0<rho<h.
Let d,h stay fixed, allow k≤(log A)^(1−eta) for some fixed eta>0, and H≤A^{O(1)} uniformly. Take t=ceil(C_{h,d,rho} k(log A)^B), making (1) hold by (6), since t log(H+1) and log R are polylogarithmic while Delta grows as A/(log A)^(B−1). Then
    log R' ≤ k log(t+D+k)=o(log A).
All terms in (2) are A^{o(1)} (the o(1) is uniform over these k and polynomial H). Thus any such actual factor cloud meets only A^{o(1)} distinct rows.

### Additive doubling and energy of all genuine high owners

Specialize to an actual fixed shift c and a fixed prime-power depth h>=1. Take Psi and L as in the last regime, with rho<h. Let S_A be ANY set of distinct primes p≥exp(Psi) for which p^h divides n!+c for at least one n in [A,A+L]. (For large A these are exterior to T and g.) If |S_A|≥A^delta for a fixed delta>0, then for every fixed 0<epsilon<1/4, for all sufficiently large A,

    |S_A+S_A|/|S_A| > (log A)^(1/4−epsilon).              (10)

Proof: if the doubling constant K is at most that threshold, [Green–Ruzsa, Theorem 1.1](https://arxiv.org/pdf/math/0505198) puts S_A in a proper generalized arithmetic progression of rank O(K^4 log(K+2)) and size at most exp(O(K^4 log²(K+2))) |S_A|. In the torsion-free group Z the finite subgroup in their coset progression is trivial, so this is an affine polynomial map of degree one from a box of that rank. The definition in their introduction requires properness and the product of side lengths equals the cardinality, so each side length is at most that cardinality. Each physical row has at most log(Y_n)/(h Psi)=O((log A)^B) distinct such owner primes, and |S_A|≤(L+1)O((log A)^B)≪ A. The progression therefore has coordinate height H≤A^{1+o(1)} and rank k≤(log A)^(1−eta) for some fixed eta>0, by epsilon>0. For each hit row choose one prime in S_A and its progression parameters. The factor-cloud bound gives only A^{o(1)} hit rows, each supporting polylogarithmically many primes, contradicting |S_A|≥A^delta. This proves (10) for arbitrary owner selections and arbitrary subsets, not only one owner per row.

Also for every fixed 0<epsilon<1/288, sufficiently large A have

    E_+(S_A) < |S_A|³/(log A)^(1/288−epsilon),             (11)

where E_+ counts ordered quadruples p1+p2=p3+p4 in S_A. For suppose eta_0=E_+/|S_A|³ is at least (log A)^(-1/288+epsilon). The explicit Gowers Balog–Szemeredi theorem, as stated in [Green, Notes on PFR, Proposition 1.3](https://people.maths.ox.ac.uk/greenbj/papers/PFR.pdf), gives S'⊆S_A with |S'|≥2^(-19)eta_0^12|S_A| and |S'−S'|≤2^57 eta_0^(-36)|S'|. By Plunnecke's inequality (same source, Proposition 1.1, applied to A=S', B=−S', k=2,l=0), the sum doubling of S' is at most 2^114 eta_0^(-72). Its size is still ≥A^(delta/2) for large A, while its doubling is at most (log A)^(1/4−72epsilon+o(1)), contrary to (10) with a smaller positive margin. Thus (11) holds. These are conservative explicit exponents, not optimal BSG bounds.

The same additive argument applies to any cofactor selection (h=1 in the parameterization) containing at least A^delta distinct high cofactors and with at most A^{o(1)} selected cofactors on each physical row, because then polynomially many rows must be covered. In particular it applies to at most one chosen high cofactor per row. It is not asserted for an arbitrary multiset of all cofactor choices with uncontrolled row multiplicity.

No external priority claim. This theorem restricts genuine actual divisors irrespective of how isolated the prime-square owners are, but only when their factors admit a sufficiently low-dimensional polynomial description or additive structure. Unrestricted scattered singleton owners can have high doubling and low energy, and are not excluded.