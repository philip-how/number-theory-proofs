# Actual factorial prime contacts in polynomial-width corridors about every fixed rational fraction via cyclotomic Jacobi resultants
AI-assisted partial theorem, 28 December 2026. No general fixed-shift closure. This is a direct actual owner exclusion, even for ordinary contact, with no cofactor shape or owner pairing. All fixed denominators d and all prime p≡1 mod d; d=3,4,6 reproduce earlier quadratic corridor rates; d≥5 beyond those denominators genuinely new.

## Theorem
Fix d≥3, 1≤j≤d−1, j≠d/2, and a fixed nonzero rational c=a/b (coprime integers a,b, b>0). Write D=φ(d). For X≤n≤2X, H≤o(X), count pairs (n,p) with p>n prime, p≡1 mod d, p∤ab, n=j(p−1)/d+t with integer |t|≤H, and n!≡c mod p. There are
$$
 O_{d,j,c}\left(X^{1-1/D}\left[H+1+\frac{(H+1)^2\log(H+2)}{\log X}\right]\right)
$$
such pairs for large X, e.g. uniformly H≤X/10d. In particular H=X^{1/(2D)−ε} gives O(X^{1−2ε}) for fixed 0<ε<1/(2D); density-zero actual ordinary contacts, hence also square contacts p²|n!−c for fixed integral c. No cofactor restriction or shared-owner requirement. Reflection automatically included via arbitrary j/d, including j=d−1 and all coprime or noncoprime numerators other than exact half. If p near that rational slope is in another residue class modulo d, not covered.

## 1. Balanced integral generator for one p-place with bounded coordinates
Let K=Q(ζ_d), O_K=Z[ζ_d], degree D, Galois embeddings indexed by (Z/dZ)^×. Choose a prime ideal P above p (p splits completely because p≡1 mod d). Fix once for all a finite bank of nonzero integral ideals A representing every inverse ideal class (including O_K if principal). Choose A with PA principal, say PA=(π_0); exclude the finite set of p dividing norms of this bank, and later finite fixed denominator primes. The absolute norm |N_{K/Q}π_0|=p N(A). Since K is totally imaginary for d≥3, N(π_0)>0. By the Dirichlet unit theorem, the log absolute values of unit embeddings form a full lattice in the sum-zero real hyperplane of complex-embedding coordinates. Multiply π_0 by a suitable unit so the resulting integral π satisfies
$$
 c_d p^{1/D}\le |\sigma(\pi)|\le C_d p^{1/D}
$$
for every σ, with constants enlarged for finite N(A) factors. Explicitly subtract average (log(p N(A)))/D from each log absolute value; reduce modulo log-unit lattice into compact fundamental parallelotope. This remains valid D=2 where the hyperplane has dimension zero. Under the integral power basis, write π=U+v_1ζ_d+⋯+v_{D−1}ζ_d^{D−1}; invertible complex embedding matrix shows |U|,|v_i|≤C'_d p^{1/D}. Here p=1+d m, n=jm+t, X≤n≤2X, H≤X/10d implies p≈_{d,j}X. Thus all coordinates bounded B=C''_d X^{1/D}. The Galois conjugates L_σ(U,v)=σ(π) form D independent linear forms over K (Vandermonde of distinct conjugate roots). The norm form N(U,v)=∏_σ L_σ is integral polynomial monic of degree D in U; for actual π, N(π)=p N(A).

## 2. Exact Jacobi sum congruences and finite monomial representation
Write m=(p−1)/d and F_k=(km)! mod p for 1≤k≤d−1. Choose multiplicative χ:F_p^×→μ_d in O_K such that reduction modulo P sends χ(x) to x^m. Extend nontrivial chars by zero at x=0. Define J_k=J(χ^{−1},χ^k)=∑_{x∈F_p} χ^{−1}(x)χ^k(1−x), k=2,...,d−1. Both chars and product χ^{k−1} nontrivial. Standard Jacobi sum identity gives |σ(J_k)|=√p for EVERY σ and J_k times complex conjugate J_k=p. (Can prove using |Gauss sum|=√p and J(χ1,χ2)=G(χ1)G(χ2)/G(χ1χ2) since all nontrivial.) They are algebraic integers by definition.

