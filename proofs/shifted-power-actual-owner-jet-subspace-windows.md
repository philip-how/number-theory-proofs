# Two-variable jet Subspace theorem: larger actual shifted-power owner windows

Fix integers A≥2, k≥3 and signed c≠0, a fixed positive real algebraic ratio r, and ε>0. Then for all sufficiently large n there is no actual positive integer B with B^(k−1)|A^n+c and J=(A^n+c)/B^(k−1)>0 satisfying
    |J−rB|≤C B^(1−1/k−ε).
Equivalently after changing the constant, no actual B lies within O((A^n/r)^((1−1/k−ε)/k)) of (A^n/r)^(1/k). This is for ε<1−1/k (larger ε follows from a smaller positive ε). For k=3, the exponent is 2/3−ε. This extends both the 1/2 rational and 1/3 algebraic-irrational first-degree window results, using higher-degree jets and Siegel to remove the resulting exceptional curves. No primality is needed.

## 1. Exact surface and two small parameters

Suppose an infinite counterexample sequence exists, pass to n=km+t with fixed t∈{0,…,k−1}, and put Y=A^m, C_0=A^t, α=(C_0/r)^(1/k). Set θ=1−1/k−ε, λ=1−θ>1/k. By the actual equality B^(k−1)J=C_0Y^k+c, B→∞ and B∼αY. More precisely
    B/Y−α=O(Y^(−λ)),
by mean-value comparison with rB^k, since J−rB=O(B^θ), plus the fixed c contribution. Set v=B/Y−α, z=Y^(-1). Then
    B/Y=α+v,      J/Y=(C_0+c z^k)/(α+v)^(k−1),
    |v|=O(Y^(-λ)), |z|=Y^(-1).
Both normalized coordinates have analytic expansions near v=z=0 with algebraic coefficients. We may decrease λ slightly to be rational while still λ>1/k.

## 2. Monomial vector and nonarchimedean weight

For a fixed large positive integer D≥k consider the vector of all monomials B^i J^l Y^u of total degree i+l+u≤D except those divisible by B^(k−1)J (i≥k−1,l≥1). The omitted monomials can be reduced by the exact equation; the retained monomials are linearly independent as functions on the surface over Q and over the algebraic closure. Indeed the single defining polynomial B^(k−1)J−C_0Y^k−c has leading monomial B^(k−1)J in lexicographic order with B first, and any nonzero multiple has leading monomial divisible by that monomial. The surface is irreducible: it is linear in J with coprime coefficient B^(k−1) and constant C_0Y^k+c in the UFD Qbar[B,Y], hence irreducible. Thus any nonzero linear form on the retained monomials defines a proper closed subset of the surface.

Let N_D be the number of retained monomials, and U_D the sum of their Y exponents u. Counting all triples of total degree≤D, or all monomials of degree D in four variables including a homogenizing variable, gives exactly
    N_D=binom(D+3,3)−binom(D−k+3,3)=(k/2)D²+O_k(D),
    U_D=(D/4)binom(D+3,3)−((D−k)/4)binom(D−k+3,3)
       =(k/6)D³+O_k(D²).
At each finite p|A take the N_D coordinate forms on this vector. Their product over p|A is at most Y^(−U_D), since B,J are integers and each coordinate contributes |Y|_p^u. The vector includes constant 1, hence is primitive; max absolute coordinate is asymptotic in order Y^D (contains Y^D and all B,J,Y comparable to Y).

## 3. Archimedean weighted Taylor jets

Normalize each retained monomial by Y^D. With s=D−i−l−u≥0 the resulting analytic function is
    f_{i,l,u}(v,z)=z^s (α+v)^(i−(k−1)l)(C_0+c z^k)^l.
All coefficients are algebraic; at fixed D all these series converge absolutely in a common neighborhood of (0,0). Give Taylor monomial v^h z^b weight λ h+b for integers h,b≥0. List the multiset of all these weights in increasing order w_1,w_2,… (equal weights counted once per monomial, λ rational selected only for convenience).
For each i=1,…,N_D there are at most i−1 Taylor monomials of weight strictly below w_i. Hence the linear subspace of coefficient combinations of the N_D functions cancelling all such low-weight Taylor coefficients has dimension at least N_D−i+1. Over the number field of the algebraic coefficients, choose N_D linearly independent coefficient vectors, one with all Taylor terms of weight <w_i cancelled for each i. This can be done in descending order of i: at step i the space has dimension ≥N_D−i+1, while only N_D−i independent vectors have been chosen. These coefficient vectors define independent algebraic linear forms on the original monomial vector (at infinity).

For a fixed analytic series all of whose terms have weight ≥w_i, evaluation at v=O(Y^−λ), z=Y^−1 is O(Y^−w_i). This follows by absolute convergence on a fixed polydisk and factoring out Y^−w_i; the finitely many forms are fixed once D has been fixed. Thus the product of archimedean linear forms on the integer vector is O(Y^(D N_D−Σ_{i≤N_D} w_i)).

