# P-adic jet Subspace theorem gives the 4e pointwise residue-gap bound

31 December 2026. Unconditional classical S-adic Subspace theorem and Siegel. This is a genuine actual-owner congruence exclusion, uniform over all owner heights. No cofactor shape, primality or squarefree-cofactor assumption.

## Theorem
Fix integers A≥2, signed nonzero c, removed depth e≥2, and a fixed nonzero rational b. For every ε>0, for all sufficiently large n there is no actual positive integer B≠b with
B^e|A^n+c,      A^n+c>0,
such that |B−b|_p≤|A|_p^M for every rational prime p|A and some integer M≥0 with
n≤(4e−ε)M.
Equivalently M≤(1/(4e)+o(1))n uniformly over actual B≠b in the fixed residue b, where the o(1) depends only A,c,e,b. For b integral the local condition is exactly B≡b mod A^M. If b=0 the analogous inequality is immediate from bounded v_p(A^n+c)=v_p(c), so the nonzero hypothesis only avoids p-adic chart degeneracy. A fixed finite menu of b is allowed.

In particular at every actual prime square owner p²|2^n+c with p=2^M k+b, fixed integer b, p≠b and k arbitrary integer (so positive or negative centered residues both included), one has n>(8−ε)M eventually. This improves previous fixed-residue pointwise sixth-type bounds, with no upper bound on owner height or on k. It remains a residue-profile theorem, not a general singleton exclusion or fixed-shift squarefree-infinitude result. Cutoff ineffective.

## 1. Counterexample sequence and choice of rational weight center
Assume counterexamples with n→∞ and M/n≥μ0>1/(4e) for fixed μ0. Since b fixed rational, multiply B−b by its positive fixed denominator. This is a nonzero integer divisible by A^M, so B≥C_b A^M for large M (if any p-adic b is nonintegral at p|A the local condition with large M would already be impossible). Thus B→∞. Actual divisibility with positive integer J=(A^n+c)/B^e gives B^e≤A^n+|c|. Pass to a subsequence
g = lim log_A B/n ∈[μ0,1/e].
All fixed limits and rational centers selected below may depend on this hypothetical subsequence; this is legitimate for eventual nonexistence.

Choose a fixed rational g0 in (0,1/e) sufficiently close to g. Write β=1/g0−e=s/t with s,t positive coprime integers, k=et+s, g0=t/k. Passing to one residue n=km+j, 0≤j<k, put Y=A^m, C_0=A^j. Then exact
B^e J=C_0 Y^k+c.
The ordinary archimedean sizes along the sequence satisfy
log B/log Y = k g+o(1),
log J/log Y = k(1−e g)+o(1).
Set ρ0=max(1,g/g0,(1−eg)/(1−e g0)). As g0→g (from below if g=1/e), ρ0→1; in the g=1/e case its last ratio is 0. Define K=k/(ts). There exist fixed real ρ>ρ0 and fixed positive λ<k μ0 such that
sqrt(λ K)>ρ.
Indeed (k μ0)K = μ0/[g0(1−e g0)]≥4e μ0>1, since the quadratic g0(1−e g0) has maximum 1/(4e) on (0,1/e). Choose ρ close enough to1 after choosing g0, and λ sufficiently close to k μ0. These choices remain fixed thereafter.

For all sufficiently late rows, B≤Y^(ρ t), J≤Y^(ρ s). At each base prime p, |B−b|_p≤|A|_p^M≤|Y|_p^λ since M/m≥k μ0+o(1)>λ. Also Y→0 p-adically.

## 2. Weighted monomials and ordinary archimedean product
Fix sufficiently large weight degree D. Take all monomials B^i J^l Y^u of weighted degree w=t i+s l+u≤D, excluding i≥e,l≥1 (the leading monomial B^e J in lex order). The functions are independent in the quotient by the irreducible relation B^e J−C_0Y^k−c: polynomial primitive and linear in J, and leading terms of nonzero multiples divisible B^eJ. Their actual integer vector includes 1 and Y^D, so is primitive and its max norm is between Y^D and O(Y^(ρD)).

Dimension N_D and cumulative weighted degree sum S_D have asymptotics
N_D=(K/2) D²+O(D),
S_D=Σ w=(K/3) D³+O(D²).
For dimension, l=0 contributes D²/(2t)+O(D), l≥1 for fixed i=0,...,e−1 contributes D²/(2s)+O(D), total k/(2ts)D². For the second formula use S_D=D N_D−Σ_(h=0)^(D−1) N_h, valid because weight degrees integers: a monomial of weight w is counted in N_h for exactly D−w such h. Then Σ_h N_h=K D³/6+O(D²).

At infinity use the N_D coordinate linear forms. The archimedean product is at most Y^(ρ S_D) because each monomial bounded by Y^(ρ w). Unlike the algebraic root-window proof, no fixed archimedean limiting mantissa is required and no infinity jet approximation is used.