At P, reduction gives
$$
 J_k\equiv\sum_{x\in F_p}x^{p-1-m}(1-x)^{km}
 \equiv  -(-1)^m {km\choose m}=(-1)^{m+1} B_k\pmod{\mathfrak P}
$$
where B_k=binom(km,m) is p-unit. The sum uses 0≤l≤km<p−1; the unique exponent p−1−m+l divisible by p−1 is l=m, and sum over nonzero x is −1 modulo p. Endpoints correct since both exponents positive. So J_k is P-unit. At complex conjugate P̄, J_k has valuation exactly one: J_k J̄_k=p, and p totally split/unramified. More generally each p-place valuation is 0 or1, the sum D/2 by conjugate pairs; no primes outside p occur. Thus (J_k)=∏_{σ∈S_k}σ(P), |S_k|=D/2, with identity σ NOT in S_k and complex conjugation σ_c IN S_k.

The balanced π gives J_k = α_k ∏_{σ∈S_k}L_σ(π), where the fractional ideal of α_k is ∏_{σ∈S_k}σ(A)^{−1}. This ranges over a fixed finite set because A and S_k range over finite banks. For every embedding τ, |τ α_k| = √p /∏_{σ∈S_k}|τσπ| is bounded above and below by constants depending only on d and fixed A bank, since |S_k|=D/2. Thus α_k belongs to a finite set: each fixed fractional ideal is a lattice under the embedding map, and only finitely many of its elements have all embedding magnitudes bounded. Equivalently clear one fixed positive integer M that places all these finitely many fractional ideals inside O_K, then M α_k integral and bounded. Finite coefficient bank independent of p,t,n, even though choice of P, A and S_k varies. Exclude primes dividing M and norm of α bank members if desired; α always P-unit because p∤N(A) and S_k excludes identity. In particular each individual L_σ used in J_k is P-unit, as σ≠identity and p∤norm A.

## 3. Convert actual factorial contact at arbitrary j/d to a coprime polynomial norm relation
Telescoping B_k=F_k/(F_{k−1}F_1) yields F_j=F_1^j∏_{k=2}^j B_k, with empty product for j=1. Wilson gives F_{d−1} F_1=(-1)^{m+1}, because last m factors of (p−1)! reduce to (-1)^m m!. Therefore
$$
 F_j^d \left(\prod_{k=2}^{d-1}B_k\right)^j
 \equiv (-1)^{j(m+1)}\left(\prod_{k=2}^{j}B_k\right)^d \pmod p.
$$
Replace each unit B_k by sign times J_k mod P. Absorb all signs into ε∈{±1}. Write F_j≡R_t in F_p, as follows from actual row n=jm+t and n!≡a/b:
- if t≥0, R_t=(a/b) d^t / A_t, A_t=∏_{h=1}^t(dh−j);
- if t=−u<0, R_t=(a/b)(−1)^u A^-_u/d^u, A^-_u=∏_{h=0}^{u−1}(dh+j).
Here jm≡−j/d modp. All factors in A_t,A^-_u positive and nonzero because 1≤j≤d−1; also P-unit, since the corresponding factorial interval lies in 1..p−1 and p∤d. Denominators P-unit. Write R_t=a_t/b_t with integer nonzero a_t,b_t, no need reduce. Log |a_t|+log|b_t|=O_{d,c}((|t|+1)log(|t|+2)). Hence
$$
 a_t^d \prod_{k=2}^{d-1}J_k^j - \varepsilon b_t^d \prod_{k=2}^j J_k^d\equiv 0\pmod{\mathfrak P}.
$$

