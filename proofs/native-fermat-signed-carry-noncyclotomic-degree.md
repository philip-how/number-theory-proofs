# Native plus square contact and the noncyclotomic degree of its exact signed carry polynomial

*AI-assisted research note, 1 January 2027; checked by a separate AI pass.* This is an exact direct first-hit arithmetic restriction on a polynomial constructed from the actual native order and p itself, plus an equivalent small-degree integral-element test in a pure field. It does not bound the frequency of the resulting general noncyclotomic carry polynomials or solve squarefree infinitude.

Let p≥5 be prime with actual native plus contact \(\operatorname{ord}_p(2)=2n\), so \(2^n\equiv-1\pmod p\), \(2n\mid p-1\). Write \(h=v_p(2^n+1)\ge1\). For \(0\le j<n\) let \(c_j\in[-(p-1)/2,(p-1)/2]\cap\mathbb Z\) be the least signed representative of \(2^{-j}\) modulo p. Then \(c_0=1,c_{n-1}=-2\). Define the following actual signed carry polynomials:
\[
C(Z)=\sum_{j=0}^{n-1}c_j Z^j,\qquad
D(Z)=\sum_{j=1}^{n-1}\frac{c_{j-1}-2c_j}{p}Z^j.
\]
The coefficients of D belong to \(\{-1,0,1\}\) because the numerators are multiples of p of absolute value strictly less than \(2p\). Direct cancellation, using the two extreme coefficients of C, gives
\[
pD(Z)=(Z-2)C(Z)+2(1+Z^n),\qquad
D(2)=2(1+2^n)/p. \tag{1}
\]
In particular D is nonzero, primitive with content 1, divisible by Z, and degree≤n−1. Let S be the number of nonzero signed carry coefficients of D.

## 1. All actual square depth must lie in the noncyclotomic carry factors

Write D, up to sign, as its monomial part times its cyclotomic irreducible factors times an integral polynomial P consisting of all its remaining irreducible factors, retaining multiplicities. Then
\[
p^{h-1}\mid P(2),\qquad
\deg P\ge\frac{(h-1)\log p-\frac12\log S}{\log3}. \tag{2}
\]
In particular at every actual native square contact \(h\ge2\), P cannot be constant: all-cyclotomic signed carry is impossible.

Proof. The standard exact property of cyclotomic divisibility is that if p divides \(\Phi_m(2)\), then \(m=t p^a\), where \(t=\operatorname{ord}_p(2)\) and a≥0. For completeness, if p∤m, separability of \(Z^m-1\) modp and its cyclotomic factorization give t=m. Otherwise write m=p^a t' with p∤t'. The usual cyclotomic identity gives modp \(\Phi_{p^a t'}(Z)=\Phi_{t'}(Z)^{p^{a-1}(p-1)}\), so t=t'. Here t=2n. For a≥1, such a cyclotomic polynomial has degree \(\varphi(2n)p^{a-1}(p-1)>n-1\), as p-1≥2n. Thus the only possible cyclotomic factor of D carrying p in its value at2 would be \(\Phi_{2n}\).

But \(v_p(\Phi_{2n}(2))=h\), exactly: \(\Phi_{2n}\) divides \(Z^n+1\), and every other factor has order index dividing 2n strictly smaller than 2n, hence cannot be divisible by p (since p∤2n and actual order exactly 2n). Equation (1) has \(v_p(D(2))=h-1\). Therefore \(\Phi_{2n}\) is not a factor of D. No other cyclotomic factor can supply p by degree, and monomial factors cannot supply odd p. This proves \(p^{h-1}\mid P(2)\).

By multiplicativity of Mahler measure and measure 1 of monomial/cyclotomic factors, \(M(P)=M(D)\). Jensen and Parseval give \(M(D)\le(\sum |d_j|^2)^{1/2}=\sqrt S\). For any integer polynomial P of degree d, root factorization gives \(|P(2)|\le3^d M(P)\), since \(|2-\rho|\le3\max(1,|\rho|)\). Combining with p-divisibility proves (2). In particular for first-hit prime rank n (and indeed all native ranks), the noncyclotomic degree is at least of logarithmic size for h2 and p≥2n+1; larger h or p strengthens it. No assertion of a small noncyclotomic degree in general is made.

## 2. Exact low-degree integral-element equivalent to the square contact

Let \(\alpha=2^{1/p}>0\) and \(K_p=\mathbb Q(\alpha)\). Then the explicit rational-function element
\[
\gamma=\frac{D(\alpha)}{\alpha(1+\alpha^n)}
\]
is an algebraic integer if and only if \(h\ge2\).