## 3. P-adic Taylor jets at fixed residue
At each rational prime p|A write w=B−b. Near (w,Y)=(0,0) in Q_p², the coordinate J=(C_0Y^k+c)/(b+w)^e is analytic, since fixed b≠0 and |w|_p<|b|_p for large m. Each retained monomial restricts to the analytic rational function
f_{i,l,u}(w,Y)=(b+w)^(i−e l)(C_0Y^k+c)^l Y^u.
Its Taylor coefficients at (0,0) are rational, with p-adic convergence in a fixed polydisk about this point. Give Taylor monomial w^h Y^v weight λ h+v, h,v≥0, and list the multiset of weights in increasing order w_1,w_2,... (ties counted per monomial). For each i≤N_D, at most i−1 weights strictly below w_i, so the rational linear space of combinations of our N_D analytic functions canceling every such coefficient has dimension ≥N_D−i+1. Choose N_D rational independent coefficient vectors by descending i, one with those low-weight coefficients zero for every i. These give independent rational linear forms on the actual monomial vector at p. This is exactly the same dimension-by-number-of-jet-conditions construction already audited at infinity.

Every chosen analytic combination with Taylor weights ≥w_i evaluates at the actual local arguments to p-adic absolute value O_p(|Y|_p^{w_i}). For detailed convergence, choose fixed real R_p>0 small so that the polydisk |w|_p≤R_p^λ, |Y|_p≤R_p lies strictly inside the convergence domain of every fixed chosen series. For large m, |w|_p≤|Y|_p^λ and |Y|_p≤R_p. Any term with coefficient b_(h,v) has absolute value ≤|b_(h,v)|_p |Y|_p^{λh+v}; divide by |Y|_p^{w_i}, replace the remaining nonnegative exponent by R_p^{λh+v−w_i}, and use convergence/boundedness on the fixed polydisk and ultrametric inequality. This gives the uniform bound independent of m,B.

The Taylor weight count is
#{(h,v)≥0:λh+v≤W}=W²/(2λ)+O_λ(W+1).
Hence by inversion w_i=√(2λ i)+O_λ(1) and sum over N_D weights is
S_p=(2/3)√(2λ)N_D^(3/2)+O_λ(N_D)
   =(K^(3/2)√λ/3)D³+O(D²).
The same λ is used at all p|A; local form choices need not coincide. Multiplying over the finite prime set and using ∏|Y|_p=Y^−1, the nonarchimedean product is ≪Y^(−S_p).

## 4. Strict Subspace theorem inequality
Combine arch and finite products:
∏_(v=∞ or p|A) ∏_(i≤N_D) |L_{i,v}(X)|_v
 ≪Y^(ρ S_D−S_p)
 =Y^([K/3](ρ−√(λ K)) D³+O(D²)).
The leading coefficient strictly negative by choice of λ,ρ. Take sufficiently large but fixed D to obtain fixed power saving Y^-δ. Since integer primitive vector max norm ≤C_D Y^(ρD), this is also a strict power saving in that height. At infinity all coordinate forms independent; at each p the chosen forms independent by dimension construction. Apply classical p-adic Subspace theorem (Schlickewei, Arch. Math. 29 (1977), 267–270; statement for rational integer vectors in Evertse lecture note https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf). Forms are fixed, algebraic (indeed rational), and S fixed. If any form vanishes exactly, its zero set is already a proper rational subspace. Thus infinite subsequence satisfies a fixed nonzero rational linear relation among retained monomials. It is a proper polynomial relation on the surface by monomial basis independence.

## 5. Every exceptional curve impossible even without arch center
Because surface B^e J=C_0Y^k+c is geometrically irreducible (primitive linear in J), intersection with nonzero polynomial relation has dimension≤1. Infinite points lie on one geometrically irreducible curve component over a fixed number field, after subsequence. Normalize projectively; discard finite singular points. The rational functions B,J,Y,1/Y take S-integral values (actual integers except Y^-1 supported by fixed primes of A). On the smooth curve, punctures consist of all poles of B,J,Y and zeros of Y. One may choose a generic fixed integer linear combination of B,J,Y,1/Y with poles at exactly this finite set (avoid leading coefficient cancellations). Siegel's theorem on S-integral values of that nonconstant function on the curve forces genus zero and ≤2 geometric punctures. Y nonconstant tending to infinity gives at least one zero and one pole, so exactly two punctures.