Use Step 2 to write each product as an α bank coefficient times a monomial in independent linear coordinate forms L_σ. Define upper and lower exponent vectors E_σ=j∑_{k=2}^{d−1}1_{σ∈S_k} and E'_σ=d∑_{k=2}^j1_{σ∈S_k}. Divide BOTH formal monomials by ∏ L_σ^{min(E_σ,E'_σ)}. This is legitimate at an actual P because all such factors used are P-units. After division the two exponent supports are disjoint. They are distinct: for complex conjugation σ_c (included in EVERY S_k), E_{σ_c}−E'_{σ_c}=j(d−2)−d(j−1)=d−2j≠0 by hypothesis. Thus the resulting nonzero polynomial Q_t(U,v) in K[U,v] equals two nonzero, distinct monomials in the independent L_σ with disjoint supports, with coefficients α bank constants multiplied by a_t^d, b_t^d and signs. Multiply by one fixed integer to clear ALL fractional denominators, independent t,p. This does not spoil congruence at P. Coefficient log heights O_{d,c}((|t|+1)log(|t|+2)), degree O_d(1).

Crucially no L_τ divides Q_t in K[U,v]: set L_τ=0 in independent coordinates. If τ occurs in one monomial, the other survives (disjoint support). If in neither, the two still-distinct monomials survive with nonzero coefficients. This also holds after any field conjugation of Q_t, which only permutes L_σ and conjugates coefficients. Define G_t(U,v)=N_{K/Q}(Q_t)=∏_τ τ(Q_t) ∈ Z[U,v], since all coeffs integral in K after fixed clearing. Degree O_d(1), coefficient log bound same with enlarged d-dependent constant. Actual P|Q_t(π) implies p|G_t(π). The norm form N=∏ L_σ and G_t are coprime even over K[U,v] by the nondivisibility just proved. Thus they are coprime over Q(U,v) viewed as polynomials in U over Q(v); specifically their resultant Res_U(N,G_t) is NONZERO. No accidental degeneracy even t=0; exponent difference d−2j rules out scalar-identical monomials. Every possible A, subset bank, α bank and signs finite (depends only d, not X,t), and proof applies separately to each.

## 4. Eliminate one small coordinate and count actual owner pairs
For each t and finite coefficient choice let R_t^*(v)=Res_U(N,G_t)∈Z[v], nonzero and total degree O_d(1). Sylvester determinant has fixed size, so log coefficient height O_{d,c}((|t|+1)log(|t|+2)). For |v_i|≤B=O_d(X^{1/D}),
$$
 \log(2+|R_t^*(v)|)\ll_{d,c} (|t|+1)\log(|t|+2)+\log X.
$$
If R_t^*(v)≠0, any owner p divides it since both N(U,v) and G_t(U,v) vanish mod p. Since p≈X, number of candidate primes ≤ O_d,c(1+(|t|+1)log(|t|+2)/log X). For each p, N(U,v) monic degree D in U over F_p, so at most D solutions U modulo p; actual interval |U|≤B has length<p for large X (D≥2), hence at most D actual U. Number v tuples O(B^{D−1})=O(X^{1−1/D}). If R_t^*(v)=0 as integer, the nonzero fixed-degree polynomial has O_d(B^{D−2}) zero tuples by induction in variables / Schwartz–Zippel over a finite integer grid. This bound is uniform even with huge coefficients. Allow ALL U of size B, giving O_d(B^{D−1}) π tuples; for each fixed A (finite), p=N(π)/N(A) uniquely determined, so same bound on owner pairs. For every candidate p and t, n=jm+t uniquely fixed. Thus count per t
$$
 O_{d,c}(X^{1-1/D}(1+(|t|+1)\log(|t|+2)/\log X)).
$$
Sum |t|≤H, finite bank absorbed, yields theorem. Applies even to unpaired genuine p² owners since starts from actual n!≡c modp; no claim about generic p not near one of these rational centers.

