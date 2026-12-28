# Doubling sign lattices: exact Wieferich pivot and complete irregular progressions

28 December 2026 research draft. AI-assisted. This is a structural theorem for arbitrary actual native owners and arbitrary high residual index or depth, not a generic exclusion. It separates the single base-two depth defect from all unrelated irregular-character defects in a natural integer matrix.

## 1. Exact sign-matrix Smith spectrum

Let p be an odd prime, d=ord_p(2)=2N even, t=(p−1)/d and h=v_p(2^d−1). Thus p is an actual native depth-h divisor of 2^N+1 (p∤N). For x in F_p^× let r(x) be its least positive representative and define s(x)=1 if r(x)<p/2, −1 otherwise. Form the (p−1)×N integer matrix
M_{x,j}=s(2^j x), 0≤j<N.
Let ω(x) be the Teichmüller lift of x in Z_p, and for odd 1≤k≤p−2 put
F_k=Σ_{x=1}^{p−1} s(x)ω(x)^k,   T_k=Σ_{x=1}^{p−1} xω(x)^k.
Use v_p(0)=+∞. The p-primary Smith exponents of M, including unit pivots, are indexed by odd residue classes l mod d and exactly equal
e_l=min_{1≤k≤p−2, k≡l mod d} v_p(F_k).                 (1)
The special l=−1 has e_{−1}=h−1. For l≠−1,
e_l=min_{k≡l mod d} (v_p(T_k)−1).
In particular its reduction loses rank in that non-special mode iff the whole t-element arithmetic progression of ordinary Bernoulli numbers B_{k+1}, k≡l mod d, vanishes modulo p. If i(p) is the usual number of irregular Bernoulli indices 2≤k≤p−3, k even, then
N−rank_Fp(M)=1_{h≥2}+#{non-special l whose entire progression is irregular}
≤1_{h≥2}+floor(i(p)/t).                              (2)
Thus if t>i(p), the only possible defect is a single exact pivot p^{h−1}; no other p-primary invariant exists. For a regular p this applies to every even order. This is valid at arbitrary p, N, t, h, without any cofactor profile, nor assuming the owner is the sole repeat.

**Proof.** Apply the full multiplicative Fourier transform to rows. Its entries are ω(x)^k, and its inverse is the inverse character matrix divided by p−1, so both are over Z_p. For transformed row k and column j, substitution y=2^j x gives ω(2)^{−jk} F_k. The even k rows vanish by s(−x)=−s(x). For odd k, the values z_l=ω(2)^{−l} for l odd mod d are N distinct p-adic roots of z^N=−1; the Vandermonde matrix with rows (1,z_l,...,z_l^{N−1}) has determinant a p-adic unit. Right multiply by its inverse. Every transformed row is then all zero except the coordinate l=k mod d, where it equals F_k. Elementary row operations on each block give (1).

Write r(2x)=2x−p b(x) where b(x)=1 for x>p/2 and zero otherwise. If U_k=Σ_{x>p/2}ω(x)^k, substitution in T_k gives T_k=ω(2)^k(2T_k−pU_k). Since Σω(x)^k=0 for odd k, F_k=−2U_k, hence the exact p-adic formula
F_k=−2(2−ω(2)^{−k})T_k/p.                           (3)
For k≡−1 mod d the first factor in parentheses is 2−ω(2) and has valuation h: factor 2^d−ω(2)^d=2^d−1 with p-unit complementary factor, since d is prime to p. Here k=p−2 lies in the group and T_{p−2}≡−1 modp, so minimum precisely h−1. For all other l, the factor in parentheses is a p-adic unit and T_k≡Σx^{k+1}=0 modp. This gives the announced formula.

