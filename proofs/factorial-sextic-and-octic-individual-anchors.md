# Individual sextic and octic factorial anchors

*AI-assisted research note. These are actual first-power exclusions in specified prime and exponent corridors. They do not treat unrestricted individual square divisors.*

We start with the split Jacobi and Gross–Koblitz identities in the [cubic, quartic and sextic anchor note](factorial-cubic-quartic-sextic-anchors.md). An ordinary hit in this file means \(n!\equiv\pm c\bmod p\) with fixed \(c\ne0\); it is not a statement about the base-\(A\) Wieferich property.

## A polynomial-width average and conic fibers at the sextic index

Let \(p=6m+1\), take \(n=5m+h\), and reduce \((5m+h)!/(5m)!\) as a signed rational \(R(h)=A/B\) at \(5m\equiv-5/6\bmod p\). The numerator is \(\prod_{j=1}^h(6j-5)\) and denominator \(6^h\) for \(h\ge0\); for \(h=-k\) the unsigned numerator is \(6^k\) and the denominator is \(\prod_{j=0}^{k-1}(6j+5)\). Write \(4p=T^2+3V^2\) for the cubic Jacobi trace \(T\equiv1\bmod3\) with \(3\mid V\). The known sextic gamma identity \(\Gamma_p(1/6)^6=-\phi(-1)J^4\), with \(J\bmod p=T\) and \(\phi\) the quadratic character, forces
\[
                      A^6 T^4+\phi(-1)c^6B^6\equiv0\bmod p .
\]
For \(X<p\le2X\) and \(|h|\le H=o(X)\), count the \(O(\sqrt X)\) possible \(T\) for each offset and sign. A nonzero marker has logarithmic height \(O_c(\log X+|h|\log(2+|h|))\). A zero marker fixes at most two possible \(T\)'s per offset and sign, each with \(O(\sqrt X)\) norm parameters. Therefore there are at most
\[
             O_c\left(\sqrt X\left[1+H+
                         \frac{H^2\log(2+H)}{\log X}\right]\right)
\]
actual hits counted by \((p,h)\). This gives \(o(X)\) exceptional rows for \(H=o(X^{1/4})\), and a density-zero set of primes when a fixed power slack below \(X^{1/4}\) is used. Reflection yields the reciprocal local target at the other index via Wilson, the same two signs when \(c=\pm1\).

### Sharper fibers for \(p\equiv7\bmod12\)

When \(c=1\) the marker factors, and for some sign \(\epsilon\) with \(A>0\) and an integer \(t\) we have
\[
 A^3T^2-\epsilon B^3=t p,\qquad
 (4A^3-t)T^2-3tV^2=4\epsilon B^3.
\]
If \(h\ne0\), both degenerate values \(t=0,4A^3\) would force \(A=1\) by coprimality. This is possible only for \(h=1\), \(B=6\), and would require \(T^2=216\) or \(V^2=72\), both impossible. For every fixed remaining \(t\) this is a genuine norm equation. It gives \(O_h(\log X)\) primes at each fixed nonzero \(h\), since there are only \(O_h(1)\) possible \(t\).

The uniform estimate used for growing offsets is as follows. For \(a x^2-b y^2=N\ne0\), \(ab\ne0\), with parameters and coordinates of size \(X^{O(1)}\), there are at most \(X^{o(1)}\) solutions for the fixed coefficients and right side. Multiply by \(a\) to write \(u^2-\Delta y^2=aN\). If \(\Delta\) is a square, factor into two integers. Otherwise write \(\Delta=D f^2\) with \(D\) squarefree. The principal ideal of the algebraic integer \(u+fy\sqrt D\) has norm \(|aN|\). The number of ideals at this norm is bounded uniformly by \(\tau(|aN|)^2\) from prime ideal factorization. Per principal ideal the bounded generators differ by units. In a real quadratic field the fundamental unit is bounded below by the golden ratio (from its integer trace and norm \(\pm1\)), and the nonzero norm bounds both absolute conjugates polynomially above and below; there are \(O(\log X)\) possible unit powers. In the imaginary case there are at most six units.

For \(0<h\le C\log X/\log\log X\), the number of possible \(t\) is \(O(1+A^3+B^3/X)=O(X^{3C+o(1)})\). For negative \(h\) in that range it is \(X^{\max(0,\,3C-1)+o(1)}\), because \(A=X^{o(1)}\) and \(B\le X^{C+o(1)}\). Thus for the **negative** offsets the number of possible primes over all \(h\) in the range is \(X^{o(1)}\) up to \(C=1/3\), and improves the \(X^{1/2+o(1)}\) bound for \(C<1/2\). The positive bound improves it for \(C<1/6\). This is a counting result, not a pointwise assertion for every negative offset.

