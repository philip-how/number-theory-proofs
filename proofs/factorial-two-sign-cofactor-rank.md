# Squareclass multiplicity and rank for actual shifted-factorial square divisors

*AI-assisted proof note.* Partial result for the factorial test in [Erdős #1102](https://www.erdosproblems.com/1102). This does not establish that a fixed shifted factorial has infinitely many squarefree values.

Write \(\operatorname{sf}(m)\) for the positive squarefree part of \(m>0\). Fix a nonzero integer \(c\), put \(F=n!\) and \(s=\operatorname{sgn}(c)\). Call a prime \(p>n\) an owner if \(p^2\mid F+c\). For any owner and integer \(0<d<p\) with \(A=p^2-d^2\mid F\), define
\[
 Q=\frac{F+c}{|c|p^2},\qquad M_{p,d}=\frac{d^2Q-s}{A}.
\]
For \(p\le n^B\) with \(B\) fixed, these are positive integers for sufficiently large \(n\): \(p\nmid c\); and \(v_\ell(F)\gg_c n\) at each prime dividing \(c\), whereas \(v_\ell(A)=O_B(\log n)\), so \(|c|A\mid F\). Since \(\gcd(p,A)=1\), the identity
\[
 p^2 A M_{p,d}=d^2 F/|c|-s A
 \quad\text{or equivalently}\quad
 p^2 M_{p,d}=d^2 F/(|c|A)-s                                      \tag{1}
\]
proves integrality, and the original formula proves positivity.

**Theorem.** For all sufficiently large \(n\), the following hold for either sign of \(c\). All ranks are over \(\mathbb F_2\), in prime parity coordinates above \(n\).

1. For fixed \(B>1\), each squareclass, including the square class, occurs among all pairs \((p,d)\) on this row with \(p\le n^B\) at most
   \[
   \frac{\log n-1}{\log 2}+o_{B,c}(1)
   \]
   times.
2. For each fixed \(1<\beta<\sqrt e\), every owner \(n<p\le n^\beta\) gives \(\gg_{\beta,c} n\) transforms with pairwise disjoint, nonempty supports, and hence this much rank. For every fixed \(J>0\), the version \(n<p\le n^{\sqrt e}/(\log n)^J\) gives \(\gg_{J,c}n\log\log n/\log n\) such transforms.
3. For every fixed \(1<\beta<2\), every owner \(n<p\le n^\beta\) gives rank \(\gg_{\beta,c} n^2/p\). More precisely, an arithmetic progression of \(\gg n^2/p\) choices yields rank at least half after deleting \(o(n^2/p)\) choices. Using the [earlier signed kernel bound](factorial-automatic-transformed-cofactors.md), at least the fraction \(k/(k+1)\) survives in rank if the integer \(k\ge1\) satisfies \((k-1)\beta<4\sqrt e\); in particular, take \(k=4\).
4. Across a full dyad of factorial indices, each fixed squareclass occurs only \(O_{B,c}((\log X)^2)\) times among all eligible triples \((n,p,d)\), uniformly in the class.
5. If two distinct owners lie in the range of (2), the union of their disjoint-support families has rank at least three quarters of the total number retained, again using the earlier signed kernel bound. None of the conclusions requires an exact prime-power depth or an extra residue condition on \(p\).

## Repetition bound from factorial valuation weights

The sign-vector method adapts the earlier [weighted count of squares near factorials](factorial-squares-polylogarithmic-count.md) to the transforms of actual owners.

Suppose \(m\) selected transforms have the same squarefree part \(D\). Write \(M_i=D t_i^2\), \(x_i=p_i t_i>0\), and \(A_i=p_i^2-d_i^2\). By (1),
\[
 D x_i^2\equiv-s\pmod {F/(|c|A_i)},\qquad
 |x_i|\ll_c \sqrt F\, n^B .
\]
These positive \(x_i\) are distinct. In fact \(x_i=x_j\) implies \(d_i^2/A_i=d_j^2/A_j\), or \(d_i/p_i=d_j/p_j\); the fractions are reduced because the denominators are prime and \(0<d_i<p_i\).

For each prime \(\ell\le n\) let \(w_\ell=v_\ell(F)\log\ell\). For an odd \(\ell\), assign each root a sign relative modulo \(\ell\) to a root of maximal positive depth, meaning maximal \(v_\ell(F/(|c|A_i))\). If this valuation is positive then \(\ell\nmid D x_i\), and the sign exists and is unique. At depth zero use an arbitrary sign. At \(2\), use the sign modulo \(4\), for instance relative to \(1\). All roots here are odd, because \(v_2(F/(|c|A_i))\gg n\). Negate each \(x_i\) if necessary so they are all \(1\bmod 4\), then assign their signs at all primes. This changes neither their sizes nor congruences.

For an odd prime, if two positive depths have minimum \(E\), then \(\ell^E\mid(x_i-x_j)(x_i+x_j)\). The sign determines which factor gets the full power: the difference for agreement, the sum for disagreement. At \(2\), the other factor has valuation exactly one when the common depth is at least three. The total weight lost in lowering every prime to its minimum depth for the pair is at most \(\log(|c| A_i A_j)\); at \(2\) allow one further \(\log 2\). In particular the sum of \(w_\ell\) over *agreeing* coordinates is bounded by
\[
 \log |x_i-x_j|+\log(|c| A_i A_j)+\log 2
 \le \tfrac12\log F+O_{B,c}(\log n).
\]
The disagreeing sum has the same upper bound with \(x_i+x_j\) instead. Neither number vanishes because the \(x_i\) have distinct absolute values. The two sums add to \(\log F\).

Let \(v_i\) be the vector of assigned signs weighted by \(\sqrt{w_\ell}\). Then \(\|v_i\|^2=\log F\) and \(|\langle v_i,v_j\rangle|=O_{B,c}(\log n)\) for \(i\ne j\). The common \(2\)-coordinate gives
\[
 m^2 v_2(F)\log 2
 \le \left\|\sum_i v_i\right\|^2
 \le m\log F+O_{B,c}(m^2\log n).
\]
Use \(v_2(F)=n+O(\log n)\) and \(\log F=n\log n-n+O(\log n)\), proving (1) of the theorem.

## A linear-size disjoint-support family

Take \(U,V>0\) integral with \(U+V=p\), both in the reflection-invariant interval \(I=[p/2-n/6,p/2+n/6]\), and both with every prime factor at most \(y=n/2\). Then \(d=|U-V|\) is odd, \(0<d\le n/3\), and \(A=4UV\). Moreover \(\gcd(U,V)=1\). For a prime \(\ell\le n/(C\log n)\), with \(C\) a sufficiently large constant, \(\lfloor n/\ell\rfloor>v_\ell(|c|A)\) by the polynomial bound on \(A\). For larger primes dividing \(A\), \(\ell^2>\max(U,V)\) since \(p\le n^\beta\) for some fixed \(\beta<2\), and \(\ell\) divides only one of \(U,V\). Such primes are at most \(n/2\), so \(v_\ell(F)\ge2>v_\ell(|c|A)\). Primes between \(n/2\) and \(n\) do not divide \(|c|A\). Thus the quotient \(F/(|c|A)\) is divisible by all primes at most \(n\), and (1) makes \(M_{p,d}\) divisible by none of them.

To count these choices, if \(p<3n/2\), all but \(O(n/\log n)\) integers in \(I\) have prime factors at most \(y\): the only exceptions here are primes larger than \(y\). Otherwise write \(I=[x,x+h]\) up to endpoints, \(x=p/2-n/6\ge y\) and \(h=n/3\le x\). Choose \(17/30<\theta<1/\sqrt e\). Throughout the specified \(p\)-range, \(h\ge x^\theta\) for large \(n\), so [Younis, Theorem 1.1](https://arxiv.org/abs/2409.05761), applies with \(y=n/2\). The proportion of \(y\)-smooth integers in \(I\) is \(1-\log(\log x/\log y)+O(1/\log n)\) uniformly: since \(y\le x<y^2\) for large \(n\), the count up to \(x\) of integers with a prime factor \(>y\) is exactly \(\sum_{y<\ell\le x}\lfloor x/\ell\rfloor\), over primes \(\ell\); use the classical prime reciprocal estimate, with total floor error \(O(x/\log x)\). For \(p\le n^\beta\), the resulting smooth proportion exceeds \(1/2\) by a fixed positive margin. If \(p\le n^{\sqrt e}/(\log n)^J\), the margin is \(\gg_J\log\log n/\log n\), since \(\log x/\log y\le \sqrt e-(J+o(1))\log\log n/\log n\). By reflection, the same proportion works for \(V\); taking the intersection gives respectively \(\gg_\beta n\) or \(\gg_J n\log\log n/\log n\) choices of \(U\). The map to \(d\) is exactly two-to-one.

For distinct \(d,e\) at the same \(p\), the original definition yields \(\gcd(M_{p,d},M_{p,e})\mid d^2-e^2\): multiply by \(A\) in both congruences and subtract, using \(\gcd(M_{p,d},Q)=1\). Both factors \(d-e,d+e\) have absolute value below \(n\) in this family. The transforms are therefore pairwise coprime. Remove the at most \(O(\log n)\) squares from part (1). Each remaining parity support is nonempty and disjoint from the others, proving part (2).

## A progression up to the almost-quadratic scale

For \(a\) in the integer interval \([n/2,n]\), write \(p=ab+r\), \(b=\lfloor p/a\rfloor\), \(0<r<a\). The remainders are nonzero since \(p>n\) is prime. The quotient is monotone with \(O(p/n)\) runs, so one constant-\(b\) run has length \(\gg n^2/p\), and \(b=O(n^{\beta-1})\). Pass to a contiguous segment of at least half this length on which \(2ab-p\) has constant sign. This produces distinct \(d=|2ab-p|\) in an arithmetic progression of step magnitude \(2b\), with \(A=4bar\).

For \(\ell\le n/(C\log n)\), use the preceding factorial depth argument. For larger \(\ell\), \(\ell\) does not divide \(4b|c|\); it cannot divide both \(a,r\) since \(p=ab+r\), and \(\ell^2>n\ge a,r\). Thus the only primes \(\ell\le n\) that could divide both \(M_{p,d}\) and \(F\) are \(a\) or \(r\) themselves when prime and above \(n/2\). Delete those choices. From a segment of \(K\gg n^2/p\) terms, the [Montgomery–Vaughan Brun–Titchmarsh bound](https://doi.org/10.1112/S0025579300004708) deletes \(O(K/\log K)\) for \(a\) and \(O(Kb/(\varphi(b)\log K))\) for \(r\). The latter count is for a unit progression modulo \(b\) of ambient length \(bK\), since \(b<p\) and \(p\) is prime. These are \(o(K)\) for fixed \(\beta<2\). The survivors have no prime factors at most \(n\); remove \(O(\log n)=o(K)\) squares by part (1).

For any prime \(\ell>n\) dividing two surviving transforms, the common-divisor identity forces \(d_i\equiv\pm d_j\bmod\ell\). The \(d\) residues are distinct because the step has magnitude \(2b\), invertible modulo \(\ell\), and the index range has length less than \(\ell\). More generally, \(\ell\mid M_{p,d}\) gives \(d^2Q\equiv s\bmod\ell\), so a coordinate can occur in at most two rows. Connect rows when a parity coordinate occurs in both, and call coordinates in only one row singletons. A left-kernel vector is constant on every connected component and zero on components with a singleton. Hence components of size \(h\) contribute rank \(h\) if they have a singleton, and \(h-1\) otherwise. Every size-one component has a singleton; this gives rank at least half.

For the stronger bound use the earlier signed theorem: every nonsquare transform here has \(\operatorname{sf}(M_{p,d})>n^\eta\) eventually for any fixed \(\eta<4\sqrt e\). A shared prime divides \(d_i+d_j<2p\), since it does not divide \(d_i-d_j\). Each pair shares at most one prime \(>n\) because \(2p<n^2\). If \((k-1)\beta<\eta\), no row can have fewer than \(k\) parity primes, each \(<2p\), in a component with no singleton. Such a component therefore has at least \(k+1\) vertices. This proves the stronger fraction in part (3).

## Two different owners

For distinct primes \(p,p'\) and offsets \(d,e\), (1) gives
\[
 \gcd(M_{p,d},M_{p',e})\ \mid\
 d^2(p'^2-e^2)-e^2(p^2-d^2)=d^2p'^2-e^2p^2.
\]
The determinant is nonzero by the reduced fractions argument above. In two families from part (2) it has absolute size \(O(n^{2+2\sqrt e})\). This is less than \(n^\eta\) for some \(\eta<4\sqrt e\), so by the earlier kernel bound two retained squareclasses from opposite families cannot be equal. Within each family the supports are disjoint, so coordinates have weight at most two across the union and the corresponding graph is bipartite. A component without a singleton has minimum degree at least two: if a row has only one neighbor, its entire squarefree part divides the corresponding cross-owner determinant, contradicting the same bound. Its size is at least four. The same rank count gives the stated three-quarter fraction.

## Uniform multiplicity across factorial indices

Fix \(B>1\) and \(c\ne0\). For **any** positive squarefree \(D\), possibly depending on \(X\), the number of triples \((n,p,d)\) over the whole dyad \(X\le n\le 2X\), \(n<p\le n^B\), with \(p\) an owner, \(p^2-d^2\mid n!\), \(0<d<p\) and \(\operatorname{sf}(M_{p,d})=D\), is \(O_{B,c}((\log X)^2)\). In particular almost every row has no square transform at any such owner.

To prove this, divide the dyad into blocks of consecutive rows \(N\le n\le N+H\), choosing \(H=\lfloor X/(10\log(2X))\rfloor\). In the sign-vector proof put \(F_0=N!\) and use weights \(v_\ell(F_0)\log\ell\), only at primes \(\ell\le N\). The drop in depth for a pair is again at most \(\log(|c| A_i A_j)+\log 2\), because each \(n_i!\) is divisible by \(F_0\). The root size is at most \(\sqrt{(N+H)!}\,(2X)^{O_B(1)}\). Thus for roots of distinct magnitude each signed inner product has absolute value at most
\[
 \log((N+H)!/N!)+O_{B,c}(\log X)
 \le H\log(2X)+O_{B,c}(\log X).
\]
The common \(2\)-coordinate has weight \(v_2(N!)\log 2\ge X\log 2-O(\log X)\). Its quadratic contribution therefore exceeds the bound on the off-diagonal coefficient by \(\gg X\). The previous norm comparison bounds the number of distinct roots in this block by \(O_{B,c}(\log X)\).

If two labels have equal root magnitude, (1) gives
\[
 n_j!/n_i!=\frac{d_i^2 A_j}{d_j^2 A_i}
 \quad (n_i\le n_j).
\]
The right side is at most \((2X)^{4B}\), whereas the left side is at least \(X^{n_j-n_i}\). Hence all labels for a single root span \(O_B(1)\) rows, with at most one label per row by the reduced fractions argument. There are \(O(\log X)\) blocks. This gives the asserted uniform dyadic bound and involves no restriction on the size of \(D\).

### Extending the squareclass count to exponential prime sizes

There is an \(\varepsilon_c>0\) such that, on \(X\le n\le2X\), the same squareclass multiplicity is \(O_c(\sqrt X(\log X)^2)\) for all owners \(n<p\le \exp(\varepsilon_c X)\) and all \(0<d<p\) with \(A\mid n!\). This is uniform in the specified squareclass. In particular the count of rows having a principal transform remains of density zero even in this longer range, **provided there is an admissible \(d\)**. The theorem does not manufacture \(d\) beyond the ranges constructed above.

Choose \(\varepsilon_c\) sufficiently small that \(\log A\le 2\varepsilon_c X\) again gives \(|c|A\mid n!\): at every fixed prime \(\ell\mid c\), compare the loss \(2\varepsilon_c X/\log \ell+v_\ell(c)\) with \(v_\ell(n!)\ge\lfloor X/\ell\rfloor\). The same choice ensures large common depth at \(2\). In a block \(N\le n\le N+H\) as above, put \(w_\ell=v_\ell(N!)\log\ell\). The bound \(|x_i|\ll_c\sqrt{(N+H)!}\exp(\varepsilon_c X)\) follows from (1). A pair loses at most \(\log(|c|A_i A_j)+\log2\le4\varepsilon_c X+O_c(1)\) in depth weights. Thus each inner product for distinct root magnitudes has absolute value at most
\[
 H\log(2X)+10\varepsilon_c X+O_c(1).
\]
Make \(10\varepsilon_c+1/10<\log2\), so the same common \(2\)-coordinate argument bounds the number of distinct root magnitudes by \(O_c(\log X)\) in the block.

To count the labels for one fixed root magnitude, group owners by \(L\le\log p<2L\), where \(L\) runs through \(2^j\log X\). The equality of magnitudes forces \(n_j!/n_i!=d_i^2 A_j/(d_j^2 A_i)\le e^{8L}\) for any two rows \(n_i\le n_j\) in that group. Thus all its labels span \(O(L/\log X)\) rows, with at most one label per row. There are also only \(O(X\log X/L)\) different primes \(p\) in the group, as each divides the same nonzero integer \(x_i\) whose log size is \(O(X\log X)\). For a prime occurring in two rows \(n_i<n_j\), \(p^2\) divides \(n_j!/n_i!-1\): both factorials are \(-c\) modulo \(p^2\), and \(p>n_i\) makes \(n_i!\) invertible. Hence the distance between any two rows with that prime is at least \(2L/\log(2X)\), and each prime can appear only \(O(1)\) times in the group's full span. The multiplicity for a group is therefore
\[
 O\!\left(\min\left\{\frac{L}{\log X},\frac{X\log X}{L}\right\}\right).
\]
Summing over geometric \(L\) gives \(O(\sqrt X)\) labels per distinct root magnitude. Multiply by \(O_c(\log X)\) roots per block and \(O(\log X)\) blocks to obtain the claimed bound.

### All actual prime-power depths at once

The squareclass multiplicity arguments extend to every depth \(r\ge2\) simultaneously, although the dense families of admissible \(d\)'s above were constructed at depth two. Assume \(p>n\) prime, \(p^r\mid F+c\), \(0<d<p\), and \(A=p^r-d^r\mid F\). Count the squareclasses of the positive integer
\[
 Z=p^r M=\frac{d^r F}{|c|A}-s.
\]
Here \(|c|A\mid F\) for polynomially bounded \(p^r\) and, with a sufficiently small fixed \(\varepsilon_c\), for \(p^r\le\exp(\varepsilon_c X)\) on \(X\le n\le2X\), by the same depth argument at primes dividing \(c\). Also \(M=(d^r (F+c)/(|c|p^r)-s)/A\) is integral. When \(r\) is even this counts the squareclass of \(M\); when \(r\) is odd it counts the squareclass of \(pM\).

For fixed \(B\), each specified squareclass occurs among all labels \((n,p,r,d)\) with \(p^r\le n^B\) at most \(O_{B,c}((\log X)^2)\) times on \(X\le n\le2X\). For \(p^r\le\exp(\varepsilon_c X)\) the count is \(O_c(\sqrt X(\log X)^2)\). To check this, write \(Z=D x^2\) as before. The signs, weights, pairwise depth loss, and bounds on the size of \(x\) are unchanged on replacing the bounds on \(p\) by bounds on \(p^r\). In a fixed row, equality of the positive \(x\)'s forces \((d/p)^r=(e/q)^t\). These reduced rational powers have denominators \(p^r\) and \(q^t\); their equality implies \(p=q,r=t,d=e\). On different rows, equality of magnitude gives \(n_j!/n_i!=d_i^{r_i}A_j/(d_j^{r_j}A_i)\), again bounding the row span by \(O_B(1)\) in the polynomial range. In the exponential range group instead by \(L\le\log(p^r)<2L\), where \(L\) doubles starting at \(\log X\). The same span estimate is \(O(L/\log X)\); for two occurrences of the same prime \(p\), the depth minimum gives \(p^{\min(r_i,r_j)}\mid n_j!/n_i!-1\), hence separation at least \(L/\log(2X)\). Distinct prime owners each contribute at least \(\lfloor r/2\rfloor\log p\ge (\log(p^r))/3\) to \(\log x\), because \(p^r\mid D x^2\). The same per-group multiplicity bound and geometric summation now apply.

The rank conclusions describe the cofactors **if an owner exists**. They do not exclude unrestricted isolated owners.
