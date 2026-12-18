# Cofactor chunk noncancellation for the fixed shift +3

*AI-assisted proof note. This gives necessary properties of actual square-divisor cofactors, not a squarefreeness theorem.*


Let p≥5 be a prime with p² dividing 2^n+3, and set Q=(2^n+3)/p²=⌊2^n/p²⌋+1. For a fixed k≥2, write n=km+r with 0≤r<k, and put w=2^m. The polynomial F(T)=2^r T^k+3 is Eisenstein at 3, and F(w)≡0 mod p². Let B_j be the actual integer value of the jth m-bit chunk of the n-bit Q (the remaining r low bits are a suffix), and r_j the least residue of 2^{jm} mod p². If 2^m>p², no full m-bit reciprocal chunk can be all ones: that would need a reciprocal-orbit point above 1−2^(-m)>1−1/p². The terminal +1 to the reciprocal prefix can therefore increment only the last large chunk, by at most 1. Reciprocal chunks themselves are floor(2^m r_j/p²). Thus |B_j−2^m r_j/p²|≤1.

Given integer coefficients c_j let P(T)=Σ c_j T^j, H=max|c_j|, and let u be the least absolute residue of P(w) mod p². For NONCONSTANT P, F and P−u are coprime in Q[T], and they have a common root mod p², so their nonzero integral resultant is a multiple of p². Therefore p²≪_k(H+|u|)^k; in particular |u|≫_k p^(2/k) if H≤c_k p^(2/k) for a sufficiently small effective c_k. It follows that

dist(Σ_j c_j B_j, 2^m Z) ≥ (2^m/p²)|u|−Σ_j|c_j| ≫_k 2^m p^(−2+2/k)−kH.

In polynomial p ranges and fixed k this is an exponential quantitative exclusion of low-height additive cancellation between actual cofactor chunks, even when individual chunks have perfectly generic digits. One also gets distance to a rational grid target a/b by applying the same to bP provided bH≤c_k p^(2/k), then dividing by b. A pure constant P only uses the first chunk, r_0=1, and has the transparent weaker bound based on 2^m/p². For k=2 write P=c_0+c_1T. Exact reduction gives p² dividing the POSITIVE integer 2^r(u−c_0)²+3c_1², since c_1≠0. Thus if 3c_1²<p² then |u|≥2^(−r/2)√(p²−3c_1²)−|c_0|, an explicit stronger constant. This elementary argument concerns genuine p² divisibility and does not use any generic rank transfer.


## Exact nonlinear restrictions on the suffix chunks

For this section take the \(k\) equal chunks \(x_0,\ldots,x_{k-1}\) from the low end of the binary expansion of \(Q\), skipping the \(r\) leading positions instead of the trailing \(r\) positions. Set \(B=2^m\), and let \(R_j\) be the least positive residue of \(2^r B^j\bmod p^2\). Then \(R_k=p^2-3\). For \(B>p^2\), exact reciprocal division gives
\[
 p^2x_j=BR_j-R_{j+1}\quad (j<k-1),\qquad p^2x_{k-1}=BR_{k-1}+3 .
\]
Indeed these expressions divided by \(p^2\) are integers in \([0,B-1]\); summing them with their radix weights telescopes to \(Q\) after removing its leading positions.

Write \(U=(R_0,\dots,R_{k-1})\) and \(V=(-R_1,\ldots,-R_{k-1},3)\), so \(x=(BU+V)/p^2\). If an integer polynomial \(G\) of degree \(D\) and coefficient height \(H\) vanishes at \(x\), the integer polynomial
\[
                     p^{2D}G((TU+V)/p^2)
\]
has \(B\) as a root. The absolute values of its coefficients are at most \(C_{k,D}Hp^{2D}\), where \(C_{k,D}=2^D\binom{D+k}{k}\) suffices. For \(B>1+C_{k,D}Hp^{2D}\), the integer-polynomial root bound therefore makes the polynomial identically zero. So the relation must hold on the *whole* affine line \(TU+V\) after scaling. If \(G\) is homogeneous it vanishes on the entire real span of \(U,V\) by scaling and continuity. This span is two-dimensional, since \(U\) is strictly positive and \(V\) has both signs. In particular, a nondegenerate quadratic form of real Witt index at most one cannot vanish on the chunks under this threshold.