Over the algebraic closure choose T with punctures 0,∞, Y=η T^d, d≥1, η≠0. B,J Laurent polynomials, and their identity
B(T)^e J(T)=C_0 η^k T^(dk)+c
has only simple nonzero roots on the right. Since e≥2 and J regular on the torus, B cannot have any nonzero finite root. Thus B=γ T^b' with γ≠0 and integer b'. Along actual sequence |T|→∞ (Y→∞), B→∞, so b'≥1. No equality of b'/d with the chosen weight ratio is needed. The ratio B^d/Y^{b'}=γ^d/η^{b'}=r_0 fixed rational positive because actual B,Y integers. Raise A^n=C_0Y^k to b':
(A^n)^{b'}=C_0^{b'} r_0^{−k} B^(d k).
Since B^e|A^n+c, also B^e| (A^n)^{b'}−(−c)^{b'}. Clear the fixed rational denominator in the preceding identity; d k≥e, so B^e divides a fixed nonzero integer multiple of c^{b'}, contradiction as B→∞. Every exceptional curve impossible.

This proves the theorem.

## Novelty and limitation
The repository's pointwise dyadic/negative-residue sixth-bound notes and Fermat elementary depth-gain results impose a fixed residue B≡b modulo A^M and prove lower n/M around six, with the strongest listed Fermat coefficient approaching45/7. The present two-variable p-adic jet and Siegel argument gives coefficient 4e (8 at square depth), for arbitrary fixed nonzero residue, signed c and fixed base, uniformly over ALL owner heights. It is ineffective, unlike some previous elementary bounds. It is not a universal owner exclusion because arbitrary B need not satisfy such a deep congruence to any one fixed residue. No singleton or fixed-shift squarefree-infinitude conclusion is claimed.


# Mixed archimedean/p-adic jet window theorem

Companion refinement on the same surface. This part permits a fixed algebraic center and separate fixed rational local anchors at different base primes; the pure residue theorem above has no archimedean center hypothesis.

## Statement
Fix A≥2,c≠0,e≥2, rational cofactor exponent β=s/t>0 with s,t positive coprime integers, k=et+s, positive algebraic real r. Set K=k/(ts). Fix real 0≤θ<1 and λ=t(1−θ)>0. At some of the rational primes p dividing A fix a nonzero rational b_p and positive real μ_p (other primes assigned μ_p=0). Put
w_p=v_p(A) log p/log A, so Σ_(p|A) w_p=1.
Suppose the strict inequality
√(λ K) + Σ_(p|A) w_p max(1/2, √(μ_p K)) > 3/2.       (★)
Then there are no sufficiently late actual owners B^e|A^n+c with both
|B−(A^n/r)^(1/(e+β))|≤C B^θ
and, at each selected anchor prime,
|B−b_p|_p ≤ C_p |A^floor(n/k)|_p^(μ_p)
for fixed constants C,C_p>0. The cutoff depends on all fixed parameters. One may equivalently use cofactor window |J−rB^β|≤C' B^(β−1+θ). Both formulations differ by a harmless fixed factor by mean-value comparison and exact equality. If B equals a fixed anchor exactly for one selected p, then B is bounded and cannot occur on a large root-window sequence; individual local Taylor variables may vanish without harm.

For dyadic square depth e=2 and β=1 (cube-root scale), K=3 and one p=2. With μ=1/4, condition becomes √(3(1−θ))+√(3/4)>3/2; hence θ<1−(3/2−√(3/4))²/3≈0.8660. This excludes a much wider archimedean owner window on a prescribed trailing-residue subclass than the unconditional archimedean θ<2/3 window. Here μ=1/4 means approximately n/12 trailing binary-base exponent at cube-root scale, below the pure p-adic 8-bound threshold; the two types of information combine. No claim all owners have either profile.

## Common weighted setup
Assume counterexamples n→∞, pass to n=km+v_0, Y=A^m, C_0=A^{v_0}, α=(C_0/r)^(t/k). Then B∼αY^t and v=B/Y^t−α=O(Y^(-λ)); J/Y^s=(C_0+c z^k)/(α+v)^e with z=Y^-1. Consider the same weight-D monomial basis B^i J^l Y^u, ti+sl+u≤D, except i≥e,l≥1. Dimension N_D=(K/2)D²+O(D); sum of Y exponents U_D=(K/6)D³+O(D²), by fixed-s arithmetic sums in the companion arch theorem. Monomial vector is integer primitive (contains 1), norm ≍Y^D. Independent on the surface by the same leading monomial B^eJ and primitive linear irreducible relation.

## Infinity forms
Divide monomials by Y^D to get analytic functions
z^(D−ti−sl−u) (α+v)^(i−e l) (C_0+c z^k)^l.
The arch Taylor monomial weights λ h+j for v^h z^j give the standard jet count and independent algebraic forms (choose descending from cancellation spaces of dimensions ≥N_D−i+1). Their product is
≪ Y^(D N_D−(2/3)√(2λ)N_D^(3/2)+O(N_D))
 = Y^([K/2−K^(3/2)√λ/3]D³+O(D²)).
As in the earlier audited arch-global proof, fixed analytic series with all weights≥W evaluated at |v|≤C Y^-λ, |z|=Y^-1 are O(Y^-W) by absolute convergence on a fixed small polydisk; constants fixed after D chosen.

## Finite-place alternatives
At any p∣A, using coordinate forms gives product ≤|Y|_p^{U_D}. If p selected, B−b_p and Y are p-adically small, J=(C_0Y^k+c)/B^e, and monomials expressed analytically in B−b_p,Y have fixed rational Taylor coefficients as in the pure proof above. Independent p-adic forms obtained by descending cancellation of μ_p h+u low-weight jets are rational linear forms. Their product is ≤constant·|Y|_p^{(2/3)√(2 μ_p)N_D^(3/2)+O(N_D)}. The fixed factor C_p in the anchor condition is harmless: choose a sufficiently small fixed R_p so that C_p R_p^{μ_p} and R_p lie strictly inside convergence, then factor the actual |Y|_p^{w_i} and bound remaining term suprema at R_p by ultrametric convergence. All forms fixed; if any form vanishes exactly, its rational zeros already lie in a proper subspace.

Use whichever family gives the larger leading valuation exponent at each prime. This is
(K/3) max(1/2,√(μ_p K)) D³ +O(D²)
(with μ_p=0 giving coordinate family). Since |Y|_p=Y^{-w_p}, total local product exponent is
−(K/3)Σ_p w_p max(1/2,√(μ_p K)) D³+O(D²).
Combining arch and finite estimates, the total S-adic exponent is
(K/3)[3/2−√(λK)−Σ_p w_p max(1/2,√(μ_p K))]D³+O(D²),
strictly negative under (★) for sufficiently large fixed D. Subspace theorem gives nonzero polynomial relation in the retained monomials on an infinite subsequence.

## Exceptional curves and relation to pure theorem
Identical Siegel argument to the pure proof: proper polynomial relation cuts irreducible surface to curve(s); infinite S-integral (B,J,Y,Y^-1) points force two geometric punctures and genus zero. Y=η T^d, B,J Laurent, simple roots of C_0 η^k T^(dk)+c and e≥2 force B monomial γ T^{b'}. As B,Y grow, b'>0,d>0; hence B^d/Y^{b'} fixed positive rational. Raise A^n relation to b' and clear denominator to contradict B^e|fixed nonzero c^{b'}. No dependence on the arch limiting center in this elimination.

When all selected primes have the same μ_p and no arch center information is available, one can instead use infinity coordinate forms; arch exponent K/3 times the appropriate size scale, as proved in the pure 4e theorem. The mixed inequality uses true two-variable local jets at both kinds of places, not a formal combination of independent exclusion theorems.

No assumption that every actual owner satisfies one of these fixed local-anchor and center profiles. Neither theorem excludes an unrestricted fresh singleton owner or closes fixed-shift squarefree infinitude.


## Simpler pure p-adic first stage: one rational jet form and product formula

In the pure residue theorem above, the same fixed rational anchor b, the same rational surface equation B^eJ=C_0Y^k+c, and the same jet cutoff λ are used at EVERY p|A. Consequently the p-adic Taylor expansions of each monomial in w=B−b,Y are the same rational formal series at every base prime (only convergence metric differs). One does not need the full Subspace theorem to obtain an exceptional curve in this particular case.

Let W_D=w_{N_D}, the largest of the first N_D jet weights in §3. There are at most N_D−1 monomials of weight strictly less than W_D. Thus a single fixed nonzero rational linear combination L of the retained monomials cancels all these coefficients, by elementary homogeneous linear algebra over Q. Its polynomial is nonzero on the surface by the retained-monomial independence. By the same p-adic convergence argument as above, at every base prime p one has |L(B,J,Y)|_p≪|Y|_p^{W_D}, using exactly the SAME form L. At infinity, since each monomial has weighted degree≤D, |L(B,J,Y)|≪Y^(ρD). At all remaining primes each evaluation of this fixed rational polynomial on integers has absolute value bounded by the p-part of a fixed denominator; their product is bounded uniformly.

By the Taylor lattice-count inversion,
W_D=√(2λ N_D)+O(1)=√(λK) D+O(1).
The choice √(λK)>ρ in §1 ensures W_D>ρD for sufficiently large fixed D. If L(B,J,Y)≠0, its rational product formula would give
1 = |L|_∞ ∏_p |L|_p ≪ Y^(ρD−W_D)→0,
impossible. Thus exactly L(B,J,Y)=0 for all sufficiently late rows on the subsequence. Since L is a nonzero function on the surface, this directly gives the same proper exceptional algebraic curve as before. The Siegel elimination proof (§5) is unchanged. This proves the pure 4e theorem using only rational jet linear algebra, the product formula, and Siegel; no Subspace theorem is necessary for that first stage. The mixed-place theorem still uses the full Subspace theorem, since its arch forms and potentially different local anchor forms need not agree across places.

The same one-form route applies when the local analytic expansion point and its rational coefficients agree at every base place, with the same p-adic cutoff. If anchors are different at different primes, the independent local-family Subspace route remains valid.


## Owner or cofactor local-anchor jet bound, with owner-scale sharpening

31 December 2026. Extends the pure p-adic 4e theorem and combined mixed jets. Now low-digit precision may be on the actual ordinary cofactor rather than on the removed divisor, and may vary by base prime; no archimedean limiting center is assumed. Classical S-adic Subspace theorem with algebraic local forms and Siegel.

### General theorem (sequence formulation)
Fix integers A≥2, signed c≠0, e≥2. Consider any sequence n→∞ of actual positive integers B,J with
B^e J=A^n+c>0,    B→∞.
Pass to a subsequence on which g=lim log_A B/n exists in [0,1/e].
At each rational prime p|A one may select either B or J as an anchored variable Z_p, with fixed nonzero rational anchor b_p and integers M_p≥0 such that
|Z_p−b_p|_p≤|A|_p^{M_p},    σ_p=liminf M_p/n>0.
(Allow no anchor at other primes, put σ_p=0 there.) Define π_p=v_p(A)log p/log A so Σπ_p=1. Then necessarily
Σ_(p|A) π_p max(1/2, sqrt(σ_p/[g(1−e g)])) ≤ 1,          (1)
with the convention at g=0 or g=1/e that a positive σ_p over zero is infinite, while σ_p=0 contributes the coordinate value 1/2. In particular, if every base place has an anchor with a common lower precision M/n→σ>0, then σ≤g(1−eg)≤1/(4e).

There is no assumption that the same variable B,J is anchored at all primes. The theorem forbids sufficiently deep fixed local residues of the actual cofactor just as of the actual removed divisor. It is an ineffective actual owner-profile exclusion, not a generic singleton exclusion.

### Concrete uniform cofactor consequence
Fix in addition a nonzero rational j0. For every ε>0, all sufficiently large n admit no actual B^e|A^n+c with J=(A^n+c)/B^e satisfying
|J−j0|_p≤|A|_p^M for every p|A,    n≤(4e−ε)M,
except possibly B=B0, where B0 is the unique positive integer with B0^e=c/j0 (if such an integer exists). For integral j0 this is the actual congruence J≡j0 mod A^M. If j0=0 then sufficiently deep congruence impossible outright since B integral and B^e J=A^n+c→c nonzero p-adically. Thus for unbounded square-owner primes p, the actual cofactor cannot have a fixed deep trailing residue beyond roughly n/8 (for A=2 and exponent measured in base-2 digits). Combined owner/cofactor congruence profiles across primes have the same bound, with at most a fixed bounded owner exception.

### 1. Weight center and arch product without arch anchor
Assume (1) fails. Reuse pure p-adic proof's flexible weight center. Choose fixed rational g0 in (0,1/e) close to g (from inside interval at endpoints). Write β=1/g0−e=s/t>0, k=et+s, g0=t/k, K=k/(ts), and pass to n=km+v_0. Put Y=A^m,C_0=A^v_0, so B^eJ=C_0Y^k+c. The arch size exponent ratios are ρ0=max(1,g/g0,(1−eg)/(1−eg0)), tending to 1 as g0→g, including endpoints. Choose fixed ρ>ρ0 near1 and for each anchored p fixed μ_p satisfying 0<μ_p<k σ_p (for σ_p infinite choose large finite μ_p). By strict failure of (1), g0 can be chosen close enough and μ_p close enough to kσ_p so that
Σ_p π_p max(1/2,√(K μ_p)) > ρ,
where μ_p=0 for unanchored primes. This follows from K·kσ_p=σ_p/[g0(1−eg0)], with positive precisions diverging at endpoint limits. All choices fixed thereafter.

For large rows B≤Y^(ρt), J≤Y^(ρs), and each anchored variable is within |Y|_p^{μ_p} of its fixed anchor (since M_p/m≥kσ_p−o and strict μ_p). Use same weight-D retained monomials B^i J^l Y^u, ti+sl+u≤D, excluding i≥e,l≥1. Dimension N_D=(K/2)D²+O(D), sum of weights S_D=(K/3)D³+O(D²), sum of Y exponents U_D=(K/6)D³+O(D²). Independence, integrality, primitive vector and arch coordinate product ≤Y^(ρ S_D) all as in pure proof. The arch coordinates themselves suffice; no fixed mantissa.

### 2. Local analytic coordinates when J is the anchored variable
At a B-anchor with positive precision, use the previous analytic expansions in w=B−b_p,Y. At a J-anchor, along the sequence J→j_p≠0 in Q_p. Since B is positive integer, it is in compact Z_p; pass to a p-adic convergent subsequence B→b_p, simultaneously for all finitely many J-anchor primes. Then
b_p^e j_p=c
by the actual equality and Y→0 p-adically. Thus b_p≠0 and is an algebraic number of degree at most e embedded in Q_p; no assumption that b_p be rational. Use local variable w=J−j_p. In a sufficiently small p-adic neighborhood (including when p|e), the actual B is the fixed branch
B=b_p [(1+(C_0/c) Y^k)/(1+w/j_p)]^(1/e).
For rigor, both factors have analytic binomial e-th root series for sufficiently small arguments: the coefficients' p-adic denominators grow at most exponentially with degree (elementary generalized binomial denominator bound e^l l!), so a fixed small radius ensures convergence to the root near1. The expression is a specific root B' converging to b_p. The actual B/B' is an e-th root of unity in Q_p and tends to1, so it equals1 eventually (finite discrete set). Hence the formula is exact on the chosen subsequence. It gives convergent two-variable analytic expansions of every retained monomial B^i J^l Y^u in w,Y, with algebraic Taylor coefficients in the fixed field Q(b_p) embedded in Q_p. No rationality of B-root branch is needed because the S-adic Subspace theorem permits local algebraic forms.

In either anchored case, choose independent local linear forms by canceling Taylor coefficients of weight μ_p h+v below the successive weights w_i. The same descending dimension argument works over the particular fixed coefficient number field (rational for B-anchor). Evaluation at |w|_p≤|Y|_p^{μ_p} gives each |form|_p≪|Y|_p^{w_i} by convergence in a fixed p-adic polydisk and ultrametric bound; the coefficients and constants fixed after D. A form which vanishes identically on a local branch would already yield a proper linear subspace of integer monomial vectors; no need analytic independence beyond row-coefficient independence. Thus local product exponent at an anchored p is at least
(K^(3/2)/3)√μ_p D³+O(D²)
in powers of |Y|_p by the same lattice weight count. Alternatively choose coordinate forms to get exponent (K/6)D³+O(D²), whichever larger; the latter is used at unanchored primes.

If both B and J at a prime converge to fixed anchors b0,j0, compatibility b0^e j0=c necessary. Their relation then transfers precision in either direction up to the exponent n and a fixed loss: write J−j0 from c/B^e and Y^k, or factor B^e−b0^e=(B−b0)Σ B^(e−1−i)b0^i where sum tends e b0^(e−1)≠0. One may use whichever actual variable has the larger available p-adic precision directly in that local Taylor chart; no independent extra high-precision Y hypothesis beyond the same Y=A^m and actual equality.

### 3. Subspace and exceptional curves
Product over all chosen finite places and infinity is bounded by
Y^([K/3](ρ−Σ_p π_p max(1/2,√(K μ_p)))D³+O(D²)),
with strictly negative leading term. Here |Y|_p=Y^(-π_p). Choose large fixed D. Primitive integer monomial vector height ≤C Y^(ρD); independent fixed algebraic forms (at each selected embedding of number field into Q_p, as allowed by Schlickewei's S-adic Subspace theorem) with strict power saving imply a finite collection of proper rational subspaces containing these vectors. This yields a proper polynomial relation on the geometrically irreducible surface.

The same Siegel curve elimination as in the pure 4e proof applies verbatim, and does not require g>0. On a normalization of an exceptional curve containing infinitely many S-integral B,J,Y,1/Y points, genus zero and exactly two punctures. Choose T with Y=ηT^d and B,J Laurent polynomials; B^eJ=C_0η^k T^(dk)+c simple roots off punctures, e≥2 forces B=γT^{b'}. Along the assumed B→∞ and Y→∞, b',d>0. Then B^d/Y^{b'} fixed positive rational ρ0, raise A^n relation to b', clear denominator and use B^e|A^n+c to force B^e dividing fixed nonzero integer multiple of c^{b'}, contradiction. Hence (1).

For the concrete uniform cofactor claim, if infinitely many counterexamples with n→∞ had unbounded B, extract B→∞ and g-limit; common precision σ>1/(4e) contradicts (1). Otherwise B bounded along an infinite counterexample subsequence, fix B0. At each base place, J=(A^n+c)/B0^e→c/B0^e p-adically. The fixed cofactor anchor precision grows unbounded, hence j0=c/B0^e exactly as rationals. Unique possible positive integer B0. Excluding that fixed owner leaves no infinite counterexample sequence, so sufficiently late cutoff follows. In mixed anchors with bounded B, each B-anchor must equal the same fixed B0 and each J-anchor c/B0^e; failure of compatibility excludes the bounded branch as well.

### Limitation
This theorem controls fixed local digit profiles of the owner OR its actual cofactor, including multiple differing anchored primes, and strengthens the uniform pointwise 4e bound by the actual size parameter g. It does not show arbitrary owners exhibit any prescribed nonzero fixed local anchor to linear depth. An unrestricted fresh singleton cofactor remains possible. No fixed-shift squarefree-infinitude result.


## Polynomial S-unit sources: fixed local anchor and mixed one-form windows

Fix a finite set S of rational primes, a nonzero polynomial P∈Q[X] of degree d≥1 and positive leading coefficient, and e≥2. Every nonzero complex root of P is assumed to have multiplicity <e. Let U→∞ be positive S-smooth integers and suppose actual positive integers B,J satisfy B^eJ=P(U), B→∞. Let g=lim log B/log U on a chosen subsequence, 0≤g≤d/e. Assume that the prime-to-S part of B tends to infinity (e.g. exterior prime owners), or ord_0 P<eg.

**Pure fixed residue theorem.** For a fixed nonzero rational b, the conditions |B−b|_p≤C_p |U|_p^σ at each p∈S, with fixed σ>0 and C_p, are impossible on such a sequence if σ>g(d−eg)/d. In particular σ>d/(4e) excludes every unbounded exterior owner independently of its height. If P(0)≠0 and g>0 this also excludes all unbounded B; for g=0, σ>0 and common fixed b force B≫U^σ by multiplying the rational denominator and using the local constraints, so that case is already impossible. For P(X)=X+c this recovers the sharp owner-scale pure jet restriction (not an assertion of optimality of the exponent).

Proof: Choose fixed rational g0=t/q in (0,d/e) sufficiently near g, t,q positive integers. Pass to a fixed q-power-free part C0 of U so U=C0Y^q and Y positive S-smooth. Put F(Y)=P(C0Y^q), k=dq, s=k−et>0 and K=k/(ts). At infinity, B≤Y^(ρt), J≤Y^(ρs) for fixed ρ>max(1,g/g0,(d−eg)/(d−eg0)) near 1. The strict assumed inequality ensures a fixed μ<qσ with √(μK)>ρ, since qσK=dσ/[g0(d−eg0)]. At g=d/e or 0 approach from inside (positive σ gives diverging expression). The retained monomials B^i J^l Y^u, ti+sl+u≤D, excluding i≥e,l≥1, have N_D=KD²/2+O(D), independent on the irreducible surface B^eJ=F(Y).

At the finite expansion point B=b,Y=0 use rational analytic series (b+w)^(i−el) F(Y)^l Y^u, w=B−b. Weight w^hY^v by μh+v. By rational linear algebra there is one nonzero rational combination L of retained monomials canceling all jet weights strictly below W_D, the N_D-th lowest weight. Thus W_D=√(μK)D+O(1). For each p∈S, after subsequences either v_p(Y) tends to infinity or is bounded. At primes of the first kind the actual local arguments are eventually in the convergence polydisk, |w|_p≤|Y|_p^μ by strict μ<qσ (constants C_p and C0 fixed), hence |L|_p≪|Y|_p^W_D. At bounded-valuation primes the same bound up to a fixed factor holds since L has fixed rational denominator and |Y|_p bounded away from 0. Since Y is S-smooth, ∏_{p∈S}|L|_p≪Y^-W_D. At p outside S the fixed rational denominator bounds the product uniformly, while |L|∞≪Y^(ρD). Choose D large so W_D>ρD. Product formula forces L=0 eventually. Nonzero function on surface ⇒ proper algebraic curve; no Subspace theorem necessary for this first stage.

Exceptional curve elimination: normalization and Siegel for B,J,Y,1/Y integral off S forces genus zero and exactly two punctures (Y nonconstant). Choose T with punctures 0,∞, Y=ηT^a, a>0, B,J Laurent. Since P nonzero roots have multiplicity<e and composition C0(ηT^a)^q unramified away from 0,∞, B^eJ=F(ηT^a) forces B=γT^b', b'>0. Consequently R=B^a/Y^b' is fixed positive rational, and g=b'/(a q). This forces the outside-S part of B to divide the fixed numerator of R, so rules out an unbounded exterior part. Alternatively a prime p∈S with v_p(Y)→∞ gives v_p(B)=(b'/a)v_p(Y)+O(1), whereas v_p(F(Y))=q ord_0 P v_p(Y)+O(1) (nonzero constant of the residual polynomial after dividing Y^ord0F). The actual divisibility contradicts ord_0P<eg. This proves the theorem.

**Mixed archimedean and common rational finite anchor.** Fix rational β=s/t>0 in the scaled normalization below, algebraic r>0 and 0≤θ<1. Suppose also |J−rB^β|≤C B^(β−1+θ), so g=d/(e+β)=t/q, t,q positive coprime, and as above k=dq, s=k−et, K=k/(ts). Write F(Y)=P(C0Y^q), leading coefficient L_F>0. The moving analytic arch center α(z)=(z^k F(1/z)/r)^(1/(e+β)) has coefficients in Q(α) with α=α(0)>0 algebraic: expand (1+lower rational powers) to rational powers, with constant α. v=B/Y^t−α(z)=O(Y^−λ) for λ=t(1−θ). Let h=[Q(α):Q]. With common finite fixed rational b as above and μ<qσ, one can rule out the actual profiles whenever
 K(λ/h+qσ)>1.
The hypotheses on exceptional curves are the same as above.

Proof: Retain same monomial basis of dimension N_D. At infinity normalize by Y^D and cancel Taylor coefficients in v,z=1/Y of weights λ i+j<W∞. They lie in Q(α), so each coefficient imposes at most h rational linear conditions. At finite common anchor cancel coefficients of weights μi+j<W_f, rational. The total number of constraints is at most h W∞²/(2λ)+W_f²/(2μ)+O(D) for W∞,W_f=O(D). Choose W∞ and W_f positive multiples of D so W∞+W_f>D and this count <N_D. This is possible by Cauchy-Schwarz optimization: on the ellipse h W∞²/λ+W_f²/μ=K D² the largest sum is √(K(λ/h+μ))D, strictly >D. Shrink both a little for strict count margin. Choose one nonzero rational combination L satisfying every constraint. The analytic convergence argument for weighted jets yields |L|∞≪Y^(D−W∞), and ∏_{p∈S}|L|_p≪Y^−W_f, as above. Outside S fixed denominators. Product formula again forces L=0, and the preceding Siegel elimination applies. For h=1, e=2, β=1, d=1 (so t=1,q=3,K=3), σ=1/12, criterion gives θ<11/12, improving the mixed local-family square-owner statement at this precise rational arch-center profile. For h>1 use whichever of this criterion and the S-adic independent-family criterion is stronger.

Both statements are actual profile restrictions with fixed local residues and/or arch centers. They exclude neither arbitrary owner primes nor a fixed-shift squarefree-infinitude obstruction. Cutoffs ineffective due to Siegel.


## Moving fixed-pattern local analytic anchors

31 December 2026. Extension of fixed-residue jet theorems to sparse prescribed variable-position digits. All constants and analytic functions are fixed in advance; this does not allow an arbitrary moving residue chosen per owner.

In the polynomial S-unit setting of the companion theorem, fix P∈Q[X] with degree d≥1, positive leading coefficient and every nonzero complex root of multiplicity<e, e≥2. Let U→∞ be S-smooth, actual positive integer B,J have B^e J=P(U), and B→∞ with scale g=lim log B/log U∈[0,d/e]. Assume exterior part of B tends to infinity or ord_0 P<eg. Replace the fixed anchor b by a fixed rational function or rational-coefficient power series b(U), analytic at U=0 with b(0)≠0 and p-adic convergence in a fixed neighborhood of zero for each p∈S. At primes where U has bounded valuation, impose the local condition only when the expression is defined; they require no convergence for the proof. Suppose
|B−b(U)|_p ≤ C_p |U|_p^σ  (p∈S)
with fixed σ>0. Then exactly the same necessary pure scale bound holds:
σ ≤ g(d−eg)/d.
In particular σ≤d/(4e). The mixed one-form criterion K(λ/h+qσ)>1 excludes the same mixed arch/local profile as before, with exactly the earlier K,λ,h,q constants. For P(0)≠0 and g>0, the exterior-part hypothesis can again be dropped. When g=0, the pure proof itself still applies under the exterior-part hypothesis (choose g0→0 from inside); unlike the constant-anchor theorem, one should NOT invoke an arch estimate B≫U^σ without a further size bound on the moving b(U).

Proof: in residue decomposition U=C0Y^q (fixed C0), set b_*(Y)=b(C0Y^q). This is rational-coefficient analytic, nonzero at Y=0. At each base prime with v_p(Y)→∞, use w=B−b_*(Y). The retained weighted monomial B^i J^l Y^u expands as
(b_*(Y)+w)^(i−el) P(C0Y^q)^l Y^u.
It is analytic in w,Y near (0,0). All Taylor coefficients are rational and are identical at all p∈S. Cancel weights μh+v<W exactly as before; the Taylor count and rational linear-condition count are unchanged. Strict μ<qσ absorbs constants at places with v_p(Y)→∞; bounded-valuation places have |Y|_p bounded away from zero and admit a fixed denominator bound for the chosen polynomial L evaluated on integers, whether or not b_*(Y) is analytic there. The arch coordinate (or mixed Taylor) bound is unchanged. Product formula forces one fixed nonzero rational polynomial relation, and the same exceptional-curve elimination applies, since the exact surface equation has not changed. This proof even permits all actual B=b_*(Y) exactly: w=0 is harmless and a proper curve is still excluded under the hypotheses.

For fixed base A and source A^n+c, the anchor can depend on a fixed rational fraction of n, e.g. b0+b1 A^floor(n/h) for fixed h≥1, b0 nonzero rational. In a hypothetical counterexample with scale g=lim log_A B/n, choose rational g0=t/q near g with q divisible by h (no coprimality of t,q is needed for the monomial count); pass to n=qm+v, Y=A^m. Then A^floor(n/h)=A^floor(v/h)Y^(q/h), so the anchor is a fixed rational analytic function of Y as above. A fixed finite set of rational slopes and a fixed polynomial or rational function of their positive scales is likewise covered if its analytic expansion at Y=0 has nonzero constant term. A fixed rational slope may have coefficient depending on n modulo a fixed denominator; pass to one residue. Thus at actual square owner B of 2^n+c, prescribed multi-digit pattern B≡1+2^floor(n/20) modulo 2^M with M/n>1/8+ε is impossible for large n. The ordinary trailing-residue condition B≡1 only has depth approximately n/20, so that older bound does not exclude this moving pattern.

### Algebraic and cofactor anchor variants

For independent-place S-adic forms, one may instead have a fixed algebraic-number-coefficient analytic b_p(Y) nonzero at 0 in Q_p, with coefficients in a fixed number field embedded in Q_p, and distinct functions at distinct finite places. The local jet basis is chosen over the coefficient field; independent algebraic forms satisfy Schlickewei's theorem for rational vectors (Evertse's statement allowing local algebraic coefficients). The same weighted local-family inequalities and endpoint cases of the local-cofactor theorem apply. At a common analytic anchor b(Y) whose coefficients lie in a number field of degree D_loc (with possibly different embeddings at the selected primes), each common jet coefficient equation costs at most D_loc rational equations, so one common rational form is possible with pure criterion √(μK/D_loc)>ρ or mixed criterion K(λ/h+μ/D_loc)>1. In particular D_loc=1 recovers the rational result.

For a moving cofactor anchor J≈j(Y) at a selected base prime, assume F(0)=P(0)≠0, j(Y) algebraic analytic at Y=0 with j(0)≠0. Let v_p(Y)→∞ and |J−j(Y)|_p≪|Y|_p^μ. Then B^e→F(0)/j(0), and B is eventually a p-adic unit up to a fixed valuation. Pass to a subsequence B→b_p in Q_p with b_p^e=F(0)/j(0) (compactness of a fixed p-adic annulus). Define fixed local analytic b_p(Y)=b_p[(F(Y)/j(Y))/(F(0)/j(0))]^(1/e), binomial branch about 1, convergent in sufficiently small p-adic disk even when p|e. Since actual B/b_p(Y)→1, factorization of B^e−b_p(Y)^e by B−b_p(Y), whose residual sum tends to e b_p^(e−1)≠0, gives
|B−b_p(Y)|_p ≪|J−j(Y)|_p ≪|Y|_p^μ
with constant including fixed valuation of e and of the anchors. Thus moving J anchors reduce to moving B anchors in the independent local theorem; if b_p(Y) arises from a common algebraic coefficient field/function, the rational one-form variant has the corresponding degree cost. Exact J=j(Y) is allowed and branch transfer gives exact B=b_p(Y) eventually.

### Bounded owner exceptions and nonclosure

All stated main exclusions require B→∞ (arch root window forces this). If B is bounded, pass to an integer B0; no general exclusion follows, since B0^e may divide P(U) periodically. At a prime with v_p(Y)→∞, the moving B anchor necessarily has b_p(0)=B0 and its local precision cannot exceed the first nonzero Taylor order of B0−b_p(Y), unless this difference is identically zero. Precisely, if that analytic difference has order ℓ≥0, its valuation equals ℓ v_p(Y)+O(1) for all sufficiently small nonzero Y, so |B0−b_p(Y)|_p≪|Y|_p^μ can hold at unbounded v_p(Y) only for μ≤ℓ. For a moving J anchor replace the difference by F(Y)/B0^e−j(Y), giving the same order criterion; identity gives no precision restriction. This accounts for bounded rows by exact rational/analytic identities and orders, not solely constant cofactors. The divisibility condition still needs checking separately.

These exclusions treat fixed sparse digit patterns with growing digit positions, not arbitrary adaptive coefficients or singleton owner primes. No fixed-shift #1102 claim.