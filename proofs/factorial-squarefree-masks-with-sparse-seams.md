# Prescribing squarefree masks while following the factorial recurrence

These are surrogate sequences, not results about square divisors of the actual $n!+c$. They strengthen the [factorial-close comparators](factorial-close-squarefreeness-comparators.md) by prescribing an arbitrary mask at each row, matching many exact local digits, and keeping the true recurrence except at sparse seams.

Fix $0<a<2/3$, $0<\kappa<2/3-a$, and an eventually nondecreasing $f(n)\to\infty$ with $f(n)=n^{o(1)}$, as slow as desired. At a sufficiently large block start $n$ put
\[
 Z=n!,\quad B=\lfloor n/f(n)\rfloor,\quad H=\lfloor\sqrt{f(n)}\rfloor,
 \quad y=\lfloor n^a\rfloor,\quad b=\lfloor n^{1-a}\rfloor .
\]
For each $0\le i<B$, independently choose a subset of the squarefree shifts $1\le c\le H$. There are integers $A_{n+i}$ satisfying all of the following:
- $A_{n+i}/(n+i)! \in [1,1+Z^{-\kappa}]$.
- $A_{n+i+1}=(n+i+1)A_{n+i}$ inside the block.
- At every prime $p\le y$, the exact $p$-valuation and the normalized unit modulo $p^b$ agree with $(n+i)!$.
- The positive translates $A_{n+i}+c$ for $1\le c\le H$ are squarefree precisely for the chosen shifts. Every rejected shift can be given a specific prime of valuation exactly two.

## Construction and local conditions

Set $D_0=\prod_{p\le y} p^{v_p(Z)}$, $M_0=Z/D_0$, and $D_i=D_0\prod_{j=1}^{i}(n+j)$. Legendre's formula and $\sum_{p\le y}\log p/(p-1)=\log y+O(1)$ give $\log D_0=(a+o(1))\log Z$. Seek $A_{n+i}=D_iM$ for one integer $M$ in $[M_0,M_0(1+Z^{-\kappa})]$. This form gives the recurrence. Impose $M\equiv M_0\pmod{p^b}$ at each $p\le y$; these are unit conditions because $p\nmid M_0$, and the logarithmic modulus cost is $O(b y)=O(n)$. Also impose $M\equiv0\pmod{p^2}$ at each $y<p\le n$, again at logarithmic cost $O(n)$. Every chosen squarefree shift is now free of squares at each $p\le n$.

For each rejected incidence $(i,c)$ choose a distinct prime $q\in(n^3,2n^3]$ and require $D_iM+c\equiv q^2\pmod{q^3}$. Such a condition can spoil a chosen incidence $(j,d)$ only if $q\mid D_i d-D_j c$. Cancel the shorter factorial factor, which is a unit at the pool primes. The resulting nonzero integer is either the difference of distinct shifts at the same row, or up to sign the difference of a nonempty factorial transfer times one shift and the other shift. It is nonzero because the transfer is at least $n+1>H$. Its size is at most $2H(2n)^B$, so it forbids $O(B+1)$ primes in the pool. All chosen incidences together forbid $O(B^2H)=O(n^2)$ primes for each rejected incidence. The pool contains $\gg n^3/\log n$ primes; previously assigned primes can also be avoided. The total extra logarithmic modulus cost of the assigned cubes is $O(BH\log n)=o(\log Z)$.

Let $Q'$ be the CRT modulus for $M$. The allowed progression in the multiplier interval has $J+O(1)$ candidates, where
\[
 J=\frac{M_0Z^{-\kappa}}{Q'}=Z^{1-a-\kappa+o(1)} .
\]
For a chosen incidence $(i,c)$ the corresponding values $D_iM+c$ form a progression of step $D_iQ'$, length $L_i=D_iM_0 Z^{-\kappa}$, and ambient size $Z_i=(n+i)!=Z^{1+o(1)}$. Every prime dividing the progression step is safe: those at most $n$ were precleared, larger ordinary factorial primes exceed $H$, and assigned primes avoid conflicts. The fixed gcd $g$ of its residue with its step is squarefree and at most $c$. Indeed any prime contributing to that gcd divides $c$ at a precleared prime, and $c$ is squarefree.

## Eliminate all remaining large squares

For a given chosen incidence split the possible bad primes at $T=Z_i^{1/3}$. For $n<p\le T$ not dividing the progression step, each square eliminates at most $J/p^2+O(1)$ candidates. Their total is $O(J/n+T)$. For $p>T$ write a bad value as $m p^2$, where $m\ll Z_i/T^2$ and $p$ is coprime to the step. Then the gcd of $m$ with the step equals the fixed $g$. Divide by $g$: $p^2$ is in a fixed unit class modulo $D_iQ'/g$. There are at most $4^{\omega(D_iQ')}$ possible classes for $p$, including the prime power at $2$. This is $Z^{o(1)}$, because there are at most $n+B+BH=o(\log Z)$ possible distinct primes in the modulus. For each $m$, the available interval for $p$ has length $O(L_i/\sqrt{Z_i m})$. Dropping primality and summing over $m$ gives
\[
 Z^{o(1)}\left(\frac{Z_i}{T^2}+\frac{J}{T}\right)
\]
bad candidates at this incidence. The same count includes candidate multiplicities, which is harmless for a union bound.

Summing both estimates over at most $BH=o(n)$ chosen incidences loses $o(J)$ candidates, since $T=Z^{1/3+o(1)}$ and $1-a-\kappa>1/3$. Choose a surviving multiplier. All masks hold exactly.

## Tiling and fixed finite menus

Tile the integers by consecutive blocks of these lengths. The values increase for all large indices, recurrence fails at at most $O(f(2X))$ seams in a dyadic interval $[X,2X]$, and the relative error is at most $((n+i)!)^{-\kappa'}$ for any fixed $\kappa'<\kappa$ once the block start is large. Because $H\to\infty$, every fixed squarefree translation can be freely assigned eventual squarefreeness or eventual nonsquarefreeness, or arbitrary alternating behavior. The ordinary factorial remains untouched.

For a fixed finite menu of size $H$, use instead $B=\lfloor\rho n\rfloor$ with sufficiently small constant $\rho>0$ and preclear the additional primes through $Y=\lfloor n\sqrt{\log n}\rfloor$. The union small-prime loss is now $BH/Y=o(1)$, and preclearing still costs $o(\log Z)$. The assigned cubes cost at most $(9\rho H+o(1))\log Z$ using the same pool. The ambient row sizes satisfy $Z_i\le Z^{1+\rho+o(1)}$, so choose $\rho$ small enough that $1-a-\kappa-9\rho H>(1+\rho)/3$. The preceding count still works and the seam count is $O(1)$ per dyadic interval.
