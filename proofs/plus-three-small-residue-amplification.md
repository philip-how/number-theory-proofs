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


## An unconditional moment bound inside a prime-square period

Suppose \(k\ge2\) is fixed and \(Y^k\le p^2\). Let \(S\) be the contact exponents in any interval of length \(B\le\operatorname{ord}_{p^2}(2)\). Then
\[
             |S|\ll_{k,\epsilon} B^{1/k}(pY)^\epsilon
             \quad(\epsilon>0).
\]
The residues \(r_m=(-2^m\bmod p^2)\) for \(m\in S\) are distinct. If two ordered \(k\)-tuples from \(S\) have equal exponent sum, the products of the corresponding residues are congruent modulo \(p^2\), since the signs \((-1)^k\) cancel. Both products are positive and at most \(Y^k\), so they are equal as integers. For a fixed product \(u\) there are at most \(d_k(u)\) ordered factorizations, where \(d_k\) is the \(k\)-fold divisor function. The classical fixed-\(k\) bound \(d_k(u)\ll_{k,\eta}u^\eta\) proves that the number of equal-sum pairs is \(\ll |S|^k(pY)^{k\epsilon}\). Cauchy–Schwarz gives a lower bound \(|S|^{2k}/(kB)\) for the same number, proving the result.

For an ordinary \(p\), the prime-square period is \(p\,\operatorname{ord}_p(2)\ge p\log_2(p+1)\). If \(P\asymp X\), \(Y\le P\), and \(L\) is the amplifier length, the full exponent segment occupies only a bounded number of intervals of this length. Consequently the ordinary-prime contribution to \(D\) is \(\ll_{k,\epsilon}P^{1+1/k+\epsilon}\) when \(Y\le P^{2/k}\). Taking \(k=2\), \(Y=P\) gives \(P^{3/2+\epsilon}\); smaller arcs give any fixed exponent greater than 1.

For Wieferich primes the period is \(d=\operatorname{ord}_p(2)\). Dividing into segments of this length gives a per-prime upper bound \(\ll (1+L/d)\min(d,L)^{1/k}P^\epsilon\). Among primes in the band, the number of primes with \(d\le Z\) is \(\ll Z^2/\log P\), by the logarithmic size of \(\prod_{1\le j\le Z}(2^j-1)\). For \(P\asymp X\) and \(Y\) a fixed positive power of \(P\), split at \(d=\sqrt P\) and sum geometrically below this cutoff. Above it use the prime number theorem. This gives \(\ll_{k,\epsilon}P^{3/2+1/(2k)+\epsilon}\) for the Wieferich contribution, even without restricting to the primes that are also Wieferich to base 3. Neither estimate reaches the threshold needed for the near-linear square-owner exclusion.
