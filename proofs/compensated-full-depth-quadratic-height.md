# Full-depth quadratic algebraic-height screens at compensated actual dyadic owners

December 30, 2026. The [rational-height theorem](compensated-tame-source-rational-height.md) counts compensated sources with small linear relations. This note treats a nondegenerate quadratic relation at the *full* owner modulus. It takes advantage of the actual norm bp^h of the generator, has no class-exponent hypothesis, and is distinct from the [uncompensated tame polynomial count](actual-companion-source-algebraic-height.md).

**Theorem.** Fix positive odd c=s²c₀, c₀ squarefree, and parity a∈{1,2}. Put d=ac₀, K₀=Q(√−d), and choose the same finite inverse-class integral ideal menu with norms b as in the rational-height theorem. At an actual p∤2c of exact depth h≥2, use the compensated source S modulo the entire ideal power 𝔭^h, i.e. the class of the conjugate cofactor generator after division by a generator δ of 𝔭^hJ. Write Z=L U, W=L V, δ=U+V√−d with L=2 for d≡3 mod4 and L=1 otherwise. Exclude the finitely many p dividing the class menu norms.

Consider p>P₀ K where K≥2 is a real coefficient bound and P₀ is a sufficiently large constant depending only on the fixed c and menus. Suppose some raw representative of S is a root modulo 𝔭^h of an integer polynomial F(T)=A T²+B T+C with coefficients of absolute value ≤K, A C≠0 and discriminant B²−4AC≠0. Then:

1. Among all even depths h=2j≥2 and all actual rows with p^j≤Y, the number of distinct candidate prime powers p^j (hence also distinct rational p) satisfying this condition is
$$
O_{c,ε}(K^{4+ε}\log(2YK))\quad(ε>0).
$$
Allowing the small omitted primes p≤P₀K costs O_c(K) for distinct candidate primes. In particular for ordinary p>X, h=2j≤2X^δ, p≤X^B and K=X^κ with 4κ+δ<1 (B>1 fixed), the affected actual integer and prime exponent rows n∈[X,2X] are o(X/log X); arbitrary p≤exp(X^θ) are allowed if 4κ+δ+θ<1. A fixed depth ceiling corresponds to δ=0.
2. For every fixed coefficient bound K, there are only finitely many candidate p at depths h≥3, of either parity. The bound on p is effective by Schinzel–Tijdeman for fixed rational quadratics with two distinct roots. For fixed K it also extends to linear profiles at every h≥3 and to degenerate quadratics at odd h≥3 (excluding the zero polynomial modulo p); even-depth degenerate quadratics retain the half-depth rational-height bounds.

The hypothesis concerns genuine compensated local source classes, not all conceivable cofactors. For class-number-one even rows the compensated class is the natural actual companion generator product. No exclusion of arbitrary actual singleton owners is implied.

## 1. Exact quadratic identity from the true owner norm

Use the source identity of the rational-height theorem at full modulus 𝔭^h: S=[s/V]=[Ls/W]. Since global units act transitively on raw representatives of a class, after multiplying δ by one of the global units we may take the raw representative Ls/W itself to satisfy F. This does not alter Z²+dW²=L²bp^h, and W is a p-unit. Clearing denominators gives
$$
C W²+B Ls W+A L²s²=k p^h
$$
for some integer k. From |W|≤C_c p^{h/2}, |A|,|B|,|C|≤K, one obtains |k|≤C_c K, independently of p,h. In particular for fixed K there is a finite menu of coefficients and k. Set
$$
T=2C W+B Ls,\qquad D=(B²−4AC)L²s²\ne0.
$$
Completing the square yields
$$
T²-4Ck p^h=D.
$$
This equation is derived from the genuine actual owner generator and local source, so it does not presume a polynomial ansatz for the cofactor norm. Its discriminant D is O_c(K²), a crucial bound independent of p,h.

## 2. Counting even-depth solutions uniformly

Write P=p^j, so T²−4 C k P²=D. If k≠0 and Ck is an integer square, signed factorization of D bounds the number of integer pairs (T,P) by O(τ(|D|)). If k≠0 and Ck is nonsquare (positive or negative),  T+2P√(Ck) is an algebraic integer of the real or imaginary quadratic field Q(√(Ck)) of norm D. There are at most τ(|D|)² integral ideals of norm |D|, uniformly in this field. At P≤Y both embeddings have absolute value O_c(KY): this follows from the bound on W and the bounds |k|,|C|=O_c(K). Their product in absolute value is |D|≥1. For a real field, the units relating two generators of the same norm and ideal have log spacing bounded below by an absolute positive constant, as in the rational-height theorem. For an imaginary field there are at most six units. Thus each triple A,B,C,k contributes O_c(τ(|D|)² log(2YK)) candidate P, with a harmless fixed constant even when the norm D is negative. The elementary divisor bound converts τ(|D|)² to O_{c,ε}(K^ε).

If k=0, the original quadratic in W has at most two integer roots (C≠0), each |W|≪_c K, by the elementary root bound and |C|≥1. For a nonzero W (as actual support requires) the norm gives Z²−L² bP²=−dW²≠0. The same norm-ideal count or ordinary integer factorization if b is square yields O_{c,ε}(K^ε log(2YK)) candidate P. There are O_c(K⁴) choices of A,B,C,k. This completes the claimed count; it includes d=1,3 and their extra roots of unity without a separate Gaussian zero branch, since D≠0.

For the ordinary exponent consequence, each p>X with ord_{p²}(2)=p ord_p(2) has at most one contact row in [X,2X]. Use Y=X^{B X^δ} or exp(X^{θ+δ}), respectively, and choose ε small within the strict exponent condition. The small excluded p≤P₀K are absent for sufficiently large X, or their O(K) count is negligible.

## 3. Fixed coefficient height at every h≥3

For k≠0, the equation gives
$$
p^h=(T²-D)/(4Ck).
$$
The right side is a fixed rational quadratic with two distinct complex roots because D≠0. The classical effective finiteness result of Schinzel–Tijdeman, *On the equation y^m=P(x)*, Acta Arith. **31** (1976), Corollary 1 ([primary article](https://matwbn.icm.edu.pl/ksiazki/aa/aa31/aa3129.pdf)), applies to integer T,p with p>1 and h>2. For k=0 there are only finitely many possible nonzero W; use p^h=(Z²+dW²)/(L²b), again a fixed rational quadratic with two distinct roots. The finite coefficient/menu union gives effective finiteness independent of the actual row and of h.

For completeness, linear profiles at fixed K reduce to the fixed rational-height theorem at the upper-half modulus and hence have only finitely many candidate p at all h≥3. If A≠0 and C=0, division by the unit root reduces to a linear relation or impossible monomial. If A,C≠0 and B²−4AC=0, the identity 4AF(T)=(2AT+B)² implies that S reduces to the bounded rational class [−B/(2A)] modulo 𝔭^{ceil(h/2)} for sufficiently large p (B≠0). For odd h, this is exactly the upper-half modulus, giving effective finiteness by the earlier theorem. For even h it is the half-depth modulus, so the half-depth rational-height count, including its Gaussian exception branch, applies instead. We make no claim here of a uniform finite exceptional set across all unbounded even depths in the degenerate quadratic case.

These restrictions are arithmetic consequences of actual owners and do not establish the fixed-shift squarefree-infinitude conjecture.
