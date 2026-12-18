# Actual factorial square witnesses in a full midpoint window

*AI-assisted proof note for Erdős #1102. The prime window is a physical interval, not a preselected list of prime ranks. Unrestricted intermediate prime squares remain open.*

Fix \(C>0\). Among \(n\le X\), at most \((C^2+o(1))X\) rows have a prime \(p>n\) with
\[
 |p-(2n+1)|\le2C\sqrt n,\qquad p^2\mid n!-1\ \text{or}\ p^2\mid n!+1 .
\]
For \(C<1\) this gives lower density at least \(1-C^2\) avoiding all these actual squares simultaneously for both signs. It halves the elementary first-power charge in the full reflected interval. With the additional endpoint window \(0\le p-n-1\le C_0\sqrt n\), the joint lower bound is \(1-C_0^2/2-C^2\) when positive. The endpoint contribution is the usual Wilson reflection; the new saving is at the midpoint.

## A single marker shared by two physical rows

Let \(p\) be odd, \(q=(p-1)/2\), \(n_\pm=q\pm d\) with \(1\le d\le q\), and define
\[
 A_d=(2d-1)!!,\quad \sigma=(-1)^{q+1},\qquad M_d^\sigma=A_d^2-\sigma\,4^d.
\]
If \(P=n_+!/n_-!\), pairing the factors about \(p/2\) gives
\[
 4^d P=\prod_{j=1}^d\bigl(p^2-(2j-1)^2\bigr),
 \qquad P\equiv(-1)^d A_d^2/4^d\bmod p^2.
\]
Wilson gives \(n_-! n_+!\equiv(-1)^{n_-+1}=(-1)^d\sigma\bmod p\). Either row having factorial value \(\pm1\bmod p\) is therefore equivalent to \(p\mid M_d^\sigma\), and it forces the other row to be a signed unit modulo \(p\) too. If both rows have signed unit values modulo \(p^2\), their ratio must also be a signed unit modulo \(p^2\), with sign fixed by reduction. This forces \(p^2\mid M_d^\sigma\). Thus the number of genuine square owners at the two rows, summed over the two signs, is at most \(v_p(M_d^\sigma)\). First-power visits may number two even at valuation one.

Discard \(n<X/\log X\) and the center \(d=0\) at cost \(o(X)\) (the center requires \(2n+1\) prime). All remaining primes have \(\log p\ge\log X-O(\log\log X)\) and \(d\le D=C\sqrt X\). The markers are nonzero by parity, and \(\log A_d=d\log d+O(d)\), so
\[
       \sum_{d\le D}\log|M_d^+M_d^-|=2D^2\log D+O(D^2).
\]
Dividing by the minimum log-prime and using the multiplicity charge proves the bound. Restricting to a single residue class modulo 4 for \(p\) uses only one marker and halves the cost. The endpoint bound follows by setting \(k=p-1-n\): away from \(k=0,1\) the ordinary Wilson marker is one of \(k!\pm1\). Sum logs over \(k\le C_0\sqrt X\); the two exceptional offsets cost only \(O(X/\log X)\). These bounds include isolated owners and leave all larger offsets untreated.

## Exact square verification and weighted versions

With Wilson quotient \(W_p=((p-1)!+1)/p\), let \(H_j=\sum_{i=1}^j1/i\bmod p\),
\(O_d=\sum_{j=1}^d1/(2j-1)\bmod p\), and \(G_p=H_q-W_p=-2q_p(2)-W_p\bmod p\). Expanding the Wilson reflection to \(p^2\) gives
\[
 n_-! n_+!\equiv(-1)^d\sigma(1+p(H_{n_-}-W_p)),\qquad
 H_{n_-}=H_q+2O_d\bmod p .
\]
For a tame marker divisor the lower row lifts to its signed unit modulo \(p^2\) exactly when
\[
 M_d^\sigma/p\equiv\sigma\,4^d(G_p+2O_d)\pmod p ,
\]
and the upper row lifts exactly when the right hand side is negated. This follows by dividing (or multiplying) the product by the ratio and testing the square of the tame signed factorial. At \(d=0\), the only tame primes are \(p\equiv3\bmod4\); the square criterion is \(G_p=0\). The criterion gives no distribution theorem for the Wilson digit.

For example the result also holds for both signs of \(n!\pm u^n\) with any fixed nonzero integer \(u\). At primes not dividing \(u\), use the shared marker \(A_d^2-\sigma(2u)^{2d}\). At an ordinary signed contact \(u^{2n_-}\equiv u^{-2d}\) and \(u^{-2n_+}\equiv u^{-2d}\bmod p\); two genuine square contacts have exact ratio \(\pm u^{2d}\bmod p^2\), so their common marker is again charged at depth two. The log height is unchanged to leading order, and exceptional zero markers occur at finitely many fixed offsets.

There is a reciprocal rational extension. Write \(r(z)=a(z)/b(z)\) in reduced fixed rational polynomials, and set \(r^*(z)=1/r(-z-1)\). Test the two signed targets \(\pm r(n_-)\) at the lower row and \(\pm r^*(n_+)\) at the upper, interpreted by clearing polynomial denominators. Put \(z_0=-d-1/2\). Away from finitely many exceptional primes the shared tame marker is
\[
       A_d^2 a(z_0)^2-\sigma\,4^d b(z_0)^2
\]
after clearing a fixed power of two. At a tame contact both functions are units modulo \(p\), by the fixed resultant of \(a,b\) and the factorial unit. Two genuine square contacts again force the same marker modulo \(p^2\): their ratio uses \([r(z_0+p/2)r(z_0-p/2)]^{-1}\equiv r(z_0)^{-2}\bmod p^2\), since the linear terms cancel. The marker height changes by only \(O(\log(2d))\), and exact zeros occur at finitely many offsets because the double factorial dominates fixed rational functions. This gives \(C^2\) for the indicated reciprocal lane, \(2C^2\) if both lane orientations are required, and \(C^2\) for the same family on both sides when \(r=r^*\), for example \(n\,n!\pm(n+1)\). One can insert \(u^n\) into both reciprocal targets, replacing \(4^d\) by \((2u)^{2d}\), since the exact ratio cancels the common exponential part. None of these refinements clears the unconstrained singleton range.
