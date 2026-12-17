# Actual shifted-factorial divisors at split octic anchors

*AI-assisted proof note. These are genuine first-power and hence square-divisor bounds in specified windows, not an unrestricted fixed-shift theorem.*

Fix c∈Z\{0}, p≡1 mod8 prime and p=8m+1. Write p=a²+b²=u²+2v² from splitting, with a odd and b even. Signs of a,b,u,v do not matter for our necessary conditions. Let F_j=(jm)!. The unconditional identities are
* p | 16 F_1^4 b v² ± 1,
* p | b ± 4 F_3^4 v².
Here in each formula one of the two signs occurs, with no need to predict which. The second identity gives an actual full-coordinate singleton bound at 3/8 and 5/8, beyond the earlier split one-trace frames. No multiple contact is assumed, and the conclusions include genuine p² owners because they bound all ordinary contacts.

## Exact octic decomposition and algebra

Take an order-eight χ over F_p, reducing under a chosen place of Q(ζ₈) to x^m. Use J(A,B)=Σ A(x)B(1−x), φ=χ⁴. Completing the square gives J(A,φ)=A(4)J(A,A). The Gauss-sum identity and reflection g(A)g(A^(−1))=A(−1)p give
J(χ³,φ)/J(χ,φ)=g(χ³)g(χ⁵)/[g(χ⁷)g(χ)]=χ²(−1)=1.
Thus β=J(χ,φ) is fixed by σ₃ on Q(ζ₈), belongs to Q(√−2), and has norm p; write β=u+v√−2. Moreover β vanishes at the selected prime (J(χ,χ) reduces to a polynomial sum of degree 2m), so βbar reduces to 2u. Consequently J(χ,χ)bar and J(χ³,χ³)bar both reduce to 2u times a fourth root of unity, since χ(4) is a fourth root. Their binomial reductions are −F₂/F₁² and −F₆/F₃², respectively: the sole contributing exponent 8m in the conjugate polynomial power sum gives the negative binomial using -(jm)-1 as the complementary exponent mod p. In particular
F₂⁴/F₁⁸≡16u⁴,   F₆⁴/F₃⁸≡16u⁴ mod p.
Wilson gives F₆F₂≡−1. The earlier quartile identity is 4a²F₂⁴≡−1 (classical Gaussian Jacobi trace and (4m)!²≡−1). Combining:
64 a² u⁴ F₁⁸≡−1 and a²+4u⁴ F₃⁸≡0.
Use a²≡−b² and u²≡−2v² modulo p, and factor the difference of squares. This proves both displayed identities.

## Transfer to actual owner rows

For n=jm+t and p|n!+c, express F_j≡E/G by the short factorial multiplier. If t≥0, the multiplier n!/F_j reduces to A/B with A=∏_{i=1}^t(8i−j), B=8^t. If t<0, take A=8^{|t|}, B=∏_{i=t+1}^0(8i−j), the reciprocal factors. Thus E/G=−c B/A. For the reflection n=(p−1−jm)+t, use j→8−j in the short multiplier and Wilson: E/G=(−1)^(jm) A/(cB). All factors are nonzero modulo p in the physical range. One of E,G has size exp(O_c(1+|t|)); the other is exp(|t|log(2+|t|)+O_c(1+|t|)). Both possible parity signs may be enumerated.

## Full-coordinate singleton counting at 3/8 and 5/8

For n=3m+t or n=5m+t, genuine ordinary owner implies G⁴b+ε4E⁴v²=k p for some sign ε=±1 and integer |k|≪E⁴+G⁴/√X when p≍X. Since p=u²+2v²,
k u²+(2k−ε4E⁴)v²=G⁴b, |G⁴b|≪G⁴√X.
For k≠0 and 2k−ε4E⁴≠0, split into |u|≫√X and |v|≫√X, which cover all candidate pairs since p≍X. In the first part fix v, then u² lies in an interval of length O(G⁴√X) and admissible u are already Ω(√X), giving O(1+G⁴) choices per v. In the second part interchange coordinates. Hence O(√X(1+G⁴)) p per such k and sign.

If k=0, then b is determined by v² and |v|≪(G²/E²)X^(1/4). Use (a−u)(a+u)=2v²−b²≠0, giving O_ε(X^ε) options per v through divisor bounds on an integer of size O(X). If 2k−ε4E⁴=0, then b is determined by u² and |u|≪(G²/E²)X^(1/4). Use a²−2v²=u²−b²≠0: if the RHS were zero then a=v=0 and the prime p would equal u². For a nonzero RHS O(X), count its factorizations as principal ideals of norm absolute RHS in Q(√2); at most τ(|RHS|)^2 ideals. Generators for one ideal differ by a fixed unit lattice and the bounded coordinates give O(log X) possible unit translates, since each embedding is O(√X) and their product is a nonzero integer. Thus O_ε(X^ε) possible p per u. The two degenerate cases combined give O_ε(X^ε(1+(G²/E²)X^(1/4))).

