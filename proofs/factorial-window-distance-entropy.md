# Entropy bounds for factorial prime matchings past the bounded-loss window

This records what the support-sensitive exclusions in the [fixed-shift](factorial-short-window-power-class-matching.md) and [paired-power](factorial-paired-power-classes-wider-windows.md) notes imply at any fixed multiple of the square-root window. The argument concerns distinct primes of specified nonzero valuation modulo a prime, not exact valuation one or full squarefreeness.

Write \(h_b(u)=-u\log_b u-(1-u)\log_b(1-u)+u\log_b(b-1)\) for the normalized entropy on an alphabet of size \(b\), and \(a_b=1-1/b\). For a relative distance lower limit \(\delta\), set
\[
\mathcal R_b(\delta)=
 \begin{cases}
 h_b\!\left(a_b\left(1-\sqrt{1-\delta/a_b}\right)\right),&0\le\delta<a_b,\\
 1,&\delta\ge a_b .
 \end{cases}
\]
For \(b=2\), the stronger [first McEliece–Rodemich–Rumsey–Welch bound](https://authors.library.caltech.edu/records/3mas1-6h321) permits replacing \(\mathcal R_2(\delta)\) for \(0<\delta<1/2\) by the larger of the displayed value and
\[
1-h_2\!\left(\tfrac12-\sqrt{\delta(1-\delta)}\right).
\tag{1}
\]

## The rank budget

For a set of words in \(\mathbb F_b^N\) with relative minimum distance at least \(\delta-o(1)\), average its intersections with Hamming balls of radius \(\lfloor uN\rfloor\). Some translated ball contains at least its cardinality times \(b^{-N}\) times the volume of the ball. On translating that ball to the origin, the mean weight per coordinate is at most \(u\). For \(M\) words in the ball, if \(m_j\) of them are nonzero at coordinate \(j\), the sum of ordered-pair distances contributed by that coordinate is at most
\[
2Mm_j-m_j^2-\frac{m_j^2}{b-1}.
\]
This follows by Cauchy–Schwarz on the occupancies of the nonzero symbols. Summing and using concavity, the mean distance between ordered pairs is at most \(N(2u-u^2/a_b)\) for \(u<a_b\). Whenever this is strictly below the minimum distance by a fixed relative margin, \(M\) is bounded by comparing with the contribution of the \(M(M-1)\) unequal ordered pairs. The ball volume is \(b^{(h_b(u)+o(1))N}\) by Stirling. Hence a linear kernel with this minimum distance has dimension at most \(N(1-h_b(u)+o(1))\). Take \(u\) up to the small root of \(2u-u^2/a_b=\delta\); this gives a rank lower bound \((\mathcal R_b(\delta)-o(1))N\). For \(\delta\ge a_b\), let \(u\uparrow a_b\); this gives rate one for the rank, and a strict inequality \(\delta>a_b\) gives bounded deficiency already by the unrestricted pair-distance bound. Formula (1) uses the cited bound instead of the ball computation.

## Paired-power labels

Fix a prime \(b\), \(r\) distinct bounded positive magnitudes per row (which may vary with the row), and \(H=\lfloor\lambda\sqrt X\rfloor\) with fixed \(\lambda>0\). The valuation vectors modulo \(b\) of the \(rH\) labels \((n!)^b-c_{ni}^b\) have a kernel with relative distance at least \(2/(r\lambda^2)-o(1)\), by the support-sensitive proof. Indeed any fixed margin below \(sH=2X\) excludes relations of support \(s\). All nonzero prime valuation coordinates are at \(p>n\) on their own row. The rank budget and Hall therefore match at least
\[
\big(\mathcal R_b(2/(r\lambda^2))-o(1)\big)rH
\]
labels to distinct primes of valuation nonzero modulo \(b\). To see the last step, choose independent columns of the valuation matrix up to its rank; every subset of those columns has at least that many nonzero prime coordinates. For \(b=2\), a retained pair receives a prime in one of its two opposite shifts.

## One actual fixed shift, and fixed menus

In a fixed menu of \(k\) shifts, the **joint** valuation matrix for the normalized shifted integers and the factorial denominators has relative kernel distance at least \(2/(k\lambda^2)-o(1)\) by the [simultaneous power exclusion](factorial-short-window-power-class-matching.md#simultaneous-power-exclusion). Specializing to a fixed prime \(b\) as valuation modulus, remove the factorial denominator vectors, and the primes at most \(X+H\) in the shifted integers, exactly as in that note. The cost is at most the number of non-\(H\)-smooth increments plus \(\pi(H)+\pi(X+H)-\pi(X)+O(1)\). For almost every start the cost is \((\log2+o(1))H\), by the cited Matomäki–Radziwiłł smooth-number theorem and the same prime-count averaging there. Therefore at least
\[
\left(k\mathcal R_b(2/(k\lambda^2))-\log2-o(1)\right)H
\]
labels receive distinct primes \(p>X+H\) of valuation nonzero modulo \(b\), whenever the coefficient is positive.

For example for a **single** fixed shift at \(\lambda=2.7\) and \(b=2\), (1) gives a lower bound greater than \(0.004H\) for all sufficiently large good starts. The exact limiting coefficient used here is \(1-h_2(1/2-\sqrt{\delta(1-\delta)})-\log2\) with \(\delta=2/(2.7)^2\). This extends the window size for an unconditional positive fraction of odd-valuation matches, not the range of a cutoff for square divisors.