The lattice count
    #{(h,b)≥0:λ h+b≤W}=W²/(2λ)+O_λ(W+1)
gives w_i=√(2λ i)+O_λ(1) by inversion and hence
    Σ_{i≤N}w_i=(2/3)√(2λ)N^(3/2)+O_λ(N).
Using the preceding N_D,U_D asymptotics, the complete S-adic product is bounded by O(Y^E_D), where
    E_D=D N_D−U_D−Σ_{i≤N_D}w_i
       = (k/3)(1−√(λ k))D³+O_{k,λ}(D²).
Since λ k>1, choose a large but fixed D with E_D<0. Therefore the combined product of independent algebraic forms at infinity and coordinate forms at each p|A has a strict power saving in the height of the primitive integer vector. The S-adic Subspace Theorem gives finitely many proper rational linear subspaces containing all sufficiently late vectors. If a form vanishes exactly, its rational zero set is likewise a proper rational subspace and causes no difficulty.

## 4. Elimination of all exceptional curves by Siegel

An infinite subsequence lies in a fixed proper rational hyperplane, hence on a nonzero polynomial relation in the retained monomials. Its polynomial does not vanish identically on the surface by the monomial-basis argument. Its intersection with the irreducible surface has dimension at most one. Passing to a geometrically irreducible curve component over a finite number field, there are infinitely many points of our sequence on this curve (zero-dimensional components have only finitely many points).

On the affine open with Y invertible, the variables B,J,Y,Y^(-1) are all S-integral for the fixed finite set of primes over A (enlarge the finite set to handle the chosen number field and affine model). By Siegel's theorem on integral points, an irreducible curve admitting infinitely many such S-integral points has geometric genus zero and at most two points at infinity on its smooth projective normalization. This applies to singular affine curves too, either by the standard normalization formulation or using the finite normalization morphism and enlarging S. The function Y is nonconstant since it tends to infinity, and both Y and 1/Y are regular on the affine curve. Thus at least one point above Y=0 and one above Y=∞ are at infinity, hence there are exactly two boundary points. Over the algebraic closure choose a coordinate T on the genus-zero normalization with those two points 0 and ∞. The function Y has zeros and poles only there, so Y=η T^d with η≠0, d≥1. The functions B,J are regular outside those two points, hence Laurent polynomials in T.

Their identity becomes
    B(T)^(k−1) J(T)=C_0 η^k T^(dk)+c.
The right-hand side has only simple roots in the punctured affine line because c≠0 and characteristic zero. At any nonzero finite zero of B, the left side would have zero order at least k−1≥2, since J has no pole there. Consequently B has no zero in the punctured line, and a nonzero Laurent polynomial with that property must be a monomial B=β T^b, β≠0. Along the infinite actual sequence Y→∞, hence |T|→∞, and B∼αY. Therefore b=d, so B=(β/η)Y exactly on the curve. Since actual B,Y are positive integers, β/η is a fixed positive rational. Write it ρ. Then A^n=C_0Y^k=C_0ρ^(−k)B^k. Clearing the fixed denominator of C_0ρ^(−k) shows B^(k−1) divides a fixed nonzero integer multiple of c, contradicting B→∞. All exceptional curves are ruled out.

## Scope and references

Classical inputs are the S-adic Subspace Theorem and Siegel's theorem for S-integral points; no effectiveness is claimed. The proof uses only genuine actual B and J. The root-centered alternative follows from differentiation of J=(A^n+c)/B^(k−1) near B=(A^n/r)^(1/k), whose derivative there tends to −(k−1)r; conversely the cofactor window implies that B and the center differ by O(B^θ). This is a stronger thin algebraic-ratio exclusion, not a generic singleton exclusion or squarefree-infinitude statement.


## Weighted-degree extension: arbitrary removed depth e and cofactor degree j

The same argument proves the more general theorem: fix A≥2, c≠0, integers e≥2,j≥1, k=e+j, positive algebraic real r. For any θ<e/k no sufficiently late actual B^e|A^n+c, J=(A^n+c)/B^e>0 can satisfy |J−rB^j|≤C B^(j−1+θ). Equivalently |B−(A^n/r)^(1/k)|≤C'(A^n/r)^(θ/k) is excluded for every fixed C'>0 (with a harmless change of constants), since monotonicity and the mean-value theorem near the positive root compare these two windows. It is enough to take 0<θ<e/k. Put k=e+j, λ=1−θ>j/k. On a counterexample subsequence n=km+t, Y=A^m, α=(A^t/r)^(1/k), B∼αY, B/Y−α=O(Y^−λ), z=Y^-1, and J/Y^j=(A^t+c z^k)/(α+v)^e.

