# Polynomial-kernel exclusions for factorial cofactor rays

*AI-assisted proof note. Unconditional. The conclusion rules out a specified family of actual parity cofactors. It does not require two owners or any assumption about other prime divisors.*

Write
\[
           N=n!/|c|=a b^2,\qquad N+s=D y^2,\qquad s=\operatorname{sgn}(c),
\]
with \(a,D\) positive squarefree. For some absolute \(\delta,\eta>0\), the following holds uniformly for sufficiently large \(n\), nonzero integer shifts with \(|c|\mid n!\) and \(|c|\le \exp(\delta n)\), and positive integers \(k\). If an actual cofactor satisfies \(D=a k^2+r\), \(r\ne0\), then
\[
             sr\text{ is a positive square}
                  \quad\text{or}\quad
                |\operatorname{sf}_{\pm}(sr)|>n^\eta .
\]
There is no restriction on the height of \(r\) itself. In particular every fixed signed offset with \(sr\) not a square is impossible, even if it lies outside the [integrality-based Pell rays](factorial-canonical-midpoint-and-cofactor-exclusions.md).

For any fixed nonzero \(c\), a set of rows of natural density \(3/4\) has the stronger conclusion for **all odd \(k\)**: every nonzero residual \(D-a k^2\) at those \(k\) has signed squarefree kernel of magnitude \(>n^\eta\). This applies at the nearest positive odd \(k\) to \(\sqrt{D/a}\) whenever the residual is nonzero.

## Full splitting on the last valuation-one prime interval

The shifted factorial identity immediately gives
\[
                              r y^2\equiv s\pmod a .
\]
Thus every odd prime \(\ell\mid a\) is coprime to \(r\) and has \((sr/\ell)=+1\). On \(n/2<\ell\le n\) the factorial valuation is exactly one; hence all such primes belong to \(a\) except those dividing \(|c|\). The number omitted is at most \(\log |c|/\log(n/2)\).