## 5. Further directions/limitations
For d=8, D=4, this yields X^{1/8−ε}-wide corridors at p≡1 mod8 about 1/8,3/8,5/8,7/8 (and known reduced denominators), despite needing two different quadratic norm coordinates in elementary trace approach. d=5, D=4 similarly all four fifths. d=7, D=6 gives X^{1/12−ε}. Arbitrary fixed d via ideal classes and balanced generators, no class-number-one assumption. The remaining ratios p/n generic, and residues p≠1 mod d not handled. Fixed d corridor density-zero across n; cannot combine all d freely without uniform constants and widths. The exact same polynomially small corridor is not sufficient for #1102 squarefree infinitude.

Jacobi-sum facts standard and proved above except standard Gauss sum identity and Dirichlet unit/class number theorem. For coefficient-filter approach see Keith Conrad, Jacobi sums and Stickelberger's congruence, https://kconrad.math.uconn.edu/articles/jacobistick.pdf, §2; we derive directly rather than use signs from tables. Resultant and integer grid bounds elementary. No dependence on unverified preprints.



## Part II. Minkowski simplification and quantitative growing-denominator extension
This strengthens Part I. Fix rational c≠0.

### Replace ideal class/unit argument by one convex body
For K=Qζ_d, D=φ(d), totally imaginary, choose any p-place P (p≡1 modd) with norm p. Its Minkowski lattice in C^{D/2} has covolume 2^{-D/2} sqrt(Δ_K) p. The body all complex coordinates magnitude≤R=2 Δ_K^{1/(2D)} p^{1/D} has volume π^{D/2} R^D > 2^D covolume. Minkowski yields 0≠π∈P with all embeddings ≤R≤2√d p^{1/D} using Δ_K≤d^D (cyclotomic discriminant formula). Normπ divisible p, and M=N(π)/p is positive integer ≤(2√d)^D. Hence A=(π)/P is integral ideal norm M, automatically ranges over finite bank for fixed d; no class number or unit theorem needed. For p>M, p∤M and A coprime to all p-places. Normπ≥p also gives every |σπ|≥p/R^{D−1}=p^{1/D}(2√d)^{−D+1}. Thus fixed d balanced arch sizes as in original theorem, and explicit d-growth below.

### Uniform constants
The previous resultant proof gives, with an ABSOLUTE C and fixed c, and all d≥3, 1≤j≤d−1, j≠d/2, H≤X/(10d), provided d^5 log(d+2) is sufficiently small relative to log X, the crude uniform bound
$$
 X^{1-1/D}\exp(C_c d^4\log(d+2))
 \left(H+1+\frac{(H+1)^2\log(H+d+2)}{\log X}\right).
$$
The implied absolute multiplicative constant can be absorbed in exp. Details follow, keeping only generous polynomial exponents.

1. p≈dX/j, so X≪p≤O(dX). Monomial basis inverse embedding matrix entries bounded exp(O(D log d)): determinant absolute sqrtΔ_K≥1, each cofactor Hadamard ≤D^{D/2} since entries on unit circle. Thus all integer coordinates π bounded B≤X^{1/D}exp(O(D log d)). In growth range B<p/2 eventually. M≤exp(O(Dlog d))≪X, so p∤M. No bank of A needed in count because even if M varies, any nonzero norm form value N(π)=pM has at most O(1) prime divisors p≥X: log|N(π)|≪DlogB+ DlogD≪logX+D²logd≪log X. This handles zero resultant tuples without enumerating M.

2. At selected p-place P, J_k=α_k∏_{σ∈S_k}σπ with |S_k|=D/2. Since A norm M, M O_K⊂A so A^{-1}⊂M^{-1}O_K; α_k fractional ideal ∏σ A^{-1}, hence M^{D/2} α_k integral. Upper arch |α_k|≤√p/[p^{1/D}(2√d)^{−D+1}]^{D/2}=exp(O(D²log d)). After clearing denominator Z=M^{D/2} ≤exp(O(D²logd)), coefficients of Zα_k in power basis each ≤exp(O(D²logd)), using same inverse Vandermonde bound. Thus each α_k in an explicit finite rational-coordinate bank of size at most exp(O(D³logd)): enumerate denominator Z≤exp(O(D²logd)) and D numerator coords each bounded by exp(O(D²logd)). Each subset S_k ≤2^D options; number k=d−2. Joint coefficient and subset bank ≤exp(O(d D³logd))≤exp(O(d^4logd)). Signs add factor≤2; no need enumerate ideal classes. Any chosen bank only needs be counted, not constructed.

