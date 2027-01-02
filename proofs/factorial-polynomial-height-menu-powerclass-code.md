# Pointwise long-relation code for arbitrary polynomial-height factorial shift menus

2 January 2027. This is an explicit same-row arbitrary-menu strengthening and coding consequence of the prior [growing-menu polynomial truncation argument](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/factorial-short-block-squareclass-independence.md), final section. That note treats a consecutive small menu r+1,...,2r over several rows and uses the same analytic truncation mechanism. The present novelty is the uniform active-subset threshold with explicit leading constant in any polynomial-height menu, which may have far more labels than the allowable relation length, and the resulting Hamming-code rank bound. No new analytic mechanism or fixed-shift squarefree result is claimed.

## Statement

Fix a prime ell≥2 and A>0, and any 0<kappa<1/A. At large integer n put F=n!, and take ANY menu of m distinct nonzero signed integers c_i with |c_i|≤C≤n^A. All F+c_i are positive. For any nonzero exponent vector e∈{0,1,...,ell−1}^m put K=Σe_i.

Then

    K≤kappa n   ⇒   product_i (1+c_i/F)^e_i is NOT an ell-th power in Q.     (1)

In particular, if K≡0 mod ell, the corresponding product of original shifted factorials ∏(F+c_i)^e_i is not an ell-th power either. For ell=2 this says no nonempty even subset of distinct shifts with size <=kappa n can have square product, without any restriction on the selected signs or on how large the menu itself is.

Let L=floor(kappa n/(ell−1)), t=floor(L/2). The ell-power class rank R_N of the normalized rational values 1+c_i/F satisfies

    R_N ≥ log_ell ( Σ_(0≤j≤min(t,m)) binom(m,j)(ell−1)^j ).      (2)

If m≤L the stronger exact rank m holds. The corresponding rank R_actual of F+c_i is at least R_N−1, because normalization changes every class by the same factorial vector. Equivalently augment the actual class matrix with the exponent-sum coordinate (all ones); its kernel has minimum nonzero Hamming weight >L, yielding (2) directly for the augmented matrix.

After removing all prime coordinates <=n, the exterior rank of the actual values is at least R_N−pi(n); normalization by F has no effect on any exterior coordinate. Thus in any arbitrary menu with m≫n, the actual exterior rank is Ω_(A,ell)(n log(m/n)) (for m/n→∞), and one can match that many actual distinct row-shift labels to distinct prime coordinates p>n whose valuation is nonzero mod ell. For a polynomial m=n^(A_0+o(1)) with A_0>1, the lower bound is ≫n log n. If the shifts are smooth enough that n!/|c_i| is integral and retains every prime <=n, the same exterior rank applies to the normalized B_c=n!/|c|+sgn(c), since dividing by |c_i| changes only small-prime coordinates.

## Proof of (1): exact truncations through the full degree

Omit zero exponents, so K>0. Write

    P(z)=product_i (1+c_i z)^e_i,
    h(z)=product_i (1+c_i z)^(e_i/ell)=sum_(j>=0) a_j z^j,

using the analytic branches equal to 1 at zero. Then h(z)^ell=P(z), a polynomial of degree K with distinct roots −1/c_i having multiplicities 1≤e_i≤ell−1. Therefore P is not an ell-th power polynomial over Q.

The rational coefficients obey

    den(a_j) divides ell^(2j),
    |a_j| ≤ (3/2)^(K/ell) (2C)^j.                         (3)

For the denominator, each coefficient is a sum of products of binomial(e_i/ell,j_i)c_i^(j_i) with Σj_i=j. At primes p∤ell, the arithmetic progression e_i−ell h (0≤h<j_i) contains at least floor(j_i/p^b) multiples of p^b for every b, so the numerator valuation cancels that of j_i!. At p=ell the possible loss is ≤j_i+v_ell(j_i!)≤2j_i. This proves the displayed common denominator by multiplying and summing; the case j_i=0 is harmless. The absolute-value estimate follows by Cauchy's inequality on |z|=1/(2C), since |1+c_i z|≤3/2 and the analytic fractional powers have modulus |1+c_i z|^(e_i/ell).

Suppose P(1/F) has a rational ell-th root. Its positive real root h(1/F) is then rational (ell even: choose the positive one; ell odd: it is unique). Write P(1/F) as integer /F^K. The denominator of a rational ell-th root divides F^ceil(K/ell) by comparing prime valuations (indeed v_p of its denominator is ≤K v_p(F)/ell). Define the Taylor truncation H_d=Σ_(j≤d) a_j F^(−j). For d≥ceil(K/ell), the integer ell^(2d) F^d clears the denominators of both H_d and h(1/F).