Let \(t=\operatorname{sf}_{\pm}(sr)\ne1\), and let \(E=\mathbb Q(\sqrt t)\), with \(|\Delta_E|\le4|t|\). For \(|t|\le n^\eta\) and sufficiently small absolute \(\eta\), there are \(\gg n/\log n\) inert primes of \(E\) in \((n/2,n]\), uniformly in \(t\). Here is a direct use of [Thorner–Zaman, Theorem 1.1](https://arxiv.org/abs/1803.02823): at \(x=n,n/2\), in a quadratic field with this discriminant cap, their relative error is as small a fixed constant as desired by first taking \(\eta\) sufficiently small. The inert-class main term is half of \(\operatorname{Li}(x)+\operatorname{Li}(x^\beta)\) if the exceptional zero \(\beta\) exists, and half of \(\operatorname{Li}(x)\) otherwise. The sign is plus because the exceptional nontrivial quadratic character has value \(-1\) there. Subtracting the two estimates therefore leaves \(\gg n/\log n\), since the ordinary \(\operatorname{Li}\) difference alone has this size and the exceptional term is increasing. The errors at the endpoints are absorbed by choosing \(\eta\) small.

Take \(\delta\) so small that fewer primes can divide \(|c|\) than the inert-prime lower bound. An inert prime remaining in \(a\) contradicts the exact congruence. This proves the first assertion. For fixed \(c\) and fixed nonsquare \(sr\), the same argument needs only the ordinary prime number theorem in a fixed progression.

## Binary states of the factorial parity core

For fixed \(c\), the state of \(a\) consisting of its parity and its odd part modulo 8 is equidistributed over the eight possibilities. One can prove this by reading the binary digits of \(n\). Put \(O(n)=\operatorname{odd}(n!)\bmod 8\) and \(V(n)=v_2(n!)\bmod2\). For \(n=2m+b\), \(b\in\{0,1\}\), we have
\[
 V(n)=V(m)+m\bmod2,\qquad
 O(n)=O(m)G(n\bmod8),\quad
       G=(1,1,1,3,3,7,7,1).
\]
The formula for \(G\) multiplies the odd factors up to \(n\), using \(1\cdot3\cdot5\cdot7\equiv1\bmod8\). Track the two quantities together with \(m\bmod4\). Appending a binary digit moves the residue by \(t\mapsto2t+b\bmod4\) and multiplies the group state by a value depending only on \(t,b\).

With fair digits, the transition matrix is doubly stochastic: each residue has two incoming transitions, and each is bijective on the group state. It is irreducible and aperiodic. Indeed two zeros always return the residue to zero; the binary words for \(4,12,20\) each return residue zero and give group increments \((1,3),(0,7),(0,5)\), which generate the eight-element group, and the zero digit is a self-loop at residue zero. From residue zero two appended digits reach every residue. Thus the stationary law is uniform, and the distribution converges to it uniformly from every initial state. Partitioning an initial integer interval into aligned binary blocks with a fixed high prefix and a growing number of free low digits gives natural equidistribution, not just convergence along powers of two.

The parity and odd-part class of \(a\) are obtained from this state by removing \(|c|\) (a fixed group translation); removal of a square has no effect because every odd square is \(1\bmod8\). Hence exactly one eighth of the rows have each state.

## Closing the odd-\(k\) square branch on three quarters of the rows

If the first assertion leaves \(r=s t_0^2\), actual divisibility at 2 gives
\[
                      D\equiv s\bmod8,\qquad
                 a k^2\equiv s(1-t_0^2)\bmod8 .
\]
Here \(N\equiv0\bmod8\) and \(y\) is odd. If \(t_0\) is odd, then \(a k^2\equiv0\bmod8\); since \(a\) is squarefree, this is impossible for odd \(k\). In fact \(k\) must be even, and divisible by four if \(a\) is odd. If \(t_0\) is even, the right side is \(s\) or \(5s\bmod8\), and therefore \(a,k\) must be odd and \(a\) must be in one of those two odd residue classes. Those states have total density one quarter. On the other three quarters, no even-\(t_0\) square ray exists for any \(k\), and no square ray at all exists for odd \(k\). Together with the splitting obstruction this proves the claim.

The restriction concerns parity cofactors close to, or in specified squareclasses relative to, \(a k^2\). It does not assert that an unrestricted isolated prime-square witness must yield such a residual.

## An odd prime in the upper residual for negative shifts

For fixed \(c\), put \(r=a-Dk^2\ne0\) instead. Now \(r b^2\equiv-s\bmod D\), so \(\gcd(r,D)=1\) and the Jacobi symbol \((r/D)=(-s/D)=1\), using \(D\equiv s\bmod8\). For every positive integer \(u\) coprime to \(D\), reciprocity and the supplement at 2 give
\[
                              (u/D)=\chi_{sD}(u).
\]
Here \(sD\) is a signed fundamental discriminant, and \((2/D)=\chi_{sD}(2)=1\). Consequently
\[
                 \chi_{sD}(|r|)=
                    \begin{cases}1,&r>0,\\s,&r<0.\end{cases}
\]
For a negative shift, every positive upper residual \(Dk^2-a\) therefore has a prime to odd valuation inert in \(\mathbb Q(\sqrt{-D})\). This prime is greater than \(n\): the congruence \(N+s=D y^2\) gives \(\chi_{sD}(\ell)=+1\) at every prime \(\ell\le n\), because all those primes divide \(N\) for fixed \(c\) and large \(n\). In particular if \(D<a\) the neighboring upper residual at \(k=\lfloor\sqrt{a/D}\rfloor+1\) has nonsmooth parity kernel. Taking \(k=1\) shows that a negative-shift cofactor never lies in the interval \(a<D\le a+n\).

The same observation applies directly next to the actual square part: at a negative shift the positive residual
\[
                     D(y+j)^2-N=Dj(2y+j)-1\qquad(j\ge1)
\]
is \(-1\bmod D\), and consequently has character \(-1\) in \(\mathbb Q(\sqrt{-D})\). Each such upper residual has an inert prime greater than \(n\) to odd valuation. For the [square-step sets with the height bound used for even products](factorial-near-owner-linear-residuals.md), the upper residuals are in fact fully independent in squareclasses: the same rational square-root truncation works for their even products (the signs of the linear roots change but not the bounds), while every odd product has character \(-1\). This conclusion applies at an actual square part and does not assert that its original prime-square divisor is absent.
