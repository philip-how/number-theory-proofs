# Rational sparse profile digit-run obstruction across cyclic denominator seams

2 January 2027. AI-assisted unconditional partial result. A digit-run theorem for a rational representation of an actual shifted-power divisor, extending the preceding moving small-multiple digit-run bound to nontrivial multi-term denominators. It uses a circular exponent-gap decomposition of the exact equation A V=B(b^n+c), so there is no restriction on the denominator's exponent span. Combined with the asymmetric block resultant, it gives a uniform coefficient-height power cost even for subexponential actual square-owner complements. No unrestricted singleton rarity or squarefree-infinitude statement.

## 1. Statement

Fix integers b≥2 and nonzero c with gcd(b,c)=1. Let N=b^n+c>0, 1<U<N be any actual positive proper divisor, V=N/U, and R=log_b V. Suppose
    U=A/B,   A=Σ_{i≤t_A} a_i b^{e_i},   B=Σ_{j≤t_B} d_j b^{f_j},
where A,B are nonzero rational numbers represented by integer coefficients |a_i|,|d_j|≤H (H≥2), and arbitrary integral exponents (possibly negative). Numerator and denominator may have opposite individual term signs. We need only A/B=U>0. Both A,B are in Z[1/b]. Assume V does NOT divide B in Z[1/b], equivalently after multiplication by any common sufficiently large base power making B integral. This is the non-tautological denominator condition; B divisible by the actual V is not excluded.

Then unconditionally
    n ≪_{b,c} (t_B+1)(t_A+1)(1+log_b H+log_b(t_A+1))
                              (R+1+log_b H+log_b(t_B+1)).       (1)
For fixed term counts this simplifies to n≪_{b,c,t_A,t_B}(1+log H)(R+1+log H), with no span bound on the exponents.

Combine with the asymmetric algebraic-block resultant theorem (pinned separately in the current pass): fix t_A,t_B,C>0, ε>0 and assume the input exponents obey |e_i|,|f_j|≤Cn, and L=log_b U≥εn. Under the binomial irreducibility hypothesis of that theorem (in particular b=2,c=±3, and also c=±1 on prime ranks and the stated rough-composite ranges), one obtains
    log H ≫_{b,c,C,t_A,t_B,ε} n^(1/(t_B+1)).                    (2)
This is uniform across the entire owner-height axis for actual large cofactors U=N/p^h satisfying L≥εn, independent of ordinary/Wieferich status. At t_B=1 it recovers the earlier sqrt(n) moving-multiple height cost. A general rational representation with denominator containing p^h is explicitly outside the non-tautological conclusion. For t_B≥2 this is a new uniform lower height cost rather than merely a conditional relation in R.

## 2. Place a large circular gap of denominator exponents at the seams

Change both signs if necessary so B>0 and A>0. Group equal denominator exponents and discard zero terms; this leaves at least one term. Consider their residue classes modulo n on the integer circle of length n. There is a circular gap of length G≥n/t_B between successive distinct residue positions (if just one position, use G=n). Cut the circle at the residue immediately after a largest gap. Equivalently choose an integer shift s modulo n such that each f_j−s has residue r_j in [0,n−G]. Write f_j−s=k_j n+r_j with k_j integral. Multiply both A and B by b^(−s−n min_j k_j). Their ratio U is unchanged, and divisibility by V in Z[1/b] unchanged because gcd(b,V)=1. The normalized denominator now has all exponents nonnegative and becomes an integer. The normalized numerator is also a positive integer since A=UB with U integral. We retain the names A,B for these normalized quantities. There are integers B_k (signed, possibly zero), with level index k≥0 and finite support, such that
    B=Σ_k b^(kn) B_k,   B_k=Σ_{j at level k} d_j b^{r_j},      0≤r_j≤n−G.
B has at most t_B original terms. The normalized numerator may have negative exponents in its sparse expression, but A is integral. For each term with negative exponent take its integer truncation toward zero: its integer part has absolute value ≤H, while its remaining fraction has absolute value <1. All these fractional remainders sum to an integer (since the full A and all retained integer parts are integral), of absolute value ≤t_A. Expand this one residual integer in base b. Expand the original nonnegative-exponent coefficients and the truncated integer terms in base b as signed digit powers, allowing repetitions. It follows that the actual normalized A has a signed-power representation of weight
    w_A≪_b (t_A+1)(1+log_b H+log_b(t_A+1)).
Neither normalization nor this expansion incurs dependence on the diameter of the original exponents.

Since U=N/V, the actual identity A V=B N gives
    B N=Σ_{k≥0} b^(kn) C_k,     C_k=c B_k+B_{k−1},