Use all monomials B^i J^l Y^u of WEIGHTED degree i+j l+u≤D, except i≥e and l≥1. They are a basis of independent functions for the same leading-monomial reason with B^e J, and include 1,Y^D. Count the l=0 monomials (binom(D+2,2)) and those l≥1 with i=0,…,e−1, each contributing D−i−j l+1 allowable u for l≤floor((D−i)/j). Summing this arithmetic progression gives N_D=(1/2+e/(2j))D²+O(D)=kD²/(2j)+O(D). For the sum of u exponents, the l=0 contribution is binom(D+2,3)∼D³/6; for each i<e and l≥1 the contribution is (D−i−jl)(D−i−jl+1)/2, whose sum over l is D³/(6j)+O(D²). Thus U_D=kD³/(6j)+O(D²). Here j is fixed. At infinity max |monomials|≍Y^D and the normalized analytic functions are now z^s(α+v)^(i−e l)(A^t+c z^k)^l with s=D−i−j l−u. The identical weighted Taylor-jet dimension count yields Σw_i=(2/3)√(2λ)N_D^(3/2)+O(N_D). Complete S-adic product exponent is consequently
    E_D= D N_D−U_D−Σw_i = [k/(3j)](1−√(λ k/j))D³+O(D²)<0
for sufficiently large fixed D. Subspace theorem gives a proper polynomial relation. The exceptional-curve proof uses B^e J=A^tY^k+c, e≥2, exactly as above: Siegel forces two boundary points, Y=ηT^d and B=βT^b monomial by simple roots, B∼αY implies b=d, and the fixed rational B/Y contradicts the exterior e-power divisibility. The r irrational/rational cases are both covered. In particular if the actual cofactor has any fixed number j of factors Q_i=r_i B+O(B^θ), r_i fixed positive algebraic numbers, then J=∏Q_i=r B^j+O(B^(j−1+θ)), so the theorem applies for θ<e/(e+j) without any independence condition on the ratios. This supersedes the earlier low-degree cluster theorem for such equal widths; it does not treat arbitrary large unstructured cofactor deviations or generic isolated owners.


## Rational-power cofactor exponents

More generally let the leading cofactor power be a fixed positive rational β=s/t with s,t positive coprime integers (rather than necessarily an integer j). For fixed e≥2 and any θ<e/(e+β), no late actual B^e|A^n+c can have |J−rB^β|≤C B^(β−1+θ). Put k=et+s and choose n=km+v_0, Y=A^m. The positive root center is B∼αY^t with α=(A^{v_0}/r)^(t/k). By the same mean-value estimate B/Y^t−α=O(Y^−λ), λ=t(1−θ)>ts/k. We now assign weights B:t,J:s,Y:1,X0:1; relation degree k. Retain monomials B^iJ^lY^u of weight ti+sl+u≤D excluding i≥e,l≥1. Count l=0 by summing D−ti+1 over i≤D/t, leading D²/(2t), and l≥1 with i<e leading e D²/(2s). Thus N_D=kD²/(2ts)+O(D), U_D=kD³/(6ts)+O(D²). Normalized analytic functions become z^h(α+v)^(i−e l)(A^{v_0}+c z^k)^l with h=D−ti−sl−u. Same Taylor count gives
    E_D=[k/(3ts)](1−√(λ k/(ts)))D³+O(D²)<0.
The Subspace/Siegel part is unchanged except B∼α Y^t, so B=β_0 T^b and Y=η T^d imply b=td and B=ρY^t with fixed rational ρ (actual integer ratio). Then A^n=A^{v_0}Y^k and (A^n)^t=A^{tv_0}ρ^(−k) B^k. As B^e|A^n+c, also B^e| (A^n)^t−(−c)^t, by factoring powers. Clearing the fixed rational coefficient of B^k, with k≥e, forces B^e to divide a fixed nonzero integer multiple of c^t, contradiction. This avoids any assumption that fractional powers of the rational ρ are rational. The equivalent root window is around (A^n/r)^(1/(e+β)) of width O(B^θ). This rational-exponent extension is for fixed β; all thresholds can be ineffective.


Classical references: H. P. Schlickewei, *The p-adic Thue–Siegel–Roth–Schmidt theorem* (1977); see the exact rational-vector statement in [Evertse's p-adic Subspace Theorem notes, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf). For the S-integral form of Siegel's theorem, see the formulation and discussion in [Bilu, Fuchs, Luca and Pintér, *Combinatorial Diophantine equations and a refinement of a theorem on separated variables equations*, §3](https://real.mtak.hu/10012/1/dectcf50305.pdf) and [Integral points on curves (2022)](https://link.springer.com/article/10.1007/s00209-022-03030-7). No priority or effectiveness claim is made.
