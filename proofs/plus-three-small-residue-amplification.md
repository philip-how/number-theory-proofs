# An exact small-residue amplification for squares dividing \(2^n+3\)

*AI-assisted proof note. This reduces a fixed-target counting problem to a small-residue count. It does not supply the required small-residue estimate.*

For \(P\ge3\), \(X\ge1\), and \(3\le Y<P^2\), let \(A(P,X)\) count pairs of an odd prime \(P\le p\le2P\) and an integer \(1\le n\le X\) with \(p^2\mid 2^n+3\). Let \(D(P,L,Y)\) count pairs \((p,m)\) in the same prime band with \(1\le m\le L\) and
\[
               0<(-2^m\bmod p^2)\le Y,
\]
using the least nonnegative representative. Set
\[
 L=\left\lfloor (X/\log3+1/\log2)\log Y\right\rfloor,\qquad
 T(Y)=\#\{(k,j): k\ge1\text{ odd},\ j\ge0,\ 3^k2^j\le Y\}.
\]
Then
\[
  T(Y)A(P,X)\le D(P,L,Y),\qquad
  T(Y)=\frac{(\log Y)^2}{4\log2\log3}+O(\log Y).
\]

Indeed, every owner \((p,n)\) gives one contact \(m=kn+j\) for each allowed \((k,j)\), since \(2^{kn+j}\equiv-3^k2^j\bmod p^2\). If two triples for the same \(p\) give the same \(m\), the two positive magnitudes in \([1,Y]\) coincide modulo \(p^2\), hence over the integers. Unique factorization gives the same \(k,j\), then the same \(n\). The injection counts actual exponents, not merely their residue classes modulo the period. It applies to ordinary and Wieferich primes at once. For the count, write \(k=2a+1\); the lattice region is a triangle of intercepts \(\log(Y/3)/(2\log3)\) and \(\log(Y/3)/\log2\), with \(O(\log Y)\) boundary error.

## A depth-preserving version

For \(p\nmid k\) the odd lift identity gives
\[
 v_p(2^{kn+j}+3^k2^j)=v_p(2^n+3).
\]
More explicitly, with \(C=(2^n+3)/p^2\),
\[
 2^{kn+j}\equiv-3^k2^j+k(-3)^{k-1}2^j p^2C\pmod{p^4}.
\]
Thus the labeled third digits, divided by their displayed nonzero factors modulo \(p\), agree across the packet. In particular, counting only contacts compatible with that label is a stronger sufficient input than the unlabeled estimate.

## A shell version

For \(Y\ge6\), take the unique \(j\ge0\) for each positive odd \(k\) with \(3^k\le Y\) that puts \(3^k2^j\) in \((Y/2,Y]\). The same map gives \(\asymp\log Y\) contacts in this thinner shell, with the same exponent bound. Any two shell contacts of a given \(p\) are separated by at least \(\lceil\log_2(p^2/Y)\rceil\): for a positive gap \(h\) smaller than this, the magnitudes multiply by \(2^h\) without wrap and the second exceeds \(Y\). This removes the automatic consecutive contacts that can occur in the full interval.

## Required estimate and a finite check

When \(P\asymp X\), choosing \(Y=P\) shows that \(D(P,L,P)=o(X\log X)\) would imply \(A(P,X)=o(X/\log X)\). That would clear this near-linear square-owner band on a relative density-one set of prime exponents, not all other bands. With \(Y=P^{1-\epsilon}\), a shell count \(o(X)\) would suffice by the thinner packet. A uniform-residue model suggests the desired sizes, but it is not a proof: these are fixed-base, short orbit segments in a very small arc across different prime-square moduli.

For example, for \(P=800,X=1000,Y=800\) there are 112 primes in the band, 16 amplifier pairs, and one square-owner pair, \((p,n)=(937,395)\). At \(L=6094\) the full count is 524. Direct modular computation confirms the 16 distinct images in that run. This finite check illustrates the exact map and supplies no asymptotic estimate.
