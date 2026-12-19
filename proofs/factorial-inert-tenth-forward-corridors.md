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