For every fixed nonzero \(c\), \(h=1\) is eventually excluded at \(p\equiv7\bmod12\). Here write \(T^2-\epsilon(6|c|)^3=t p\); size and reduction modulo 3 leave \(t=1,4\). At \(t=1\) the conic is \(T^2-V^2=288\epsilon|c|^3\), with finitely many solutions. At \(t=4\) a real solution requires \(V^2=72|c|^3\), so \(|c|=2d^2\) and \(|V|=24d^3\). This would force \(p=(T/2)^2+432d^6\equiv1\bmod4\), a contradiction.

As a separate exact-anchor observation, at \(p\equiv1\bmod24\) and \(|c|=2d^2\), factor the marker \(T^4+c^6=(T^2+4d^3T+8d^6)(T^2-4d^3T+8d^6)\). A divisible factor equals \(t p\), \(1\le t\le4\) eventually, giving
\[
 [(4-t)T\pm8d^3]^2-3t(4-t)V^2=32(t-2)d^6.
\]
At \(t=1,3\) factorization gives only finitely many; at \(t=2\) the zero right side with nonsquare discriminant gives none. At \(t=4\) substitution gives \(p=(9V^4+64d^{12})/(64d^6)\). Hence there are at most \(O_c(X^{1/4})\) primes up to \(X\) in this target family at the exact index.

## A split eighth marker, and individual small-coordinate exclusions

Let \(p=8a+1\) and set \(U_j=\Gamma_p(j/8)\). Use the octic and quartic Jacobi integers in the same embedding,
\[
 K=u+v\sqrt{-2},\quad p=u^2+2v^2,\qquad
 J_4=x+iy,\quad p=x^2+y^2.
\]
They reduce to \(2u\) and \(2x\) at the distinguished prime. The earlier identities \(K=-U_1U_3/U_4\), \(U_4^4=1\) and \((U_1/U_3)^4=-J_4^2\) give \(U_1^8=-K^4J_4^2\), reducing to \((8u^2y)^2=(16v^2y)^2\bmod p\). Thus at the actual row \(7a+h\) with the reduced short ratio \(A/B\) at \(7a\equiv-7/8\), any signed hit forces the **individual** marker
\[
                   16A^4v^2y\equiv\pm c^4 B^4\pmod p .
\]
Wilson gives the reciprocal test at the reflected one-eighth index. At \(h=0,c=1\) this immediately excludes the exact anchor when \(16v^2|y|+1<p\), since the integer cannot equal \(\pm1\). In particular \(|v|\le(1/4-\epsilon)p^{1/4}\) suffices for large \(p\); the equivalent version with \(8u^2y\) gives the corresponding \(u\) cutoff.

For a quantitative cone, write \(16A^4v^2y=t p+\epsilon c^4B^4\) and restrict to \(p\in[X,2X]\), \(|v|\le V\), \(|y|\le Y_0\). For each fixed \(v,t\ne0,\epsilon\), completing the Gaussian norm gives
\[
                (t x)^2+(t y-8A^4v^2)^2
                        =64A^8v^4-\epsilon t c^4B^4 .
\]
A zero right side would give \(x=0\), impossible for an odd prime norm; a positive one has \(X^{o(1)}\) representations as long as the parameters are polynomially bounded, in particular in the fixed logarithmic-offset scale. Summing over nonzero \(t\) gives at most
\[
                  X^{o(1)}\,\frac{V(A^4 V^2Y_0+c^4B^4)}X
\]
nondegenerate hits. At \(h=0,c=1\) no \(t=0\) is possible, and \(Y_0\le\sqrt{2X}\) gives the bound \(V^3X^{-1/2+o(1)}\) in the nonempty cone. Alternatively fix \(y,t\) instead and use
\[
                   (16A^4y-2t)v^2-t u^2=\epsilon c^4B^4 .
\]
At the same exact anchor neither vanishing coefficient is possible (the alternative \(t=8y\) would require \(8yu^2=\pm1\)). The conic bound thus gives \(Y_0^2X^{o(1)}\) hits for a small \(y\) cone. The thin-coordinate estimates genuinely improve raw coordinate tallies, not the count of all generic exact-anchor hits. Indeed \(p=601,h=0\) is a genuine signed hit at the upper index.

At a general fixed shift the exceptional values \(t=0\) or \(t=8A^4y\) require \(A\mid c\), so only finitely many offsets are possible and the nonzero right side bounds \(v,y\) or \(u,y\), respectively. In the first branch compare \(u^2-x^2=y^2-2v^2\ne0\) to get finitely many primes; in the second use the nonsquare conic \(x^2-2v^2=u^2-y^2\), giving \(O_c(\log X)\). For example for \(c=1\) the \(t=0\) branch occurs only at \(h=1\) with \(v=2,4,8\) up to signs (since \(v\) is even and \(4\mid y\)); factoring the first displayed difference leaves the candidate primes \(137,257,857,7577,23417\), of which direct factorial calculation leaves \(137,257\). This branch cannot be discarded without inspection.

These are split-class results about individual indices, distinct from the [paired inert-class tests](factorial-inert-sextic-octic-pairs.md). In neither case does a satisfied congruence itself assert a square hit.
