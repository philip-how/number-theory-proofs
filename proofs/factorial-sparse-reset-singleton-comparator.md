# Sparse-reset factorial comparator with prescribed exact singleton square owners

AI-assisted partial methodological result, 29 December 2026. This is a theorem about integer comparison sequences, not about the exterior square divisors of the original factorial sequence. It strengthens the pointwise [factorial-neighborhood arbitrary-pattern theorem](factorial-neighborhood-universal-square-patterns.md) in two independent senses: exact factorial recurrence away from a density-zero set of reset indices, and **one and only one** repeated prime at a near-linear height for every bad prescribed value.

## Statement

There are absolute constants \(0<\theta<1/5\) and \(\mu>0\) with the following property. Fix exponents
\[
0<\alpha<1/2,\quad 0<\beta<1-2\alpha,
\]
and a fixed integer depth bound \(h_*\ge2\). Partition the positive integers into consecutive blocks, opening a new block at every prime index and, between successive primes, capping the length of a block starting at \(N\) by \(\lfloor N^\alpha\rfloor\) (with harmless initial adjustments). Write each block as \(N,N+1,\ldots,N+L-1\). For each row of each block and each squarefree integer \(c\ne0\), \(|c|\le C=\lfloor N^\beta\rfloor\), independently prescribe either GOOD or an integer depth \(h\in[2,h_*]\).

There is a single increasing sequence of positive integers \(b_n\) realizing every prescription on sufficiently late blocks, with:

1. \(0\le b_n-n!\le(n!)^{\theta+o(1)}\).
2. \(b_n\equiv n!\pmod{q^{\lfloor\mu\log N\rfloor}}\) for every prime \(q\le n\), where \(N\) is its block start. In particular the precision is \((\mu+o(1))\log n\).
3. \(b_{n+1}=(n+1)b_n\) at every transition inside a block. The only possible failures through \(X\) are at \(\pi(X)+O(X^{1-\alpha})=O(X/\log X)\) block boundaries.
4. Every GOOD \(b_n+c\) is squarefree. Every designated bad value has precisely one prime of valuation at least two, its valuation is the prescribed \(h\), and its prime lies in \((2N,3N)\), a near-linear exterior height. The designated repeated primes are distinct within each block (including different shifts).

A growing bound \(h_*\) is permitted provided \((h_*+1)CL=o(N)\), uniformly over blocks. More generally the sum of \(h+1\) over the prescribed bad forms may replace \((h_*+1)CL\) in this condition.

Thus an all-bad prescription gives property P (every fixed positive integer shift eventually nonsquarefree), with exact singleton repeated owners for every fixed squarefree shift. An all-good prescription gives every fixed positive squarefree shift wholly squarefree at every sufficiently late row. Both sequences match internal factorial congruences and obey the exact factorial recurrence on density-one transitions. They differ from n! and do not decide Erdős #1102.

## Proof

### 1. The short-interval input