For completeness the Bernoulli comparison T_k/p≡B_{k+1}/(k+1) modp for k odd 1≤k≤p−4 is elementary. Put m=k+1, choose integer a prime to p with a^m≠1 modp, and write r(ax)=ax−p c(x), c(x)=floor(ax/p). The same permutation identity yields
(a^m−1) T_k/p≡a^{m−1}Σ c(x)x^{m−1} modp.
On the other hand expand r(ax)^m modulo p² and sum; permutation gives
(a^m−1) (Σ x^m)/p≡m a^{m−1}Σ c(x)x^{m−1} modp.
Thus T_k/p≡(1/m) Σx^m/p≡B_m/m modp by Faulhaber's formula. Here 2≤m≤p−3 even, all needed denominators are p-units (Bernoulli von Staudt–Clausen or elementary recurrence for indices<p−1), and the same holds for m. No higher-index Kummer congruence is required. All non-special residue classes have exactly t such admissible indices, disjoint across l. Counting gives (2).

## 2. Exact full matrix determinant, and why it does not force owner absence

Take the square sign matrix C_{x,y}=s(xy) with x,y choosing one representative of each pair ± in F_p^×, dimension M0=(p−1)/2. Since s is odd, changing representatives just changes row/column signs. Over C the odd character transform diagonalizes it up to a permutation; the absolute eigenvalue product equals ∏_{χ odd}|F_χ/2|. The same exact algebraic substitution as (3) holds for complex multiplicative characters. Since 2 has even order d=2N, the multiset χ(2) among odd χ consists of the N roots of X^N=−1, each repeated t times. Consequently
|det C|=(2^N+1)^t ∏_{χ odd}|Σ_{x=1}^{p−1} xχ(x)/p|.
The classical relative cyclotomic class number formula gives
|det C|=2^{M0−1}(2^N+1)^t h_p^−/p,
where h_p^− is the relative class number of Q(ζ_p). This identity is consistent with the sign convention because only absolute values occur. It shows the special depth contribution is a genuine global integral determinant factor (at h≥2 the exponent contribution is th−1) but class-number factors are nonnegative and do not contradict it. This full determinant is a classical type of sign/Maillet determinant; no novelty claim for that formula by itself. It cannot exclude an arbitrary W owner from its size, since Hadamard grows much faster than the relevant depth-two factor.

## 3. Exact actual doubling-coset identity

For any multiplicative coset Hx of H=<2> modulo p, with least positive residues u, telescope the map r→2r−p b(r). Exactly the successors of carrying steps are the odd residues (p odd), thus
2^d=∏_{u∈Hx, u odd} (1+p/u).                         (4)
This is a rational equality, not just a p-adic congruence. For even d each coset has d/2 odd and d/2 even residues (paired by negation). The p-adic logarithm gives an equal-depth expansion on every coset. At h≥2 every odd-residue inverse sum Σ_{u odd in Hx}1/u is zero modp; (1)–(3) explain precisely the associated sign-matrix defect and distinguish it from Bernoulli irregularity. It is not independent evidence of rarity.

## 4. Exact finite tests and scope

Companion checker [`fermat-doubling-sign-smith.py`](../checks/fermat-doubling-sign-smith.py) verifies Fourier identities and Bernoulli congruences, independently checks modular rank, and verifies full p-primary Smith valuation via unit elimination whenever all nonunit pivots are exactly of depth one.

The real singleton native owner p=1093, N=182, d=364, h=2, coindex t=3 has irregularity index 0 by exact finite Bernoulli recurrence. Its matrix has 181 unit pivots and one pivot of exact valuation 1. Its known actual factorization is 2^182+1=5·29·53·113·157·1093²·1613·4733·8861085190774909·556338525912325157, with no other repeated factor. The sign matrix therefore demonstrates a concrete actual singleton with only the special defect; any strategy trying to force additional defects solely from h=2 fails on this genuine row. Ordinary p=37, d=36, h=1 gives one non-special defect from B_32 and no base-two defect, so rank loss alone is not equivalent to W without the character separation. For p=157, d=52, t=3, the irregular indices 62,110 are not complete progression classes and the sign matrix has no defect.

Neither result excludes arbitrary intermediate native square owners or proves either fixed-shift case of #1102. The new contribution is the exact compressed Smith decomposition and the complete-irregular-progression formula, not the older digit-cycle identity itself.


## 5. Exact row-ideal bridge to the actual native square depth

