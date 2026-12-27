# Fixed power menus with arbitrarily large ordinary-prime cutoff coefficients

AI-assisted research, 27 December 2026. Unconditional, with exact base ordinary-avoidance margins from the preceding checked note. Each asserted shift is a fixed integer on its corresponding subsequence; the shift is not allowed to change with the exponent there. The theorem is not squarefree infinitude: unknown Wieferich primes and ordinary owners larger than the stated cutoff are not excluded.

## 1. The fixed-shift theorem

Fix an odd integer \(b>1\), a real cutoff coefficient \(C>0\), and a prime integer \(k\ge101\). Let \(G_k(X;C)\) count positive integers \(n\le X\) with \(\gcd(n,k)=1\) such that **both** \(2^n+b^k\) and \(2^n-b^k\) have no prime-square divisor \(p^2\) at
\[
 p\le C X\log X,\qquad p\text{ ordinary to base }2,
\]
and neither has square divisor \(1093^2\) or \(3511^2\). (Divisibility is interpreted in \(\mathbb Z\); finitely many small or negative values are harmless.) Then for every \(0<\eta<0.4618\), all but at most
\[
 \left\lfloor\frac{C}{0.4618-\eta}\right\rfloor                  \tag{1}
\]
of the prime integers \(k\ge101\) satisfy
\[
 \limsup_{X\to\infty}\frac{G_k(X;C)}X\ge\eta.                    \tag{2}
\]
In particular for every arbitrarily large fixed \(C\), infinitely many **fixed** shifts \(c=b^k\) have positive upper density of actual integer rows simultaneously clean for both signs up to this prime-height cutoff. One may take the same fixed \(\eta=0.4\) for all \(C\). This does not supply a single fixed \(c\) working for all \(C\).

A one-sign version is stronger numerically: for either prescribed sign separately define \(G_{k,\pm}\) with only that one sign required clean (including the same known Wieferich primes). For every \(0<\eta<0.6708\), all but at most \(\lfloor C/(0.6708-\eta)\rfloor\) of these prime integers \(k\) satisfy the analog of (2) for that sign. In the combined sign count, the high-prime deletion budget is paid only once across both signs.

## 2. Input: checked universal low-period margins

We use §7 of [Universal joint avoidance](dyadic-prime-row-universal-joint-avoidance.md), with its exact arithmetic census and conditional CRT estimate. For every positive odd \(c\), for each fixed sufficiently large \(X\), remove rows with ordinary square owners whose full order modulo \(p^2\) is \(p\,d_p\le2X\), where \(d_p=\operatorname{ord}_p(2)\), and also remove rows meeting the known Wieferich squares. Then the remaining rows \(1\le n\le X\) have cardinality at least \((0.4718-o(1))X\) for both signs simultaneously, and \((0.6808-o(1))X\) for each individual sign. The estimates were obtained prior to subtracting the high-period prime count, and require no seed or unknown density conjecture. Only finitely many shifts will be used in each limiting argument; hence all their error terms can be taken simultaneously \(o(X)\).

For prime \(k\ge101\), removing the multiples of \(k\) costs at most \(X/k\le X/101\). Since \(1/101<0.01\), the resulting lower margins are at least \(0.4618-o(1)\) for the joint case and \(0.6708-o(1)\) per individual sign. We call such surviving rows low-clear. They have not yet been screened against ordinary primes with full order greater than \(2X\).

## 3. High-period deletion is shared across all primitive fractions

Fix **any finite set** \(\mathcal K\) of distinct prime integers \(\ge101\), put \(M=|\mathcal K|\) and \(K=\max\mathcal K\). Regard the pairs \((n,k)\), \(k\in\mathcal K\), \(1\le n\le X\), \(\gcd(n,k)=1\), as different row labels. An ordinary \(p\) that divides \(b\) cannot meet any value \(2^n\pm b^k\). We can therefore restrict to \(p\nmid2b\), and define the ordinary Fermat quotient \(Q_p(a)=(a^{p-1}-1)/p\bmod p\) for \(a\) coprime to \(p\). For odd \(p\), the Fermat quotient of \(-a\) equals that of \(a\), and \(Q_p(ab)\equiv Q_p(a)+Q_p(b)\pmod p\). A square contact \(2^n\equiv \pm b^k\bmod p^2\) gives
\[
 n Q_p(2)\equiv k Q_p(b)\pmod p.                                \tag{3}
\]
Ordinariness means \(Q_p(2)\not\equiv0\bmod p\). If the same ordinary prime meets two primitive labels \((n,k)\) and \((n',k')\), for any signs, then eliminating \(Q_p(b)\) from (3) forces
\[
                       n k'\equiv n'k\pmod p.
\]
For \(p>KX\) the absolute value of \(nk'-n'k\) is strictly less than \(p\). Thus the fractions \(n/k,n'/k'\) are equal as rationals and, since both were reduced, the labels must be identical. The two signs cannot both be hit on one label by an odd prime \(p\nmid b\). Hence **one ordinary prime \(p>KX\) deletes at most one actual label across the whole finite menu and across both signs together.** No distribution of the Fermat quotients is assumed.

Intermediate ordinary primes \(p\le KX\) of high full period \(p d_p>2X\) cost only \(o(X)\) per member of this fixed menu. Indeed each joint union of the two sign contact classes modulo the full order is either empty, one class modulo \(p d_p\), or one class modulo \(p d_p/2\) if both signs occur. The latter assertion follows from the exact order of \(-1\) (2) in the cyclic group generated by 2. Since \(pd_p>2X\), at most one actual row across signs is hit per prime. The PNT gives \(\pi(KX)=O_K(X/\log X)=o(X)\). This step counts actual hits only, irrespective of abstract congruence densities.

The number of remaining candidate high primes \(KX<p\le C X\log X\) is at most \(\pi(C X\log X)=(C+o(1))X\), hence the same bound applies to deleted labels across the entire finite set. Combining with the low-clear margins, we obtain
\[
 \sum_{k\in\mathcal K}G_k(X;C)
 \ \ge\ (0.4618M-C-o(1))X.                                     \tag{4}
\]
For either individual sign the analogous lower bound is \((0.6708M-C-o(1))X\). Furthermore the sum of the two individual-sign counts over the menu is at least \((1.3416M-C-o(1))X\) because every high-period prime charges only one sign-label. These inequalities hold for every finite fixed menu, regardless of how large its largest exponent \(K\) is.

## 4. A bounded exceptional set of fixed shifts

Suppose more than the number (1) of prime integers \(k\) fail (2). Select a finite subset \(\mathcal K\) of such exceptions with \(M>C/(0.4618-\eta)\). For each of them the upper limit in (2) is strictly less than \(\eta\). Since \(\mathcal K\) is finite the upper limit of the sum divided by \(X\) is at most \(\eta M\). But (4) forces its lower limit at least \(0.4618M-C>\eta M\), a contradiction. This proves the theorem, and the same argument applies to each prescribed sign with its larger low-clear margin.

Unlike a direct moving-shift pigeonhole construction, this argument proves that for every fixed \(C\) only a bounded finite number of exponents \(k\) in an entire infinite fixed power family can fail the stated positive upper density. It does not turn the sequence \(C\to\infty\) into a common shift: the exceptional sets may grow and may exhaust every fixed shift in the countable family. The proof also cannot debit unknown Wieferich primes in (3), because then \(Q_p(2)=0\) and the primitive-fraction uniqueness argument has no content.
