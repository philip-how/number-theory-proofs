# Factorial comparisons with many prescribed second residues

*AI-assisted proof note. The comparisons below are not factorials. They show which residue data fail to determine the medium-prime square pattern and where smoothness restricts the construction.*

Fix a finite set \(C\) of nonzero integer shifts. Put \(Z=n!\) and \(Y=\eta n\log n\), with fixed \(\eta>0\). For each prime \(n<p\le Y\), consider the actual first-power contacts \(p\mid j!+c\) on rows \(n\le j<p\), \(c\in C\). Independently for each such prime, ask either to stop all these contacts from lifting to \(p^2\), or to promote one selected contact. If there are no contacts only the first request makes sense. In the promotion case no independence between different rows of the same prime is claimed.

Take \(0<\alpha<1\), \(\lambda\ge0\), \(0<\kappa<1\) and \(t=2\) or \(3\), with
\[
 (1+\lambda)\alpha+t\eta<1-\kappa .
\]
For all sufficiently large \(n\), there are integers \(Z_-<Z<Z_+\), each at distance at most \(Z^{1-\kappa}\), such that \(F_j=Z_\pm(j!/n!)\), \(j\ge n\), has the following properties:

- \(F_{j+1}=(j+1)F_j\) exactly. All residues of \(j!\) modulo \(p^2\) for \(p\le n\) and modulo \(p\) for \(n<p\le Y\) are unchanged.
- The chosen promotions and suppressions hold for \(F_j+c\). With \(t=3\), a promoted contact has valuation exactly two.
- At every \(q\le n^\alpha\), \(F_j\) has the original factorial valuation, and the original \(q\)-adic unit modulo \(q^{b_q}\), where \(b_q=\max(1,\lfloor\lambda v_q(n!)\rfloor)\).
- Every new prime divisor of either base \(Z_\pm\) is \(>Y\). The logarithm of the part of \(Z_\pm\) supported on primes \(>Y\), counted with multiplicity, is at most \((1-\alpha+o(1))\log Z\).

This keeps the entire first-digit trajectory and exact recurrence on the comparison block, unlike changing individual factorial values. It does not change any residue of the true factorial sequence.

## Construction and size

At \(n<p\le Y\), write the base residue as \(Z'=Z(1+p\tau_p)\bmod p^2\). For \(n\le j<p\), the transfer \(j!/n!\) is a unit at \(p\); for each true first-power contact there is precisely one \(\tau_p\bmod p\) lifting it. For large \(n\), at each \(j<p\) at most one member of \(C\) is a first-power contact at \(p\), since distinct shifts differ by less than \(p\). Thus at most \(p-n<p\) digits are forbidden if we want to suppress everything at this prime. To promote one contact choose its digit. For \(t=3\), write \(Z'=Z(1+p\tau_p+p^2\sigma_p)\bmod p^3\), and choose \(\sigma_p\) so the promoted residue is nonzero modulo \(p^3\). On rows \(j\ge p\) the old and new factorial values agree modulo \(p^2\), because the transfer contains \(p\); there is no hit for any fixed \(c\) there when \(p\) is large.

At primes \(q\le n^\alpha\) impose \(Z'\equiv Z\bmod q^{v_q(Z)+b_q}\). At all other primes \(q\le n\) impose \(Z'\equiv Z\bmod q^2\). The combined CRT modulus has logarithm at most
\[
 ((1+\lambda)\alpha+t\eta+o(1))\,\log Z.
\]
Indeed \(\sum_{q\le n^\alpha}v_q(n!)\log q=(\alpha+o(1))n\log n\) by Legendre's formula and the elementary estimate \(\sum_{q\le z}\log q/(q-1)=\log z+O(1)\); the other small-prime budget is \(O(n)\). The medium-prime budget is at most \(t\theta(Y)=(t\eta+o(1))n\log n\) by the prime number theorem. A residue class for this modulus has a representative on each side of \(Z\) within \(Z^{1-\kappa}\). The medium residues are units, and keeping the exact small valuations supplies a common factor of size \(Z^{\alpha+o(1)}\), giving the last assertion. All small-unit data transfer by the exact recurrence.

## Why smoothness is a substantive restriction

The number of positive \(n\)-smooth integers at most \(2n!\) is
\[
 \exp\!\left((1+o(1))\,\frac{n\log\log n}{\log n}\right).
\tag{2}
\]
For the upper bound, primes at most \(n/(\log n)^3\) have \(O(n\log n)\) possible exponents each and cost \(\exp(O(n/(\log n)^3))\) choices by Chebyshev's bound. On the remaining primes the sum of exponents is at most \((1+o(1))n\). Use stars and bars over at most \(\pi(n)=(1+o(1))n/\log n\) positions; the logarithm of the resulting binomial coefficient is \((1+o(1))n\log\log n/\log n\). For the lower bound, give each of the remaining primes any exponent from zero to \(\lfloor\frac12\log n\rfloor\). The prime number theorem gives product height below \(2n!\) and the matching asymptotic entropy.

