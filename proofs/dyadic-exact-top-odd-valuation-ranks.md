# Many exact-top odd-valuation primes in dyadic powers

*Research note, 16 December 2026. AI-assisted derivation; no priority claim. This result is about valuation parity, not squarefree infinitude.*

**Prior-work correction.** [Granville, Theorem 1](https://arxiv.org/pdf/1212.6306#page=2) proved that every \(2^m-1\), \(m>1\), except \(m=6\), has a primitive prime of odd valuation. Applying this at \(m=2^{s+1}d\) puts the prime in \(2^{2^s d}+1\) with exactly the same valuation, since it cannot divide \(2^{2^s d}-1\). Thus an exact-top odd-valuation prime exists for **every** odd rank \(d\), simultaneously for all \(s\), apart from \((s,d)=(0,3)\). This is stronger than both existence counts below. We retain the character arguments as alternative proofs of their stated lower bounds, not as advances on this existence question. The ordinary-square avoidance and small-prime valuation conclusions follow from their separate support argument and can use Granville directly for the odd-valuation coordinate. The Mersenne inverse Jacobi identity below is due to Hendrik Lenstra, as credited in Granville's introduction and §3.


**Theorem.** For all sufficiently large \(X\), uniformly for every \(s\ge0\), there are
\[
\gg \frac{X}{(\log\log\log X)^2}
\]
odd squarefree \(d\in(X/2,X]\) such that \(2^{2^s d}+1\) has a prime \(p\) of odd valuation and exact order \(\operatorname{ord}_p(2)=2^{s+1}d\). The qualifying \(d\) can depend on \(s\). Such a prime is absent from every other \(2^{2^s u}+1\) for odd \(u\le X\), and from every plus value of a different dyadic color. Thus the corresponding rational squareclasses are independent, even in the presence of all the other plus values in this range.

For \(s=0,1\) an elementary residue modulo 8 already gives a positive density of qualifying ranks; the significance is the uniformity in **all** \(s\), and the composite ranks. The analogous prime-rank existence for almost every odd prime \(d\), simultaneously for every \(s\), follows from [Ljunggren's negative-base square theorem, p. 18](https://msleziak.com/temp/Ljunggren.pdf#page=2) and the imprimitive estimate below.

## 1. A family of small auxiliary moduli

Put \(L=\log\log X\), \(B=L^2\), and fix constants \(K>A>4\). Use auxiliary primes \(\ell\in[B^A,B^K]\) with \(\ell\equiv3\bmod4\) and \(m_\ell=(\ell-1)/2\) having no prime divisor \(\le B\). In each dyadic interval \([Y,2Y]\) within this range the lower linear sieve gives \(\gg Y/(\log Y\log B)\) such primes. Indeed, start with primes in the class \(3\bmod4\). For each odd squarefree \(b\), the condition \(b\mid(\ell-1)/2\) is a single reduced class modulo \(4b\). The local density is \(1/\varphi(b)\), of sieve dimension one. Bombieri–Vinogradov bounds the sum of remainders by \(O(Y/\log^C Y)\), with \(C\) as large as needed, up to \(D=Y^{1/2}/\log^{C'}Y\). Since \(\log D/\log B>2\) by a fixed margin, the sieve gives the stated lower bound. See [Bombieri, *Le grand crible*](https://www.numdam.org/item/AST_1987__18__1_0.pdf) and [Iwaniec, *Rosser's sieve*](https://www.impan.pl/shop/publication/transaction/download/product/102606). In particular the auxiliary reciprocal mass satisfies
\[
\frac{1}{\log B}\ll \eta:=\sum_{\ell\ {\rm auxiliary}}\frac1{\ell-1}\ll1.
\]
The lower bound is the sum of the dyadic bounds; the upper bound follows by summing over all primes between two fixed powers of \(B\).

For each auxiliary \(\ell\), choose \(q_\ell\mid 2^\ell-1\) with \((3/q_\ell)=-1\), and let \(F_\ell\) be the quadratic nonresidue bit for \(1+2^a\bmod q_\ell\) on \(G_\ell=(\mathbf Z/\ell\mathbf Z)^\times/\{\pm1\}\), as in the [odd-valuation layer proof](dyadic-odd-valuation-primitive-layers.md). It is nonconstant. Choose a nontrivial translation character with nonzero component of \(F_\ell\), of order \(e_\ell>1\) dividing \(m_\ell\); thus \(e_\ell>B\). Call a reduced class usable for \(\ell\) if it is outside that character's kernel. The fraction of unusable classes is \(1/e_\ell\).

## 2. Choose the last prime after choosing the small factors

Take squarefree products \(z\) of all primes \(B^{2K}<p\le X^{1/16}\), initially without any residue restriction. Give each \(z\) weight \(1/z\). The total weight is \(\asymp\log X/\log B\) by Mertens' theorem. Normalize these weights to a probability measure: choices of prime factors are independent, with inclusion probabilities \(1/(p+1)\). The mean of \(\log z\) is at most \((1/16+o(1))\log X\), so more than half the weight has \(z\le X^{1/4}\).

For any fixed auxiliary \(\ell\), the probability that \(z\) contains a prime in an unusable class is \(O(L/e_\ell)=O(1/L)\). To see this, sum \(1/(p+1)\) over the unusable classes. There are \((\ell-1)/e_\ell\) of them, and Brun–Titchmarsh followed by partial summation, starting at \(B^{2K}\ge\ell^2\), gives \(O(L/e_\ell)\). Explicitly the summed counting bound up to \(t\) is \(O(t/(e_\ell\log(t/\ell)))\), whose reciprocal integral up to \(X^{1/16}\) is \(O(L/e_\ell)\). The expected auxiliary mass lost is therefore \(O(\eta/L)\). By Markov's inequality, a total weight \(\gg\log X/\log B\) is on \(z\le X^{1/4}\) with good auxiliary mass \(\eta_z\ge\eta/2\), where good means that all prime factors of \(z\) are usable for that auxiliary.

For each good \(\ell\) the vector
\[
V_{\ell,z}=\prod_{r\mid z\ {\rm prime}}(I+T_r)F_\ell
\]
is nonconstant, since the selected nontrivial component survives. Given \(s\), write \(a=2^s\) in \(G_\ell\) and choose one reduced class \(b_\ell\bmod\ell\) with \(V_{\ell,z}(a b_\ell)\ne V_{\ell,z}(a)\). For any prime \(P\in(X/(2z),X/z]\) in this class, \(d=zP\) has \(\Phi_{2d}(2^{2^s})\) nonsquare by the cyclotomic character identity. The last class need not be usable.

Count the union of these prime conditions for a fixed \(z\), to avoid counting the same \(P\) repeatedly. With \(M_z=X/(z\log X)\), Siegel–Walfisz gives a sum of single-class counts \(\gg M_z\eta_z\) and a sum over pairwise intersections \(\ll M_z\eta_z^2\), up to negligible errors. Indeed, two different auxiliary primes give a single reduced CRT class modulo their product, at most \(B^{2K}\), and the lower endpoint is at least \(X^{3/4}/2\). The summed errors remain negligible even over all pairs. By Cauchy–Schwarz the union has size \(\gg M_z\eta_z/(1+\eta_z)\gg M_z/\log B\).

The pair \((z,P)\) is identifiable from \(d\), since \(P\) is the unique largest prime. Summing \(X/(z\log X\log B)\) over the retained \(z\) gives \(\gg X/(\log B)^2\) distinct candidate ranks in \((X/2,X]\), uniformly in \(s\).

## 3. Remove the imprimitive possibilities

Write \(H(p)=\operatorname{ord}_p(2)=2^j d_p\) with \(d_p\) odd, allowing \(j=0\). For \(Q\ge3\),
\[
\sum_{p>Q}\frac1{p d_p}\ll Q^{-1/2}(\log Q)^2.
\]
For fixed \(H\), the primes divide \(2^H-1\), are \(1\bmod H\), and number \(O(H)\). If \(H\le\sqrt Q\), the group contributes \(O(H/(Qd_p))\); summing first in \(d_p\) then \(j\) gives \(O(Q^{-1/2}\log Q)\). If \(H>\sqrt Q\), summing over the possible quotients in \(p=1+kH\) gives \(O(\log(2H)/(H d_p))\) for the group. Sum over \(d_p>\sqrt Q/2^j\) for \(2^j\le\sqrt Q\), then over all \(d_p\) for \(2^j>\sqrt Q\), to obtain the asserted bound.

If a prime occurs imprimitive in \(\Phi_{2d}(2^{2^s})\) with \(d\) squarefree, then \(d=p d_p\) and \(p>\sqrt{2d}>\sqrt X\). There are at most \(X\sum_{p>\sqrt X}1/(p d_p)=O(X^{3/4}\log^2 X)\) such integers \(d\le X\), uniformly in the color. This is negligible. On each surviving nonsquare layer one prime has odd valuation, and it is primitive. Its valuation in the layer is its valuation in \(2^{2^s d}+1\); it cannot divide the rank \(d\) since \(p>2d\). At the same color the rank divisibility criterion shows that \(p\) can occur only on odd multiples of \(d\). There are no other such rows in the range, and the exact 2-part of its order prevents a hit in a different color.

For the elementary low-color assertion, at \(s=0,1\) and odd squarefree \(d>1\) only the \(e=1\) factor in the cyclotomic product can differ from 1 modulo 8. The resulting residues for \(s=0\) are 3, and those for \(s=1\) are 5. The same argument at \(s=0\) gives \(\Phi_d(2)\equiv7\bmod8\) for the minus sign. Consequently, for a positive proportion of odd squarefree \(d\in(X/2,X]\), the plus and minus values at exponent \(d\) both have private odd-valuation coordinates across **both** signs at every exponent up to \(X\). In the minus case the coordinate has odd order \(d\); in the plus case it has order \(2d>X\), so it cannot hit a minus value in this range.

## 4. One family of ranks that works in every color

There are also \(\gg X/(\log X)^{1/29}\) odd squarefree \(d\in(X/2,X]\) that work **simultaneously for every \(s\)**. Each such \(d\) also supplies an odd-valuation prime of exact order \(d\) in \(2^d-1\). This is a different quantifier from the stronger count above.

Use \(\ell=59\), \(q_1=179951\), \(q_2=3203431780337\), the two prime factors of \(2^{59}-1\). The group \(G\) is cyclic of order 29, generated by the class \(g\) of 2. For each \(q\), let the minus bit on a lift \(a\) be the quadratic nonresidue indicator of \(1-2^a\bmod q\). Under \(a\mapsto-a\) it changes by the constant bit of \(-1\bmod q\), since \(2\) is a square modulo \(q\). Use the square representative of each class modulo 59 to define its even component on \(G\). Applying at least two differences \(I+T_r\) kills the orientation part. The plus bits are obtained from the minus bits by \(I+T_g\), because \(1-2^{2a}=(1-2^a)(1+2^a)\).

Here is a finite certificate. Index bits by \(g^j\), \(0\le j<29\), with \(g^0\) the least significant bit. Evaluate the minus bit at the square representative \(a=(-1)^j2^j\bmod59\), then apply \(I+T_{g^i}\) for \(i=1,2,5,7,8,11,13\). Evaluating a Legendre bit uses \( (1-2^a)^{(q-1)/2}\bmod q\).
 
| \(q\) | Transformed minus mask | Mask after one more \(I+T_g\) |
| --- | ---: | ---: |
| 179951 | 84994795 | 395878302 |
| 3203431780337 | 373664685 | 224886395 |

The minus masks have bitwise OR with bit zero set, and the two plus masks have bitwise OR \(536870911=2^{29}-1\). The entries can be checked using repeated squaring; both \(q\)'s are prime by trial division up to their square roots.

On the nonconstant component of \(\mathbf F_2[G]\) the transformations act by multiplication in \(\mathbf F_{2^{28}}\): \(\Phi_{29}\) is irreducible over \(\mathbf F_2\), since the order of 2 modulo 29 is 28. Each \(I+T_r\) for \(r\not\equiv\pm1\bmod59\) acts by a nonzero field element. The subgroup generated by these elements is finite. Fix a usable class for a final prime \(P\). For every possible product of transformations from the other primes, reserve a finite set of distinct primes in usable classes realizing a correction to the certified target product, including the specified final class. Such corrections exist because inverses in the finite subgroup are positive powers; primes in the finitely many required classes exist by Dirichlet's theorem.

To count rows, take small-prime squarefree products \(z\le X^{1/4}\) supported on the 56 usable classes modulo 59, excluding all reserve primes and 2 and excluding \(z=1\). Their reciprocal weight is \(\gg(\log X)^{28/29}\) by the fixed-modulus version of the Euler-product truncation in Section 2. For each \(z\) choose its reserve product \(r\), bounded by a constant, and choose the final \(P\) from its specified class in \((X/(2zr),X/(zr)]\). The count is \(\gg X/(zr\log X)\). The factorization of \(d=zrP\) identifies the largest \(P\), the reserve factors and \(z\), so the map is injective. The certificate gives a nonsquare plus layer for *every* \(s\), and a nonsquare minus layer at base 2. Remove the same \(O(X^{3/4}\log^2 X)\) possible imprimitive ranks, using the tail estimate for both even and odd orders. Every surviving rank then has the asserted primitive odd-valuation coordinates.

## 5. A factorization-free Jacobi signature for the auxiliary modulus

The prime-factor search for an auxiliary test can also be replaced by a Jacobi symbol. For any odd prime \(\ell\), put \(M=2^\ell-1\). If \(a\not\equiv0\bmod\ell\), let \(t\) be the positive least absolute representative of the inverse class \(a^{-1}\) modulo sign, so \(1\le t\le(\ell-1)/2\). Then
\[
\left(\frac{1+2^a}{M}\right)=(-1)^t.
\]

To verify it, write \(M_r=2^r-1\). For \(1<a<\ell\), Jacobi reciprocity for \(M_a,M_\ell\), both \(3\bmod4\), and \(M_\ell\bmod M_a=M_{\ell\bmod a}\), show that \((M_a/M_\ell)=(-1)^k\), where \(k\) is the number of Euclidean divisions of \((\ell,a)\) until the remainder 1 is reached. The extended Euclidean coefficient of \(a\) at remainder 1 has sign \((-1)^k\). It is the least absolute inverse: the next quotient is at least 2, and the coefficient of \(a\) at remainder zero is \(\pm\ell\), so the magnitude at remainder 1 is at most \(\ell/2\). The case \(a=1\) is immediate. Thus the Jacobi sign of \(M_a\) records the sign of that inverse. Now \(M_{2a}=M_a(1+2^a)\). Replacing \(a\) by \(-a\) does not change the plus symbol, since \(2\) is a square in the Jacobi character. Choose the sign so that the inverse is \(t>0\). The inverse of \(2a\) is positive in its least-absolute form when \(t\) is even and negative when \(t\) is odd. Dividing the two Mersenne Jacobi symbols proves the formula.

For \(\zeta=e^{2\pi i/\ell}\), this is also the signature of the real cyclotomic unit \(\zeta^{-(\ell+1)/2}(1+\zeta)\) under the automorphism indexed by \(a^{-1}\). Indeed its value at the representative \(t\) is \((-1)^t2\cos(\pi t/\ell)\). This identifies the translation vector but does not assert that any particular primitive Fourier component is nonzero; the counting argument only needs some nontrivial component.

## 6. Exact-top witnesses while avoiding ordinary squares

For any fixed \(J\ge1\), put \(L=\log\log X\), \(H=\exp(L^J)\). For each color \(s\) there are \(\gg_J X/L^{C_J}\) squarefree odd ranks \(d\in(X/2,X]\) with an exact-top odd-valuation prime, with **no ordinary prime square in either sign**, and with all valuations at primes \(p\le H\) fixed at the corresponding anchors \(2^{2^s}\pm1\). The ranks can depend on \(s\). In particular, at a squarefree plus anchor, these rows have no square divisor at any \(p\le H\); they may still have new Wieferich squares above \(H\).

Here one combines the averaged character argument with the [rough ordinary-square-free support](dyadic-ordinary-free-semigroups.md). A prime is allowed if it is \(>H\) and passes that note's Kummer gate for some odd order prime \(\ell'\le(\log X)^{1/40}\). For the small factors \(z\) in Section 2, use only allowed primes \(H<p\le X^{1/16}\). Their Euler weight is \(\gg_J\log X/L^{C_J}\) by the reciprocal-mass bound in the support note. The Markov argument for good auxiliaries still holds: restricting the prime pool only reduces the reciprocal sum of unusable classes. Also \(H>B^{2K}\) for large \(X\).

For the last prime, the ordinary-square-free support occupies a \(1-O(1/\log\log y)\) proportion in **each** reduced auxiliary class modulo \(\ell\) in any interval \((y,2y]\) used in Section 2. To verify the uniform version, use in that support sieve the Kummer moduli \(D\le(\log y)^{1/20}\) which are coprime to \(\ell\). The fields \(\mathbb Q(\zeta_D,2^{1/D})\) and \(\mathbb Q(\zeta_\ell)\) are linearly disjoint: the first is unramified at \(\ell\), while every nontrivial subfield of the second is ramified at \(\ell\). The simultaneous bad-gate density in a specified reduced class is therefore \(1/(D(\ell-1))\). The degree of the compositum is \(O(D^2\ell)\) and its root discriminant is \(O(D^2\ell)\). Since \(\ell\) is bounded by a fixed power of \(\log\log X\) and \(y\ge X^{3/4}/2\), [the same effective Chebotarev estimate](factorial-exponent-prime-support.md) gives errors \(O_A(y/(\log y)^A)\) for any fixed \(A\). The same Selberg weights apply after removing the single auxiliary prime \(\ell\) from the sieve. This gives the asserted class-by-class bound.

Use this to lower-bound the single-class counts for allowed \(P\); for pair intersections the unrestricted upper bound still suffices. Section 2's Cauchy–Schwarz argument gives \(\gg X/(z\log X\log B)\) choices for each retained \(z\). Summing, removing the negligible imprimitive ranks, and absorbing a factor \(\log B\) into \(L^{C_J}\) proves the count. All prime factors of \(d=zP\) are allowed, so the valuation conclusions are exactly those of the support note.
