# Growing-degree solvable-cofactor sieve at superpolynomial owner height
28 December 2026. AI-assisted and separately checked proof note. The quantitative exclusion is for prescribed banks of structured polynomial cofactor values and solvable actual Galois groups; it is not a generic singleton exclusion.

## Statement
Fix h≥1, c>0 integral, sign s=±1, F=n!/c for large n. Let λ≥0, A>0 fixed. Choose a prime degree r≡2 mod3 with r~κ log X, where \( \kappa=1/[6(2\log4+\lambda)] \) (PNT for primes in a fixed AP gives such choice). Let \(\mathcal P_X\) be any prescribed bank of integer degree-r polynomials, with cardinality ≤exp((λ+o(1))r) and coefficient log height ≤(\log X)^A uniformly. Each polynomial is assumed to satisfy either:
 (i) P splits over Q into distinct rational roots (arbitrary integer leading coefficient); or
 (ii) D(V)=Disc_U(P(U)−V) has a simple nonzero root over \bar Q (one critical point simple with solitary nonzero critical value).
Consider actual n,p with X≤n≤2X, n<p≤exp(σ log² n), p^h|F+s, and T=(F+s)/p^h=P(a) for some a∈Z, P∈bank, p∤lc(P). Assume its actual polynomial p^hP(U)−s has **solvable rational Galois group**. If
\[
 0<\sigma<\frac1{36(2\log4+\lambda)},
\]
then the number of such actual rows is O(X^{1−ε}) for some fixed ε>0. Uniform growth r=(κ+o(1))log X (coprime to fixed h for large r) and summing ≤O(log X) r choices harmless. No restriction to monic polynomials or split representations in regime ii. This is explicit superpolynomial owner exclusion for small banks of structured cofactor polynomial values, solvable group only.

## 1. Actual Galois constraint
Actual p-adic Newton argument works nonmonic: constant p^hP(0)−s p-unit; all nonconstant coefficients divisible by p^h; leading coefficient p-valuation exactly h since p∤lc(P). The single Newton segment has slope +h/r (root valuation −h/r), gives irreducible degree r, completely ramified at p, so actual solvable group embeds in AGL(1,r). Root cover \(p^hP(a)−s=F\) for every auxiliary ℓ≤X excludes translation r-cycle.


Every separable reduction of the actual polynomial at an auxiliary prime ℓ≤X possesses a root, since n!/c is divisible by ℓ for all sufficiently large n. Its Frobenius permutation belongs to the rational Galois group. A solvable transitive group of prime degree is conjugate to a subgroup of AGL(1,r); the root-bearing cycle types are the identity and (1,d^m), d>1 dividing r−1, m=(r−1)/d. The translation r-cycle has no fixed point.

## 2. Geometric monodromy and uniform bad-prime control

In regime (i), P has r distinct rational roots. Rolle's theorem gives r−1 distinct real critical points interlacing the roots, and their critical values are nonzero with alternating signs. There are at least three distinct critical values: if only two, rescale the range to make them ±1. For the resulting polynomial H, H²−1 has a double root at each of the r−1 critical points, with two additional simple real roots a₀,b₀ outside the extreme critical points. Comparing leading terms gives
\[
(x-a_0)(x-b_0) H'(x)^2=r^2(H(x)^2-1).
\]
After centering and scaling x, this is the Chebyshev differential equation, whose degree-r polynomial solution is ±T_r (differentiate the identity and compare coefficients). At the interior level corresponding to P=0, the r roots are therefore x_j=A+B cos(θ+2πj/r) with B≠0. Their mean A is rational (the mean of the original rational roots), and their centered roots obey x_{j-1}+x_{j+1}−2A=2cos(2π/r)(x_j−A). Choosing a nonzero x_j−A shows 2cos(2π/r) rational, impossible for prime r≥7. Also D(V)=Disc_U(P−V) has leading coefficient ±r^r L^{r−1}, L=lc(P), of nonsquare rational squareclass, while D(0) is a nonzero rational square. If all critical-value multiplicities were even, D would be a constant times a polynomial square over Q and evaluation at 0 would force the constant square. Some critical multiplicity is therefore odd.

