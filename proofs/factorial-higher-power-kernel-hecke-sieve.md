# Higher-power kernel sieve for actual shifted factorials via ordinary number-field large sieve

2 January 2027. AI-assisted partial theorem. Extends the actual quadratic-kernel large sieve theorem to every fixed power r≥2, including composite r. No higher-order optimized character sieve or GRH is needed. It uses a self-contained primitive-character large sieve in a fixed number field, standard Kummer characters and PNT in fixed progressions. It is an upper-tail repeated-power-divisor restriction, not a squarefree-infinitude result.

The final addendum below strengthens the bound to δ<1/(6φ(r)), and replaces representative height by the radical of the nontrivial class.

## Theorem

Fix a finite menu C of distinct nonzero signed integer shifts and an integer r≥2. For sufficiently large n put

    B_c(n)=n!/|c|+sgn(c).

For any positive rational a, define its r-free representative d_r(a)=product_p p^(v_p(a) mod r), with exponents taken in {0,...,r−1}. It is positive integer and a=d_r(a) u^r for positive rational u. In particular it is the representative of a in Q_{>0}^×/(Q_{>0}^×)^r.

Let t=phi(r), the degree of K=Q(zeta_r). Fix 0<delta<1/(12t) and epsilon>0 small enough that 2/3+4t delta+epsilon<1. Put

    D=floor(exp(delta (log X)^2/loglog X)).

Outside O_(C,r,delta,epsilon)(X^(2/3+4t delta+epsilon)+X^(33/34)) physical rows X≤n≤2X, one has simultaneously:

- Every individual d_r(B_c(n))>D.
- For every arbitrary finite signed product a=product_i B_(c_i)(n_i)^e_i with integer powers and arbitrary retained physical source rows, the representative d_r(a) is either 1 or greater than D. There is no bound on number of inputs or exponent sizes.
- In particular every genuine r-th-power divisor z^r|B_c(n) satisfies z<(B_c(n)/D)^(1/r), independently of the cofactor's shape.

The same inventory method at D=X^A for any fixed A>0 removes O_(C,r,A,epsilon)(X^(2/3+epsilon)) rows for the nontrivial joint-kernel assertion, and O_(C,r,A)(X^(33/34)) with the individual exact r-th powers also excluded.

For every fixed r, there is kappa>0 such that on density-one choices of integer block starts n in [X,2X], the classes of all normalized values in blocks n≤n'≤n+H, H=floor(kappa sqrt(log X/loglog X)), with all distinct menu shifts, are linearly independent in Q_{>0}^×/(Q_{>0}^×)^r as a module over Z/rZ. In particular no product with exponent vector nonzero modulo r is an exact rational r-th power. This last assertion uses the prime-power-free representatives for each prime divisor of r and private factors of the full normalized values, as detailed in Section 5.

## 1. Local r-th power characters of actual joint products

For each fixed shift, all prime factors of B_c(n) exceed n, and B_c(n)≡sgn(c) mod every q≤n. Thus a rational product a from rows in [X,2X] is a q-unit and a≡sigma mod q for each rational prime q≤X, with sigma=product_i sgn(c_i)^e_i in {−1,1}. Taking d=d_r(a), a=d u^r where u is a q-unit for every q≤X. Consequently

    sigma d ≡ u^(−r) mod q

is an r-th power in F_q^× for q≤X. Every constituent prime of d exceeds X.

Let K=Q(zeta_r) and take X large so all rational primes dividing r are ≤X. For each fixed sign sigma, attach the Kummer character of the class sigma d in K^×/(K^×)^r to every candidate nontrivial d (positive r-free integer d≤D, all prime factors >X). This is the finite-order character of Gal(Kbar/K) given by

    g ↦ g((sigma d)^(1/r))/(sigma d)^(1/r) ∈ μ_r.

By class field theory it is a finite-order primitive Hecke character of K, with values on unramified primes given by the r-th power residue symbol (equivalently the Kummer Artin character). For r≥3 the field is totally imaginary, so finite-order archimedean components are trivial. For r=2 use the already proved rational quadratic result (or the ordinary Dirichlet large sieve directly), hence below we may suppose r≥3.

