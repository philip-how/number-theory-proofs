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


## Other exact anchors: sixth, twelfth, and tenth

The same reflection argument gives additional single-owner exclusions, including a full corridor near \(p/12\) for every fixed shift. Write \(S(x)=\sum_{1\le n<px}\chi(n)\) for rational \(x\in[0,1]\) whose interior endpoint is not integral. Multiplication by \(b\) and subdivision according to the fractional part of \(bn/p\) give the exact identities
\[
 \sum_{j=0}^{b-1}\left(S((j+x)/b)-S(j/b)\right)=\chi(b)S(x),
 \qquad S(1-x)=-\chi(-1)S(x).
\]
For the first identity, reduce \(bn\bmod p\) on each subinterval and use \(\chi(bn)=\chi(b)\chi(n)\). All applications below use \(p\nmid b\). The value of the factorial character at an anchor \(m=\lfloor px\rfloor\) is \((-1)^{(m-S(x))/2}\).

**Sixth anchor.** Split the interval below \(p/3\) into evens and reflected odds, giving
\[
 S(1/6)=(\chi(2)+\chi(-1))S(1/3)-\chi(-1)S(1/2).
\]
For \(p\equiv1\bmod4\), \(S(1/2)=0\). If \(\chi(2)=-1\) then \(S(1/6)=0\); otherwise it is \(2S(1/3)\) and one only needs the parity \(S(1/3)\equiv\lfloor p/3\rfloor\bmod2\). Thus
\[
 \chi(\lfloor p/6\rfloor!)=
     \begin{cases}-1,&p\equiv13\bmod24;\\+1,&p\equiv1,5,17\bmod24.\end{cases}
\]
In particular both shifts \(\pm1\) are individually excluded at this anchor for \(p\equiv13\bmod24\), since \(\chi(-1)=1\).

**Twelfth anchors and a full corridor.** Suppose \(p=24a+5\), so \(\chi(-1)=1\) and \(\chi(2)=\chi(3)=-1\). For the grid \(S_j=S(j/12)\), the \(b=2,\ x=1/6\) relation and \(S(1/6)=S(1/2)=0\) give \(S_1-S_5=0\); the \(b=3,\ x=1/4\) relation and reflection give \(S_1+S_5=0\). Thus both vanish. The anchor characters at \(m_1=(p-5)/12\) and \(m_5=(5p-1)/12\) are respectively \((-1)^a\) and \(-(-1)^a\).

Prescribe \(\chi(\ell)=\chi_{12}(\ell)=(12/\ell)\) for every prime \(5\le\ell\le12H+5\) and every prime factor of \(c\) other than \(2,3\). This even character is \(-1\) on \(7\bmod12\) and \(+1\) on \(11\bmod12\). Since \(\chi(12)=-1\), the step \(m_1+j\equiv(12j-5)/12\) has character \(+1\), while \(m_5+j\equiv(12j-1)/12\) has character \(-1\). All signed numerators in the window have their prime support in the prescribed set. Choose \(p=5\) or \(29\bmod48\) so that the character of \(m_1!\) is opposite the designated target \(\chi(-c)\), which is already fixed by the odd prescriptions and \(\chi(2),\chi(3)\). Then \(p\nmid n!+c\) on the entire radius-\(H\) band around \(m_1\). Because \(\chi(-1)=1\), the shifts \(c\) and \(-c\) have the same target character. Both are excluded throughout the band at \(m_1\), and both at odd offsets from \(m_5\).

Exactly the previous counting argument, with \(48\) replacing \(16\) and the cutoff \(12H+5\), gives a radius \((1/60-o(1))\log p\) for infinitely many primes (every eligible prime avoids all odd primes from 5 to \(12H+5\), hence tends to infinity with \(H\)). There are \(X^{1/5-12\delta+o(1)}\) primes up to \(X\) guaranteed at radius \((1/60-\delta)\log X\). The Siegel–Walfisz count at \(H=A\log\log X\) is \(X/(\log X)^{1+o(1)}\). The conditional character argument gives the asymptotic at \(H=A\log X\log\log X\) for \(A<1/(24\log2)\), now with principal denominator \(16\cdot 2^{\omega(Q)}\) where \(Q\) is the product of the prescribed primes at least 5.