In particular, even after fixing any first-digit vector over primes \(n<p\le Bn\) with fixed \(B>1\), the number of second-digit vectors realizable by \(n\)-smooth integers in that range of heights is at most (2). Unrestricted lifts at those primes have \(\prod_{n<p\le Bn}p=\exp((B-1+o(1))n)\) distinct vectors. This compares full digits, not the sparser binary masks of actual square contacts.

There is also a direct rigidity statement. Given a pool of at least \(\beta n\) distinct primes larger than \(n\), with constant \(\beta>1\), sample \(k=\lceil(1+\delta)n\log\log n/((\log\beta)\log n)\rceil\) of them uniformly without replacement, with fixed \(\delta>0\). With probability tending to one, \(n!\) is the only \(n\)-smooth positive integer at most \(2n!\) agreeing with its first residues at all sampled primes. An alternative \(D\ne Z\) can agree at at most \(\log(2Z)/\log n=(1+o(1))n\) primes of the pool, all dividing the nonzero difference \(D-Z\). The chance it survives is at most \((1/\beta+o(1))^k\); sum over (2). For an example with primes from real first-power contacts, the [finite-shift matching](factorial-multi-shift-prime-matching.md) at \(N=2n\), restricted to rows \(n\le j\le2n\), provides such a pool with sufficiently many fixed positive shifts. Insisting on a given matched divisor of \(D(j!/n!)+c\) pins the first residue of \(D\) there, because the true matched divisor is \(>2n\).

Finally, if \(D\ne Z\) itself is \(n\)-smooth and \(D/Z=a/b\) is reduced, put \(V=\sum_q|v_q(D)-v_q(Z)|\log q=\log(ab)\). Any prime \(p>n\) retaining the base's first residue divides \(a-b\); their total log weight is at most \(\log|a-b|\le V\). When \(|D/Z-1|\le h<1/2\), the bound improves to \(V/2+\log h+O(1)\), since \(\log b=V/2+O(1)\). Thus the bounded \(O(\log n)\) valuation modifications in [one-prime smooth comparisons](factorial-arbitrary-precision-smooth-comparisons.md) cannot retain an unbounded number of actual medium first residues. None of these smoothness constraints bounds unpaired square owners of \(n!+c\).

## Pinning within proportional or shrinking prime bands

Fix \(0<\theta<1\) and restrict comparisons further by keeping the exact factorial valuations for every \(q\le\theta n\). Divide out their common product. Put
\[
 b=1-\theta,\qquad E_\theta=\sum_{j\le1/\theta}(1/j-\theta),\qquad
 {\cal H}(E,b)=(E+b)\log(E+b)-E\log E-b\log b .
\]
There are \((b+o(1))n/\log n\) high primes \(\theta n<q\le n\), and the remaining part \(H_0\) of \(n!\) has \(\log H_0=(E_\theta+o(1))n\): the exponent of each high prime is \(\lfloor n/q\rfloor\), and summing by levels uses the prime number theorem. The exact logarithmic number of possible high parts \(1\le H\le2H_0\) is
\[
 ({\cal H}(E_\theta,b)+o(1))\,n/\log n .
\]
Indeed every allowed factor has log size \(\log n+O_\theta(1)\). Bounding the total exponent budget from above with \(\log(\theta n)\) and from below with \(\log n\), and counting exponent vectors by stars and bars, gives the same leading coefficient both ways.

If a proportional prime band supplies a specified pool of \((c+o(1))n/\log n\) primes \(>n\), \(c>E_\theta\), each alternative can match at most \((E_\theta+o(1))n/\log n\) first digits: the matching primes divide \(H-H_0\), since the common removed factor is a unit there. Sampling \(k\ge({\cal H}(E_\theta,b)/\log(c/E_\theta)+\varepsilon)n/\log n\) pins without replacement suffices with probability tending to one, when the sample fits inside the pool. In any case selecting more than \((E_\theta+o(1))n/\log n\) possible matches suffices deterministically.

For a shrinking version take \(\theta=1-\delta\) with \(\delta\to0\) and \(\delta\ge \exp(-c_1\sqrt{\log n})\), where \(c_1>0\) is smaller than the constant in the classical prime number theorem error. Then \(E_\theta=b=\delta\), the high primes occur to exponent one, and the comparison log-count is \((2\log2+o(1))\delta n/\log n\). For fixed \(0\le\gamma<1\), a pool of all primes in \((n,n+n\delta^\gamma]\) has size \((1+o(1))\delta^\gamma n/\log n\). The chance an alternative matches a sampled pin is bounded at each draw by \((1+o(1))\delta^{1-\gamma}\), using the without-replacement bound for all draws together. Consequently random pins numbering
\[
 \left(\frac{2\log2}{1-\gamma}+\varepsilon\right)
 \frac{\delta n}{\log n\,\log(1/\delta)}
\]
are sufficient with probability tending to one. This only determines the comparison base under frozen small-prime data. It does not assert that the fixed-shift factorials have enough genuine tame contacts in those bands, or that a true contact lifts.
