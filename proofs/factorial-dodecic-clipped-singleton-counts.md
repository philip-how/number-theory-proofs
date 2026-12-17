# Actual factorial divisor restrictions near split twelfths

*AI-assisted proof note. These are necessary conditions on actual divisors in specified coordinate ranges, not general squarefree-infinitude results.*

For p=12m+1 prime put F_j=(jm)!, write p=a²+b² using the quartic Jacobi generator and 4p=U²+3v² using the cubic Jacobi generator. The following exact tame identities hold:
p | 24 F₁⁶ b³v² ± 1;     p | 8 F₅⁶ b³ ± 3v².
Each has one valid sign. Derived actual p²-owner bounds follow using only necessary tame contact; no shared owner assumption. These are clipped coordinate bands, not bounds for the full coordinate range.

## Formula and phases

Take χ order 12 reducing to x^m at the chosen place, φ=χ⁶. Quadratic completion gives J(A,φ)=A(4)J(A,A). Put β=J(χ,φ), so the Gauss identity and reflection show J(χ⁵,φ)/β=g(χ⁵)g(χ⁷)/[g(χ)g(χ¹¹)]=χ⁴(−1)=1. Thus β is in Q(i), the fixed field of σ₅, and has norm p. It vanishes at the chosen place since J(χ,χ) reduces to a polynomial sum of degree 2m. The quartic generator J(χ³,χ³) also vanishes there and has norm p, so the two Gaussian ideals agree and the quotient is a Gaussian unit. In fact the quotient is ±1: β≡−1 mod2, because φ(y)=±1 reduces to 1 at nonzero y, and the sum over x≠0,1 of χ(x) is −1. The same argument applied to J(χ³,φ) gives J(χ³,χ³)≡−1 mod2, since χ³(4)=±1. These congruences in the cyclotomic integer ring contract to the Gaussian congruences, as an element of Q(i) integral in the big field is Gaussian integral. Write β=a+bi; its conjugate reduces to A=2a.

For conjugate dodecic Jacobi sums the sole contributing power-sum exponent is 12m, giving the reductions −F₂/F₁² and −F₁₀/F₅². Wilson gives F₁₀F₂≡−1 since 2m even. These Jacobi conjugates are βbar times phases χ(4)^1 and χ(4)^5, respectively, whose cubes are signs because χ(4) has order dividing 6. Therefore A³F₁⁶≡±F₂³, A³F₅⁶≡±F₂^(−3). The [anchored exact sextic identity](factorial-jacobi-anchor-square-gates.md#a-single-formula-for-the-three-anchors) for p=6M+1, M=2m, gives F₂⁶U⁴≡−1. So F₂³U²=±i mod p, and consequently A³F₁⁶U²≡±i and A³F₅⁶≡±i U². At the chosen place i≡−a/b from β≡0. Substitute, divide a and multiply b, then use a²≡−b², U²≡−3v². This yields the two identities with their stated constants. Direct modular factorial checks across all p≡1 mod12 below 6,000 passed.

## Actual transfer and clipped counts

Fix a shift c≠0 and a fixed integer offset t. If p|n!+c and n=jm+t or its reflection (12−j)m+t, the [short product and Wilson transfer](factorial-octic-singleton-owner-counts.md#transfer-to-actual-owner-rows) expresses F_j≡E/G, with nonzero integers E,G fixed by (j,d,c,t) up to parity sign. Therefore at the 5/12 or 7/12 line, p|8E⁶ b³±3G⁶v². Restrict to p≍X and 1≤|b|≤B, take b>0 by changing a sign if necessary. Set k p=8E⁶b³±3G⁶v². For each b, k is O_{c,t}(1+b³/X). For each b,k, the number of primes is O_ε(X^ε):
* For k≠0 and k≠8E⁶b, using p=a²+b² gives k a²∓3G⁶v²=b²(8E⁶b−k), a nonzero binary norm equation. Multiply by k if needed. Split-square discriminants reduce to integer factors; otherwise count ideal divisors of the nonzero norm in the corresponding quadratic field (at most τ(|norm|)^2) and count unit translates in the archimedean box. All parameters are polynomial in X; the fundamental positive real quadratic unit is uniformly bounded away from 1, so each orbit contributes only O(log X) representatives independent of the field. Imaginary fields have bounded unit groups.
* If k=0, v² is determined by b, and (U−2a)(U+2a)=4b²−3v²≠0 fixes a factorization.
* If k=8E⁶b≠0, the norm equation is homogeneous. A solution forces v/a=r∈Q with r fixed up to sign. Then U²−(4−3r²)a²=4b², another nonzero norm after clearing denominators (4−3r² never zero for rational r), and use the first argument.
Thus the actual count O_{c,t,ε}(X^ε(B+B⁴/X)) is power-saving whenever B≤X^(1/2−δ), δ>0 fixed. It counts square owners as well.

At the 1/12 or 11/12 line, p|24E⁶ b³v²±G⁶. If |b|≤X^α, |v|≤X^β and 3α+2β<1, fixed E,G, either sign gives an integer of absolute value <p for large X and so forces exact equality. This gives finitely many fixed (b,v); then (U−2a)(U+2a)=4b²−3v²≠0 gives only finitely many p. More directly if n=m+t forward with t≥0, G=∏(12j−1) is odd and equality is impossible by parity. None of these statements controls primes with both generic norm coordinates of size ≍√X.

The [full-coordinate sequel](factorial-dodecic-full-singleton-counts.md) removes the clipping for all four split twelfth bands, by Fourier and real-quadratic-lattice estimates.
