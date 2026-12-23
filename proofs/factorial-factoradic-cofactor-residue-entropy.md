# Exact local power-residue and entropy screens for the true factoradic cofactor

*AI-assisted partial result, 23 December 2026. These are deterministic target-sensitive restrictions on the actual quotient digits at every exterior prime-power owner, including unrestricted prime height. They do not assume distribution of factorial residues, and do not establish nonvanishing of arbitrary candidate factorial residues or fixed-shift squarefree infinitude.*

Fix a nonzero integer \(c\). For a prime \(p>n\) and integer \(h\ge2\), put \(P=p^h\), \(Q_n=\lfloor n!/P\rfloor\). Use the actual mixed-radix quotient digits from exact division, as in [the polynomial-run theorem](factorial-actual-cofactor-mixed-radix-complexity.md):
\[
 Q_n=\sum_{j=1}^n d_j\, n!/j!,\qquad 0\le d_j<j.
\]
These are ordinary integer mixed-radix coordinates with radices \(1,2,\ldots,n\); the representation of each integer from zero through \(n!-1\) is unique (the first coordinate of radix 1 is always zero). Let \(\eta=\mathbf1_{c>0}\). If the **actual** contact \(P\mid n!+c\) occurs, the true cofactor is \(Q_n+\eta\) for all sufficiently large \(n\), since \(P>|c|\). This fixed shift is essential in what follows.

## 1. Exact modular compatibility of any suffix

Fix \(1\le L\le n\), put
\[
 D_L=(n-L+1)(n-L+2)\cdots n,\qquad
 S_L=\sum_{j=n-L+1}^n d_j\,n!/j!.
\]
Earlier digit weights are divisible by \(D_L\), so \(S_L\equiv Q_n\bmod D_L\). The suffix choices correspond bijectively to the integers \(S_L\in[0,D_L-1]\): this is precisely the mixed-radix expansion with the final \(L\) radices in the indicated order.

At a genuine owner,
\[
                  P(S_L+\eta)\equiv c\pmod {D_L}. \tag{1}
\]
Since \(p>n\), its base is a unit modulo \(D_L\). Thus the suffix has the following necessary power-residue screen, independent of which exterior prime was proposed:
\[
 S_L+\eta\ \in\
 c\,\big((\mathbb Z/D_L\mathbb Z)^\times\big)^h
 \pmod {D_L}. \tag{2}
\]
This is a direct exclusion test on a candidate's actual quotient digits: failure of (2) precludes \(p^h\mid n!+c\). It is not a claim that passing (2) forces divisibility.