For \(k\ge3\), the last three chunks satisfy a more explicit signed gap without any coefficient-height condition. Put \(a=R_{k-3},b=R_{k-2},d=R_{k-1}\). Then
\[
 p^4(x_{k-3}x_{k-1}-x_{k-2}^2)
 = B^2(ad-b^2)+B(3a+bd)-(d^2+3b).
\]
Each coefficient is a multiple of \(p^2\), by substitution of \(R_j\equiv 2^r B^j\) and \(2^r B^k\equiv-3\pmod{p^2}\). If \(ad=b^2\), the positive middle coefficient is at least \(p^2\), so the determinant is at least \(B/(2p^2)\) for \(B\ge3p^2\). Otherwise the leading coefficient has magnitude at least \(p^2\); since \(3a+bd,d^2+3b<p^4+3p^2\), the determinant has the sign of \(ad-b^2\) and magnitude at least \(B^2/(2p^2)\). This forbids a geometric progression in the last three chunks.

### Sharpness in coefficient height

The congruence lattice \(\{z\in\mathbb Z^k:z\cdot U\equiv0\bmod p^2\}\) has index \(p^2\), because \(R_0\) is a unit. Minkowski's theorem produces a nonzero vector of height \(O_k(p^{2/k})\). It is nonconstant in the sense of the first section for large \(p\): a vector supported only in its constant slot would be a nonzero multiple of \(p^2\). Since \(V\equiv-BU\bmod p^2\), this vector gives \(\operatorname{dist}(z\cdot x,B\mathbb Z)=O_k(p^{2/k})\). Thus one cannot extend the exponentially large scale of the first bound to arbitrary constant multiples of its coefficient threshold. The resultant proof there applies to the low chunks as well: their direction replaces \((1,B,\ldots,B^{k-1})\) by its fixed rational integer multiple \(2^r\), which can be absorbed into the constants for fixed \(k\).

For \(k\ge3\), the exact lattice \(z\cdot U=z\cdot V=0\) has rank \(k-2\) and covolume \(O_k(p^2)\). Its covolume equals the Euclidean norm of the primitive wedge of \(U,V\), or the Euclidean norm of the vector of their two-by-two minors divided by the gcd of those minors (saturation and duality in \(\mathbb Z^k\)). The minors are all multiples of \(p^2\) and each is \(O(p^4)\). Minkowski now gives an exact integral relation of height \(O_k(p^{2/(k-2)})\) among the chunks. If \(p\le n^C\), such relations occupy at most \(O_k(H^k B^{k-1})\) of the \(B^k\) conceivable tuples for \(H=O_k(n^{2C/(k-2)})\): for each coefficient vector choose all but one coordinate. This is an exponentially thin arithmetic constraint, not a count of prime denominators whose reciprocal expansions land in that thin set.

All the preceding exact formulas are elementary and apply to ordinary and Wieferich owners alike. They exclude particular cofactor shapes, not the existence of an unrestricted square owner.


## Consequences of the checked effective abc theorem

