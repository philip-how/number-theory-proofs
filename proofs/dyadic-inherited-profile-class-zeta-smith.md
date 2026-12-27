# Actual inherited-orientation logarithm Smith spectrum and class/zeta factors

AI-assisted partial result, 27 December 2026. Internally checked by a separate proof pass. Refines the [additive-label amplified logarithm theorem](dyadic-amplified-cyclotomic-log-smith.md) by tracking the same inherited native prime orientation under exponent multiplication. The new determinant relates exact local profile rank to arithmetic invariants of the rank cyclotomic field. It does not assert these invariants are prime to an actual owner, and does not rule out a singleton.

## Setup and arithmetic conditions

Let r≥5 odd prime, P a power of 2, p actual native prime ord_p2=2Pr, X=−2^P, ζ∈Z_p unique primitive rth root congruent X modp. Put h=v_p(X−ζ)=v_p(2^(Pr)+1), u=X/ζ−1, η_k=(1+u)^k−1 for k=1,...,r−1. We have p≥2r+1, v_p(u)=v_p(η_k)=h. Work globally in F=Qζ_r and at the selected p-adic embedding. For b∈F_r\{1}, define the actual normalized amplified element
G_(k,b)=(X^k−ζ^(kb))/(ζ^k−ζ^(kb)) = 1+η_k/(1−ζ^(k(b−1))).
The owner label b=1 is omitted; b=0 is included, so the r−1 labels correspond via j=b−1 to F_r^×. This reindexing makes inherited orientations constant: if q is any native factor of X^r−1 and a degree-one prime above q satisfies X≡ζ^b mod q, then X^k≡ζ^(kb), and its depth stays exactly v_q(X−ζ^b) since q>r>k. Anchors have support only over r.

For a vector shared across all k, define log matrix L× with entries log G_(k,b). Put s=(r−1)/2, d=s−1=(r−3)/2, a=s+1=(r+1)/2. Let H^-=h(Qζ_r)/h(Qζ_r^+) be the relative class number, and Z^+=ζ_(Qζ_r^+)(−1)/ζ_Q(−1) the rational zeta special-value ratio. These are constants of the rank field, not assumed independent of the actual p.

**Theorem.** If p∤H^- and v_p(Z^+)=0, the Smith exponents of L× over Z_p are exactly h with multiplicity a, 2h with multiplicity d. More generally, an explicit determinant leading coefficient for M×=diag(η_k)^(-1)L× has the shape
det M× = u^d D + O(u^(d+1)),
where D is nonzero, integral at p, and v_p(D)=v_p(H^-)+v_p(Z^+).
In particular if this sum<h, then v_p(det L×)=(r−1+d)h+v_p(H^-)+v_p(Z^+). This identifies exact class/zeta arithmetic obstructions to the clean unit first-order spectrum; no claim that they cannot occur.

For the genuinely inherited-pruned ratios
Q_(k,b)=G_(k,b)/G_(1,b)
=[(X^k−ζ^(kb))/(X−ζ^b)] [(ζ−ζ^b)/(ζ^k−ζ^(kb))], k=2,...,r−1,
the numerator quotient is an algebraic integer from the geometric identity and has no inherited native factor q at any oriented q-place of the base X^r−1 (if it is the b-place, use LTE; at other q-places, numerator and denominator are both units because k coprime r). The anchors are units away from r. Under the same good arithmetic condition, the rectangular logarithm matrix of these Q elements has full row rank r−2 with exact Smith exponents h repeated a times and 2h repeated d−1=(r−5)/2 times, plus a one-dimensional kernel over Q_p. Thus actual new amplified cofactor-bank profiles have this explicit local depth spectrum. No claim the kernel vector has small coefficients or arises in the original single row.

## Proof of the square spectrum

As previous additive theorem, write m_j=(1−ζ^j)^−1 for j≠0, m_0=0. Multiplicative Hankel matrices C and C2 have entries m_(kj), m_(kj)^2, with k,j∈F_r^×. The normalized matrix
M×=C−(u/2)diag(k)C2+O(u²)
entrywise follows from η_k=ku+O(u²) and log Taylor; p≥11 ensures all terms j≥3 after dividing η have valuation at least 2h.

Work in an unramified p-adic extension containing all (r−1)th roots of unity (p∤r−1), with character basis vχ(j)=χ(j). Transformation matrices are integral invertible by character orthogonality. Then C vχ=Aχ v_(χ^-1) and C2 vχ=Bχ v_(χ^-1), where
Aχ=∑_(j≠0)χ(j)m_j, Bχ=∑_(j≠0)χ(j)m_j².
For χ trivial Aχ=s; for even nontrivial χ, Aχ=0 by m_j+m_−j=1. For odd χ,
Aχ=−τ(χ) B_(1,χ^-1),
where τ(χ)=∑χ(j)ζ^j and B_(1,χ)=(1/r)∑ j χ(j). For even nontrivial χ,
Bχ=−τ(χ) B_(2,χ^-1)/2,
with B_(2,χ)=(1/r)∑j²χ(j), since ∑χ=∑jχ=0 in that case.