We use the large-square tail in the proof of Mayank Pandey, [Squarefree numbers in short intervals, §2.1](https://arxiv.org/html/2401.13981v2#S2.SS1), equations (1)–(5). In a convenient weakened form it supplies constants \(0<\theta<1/5\), \(0<\delta<\theta\), such that for any interval \([X,X+H_0]\), with \(H_0\asymp X^\theta\), the number of integers therein divisible by \(d^2\) for some integer \(d\ge X^{\theta-\delta}\) is
\[
 O(H_0 X^{-\delta}\log X).
\]
Indeed, the proof takes \(H_0\asymp X^{1/5-\eta}\) and \(U=X^{2\eta}\) for a sufficiently small fixed \(\eta\); the dyadic sets of \(d\) above \(H_0/U\) have size \(O(H_0/U)\) or the stated stronger critical-range bound. Their squares exceed the interval length, and there are \(O(\log X)\) dyadic ranges. Weakening the exponent constants yields the formulation above. Only this explicitly counted tail, not an inference from the squarefree asymptotic, is used.

Choose \(0<\mu<\delta/10\).

### 2. One free seed for a whole block

Fix a late block with start \(N\), length \(1\le L\le N^\alpha\), and let
\[
 T=N!,\quad R_j=\frac{(N+j)!}{N!}\quad(0\le j<L),\quad H=\lfloor T^\theta\rfloor.
\]
For an integer seed \(B\in[T,T+H]\), set \(b_{N+j}=R_j B\). This enforces every within-block recurrence exactly. No new prime is encountered inside the block; all rational prime factors of every \(R_j\) are at most \(N\). Also
\[
 \log R_{\max}\le L\log(N+L)=o(\log T).
\]

Put \(k=\max(2,\lfloor\mu\log N\rfloor)\) and \(M_0=\prod_{p\le N}p^k\). Require \(B\equiv T\pmod{M_0}\). Because primes at most any row \(N+j\) are precisely those at most \(N\), this implies the stated congruences in every row. By the prime number theorem,
\[
 \log M_0=(\mu+o(1))\log T.
\]
For all the forms \(f_{j,c}(B)=R_j B+c\), no internal prime can be repeated: if \(p\le N/2\), then \(p^2\mid (N+j)!\), and if \(N/2<p\le N\), then \(p\mid(N+j)!\) and \(|c|\le C<N/2\).

### 3. Plant exact near-linear singleton witnesses without collateral contacts

For each bad label \((i,c)\), select a fresh prime \(q\in(2N,3N)\) which divides no difference
\[
 d R_i-c R_j\qquad ((j,d)\ne(i,c)).
\]
All such differences are nonzero: for \(i=j\), distinct shifts differ; for different rows, the ratio of the larger to smaller \(R\) is at least \(N+1>C\), whereas the ratio of absolute nonzero shifts is at most \(C\). Each difference has logarithmic size \(O((L+1)\log N)\), so at most \(O(L+1)\) prime factors in \((2N,3N)\). There are \(O(CL)\) other labels and at most \(O(CL)\) previously selected primes. Thus only \(O(C L^2) = o(N/\log N)\) primes are forbidden, while the prime number theorem gives \((1+o(1))N/\log N\) choices in the interval. This proves the greedy selection.

To prescribe exact depth \(h\ge2\) at its selected \(q\), require
\[
 R_i B+c\equiv q^h\pmod{q^{h+1}}.
\]
The linear coefficient is a unit modulo \(q\). Every other label's form is nonzero modulo \(q\) by the avoidance criterion. CRT combines these congruences and \(B\equiv T\pmod{M_0}\) into one seed class modulo
\[
 M=M_0\prod_{\text{bad labels}}q^{h+1}.
\]
Since \((h_*+1)CL=o(N)\), the added logarithmic modulus is \(o(N\log N)\). Hence \(\log M=(\mu+o(1))\log T\), and the seed class has \(H/M+O(1)\) candidates.

### 4. Eliminate every other square prime in every form

We sieve **all** \(O(CL)\) forms, including the planted ones; only the designated repeated prime of a bad form is exempted. Every other planted prime is already absent entirely in that form.

Set \(Y=T^{\theta-\delta/2}\). For primes \(N<p\le Y\) outside the planted set, \(p\nmid M R_j\). Thus one further square divisibility in a form bans one seed residue modulo \(p^2\) within the seed class. The proportion of candidates lost to the union is at most
\[
 O\left(CL\sum_{p>N}p^{-2}+CL\, YM/H\right)
 =O\left(CL/N+T^{-\delta/2+\mu+o(1)}\right)=o(1).
\]

Now fix one form. Its values are contained in \([X_j,X_j+R_jH]\), where \(X_j=T R_j+c\asymp T R_j\) and \(\log X_j=(1+o(1))\log T\) uniformly. The ratio \(R_jH/X_j^\theta\asymp R_j^{1-\theta}\ge1\), so this interval can be covered by \(O(R_jH/X_j^\theta)\) subintervals of lengths comparable to \(X_j^\theta\). Their left endpoints stay \(\asymp X_j\), and every prime \(p>Y\) exceeds \(X_j^{\theta-\delta}\) for large \(N\) because \(\log R_j=o(\log T)\). By the tail estimate in §1, the number of integer values anywhere in the form's containing interval having one such square divisor is
\[
 O(R_j H X_j^{-\delta}\log X_j).
\]
The map \(B\mapsto R_j B+c\) is injective, so this also bounds the number of seed candidates it can spoil, with no uniformity in progressions required from Pandey. Summing over forms and dividing by \(H/M\) gives at most
\[
 O(CL\,R_{\max} M T^{-\delta+o(1)})=T^{-\delta+\mu+o(1)}=o(1).
\]
At least one seed survives. This proves every GOOD form squarefree and every planted form free of any second repeated prime. The exact prescribed depth survives automatically by CRT.

### 5. Assemble blocks

Independently choose a surviving seed in every late block. Its perturbation at row \(n=N+j\) satisfies
\[
 0\le b_n-n!=R_j(B-T)\le R_j T^\theta=(n!)^{\theta+o(1)}.
\]
Thus the sequence is increasing for all large n, and the finitely many initial values can be taken equal to n!. Every recurrence inside a block is exact. The number of prime boundaries is \(\pi(X)+O(1)\); for cap boundaries, in each dyad \([x,2x]\), every full capped block has length \(\gg x^\alpha\), so their number is \(O(x^{1-\alpha})\). Summing dyads gives \(O(X^{1-\alpha})\). The exact recurrence thus fails on at most \(O(X/\log X)\) transitions.

All-bad and all-good prescriptions give the announced opposite squarefree outcomes. For a fixed nonsquarefree positive c, a prime square dividing c eventually divides b_n by the internal congruences, so the all-bad model does have property P on *all* positive shifts, not merely squarefree ones.

## Optional full prime-gap variant

If the cap is removed, prime gaps satisfy \(L=o(N)\) by the prime number theorem; set \(C=\lfloor\min(N^{1/4},\sqrt{N/L})\rfloor\), tending uniformly to infinity. Then \(CL=o(N)\), \(CL^2\ll N^3\) and in fact \(CL^2=o(N^{5/2})\). Choose planted primes instead in \((N^3,2N^3)\), which provides more than enough choices and adds the same \(O(CL\log N)\) logarithmic cost at fixed depth. The rest of the proof is unchanged. This gives exact recurrence on *every* prime-gap block, with possible resets only at prime indices, but the planted singleton heights are now cubic rather than near-linear.

The near-linear version is the sharper comparator for an intermediate actual square owner. Neither model is the canonical factorial sequence: the sparse resets carry all the uncontrolled arithmetic.

## 6. A substantially sparser reset set using the actual Wilson reflection marker

The prime-boundary partition was chosen to preserve all internal congruences without examining the actual row. Examining the ordinary **true factorial** contacts just above the row permits far fewer resets for nonunit shifts.

Fix \(0<\beta<1\), put \(\alpha=(1-\beta)/3\), and in the dyadic integer interval \([X,2X)\) use parameters \(C=\lfloor X^\beta\rfloor\) and \(L=\lfloor X^\alpha\rfloor\). Mark each prime \(p\in[X,2X)\) for which there exist a row \(n\in[X,p)\), \(0<p-n\le L\), and a signed squarefree shift \(0<|c|\le C\) satisfying the actual first-power contact \(p\mid n!+c\), **provided** the marker
\[
 c\,d!-(-1)^d,\qquad d=p-1-n,
\]
is nonzero. Indeed Wilson reflection gives \(n!\,d!\equiv(-1)^{d+1}\bmod p\), so every such marked prime divides the displayed marker. Its logarithmic absolute height is \(O((d+1)\log(2L)+\log(2C))\). For each \((d,c)\), there are therefore \(O(d+1)\) such primes in the dyad, since \(\log p\ge\log X\) and the parameters have polynomial height in \(X\). Summing over \(0\le d<L\) and the shift menu gives
\[
 \#\{\text{marked primes in }[X,2X)\}=O(C L^2).
\]
The sole zero markers for the signed unit shifts are \((c,d)=(+1,0),(-1,1)\); every nonunit shift has a nonzero marker.

Split the dyad at this marked set and at any additional boundaries needed to cap block lengths by \(L\). The number of blocks is
\[
 O(X/L+CL^2)=O(X^{(2+\beta)/3}).
\]
This uses the true factorial contacts only to decide a sparse partition, not to modify those contacts. For a block starting at \(N\) and with last row \(V\), keep the same seed \(B\), transfer products \(R_j\), and candidate interval as above, but enlarge the base modulus to
\[
 M_0=\prod_{p\le V}p^k.
\]
Since \(V-N\le L=o(N)\), its logarithmic height remains \((\mu+o(1))\log T\). Thus every form's actual factorial residue is preserved modulo \(p^k\) for all primes through the **last row** of its block, even those primes that enter partway through the block.

For every nonunit shift in the menu and row \(n\) of the block, no exterior prime \(n<p\le V\) divides the *true* \(n!+c\): any such prime would have been marked and started a new block, contradicted by the fact that both \(n<p\le V\) lie in the same block. Hence all these preserved exterior residues are harmless. If \(c=+1\) the only possible exception is \(p=n+1\) (and for \(c=-1\) it is \(p=n+2\)), since every other first-power contact would have nonzero marker. There is at most one exceptional exterior prime per unit-shift form.

For the nonunit shift menu, plant exact singleton bad witnesses and eliminate all other squares exactly as in §§3–4. The collision-avoidance condition \(CL^2=o(X/\log X)\) still holds, as \((2+\beta)/3<1\); the near-linear choice \(q\in(2N,3N)\) is above \(V\). All primes still requiring sieving are above \(V\), so are coprime to \(M_0 R_j\). The small-prime count is again \(O(CL/N+CLYM/H)=o(1)\). The large-prime argument is unchanged. Thus arbitrary prescriptions for **every fixed nonunit squarefree shift** remain achievable with this much sparser partition.

For an all-bad prescription that also includes the positive unit shift \(c=1\), use the following exception. In a row \(n\) for which the possible future prime \(p=n+1\le V\) is an actual square owner of \(n!+1\), retain its square by the base congruence; do **not** plant any new witness for that form, and exempt just this prime from the squarefree sieve. The preserved future prime is then the sole repeated prime (its exact depth need not be prescribed if it exceeds the retained precision). If there is no such square owner, plant the usual near-linear exact-depth witness. The same option applies to the signed endpoint \(c=-1,p=n+2\) if negative shifts are included. Thus the all-bad sequence has precisely one repeated exterior prime for **every** fixed positive squarefree shift, all at near-linear heights \(n<p\le3n(1+o(1))\); the positive unit shift may retain its original Wilson endpoint instead of a planted prime. Non-squarefree positive shifts are eventually bad internally, as before. The all-good sequence may prescribe every nonunit squarefree shift GOOD, leaving the positive unit shift unconstrained; already the fixed shift \(c=2\) gives failure of property P.

Summing the dyadic reset bounds gives \(O(X^{(2+\beta)/3})\) possible recurrence failures through \(X\) for fixed \(\beta>0\). To have a shift menu growing slowly and approach the limiting exponent, take instead \(C=\lfloor\log X\rfloor\), \(L=\lfloor(X/C)^{1/3}\rfloor\). The identical estimates use only \(CL=o(X)\), \(CL^2=o(X/\log X)\), \(L=o(X)\), and polynomial parameter heights, all of which hold. They give
\[
 \#\{n<X:b_{n+1}\ne(n+1)b_n\}=O(X^{2/3}(\log X)^{1/3})
]
after summing dyads, while every fixed nonunit shift is eventually in the menu.

Finally, if arbitrary GOOD/bad prescriptions at the two signed unit shifts are desired as well, mark in addition the primes with Wilson quotient \(W_p=((p-1)!+1)/p\equiv0\) or \(1\pmod p\): these are precisely the possible square contacts at the two degenerate endpoints (the signed identity follows by dividing \((p-1)!\equiv-1+pW_p\) by \(p-1\) modulo \(p^2\)). These extra marks make both endpoints harmless within blocks and add at most their actual count \(W_0(X)+W_1(X)\) to the reset bound (up to harmless dyadic-endpoint conventions). No sparsity of those two sets is assumed.

Consequently even with only \(X^{2/3+o(1)}\) recurrence failures, all internal prime congruences, and exact singleton bad owners at linear exterior heights, integer models exhibit opposite fixed-shift outcomes. This comparator leaves the true factorial sequence on which the resets are identically zero unresolved.


## 7. A logarithmic-reset version retaining all internal square data

There is a different, stronger recurrence trade-off if the newly entering primes need only retain their first two digits, rather than the full growing precision. Every prime at most the block start still retains precision \(k\sim\mu\log N\). Every prime entering later in that block has exact valuation one once it enters (for the true factorial and the comparator), and its internal two-digit congruence is preserved. No Wilson-prime exclusions or marked reset set are needed. The planted exact singleton primes in this version have quadratic-logarithmic exterior height.

Let \(g:[3,\infty)\to[2,\infty)\) be any slowly growing nondecreasing function with \(g(N)\to\infty\), \(g(N)=N^{o(1)}\) (for example \(g(N)=\log\log N\), or slower). Partition the rows into blocks with start \(N\) and length \(L=\max(1,\lfloor N/g(N)\rfloor)\), without splitting at intervening primes. Take \(C=\max(1,\lfloor\sqrt{g(N)}\rfloor)\). Then \(CL=o(N)\), \(L=o(N)\), and every fixed shift belongs to the menu eventually. Arbitrary prescriptions for every signed squarefree \(0<|c|\le C\), including both unit shifts, with exact bounded bad depths as in the original statement, are achievable by one seed per block. The sequence satisfies:
* \(0\le b_n-n!\le(n!)^{\theta+o(1)}\).
* For every prime \(p\le n\), \(b_n\equiv n!\pmod{p^2}\). For all \(p\le N\), the stronger congruence modulo \(p^{\lfloor\mu\log N\rfloor}\) holds; these old primes form \((1-o(1))\) of the primes at most \(n\), uniformly within the block.
* Every GOOD form is squarefree, every bad form has exactly one repeated prime of its prescribed depth in \((N^2(\log N)^2,\,2N^2(\log N)^2)\).
* The exact recurrence holds except at \(O(g(X)\log X)\) transitions through \(X\). Thus with \(g(N)=\log\log N\) there are \(O(\log X\log\log X)\) resets; any arbitrarily slowly diverging subpower factor over \(\log X\) is available.

Here is the change to the proof. Put \(V=N+L-1<2N\). For every prime \(N<p\le V\), impose \(B\equiv T\pmod p\), and choose its lift modulo \(p^2\) to avoid *all* exterior square contacts at earlier rows in this block. Indeed, for a row \(n=N+j<p\), \(p\nmid R_j\), so each form \(R_jB+c\) either already has nonzero residue modulo \(p\), or bans exactly one of the \(p\) possible second digits of \(B\). Across all rows and shifts there are \(O(CL)=o(N)<p\) bans. Hence one digit remains. This is an elementary finite choice, with no hypothesis on actual factorial residues. Once \(n\ge p\), the transfer \(R_j\) has \(v_p(R_j)=1\) because the whole block is below \(2N<2p\), and \(p\nmid T\). The first-digit congruence \(p\mid B-T\) thus ensures \(p^2\mid b_n-n!\), with the identical valuation one at \(p\). There is no internal repeated factor in any shifted form at such a prime because \(0<|c|\le C<N<p\).

The base CRT modulus is now
\[
 M_0=\prod_{p\le N}p^k\prod_{N<p\le V}p^2.
\]
Its logarithm is still \((\mu+o(1))\log T\); the added contribution is at most \(O(L\log N)=o(N\log N)\). By the prime number theorem \(\pi(V)-\pi(N)=o(\pi(N))\) since \(V/N\to1\).

Plant bad witnesses in \((N^2(\log N)^2,\,2N^2(\log N)^2)\), a quadratic-logarithmic band rather than the near-linear band. Each nonzero collision difference as in §3 has \(O(L+1)\) forbidden prime factors here. Thus \(O(CL^2)=O(N^2 C/g(N)^2)=o(N^2)\) primes are forbidden in the growing-menu version, and \(O(N^2)\) for the fixed finite menu below. The prime number theorem supplies \(\gg N^2\log N\) choices in either case. The modulus budget of fixed-depth planted witnesses is again \(O(CL\log N)=o(\log T)\). Every prime still requiring sieving is above \(V\) and outside the planted set, so coprime to \(R_j M\). Since \(\log R_{\max}=o(\log T)\), the unchanged §4 tail and small-prime arguments eliminate all other repeated factors in all forms.

In a dyad \([x,2x]\) each full block whose start lies in the dyad has length \(\gg x/g(2x)\). Thus it contributes \(O(g(2x))\) boundaries; alternatively, for all starts at most \(X\), the ratio grows by at least \(1+(2g(X))^{-1}\) at each boundary except finitely many small starts, giving directly \(O(g(X)\log X)\) blocks. This avoids any need for regularity of \(g\) across dyads.

### Optimal reset order for a fixed finite menu

If the shift menu is only a fixed finite set, use instead a fixed small constant relative block length \(L=\lfloor\varepsilon N\rfloor\). Choose \(\varepsilon>0\) sufficiently small depending on the menu, \(h_*\), and Pandey's constants, so in particular the total number of earlier digit bans is less than \(N/2\). The future-prime part of \(M_0\) still has logarithmic height \(O(N)=o(\log T)\), and the planted modulus adds at most \(A\varepsilon\log T+o(\log T)\) for a fixed constant \(A\) depending on the menu and depths. The transfer bound is \(\lo