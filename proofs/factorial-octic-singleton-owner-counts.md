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

## Wider one-sided logarithmic bounds at \(3/8\) and \(5/8\)

In the forward \(3/8\) window with \(t\ge0\) and the reflected \(5/8\) window with \(t\le0\), \(E=X^{o(1)}\) when \(|t|\le\eta\log X/\log\log X\), while \(G\le X^{\eta+o(1)}\). Reducing \(E/G\) to lowest terms does not change either bound. Write \(Q=G^4\) and \(L=2k\mp4E^4\). The norm equation from the main count requires
\[
                         k u^2+L v^2\equiv0\pmod Q,
 \qquad \gcd(k,L,Q)\mid4.
\]
In the nondegenerate case put \(d_1=\gcd(k,Q),d_2=\gcd(L,Q)\). For fixed \(v\), the admissible \(u\)'s occupy \(O(2^{\omega(G)})\) progression classes, each with step \(\gg Q/(d_1\sqrt{d_2})\). Indeed \(\gcd(u,v)=1\). At an odd prime dividing \(k,Q\), the coefficient \(L\) is a unit and division by the common power in \(k,Q\) leaves at most two unit-square roots at the remaining level. At an odd prime dividing \(Q\) but not \(k\), \(v\) must be a unit, and an even right-side valuation in the quadratic congruence for \(u\) costs at most half that valuation in the progression modulus. The residue count at powers of 2 is bounded by a fixed multiple of the same bound, after removing the common factor of at most four.

On \(|u|\gg\sqrt X\), the physical inequality cuts \(u\) to intervals of length \(O(Q/|k|)\). Since \(d_1\le|k|\), this leaves \(O(2^{\omega(G)}(1+\sqrt{d_2}))\) choices. The analogous argument for \(|v|\gg\sqrt X\) gives \(O(2^{\omega(G)}(1+\sqrt{d_1}))\) choices for each \(u\). Now \(|k|,|L|\ll K=1+E^4+Q/\sqrt X\), and summing each square-root gcd over \(k\) costs \(O(K\tau(Q))\) by expanding over divisors \(d\le O(K)\) and counting the congruence in \(k\bmod{d/\gcd(d,2)}\). Hence the nondegenerate total is at most \(X^{1/2+o(1)}K=X^{\max(1/2,4\eta)+o(1)}\). The earlier degenerate bound is at most \(X^{1/4+2\eta+o(1)}\), no larger. Summing the logarithmically many \(t\)'s preserves the power, giving a true power saving for any \(\eta<1/4\) in these two directions. The opposite directions still use the symmetric \(\eta<1/8\) bound above.

## Anchored depth-two octic identity

