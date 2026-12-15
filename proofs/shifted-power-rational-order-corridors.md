# Rational corridors for orders and prime divisors of shifted powers

*December 2026. AI-assisted proof note; no priority claim.*

Fix integers \(a\ge2\), \(|c|\ge2\) with \(a,|c|\) multiplicatively independent, and fixed \(0<A<B\). Write \(X<n\le2X\). We consider either of two kinds of hits, with \(AX\le T\le BX\):

- \(p\mid a^n+c\) and \(T=p-1\);
- \(p^e\mid a^n+c\) for some \(e\ge1\), and \(T=\operatorname{ord}_{p^e}(a)\).

We omit primes dividing \(ac\). In the second case the prime can be arbitrarily large; only its order is restricted. Count pairs \((n,p)\) among these hits for which there are positive integers \(j,k\) and an integer \(h\) with
\[
 j\le J,\qquad |h|\le H,\qquad jT=kn+h.
\]
For \(1\le J\le X\), \(1\le H\le AX/2\), the count in either case is
\[
 \ll_{a,c,A,B}
 \frac{J^3+JH(J+H)\log(2\min(J,H))}{\log X}. \tag{1}
\]
In particular, taking \(J,H=o(X^{1/3})\) excludes *all* these corridors for a density-one set of integer rows. Taking \(J,H=o((X/\log X)^{1/3})\) does the same relative to the prime rows. For primes \(n\), once the fraction \(k/j\) is in lowest terms, the \(h=0\) term \(J^3\) can additionally be replaced by \(J^2\). Thus for bounded \(H\) the prime-row result allows \(J=o(\sqrt X)\). This is a count on the union of the corridors, not a separate estimate that must be multiplied by the number of rational slopes.

## Proof

The allowed slopes are in a fixed compact subinterval of \((0,\infty)\), since \(jT=kn+h\), \(n\asymp X\) and \(|h|\le AX/2\). In particular \(k\ll J\) and \(j\ll k\). For fixed \(k,h\), an actual hit gives
\[
 M_{k,h}=
 \begin{cases}
 a^h(-c)^k-1,&h\ge0,\\
 (-c)^k-a^{-h},&h<0
 \end{cases}
\]
divisible by \(p\) in the first case, and by \(p^e\) in the second case, since \(a^{jT}=1\) in the appropriate unit group. This is the usual [integer-slope marker](factorial-exponent-prime-support.md), now used for the actual order or for a growing family of rational slopes. Multiplicative independence makes \(M_{k,h}\ne0\), and \(\log|M_{k,h}|\ll_{a,c} k+|h|\).

In the prime-size case \(p\asymp X\), so there are \(O((k+|h|)/\log X)\) possible primes for \(k,h\). In the order case \(p^e\ge T\ge AX\), and hence each underlying prime that can occur contributes at least \(\log(AX)\) to \(\log|M_{k,h}|\). There are again only \(O((k+|h|)/\log X)\) underlying primes. For each such prime there are only \(O_{A,B}(1)\) distinct orders in the specified window: for odd \(p\) the orders as \(e\) grows are constant up to a threshold and then grow by successive factors \(p\), by lifting the order. The same conclusion holds at 2 by starting the lifting sequence at modulus 4. Counting each distinct order rather than every lift suffices, since (1) counts \((n,p)\).

For fixed \(p,T,k,h\), we now use the congruence \(jT\equiv h\bmod k\). There are at most \(O(\gcd(k,T))\) solutions in \(1\le j\ll k\), or none if that gcd does not divide \(h\). Thus there are \(O(\gcd(k,h))\) choices when \(h\ne0\) and each fixes \(n\). If \(h=0\) we may take the bound \(O(k)\), which summed against the marker's cost \(O(k/\log X)\) gives \(O(J^3/\log X)\). For prime \(n\) and reduced \(k/j\), \(h=0\) forces \(j\mid n\), hence \(j=1\) when \(j\le J\le X<n\); this yields the \(J^2\) improvement.

Finally, for nonzero \(h\) use \(\gcd(k,h)=\sum_{d\mid k,\,d\mid h}\varphi(d)\) and
\(\sum_{d\le W}\varphi(d)/d^2\ll\log(2W)\). With \(K\ll J\),
\[
 \sum_{k\le K}\sum_{1\le |h|\le H}
 (k+|h|)\gcd(k,h)
 \ll K H(K+H)\log(2\min(K,H)).
\]
This gives (1). A corridor with \(h=0\) can always be reduced by dividing \(j,k\) by their gcd, without changing its applicability. The estimates do not control primes or orders outside these corridors, and they do not supply whole-squarefree values.