**Tenth anchors and alternating exclusions.** Suppose \(p\equiv3\bmod8\) and \(\chi(5)=-1\), so \(p\equiv3,27\bmod40\). Use a grid of twentieths, with \(S_j=S(j/20)\) and \(E=S_{10}\). The \(b=2\) relation at \(x=1/5\) gives \(S_2+S_4+S_8=E\), and at \(x=3/5\) it gives \(S_6+S_4+S_8=E\). The \(b=5\) relation at \(x=1/2\) gives \(S_2+S_6-S_4-S_8=-E\). Hence \(S_2=S_6=0\). The character at \(m_1=\lfloor p/10\rfloor\) is \(+1,-1\) respectively in the two classes modulo 40, and that at \(m_3=\lfloor3p/10\rfloor\) is always \(+1\).

Prescribe \(\chi(\ell)=\chi_4(\ell)\) for all odd primes at most \(10H+9\) other than 5 and all odd prime divisors of \(c\) other than 5. Since \(\chi(10)=+1\), the step \(m_1+j\equiv(10j-r)/10\) for \(r=p\bmod10\in\{3,7\}\) has character \((-1)^j\). Thus \(\chi((m_1+h)!)=\chi(m_1!)(-1)^{h(h+1)/2}\) for positive and negative \(h\). For every fixed shift precisely two classes of \(h\bmod4\) are excluded by the character test in each chosen prime class; switching \(3\) and \(27\bmod40\) interchanges the excluded pairs. These are alternating single-prime exclusions on a different physical scale, not squarefreeness of the factorial rows.


These anchor signs also exclude certain long-distance **pairs** without requiring any small-prime prescriptions. For \(p\equiv5\bmod24\), the two twelfth anchors have opposite character, so \(p\) cannot divide shifted factorials at both for any common nonzero target. For \(p\equiv27\bmod40\), the two tenth anchors likewise have opposite character. For the half and sixth anchors, put \(m=\lfloor p/6\rfloor\) and \(H_0=(p-1)/2\). If \(\chi(-1)=-1\), the sixth relation gives
\[
 \frac{\chi(m!)}{\chi(H_0!)}
    =(-1)^{(m-H_0)/2+\mathbf 1_{\chi(2)=-1}\lfloor p/3\rfloor}.
\]
This is \(-1\) for \(p\equiv7,11,19\bmod24\), and \(+1\) for \(p\equiv23\bmod24\). If \(p\equiv5\bmod24\), Wilson gives \((H_0!)^2=-1\bmod p\), so \(\chi(H_0!)=-1\) while \(\chi(m!)=+1\). Thus in the four classes \(5,7,11,19\bmod24\), a prime cannot divide the two half- and sixth-anchor factorial shifts with the same target. This conclusion holds already modulo \(p\), regardless of the higher \(p\)-adic digits.

Direct modular checks through \(p=50{,}000\) verified the sixth, twelfth-pair, and tenth-pair signs in 2,549, 647, and 644 eligible primes respectively.


## An odd-denominator identity and seventh/fourteenth pairs

For any \(p\equiv3\bmod8\) and odd \(b=2k+1\) coprime to \(p\), write
\[
 B=\sum_{j=1}^{k}S(j/b),\qquad
 U=\sum_{\substack{1\le a<b\\a\ {\rm odd}}}S(a/(2b)),\qquad E=S(1/2).
\]
The doubling relation is \(S(t)+S(1/2-t)+S(2t)=E\) for \(0<t<1/2\). As the odd \(a<b\) run through this sum, the second terms run through \(B\), and the third terms also sum to \(B\) by reflection \(S(x)=S(1-x)\) and the fact that each pair \(a,b-a\) has one odd member. Hence \(U+2B=kE\). The \(b\)-dilation relation at \(1/2\) instead gives \(2(U-B)+E=\chi(b)E\). Eliminating \(U\) yields the exact average
\[
                            B=\frac{b-\chi(b)}6\,E .
\]

At \(b=7\) and \(\chi(7)=1\) this is \(B=E\); the individual doubling relations then give
\[
 S(1/14)=S(2/7),\qquad S(3/14)=S(1/7),\qquad S(5/14)=S(3/7).
\]
For equal character sums, the two factorial characters differ by \((-1)\) to half the difference of the two floor lengths. Quadratic reciprocity gives the allowed prime classes \(p\equiv3,19,27\bmod56\). For classes \(19,27\), the floor differences for the second and third pairs are \(2\bmod4\), so the factorial characters are opposite. The first pair also has opposite characters in class \(27\bmod56\). This excludes every one of these pairs as shared \(p\)-owners of a common target without imposing auxiliary small-prime conditions. The identity gives paired restrictions, not additional claims of a determined individual factorial character at these anchors.
