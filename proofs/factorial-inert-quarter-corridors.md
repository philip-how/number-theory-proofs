# Entire factorial corridors cleared by the inert quarter character

*AI-assisted proof note. This excludes even a single prime contact in a prescribed corridor near \(p/4\), without assuming another contact. It does not control all primes at any one factorial index.*

Fix \(c\ne0\). There are infinitely many primes \(p\equiv3\bmod8\) such that
\[
                      p\nmid n!+c
       \quad\text{for every}\quad
       \left|n-\frac{p-3}{4}\right|\le (1/20-o(1))\log p .
\]
More quantitatively, for every fixed \(0<\delta<1/20\), at least \(X^{1/5-4\delta+o(1)}\) primes \(p\le X\) clear the full corridor of radius \(H=\lfloor(1/20-\delta)\log X\rfloor\). For radius \(H=\lfloor A\log\log X\rfloor\) with any fixed \(A>0\), the construction produces \(X/(\log X)^{1+o(1)}\) primes in \([X,2X]\). Under the Dirichlet GRH input it produces an asymptotic count at every radius \(H=\lfloor A\log X\log\log X\rfloor\) with \(A<1/(8\log2)\).

## The quarter factorial

Write \(p=8a+3\), \(m=(p-3)/4=2a\), \(\chi=(\cdot/p)\), and
\(E=\sum_{j\le(p-1)/2}\chi(j)\), \(A_0=\sum_{j\le m}\chi(j)\). The even entries of the lower half contribute \(\chi(2)A_0\). The odd entries reflect under \(j\mapsto p-j\) onto the even entries of the upper half, so they contribute \(-\chi(2)(E-A_0)\). Consequently
\[
                  E=\chi(2)(2A_0-E),\qquad A_0=0
\]
because \(\chi(2)=-1\). Exactly \(m/2\) of the first \(m\) entries are nonsquares. Therefore
\[
                 \chi(m!)=(-1)^{m/2}
                   =\begin{cases}+1,&p\equiv3\bmod16;\\-1,&p\equiv11\bmod16.\end{cases}
\]
In particular, \(p\equiv3\bmod16\) excludes \(p\mid m!+1\), and \(p\equiv11\bmod16\) excludes \(p\mid m!-1\).

For any one fixed offset \(h\) and shift \(c\), the same character criterion excludes \(p\mid(m+h)!+c\) for exactly half the primes \(p\equiv3\bmod8\), in relative natural density. Indeed the correction from \(m!\) is a fixed list of signed odd integers \(4j-3\) divided by powers of 4, or its inverse for a backward window. For fixed residues modulo the odd prime factors of those integers and of \(c\), the two lifts \(3,11\bmod16\) have the same correction and the same value of \(\chi(-c)\), but opposite signs for \(\chi(m!)\). Dirichlet equidistribution supplies the exact proportion. This assertion is about the sufficient character obstruction, not the exact fraction of primes that divide the shifted factorial.

## A full corridor and its mirrored rows

Let \(Q_H\) be the product of the odd primes at most \(4H+3\), together with the odd prime divisors of \(c\), counted once. Require \(p\) to be a nonzero quadratic residue modulo each odd prime dividing \(Q_H\). Quadratic reciprocity gives \(\chi(\ell)=(-1/\ell)\) for these primes \(\ell\), since \(p\equiv3\bmod4\). Thus for every signed odd integer \(u\) supported on this set, \(\chi(u)=\chi_4(u)\), where \(\chi_4\) is the nontrivial character modulo 4. For \(-H+1\le j\le H\),
\[
                       4(m+j)\equiv4j-3\bmod p .
\]
The signed odd integer \(4j-3\) is 1 modulo 4 and has magnitude at most \(4H+3\). Every such multiplier therefore has \(\chi=+1\), including the multipliers for backward steps. It follows that \(\chi((m+h)!)=(-1)^{m/2}\) for all \(|h|\le H\), whenever these are physical indices. If \(c=2^v c_0\) with \(c_0\) signed odd, then \(\chi(-c)=(-1)^v\chi_4(-c_0)\) in this prime set. Choose the one residue \(3\) or \(11\bmod16\) with \((-1)^{m/2}\) opposite to this target sign. Then every index in the corridor avoids the designated prime. This also treats any finite collection of shifts with the same target sign by including their odd factors.

Wilson reflection supplies an additional alternating corridor. The identity
\[
             (p-1-n)!\equiv\frac{(-1)^{n+1}}{n!}\pmod p
\]
gives \(\chi((p-1-m-h)!)=(-1)^{h+1}\chi(m!)\). Thus at the reflected index the same shift \(c\) is excluded for odd \(h\), and the shift \(-c\) for even \(h\). This excludes genuine single owners at those reflected rows as well.

## Counting the primes

The favorable classes number \(\varphi(Q_H)/2^{\omega(Q_H)}\) modulo \(16Q_H\): one fixed residue modulo 16 and half the units at each odd prime. A single class may be chosen with \(p\equiv1\bmod Q_H\). It has least prime \(p>Q_H\) and, by [Xylouris's Linnik bound with exponent 5](https://www.mathnet.ru/eng/cheb681), \(p\ll(16Q_H)^5\). As \(\log Q_H=(4+o(1))H\), this proves the infinite subsequence with the natural-logarithm radius. For \(H=\lfloor(1/20-\delta)\log X\rfloor\), Linnik separately gives a distinct prime \(\le X\) in every favorable class, for large \(X\). The class count is \(X^{1/5-4\delta+o(1)}\), and deleting \(O(H)\) small primes makes all windows physical.

For \(H=\lfloor A\log\log X\rfloor\), \(16Q_H\) is bounded by a fixed power of \(\log X\). The Siegel–Walfisz theorem in each favorable class, with arbitrarily many log powers in the error, gives asymptotically
\[
                       \frac{X}{8\cdot2^{\omega(Q_H)}\log X}
\]
eligible primes in the dyad. Here \(2^{\omega(Q_H)}=(\log X)^{o(1)}\).

For the longer window use the [checked Dedekind ERH input](https://math.mit.edu/~drew/erh/) in its Dirichlet specialization. Expand each odd-prime quadratic condition and the fixed modulo-16 condition by character orthogonality. The sum of absolute coefficients is one, and distinct odd conductors ensure that only the all-principal term is principal. Thus the standard GRH explicit formula for weighted prime counts gives the main term \(X/(8\cdot2^{\omega(Q_H)})\) and error \(O(\sqrt X\log^2(16XQ_H))\). Ramified primes and prime powers are absorbed into that error. When \(H=\lfloor A\log X\log\log X\rfloor\), \(\omega(Q_H)=(4A+o(1))\log X\). For \(A<1/(8\log2)\) the main term dominates, and dividing by \(\log X\) gives the same asymptotic prime count at this longer radius. The resulting logarithmic-logarithmic windows are one-prime exclusions, not claims about distribution of factorial residues modulo \(p^2\).
