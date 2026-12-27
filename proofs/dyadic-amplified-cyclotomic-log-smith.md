# Exact amplified cyclotomic logarithm Smith spectrum at an actual native owner

AI-assisted partial result, 27 December 2026. Internally checked by a separate proof pass. This studies a single actual p-adic place and shared label profiles across the genuine amplified exponents. It does not identify these profiles with a single entire row's factorization, and does not exclude an unrestricted singleton owner.

## Setup and statement

Let n≥3 be odd, P a power of 2, and p an actual native prime with ord_p2=2Pn. Put X=−2^P. Then X has order n modulo p, p≥2Pn+1>n+1, and h=v_p(X^n−1)=v_p(2^(Pn)+1)≥1. Let ζ∈Z_p be the unique primitive nth root of unity congruent to X modulo p (Teichmüller lift); equivalently work in Q(ζ_n) completed at the selected degree-one prime above p. Put u=X/ζ−1; LTE gives v_p(u)=h.

Index a∈Z/n, rows k=1,...,n (k=n represents 0). For every k, let η_k=(X/ζ)^k−1=(1+u)^k−1, so v_p(η_k)=h since p>n. For a≠k mod n define the actual normalized amplified element
g_(k,a)=(X^k−ζ^a)/(ζ^k−ζ^a)=1+η_k/(1−ζ^(a−k)),
and set g_(k,k)=1. These are in 1+p^h Z_p, since the denominators are local units. For a shared vector c=(c_a)∈Z_p^n (allowing continuous p-adic powers by the usual unit logarithm; for integer c ordinary products), define
L_k(c)=∑_a c_a log g_(k,a).
Let L be the n×n matrix of these logarithms.

**Theorem.** Its Smith exponent multiset over Z_p is precisely
(h,...,h,2h), with n−1 copies of h.
More explicitly if s=(n−1)/2, the determinant satisfies
det L / u^(n+1) ≡ −(−1)^s (s!)² · n! · (n+1)(n²−1)/96 (mod p^h),
a unit. Thus no nonzero coefficient vector modulo p can have every amplified logarithm in p^(2h+1)Z_p. The first-order kernel of the normalized map is the single Fourier line c_a≡C ζ^((n+1)a/2) mod p. Since this line has all n coordinates nonzero and pairwise distinct when C≠0, every nonzero mod-p profile supported on a proper subset of labels, or using fewer than n distinct coefficient residues, has at least one row of exact logarithmic depth h.

In particular restrict the columns to primitive labels gcd(a,n)=1; with all n rows the rectangular Smith exponents are h repeated φ(n) times. For n=r odd prime, restrict BOTH rows and columns to 1,...,r−1, thus only primitive labels and coprime amplifiers. This square logarithm matrix L_prim has exact Smith exponents h^(r−1), and
det L_prim / u^(r−1) ≡ (−1)^((r−1)/2) (((r−1)/2)!)² · (r−1)!/r (mod p^h).
Consequently for every nonzero shared primitive profile c∈Z_p^(r−1),
min_(1≤k<r) v_p(L_k(c))=h+min_a v_p(c_a).
For integer c, L_k is the log of the product of the actual normalized elements, so it measures exact depth of the product minus one.

## Proof

Write m_j=(1−ζ^j)^−1 for j≠0 mod n and m_0=0. Define additive circulants C_{k,a}=m_(a−k) and C2_{k,a}=m_(a−k)^2. Their rows indexed k=1,...,n can be identified with residues in natural order; in determinant formulas order both labels and rows by residues 1,...,n−1,0 (any simultaneous permutation leaves determinant unchanged). The vector v_l=(ζ^(la))_a is an eigenvector. The Fourier matrix is invertible over Z_p because n and differences of roots are units.

Eigenvalues of C are λ_l=∑_(j≠0) ζ^(lj)/(1−ζ^j). Pairing j,−j gives λ_0=(n−1)/2=s. Also λ_(l+1)−λ_l=−∑_(j≠0)ζ^(lj), hence λ_1=−s and λ_l=l−(n+1)/2 for 1≤l<n. The sole zero is at l*=s+1. All nonzero eigenvalues are ±1,...,±s, hence units; their product is (−1)^s(s!)².

For C2 write eigenvalues μ_l. Again μ_(l+1)−μ_l=−λ_l. We have μ_0=(n−1)(5−n)/12: indeed m_j+m_{−j}=1, m_j²=m_j−m_jm_{−j}, and ∑_(j≠0)m_jm_{−j}=(n²−1)/12. The latter identity follows from differentiating H(T)=(T^n−1)/(T−1)=∏_(j≠0)(T−ζ^j): H'(1)/H(1)=s, H''(1)/H(1)=(n−1)(n−2)/3, giving the same ∑m_j² and hence ∑m_jm_{−j}. Summing Δμ to l*=s+1 yields μ_l*=(n²−1)/24, a p-adic unit since p>n+1 and p≥7.

Normalize L rowwise by η_k, obtaining M_{k,a}=log(1+η_k m_(a−k))/η_k. The uniform Taylor expansion in Z_p gives
M=C−(u/2)diag(k) C2+O(u²)
entrywise. Indeed η_k=k u+O(u²); terms from log power j≥3 after dividing by η have valuation (j−1)h−v_p(j)≥2h for p≥7, h≥1. This establishes the error also for h=1.

Conjugate M by the Fourier basis. The constant term is diagonal λ_l with one zero. All but the missing row/column form an invertible block modulo p. The missing diagonal first-order coefficient is obtained by pairing the left vector (ζ^(−l*k)/n)_k with diag(k) C2 v_l*: it equals
−u μ_l*/(2n) ∑_(k=1)^n k = −u μ_l*(n+1)/4.
It is u times a unit. The Schur complement differs from this entry by O(u²), since both off-diagonal blocks are O(u). Thus det M/u ≡ −(−1)^s(s!)² μ_l*(n+1)/4 mod p^h, and v_p(det M)=h. Reduction modulo p has rank n−1; hence Smith exponents (0,...,0,h). Each η_k/u is a unit congruent to k mod p^h, so L=diag(η_k)M has Smith exponents (h,...,h,2h), and multiplying determinant leading coefficient by n! proves the displayed formula.

The mod-p kernel line is v_l*. Since gcd(l*,n)=1, its coordinates form all nth roots times a scalar, so none vanish and all distinct. Proper-column restriction is therefore injective mod p. For n=r prime, deleting row and column0 from C leaves an invertible square minor: the adjugate of C is the product of nonzero eigenvalues times the projection v_l* w_l*^T, where w has coordinates ζ^(−l*a)/r. The deleted principal cofactor equals (−1)^s(s!)²/r, a unit. Hence the restricted M is invertible over Z_p and congruent to that C minor modulo p^h. Multiplying row factors η_k/u≡k mod p^h yields the primitive determinant formula and Smith spectrum. Invertibility after removal of u gives the exact minimum valuation for any coefficient vector. On principal units, valuation of log equals valuation of unit minus one, establishing the stated interpretation.

## Scope

At a true depth-two native owner, the primitive profile has exact log-depth scale 2 at some coprime amplifier, while the full n-label profile may cancel to depth 4 in its one special Smith direction but no further without p-divisible coefficients. This is a local simultaneous rigidity theorem for genuine elements X^k−ζ^a and their cyclotomic anchors. It does not force an actual p owner to supply a shared profile with forbidden cancellation. In particular a single square owner's valuation h=2 remains compatible. No priority claim.