Write W=W_p, q=q_p(2), H_j=Σ_{i≤j}1/i mod p. For all p=8m+1,
F₃⁸ ≡ [−a²/(4u⁴)]·[1+p(−3W+3q+H_{2m}+3H_{3m}+u^(−2)−(2a²)^(−1))] (mod p²).
Derivation: put B₃=binom(6m,3m), B₂=binom(4m,2m). The conjugate J(χ³,χ³) equals a fourth root times βbar, with βbar≡2u−p/(2u) mod p² from its norm p and trace 2u. Gross–Koblitz plus reflection expresses Jbar up to sign by Γ_p(1−6/8)/Γ_p(1−3/8)². Transfer each Gamma to physical Γ_p(jm+1)=(-1)^(jm+1)F_j using Γ_p(z+py)/Γ_p(z)≡1+py(H_{z−1}−W) mod p². The weighted W terms cancel in the binomial, so
B₃⁴≡16u⁴[1−p/u²−3p(H_{3m}−H_{6m})].
Wilson reflection F₆F₂≡−1+p(W−H_{2m}) and B₃=F₆/F₃² give B₃⁴ F₃⁸ F₂⁴≡1−4p(W−H_{2m}). The Chowla–Dwork–Evans quartile congruence gives B₂²≡(1+pq)(4a²−2p), and half-factorial reflection gives B₂² F₂⁴≡−1+p(W+2q). Substitute, then use H_{6m}≡H_{2m}. Use the original [Chowla–Dwork–Evans congruence](https://mathweb.ucsd.edu/~revans/ChowlaDwork.pdf) and [Gross–Koblitz](https://annals.math.princeton.edu/1979/109-3/p06).

At exact forward n=3m and c=±1, forced b²=16v⁴; conditionally on tame contact, genuine squared owner is equivalent to
3W ≡ 3q+H_{2m}+3H_{3m}+1/(2v²)−1/(32v⁴) (mod p).
At exact reflected n=5m and arbitrary fixed c, forced b²=16v⁴/c⁸; conditionally on tame contact, genuine squared owner is equivalent to
5W ≡ 5H_{3m}−3q−H_{2m}−1/(2v²)+c⁸/(32v⁴) (mod p).
Here reflected target F₃≡((-1)^(3m)/c)[1+p(−W+H_{3m})] by Wilson. For both equivalences, after verifying tame congruence F₃ has the specified residue modulo p, eighth powering is Hensel-injective on that unit residue class. These are anchored criteria, not estimates of how often either digit is congruent. Direct checks of the general F₃⁸ identity on 101 primes p≡1 mod8 below 3,000 all passed.

### Harmonic cancellation and exact-center reflected pair exclusion

The full alternating harmonic sum equals 2q mod p by expanding 2^p mod p². Reflection k↦p−k preserves its summand modulo p, so its first half equals q; that half is H_{4m}−H_{2m}. With H_{4m}=−2q this proves H_{2m}=−3q. Thus the general depth-two coefficient simplifies to 3(H_{3m}−W)+u^(−2)−(2a²)^(−1). At exact 3/8 and 5/8 with independent shifts in {±1}, the respective square targets require 3(W−H_{3m})=K and 5(W−H_{3m})=−K, K=(16v²−1)/(32v⁴) mod p. They cannot both hold: they force K=0, whereas on the common exact center constraint p=a²+16v⁴ and 0<16v²−1<p. This excludes simultaneous actual square owners but neither individual one.

The same Gross–Koblitz argument for B₁=binom(2m,m), with B₁⁴≡16u⁴[1−p/u²−p(H_m−H_{2m})] and F₁⁸=F₂⁴/B₁⁴, gives the companion anchored identity
F₁⁸ ≡ [−1/(64a²u⁴)]·[1+p(H_m−W+u^(−2)+(2a²)^(−1))] (mod p²).
Again CDE and H_{2m}=−3q cancel the base-2 quotient. Here no general absolute Wilson-digit exclusion follows.

### Exact-center paired square count at 1/8 and 7/8

Suppose at p=8m+1 both n=m and n=7m are true square contacts, independently for c∈{±1}. Wilson forces W=H_m and F₁⁸=1 mod p². Choose (b>0) and let L=16 b v². The tame condition gives L=s+kp with s=±1. Substituting a²=p−b², u²=p−2v² in the companion depth-two formula gives L²≡1+p(1/(2b²)+1/(2v²)), hence kb−4(b²+v²)=j p after clearing denominators and using L≡s. Since b divisible 4 and v even, j is divisible by 4; with A=b²/p∈[0,1], B=v²/p∈[0,1/2], j=16AB−4A−4B+O(p^(−3/2)), so j∈{−4,0}. The j=−4 equation becomes (16b²−4p)v²+4pa²=s b, impossible: if coefficient of v² is nonnegative the left side is ≥4p; if it is negative, using v²≤p/2 gives ≥6p²−4pa²≥2p². Therefore k b=4(b²+v²), so w=4v²/b∈Z and k=4b+w. Since k p=16b v²−s forces gcd(b,k)=1, b and w are coprime and their product is the square 4v². Write b=d², w=e². Now k=4d²+e² divides 16d⁶+s, by substituting e²≡−4d² into k p=4d⁴e²−s. For each d≪X^(1/4) there are O_ε(X^ε) choices of k by divisor count, and each determines e and p. Hence O_ε(X^(1/4+ε)) paired actual square-contact primes up to X. This is a simultaneous-contact consequence only.
