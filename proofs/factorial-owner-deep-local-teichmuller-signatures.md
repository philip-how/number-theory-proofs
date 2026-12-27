# Uniform deep local valuation bounds for actual factorial-owner cofactors

AI-assisted proof, 27 December 2026. Unconditional, elementary. Complementary to the polylogarithmic character signatures: here one directly controls high prime-power local residue depths of arbitrary actual cofactors, with adaptive rational comparisons. Not an unrestricted exterior square-owner exclusion.

## 1. Exact local relation

Fix a finite collection of nonzero integer shifts c. For n large, F=n!/c is an integer (possibly negative), with v_ℓ(F)=v_ℓ(n!)−v_ℓ(c). Let B be a positive integer supported on exterior primes >n, and suppose B^d divides S=n!+c, with d≥1 fixed. Put T=S/B^d. We allow polynomially bounded positive rational R=a/b, reduced. Then exactly
Z = (T/c) R^d = (1+F)(B/R)^(-d).
Write D=B/R as reduced positive rational A_0/B_0. For any odd prime ℓ with ℓ∤dA_0B_0, the quantity Z is an ℓ-adic unit and, for every integer k≤v_ℓ(F),
Z ≡ D^(-d) mod ℓ^k.                                     (1)
A common small prime dividing c is not an obstruction because T/c and F are interpreted as rational ℓ-adic quantities; integrality and the indicated depth hold for large n. If ℓ divides a or b, we either use the reduced D (ℓ must not divide its numerator or denominator), or skip such tests. All primitive rational residues are defined only at unit denominators.

Call a rational unit D Teichmuller modulo ℓ^k if D^(ℓ−1)≡1 mod ℓ^k, equivalently D is an ℓ^(k−1)-th power unit modulo ℓ^k. There are exactly ℓ−1 allowed residue classes in (Z/ℓ^k)^×: the roots of X^(ℓ−1)−1 mod ℓ lift uniquely at every depth because the derivative is a unit; equivalently the image under the ℓ^(k−1)-power map in the cyclic unit group is its order-(ℓ−1) subgroup. The finite principal-unit subgroup is an ℓ-group, so for ℓ∤d, (1) implies this condition for Z iff it holds for D.

More precisely, if v_ℓ(D^(ℓ−1)−1)<v_ℓ(F), then
v_ℓ(Z^(ℓ−1)−1)=v_ℓ(D^(ℓ−1)−1)                         (2)
because raising D^(ℓ−1) to −d preserves the principal-unit valuation (LTE or the binomial theorem, ℓ∤d), while the multiplicative correction (1+F)^(ℓ−1) is 1 modulo ℓ^v_ℓ(F). For R=1 and B=p an actual exterior p^d owner this is an exact relation between the cofactor valuation and Fermat-lift valuation of p. For a true singleton p², d=2, T squarefree, no cofactor representation or size bound is imposed.

## 2. Sparse individual high-depth local hits and actual transfer

Let X≤n≤2X and 0<δ<1/6, Y=X^δ, P=X^K with fixed K>0 (constant multiples allowed). For each odd test prime ℓ≤Y choose k_ℓ=min{k≥1:ℓ^k>2P²}. Define bad rationals as distinct reduced positive A_0/B_0 with A_0,B_0≤P and at least one test ℓ with ℓ∤A_0B_0 and A_0/B_0 Teichmuller mod ℓ^k_ℓ.

For each fixed test ℓ, reduction on unit fractions in this height box is injective modulo ℓ^k_ℓ: if A_0/B_0 and A_1/B_1 have identical residue, the nonzero cross-difference A_0 B_1−A_1 B_0 has absolute value at most 2P² and would be divisible by larger modulus. Therefore at most ℓ−1 distinct rationals in the entire height box are Teichmuller at the specified test depth. Union over ℓ≤Y gives O(Y²/log Y) bad rationals, by the ordinary prime number theorem (the elementary bound O(Y²) is sufficient).

Take all exterior primes p>X dividing a numerator or denominator of some bad rational. There are at most 2K+O(1) such distinct prime factors per rational. For each p>X the actual contact set {n in [X,2X], n<p: p|n!+c} has size O(X^(2/3)), uniformly across the fixed shift menu. Proof: for consecutive contacts distance h, their ratio gives ∏_(i=1)^h(n+i)≡1 mod p. This polynomial is monic degree h after subtracting 1, so has at most h roots mod p. With H≈X^(1/3), short successive starts total O(H²), long gaps total O(X/H), add first hit. Thus removing all actual rows with exterior contact to a prime in the bad-rational bank costs
O(X^(2/3+2δ)/log X)=o(X).
The bank is chosen before any actual row, cofactor or rational comparison is selected.