3. Formal Q_t after common monomial cancellation as proved, degree O(d²D)≤O(d³) (at most O(d²) J factors with degree D/2), clear denominators in α products by common denominators each ≤exp(O(D²logd)), so coefficient log heights O(d² D² logd+d(|t|+1)log(|t|+d+2))≤O(d^4logd+d(|t|+1)log(|t|+d+2)). Coefficient estimates using either embedding size and inverse Vandermonde, or elementary multiplication in power basis: ζ_d powers reduce mod cyclotomic polynomial of degree D whose coefficients ≤2^D (roots unit circle), but ζ_d^k with arbitrary k reduce exponent k mod d first, then at most d reductions. Bound coefficient multiplication cost per multiplication by exp(O(d²logd)) if needed; total polynomial slack O(d^5logd) below can absorb. Easiest estimate coefficients via direct product of linear forms L_σ with coefficients roots of unity, and α products bounded in every embedding; arch coefficient size ≤(D)^{degree} times α heights and |a_t|^d etc; inverse Vandermonde adds exp(O(Dlogd)). After product norm G over D embeddings, degree ≤O(d²D²)≤O(d^4) and coefficient log height O(d^5logd+d²(|t|+1)log(|t|+d+2)); this is generous.

4. Norm N degree D, integer coeff. Resultant R_t^*=Res_U(N,G_t) nonzero as before. Sylvester size O(d^4), total degree O(d^8) crude. Expand determinant and bound polynomial coefficient convolutions by l1 norm: log l1 coeff N,G_t ≤ max log coeff + (#vars)log(degree+#vars) ≪ d^5logd+d²(|t|+1)log(|t|+d+2). Hence log l1 R ≤O(d^9logd+d^6(|t|+1)log(|t|+d+2)). Evaluate |v|≤B, multiplying degree times log B, gives
$$
 \log(2+|R_t^*(v)|)\ll d^{10}(\log X+(|t|+1)\log(|t|+d+2)).
$$
Therefore nonzero resultant prime divisor count ≤O(d^{10}(1+(|t|+1)log(|t|+d+2)/logX)). For each p, at most D roots U (N monic). Zero-locus grid count ≤O(d^8 B^{D−2}) by fixed total degree version of Schwartz-Zippel, uniform in d. Include U all B choices and O(1) p divisors per nonzero tuple by point 1 (the zero tuple cannot occur for an actual generator).

5. Number other coordinate tuples O((2B+1)^{D−1})≤X^{1−1/D} exp(O(D²logd)). Multiply joint bank exp(O(d^4logd)), polynomial degree/d factors harmless, sum t=−H...H. This gives uniform display.

### Quantitative union
Fix 0<η<1/5 and 0<κ<1/2. Let L=floor((log X)^{1/5−η}), H=floor(exp(κ log X/L)) (or allow variable H_d=floor(exp(κ log X/D))). For each 3≤d≤L and j≠d/2, D≤L, so H≤X^{κ/D}. Uniform loss C_c d^4log d=o(log X/L), because L^5 log L=o(log X). Thus total pair count union over O(L²) possible d,j is
$$
 O\left(X \\exp(-(1-2\kappa-o(1))\\log X/L)\right)=o(X).
$$
The union may use H_d varying by denominator; worst saving same. For density-one n, no actual ordinary/square owner p≡1 modd within |n−j(p−1)/d|≤exp(κ logX/φ(d)) for ANY d≤(log X)^{1/5−η}, j/d≠1/2. This is still far from generic owner coverage (allowed rational corridors narrow compared to gaps between Farey slopes; p residue condition restrictive), but genuine growing bank of rational corridors, not a finite union. No unproved uniform number-field analytic input; only Minkowski and elementary algebraic Jacobi sums/resultants. Main scope unchanged: actual unpaired prime owner, not fixed-shift solution.



## Part III. Nonsplit rational orbit-product corridor from Gauss sums and resultants
Fixed d≥3, residue r∈(Z/dZ)^× of order f≥2, and j∈(Z/dZ)^×. Let O_j={j r^i mod d:0≤i<f}, representatives 1..d−1, and S_j=sum O_j. Assume the sums S_a=sum of representatives of aO_j vary as a ranges through G/H=(Z/dZ)^×/<r> (unbalanced orbit). Put D'=φ(d)/f≥2. For fixed nonzero rational c, count primes p∈[X,2X], p≡r modd, and offset vectors |t_i|≤H_0=o(X), such that
$$
 \prod_{i=0}^{f-1}\left(\left\lfloor \frac{p r_i}{d}\right\rfloor+t_i\right)!\equiv c\pmod p,\quad r_i\in O_j.
$$
For large X all rows in 1..p−1. Then count is
$$
 O_{d,c}\left(X^{1-1/D'}(H_0+1)^f\left[1+\frac{(H_0+1)\log(H_0+2)}{\log X}\right]\right).
$$
In particular H_0=X^{1/((f+1)D')−ε} gives density power saving. This is an orbit-PRODUCT condition, not an individual square owner. It applies if all f orbit rows are actual same-p ordinary owners of fixed shifts (c is product of their factorial targets), and hence also simultaneous square owners; does not address unpaired contact. Example d=7, r=2 or4, j=1, orbit {1,2,4}, S=7 versus conjugate {3,5,6}, S=14, f=3,D'=2, width X^{1/8−ε}. If r=−1, all orbits balanced and this theorem gives nothing beyond Wilson symmetry.

### Gauss sum element in split subfield and leading congruence
K=Qζ_d, H=<σ_r>, K'=K^H of degree D'. p splits completely in K' because Frobenius in H. Unbalanced assumption implies −1∉H (otherwise each orbit paired with negatives and sum fd/2), hence K' totally imaginary. Set q=p^f, k=j(q−1)/d. For chosen p-adic embedding and Teichmüller ω of F_q^×, let g=∑_{x∈F_q^×} ω(x)^{-k} ζ_p^{Tr_{q/p}(x)}. This lies Q(ζ_d,ζ_p). σ_r on ζ_d fixing ζ_p raises χ to pth power, but g unchanged by Frobenius x→x^p permuting summation and preserving additive trace. Under ζ_p→ζ_p^b fixing ζ_d, g multiplied by unit χ(b)^{±j} of order dividing d, hence g^d fixed. Consequently g^d∈K'. All complex embeddings magnitude q^{d/2}; g times complex conjugate g=q since χ nontrivial, so ideals of g^d supported only above p.

Primary Stickelberger leading congruence (e.g. Daqing Wan paper https://webapps.math.uci.edu/~dwan/sparse.pdf Theorem3.1, or Gross–Koblitz formula A. Robert https://www.numdam.org/article/RSMUP_2001__105__157_0.pdf Theorem4): for k digits k_i and uniformizer ϖ with ϖ^{p−1}=−p, g/ϖ^{s_p(k)}≡−1/∏ k_i! modulo maximal ideal, for the stated choice of Gauss sum and the uniformizer congruent to ζ_p−1 modulo its square. Long division shows base-p digits of k are k_i=floor(p r_i/d), with r_{i+1} least residue of p r_i mod d; sum s_p(k)=(p−1) S_j/d. Thus g^d/p^{S_j}=Θ∈K' is unit at our chosen split p-place P', with
$$
 \Theta\left(\prod_i k_i!\right)^d\equiv(-1)^{d+S_j}\pmod {P'}.
$$
At other split p-place corresponding to coset a, valuation of Θ is e_a=S_{a'}−S_j, where a' maybe a^{-1} depending embedding convention; this simply permutes cosets, e_identity=0 and some e_a≠0. Every e_a fixed integer; away p valuations0. Sum e_a=d φ(d)/2−S_j D'=D'(df/2−S_j), since coset orbits partition all units modulo d as j coprime. Arch magnitude |σΘ|=p^{df/2−S_j}.

### Same balanced norm/resultant argument
By Minkowski in fixed totally imaginary K', choose integral π in P' norm pM with M bounded, all embeddings ≍p^{1/D'}, coordinate box B=O(X^{1/D'}). Let A=(π)/P' of bounded norm M and p∤M. Then Θ=α∏_σ σ(π)^{e_σ}, allowing signed exponents, where fractional ideal of α is ∏σ(A)^{−e_σ}. Finite ideal bank and arch ratio bounded (sum e formula), hence α in fixed finite coefficient bank by lattice. σ=identity exponent0, so all linear forms occurring are P'-units. Use integral basis including 1 (primitive identity can be included; O_K'/Z·1 torsion-free), norm monic in its coordinate. Conjugate linear forms independent by separability as before.

Each k_i=floor(p r_i/d)≡−r_{i+1}/d modp. Actual product contact at offsets t_i therefore gives ∏k_i!≡R_t=a_t/b_t fixed rational formula: for positive t_i divide by ∏_{h=1}^{t_i}(dh−r_{i+1})/d^{t_i}, for negative t_i multiply by ∏_{h=0}^{u−1} (−dh−r_{i+1})/d^u, starting from fixed c. All factors p-units, log height O_{d,c}((H_0+1)log(H_0+2)) since f fixed. Then Θ R_t^d≡±1. Clear signed exponents and fixed α denominators:
$$
 Q_t=a_t^d\alpha\prod_{e_\sigma>0}L_\sigma^{e_\sigma}-\varepsilon b_t^d\prod_{e_\sigma<0}L_\sigma^{-e_\sigma}.
$$
with one fixed integer multiple to make coefficients integral. Polynomial monomials disjoint supports and distinct since orbit unbalanced. No conjugate L divides Q_t or its conjugates. Norm Q_t and norm form N coprime exactly as prior resultant theorem. Degree fixed d, coeff log height O_{d,c}((H_0+1)log(H_0+2)). Eliminate one coordinate U via nonzero resultant with N monic. Fix D'−1 other coords, nonzero resultant has O(1+(H_0+1)log(H_0+2)/logX) candidate prime divisors, D' U choices each; zero resultant locus count O(B^{D'−2}) tuples plus arbitrary U. Each offset vector yields O(X^{1−1/D'}[1+(H_0+1)log(H_0+2)/logX]) p candidates. Union (2H_0+1)^f vectors proves the theorem. If the offset vectors range only over a prescribed bank of O((H_0+1)^k) tuples, the same argument replaces f by k in the bound and permits H_0=X^{1/((k+1)D')−ε}. In particular common offsets t_1=...=t_f permit the width X^{1/(2D')−ε}; for d=7, p≡2 or 4 mod 7, this is X^{1/4−ε}. These are still product contacts, not individual ones.

### Explicit limitation on individual factors
Gross–Koblitz products concern Frobenius orbit sums of factorial symbols, invariant under p action on fractions. Within the rational fractions of denominator dividing d, reflection and multiplication/distribution relations that remain in this denominator menu preserve the map [x]↦(<<ax>>)_a, where <<y>>={y}−1/2 unless y integer then 0. Sawtooth sum identity verifies distribution. Individual reduced fraction j/d is not invariant under p action if p≠1 modd: a=1 vs a=p sawtooth differs. Therefore no linear identity of such orbit products plus ordinary reflection/distribution alone can isolate its factorial value. This limited linear obstruction does not address enlargement to arbitrary denominators, and does not preclude non-invariant character sums or entirely new arithmetic. No nonsplit singleton extension is claimed here.