For completeness these formulas follow from the additive Fourier eigenvalues of m_j and m_j² in the previous theorem. For m_j, λ_0=s, λ_l=l−(r+1)/2 for 1≤l<r. Fourier inversion gives m_j=(1/r)∑ λ_l ζ^(−lj). For nontrivial χ, summing with χ(j) uses ∑χ(j)ζ^(−lj)=χ(−l)^−1τ(χ) for l≠0 and zero for l=0. Thus Aχ=χ(−1)^−1τ(χ)B_(1,χ^-1); the even first Bernoulli is zero. For squared entries the Fourier eigenvalues satisfy μ_(l+1)−μ_l=−λ_l, hence for l≥1 μ_l is a constant minus l²/2 plus (r+2)l/2. For even nontriv χ, constant and linear sums vanish, giving the displayed Bχ.

All τ(χ) are p-units because τ(χ)τ(χ^-1)=χ(−1)r. The classical relative class number formula for prime conductor gives H^-=2r∏_(χ odd)(−B_(1,χ)/2), and Artin factorization gives Z^+=∏_(χ even nontriv)L(−1,χ)=∏(−B_(2,χ)/2). Both products nonzero (Dirichlet functional equation and nonvanishing L-values at positive integers, or class/zeta formulas). Thus the product of Aχ over the a characters consisting of trivial plus odd has p-valuation v_p(H^-), and the product of Bχ over d even nontriv characters has valuation v_p(Z^+). Standard relative class number formula reference: Washington, Introduction to Cyclotomic Fields, ch. 4 (the general unit index is 1 or 2 and inconsequential here). No K-theory input needed.

Order character basis so first a directions are trivial and odd, last d directions even nontrivial; the constant C is an invertible characteristic-zero block of size a (multiplicative inversion permutation included), bottom block zero. The first-order perturbation on the lower kernel/cokernel block is particularly simple: C2 maps an even character to its even inverse. Multiplication by the positive representative k, projected onto the even subspace, equals multiplication by r/2 there, because (k+(r−k))/2=r/2. The resulting vector still has no trivial component. Thus the bottom block first-order is −r u/4 times the corresponding Bχ diagonal with permutation.

Factor u from the last d rows in the character-basis matrix. Constant term of the factored matrix is block lower triangular; top-right zero; top-left as above, bottom-right −r/4 times Bχ diagonal with inversion. Its determinant D is (up to a p-adic unit of sign/convention only) the product of the Aχ over trivial+odd and (−r/4)^d times product of Bχ over even nontriv. This proves leading coefficient formula and valuation, regardless of whether these factors are units. If their product is a unit, M× modp has rank a, and after factoring u the determinant is unit. All d remaining Smith exponents are at least h (eliminate the invertible top-left block; lower rows O(u)); their sum exactly dh. Thus all equal h. Multiplying each row by η_k of valuation h adds h to every exponent, proving L× spectrum. Passing from unramified coefficient extension to Z_p leaves Smith valuations unchanged. If v_p(D)<h, the determinant error cannot cancel leading coefficient, proving the other valuation formula.

## Pruned logarithm matrix

L×/u has image lattice I⊂Z_p^(r−1) of Smith type (0^a,h^d) under good condition. Modulo p its image is diag(k) times the span of trivial and odd character vectors (since η_k/u≡k). The constant vector 1 is not in this image modp: otherwise (1/k)_k would belong to odd+constant, requiring its even pair sums 1/k+1/(r−k)=r/[k(r−k)] to be constant. At k=1,2 these differ because r≥5 and p>2r, with denominator units and r−3 nonzero modulo p.

The row-difference map v↦(v_k−v_1)_(k≥2) is quotient by the primitive constant vector. Since that vector is outside I modp, its class in Z_p^(r−1)/I≅(Z/p^h)^d has order p^h and is primitive there. Quotienting by it removes exactly one cyclic p^h factor. The resulting full-rank image in Z_p^(r−2) therefore has Smith type (0^a,h^(d−1)); multiply back by u to get claimed logarithm spectrum of Q elements. The actual inherited-prime cancellation asserted above follows from factorization and LTE, including other q-places by invertibility of k modulo r.

## Arithmetic bound on the exceptional class/zeta branch
If the p-unit condition fails at an actual native p, then for some nontrivial character χ mod r of exact order m|r−1, either r B_(1,χ)=∑ aχ(a) (odd χ) or r B_(2,χ)=∑ a²χ(a) (even nontrivial χ) belongs to a prime above p in Qζ_m. Indeed every factor is integral at p since p∤2r, and the product formulas prove that a failure requires at least one p-divisible factor at the chosen p-adic embedding. These numerators are nonzero algebraic integers. Each conjugate of the first has modulus<r² and of the second modulus<r³. Since p∤m, the residue degree of the prime over p in Qζ_m is f=ord_m(p). Therefore its absolute norm is divisible by p^f, giving the unconditional necessary inequality

f log p < (j+1) φ(m) log r ≤ 3φ(m) log r (j=1 or2).

In particular, for an exponential-height actual owner with log p≥η r, η>0 fixed, failure of the good class/zeta condition forces a divisor m|r−1 with m≥φ(m)>η r/(3log r) and f=ord_m(p)<3log r/η. Writing the true coindex t=(p−1)/(2Pr), since r≡1 modm this means ord_m(1+2Pt)<3log r/η. This is a definite large-divisor/small-order constraint on the actual coindex in the exceptional branch. It does not prove such a branch is impossible; the good-condition branch itself also permits h=2.