This section uses the [checked effective abc theorem](https://math.mit.edu/~drew/abc/#effectiveabc), unlike the preceding elementary results. It gives \(\log\operatorname{rad}(2^n+3)=(1-o(1))n\log2\), by applying it with summands \(2^n\) and 3. A square owner necessarily satisfies \(\log p\le\log((2^n+3)/\operatorname{rad}(2^n+3))=o(n)\), uniformly over owners. Therefore for fixed \(k,D\) and \(H=\exp(o(n))\), the nonlinear polynomial threshold \(B>1+C_{k,D}Hp^{2D}\) holds for **every** actual owner once \(n\) is large enough, not only for owners in a polynomial prime range.

For a separate refinement, fix \(k,r\) and a nonconstant \(P\in\mathbb Z[T]\) of degree less than \(k\). Let \(\alpha\) be a root of \(2^rT^k+3\), and let \(G\) be the primitive integral minimal polynomial of \(P(\alpha)\). This value is irrational by the degree of \(\alpha\), and \(G\) is separable even if \(P\) identifies some conjugates. Its composition with \(P\) is divisible over \(\mathbb Q[T]\) by \(2^rT^k+3\). Clear the fixed denominators. Outside finitely many primes, the centered residue \(u\) of \(P(B)\bmod p^2\) then satisfies \(p^2\mid G(u)\ne0\). The [polynomial abc consequence via Belyi maps](https://dms.umontreal.ca/~andrew/PDF/polysq3.pdf) gives \(\operatorname{rad}(G(u))\gg_{G,\varepsilon}|u|^{\deg G-1-\varepsilon}\), while \(p^2\mid G(u)\) gives \(\operatorname{rad}(G(u))\le |G(u)|/p\). Therefore \(|u|\ge p^{1-o(1)}\) as \(p\to\infty\). For the high chunks in the first section, the actual linear combination with coefficient polynomial \(P\) is consequently at distance at least \(B p^{-1-o(1)}\) from \(B\mathbb Z\), where the rounding loss is bounded in terms of \(P\). For the low chunks use \(2^rP\) in place of \(P\). This improves the exponent \(2/k\) governing the centered residue for a **fixed** combination when \(k\ge3\); it says nothing comparable about the varying coefficient vectors supplied by Minkowski's theorem.

## Affine-square separation in the actual cofactor

There is a second restriction, independent of the radix chunk calculations. Let \(e=n\bmod2\), \(Z=2^{\lceil n/2\rceil}\), \(\kappa=3\cdot2^e\), and \(M=2^e(2^n+3)/p^2\); then \(Z^2+\kappa=p^2M\). For integers \(a,T\) and \(S>0\), put \(b=S(M-T^2)-aZ\). The exact identity is
\[
 (2SZ-a p^2)^2-(2SpT)^2=a^2p^4+4Sbp^2-4S^2\kappa .
\]
Equality of the two completed squares forces \(a p^2=2S(Z\mp pT)\), so \(a\ne0\) and \(v_p(S)=2+v_p(a)\). In particular equality is impossible when \(p^2\nmid S\). This valuation threshold is sharp: for \(S=p^2\), choose a centered \(h\equiv Z\bmod p\) and take \(T=(Z-h)/p,\ a=2h,\ b=\kappa-h^2\). This always gives an exact affine representation and cancellation, with \(|a|\le p\) and \(|b|=O(p^2)\).

If \(p\nmid S\), \(|a|p^2\le SZ\), and \(4S^2\kappa\le p/2\), the gap \(h=|2SZ-a p^2-|2SpT||\) is positive and satisfies \(h^2\equiv-4S^2\kappa\bmod p\), hence \(h\ge\sqrt{p/2}\). The absolute difference of the completed squares is therefore \(\gg SZ\sqrt p\). If additionally \(|a|\le c_1\sqrt{SZ}\,p^{-7/4}\) and \(4S^2\kappa\le c_1 SZ\sqrt p\) for a sufficiently small absolute \(c_1\), the identity gives
\[
                    |M-T^2-aZ/S|\gg Z/(S p^{3/2}).
\]

For integer offsets \(S=1\) there is a stronger exact phase profile. Put \(u=Z/p-ap/2>0\) and \(d_a=\operatorname{dist}(u,\mathbb Z)\). Since \(M-aZ=u^2+\kappa/p^2-a^2p^2/4\), comparing the nearest two integer roots gives
\[
       \min_{T\in\mathbb Z}|M-aZ-T^2|
          =(2Z/p)d_a+O(1+|a|p+a^2p^2).
\]
The two offset parities have \(d_{\rm even}+d_{\rm odd}=1/2\). Thus one whole parity stays \(\gg Z/p\) away from every square throughout \(|a|\le c_2\sqrt Z\,p^{-3/2}\) for a sufficiently small \(c_2\), once \(Z/p\to\infty\). Both parities stay \(\gg Z/(p(\log p)^{1+\eta})\) away in the correspondingly shorter range \(|a|\le c_2\sqrt Z/[p^{3/2}(\log p)^{(1+\eta)/2}]\), except at \(O(P/(\log P)^{1+\eta})\) candidate primes in \(p\asymp P\). In fact a prime violating the phase separation divides one of the positive integers \(h^2+4\kappa\) with \(|h|\ll P/(\log P)^{1+\eta}\); the logarithmic height of their product gives this bound (both possible \(\kappa\)'s are fixed). For ordinary \(p\ge X\) in a fixed linear band \(p\asymp X\), the lifted period \(p\,\operatorname{ord}_p(2)\) means each exceptional prime can own at most one row \(n\in[X,2X]\). So this two-parity conclusion applies to all such ordinary owners on a relative density-one set of prime exponent rows.

For \(Z\gg p(a^2 p^4+\kappa)\), the rational \((2Z-a p^2)/(2p)\) is a principal continued-fraction convergent to \(\sqrt{M-aZ}\). Its reduced denominator is \(p\) for even \(a\), \(2p\) for odd \(a\), and the exact square identity gives a nonzero error \(O((a^2p^4+\kappa)/(p Z))\). Legendre's criterion applies, and the next partial quotient is \(\gg Z/[p(a^2p^4+\kappa)]-2\). The irrationality required here follows also from the first identity: if \(M-aZ=T^2\), either the completed squares cancel (impossible for \(S=1\)) or their positive gap is at least \(1\), forcing an absolute difference \(\gg Z\), whereas \(|a^2p^4-4\kappa|=o(Z)\) in this range.

These affine and continued-fraction restrictions describe cofactors of actual owners. They do not eliminate generic owners.