Let \(g=\gcd(D_L,|c|)\), \(D'=D_L/g\). The reduction of units modulo \(D_L\) to units modulo \(D'\) is surjective (choose a lift avoiding zero at the primes removed in \(D'\), using CRT). Multiplication by \(c\) identifies residues modulo \(D'\) injectively with their images modulo \(D_L\), because \(\gcd(c/g,D')=1\). Consequently the fraction of all \(D_L\) possible suffix strings satisfying (2) is **exactly**
\[
              \frac{|((\mathbb Z/D'\mathbb Z)^\times)^h|}{D_L}. \tag{3}
\]
This count describes the full compatibility set, not the number of genuine owner suffixes, which may be far smaller.

For squares (\(h=2\)), as \(L\to\infty\), every fixed prime in \(c\) has sufficiently large valuation in the tail product, uniformly in \(n\ge L\). Indeed there are at least \(\lfloor L/q^a\rfloor\) multiples of \(q^a\) in any interval of \(L\) consecutive integers. Thus \(g=|c|\), \(D_L\) and \(D'\) have the same radical, and \(v_2(D')\ge3\) eventually. The kernel of squaring on the odd-prime-power unit groups has order two and on the 2-power factor has order four. Formula (3) becomes
\[
 \boxed{\quad \frac{1}{|c|\,2^{\omega(D_L)+1}}
                    \prod_{q\mid D_L}(1-1/q).\quad} \tag{4}
\]
Here \(q\) ranges over primes and \(\omega(D_L)\) counts distinct prime divisors. This gives an exact entropy loss in the suffix required by the actual owner target, on every row, not an asymptotic model for random factorial digits.

In particular \(L=n\) gives the exact compatible fraction
\[
        \frac{\prod_{q\le n}(1-1/q)}{|c|\,2^{\pi(n)+1}}
          \sim \frac{e^{-\gamma}}{|c|\log n\, 2^{\pi(n)+1}} .
\]
Already \(L=\lceil n/2\rceil\) has **the same fraction**, because \(D_L\) contains every prime \(q\le n\): for \(q\le n/2\) its last multiple \(q\lfloor n/q\rfloor> n/2\), and for \(q>n/2\) the prime itself lies in the tail. Hence the complete local power-residue constraint is concentrated in the last half of the quotient's digits; no leading-digit information is needed for these square-residue tests.

## 2. Exponential suffix screen even at subpower length

Suppose \(L=L(n)\to\infty\), \(L\le n^{1-\delta}\) for some fixed \(\delta>0\). The tail product has
\[
 \log D_L=L\log n+O(L^2/n) .
\]
For a prime \(q\le L\) the number of multiples of \(q^a\) in this interval is at most \(L/q^a+1\); powers \(q^a>n\) can be omitted. Therefore the total logarithmic contribution from primes \(q\le L\) is
\[
 \begin{split}
 \sum_{q\le L}v_q(D_L)\log q
 &\le L\sum_{q\le L}\frac{\log q}{q-1}
          +\pi(L)\log n\\
 &\le L\log L+O(L+L\log n/\log L)
 \end{split}
\]
by the classical weighted prime sum and prime number upper bound. Every prime \(q>L\) dividing \(D_L\) occurs in only one of the consecutive factors, so that its entire logarithmic contribution \(v_q(D_L)\log q\) is at most \(\log n\). Thus the number \(m_L\) of distinct such primes satisfies the **uniform interval bound**
\[
 m_L\ge
 \left(1-\frac{\log L}{\log n}
        -O\!\left(\frac1{\log L}+\frac{L}{n\log n}\right)\right)L.
 \tag{5}
\]
In particular if \(L=n^{\alpha+o(1)}\) for fixed \(0<\alpha<1\), then \(m_L\ge(1-\alpha-o(1))L\); if \(L=n^{o(1)}\to\infty\), then \(m_L\ge(1-o(1))L\).

All these primes exceed the fixed support of \(2c\) eventually. From (4), at most \(2^{-m_L}\) of the all-possible suffix strings can pass the actual square-owner screen. Explicitly, at most
\[
 \exp\big(-(1-\alpha-o(1))L\log 2\big)
\]
pass at length \(L=n^{\alpha+o(1)}\), and at most \(2^{-L+o(L)}\) pass when the tail length tends to infinity subpolynomially. This is an exponentially sparse necessary class of actual cofactor digit profiles, uniformly in the size of the exterior prime.

There is also a precise Hamming-distance consequence for any \(L=n^{\alpha+o(1)}\), \(0<\alpha<1\). Fix any \(0<b<(1-\alpha)\log 2\). Among all possible length-\(L\) suffix strings, a proportion at most \(\exp(-\Omega(L))\) can be turned into one satisfying the local square screen by changing no more than \(\lfloor b L/\log n\rfloor\) digit positions. Indeed each digit has at most \(n\) symbols, so the size of such a Hamming ball is bounded by \(\sum_{j\le s}\binom Lj n^j\), \(s=\lfloor bL/\log n\rfloor\), whose logarithm is at most \((b+o(1))L\) by the elementary binomial bound. Multiply by the compatible fraction from (5). The same conclusion for subpower \(L\) holds with \(b<\log2\) whenever \(L/\log n\to\infty\).

## 3. Exact conditional exclusions at individual digit positions

The residue screens can be localized more precisely even without the full prime-power unit-group calculation. For each odd prime \(q\le n\) outside the fixed support of \(c\) and with last multiple \(j_q=q\lfloor n/q\rfloor>n-L\), group this prime at its last radix index \(j_q\). Put \(A_j=n!/j!\) (product of later radices) and \(B_j=\sum_{i>j}d_i n!/i!\). For any \(q\) grouped at \(j\), \(A_j\) is a \(q\)-unit, while all earlier digit weights are multiples of \(q\). Thus (1) implies the exact conditional necessary condition
\[
        \frac{A_j d_j+B_j+\eta}{c}
                       \ \in\ ((\mathbb Z/q\mathbb Z)^\times)^h .
 \tag{6}
\]
Given the entire later digit suffix, the affine expression on the left is a bijection of \(d_j\bmod q\). The fraction of allowed residues is
\[
                    \theta_q=\frac{q-1}{q\gcd(h,q-1)}.
\]
For a group of different primes assigned to the same \(j\), their product divides the radix \(j\). The CRT gives precisely \(j\prod_{q:\,j_q=j}\theta_q\) of its \(j\) allowed digit symbols satisfying all those local conditions, independently of the values in the suffix. Hence the fraction of suffix strings passing this set of tests is the product of \(\theta_q\)'s over all grouped primes. In particular each individual failure at (6) is an actual-owner exclusion.

More generally, under the counting measure on **all** digit strings (independent uniform choice of the permitted symbols \(0,\ldots,j-1\)), the success indicators of the prime tests in (6) are genuinely independent Bernoulli variables with means \(\theta_q\). For primes assigned to the same digit this is exactly the CRT on its full radix, conditional on the suffix. Process digits backwards; conditional on all later digit symbols, the joint distribution of the tests at the current radix is this same product distribution, so induction gives the claimed global independence. This is not a randomness assumption on factorial digits. It is an exact enumeration of the class of digit strings locally compatible with a square or higher-power owner. For squares and \(q>L\) in (5), the means are \((q-1)/(2q)\); for instance the number of failed tests in a uniform suffix is at least \((1/2-o(1))m_L\) on a proportion tending to one of all suffixes (Chebyshev suffices).

The full residue test (2) also imposes conditions at higher prime powers, including those dividing the fixed shift; thus (6) may be weaker, especially at higher depth. Every actual cofactor of a fixed shifted factorial passes both tests exactly. These count and complexity restrictions on genuine owner cofactors neither assume nor establish that the actual sequence of quotients \(Q_n\) as \(p\) varies behaves like the uniform counting measure. They therefore do not exclude unrestricted intermediate exterior square owners.