Reverse the order of columns and interpret each row as the sign polynomial
S_x(X)=Σ_{j=0}^{N−1}s(2^j x)X^{N−1−j} in R=Z[X]/(X^N+1).
Its integer span I is an ideal of R, since X S_x=S_{2x} in R (the terminal sign is s(2^N x)=s(−x)=−s(x)). Write A=2^N+1 and K=A/p. The unsigned binary prefix with bits b_j=(1−s(2^j x))/2 is the integer floor(2^N x/p)=Kx−1, because 1≤x<p and 2^N=pK−1. Hence exactly
S_x(2)=K(p−2x).
At x=(p−1)/2, S_x(2)=K. Consequently
R/(I,X−2) ≅ Z/K.                                      (5)
This is an all-prime equality, for any actual owner: the rational evaluation quotient loses precisely one p-factor and preserves every other prime depth.

Over Z_p the ring R_p splits as the product of N copies of Z_p (X^N+1 has N simple roots, all Teichmüller roots). Under this evaluation decomposition, reversing the sign coordinates means the special Fourier mode l=−1 corresponds exactly to the component X=ω(2): indeed summing the transformed row against ω(2)^{N−1−j} annihilates all k not congruent −1 mod d by a geometric sum, and gives the special mode multiplied by a unit N otherwise. Thus the ideals of these components are precisely the elementary exponents from (1), with special component p^{h−1}Z_p.

In particular if t>i(p) (including every regular p), all the other components are the full Z_p. Let e be the idempotent of R_p selecting X=ω(2). Since v_p(2−ω(2))=h while 2−X is a unit at every other component,
I_p=(2−X)R_p+p^{h−1}e R_p,
I_p/(2−X)R_p ≅ F_p,
R_p/I_p ≅ Z_p/p^{h−1}Z_p.                              (6)
The surjection from R_p/I_p to the p-primary part of (5) is an isomorphism by the equal sizes. This is a direct rank-independent native-owner comparison of the actual cyclotomic linear-factor ideal and the sign-word ideal, with exactly one local p-depth removed. No assumption on the ordinary companion factors enters. If t≤i(p), the extra complete-irregular-progression components may prevent the first inclusion in (6); the special component and (5) remain exact without qualification.

## 6. Attribution and independent checks