In particular for each fixed t the number of actual ordinary owners (n,p) with n∈[X,2X] on either tube is O_{c,t}(√X), since p≍X. More uniformly, for any fixed η<1/8, sum over |t|≤η log X/loglog X. The nondegenerate factor [1+E⁴+G⁴/√X](1+G⁴) is X^(4η+o(1)): if E is the larger factor then G=X^o(1), while if G is larger then G⁴/√X=o(1) and E=X^o(1). Degenerate terms are smaller. Total O_{c,η}(X^(1/2+4η+o(1))) true ordinary, hence square owner pairs. This gives a power saving also among physical prime rows. No uniform polynomial-width claim for the full coordinate range is made.

## Small norm-coordinate singleton exclusion at 1/8

For n=m+t forward, t≥0, transfer gives p|16E⁴ b v²±G⁴ with G odd. If t≤η log X/loglog X for fixed finite η and |v|≤X^(1/4−ε), the first term is X^(1−2ε+o(1)) because E=−c 8^t is subpolynomial. If also η<1/4, G⁴=o(X). Thus both expressions have absolute value <p for large X. Exact zero is impossible since the first term is divisible by 16 and G⁴ is odd. No actual ordinary or squared owner in this clipped 1/8 band. For arbitrary fixed t and other choices of a small-coordinate tube, the same congruence is exact but exceptional zero needs individual treatment.

Direct modular checks of both identities for every prime p≡1 mod8 below 4,000 passed. The new elimination is not a one-quadratic-field descent: it explicitly uses two independent norm coordinates and exploits their opposite combination in the 3/8 line. It does not settle generic p/n.


## Fixed offsets at the first and seventh octiles

The first congruence yields a power saving even with both norm coordinates unrestricted. Fix \(t\), so that \(E,G\) are fixed. At an actual owner, write
\[
        16 E^4 b v^2\pm G^4=k p.
\]
With \(p=u^2+2v^2\), this becomes
\[
        k u^2-\ell v^2=\pm G^4
\]
for \(\ell=16E^4 b-2k\), allowing the two signs and either sign of the Gaussian coordinate. We have \(|k|,|\ell|,|u|,|v|\ll_{c,t}\sqrt X\) and \(|k|\ll_{c,t} v^2/\sqrt X+1/X\); \(u,v\ne0\) for large prime \(p\). If either coefficient is zero, one coordinate is bounded for this fixed right side, leaving \(O_{c,t}(\sqrt X)\) pairs. Otherwise, when the two products have opposite signs both are bounded, also harmless.

If one of the four nonzero variables has magnitude at most \(X^{1/4}\), fix it and its partner in the same squared product. There are \(O_{c,t}(X^{3/4})\) choices. Divisor counting gives \(O_{c,t,\varepsilon}(X^\varepsilon)\) possibilities for the other pair as long as its product is nonzero; the zero case was handled separately. In the remaining dyadic boxes apply [Reuss, Theorem 1](https://arxiv.org/abs/1212.3150) to \(|k|u^2-|\ell|v^2=\pm G^4\) with exponent pair \((2,1)\). If \(x\asymp |k|u^2\), the product of the two base scales is \(\gg\sqrt x\) because \(v\gg\sqrt{|k|}\). All logarithmic scales needed in that theorem are comparable to \(\log X\). Write \(d=\log(DE)/\log X,\ e=\log(UV)/\log X\) for the squared-base and linear-coefficient products in Reuss's notation. Both are at most \(1+o(1)\), and \(\log x/\log X=d+e/2+o(1)\). The auxiliary scale \(M\) has
\[
 \frac{\log M}{\log X}\le\frac98\frac{de}{d+e/2}+o(1)
 \le \frac34+o(1).
\]
Thus the theorem bounds each box by \(O_{c,t,\varepsilon}(X^{7/8+\varepsilon})\), allowing for the logarithmically many boxes by changing \(\varepsilon\). The integer \(p\) is fixed by \((u,v)\). This proves the fixed-offset \(O_{c,t,\varepsilon}(X^{7/8+\varepsilon})\) actual bound at \(1/8\) and its reflection \(7/8\). The proof does not assert uniformity in a growing shift \(t\) in the Reuss step.

## Extra rigidity at the exact fifth octile

Since \(p\equiv1\bmod8\), we have \(4\mid b\) and \(2\mid v\). If \(|E|=1\) with \(G\) fixed in the \(3/8\) or \(5/8\) transfer, then
\[
 k=(G^4 b\pm4v^2)/p
\]
is a multiple of 4 but has \(|k|\le2+o(1)\); thus \(k=0\). It follows that \(|v|\ll_G X^{1/4}\), and the nonzero factorization \((a-u)(a+u)=2v^2-b^2\) from the main count shows \(O_{G,\varepsilon}(X^{1/4+\varepsilon})\) possibilities. This includes the exact \(5/8\) row for every fixed \(c\ne0\), and the exact \(3/8\) row for \(c=\pm1\).