For F≥4C, (3) gives

    ell^(2d) F^d |h(1/F)−H_d|
      ≤ 2 (3/2)^(K/ell) ell^(2d) (2C)^(d+1)/F.             (4)

For EVERY integer d between ceil(K/ell) and ell ceil(K/ell)≤K+ell−1, the logarithm of the right hand side is at most

    −log F + K log C + O_ell(K+log C+1)
       ≤ (−1+kappa A+o(1)) n log n,

which tends to −infinity uniformly under K≤kappa n. This uses Stirling logF=nlogn+O(n). Thus (4) is less than 1. Since the quantities compared have a common integer denominator, the difference is exactly zero for each such d. Taking consecutive truncations implies a_j=0 for ceil(K/ell)<j≤ell ceil(K/ell).

Let Q(z)=Σ_(j≤ceil(K/ell)) a_j z^j. The power series h(z) and Q(z) agree through degree ell ceil(K/ell); raising to the ell-th power implies P(z) and Q(z)^ell agree through that degree. Both polynomials have degree ≤ell ceil(K/ell). Therefore P=Q^ell identically, contradicting its root multiplicities. This proves (1). Note that the proof does not need the total exponent K to be divisible by ell; the stronger normalized statement has no exponent-sum restriction.

## Code and matching consequence

Since ell is prime, the normalized class map is a linear map from F_ell^m to the prime-valuation vector space. A nonzero kernel vector of Hamming weight ≤L has representative exponents with K≤(ell−1)L≤kappa n, contrary to (1). Thus the kernel is a linear code of minimum nonzero distance ≥L+1, with the zero code allowed. Balls of radius min(t,m) centered at its codewords are disjoint (if t>m the only possible code is the zero code). Counting ambient words yields

    ell^(m−R_N) * Σ_(j≤min(t,m)) binom(m,j)(ell−1)^j ≤ ell^m,

which is (2). The full-rank conclusion when m≤L follows directly from the absence of any nonzero kernel word.

Subtracting F from every normalized class changes the map by a rank-one map; the actual rank is at least R_N−1. Projecting directly onto primes p>n, both normalized and actual maps give exactly the same columns, since n! is supported only at primes ≤n. The kernel of coordinate projection has dimension at most pi(n), proving the exterior rank claim. When m/n→∞, t≈kappa n/(2(ell−1)) and the single Hamming term binom(m,t)≥(m/t)^t gives R_N≫_(A,ell) n log(m/n); subtracting pi(n)=o(n) does not affect this. Selecting independent exterior row-shift vectors, every subset's coordinate union has size at least its cardinality; Hall's marriage theorem therefore matches them to distinct primes with nonzero valuation modulo ell in their actual shifted factorials.

This controls many genuine prime-power residue classes without a size limit on their constituent primes, and is uniform at every row. It does not assert that any label lacks an additional squareowner; for ell=2 an odd valuation need not equal one. The code result complements, not replaces, the earlier individual/joint small-kernel inventory theorems.

## Refined normalization rank loss via the actual shift classes

Let R_C be the F_ell-rank of the positive shift magnitudes |c_i| as rational ell-power classes, without replacing it by a bound merely on their support. For B_i=(F+c_i)/|c_i| = F(1+c_i/F)/|c_i|, the difference between the B_i and normalized 1+c_i/F class maps is a sum of the common factorial vector (a rank-one correction) and the actual shift class map of rank R_C. Consequently

    rank_F_ell{B_i} ≥ R_N−1−R_C.

In particular, if all magnitudes c_i share ONE ell-power class, e.g. |c_i|=c_0 a_i^ell, the correction F/|c_i| is the same class at every label. Then it has rank at most one in total (not two): every relation among the B_i with exponent sum 0 mod ell is exactly a corresponding relation among the 1+c_i/F. Hence there is no such nonzero relation of total representative exponent ≤kappa n, and the exponent-sum-augmented B_i code has the same Hamming bound (2). If m≤L this gives rank{B_i}≥m−1 on every physical row, uniformly over the signed shifts. The magnitudes are used in denominators even for negative c_i, so no sign class is inadvertently introduced. This normalized statement does not claim squarefreeness of original shifts with internal ell-power factors.