The full-group half-sign rank is classical Stickelberger-ideal arithmetic, not a new theorem. L. Skula, *On a Special Ideal Contained in the Stickelberger Ideal*, Journal of Number Theory 58 (1996), 173–195, [DOI](https://doi.org/10.1006/jnth.1996.0073), Theorem 4.5, as quoted in D. Jedelský and L. Skula, *Some Results from the Tables of Irregularity Index of a Prime*, Acta Mathematica et Informatica Universitatis Ostraviensis 8 (2000), 45–50, pp. 46–47, [primary paper](https://dml.cz/dmlcz/120558), gives the dimension of the minus part of the ideal generated by the full Kummer upper-half indicator. In their notation f=ord_p(2), e=(p−1)/f, g=e−1 for even f, j counts irregular indices divisible by f, and epsilon is the Wieferich flag; the defect i−j+g+epsilon exactly gives the full-group mod-p character defects. Fité, González and Lario, [arXiv:1403.0807](https://arxiv.org/abs/1403.0807), Proposition 4.5, gives a generalized Demjanenko determinant using quotient-group character sums; its compression is subgroup averaging, rather than restriction to the <2>-translation columns used here. The specific contribution of this draft is the restricted-column exact Z_p Smith minima, complete-irregular-progression rank formula, and the resulting exact cyclotomic row-ideal comparison (6). No priority claim for the wider Stickelberger/Demjanenko methods.

The independent companion Python checker ran and passed direct integer row elimination modulo p², exact p³ Fourier/depth identities and Bernoulli recurrence across p=3,5,11,13,17,19,37,59,67,109,157,1093. In particular for p=1093 it independently found 181 unit pivots and one exact depth-one pivot, and for p=37 it found 17 units and one non-special depth-one pivot. The broader structural assertions have been audited independently internally (GREEN); neither (5) nor (6) excludes the real singleton at p1093.

A particularly close antecedent to the character grouping itself is H. Tsumura, *On a direct sum decomposition of the Dem’yanenko matrix*, Acta Arithmetica 77 (1996), 71–76, [DOI](https://doi.org/10.4064/aa-77-1-71-76), §2 and Proposition 3.1. Tsumura groups characters in λ_s=Σ_{χ∈Y} ε_{ψ_sχ} for a subgroup Y of even characters and obtains block determinant products involving (lψ_sχ(l)−1)B_{1,ψ_sχ}. Taking Y=ann(<2>) gives the same odd congruence-coset grouping. His object is a full square operator over an algebraic closure of Q; the present explicit adaptation is the rectangular restricted-translation Z_p Smith minimum, complete-irregular-progression criterion and exact row-ideal comparison. The full character grouping and full square determinant should not be described as novel.

The explicit binary-sign coset array itself is also antecedent: D. Harvey, *A multimodular algorithm for computing Bernoulli numbers*, Mathematics of Computation 79 (2010), 2361–2370, [arXiv:0807.1347](https://arxiv.org/abs/0807.1347), §4, equations (6)–(8), uses f(g^i 2^j)=±1 with f(2^j s) given by the binary digit of s/p, and Fourier sums for Bernoulli values via Voronoi's congruence. We do not claim a new sign/doubling array or its digit interpretation. The narrower structural content is the restricted rectangular Smith minimum and resulting exact local ideal comparison.

## 7. Global row-ideal index controlled by the relative class number

This extends §5 beyond the owner p. Let S be the rational primes dividing 2(p−1), let A_S be the greatest divisor of A=2^N+1 coprime to all primes in S, and put R'=R[1/(2(p−1))], I'=IR', J'=(2−X)R'. Write K'=I'∩J'. All the indices below are the finite cardinalities of quotient modules (prime-to-S). Then
[I':K']=p,
[J':K']=E,   E^t divides h_p^−,
[R':I']=(A_S/p)E,                                    (7)
where h_p^− is the relative class number of Q(ζ_p). More exactly there is a short exact sequence
0 → J'/K' → R'/I' → Z/(A_S/p) → 0.                   (8)
Thus every extra rational prime power in the localized sign-word lattice index beyond the actual cofactor A_S/p is supported by a t-fold larger exponent in the relative cyclotomic class number. No condition on the ordinary companions, size of p or depth h is imposed. When A/p is squarefree (e.g. a genuine depth-two singleton), any square divisor ℓ² of [R':I'] forces ℓ|E, hence ℓ^t|h_p^−; if ℓ∤A/p, it forces ℓ^{2t}|h_p^−. If h_p^− has no q^t divisor at any rational q∉S, E=1 and the rational evaluation quotient is the entire localized lattice quotient. These are structural necessary conditions, not exclusion or rarity of the singleton.

**Proof.** Fix rational q∉S. Work temporarily over the integers of the finite unramified extension of Q_q containing every (p−1)st root of unity; this exists because q∤p−1. Normalize valuation by v_q(q)=1. Smith exponents of the original Z_q lattice remain unchanged on this flat unramified scalar extension, and the total q-index exponent is the sum of the component exponents in the split ring (not multiplied by the unramified degree). The full odd multiplicative characters χ of F_p^× give exactly the same invertible Fourier row transform and unit Vandermonde evaluation decomposition as §1. Define T_χ=Σ_{x=1}^{p−1} xχ(x). The exact identity F_χ=−2(2−χ(2)^{−1})T_χ/p is valid over this field by the same doubling permutation. Reversing sign-polynomial coordinates associates the χ-row to X=χ(2)^{−1}; each of the N roots z of X^N+1 has precisely t odd characters with χ(2)^{−1}=z. The valuation exponent of I in that component is therefore
v_q(2−z)+min_{χ(2)^{−1}=z} v_q(T_χ/p).               (9)
At least one value is nonzero: the classical class-number product ∏_{χ odd} T_χ/p is nonzero, with its absolute rational value 2^{M0−1} h_p^−/p. The sign ambiguity has no effect on any finite valuation.

For q≠p the factors T_χ/p are q-integral and 2 is a unit. Thus I_q⊂J_q, and letting δ_z be the min in (9) gives
t v_q[J_q:I_q] = t Σ_z δ_z ≤ Σ_{χ odd} v_q(T_χ/p)=v_q(h_p^−).
This proves the desired upper bound even when q does not split in the original R_q; the split scalar extension has not changed the Smith exponents.

At q=p the unique character k=p−2 has v_p(T_k/p)=−1, all the others have nonnegative valuation, and the unique special component z=ω(2) loses precisely one depth compared with J_p. It contributes one to v_p[I_p:I_p∩J_p]. No other component loses depth. For the remaining components, δ_z≥0 and
t Σ_{z≠ω(2)} δ_z ≤ Σ_{χ≠ω^{p−2}, χ odd} v_p(T_χ/p)=v_p(h_p^−),
since the excluded special summand is exactly −1 and the whole sum is v_p(h_p^−)−1. These inequalities prove the first two statements of (7), with E the finite index [J':K']; each exponent of E is nonnegative and its t-fold multiple is bounded by the corresponding class-number exponent. The global indices satisfy [R':K']=[R':I'][I':K']=[R':J'][J':K'] and [R':J']=A_S by X=2 evaluation, giving the last equality. The kernel of R'/I'→R'/(I'+J') is (I'+J')/I'≅J'/K'. Its target is Z/(A_S/p) by the exact rational evaluation (5), giving (8).

The class-number product and full group-ring determinant are classical, as credited in §6. The new adaptation here is the t-fold control of the rectangular row-ideal correction factor and the exact local-to-global comparison with the actual A/p cofactor. It does not assert a new class number formula, nor a generic owner exclusion.

Independent exact §7 finite checker [`fermat-global-sign-smith.py`](../checks/fermat-global-sign-smith.py) uses SymPy integer Smith normal form for the compressed sign matrix and Bareiss integer determinant for the full square sign matrix, derives h^- from the classical determinant product and verifies E^t|h^-. All 12 samples p=3,5,11,13,17,19,29,37,59,67,109,157 passed. Illustrative output: p37,t1, E=37=h^-; p59,t1,E=41241=h^-; p109,t3,E=1,h^-=161784800122409; p157,t3,E=1,h^-=56234327700401832767069245. This checks the exact localized index formula by independent integer operations, without using character sums or q-adic Smith decomposition.


## 8. Stronger localization: include coindex primes and every actual native companion

The statement of §7 remains true with S the much smaller set of rational primes dividing 2d, and R'=R[1/(2d)] instead. In particular if q is any actual native companion of the same rank d=2N, then q≡1 mod d, so q∉S even when q divides t=(p−1)/d. This removes the earlier unnecessary exclusion of primes dividing the owner coindex.

**Proof of the stronger localization.** Fix rational q∤2d. The characters of H=<2> of order d already take values in the finite unramified extension of Q_q containing μ_d. Work there, with valuation v_q(q)=1. Partition all rows x into the t cosets C=xH of this subgroup. For odd H-character λ at generator 2 (λ^N=−1), define the partial coset sums
T_{C,λ}=Σ_{j=0}^{d−1}r(2^j x)λ^j,
F_{C,λ}=Σ_{j=0}^{d−1}s(2^j x)λ^j.
Changing the chosen coset representative multiplies them by a root of unity, which does not affect valuations. Fourier-transform the d rows within EACH coset independently; this is invertible because q∤d. All even modes vanish, and the row for λ has entries λ^{−j}F_{C,λ} at column j in the original ordering. After reversing columns and the same unit Vandermonde evaluation, its component is X=λ^{−1}. Direct telescoping of r(2^{j+1}x)=2r(2^j x)−p b(2^j x) yields exactly
F_{C,λ}=−2(2−λ^{−1})T_{C,λ}/p.
Thus putting z=λ^{−1} and δ_z=min_C v_q(T_{C,λ}/p), the component exponent of I_q is
v_q(2−z)+δ_z.                                        (10)

Now extend further, if necessary by a RAMIFIED extension containing μ_{p−1}, to evaluate full characters χ extending λ. There is no claim of invertible full Fourier transform at q|t. Rather,
T_χ/p=Σ_C χ(x) T_{C,λ}/p
and every χ(x) is a unit, so v_q(T_χ/p)≥δ_z for each of the t extensions. Valuations retain normalization v_q(q)=1 in the further extension, even if fractional values appear. Summing gives t δ_z≤Σ_{χ(2)=λ} v_q(T_χ/p). The classical full character product still gives Σ_all odd χ v_q(T_χ/p)=v_q(h_p^−) for q≠p (q odd), and v_p(h_p^−)−1 for q=p. It also ensures at least one partial coefficient in each component is nonzero; otherwise every full T_χ in that mode vanishes, contradicting that product.

For q≠p all partial T/p are q-integral, so I_q⊂J_q by (10) and t v_q[J_q:I_q]≤v_q(h_p^−), exactly as in §7. For q=p, modulo p each r(2^j x)≡2^j x. Thus in the special mode λ=ω(2)^{−1}, T_{C,λ}≡d x modp is a unit in EVERY coset, giving δ_z=−1 for z=ω(2). In other modes the geometric sum vanishes modp and δ_z≥0. The sole full character with T_χ/p valuation −1 is χ=ω^{p−2}; excluding it leaves total v_p(h_p^−), bounding t times the sum of non-special δ_z as in §7. This proves all intersection-index and quotient statements (7)–(8) with S restricted to 2d, and does not invoke a full group Fourier inverse at primes dividing t.

Since every native q is >d, the strengthening includes the exact local row-ideal comparison at every actual native factor, not merely those coprime to the residual index. It remains a class-number bound on correction factors, not a claim that any particular native square owner is impossible.

**Primitive-only projection.** In R'=Z[X,1/(2d)]/(X^N+1), the cyclotomic factors Φ_{d'}(X), d'|d and d/d' odd, are pairwise comaximal: they are distinct factors of the separable polynomial X^N+1 modulo every non-inverted prime q (and also over Q). Thus R' is the product of the corresponding localized cyclotomic orders. Project I',J' to R_d'=Z[ζ_d,1/(2d)] and denote those ideals by I_d',J_d'. The same argument restricting (10) to primitive z gives [I_d':I_d'∩J_d']=p because z=ω(2) is primitive of exact order d, and all other components have no depth loss. Write E_d=[J_d':I_d'∩J_d']; it divides E, and in particular E_d^t|h_p^−. Since J_d'=(2−ζ_d), its index is Φ_d(2)_S (notation means remove all factors in S), so [R_d':I_d']=(Φ_d(2)_S/p)E_d, with the corresponding exact sequence 0→J_d'/(I_d'∩J_d')→R_d'/I_d'→Z/(Φ_d(2)_S/p)→0. This last target follows either by projection of (5) under the cyclotomic CRT or by the index and local evaluation surjection; in the primitive component, evaluation factors through Φ_d(2), while the exact image of all sign words is still generated by A/p, whose gcd with Φ_d(2)_S equals Φ_d(2)_S/p because the other cyclotomic values have disjoint non-S prime support. Thus inherited or seed factors are removed without hypotheses on them. The primitive component controls all genuine native q even when q|t.

Stronger-localization exact checker [`fermat-global-sign-smith-2d.py`](../checks/fermat-global-sign-smith-2d.py) replaces S by 2d and adds p43,283,331. All 15 samples passed. Crucially p43 has d14,t3 and cofactor A/p=3 (q=3 divides t but not 2d); exact stripped index 3, E=1, h^-=211. Similarly p331 has d30,t11, S={2,3,5}, and q=11 dividing t and A/p but not S; exact stripped index 11,E=1,h^-=8267615147136360141597090799317747512367749818607992916073745678942085668722807. These two are nonnative inherited factors but independently check the formerly excluded q|t regime. p283 d94,t3 also passed with stripped index 497305612563,E=1. No claim these samples have a native cofactor q dividing t; the stronger proof covers that case whenever it occurs.