Finite inertia at a critical value is a product of disjoint transpositions, with one transposition for each critical point above that value. The geometric group is transitive of prime degree. If solvable, each nontrivial such inertia involution must be an affine reflection with exactly one fixed point and (r−1)/2 transpositions; counting the r−1 simple critical points forces exactly two distinct critical values, contradiction. The classification of nonsolvable transitive groups of prime degree (see Jones and Zvonkin, [Groups of prime degree and the Bateman–Horn conjecture](https://doi.org/10.1016/j.exmath.2022.11.002), classification in the introduction) implies that a proper such subgroup of S_r, r≥7, lies in A_r: the isolated simple groups are even, and the projective family lies between PSL(d,q) and PΓL(d,q) of prime degree r=(q^d−1)/(q−1). Here d is prime. For odd d, q cannot be a square (the repunit factors), so the field automorphism quotient has odd order and gcd(d,q−1) is odd. For d=2, q=2^{2^a}, a≥2 (Fermat-prime degree). The generating Frobenius x↦x² on the projective line has one 2-cycle and three 4-cycles; for lengths 2^j, j≥3, the number (2^{2^j}−2^{2^{j−1}})/2^j is even. Thus it too is even, as is PSL. Consequently the odd inertia forces S_r.

In regime (ii), one simple nonzero discriminant root gives a solitary transposition inertia. Transitivity of prime degree implies primitivity, and the conjugates of one transposition generate S_r (their edges form a connected graph because its components are blocks).

The preceding arguments in characteristic zero also establish the inertia patterns to preserve in good reduction.
Good auxiliary primes exclude ℓ≤max(r,h) and primes dividing L, c, content b of D and leading coefficient of its primitive squarefree part U_0, and Disc(U_0). For regime i also exclude U_0(0), Disc(P'), Disc(P). For regime ii choose one primitive irreducible factor f of D of multiplicity1 with f(0)≠0 (exists from simple nonzero root), exclude f(0) instead; Disc(U_0) ensures reductions simple/disjoint even if other critical points/values degenerate. By resultant multiplicity, chosen root of D mod good ℓ is one simple critical point with that value. No requirement Disc(P') or D(0) nonzero in case ii. Good-prime product B has log polynomial in log X uniformly: Sylvester determinant size O(r)=O(log X) bounds log ||D||_1≤O(r(log r+log coefficient height))=polylog X; factor root/Cauchy bound gives log ||U_0||_1≤O(r log ||D||_1)=polylog X; discriminants similarly. All these invariants nonzero by the respective assumptions. Therefore \(\sum_{\ell\mid B,\ell\ge X^\xi}\log\ell/\ell=o(1)\) for every fixed ξ>0, uniform.


Base change v=s/z^h preserves irreducibility over the geometric field (the two extension degrees h and r are coprime) and designated nonzero ramification. The same inertia arguments give geometric S_r in good reduction, hence arithmetic S_r and a regular cover. Monic equivalent
\[
 L^{r-1}z^{hr}P(W/(Lz^h))-sL^{r-1}z^{hr-h}
\]
has total degree ≤hr and same permutations for z,L units; tame splitting cover since ℓ>r, punctures ≤h(r−1)+2. 
## 3. Positive majorant
Take odd prime r≡2 mod3. For g∈S_r let c_d(g)=# cycles length d. Affine root-bearing union contains identity and types (1,d^m), d>1 dividing r−1, m=(r−1)/d. Let
\[
 M(g)=\frac{c_1(g)(c_1(g)-1)}{r(r-1)}+c_{r-1}(g)
 +\sum_{\substack{d\mid r-1,\ d>1\\m=(r-1)/d\ge2}}
 \frac{c_d(g)(c_d(g)-1)}{m(m-1)}.
\]
All terms nonnegative and the union's indicator ≤M exactly: identity makes first term1; m=1 gives single (r−1)-cycle; m≥2 corresponding d gives numerator m(m−1). Uniform permutation mean:
 E c_d=1/d for d≤r;
 E c_d(c_d−1)=1/d² for 2d≤r, by counting one or ordered two disjoint d-cycles and remaining permutations (including d=1). Thus
\[
 \overline M=\frac1{r(r-1)}+\frac1{r-1}+
 \sum_{m\mid r-1,\,m\ge2,\,(r-1)/m>1} \frac{1}{d^2m(m-1)}
 =\frac1{r-1}+O\!\left(\frac{1+\tau(r-1)}{r^2}\right)
 =\frac1r+O(r^{-3/2}),
\]
since 1/[d²m(m−1)]=m/[(r−1)²(m−1)]≤2/(r−1)² and τ(r−1)≤2√r. This uses no cancellation of negative pointwise terms.

## 4. Elementary virtual dimension bound (induced exterior powers)
For any complex class function written as a rational weighted sum of genuine characters, define its displayed weighted dimension =∑|coef|·dim(rep), independent estimates apply without expanding into irreducibles (decomposition cannot increase sum). Products correspond to tensor products of genuine reps and multiply dimension norms as usual. For S_d, let W_d be standard augmentation subspace of permutation representation, dimension d−1. A permutation h is one d-cycle iff W_d has no eigenvalue1. Then det(I−h|W_d) is d for a d-cycle (∏_{j=1}^{d−1}(1−ζ_d^j)=d) and zero otherwise. Thus d-cycle indicator is \(\sum_{j=0}^{d-1}(-1)^j \chi_{\Lambda^j W_d}/d\), with displayed weighted dimension exactly 2^{d−1}/d. This is elementary, no Murnaghan–Nakayama needed.

For c_d on S_r, induce d-cycle class function on S_d tensor trivial on S_{r−d}. Cosets correspond to d-subsets; induced character formula on invariant subsets counts precisely those whose restriction is a d-cycle, giving c_d. For c_d(c_d−1), induce tensor two d-cycle indicators and trivial from S_d×S_d×S_{r−2d}; cosets are ordered disjoint d-subsets, so it counts ordered distinct d-cycles exactly. Induction multiplies the dimension by subgroup index. Hence weighted dimensions:
\[
 N(c_d)\le \binom r d\,2^{d-1}/d,\qquad
 N(c_d(c_d-1))\le \binom r{d,d,r-2d}(2^{d-1}/d)^2.
\]
For the m=1 term d=r−1, first bound is ≤O(2^r). Identity term c1(c1−1) has rank r(r−1), divided by same denominator gives1.

For m≥2, if m=2 then d=(r−1)/2 and multinomial ≤r·2^{r−1}; multiply 2^{2d}≤2^{r−1} gives poly(r)4^r. m=3 absent because r≡2 mod3. If m≥4, set x=d/r≤1/4 and using multinomial theorem for probabilities x,x,1−2x get
\[
 \binom r{d,d,r-2d}2^{2d}
 \le \exp\{r[-2x\log x-(1-2x)\log(1-2x)+2x\log 2]\}\le4^r .
\]
Indeed bracket f'(x)=2log(2(1−2x)/x)>0 on (0,1/4], f(1/4)=log4. Dividing by d² m(m−1) only improves the bound. Summing ≤r terms gives \(N(M)=O(\operatorname{poly}(r)\,4^r)\). For arbitrary odd prime r not restricting mod3 one can instead use unrestricted multinomial expansion 5^r, but PNT in AP permits the stronger base4.

## 5. Uniform curve sum using dimension budget
Over good auxiliary prime ℓ>r,h, regular S_r cover of P¹_z as just proved, puncturing at 0,∞ and all critical-value inverse images gives ≤h(r−1)+2 geometric boundary points. For any irreducible nontrivial χ, the proof of Zywina Proposition5.1 (https://davidzywina.github.io/papers/Quantitative-HIT.pdf, pp15–16) gives character sum ≤(boundary−2)dimχ√ℓ; geometric invariants zero because full geometric S_r, tame, and H_c¹ bound from GOS. For a general genuine representation of dim n, split off trivial part; average character is multiplicity of trivial, remainder contribution ≤h r n√ℓ by summing irreps. Apply to displayed signed combination above: sum over unramified z is \(\overline M |U(F_\ell)|+O(h r N(M)\sqrt\ell)\). Since actual solvable root-bearing types satisfy indicator≤M pointwise and M≥0, plus allow O(hr) degenerate z, candidate residue count
 \[
 \nu(\ell)\le \overline M(\ell+1)+O_h(\operatorname{poly}(r)4^r\sqrt{\ell})+O_h(r).
 \]
For r~κ log X, primes ℓ≥X^{2κ log4+η}, relative error to ℓ/r is o(1). Thus ν(ℓ)≤(1+o(1))ℓ/r uniformly; b_r exact not needed.


## 6. Larger sieve
Take q<1/3−κλ and η small, with \(\kappa(q−2\kappa\log4−\eta)>\sigma\); possible by stipulated σ and κ. Gallagher denominator with \(\log N=(\sigma+o(1))\log^2X\), auxiliary primes X^{2κlog4+η}≤ℓ≤X^q, as follows:
 \[
 \ge [\kappa(q−2\kappa\log4−\eta)−\sigma+o(1)]\log^2X>0.
 \]
Numerator O(X^q), so ≤O(X^q) owner choices per polynomial. Multiply bank size X^{κλ+o(1)} and O(X^{2/3}) actual contact fibre per p>X, proving density power saving since 2/3+q+κλ<1. No growing-degree LOTZ invocation and no non-solvable actual group bound.


Gallagher's larger sieve bound follows by noting that for unequal candidate pairs the sum of log ℓ over equal-residue primes is at most log N, while Cauchy–Schwarz bounds equal-residue pairs below by M²/ν(ℓ)−M at each ℓ, with M the candidate count. For one owner p>X, order the actual n in [X,2X] with n<p. Consecutive contacts with gap j≤H imply ∏_{i=1}^j(n+i)≡1 mod p, giving at most j residue solutions (the n are distinct mod p). Thus short gaps total O(H²), while long gaps total O(X/H). H≈X^{1/3} gives O(X^{2/3}) contact rows per prime. This proves the contact-fibre estimate used above.

## Genuine admissible factor-pattern families; why constant span was vacuous
For fixed c,s and all large n, T=(F+s)/p^h is n-rough: every prime ≤n divides F=n!/c and does not divide F+s. Thus any factor >1 is n-rough. If r distinct positive factors lie in an interval of length Cr with fixed C and r→∞, there is an elementary contradiction independent of owner or group: choose a fixed set of small primes with Euler product ∏(1−1/q)<1/(2C), and let M be their fixed product. In any interval length Cr the number of integers avoiding these primes is at most \((Cr+1)\prod(1−1/q)+O(M)<r\) for r large, whereas all the factors must avoid them since n exceeds these primes. Therefore growing-degree span≤Cr condition is indeed vacuous for actual rough-factor profiles. It is not a nontrivial arithmetic exclusion.

Nonvacuous prescribed family: for fixed C≥1 let pool be the first floor(Cr) primes strictly greater than r. For each r-subset of this pool, subtract its smallest element to obtain distinct offsets \(0=d_1<...<d_r\), and include \(P(U)=\prod(U+d_i)\). Span O_C(r log r) by ordinary PNT (largest pool prime O_C(r log r)); log coefficient height O_C(r log(r log r)) fits polylog X. Each offset tuple is admissible in the basic sieve sense: for q≤r, selected prime values are all nonzero modulo q, so normalized offsets miss residue −minimum; for q>r the set cardinality r cannot cover q residues. Thus by finite CRT there are integers a making all a+d_i avoid every prime≤n for any n (take sufficiently large positive representative); no assertion these give actual factorial-related T, but the elementary constant-span roughness obstruction is absent. Bank cardinality ≤binomial(floor(Cr),r)=exp((E(C)+o(1))r), E(C)=C log C−(C−1)log(C−1) (E(1)=0 by limit, single subset). Hence theorem applies with λ=E(C) and \(\sigma<1/[36(2\log4+E(C))]\) to these admissible actual cofactor pattern families in solvable-group branch. This supplies a concrete superpolynomial regime without the constant-span obstruction. For C=1 unique prescribed admissible tuple gives σ<1/(72log4).

Another useful example with no factorization assumption: one polynomial P_r(U)=U^r+U+1 for each r. Its derivative rU^{r−1}+1 has r−1 distinct nonzero roots; critical values 1+(1−1/r)u are distinct and none zero (if u=−r/(r−1) real, derivative positive since r odd). Thus regime ii holds, λ=0, coefficients height constant, and actual T=P_r(a) excluded in solvable-group branch for σ<1/(72log4). This shape is not trivially barred by roughness because P_r(0)=1, so any a multiple of all primes≤n makes P_r(a) n-rough. More generally banks of short-coefficient polynomials from fixed finite alphabet of size M cost λ≤log M and each chosen member meeting a solitary-branch condition. Such polynomial values need not factor into near-equal factors or have subpolynomial additive gaps from powers. Still highly structured cofactor representations, not a generic fact about actual T.

Scope: Solvable actual Galois group only, and prescribed small polynomial banks. Arbitrary singleton owner may evade all such representations, and growing-degree full S_r branch is unaddressed. No fixed-shift closure.
