# Full forward prime-divisor exclusions at the inert tenth anchors

*AI-assisted proof note. Unconditional. These windows exclude the selected prime, even at first power. They do not exclude all candidate primes at any particular factorial row.*

Fix a nonzero integer shift \(c\). There is an unbounded sequence of primes \(p\equiv3\) or \(27\bmod40\) such that
\[
                         p\nmid \big(\lfloor p/10\rfloor+h\big)!+c
                    \quad(0\le h\le \kappa\log p)
\]
for a constant \(\kappa>0\), in fact for every fixed \(\kappa<63/(250L)\) with an admissible Linnik exponent \(L\). At primes in the class \(27\bmod40\), one may instead screen both forward anchors \(\lfloor p/10\rfloor,\lfloor3p/10\rfloor\), excluding the two *opposite* signs of a fixed shift magnitude, with any \(\kappa<21/(130L)\). The earlier [inert-tenth argument](factorial-inert-quarter-corridors.md#other-exact-anchors-sixth-twelfth-and-tenth) gives alternating forbidden offsets. The different character prescription here fills a whole one-sided corridor.

## Fixed anchor signs and positive steps

Let \(\chi=(\,\cdot\,/p)\), \(m_j=\lfloor jp/10\rfloor\), and \(r_j=jp\bmod10\), for \(j=1,3\). In both classes we have \(\chi(-1)=\chi(2)=\chi(5)=-1\) and \(\chi(10)=+1\). The cited anchor calculation gives
\[
 \begin{array}{c|cc}
 p\bmod40&\chi(m_1!)&\chi(m_3!)\\\hline
 3&+1&+1\\
 27&-1&+1
 \end{array}
\]
by the vanishing quadratic excesses at \(p/10\) and \(3p/10\).

Fix a length \(H\). Prescribe \(\chi(q)=+1\) for each odd prime \(q\ne5\) dividing \(c\) or one of the positive numerators \(10i-r_j\), \(1\le i\le H\), at the chosen anchors. By quadratic reciprocity these are compatible reduced residue conditions on \(p\bmod q\); each allows half the nonzero residues. Then
\[
                  \chi(m_j+i)=\chi(10i-r_j)/\chi(10)=+1,
\]
since the numerator is odd and prime to 5. Thus the factorial sign does not change anywhere along the forward window. Also \(\chi(-c)\) has the same value in both classes modulo 40: its only prescribed signs different from \(+1\) come from \(-1,2,5\). Select the class in which the \(m_1\) anchor sign is opposite the target. In the class \(27\bmod40\) the two anchor signs are already opposite, so the same prime excludes \(+c\) in one of the two windows and \(-c\) in the other.

## The modulus calculation

Let \(R_H\) be the product of the odd primes \(q\ne5\) used in the prescription. For a single anchor let \(s=-r_j\bmod10\). For \(q\) in a reduced class modulo 10, it occurs in the positive numerator list precisely when \(q k_s(q)\le 10H-r_j\), where \(k_s(q)\in\{1,3,7,9\}\) is the smallest positive integer in the class \(s/q\bmod10\). The prime number theorem in these four fixed progressions gives
\[
                    \log R_H=(\mathcal C+o(1))H,\qquad
      \mathcal C=\frac{10}{4}\left(1+\frac13+\frac17+\frac19\right)=\frac{250}{63}.
\]
For the two anchors in the class 27, \(s=3,9\). The least multipliers across the two lists, indexed by \(q\equiv1,3,7,9\bmod10\), are \(3,1,7,1\). Thus \(\mathcal C=130/21\) in that case. The fixed primes of \(c\) do not change either leading constant.

Take one favorable reduced class modulo \(40R_H\). If necessary append one extra prime modulus between \(200H\) and \(400H\), prescribing a nonzero residue above \(100H\), to ensure \(p>100H\); this has \(O(\log H)\) cost in the log modulus. [Linnik's theorem](https://arxiv.org/abs/0906.2749) then supplies \(p\) with \(\log p\le(L\mathcal C+o(1))H\). All factorial indices are physical, and the primes are unbounded. This gives the logarithmic-width constants in the statement.

The same construction gives many primes if \(H=\lfloor\gamma\log\log X\rfloor\) for fixed \(\gamma>0\): Siegel–Walfisz at the polylogarithmic modulus \(40R_H\) counts
\[
                   (1+o(1))\frac{X}{16\,2^{\omega(R_H)}\log X}
\]
primes in \([X,2X]\) across all favorable classes for the selected anchor signs. Here \(\omega(R_H)=O(H/\log H)\). For larger \(H=\lfloor(1/(L\mathcal C)-\epsilon)\log X\rfloor\), applying Linnik separately to each favorable class gives at least \(X^{1/L-\mathcal C\epsilon+o(1)}\) distinct primes up to \(X\), since the count of these classes is \(\exp((\mathcal C+o(1))H)\); discarding primes at most \(100H\) is negligible. These are a population statement for the same one-sided exclusion, not a claim of positive density at logarithmic width.

## Why this sign method is one-sided

To make the exact same Legendre exclusion at every offset on both sides, including the anchor, each consecutive step would have to have sign \(+1\). Since \(\chi(10)=1\) and \(\chi(-1)=-1\), positive numerators in the class \(s=-r_j\bmod10\) would all need sign \(+1\), while positive magnitudes of negative numerators, in class \(-s\), would all need sign \(-1\). For \(s=3,7\), the choices \(s\) and \(s^3\equiv-s\bmod10\) contradict multiplicativity. For \(s=1,9\), the opposite list contains the square \(9\) or \(1\), respectively. Thus full two-sided exclusion for this character test is impossible beyond an absolute bounded length; this does not forbid a two-sided result by another method.

## Complementary classes: backward and mixed-direction windows

The classes \(p\equiv7,23\bmod40\), with \(\chi(2)=+1\), have a different exact sign pattern. For every such prime the four signs at the inert anchors \(m_j=\lfloor jp/10\rfloor\), in order \(j=1,3,7,9\), are
\[
 \begin{array}{c|rrrr}
 p\bmod40&\chi(m_1!)&\chi(m_3!)&\chi(m_7!)&\chi(m_9!)\\\hline
 7&+1&+1&-1&-1\\
 23&+1&-1&+1&-1
 \end{array}                                                        \tag{1}
\]
Thus for **any** unit target, including a target varying with \(p\), exactly two of these four anchors are excluded by quadratic sign alone. The two lower signs at class \(23\) are opposite. For a fixed integer \(c\ne0\), the following full one-sided windows are also possible at infinitely many such primes:
* A backward window at \(m_3\) excluding the chosen shift \(c\), for every fixed \(\kappa<63/(250L)\) and one of the two classes.
* At \(p\equiv23\bmod40\), simultaneous backward windows at \(m_1,m_3\) excluding opposite signs of a fixed shift magnitude, for \(\kappa<21/(130L)\).
* With a different prescription, forward windows at \(m_1,m_9\) and backward windows at \(m_3,m_7\), all simultaneously, for \(\kappa<1/(10L)\) in either class. Two of these windows exclude \(+c\), and two exclude \(-c\). The forward pair alone excludes opposite signs for \(\kappa<3/(20L)\); an appropriate mixed pair can exclude either the same or opposite signs of \(c\) at width \(\kappa<21/(130L)\).
Here a forward or backward window of width \(\kappa\log p\) means respectively offsets \(0\le h\le\kappa\log p\) or \(-\kappa\log p\le h\le0\). These are exclusions of the specified prime at first power, not exclusion of all prime squares at a row.

### Exact anchor signs from quadratic excesses

Let \(x_j=\sum_{jp/10<a<(j+1)p/10}\chi(a)\) for \(0\le j<10\). Since \(\chi(-1)=-1\), we have \(x_{9-j}=-x_j\). If \(d\mid10\), \(k=10/d\), dilation by \(d\) modulo \(p\) maps the \(d\) cells of indices \(a+jk\) into the interval from \(ap/k\) to \((a+1)p/k\). Accordingly
\[
 \sum_{j=0}^{d-1}x_{a+jk}=\chi(d)\sum_{j=0}^{d-1}x_{ad+j}
       \qquad(0\le a<k).
\]
Here \(\chi(2)=1\), \(\chi(5)=-1\). Taking \(d=2,a=0,1\) gives \(x_1=-x_4\) and \(x_1=x_2+2x_3\); taking \(d=5,a=0\) gives \(x_0+x_2+x_4=0\). Thus \(x_0=2x_3\) and \(x_0+x_1+x_2=2x_2+4x_3\).

Write \(N_j\) for the number of integers in cell \(j\). Each \(x_j\equiv N_j\bmod2\). The number of quadratic nonresidues up to \(m_a\) is \((m_a-\sum_{j<a}x_j)/2\); this determines the sign of \(m_a!\). At \(p=40k+7\), \(m_1=4k,N_3=4k,m_3=12k+2,N_2=4k+1\). At \(p=40k+23\), \(m_1=4k+2,N_3=4k+3,m_3=12k+6,N_2=4k+2\). Substituting proves the two lower signs of (1). The two lower indices are even. By Wilson and reflection,
\(\chi(n!)\chi((p-1-n)!)=\chi((-1)^{n+1})\), so the upper reflected signs are opposite, proving the full table. In an exact check of all primes \(p\le100000\) in these classes (604 in class 7 and 594 in class 23), no sign mismatch was found.

### Backward steps and a second prescription

Put \(r_j=jp\bmod10\). The removed factors in a backward window of length \(H\) satisfy
\[
 m_j-i\equiv -(10i+r_j)/10\bmod p\quad(0\le i<H).
\]
For these primes \(\chi(-1)=\chi(10)=-1\). Prescribe \(\chi(q)=+1\) for every odd prime \(q\ne5\) dividing the positive magnitudes used by the desired anchors, and for such primes dividing \(c\). Then every backward factor has sign \(+1\), making the factorial sign constant throughout the window. Under these prescriptions \(\chi(-c)=-\operatorname{sgn}(c)(-1)^{v_5(|c|)}\) in either class, so choose the class in which the \(m_3\) sign rejects the desired target. At class 23 the lower two signs are already opposite.

Alternatively prescribe \(\chi(q)=(q/5)\) for these odd primes \(q\ne5\), now using the magnitudes of the desired forward and backward factors. This is again a compatible quadratic-reciprocity prescription on reduced residue classes modulo \(q\). At the anchors with \(r_j\in\{3,7\}\), the positive forward numerators \(10i-r_j\), \(1\le i\le H\), have \(\chi\) equal to \(-1\) since they are nonsquares modulo 5. Dividing by \(\chi(10)=-1\) gives sign \(+1\) for the step. At the anchors with \(r_j\in\{1,9\}\), the positive backward magnitudes have \(\chi=+1\), giving sign \(+1\) for the removed factor as before. In class 7 the residues \(r_j\), in anchor order \(1,3,7,9\), are \(7,1,9,3\); in class 23 they are \(3,9,1,7\). Thus the four directed windows in the mixed prescription are exactly as stated, and each retains its sign in (1). The target and its opposite have opposite quadratic characters, so the claimed simultaneous exclusions follow. Prescribing the factors of \(c\) in the same way fixes the target sign within the chosen class.

### Costs of the different prescriptions

For a single numerator residue class the least-multiplier calculation of Section 2 gives the constant \(250/63\), valid for the backward list as well. For two lower backward windows in class 23 the relevant residues are \(3,9\bmod10\), with constant \(130/21\). For the two forward windows at \(1,9\) tenths, the numerator classes are \(3,7\), with least multipliers \(3,1,1,3\) as \(q\) runs through \(1,3,7,9\bmod10\). Hence the cost is \(20/3\). For all four in the mixed prescription the numerator classes run over all four reduced classes, giving constant \(10\). In fact any pair of classes containing one of \(1,9\) and one of \(3,7\) has multiplier multiset \(\{1,1,3,7\}\), with cost \(130/21\). The signs in (1) show that either mixed opposite-sign pair (for instance anchors \(1,7\) in class 7, or \(1,3\) in class 23) and also an appropriate same-sign pair are possible with this smaller cost. For the latter, the choices in class 7 are \(1,3\) or \(7,9\), and in class 23 they are \(1,7\) or \(3,9\), selecting according to the desired rejected target.

As in the forward proof, impose the reduced CRT residue conditions and an auxiliary prime between \(200H\) and \(400H\) forcing \(p>100H\). This guarantees physical indices even for the upper forward and lower backward anchors. If the cost is \(\mathcal C\), the fixed-progression prime number theorem gives log modulus \((\mathcal C+o(1))H\); the cost of the fixed shift primes and auxiliary prime is \(o(H)\). [Linnik's theorem](https://arxiv.org/abs/0906.2749) gives \(\log p\le(L\mathcal C+o(1))H\), implying every stated width on an unbounded sequence. The same favorable-class counting argument as in the earlier forward proof also applies to these prescriptions, since each new nonzero sign condition allows half the reduced residues modulo its odd prime. In particular at length \(\lfloor\gamma\log\log X\rfloor\) for fixed \(\gamma>0\) and a selected favorable class modulo 40, the count of primes across all favorable CRT classes in \([X,2X]\) is \((1+o(1))X/(16\,2^{\omega(R_H)}\log X)\).

These sign constraints are genuinely different from the \(\chi(2)=-1\) forward classes above. They are exact selected-prime exclusions, not a count of all owners of a given factorial row.
