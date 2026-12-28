# Uniform full double-depth-plus-two Padé slope for every fixed depth e≥3

28 December 2026. AI-assisted research. Companion to the [full depth-two proof](shifted-power-depth-two-full-slope.md) and preceding maximal diagonal theorem. It replaces separate quadratic/quartic constructions and depth-three carry expansions with one mixed W-monomial for every e≥3. For fixed signed shifted powers and fixed rational residue sD=k b^m+r, D^e|b^n±a>0, integer b≥2, the limiting n/m is at least 2e+2. No conclusion for arbitrary residues.

Use notation and exact equations of the preceding [maximal Padé theorem](shifted-power-maximal-pade-low-carry-hankel.md). All cases except j=2 maximal diagonal already have slope ≥2e+2. Set X=b^m, κ=k/r, T=κX, l=e−1≥2, h=n−(2e+1)m, W=ε b^h/a, d0=(1+T)^e. Assume a fixed margin n≤(2e+2−δ)m on infinitely many hits. Then 0≤h<m, |W|≫k≫X^(e/(e+1)), k=o(X), all M_t fixed-denominator rational, and
 d0 M_t = W X^(2(l−t)) V_t(T) + κ^(2t+3) C_t(T),
 V_t(0)=1, C_t(0)=c_t, M_t∼−u_t κ^(t+2)/X^(t+1),
where u_t is the leading numerator coefficient, nonzero. These are the exact fixed Padé identities and estimates proved earlier.

Set t=l−2=e−3. The two products M_t M_l and M_(l−1)^2 have equal index sum t+l=2l−2. Their pure-W² terms in d0² share X^4, as does the pure-W² contribution of W M_t, since 2(l−t)=4. Choose λ,μ nonzero rational constants with λ c_t c_l+μ c_(l−1)^2=0. We need λ+μ ≠0; this holds because c_t c_l≠c_(l−1)^2.

Here is the explicit check using the earlier [residual coefficient formula](shifted-power-exact-double-depth-plus-two-pade.md#1-common-notation-and-residual-coefficients):
 |c_j| = U_j (e+2)_(j+1)/(j+3)_(j+1),
 U_j=binom(e+1,j+2)/binom(2j+2,j).
For 1≤j≤e−1 the consecutive ratio is
 |c_j/c_(j−1)| =
 j(e−j)(e+j+2)(j+2)/[(2j+2)^2(2j+1)(2j+3)].
At j=e−1 it is (e²−1)/(4e²(2e−1)); at j=e−2 it is e²(e−2)/[(e−1)^2(2e−3)(2e−1)]. Their latter/ former ratio =4 e^4(e−2)/[(e−1)^2(e²−1)(2e−3)]>1, since (e−1)^2(e²−1)<e^4 and 4(e−2)>2e−3 for e≥3. Thus magnitudes differ and the required choice exists.

Define
 P=λ M_t M_l+μ M_(l−1)^2−(λ+μ) W M_t.
Expand d0²P. The pure W² term is W² X⁴ times the polynomial λ V_t V_l+μ V_(l−1)^2−(λ+μ)d0 V_t, whose constant is zero; factor T=κX. Mixed terms all contain W and at least one κ (even for the W M_t term, its mixed part is W κ^(2t+3)d0 C_t). Pure-C terms are κ^(4l+2)[λ C_t C_l+μ C_(l−1)^2], whose constant is zero by design, hence factor T. Since X divisible by b^h, these three classes belong to k b^h times a fixed rational lattice. Therefore d0²P∈(k b^h/C)Z. At each prime dividing b, d0 is a unit for sufficiently large m (κ has fixed denominator); at primes not dividing b, d0 is a unit whenever v_p(k)>v_p(r), and otherwise the valuation of k lost is bounded by fixed r and the fixed denominator of P. Thus P∈(k b^h/C')Z, even when k and b share factors. This is the exact product modulus, not merely an lcm.

Finally the mixed W term dominates. Both quadratic terms have size O(k^(2l+2)/X^(2l)) by index sum 2l−2. For the W M_t term, size ≍|W| k^l/X^(l−1) (t+2=l), so their ratio is O(k^(l+2)/(|W|X^(l+1)))=o(1). Because λ+μ≠0 and u_t≠0, P∼−(λ+μ) W M_t is nonzero. The fixed-lattice lower bound gives |P|≫k|W|. The upper bound O(|W| k^l/X^(l−1)) implies k^(l−1)≫X^(l−1), so k≫X, contrary to k=o(X). This proves the full limiting slope for every fixed e≥3. Together with the [separate elementary residual proof for e=2](shifted-power-depth-two-full-slope.md), every fixed e≥2 reaches 2e+2. Only the earlier classical Subspace-theorem admission is ineffective; the new cancellation is exact. No arbitrary-residue or moving-depth claim.
