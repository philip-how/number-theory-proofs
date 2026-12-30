# True-depth algebraic-height growth of actual companion aggregates at high depth

December 30, 2026. This extends [high-depth wild order](actual-companion-high-depth-wild-order.md) from roots of unity to all bounded-degree algebraic profiles, and complements the [large-prime tame-height census](actual-companion-source-algebraic-height.md). The modulus is the **true** owner modulus p^h, not an artificially deeper one.

**Theorem.** Fix positive odd c, the even class annihilator H for each parity, and a polynomial degree bound D≥1. There is an effectively computable constant A=A(c,H,D)>0 such that whenever p≥5 is an actual prime owner of exact depth h=v_p(2^n+c)≥2, and some raw representative of its genuine H-power companion product modulo the oriented prime ideal power is a root modulo p^h of a nonzero p-primitive integer polynomial of degree at most D with coefficient height at most K≥2, we have
$$
h\le A p\log(2pK)\log(2h).
$$
Here p-primitive means at least one coefficient is prime to p. In particular for each fixed actual p as h tends to infinity through true contacts, every such polynomial must have coefficient height K≥exp(c_{c,p,H,D} h/log(2h)) for sufficiently large h. More generally when h/(p log(2p) log(2h))→∞, the uniform bound gives log K≫_{c,H,D} h/(p log(2h)). No assertion of nonexistence of actual h=2 owners is made.

## 1. The exact actual source and a nearby algebraic root

Write c=s²c₀, c₀ squarefree, n=2m+ε, a=2^ε, d=ac₀, E=Q(√−d), η=a2^m+s√−d. Norm η=a(2^n+c), all its odd primes are uniquely split-oriented (none divides 2c). For each actual oriented prime ideal over q let γ_q generate its H-th power, norm q^H. Dividing the global η^H by a^(H/2) removes its fixed dyadic factor. The actual product of the conjugate generators of the other primes, with their actual valuations, in the global-unit quotient modulo 𝔭^h has the representative
$$
z=C\barγ_p^{-h},\qquad C=(4c)^{H/2}.
$$
This is the same exact identity at the true depth as in the high-depth wild-order theorem. At each chosen split completion E_𝔭=Q_p the number z is a p-adic unit. If a polynomial F as in the theorem has a root representative, choose a global unit ζ so F(z₀)≡0 mod p^h with z₀=ζ z∈Z_p^×. There are finitely many such units.

The p-primitive Gauss-norm root argument of [the deeper finite-window theorem](actual-deeper-source-finite-window-height.md) supplies an algebraic root α of F in an algebraic closure of Q_p with
$$
v_p(z₀-α)\ge h/D,
$$
where v_p(p)=1 (if z₀ is a root exactly, view the valuation as infinite). In particular α is a p-adic unit, since h/D>0 and z₀ is a unit. Its algebraic degree over Q is at most D. A constant polynomial cannot satisfy the root condition.

## 2. Either coefficient height is already large, or the root is in Q_p

We record a uniform elementary separation estimate for distinct Q-conjugates of α. Let f be its primitive irreducible integer minimal polynomial, degree m≤D and leading coefficient b>0. By Gauss's lemma f divides F up to integer content, so b≤K. Every complex root of F has magnitude ≤1+K by the elementary Cauchy bound, since its nonzero leading coefficient is integral. The coefficients of f hence have magnitude O_D(K^{D+1}) by expanding the product of its roots. The polynomial
$$
f_*(T)=b^{m-1} f(T/b)
$$
is monic integral with roots bα_j (the distinct conjugates of α). Its nonzero integer discriminant has magnitude ≤C_D K^{C_D}, either by the product of root differences or by its resultant. Since every bα_j is an algebraic integer, the p-adic valuations of all their differences are nonnegative. The discriminant product therefore gives for any distinct conjugates α,β
$$
v_p(α-β)\le v_p(bα-bβ)\le C_D\log(2K)/\log p
$$
after enlarging the fixed constant. This applies to all embeddings in the chosen algebraic closure of Q_p.

If h/D≤C_D log(2K)/log p, the height is already high enough for the stated theorem (indeed h≪_D log(2K)/log p). Otherwise α is strictly closer to z₀∈Q_p than to any different Q-conjugate. For any automorphism σ of the algebraic closure fixing Q_p, the invariant valuation gives v_p(z₀−σ α)=v_p(z₀−α), hence v_p(σ α−α)≥v_p(z₀−α). This forces σ α=α by the strict separation just proved. Thus α belongs to Q_p. This is the elementary Krasner argument, and it matters here because the place of the compositum E(α) above p then has ramification and residue degrees both one.

The absolute logarithmic Weil height of α is O_D(log(2K)): either use its primitive minimal polynomial and the root bound just proved, or directly apply the definition h(α)=(log b+Σ_j log max(1,|α_j|))/m. If z₀=α as algebraic numbers, the complex magnitude of z₀ is C p^{−Hh/2}. Every nonzero root of F has magnitude at least (1+K)^(-1), by applying the Cauchy bound to the reversed polynomial after removing a monomial factor. Consequently log(1+K)≥(Hh/2)log p−log C, which already implies the theorem after enlargement of its constant. We may thus suppose the multiplicative form below is nonzero.

## 3. Classical p-adic logarithmic form bound

Use Kunrui Yu, *p-adic logarithmic forms and group varieties II*, Acta Arith. 89 (1999), Theorem 1 and the explicit first-page consequence ([primary paper](https://matwbn.icm.edu.pl/ksiazki/aa/aa89/aa8944.pdf)). With three algebraic unit factors at a place of ramification and residue degrees one in a bounded-degree field, it gives
$$
v_p(\alpha_1^{b_1}\alpha_2^{b_2}\alpha_3^{b_3}-1)
\ll_D \frac{p}{(\log p)^2}\prod_{j=1}^3\max(h(\alpha_j),\log p)\,\log B
$$
for nonzero form and B≥max(3,|b_j|), provided p≡3 mod4 or i belongs to the field. In our case E(α) has degree ≤2D and the selected completion Q_p by §2. If p≡1 mod4, adjoin i, which already lies in Q_p by Hensel, so the degree remains ≤4D and the selected local degrees both one. The valuation above is the rational normalization in the formula because e=1. All factors below are units at this place.

Apply the bound to
$$
\zeta C\barγ_p^{-h}\alpha^{-1}-1\ne0
$$
with exponents 1,−h,−1 and B=max(3,h). The first height h(ζ C) is fixed, the second h(barγ_p) equals (H/2)log p because barγ_p is integral of norm p^H in an imaginary quadratic, and the third height h(α) is O_D(log(2K)). The first two height factors cancel the denominator (log p)^2 up to constants depending on the fixed c and H. The remaining bound is
$$
h/D\le v_p(z₀/α-1)\le A'_{c,H,D} p\log(2pK)\log(2h).
$$
Together with the two elementary alternatives this proves the theorem. Inverting it yields the stated fixed-p and growing-depth consequences. This is a restriction on the actual weighted companion product at the real owner depth; it does not furnish an upper bound on the number of candidate repeated primes or a proof of squarefree infinitude.