For fixed sigma, two different candidate d produce distinct characters: equality of the Kummer characters would make the ratio of their roots fixed by Gal(Kbar/K), so d/d' would be an r-th power in K. At every prime p in their constituent supports p>X, K/Q is unramified because p∤r. The normalized valuation of d/d' at any prime ideal above p is just v_p(d)−v_p(d'), between −(r−1) and r−1. An r-th power would make it divisible by r and therefore zero. Hence all exponent coordinates agree, contradicting distinctness. The two signs may be counted separately; they do not need to define disjoint character families.

At an ideal prime above p∤rd, sigma d is a unit and its r-th root lies in an unramified extension (take a root in a sufficiently large residue extension and lift by Hensel, as r is a unit). At primes above p|d with p∤r, the Kummer extension is tame, since its degree divides r, and the finite character conductor exponent is at most one. At the finitely many primes above r, the local Kummer groups K_v^×/(K_v^×)^r are finite by the unit filtration in a local field; thus only finitely many local characters and conductor exponents occur, with bound depending only on r. Hence the primitive conductor satisfies

    N(f_d) ≤ C_r N(rad(d) O_K) ≤ C_r d^t.                    (1)

For a genuine candidate class from a product of normalized values, every prime ideal over q≤X, q∤r, is unramified and sigma d is an r-th power in its residue field by the preceding congruence. Its Kummer character is therefore 1 at that prime ideal. This is the crucial prescribed local-character condition. It does not require selecting a unique r-th power root globally.

## 2. Ordinary primitive-character large sieve on a fixed field

Here is the elementary form of the large sieve that we use; it is the character version of Huxley's large sieve over algebraic number fields (Mathematika 15 (1968), 178–187, DOI 10.1112/S0025579300002540). For clarity the derivation for our setting is recorded.

Fix an integral basis ω_1,...,ω_t of O_K. Let a_alpha be coefficients supported on algebraic integers alpha=sum n_i ω_i with |n_i|≤L. For moduli ideals q of norm ≤Q and primitive multiplicative characters chi of (O_K/q)^× (extended by zero), one has

    sum_(Nq≤Q) (Nq/phi(q)) sum_(chi primitive mod q)
       |sum_alpha a_alpha chi(alpha)|²
       <<_K (L+Q^(2/t))^t sum_alpha |a_alpha|².               (2)

To see the additive version, every additive character of O_K modulo an ideal q is of the form alpha↦e(Tr(beta alpha)), with beta in q^(-1) Diff^(-1) modulo Diff^(-1), where Diff is K's different. The exact conductor is the largest ideal on which the character is trivial, so primitive additive characters for distinct ideals are distinct. For two distinct primitive characters with conductor norms ≤Q, choose their difference beta−beta' modulo the trace-dual lattice. A nonzero representative belongs to (q q')^(-1) Diff^(-1), since subtraction respects both denominators. Its principal ideal is contained in that fractional ideal, so its nonzero absolute algebraic norm is at least

    1/(Nq Nq' N(Diff)) ≥ c_K/Q².

Write its trace coordinates modulo one as Tr((beta−beta')ω_i) in [−1/2,1/2]; subtracting a trace-dual lattice element achieves these choices. The invertible fixed linear map from trace coordinates to Minkowski embeddings shows that if all coordinates had absolute value <c'_K Q^(-2/t), all archimedean embeddings would have that bound up to a fixed factor, contradicting the norm lower bound. Thus the primitive additive frequencies in the t-dimensional coefficient torus are separated in sup distance modulo one by Delta≍_K Q^(-2/t).

For Delta-separated torus points and coefficients in the box |n_i|≤L, the additive large sieve is O_t((L+Delta^(-1))^t). One short proof uses duality and the product of one-dimensional weights (sin(pi s n)/(pi s n))², value 1 at n=0, where s=min(Delta/3,1/(3 max(L,1))). These weights are bounded below by an absolute positive constant on |n|≤L. Their Fourier series is the periodized triangle s^(-1) sum_(k∈Z)(1−|theta+k|/s)_+, supported at torus distance ≤s. The product weight majorizes the box up to a t-dependent factor, and its bilinear sum over separated frequencies has only diagonal terms, of size s^(-t). Hilbert-space duality gives the additive bound.

For a primitive multiplicative character chi modulo q choose a primitive additive psi mod q. Its Gauss sum tau(bar chi)=sum_(v unit mod q)bar chi(v) psi(v) satisfies

    sum_(v unit) bar chi(v) psi(v alpha)=tau(bar chi) chi(alpha)
    |tau(bar chi)|²=Nq.

Indeed unit alpha gives the formula by substitution. If alpha is not a unit, choose an ideal prime p|q with p|alpha. Primitivity provides a unit u≡1 mod q/p with chi(u)≠1, as otherwise chi factors through q/p. Then (u−1)alpha∈q and multiplying v by u forces the sum to vanish. Parseval on the finite additive ring gives the norm identity. Such primitive additive psi exists at every ideal q by the trace parametrization/CRT (one can choose local dual coordinates of full denominator at each prime power). Orthogonality over all multiplicative characters modulo q now gives

    (Nq/phi(q)) sum_(chi primitive) |sum a_alpha chi(alpha)|²
       ≤sum_(v unit mod q) |sum a_alpha psi(v alpha)|².

All psi(v ·) on the right are distinct primitive additive characters of conductor q. Sum over q and use the additive separation bound to obtain (2). The trivial conductor contributes its single character and is handled by the same bound or directly.

A primitive finite-order Hecke character of totally imaginary K with conductor q restricts on principal ideals prime to q to a multiplicative character modulo q, trivial on global units. Explicitly the idele product formula expresses its principal-ideal value (up to the reciprocal convention) as the product of its local unit characters at primes dividing q; the infinite components are trivial and the other finite-place unit actions are trivial. This residue character is primitive because its local factors have exactly the corresponding local conductor exponents of the original Hecke character, by definition of primitive conductor. Factoring through a smaller ideal would reduce one of those exponents. At most h_K distinct primitive Hecke characters induce the same residue character, because their quotient is trivial on principal ideals and hence is an ideal-class character, of which there are h_K. This factor is fixed.

## 3. Large-character test family for rough r-free representatives

Let Q=C_r D^t with C_r large enough for (1), and take T=floor(Q²) (rounding harmless). The candidate d are positive r-free integers 1<d≤D, all constituent primes >X, and with prescribed local Kummer character 1 at every ideal prime above rational primes q≤X, q∤r. Count each sign separately.

Set k=ceil(log T/log X) and y=T^(1/k)≤X. For each rational prime ell≡1 mod r in (y/2,y], choose exactly one prime ideal above ell, whose norm is ell (total split in the fixed cyclotomic field; primes dividing r are omitted). PNT in the fixed progression gives P≫_r y/log y such primes for large X. Take the set S of products of k distinct chosen prime ideals. Unique ideal factorization, and distinct rational supports, make these ideals distinct. They have norm ≤T and cardinality

    |S|=binom(P,k) ≥ T/(C_r k log X)^k,                     (3)

since P≫k for the fixed-power and superpolynomial D ranges under consideration.

Every candidate's Kummer character equals 1 at every ideal of S, by the local residue condition and multiplicativity. Choose an ideal class containing at least |S|/h_K of these ideals. Multiply each ideal in this subset by the same fixed integral ideal b in the inverse class, chosen coprime to the finitely many primes over r (a representative coprime to any fixed finite set exists by weak approximation). Since b is fixed and d rough, b is coprime to every candidate conductor for large X. Each product is principal, of norm O_K(T). Choose an integral generator alpha for each product, balanced by a unit so that every archimedean absolute value is O_K(T^(1/t)). Existence follows from the logarithmic unit lattice in the fixed field: translate the vector of log absolute values minus their mean into a fixed compact fundamental domain (K totally imaginary, so complex embeddings have equal multiplicity). In a fixed integral basis the coefficients of all such alpha are O_K(T^(1/t)). Distinct product ideals give distinct chosen generators.

With a_alpha=1 on these generators, each candidate primitive Hecke character has sum of magnitude at least |S|/h_K: its value at every principal product is its fixed unit-modulus value at b, since the selected test ideals all have value 1. Depending on the principal-ideal convention the residue character gives this value or its inverse, which has the same constant phase and magnitude. Apply (2) with L=O_K(T^(1/t)) and Q, using the fixed h_K multiplicity bound for residue characters, and drop weights Nq/phi(q)≥1. Since T≈Q², the large sieve bound is O_K(T |S|). Hence the number of candidates of each sign is at most

    O_K(T/|S|) ≤ O_r((C_r k log X)^k).                       (4)

For D=X^A fixed, k=O_r,A(1), so the inventory size is polylogarithmic and hence O(X^zeta) for any fixed zeta>0. If A<1 there are no nontrivial rough d anyway.

For D=exp(delta(log X)^2/loglog X), with integer rounding understood,

    k=(2t delta+o(1)) log X/loglog X,
    log(C_r k log X)=(2+o(1))loglog X.

Thus (4) is X^(4t delta+o(1)). No epsilon-power conductor loss is present, and r is fixed throughout. All test primes are ≤X and grow rapidly since y=T^(1/k)≥X^(1/2) for large X.

## 4. Transfer to literal actual rows and unrestricted joint products

Take the union over the two signs of the small candidate inventory. For each candidate d>1 select one actual integer prime constituent p|d (>X). Pool the selected prime coordinates. Discard each physical row n in [X,2X] where any selected p is an exterior contact p|n!+c for a menu member c, n<p.

The uniform elementary factorial gap estimate is O(X^(2/3)) such rows per p,c: a consecutive gap h requires product_(i=1)^h(n+i)−1=0 mod p at distinct physical starts, at most h starts per h; small gaps≤R total O(R²), longer gaps O(X/R); choose R=ceil(X^(1/3)). Hence the discarded count is O(X^(2/3+4t delta+epsilon)) at superpolynomial height, or O(X^(2/3+epsilon)) at fixed-power height.

For any arbitrary joint rational product from the retained rows, if its nontrivial representative d_r(a)≤D, it belongs to a candidate sign inventory by Section 1. Its selected constituent p has v_p(a) nonzero mod r, hence one of the source normalized values genuinely has a p factor. That source row should have been discarded, contradiction. This proves the unrestricted joint statement with no bounds on exponent weights or number of source rows.

For individual values also discard rows with d_r(B_c(n))=1. They satisfy the fixed-degree polynomial-factorial equation n!=|c|(u^r−sgn(c)). Bui–Pratt–Zaharescu, Power savings for counting solutions to polynomial-factorial equations, Advances in Mathematics 422 (2023), Theorem 1.1 (arXiv:2204.08423), gives O_(C,r)(X^(33/34)) such rows unconditionally, for every fixed degree r≥2. This proves the individual lower bound.

If z^r|B_c(n), then d_r(B_c(n))|B_c(n)/z^r, yielding the claimed upper-tail power-divisor exclusion. This restriction concerns high r-th-power divisors of arbitrary support, not arbitrary prime-square owners when r>2.

## 5. Local growing rank modulo arbitrary fixed r

For each prime ell dividing r apply the prime-ell version of the individual kernel bound just proved (and the ordinary rational proof when ell=2), choosing a common small delta less than all relevant allowed constants. Remove the union of the finitely many exceptional sets. Each retained row-shift label i=(n_i,c_i) has ell-free representative d_(ell,i)>D for all ell|r.

For any distinct two labels at the same n, their full normalized values have gcd1 because common exterior p would divide fixed nonzero c_i−c_j. For different rows, every common p> X divides the nonzero integer c_i product_(k=n_i+1)^n_j k−c_j (order n_i<n_j, otherwise interchange). Therefore, since d_(ell,i) divides B_i,

    log gcd(rad(d_(ell,i)), B_j) ≤ |n_i−n_j| log(2X)+O_C(1)

for distinct rows. The same-row different-label cost is zero. Recall d_(ell,i) has exponents in [0,ell−1], so deleting all of its prime factors appearing in any other full normalized value costs at most

    (ell−1) sum_(j≠i) log gcd(rad(d_(ell,i)), B_j).

For a finite label collection satisfying per-label spatial spread sum_(j≠i)|n_i−n_j|≤c_r delta log X/loglog X with a sufficiently small constant c_r, this is less than half log D for large X. Thus every label i and every ell|r has a private ell-free factor >sqrt D all of whose primes divide no other full normalized value; pick one such p_(ell,i). Its actual valuation v_p(B_i) is not divisible by ell.

Given any exponent vector (e_i) not identically zero modulo r, choose an i and prime ell|r such that v_ell(e_i)<v_ell(r) (with e_i=0 ignored). The private prime p_(ell,i) contributes valuation e_i v_p(B_i) to the product, because no other B_j contains it. Since v_p(B_i) is an ell-unit, this valuation is not divisible by ell^v_ell(r), hence not by r. The product is not a rational r-th power. This proves module independence even for composite r.

In a contiguous block of H+1 rows with all m fixed shifts per row, the spatial spread per label is ≤m H(H+1)/2. Choose H=floor(kappa sqrt(log X/loglog X)) with fixed sufficiently small kappa so the condition holds for all ell|r. Remove block starts within H of any originally discarded row or beyond the dyadic boundary. Since each finite-prime-power-sieve exception count is O(X^tau) with some fixed tau<1, and H=X^o(1), the removed starts are o(X). Every other block has all labels retained and the module-independence conclusion.

## Scope

This is a joint local-power class result for genuine fixed shifted factorial values and arbitrary r-free kernels. It uses the ordinary number-field large sieve, not an optimal order-r large sieve, so no delicate cube-free-index or higher-character-sieve hypotheses are required. The conductor bound is a fixed-field local Kummer argument. No unproved hypothesis about distribution of primes or zeros is used beyond established PNT in fixed progressions and standard class field theory. It controls the very high end of repeated r-th-power divisors and growing local power-class rank, but does not exclude arbitrary intermediate or small exterior p² owners for r=2. No fixed-shift squarefree-infinitude conclusion follows.


---

# Improved smooth test sets and radical kernels in factorial power-class sieves

2 January 2027. AI-assisted quantitative strengthening of the ordinary rational and fixed-field Hecke pseudosquare kernel theorems. It halves the candidate-bank exponent by allowing multiscale products and repeated split primes, proved here by elementary PNT and bin counts (no uniform restricted-prime smooth-number theorem is required). For higher powers it also upgrades from representative height to radical height. This is not squarefree-infinitude.

## 1. Elementary multiscale split-prime test inventory

Fix r>=2 and a large X. In the rational quadratic case take all odd primes; in the cyclotomic Hecke case take primes ell≡1 mod r and choose one fixed prime ideal above each of them. Test elements in the first case are positive integers, in the second integral ideals. Their permitted prime constituents have norm ell<=X and lie in the prescribed character-value-one family. Repetition of these prime constituents is allowed, since the ordinary primitive-character large sieve does not impose squarefree test support.

Let T>1, u=log T/log X. Assume u→∞, u=O(log X/loglog X), and loglog X=o(u log u), as in the superpolynomial height regime used below. Choose an even positive integer k equal to u(1+1/log u)+O(1). Put L=floor(log X),

    S=ceil(k L-log T),   m=floor(S/k),   R=S-km.

Then for large X, S>0, R is an integer 0<=R<k, and m∼log X/log u→∞. Indeed k/u=1+1/log u+O(1/u), so S/k=L−(u/k)log X+O(1/k)∼log X/log u; rounding L changes this only by O(1). All the bins

    I_j=(exp(L-j-1), exp(L-j)],     0<=j<=2m+1

consist of numbers ≤X and ≥X^(1-o(1)). By the prime number theorem in the fixed progression (or ordinary PNT for odd primes) each bin contains at least

    c_r exp(L-j)/log X

permitted primes for large X, with c_r>0 fixed. This is uniform over all listed bins: their lower endpoints tend to infinity uniformly, and the two endpoints have a fixed ratio e. The PNT's relative error therefore tends to zero at both, giving the fixed positive relative interval count. In the number-field case the chosen prime ideals have these same norms.

We need ordered bin assignments j_1,...,j_k with sum S. First use coordinates in [0,2m] with sum km. Since k is even, the coefficient of x^(km) in (1+x+...+x^(2m))^k is the sum of squares of the coefficients of its half power: those coefficients are symmetric and have support [0,km]. By Cauchy–Schwarz this coefficient is at least

    (2m+1)^k/(km+1).

Add 1 to the first R coordinates of each such assignment. This is injective, puts all coordinates in [0,2m+1], and gives sum S.

For each assignment choose an ordered tuple of permitted primes from the corresponding bins, with repetitions allowed. Their product has norm at most exp(kL−S)<=T. Distinct assignments give disjoint ordered tuple families because the bins are disjoint. The count in each assignment is at least

    (c_r/log X)^k exp(kL−S) >= e^(−1) T (c_r/log X)^k,

by the choice S=ceil(kL−logT). Unique integer factorization or ideal factorization shows that at most k! ordered prime tuples yield the same product element, even if some constituents repeat. Consequently the test set S_test of distinct permitted-prime products has size at least

    e^(−1) T (c_r (2m+1)/log X)^k / ((km+1) k!).

Taking logarithms and using m∼log X/logu, k∼u, gives

    log(T/|S_test|) <= log k! + O_r(k loglog u + log(km+1))
                     <= (1+o(1))u log u.                    (1)

This matches the leading Dickman smoothness loss here and holds for the fixed split-prime progression, without invoking a smooth-number asymptotic. All tested constituents are ≤X, so every candidate's local prescribed character condition applies to them and repeated powers still have character value 1.

For fixed polynomial height D=X^A the earlier bounded-k distinct-prime interval test construction already gives a polylogarithmic candidate count; we retain that simpler method in this range.

## 2. Radical r-class inventory and improved exponents

Keep the notation of the rational joint ordinary-LS kernel theorem and its fixed-field higher-power extension. For fixed r>=2, let t=phi(r) (t=1 in the rational quadratic case). For a positive rational a, let d_r(a) be its positive r-free representative, and define k_r(a)=rad(d_r(a)), the product of the distinct primes whose net valuations are nonzero modulo r. We now inventory nontrivial r-free integers d with

    rad(d)<=D,   all prime constituents >X,

rather than d<=D. This is still a finite family, since each exponent is in {1,...,r−1}; d itself can be as large as D^(r−1). The Kummer character construction, local sign and unramified valuation argument give distinct primitive characters for distinct d (with fixed sign) exactly as before. Their conductors satisfy

    N(f_d) <= C_r N(rad(d) O_K) <= C_r D^t,

where K=Q(zeta_r) and t=[K:Q]. At p|d, p>X, ramification is tame so the conductor exponent is at most one. The fixed primes over r cost only a constant. The character-value-one condition at all ideal primes above rational q<=X, q not dividing r, is unchanged for actual joint normalized products. For r=2 the representative is squarefree and radical equals d; the ordinary Dirichlet character argument applies.

Take T≈(C_r D^t)^2 (T=D² in the rational case), the ordinary large sieve test length used in the prior notes. In the number field, use the test ideals of Section 1, choose an ideal-class subset of fixed proportional size, multiply by a fixed inverse-class representative coprime to candidate conductors, and choose balanced principal generators, exactly as in the audited Hecke sieve. Repeated ideal factors do not affect any of these steps. Their norms are ≤O_K(T) and the corresponding coefficients lie in the required box. The ordinary primitive-character large sieve therefore gives candidate count O_r(T/|S_test|) (sum separately over the two signs), as before. In the rational case it gives the same bound directly with integer coefficients on S_test.

Now set D=floor(exp(delta (log X)^2/loglog X)). Then

    u=log T/log X=(2t delta+o(1)) log X/loglog X,
    log u=(1+o(1))loglog X.

Inserting (1) shows the candidate inventory has size

    <= X^(2t delta+o(1)),                                  (2)

rather than X^(4t delta+o(1)) from the former single-bin prime product test. The improvement applies simultaneously to radical-bounded nontrivial classes in the higher-power case, and uses only PNT in fixed progressions.

For each candidate choose one prime constituent p and discard every original physical row n in [X,2X] with actual exterior contact p|n!+c for any fixed menu shift and n<p. The fixed-residue factorial gap argument gives O_C(X^(2/3)) rows per p, hence the total is O_(C,r,delta,epsilon)(X^(2/3+2t delta+epsilon)). For individual classes also discard exact r-th powers via the fixed polynomial-factorial theorem, O_(C,r)(X^(33/34)), as in the original kernel proof.

Consequently for delta<1/(6t) and epsilon with 2/3+2t delta+epsilon<1, outside these o(X) original rows:
- every individual normalized value B_c(n) has radical k_r(B_c(n))>D;
- every arbitrary signed rational monomial in retained normalized values has either trivial r-class or k_r(a)>D.

When delta<31/(204t) one may choose epsilon so that the exceptional count is O_(C,r,delta)(X^(33/34)). For fixed D=X^A, radical-bounded candidates similarly give O(X^(2/3+epsilon)) nontrivial joint exceptions by the original bounded-length test inventory, plus the individual exact-power exceptions. These strengthen the earlier bounds without altering their scope: a genuine r-th-power divisor z^r has normalized cofactor divisible by d_r(B_c(n)), hence also by the now-large k_r(B_c(n)); the full value need not be r-free.

## 3. Weighted rank and error consequences of the radical version

For prime ell=r, the row-span of the actual valuation incidence matrix modulo ell now has nonzero support weight sum_(p in support) log p > log D, not merely exponent-weighted representative height. Thus deleting any coordinate bank whose prime product is at most D preserves all row-subspace ranks. The same column-basis incidence argument gives rank >=c m X^(-2/3) for m actual retained row-shift labels. For local private factors, use radical(d_ell(B_i))>D and delete primes present in any other full normalized value: logarithmic loss is bounded by the shared-gap transfer sums with no ell−1 multiplier. The already established local growing rank remains valid, including composite r by testing a private ell-unit prime for each ell|r.

For genuine ell-th-power-divisor cofactors modeled by a k-dimensional F_ell power-class subspace with per-label error radical ≤E, choose R independent actual cofactor classes from the covered labels, R>=c m X^(-2/3). A linear relation supported on at most T=floor(log D/log E) of the model vectors (E>1) has corresponding actual product class with radical at most E^T<=D: coefficients in {0,...,ell−1} may multiply exponents but do NOT enlarge prime support. The joint sieve forces a trivial class, contradicting independence unless the relation is empty. Hence the model-column nullspace has minimum Hamming distance >T (or is trivial), and q-ary sphere packing gives

    sum_(j=0)^floor(T/2) binom(R,j)(ell−1)^j <= ell^k

when T<R, while T>=R forces k>=R. For polynomial-height error radicals E<=X^A and dense actual coverage, R>=c X^(1/3), so

    k >= (delta/(6 A log ell)+o(1)) (log X)^2/loglog X.

There is no extra ell−1 penalty because the improved kernel theorem uses radical height. For an exact approximate-rank bound when E^(k+1)<=D, use fundamental model relations of length at most k+1; each such actual relation has radical ≤D and is forced trivial, so actual row rank≤k and coverage O(k X^(2/3)). Error-free models give the same bound directly. Composite r-th-power removals preserve all prime-ell classes for ell dividing r, so any corresponding model can be projected to an ell-class model.

These are stronger quantitative and radical-support constraints on actual power classes and structured owner/cofactor coverage. They do not rule out an unrelated extra prime of even valuation on one row, and no fixed-shift squarefree-infinitude conclusion follows.


## Simultaneous global rank modulo every prime divisor of r

Apply the prime-ell sieve for each prime ell dividing r and intersect the retained sets, with a common admissible delta. The actual incidence matrix over F_ell has row vector (v_p(B_i) mod ell)_p for each retained label i=(n_i,c_i), and each column is nonzero in at most C_C X^(2/3) labels by the physical gap estimate. Every row is nonzero. In a row span of dimension m choose m pivot columns on which restriction is injective. Every original nonzero row lying in the span must have nonzero value in at least one pivot column, so at most C_C m X^(2/3) labels lie in this span. Greedily choose a common list independent over every F_ell: after m labels are chosen, the forbidden union of spans has at most omega(r) C_C m X^(2/3) original labels. For a dense retained family this produces Ω_(C,r)(X^(1/3)) labels simultaneously independent over all prime ell dividing r. Their r-class representatives form a free module on those labels: any nonzero coefficient vector modulo r has a prime ell|r for which the least ell-adic valuation v of its coefficients is less than v_ell(r); dividing the relation of actual integer valuations by ell^v and reducing modulo ell contradicts independence.
