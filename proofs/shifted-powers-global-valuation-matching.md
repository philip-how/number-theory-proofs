# Global allocation of large prime divisors for shifted powers

*AI-assisted proof note. The maximum-valuation matching uses the classical Subspace Theorem through Bugeaud–Corvaja–Zannier, not abc. The separate private exact-once assertion uses the independently checked abc bound. Neither result excludes a square divisor on a matched row.*

Fix multiplicatively independent integers \(a,b\ge2\). On the full prefix \(n\le N\) consider both signs \(a^n+b\) and \(a^n-b\), omitting finitely many small nonpositive values. There is one assignment of primes to all but \(o(N)\) labels, such that:
- the assigned primes are distinct;
- at the assigned row the prime attains its maximum valuation anywhere in the full signed prefix;
- all assigned primes exceed any prescribed \(Z=o(N\log N)\).

The same maximum-valuation allocation holds for a fixed menu \(\sigma_i b^{t_i}\) of distinct signed powers, with \(\sigma_i\in\{1,-1\}\), \(t_i\ge1\), across a block \(N\le n\le N+\eta N\) for any fixed \(\eta<1/(2\max_i t_i)\). Here the same prime threshold \(Z=o(N\log N)\) applies. The short relative width avoids exact resonances between different powers; the case of equal \(t_i\) and opposite signs does not require this restriction.

The proofs also give a single infinite matching on a density-one set of labels in the signed prefix problem, with primes exceeding any prescribed row-dependent threshold \(Z(n)=o(n\log n)\). Only the finite allocations, not the infinite matching, carry a maximum-valuation guarantee.