On every retained row, pick any actual B^d divisor and rational R such that D=B/R has reduced height≤P and retains an actual exterior prime p in its numerator or denominator, meaning p>n and p divides n!+c as well as the reduced numerator or denominator of D. A new exterior prime introduced solely by R need not be such a contact. This last condition holds in particular if R is supported on primes≤n and B>1. The rational D cannot be in the bad bank, hence for every odd ℓ≤Y with ℓ∤dA_0B_0,
v_ℓ(D^(ℓ−1)−1)<k_ℓ.
Since k_ℓ=O_K(log X/logℓ+1), and v_ℓ(F)≥floor(X/ℓ)−v_ℓ(c)≫k_ℓ uniformly for these ℓ (Y=X^δ with δ<1), exact relation (2) holds and gives
v_ℓ(((T/c)R^d)^(ℓ−1)−1)<k_ℓ.                           (3)
In particular no such normalized cofactor comparison can be an ℓ^(k_ℓ−1)-th power modulo ℓ^k_ℓ at any of these unit test primes.

For a single integer owner p≤P (R=1, B=p), one can use sharper k_ℓ=min{k≥1: ℓ^k>P}, because distinct positive integers ≤P are already injective. The same proof applies and shows
v_ℓ((T/c)^(ℓ−1)−1)=v_ℓ(p^(ℓ−1)−1)<k_ℓ
for every odd test ℓ≤Y with ℓ∤d, on density-one rows simultaneously for all such exterior p. This is a direct bound on valuations of arbitrary gigantic cofactors modulo high powers of small test primes; compared with the elementary size bound O((ℓ−1)log P/logℓ) for the owner's Fermat quotient numerator, the generic actual-row bound removes the factor ℓ. For test primes ℓ in a fixed positive power band [X^α,X^δ], the depth is bounded by an absolute constant depending on α,K, rather than growing with ℓ. The same conclusions hold for singleton exact p² owners (d=2).

## 3. Weighted deeper-bank alternative: partial-incidence larger sieve

One can extend the test bank to Y=X^δ, 0<δ<1/3, at the price of controlling a weighted proportion rather than excluding every individual deep test. Fix integer k≥2 and ρ∈(0,1]. Use all odd test primes ℓ≤Y, optionally omitting prime divisors of the fixed d. Define
w_ℓ=k logℓ/(ℓ−1),       W_tot=Σw_ℓ=(kδ+o(1)) log X
by the prime number theorem and partial summation (fixed finite omissions contribute O(k)). For a rational D of reduced positive height≤P, put W(D)=Σw_ℓ over just those unit tests ℓ where D^(ℓ−1)≡1 mod ℓ^k. The denominator condition is included: if ℓ divides its numerator or denominator the test does not contribute. Let E be the set of distinct rationals with W(D)≥ρ W_tot, M=#E, M_ℓ=#elements of E satisfying the unit test at ℓ.

Each ℓ allows at most ℓ−1 residue classes modulo ℓ^k. Cauchy gives at least M_ℓ²/[2(ℓ−1)]−M_ℓ/2 unordered colliding pairs of its satisfying rationals. This is valid only for unit denominators, as already included in M_ℓ; no assumption that denominators are units at other tests is needed. For every colliding pair, ℓ^k divides the nonzero integer cross-difference A_0 B_1−A_1 B_0, whose absolute value≤2P². Distinct test prime powers are coprime, so the weighted collision contribution of that pair over all tests (k logℓ per collision) is at most log(2P²). Summing and using Cauchy again with weights w_ℓ yields
M(M−1) log(2P²)/2
 ≥ (1/2)Σ w_ℓ M_ℓ² − (1/2)Σ k logℓ M_ℓ
 ≥ (ρ²W_tot M²)/2 − O(M kY),
because Σ w_ℓ M_ℓ=Σ_(D∈E)W(D)≥ρ W_tot M and Σ_(ℓ≤Y)logℓ≪Y.
If ρ² k δ>2K, it follows that #E ≪Y/logX for all large X; the strict excess controls the denominator. For the integer height box 1≤D≤P, ordinary differences have absolute size<P, giving the stronger threshold ρ² kδ>K.

The rational test normalization uses the same full W_tot for every D. If instead normalized to its unit-test subbank, the relative loss is uniformly o(1): for Z0=(log X)^2, the weight of all ℓ≤Z0 is O(k log Z0), and the weight of primes ℓ>Z0 dividing A_0B_0 is at most O(k log(P²)/Z0)=O(k/logX), since Σ_{ℓ|A_0B_0}logℓ≤2logP. Thus W_unit(D)=W_tot−o(W_tot). Omitting any fixed d-prime support has the same property. A desired bound on the unit-bank proportion follows with any fixed strict margin in ρ.

