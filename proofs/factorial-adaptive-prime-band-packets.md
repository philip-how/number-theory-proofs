# Adaptive bands for prime divisors of shifted factorials

*AI-assisted. The bounds count actual prime divisors of \(n!\pm1\). They apply to selected bands, not to all possible divisors.*

Partition the rows \(X<n\le2X\) into consecutive blocks of length \(L\) (the last may be shorter), with \(1\le D\le L\le X\). For each block choose an arbitrary set of at most \(B\) candidate primes \(p\ge P_0>X\). These sets may be different for each block and may depend on the factorial values. The number of rows for which a candidate prime divides either \(n!-1\) or \(n!+1\) is
\[
 \ll \frac{XB}{D}+\frac{D^4\log(2D)}{\log P_0}.
 \tag{1}
\]
All constants are absolute. A bound for square divisors follows immediately because this also excludes first powers.

For example, fix \(0<\epsilon<1/4\), take \(L=D=\lfloor X^{1/4-\epsilon}\rfloor\), and choose \(o(\log X)\) intervals of length \(D\) for each block, with arbitrary centers. The uniform upper-bound sieve for primes in an interval of length \(D\) gives \(B=o(D)\). Thus all but \(o(X)\) rows have no actual prime divisor of either sign in their block's intervals. If considering just primes \(p\ge\exp(X^\delta)\), \(0<\delta<1\), one may instead take \(L=D=\lfloor X^{(1+\delta)/4-\epsilon}\rfloor\) for positive \(\epsilon<(1+\delta)/4\). For such large primes a complementary elementary bound gives blocks of length \(cX^\delta/\log X\) with at most one contact per prime for small enough absolute \(c>0\): the two-contact product is too small. That pair bound can be stronger when \(\delta\) is large.

The resultant argument builds on the existing [single-menu incidence estimate](factorial-wild-digit-transfer.md). The extension here is to separate adaptive menus on each packet, including both signs and first-power divisibility.

## 1. Short triples produce nonzero resultants

For a prime \(p>X\), a hit means \(n!\equiv\pm1\bmod p\), so in particular \(n<p\). Three hits at \(n,n+h,n+h+k\) give simultaneous roots modulo \(p\) of
\[
 F(T)=\prod_{i=1}^{h}(T+i)-\sigma,\qquad
 G(T)=\prod_{i=1}^{k}(T+h+i)-\tau,\qquad \sigma,\tau\in\{1,-1\}.
\]
These two monic polynomials are coprime over \(\mathbb Q\) for all \(h,k\ge1\). The classical consecutive-product irreducibility criterion gives irreducibility except for \(P_4(T)+1=(T^2+5T+5)^2\), where \(P_h(T)=\prod_{i=1}^h(T+i)\); see the discussion of Schur-type products in [Irreducibility criteria of Schur-type and Pólya-type](https://doi.org/10.1007/s00605-010-0241-9). In the irreducible cases, differing degrees make the claim immediate, and for equal degrees at least two the next-to-leading coefficients differ by \(hk\). If \(h=k=1\), equality would require a difference of 1 between two signs, which is impossible. A degree-two exceptional factor cannot equal the other irreducible polynomial unless its degree is two. In the two possible cases the linear coefficients are \(5\) versus \(11\), or \(9\) versus \(3\). Two exceptional quadratics likewise have different linear coefficients after translation.

For \(h,k\le D\) the nonzero resultant \(R_{h,k,\sigma,\tau}\) has
\[
 \log|R_{h,k,\sigma,\tau}|\ll hk\log(2D).
\]
Indeed the roots of \(F\) have modulus at most \(h+1\), since outside this disk the product of its \(h\) linear factors has modulus greater than 1. On those roots each factor in \(G\) has absolute value \(O(D)\). Evaluate the monic resultant as a product of the \(G\)-values at the \(F\)-roots.

For a fixed \(p,h,k,\sigma,\tau\), suppose \(t\) distinct starts \(n\in(X,2X]\) are actual hits. These starts are distinct modulo \(p\), since the interval length is \(X<p\). In the Sylvester map \((U,V)\mapsto UF+VG\) over \(\mathbb Z_p\), replace the first \(t\) coefficient functionals on the output by evaluation at these starts, leaving the higher coefficient functionals unchanged. The change of basis is invertible: its determinant is the Vandermonde determinant of the starts, a \(p\)-adic unit. Every entry in the \(t\) evaluation rows of the new matrix is divisible by \(p\). Thus \(t\le v_p(R_{h,k,\sigma,\tau})\). If all three contacts are instead to square depth, the evaluation rows are divisible by \(p^2\), giving the stronger \(2t\le v_p(R_{h,k,\sigma,\tau})\).

Summing \(v_p(R)\log p\le\log|R|\) over primes \(p\ge P_0\), and then summing over \(h,k\le D\) and the signs, shows that the total number of such short actual triples, counted with their primes throughout \((X,2X]\), is
\[
 O(D^4\log(2D)/\log P_0).
\]

## 2. Transfer to arbitrary menus

For each packet and each candidate prime, list its hit rows in increasing order. Charge the first two hits and any later hit for which either of the previous two gaps exceeds \(D\) to a block budget \(O(1+L/D)\): there are at most \(L/D\) large gaps and a gap can be charged at most twice. Every remaining hit terminates a short triple, counted globally in §1 irrespective of the choices of bands. There are \(O(X/L)\) blocks and each has at most \(B\) candidates, giving (1).

This is distinct from a theorem controlling generic isolated prime divisors. An unrestricted single row could still have a square owner outside its assigned candidate set.

## Consecutive clean runs

Suppose \(1\le B=o(X^{1/4})\), and the block length is at least \(D=\lceil (XB)^{1/5}\rceil\). By (1), the number of rows hit by a candidate prime is \(O((XB)^{4/5})\), uniformly for the independently chosen menus, since \(\log(2D)/\log P_0=O(1)\). Mark the block boundaries too if the run is to use one single menu. This costs \(O(X/L)=O((XB)^{4/5})\) further rows. The longest clean run therefore contains \(\gg X^{1/5}B^{-4/5}\) consecutive rows. Also, for an integer \(r=o(X^{1/5}B^{-4/5})\), all but \(o(X)\) starting rows begin a clean \(r\)-run; each hit or marked boundary can obstruct at most \(r\) starts.

For example, one arbitrary prime interval of length \(X^\alpha\) per block, \(0<\alpha<1/4\), has \(B\ll X^\alpha/\log X\) by the uniform interval sieve. It gives a clean run of length \(\gg_\alpha X^{(1-4\alpha)/5}(\log X)^{4/5}\). The runs avoid the listed divisors in both signs; they do not control unlisted primes.