with B_{−1}=0 and B_k zero outside the finite support (include one last shifted level). Each C_k is a sum of signed terms of exponents 0≤r≤n−G. Therefore the full RHS has a seam gap of length G−1 in its signed representation between positions kn+n−G and (k+1)n, for every level k. There are no terms strictly in this gap, regardless of base-b carries; we use the signed representation itself.

The signed sum of all RHS terms through level k is
    T_k = Σ_{j=0}^k b^(jn)(cB_j+B_{j−1})
        = N Σ_{j=0}^{k−1} b^(jn)B_j + c b^(kn) B_k.
Hence T_k≡c b^(kn) B_k mod V, since V|N. The factor c b^(kn) is invertible modulo V because gcd(b,V)=gcd(c,V)=1 (V|b^n+c and gcd(b,c)=1). Since V∤B, not all B_k can be divisible by V; choose k with V∤B_k. Then V∤T_k. This is a genuinely nontrivial seam even when denominator terms span many lengths n. If all seams were trivial, their level-prefix relation would force every B_k, hence B itself, divisible by V.

## 3. Signed-prefix carries in that seam

Let j run over the integer interval
    j_0=kn+n−G+1 ≤j≤j_1=(k+1)n.
At every such j, all RHS terms with exponent <j sum to exactly T_k, and the other terms have exponents ≥j. Let A_j=A mod b^j be the least nonnegative residue, and β_j∈{0,…,b−1} the jth (zero-based) ordinary base-b digit of A, padded with as many leading zeroes as needed. The identity A V=B N implies
    K_j=(V A_j−T_k)/b^j∈Z.
Because V does not divide T_k and b is coprime to V, every K_j is nonzero modulo V. In particular K_j≠0 and K_j≠V. The size is uniformly bounded:
    |K_j|≤V+|T_k|/b^j≤V+(1+|c|)t_B H.
Indeed T_k is a sum of at most 2t_B original signed RHS terms, each at an exponent <j; absolute coefficient sum ≤(1+|c|)t_B H. This reasoning does not rely on the ordinary digit expansion of the signed RHS. Within the seam, A_{j+1}=A_j+b^j β_j and T_k constant give
    b K_{j+1}=K_j+V β_j.

Along any run of ℓ zero digits β_j, the nonzero integer K_j is divided by b^ℓ and remains a nonzero integer; hence b^ℓ≤|K_start|. Along a run of ℓ maximal digits b−1, the nonzero integer K_j−V is divided by b^ℓ, again with same conclusion. Thus every constant extreme-digit run within the seam has length at most
    M=⌈log_b(2V+(1+|c|) t_B H)⌉.
The entire seam has G−1 digit positions j_0,…,j_1−1.

For a padded digit word, denote by I its number of intermediate digits 1,…,b−2 and by T its number of adjacent unequal pairs of extreme digits 0,b−1. As in the standard signed-power digit-run lemma, the expression for A of weight w_A gives I+T≤4w_A: start from 0, add positive signed terms then subtract negative ones, keep nonnegative partial values and common sufficiently large padding, and each addition/subtraction of a single radix power flips at most one uniform extreme run and changes one endpoint, increasing I by at most one and T by at most three. Restricting to a consecutive substring, including any leading zero padding needed, cannot increase these counts. Thus the number of constant extreme runs in the seam is ≤I+T+1. With their maximal length M, the seam length satisfies
    G−1 ≤ I+(I+T+1) M ≪ (w_A+1)(R+1+log_b(t_B H+1)).
Since G≥n/t_B, this gives (1), enlarging constants to cover n≤2t_B and using the bound on w_A. No prior control on V's prime factorization or the denominator span was needed.

## 4. Combine with the asymmetric resultant

For fixed t_A,t_B, let u=1+log H. Equation (1) yields n≪u(R+u). Under the additional conditions of §1, the asymmetric resultant has Z_A=ceil(8n/L)=O_ε(1), Z_B≪n/R, and min(L,R)≫_ε R (as L≥εn and R≤n+1). Its bound therefore implies
    R^(t_B) ≪ n^(t_B−1) u.
If u≥R, the digit bound directly gives u≫sqrt n, stronger than needed. If u<R, then n≪u R, and substituting the resultant estimate gives
    n ≪ u (n^(t_B−1)u)^(1/t_B),
    u ≫ n^(1/(t_B+1)).
Because H≥2, subtracting the harmless constant from u gives (2).

The argument concerns actual rational arithmetic expressions, including arbitrarily canceled signed terms and denominator span larger than n. Its new feature is the cyclic seam decomposition and the exact carry nonvanishing for a denominator that does not itself contain V. It says nothing in the tautological V|B case, where the denominator has already encoded the whole removed divisor; no generic compressibility or squarefree-density conclusion follows.