Under [the independently checked abc bound](https://math.mit.edu/~drew/abc/), on the same sets of labels we can instead require the assigned prime to occur to **exactly valuation one** at its row and to divide **no other value in the full set**, again losing only \(o(N)\) labels, now with any threshold \(Z=o(N^2)\). This concerns almost all labels in linear-length blocks, in contrast to the [earlier shorter-block, every-label assertion](dyadic-private-simple-primes-long-blocks.md).

## Valuation layers shared between rows

Write \(A_{n,i}=a^n+\sigma_i b^{t_i}>1\), ignoring primes dividing \(ab\); their total valuation at each row is bounded, because for \(p\mid a\) it eventually equals \(t_i v_p(b)\), while for \(p\mid b\), \(p\nmid a\) it is zero. For each remaining prime \(p\) and each \(k\ge1\), let \(M_{p,k}\) be the number of labels divisible by \(p^k\). A label realizing the maximum valuation of \(p\) (one chosen if tied) belongs to every nonempty level \(k\) for that prime. If we assign all of its mass to that label and discard its other copies, the total discarded logarithmic mass is exactly
\[
           E=\sum_{p\nmid ab}\sum_{k\ge1}(M_{p,k}-1)_+\log p .       \tag{1}
\]

Suppose a level is shared by at least two labels, and let \(d=\operatorname{ord}_{p^k}(a)\). From \(a^n\equiv-\sigma_i b^{t_i}\) and \(a^m\equiv-\sigma_j b^{t_j}\) modulo \(p^k\), one obtains
\[
                  a^{2(t_j n-t_i m)}\equiv1\pmod {p^k}.
\]
If \(t_i\ne t_j\), the block-width restriction makes \(t_jn-t_im\ne0\), and its absolute value is \(O_{\mathbf t}(N)\). If \(t_i=t_j\), distinct rows have \(a^{2(n-m)}\equiv1\pmod{p^k}\) and again \(d\ll N\). At an identical row with opposite signs and the same power, the only possible unomitted level is \(p^k=2\), for which \(d=1\). Thus in all cases with \(M_{p,k}\ge2\), \(d\le C N\) for a fixed \(C\). Within any one shift, the rows at this level form at most one residue class modulo \(d\). Hence \(M_{p,k}-1\ll_{\mathbf t}N/d\).

Let \(T\) be a common multiple of the \(t_i\), and put
\[
                G_d=\gcd(a^d-1,(b^{2T})^d-1).
\]
Any such level has \(p^k\mid G_d\). Indeed raising \(a^n\equiv-\sigma_i b^{t_i}\) to the even exponent \(2dT/t_i\) gives \(b^{2Td}\equiv1\pmod{p^k}\). For fixed \(d,p\), the number of levels \(k\) in question is at most \(v_p(G_d)\). Summing (1) over \(d\) therefore gives
\[
                    E\ll_{\mathbf t}N\sum_{d\le CN}\frac{\log G_d}{d}
                      =o(N^2).                                      \tag{2}
\]
The last step uses the [Bugeaud–Corvaja–Zannier theorem](https://doi.org/10.1007/s00209-002-0449-z): \(\log G_d=o(d)\), since \(a\) and \(b^{2T}\) are multiplicatively independent. The elementary level count is important here. Summing separate pairwise gcd budgets over all pairs would not yield (2).

## Matching and exact-once refinement

Each label with \(n\ge\epsilon N\) starts with total logarithmic prime mass \(\log A_{n,i}=(1+o(1))n\log a\). If it receives no prime in the maximum allocation, it discards all but the bounded excluded mass. For each fixed \(\epsilon>0\), (2) makes the number of such labels \(o(N)\). The earlier labels cost \(O(\epsilon N)\), so letting \(\epsilon\downarrow0\) proves that all but \(o(N)\) receive a prime. Since each prime was allocated to just one label, choose a recipient's prime to obtain the advertised matching. Deleting all allocated primes up to \(Z=o(N\log N)\) can knock out at most \(\pi(Z)=o(N)\) recipients. More precisely, with \(Z=AN\log N\) for fixed \(A>0\), the total loss is at most \((A+o(1))N\) labels by the prime number theorem.

For the exact-once refinement the checked abc inequality gives \(\log\operatorname{rad}(A_{n,i})=(1-o(1))n\log a\), since the radicals of \(a^n\) and \(\sigma_i b^{t_i}\) are fixed and the gcd of the summands is bounded. Therefore the logarithmic mass of primes of valuation exactly one is \((1-o(1))n\log a\), using the lower bound \(2\log\operatorname{rad}(A_{n,i})-\log A_{n,i}\) for that mass. For a prime shared by multiple labels, the total **first-layer** mass on all its labels is at most twice the discarded first-layer mass \((M_{p,1}-1)\log p\). By (2), almost every label retains positive exact-once mass after deleting all shared primes. Any prime from that mass is private in the full set and has valuation one; deleting primes through \(Z\) has the same cost as before.




Because each surviving simple prime is private, the total mass deleted by the threshold \(Z\) is at most \(\vartheta(Z)\ll Z\), not \(O(N)\pi(Z)\). Thus \(Z=o(N^2)\) still leaves almost every label with a private prime of valuation one. In particular, take any slowly increasing \(w(n)\to\infty\): for almost every \(n\), both signs have a prime of valuation one greater than \(n^2/w(n)\). Also, if every sufficiently late row of one sign had all its simple prime factors at most \(A n^2\), the private simple mass through \(N\), asymptotic to \((\log a)N^2/2\), would be at most \(\vartheta(A N^2)\sim A N^2\). Hence the limsup of the largest simple prime divided by \(n^2\) is at least \((\log a)/2\) for each sign. For the maximum over both signs at a given \(n\), the same argument gives \(\log a\).

## Least common multiple and infinite matching

Since (1) is exactly the difference between the sum of the term logarithms and the log of their least common multiple, up to \(O(N)\) from primes dividing \(ab\), formula (2) gives
\[
 \log\operatorname{lcm}_{n\le N,\ \sigma\in\{1,-1\}}(a^n+\sigma b)
                     \sim N^2\log a .
\]
For one sign alone the main constant is \((\log a)/2\). The finitely many nonpositive terms are omitted. This concerns multiplicatively independent \(a,b\); when the shift has absolute value \(1\), cyclotomic factors are shared systematically and the asymptotic is different, as in [Sanna's work](https://arxiv.org/abs/2103.07967).

For the unconditional infinite matching with threshold \(Z(n)\), on each finite prefix use the maximum of \(Z(n)\) up to that prefix, still \(o(N\log N)\). In the full countable graph, greedily retain each next label if all retained labels are still matchable. The finite transversal-matroid exchange property says that at each prefix the number retained equals that prefix's maximum matching size; it is therefore of density one. Each label has a finite prime neighborhood, so the finitely branching tree of matchings to the first retained labels has an infinite branch. This gives one injective assignment to the retained labels. For the abc-based simple-prime result and threshold \(n^2/w(n)\), instead allocate each prime to its **first occurrence** among the signed labels: every prime private in a prefix is already allocated to its row, so the finite estimates show that this fixed ownership rule covers a density-one set even at the larger threshold.

Private means private **within the stated finite set**, not absent from all future rows. A private simple prime does not forbid a different prime from appearing squared on the same row.


## Binary recurrences with independent Binet ratios

The maximum-allocation and lcm argument has a number-field version. Let \(u_n=A\alpha^n+B\beta^n\in\mathbb Z\), where \(A,B,\alpha,\beta\) are fixed nonzero algebraic numbers and \(\alpha/\beta\) and \(-B/A\) are multiplicatively independent. Exclude a finite set of rational primes containing the ramified primes and those below all nonunit places of these constants. Denote the part of \(|u_n|\) prime to this set by \(u_n^\circ\). On a nonexcluded prime \(p\), choose a place above \(p\) in the fixed field, and use there the multiplicative order of \(\alpha/\beta\) modulo the \(k\)-th ideal power. For rational integer \(u_n\) that place has the same valuation as \(p\), since \(p\) is unramified. If the level is repeated, its order \(d\le N\), and the place divides both \((\alpha/\beta)^d-1\) and \((-B/A)^d-1\) to depth at least \(k\). The [Corvaja–Zannier \(S\)-unit bound](https://arxiv.org/pdf/math/0311030), Corollary 1 and (1.3), bounds the logarithmic ideal gcd of these powers by \(o(d)\). Summing the repeated valuation levels gives
\[
 \log\operatorname{lcm}(u_1^\circ,\ldots,u_N^\circ)
     =\sum_{n\le N}\log u_n^\circ -o(N^2).
\]
This statement concerns the prime-to-fixed-support part, not all \(u_n\) if a fixed prime contributes linear valuation. If \(\log u_n^\circ\gg n\) outside \(o(N)\) rows through \(N\), the same proof gives a maximum-valuation matching from the nonexcluded primes. This differs from the divisibility-sequence case, and from the fixed-width lcm asymptotic in [Bousla](https://arxiv.org/abs/2011.03858).


## Full-prefix lcm for commensurate shift menus

When \((a,b)=1\), the exact-resonance obstruction for a menu \(\sigma_i b^{t_i}\) can be evaluated rather than avoided. The following gives a rational leading constant for the lcm of the entire menu through \(N\), with no width restriction. For each \(v\) dividing at least one \(t_i\), put \(g_i=t_i/v\) when \(v\mid t_i\), and define
\[
 \mathcal D_i(g)=
 \begin{cases}
   \{d:d\mid g\},&\sigma_i=-1,\\
   \{d:d\mid 2g,\ d\nmid g\},&\sigma_i=+1.
 \end{cases}
\]
Then
\[
 \log\operatorname{lcm}_{n\le N,i}(a^n+\sigma_i b^{t_i})
 \ \sim\ \frac{N^2\log a}{2}
       \sum_v\frac{\varphi(v)}{v}
          \sum_d\varphi(d)
              \left(\max_{\substack{i:\ v\mid t_i\\d\in\mathcal D_i(g_i)}}\frac{v}{t_i}\right)^2 .
\]
Omit nonpositive initial terms and empty maxima; both sums are finite.

Group labels by the reduced ray \(n/t_i=u/v\), with \((u,v)=1\). Within one ray the values are \((a^u)^{g_i}+\sigma_i(b^v)^{g_i}\); the \(i\)-th label is present precisely when \(u\le vN/t_i\). Its factors are the homogeneous cyclotomic values indexed by \(\mathcal D_i(g_i)\). Distinct such cyclotomic forms evaluated at the coprime pair \((a^u,b^v)\) have gcd bounded by a constant depending only on their indices: dehomogenized Bézout identities give divisibility by a fixed resultant times a power of the denominator, and primes of that denominator do not divide these monic values. Thus the log lcm within a ray is the sum of the logarithms of its distinct layers, with \(O_{\mathbf t}(1)\) error. As \(v,d\) are bounded, each layer has logarithm \(u\varphi(d)\log a+O_{a,b,\mathbf t}(1)\).

For overlap **across rays**, replace \(M_{p,k}\) in (1) by the number of rays having that level. If two different rays have it, the relation \(t_jn-t_im\ne0\) holds, hence \(d\ll N\) and the same \(G_d\) estimate applies. The number of rays is bounded by the number of labels, so the previous \(O(N/d)\) bound still holds for a repeated level. The loss from taking the lcm across rays rather than multiplying their individual lcms is therefore \(o(N^2)\). For each \(v,d\), the surviving reduced numerators \(u\) range up to \(N\max_i(v/t_i)\) over the indicated indices. Summing \(u\) over this range with \((u,v)=1\) gives the displayed formula. Its use of an exact union of layers is confined to each resonant ray; the overlap across rays is arithmetic and is controlled by the \(S\)-unit input.

With checked abc, almost every present canonical layer in this description also has an exact-once prime private to that layer among all canonical layers through \(N\). The radical defect of a layer is bounded by that of a parent value, \(o(u)\), so it has simple-prime logarithmic mass \(u\varphi(d)\log a-o(u)\). Same-ray layer gcds cost only \(O(N)\) shared first-layer mass by the resultant bound. Cross-ray first-layer overlap is \(o(N^2)\) as above. This gives the claim for the \(\gg\epsilon N\) numerator range, then for almost all layers by letting \(\epsilon\) go to zero. It is a statement for layer labels; different original values can draw on the same layer.
