# A square-root-size local perturbation masks squarefreeness of shifted powers

*Proof note, 16 December 2026. AI-assisted derivation; no priority claim.*

There is a family $c_p\in\mathbb Z_p$ with $c_p\equiv3\bmod p$ for all $p$ and $c_p=3$ except on a set of primes $E$ satisfying
$$
\#\{p\in E:p\le P\}=O(\sqrt P),
$$
for which the rows of $2^n+(c_p)_p$ having no prime-square divisor have **natural density zero**. The base 2 is unmodified at every depth. The entire ordinary divisibility pattern $p\mid2^n+3$, all first-level multiplicative-order data, and all local digits outside $E$ remain exactly genuine. This is a profinite comparison, not a statement about the actual fixed integer shift 3.

Use the [short-interval rank and prime-power layer estimates](shifted-power-lcm-boxes.md). For the actual rows $2^n+3$ with $1\le n\le Z$, call a layer $p^j$ exclusive if it divides exactly one row. The total logarithmic mass of shared layers (counting every hit) is $O(Z^{3/2})$, and that of layers $p^j\le P$ is $O(P+ZP^{1/3})$. One prime can have exclusive layers in at most one row in a horizon: this requires a strictly maximal valuation in that row. We will use both estimates over nested horizons, rather than only over the rows currently being treated.

At each large dyadic stage $X$ treat the rows $X\le n<2X$, with horizon $Z=\lfloor X^{13/12}\rfloor$. Take only rows with an exclusive layer $p^j>X^{3/2}$ in that horizon. The rows discarded at this step number $o(X)$, because each row carries logarithmic mass $\gg X$ and all discarded mass is shared or below the layer threshold, totalling $o(X^2)$.

A previously edited prime from a stage $X'$ whose horizon includes the current block cannot divide any current row at the first level: edits will only be made at a prime first-level exclusive in their own horizon, at their own row. The stages whose horizons are too short contribute only $O(X^{12/13})=o(X)$ earlier edited primes, as they used at most $X'$ primes each. Discard any row owning an exclusive layer at one of these older primes, at cost at most one row per such prime.

For the remaining rows already divisible by a square in the current model, do nothing. For each other row take its largest exclusive layer in the horizon. It is at an unedited prime, by the preceding discards. Its depth must be one, otherwise the row already has an actual square at that unedited prime. Hence this is a prime $p>X^{3/2}$ dividing no other actual row in the horizon. Set $c_p\equiv-2^n\bmod p^2$, extending arbitrarily to a $p$-adic integer. This retains $c_p\equiv3\bmod p$ and does not conflict with other edits. A later edit cannot destroy the square status of any earlier treated row, since that later prime is first-level exclusive in a horizon containing all earlier rows. Thus all but $o(X)$ rows on each successive dyadic block are squareful in the model, giving natural density zero of squarefree rows.

To count edits below $P$, first sum the contributions from $X\le\sqrt P$, at most $O(\sqrt P)$ by the block lengths. For $\sqrt P<X<P^{2/3}$, a row edited at $p\le P$ has **no** exclusive layer beyond $P$ because we chose its largest one. Thus the count of these edits in a block is at most
$$
O\!\left(\frac{Z^{3/2}+P+ZP^{1/3}}{X}\right).
$$
The middle terms sum geometrically to $O(\sqrt P)$. The other two terms sum to $O(P^{5/12}+P^{7/18})$, respectively, by $Z\le X^{13/12}$. No later stage can edit a prime at most $P$ because its threshold is $X^{3/2}$. This proves the square-root bound.

Consequently every bounded prime-indexed statistic on this local lift data differs from its genuine counterpart by at most $O(\sqrt P)$ in its sum through $P$. Ordinary first-level statistics are not merely close; they agree identically. This exhibits a specific limitation of methods that use only first-level information or bounded prime-wise averages and do not exploit the common integer governing the local lifts.


The same comparison also works with the **exact inhomogeneous recurrence** $F_{n+1}=2F_n-3$. Indeed take $V_p=3/c_p$ at edited primes (which exceed 3), and $V_p=1$ elsewhere. These are units in $1+p\mathbb Z_p$, and $F_n=V_p2^n+3$ on each component is the unit multiple $V_p(2^n+c_p)$. It has the same valuations as the construction and the same first digits as $2^n+3$, while satisfying the displayed recurrence exactly. What it does not impose is the exact initial normalization $F_0=4$.