To verify this equivalence, extend c_j anti-periodically, \(c_{j+n}=-c_j\). Write p−1=2nk and define \(g(Z)=\sum_{j=0}^{p-1}c_j Z^j\) with this extension. The finite geometric series gives
\[
g(\alpha)=C(\alpha)\frac{1-\alpha^{p-1}}{1+\alpha^n}+\alpha^{p-1}.
\]
Here c_{p−1}=1. Since α^p=2, multiply by α(1+α^n) and use (1) to obtain \(g(\alpha)/p=\gamma\) exactly. Modulo p, \(g(Z)\equiv(Z-2)^{p-1}\), because coefficients of the latter are \(2^{-j}\pmod p\) by binomial congruence. Consequently \(\gamma\) differs from \((\alpha-2)^{p-1}/p\) by a polynomial in α with integer coefficients, so they are integral simultaneously.

The polynomial of Y=α−2 is \((Y+2)^p-2\), irreducible over Q by translation of the Eisenstein polynomial \(Z^p-2\). Its constant term has valuation h at p, by LTE and native order: \(v_p(2^p-2)=v_p(2^{p-1}-1)=h\). Its coefficients of degrees 1,...,p−1 have valuation1 and leading coefficient valuation0. If h=1 the Newton polygon has the single slope −1/p, so every p-adic root Y has valuation1/p. Then \(v_p(Y^{p-1}/p)=-1/p<0\), precluding integrality. If h≥2, its polygon consists of the length-one slope \(-(h-1)\) and the length-(p−1) slope \(-1/(p−1)\). All root valuations are at least 1/(p−1); thus \(Y^{p-1}/p\) is p-integral in every embedding. At all other primes p is a unit denominator, so global integrality follows.

This gives an exact low-degree rational-function expression with bounded coefficients for the familiar pure-field Wieferich index element in the native-order regime. When n≪p its numerator degree is far smaller than p, but the equivalence alone does not contradict integrality. Equation (2) says actual W contacts necessarily have a noncyclotomic part of substantial degree in this exact signed carry, irrespective of first-hit or height. We currently have no upper on that degree, so no genuine general rarity or squarefree-infinitude inference follows.


## All-depth low-degree signed-carry integral elements

All-depth extension of the preceding exact carry construction. Let actual native p≥5, ord_p2=2n, h=v_p(2^n+1)≥1. For each integer 1≤e≤h set P=p^e and use least signed representatives c_j of 2^(−j) modulo P for 0≤j<n. Then c_0=1, c_(n−1)=−2, anti-period n, and D_e(Z)=Σ_{j=1}^{n−1}(c_(j−1)−2c_j)Z^j/P has coefficients in {−1,0,1}, degree≤n−1 and
\[
 P D_e(Z)=(Z-2)C_e(Z)+2(1+Z^n),\qquad D_e(2)=2(1+2^n)/P.
\]
The same cyclotomic exclusion in the preceding note implies that every cyclotomic factor of D_e evaluates at2 to a p-unit: Φ_(2n)(2) has valuation h, greater than h−e, and Φ_(2n p^a), a≥1, exceeds the degree. Thus its noncyclotomic part has degree≥[(h−e)log p−(1/2)log S_e]/log3, with S_e its number of nonzero carry coefficients.

**Exact all-depth integrality.** Let α=2^(1/P), K_e=Q(α). Then
\[
 \gamma_e=\frac{D_e(\alpha)}{\alpha(1+\alpha^n)}
\]
is an algebraic integer if and only if e≤h−1.

Proof. P−1 is divisible by 2n since p≡1 mod2n. Extend the c_j anti-periodically and set g_e(Z)=Σ_{j=0}^{P−1}c_jZ^j. Same geometric series (α^P=2) as before gives γ_e=g_e(α)/P exactly. Outside p this is integral. At p, its difference from
\[
 \frac{1}{P}\sum_{j=0}^{P−1}(\alpha/2)^j
\]
is p-integral because each c_j≡2^(−j) mod P in Z_p. For any p-adic embedding of K_e, the latter geometric sum divided by P has valuation
\[
h-e-v_p(\alpha/2-1).
\]
Indeed its numerator before division is \(2^{1-P}-1\), of exact valuation h by LTE: P−1=(p−1)(1+p+...+p^{e−1}), the second factor p-unit and the native h equals v_p(2^(p−1)−1). If e=h, every α reduces to2 in the residue algebraic closure since \(Z^{p^e}-2=(Z-2)^{p^e}\) modp. Thus v(α/2−1)>0, so γ_e is not p-integral. If e<h, log-exp on Q_p principal units gives β/2∈1+pZ_p with \((β/2)^P=2^{1-P}\), of exact depth h−e, so β^P=2. Every root α is β times a p^e-th root of unity. For a nontrivial such root ζ, v(ζ−1)≤1/(p−1)<1, so v(α/2−1)=v(ζ−1); for ζ=1 it is h−e. The displayed valuation is therefore nonnegative at every embedding, proving integrality.

This is an exact bounded-coefficient, low-degree pure-field integral-element criterion through every actual native depth, not just the ordinary p² versus no-square dichotomy. It gives no upper bound on actual h or on the carry's noncyclotomic part, and no original owner absence or squarefree infinitude.