Remove rows with any actual exterior contact to any numerator/denominator prime p>X of E. There are O_K(1) such factors per rational, so the actual fiber bound from §2 gives O(X^(2/3+δ)/logX)=o(X) rows. On retained rows, every actual B^d divisor and adaptive rational R within the combined reduced height budget, retaining some actual exterior prime in the same sense as §2, obeys W(B/R)<ρ W_tot. For fixed k and all test primes, v_ℓ(F)≫k as before, and by (1), when ℓ∤d and ℓ∤A_0B_0, D Teichmuller iff Z Teichmuller. Therefore this is a uniform bound on the weighted fraction of small test primes where the actual normalized cofactor times R^d is an ℓ^(k−1)-th power mod ℓ^k. For a single integer square owner p, R=1, the improved integer height threshold applies.

By taking fixed k sufficiently large, the weighted allowed fraction ρ can be made arbitrarily small at any fixed δ<1/3 and polynomial height K. The bank and row removal are allowed to depend on the fixed k,ρ. The proof does not claim any nontrivial bound for k=1, when every unit is automatically Teichmuller, nor any statement about uncontrolled comparisons that cancel the entire exterior support. Although the tests constrain actual cofactors at genuine higher ℓ-adic depths, an arbitrary cofactor need not have large depth at many small primes. Consequently they impose necessary arithmetic restrictions only and do not exclude every fixed-shift singleton square owner.


## 4. Variable-depth bank with vanishing weighted fraction

Keep the same rational height box and fixed shift menu, but choose, for a fixed a>0,
k_ℓ=max(2,ceil(a log X/log ℓ)), with weight w_ℓ=k_ℓ logℓ/(ℓ−1).
Here δ∈(0,1/3) is fixed and Y=X^δ. Uniformly k_ℓ log ℓ=a log X+O(log ℓ), so by the ordinary Mertens prime sum and partial summation,
W_tot=Σ_(odd ℓ≤Y, ℓ∤d) w_ℓ=(a+o(1)) log X log log X,
and Σ k_ℓ logℓ≪Y. Indeed Σ_{ℓ≤Y} 1/(ℓ−1)=log log Y+O(1)=log log X+O_δ(1), while Σ logℓ/(ℓ−1)≪log Y; the error from rounding or max(2,...) is O(log X). The second bound follows from π(Y)≪Y/log Y. Fixed omitted tests contribute O(log X).

Define bad rationals by the same weighted score as in §3, but with threshold ρ_X W_tot, where ρ_X=b/√(log log X) and b>0 is fixed with a b²>2K. The weighted collision inequality is unchanged with variable k_ℓ: each collision costs k_ℓ logℓ, and the product of all colliding prime powers divides the nonzero cross-difference. Cauchy's inequality and the diagonal error O(MY) therefore give
M²(ρ_X² W_tot−log(2P²))≪M Y.
The coefficient is (ab²−2K+o(1))log X, positive for all sufficiently large X. Consequently M≪Y/log X, and the integer-box version holds when ab²>K.

The same actual-row transfer as in §3 removes O(X^(2/3+δ)/log X)=o(X) rows, uniformly for the fixed menu. Because k_ℓ≪log X/logℓ+1≪v_ℓ(n!/c) uniformly, the exact local identity applies at every test depth. Thus on each retained row, every allowable adaptive rational comparison retaining an actual exterior prime satisfies
Σ_{ℓ≤Y: Z^(ℓ−1)≡1 mod ℓ^{k_ℓ}} w_ℓ / W_tot < b/√(log log X),
where the sum is only over unit tests (and ℓ∤d), with Z=(T/c)R^d as before.

This also bounds the fraction normalized relative to the unit-test weight. For Z0=(log X)^2, the weights of all ℓ≤Z0 total O(log X log log log X), by the same prime reciprocal and log-weight sums. For ℓ>Z0 dividing the reduced numerator or denominator of D, each weight is O(log X/Z0), and there are at most O(log X/log Z0) such distinct primes by the height bound. Their combined weight is O((log X)^2/(Z0 log Z0))=o(1). Hence the excluded weight is o(W_tot) uniformly over the height box. The unit-test weighted fraction is O(1/√(log log X)).

In contrast to the fixed-depth statement, a single growing-depth bank gives a weighted proportion tending to zero. The proportion is weighted by k_ℓ log ℓ/(ℓ−1); no unweighted density claim is needed. As in the preceding sections, this is not an exclusion of arbitrary singleton square owners. 
