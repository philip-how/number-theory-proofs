# All-height clearance in quadratic-root corridors

*Unconditional, AI-assisted proof note. Independently AI-audited. This strengthens the [linear-height algebraic-root corridor bound](factorial-p2-collision-census.md) for certain individual prime-square divisors of a fixed shifted factorial. Erdős #1102 remains open.*

## Statement

Fix a nonconstant integer polynomial Q(T), a fixed positive integer c, and 0<ε<1/3. For prime p and integer n, call (n,p) a Q-conditioned square owner if p>n, p² divides n!+c, and some least nonnegative root r of Q modulo p satisfies |n−r|≤n^{1/3−ε}. All constants may depend on Q,c,ε.

1. For any Q and fixed C>1, the rows n with such an owner n<p≤Cn have natural density zero. More generally, on n∈[N,2N], width H=o(N^{1/3}(log N)^{2/3}) is allowed.
2. If Q is irreducible quadratic, with arbitrary nonzero leading coefficient, rows with no Q-conditioned square owner at any prime height have positive lower natural density.
3. If Q is irreducible of degree d≥2 and η>0, rows with NO Q-conditioned square owner p≥n^{d−1+η} have positive lower natural density. If p≥n^{d−o(1)} (specified fixed function exponent tending to d), these rows have density one. For d≥2, the top-degree dyadic band p∼N^d admits width H=o(N^{1/3}(log N)^{2/3}).

## Pair resultant bound

Suppose a fixed canonical root r∈[0,p−1] has two actual owners at r+a<r+b, |a|,|b|≤H, p>both rows. Then
 F_{a,b}(r)=prod_{j=a+1}^{b}(r+j)−1≡0 mod p²,
because factorials both congruent −c mod p² and p∤c for all sufficiently large rows. Put ℓ=b−a>0.

Only finitely many integer intervals (a,b) are resonant, meaning F_{a,b} has a common complex root α with Q. Indeed for fixed α, choose fixed core |j|≤K outside which |α+j|≥2. A product of factors α+j equal to 1 cannot contain a zero. The product of min(1,|α+j|) over nonzero core factors is a fixed positive constant μ. If any outside j occurs with |α+j|>1/μ, the entire product magnitude exceeds 1. Thus every participating integer j lies in a fixed bounded range, and only finitely many intervals can resonate. Finite union over all roots of Q.

For nonresonant pairs, R_{a,b}=Res(Q,F_{a,b}) is a nonzero integer. If p divides both Q(r) and F_{a,b}(r), then p|R_{a,b}. Product over complex roots of Q shows
 log |R_{a,b}| ≪_Q ℓ log(H+2)
for |a|,|b|≤H, including leading coefficient contribution. Across primes p≥P0 tending to infinity, the number of p dividing R is ≤log|R|/logP0; each p has at most deg Q distinct roots modulo p outside finitely many coefficient primes. Consequently total nonresonant pair count over all root neighbourhoods and all p≥P0 with gap ℓ≤L is
 ≪_Q H L² log(H+2)/logP0.
In particular L=2H gives O(H³ log(H+2)/logP0). This sums divisibility across ALL primes at once, not one dyadic band at a time. Repeated primes/root overlaps only enlarge the upper count; each actual row counted at least once if an owner exists.

For a family with K root occurrences (pairs p,r) and p≥P0, each neighbourhood has fibre size m of target owner rows. Except for finitely many possible resonant offset pairs per root, every pair is counted by the nonresonant bound. More precisely if R0 is the total number of resonant offset pairs, then when m≥M≥8(R0+1), at least constant*m adjacent pairs have gap ≤L=ceil(8H/M), by summing all neighbour gaps ≤2H and discarding at most R0 resonances. Hence
 Σ_{m≥M} m ≪ H³ log(H+2)/(M² logP0).
The small fibres contribute ≤M K. For p∼N and H polynomial in N, choose M=max(8(R0+1),ceil(H(logN/N)^{1/3})), K≪_Q N/logN (root count bounded by deg Q per prime). This gives O_Q(N/logN+H N^{2/3}/(logN)^{2/3}) contacts. Thus part1 dyadic and summed follows. More generally when K≪N/logN and logP0≫logN, same bound holds irrespective of upper prime height.

## Base-one at high prime heights

We need to remove (rather than merely allow finitely many) resonant pairs to use a positive fraction bound on root occurrences. The consecutive product polynomial P_h(T)=∏_{j=1}^h(T+j) has simple distinct real roots. Its derivative has exactly one root in each adjacent-root interval, no others, and an extremum of maximal absolute magnitude on that interval.

P_h−1 is separable for all h. For h≥5, at midpoint −j−1/2 the magnitude is A_j A_{h−j}, where A_k=∏_{i=1}^k(i−1/2). This is minimized by balanced j because A_{k+1}/A_k increases with k. The balanced minimum is nondecreasing for h≥5 and at h=5 equals A2 A3=45/32>1. Thus every critical value has magnitude>1. For h=4, only positive critical interval is central j=2; symmetry puts maximum at midpoint, magnitude9/16<1. For h=3 centered cubic y³−y has positive max2/(3√3)<1. For h=2 critical value negative, h=1 derivative constant. Hence no repeated +1 root. Translation preserves separability.

Now let Q irreducible and a,b one of finitely many resonant pairs. Since Q divides F_{a,b} over Q and F separable, write F=QG with G∈Q[T], gcd(Q,G)=1. Clear denominators, omit primes dividing them or the nonzero resultant with G. If p|Q(r) and p²|F(r), then p∤G(r), so p²|Q(r). Therefore at any prime height with p²>|Q(r)|>0, resonant pairs cannot be actual owner pairs (for sufficiently large p). This proves base-one without classifying length2/3 etc, for nonmonic as well as monic and all discriminants. For arbitrary Q one could factor, but irreducible is sufficient here.

## Aggregate root capacity for irreducible quadratics

Teräväinen, On the Liouville function at polynomial arguments, Definition 2.8 and Proposition 2.10 (published AJM [published AJM article, p. 5](https://preprint.press.jhu.edu/ajm/sites/default/files/AJM-teravainen-FINAL.pdf)), proves that a quadratic P∈Z[x] with positive leading coefficient has property S: some η0>0 satisfies
 liminf_{x→∞} x^{-1} #{n≤x: n≡b mod q, P(n) is n-smooth} ≥η0/q
for all fixed positive q,b. Take q=b=1. Thus for Q quadratic (replace −Q if leading negative) some δ>0 gives at least δ X n-smooth values for all large X. The proof sketch on printed pp. 27–28 cites Harman's quadratic smooth-value sieve and its extension to n²−D, then uses 4aP(n)=(2an+b)²−Δ. We rely only on stated published proposition, not a stronger exponent claim.

Fix X large, discard n<X^γ, e.g. γ=1/2, o(X) rows. Put H=X^{1/3−ε}, so canonical root r≥n−H≥X^γ/2 and r≤X+H; p>n≥X^γ. For irreducible Q, Q(r)≠0. Choose fixed C_Q large enough that p>C_Q n implies p>2 sqrt(|Q(r)|) for these r (since r/n→1 and leading coefficient fixed). Low primes n<p≤C_Q n already produce o(X) contacts by part1. In high band, p²>|Q(r)|. Also for each r there is at most one prime p>C_Q(r−H) dividing Q(r), since product of two exceeds |Q(r)|. This is the reason nonmonic quadratic causes no issue: we do NOT claim uniqueness for all p>r, only high p beyond fixed linear cutoff.

High-band root occurrences (p,r) with r≤X+H are at most the r with a prime factor p>r (canonical r<p). By property S these number ≤(1−δ)(X+H)+o(X). Thus K≤(1−δ)X+o(X). All resonant pairs impossible by high-height base-one. Aggregate the nonresonant bound with L=2H, P0=X^γ, over all primes through O_Q(X²): O(H³ log(H+2)/log X)=o(X), since H=X^{1/3−ε}. No summing over p bands. Each root neighbourhood contributes at most one plus number of actual pairs; hence total high-band contacts ≤(1−δ)X+o(X). Adding discarded and linear-band o(X), at least δX−o(X) rows have no conditioned owner at any prime height. This proves part2.

## Higher-degree high-prime band

Dartyge–Martin–Tenenbaum, Polynomial values free of large prime factors (2001), Theorem 1.1, [primary paper, p. 113](https://personal.math.ubc.ca/~gerg/papers/downloads/PVFLPF.pdf), proves positive proportion of X^ {d−1+σ}-smooth values of any irreducible degree d polynomial, for each fixed σ>0. Translate to r-relative bound: take σ=η/8 and discard r<X^{(d−1+η/8)/(d−1+η/4)}, which is o(X); remaining smooth values satisfy P⁺(|Q(r)|)≤r^{d−1+η/4}. Thus some δ_Q,η>0 lower density r with this smoothness. For p≥n^{d−1+η}, n≥X^γ and |r−n|≤H=o(n), we have p≥r^{d−1+η/2} for large X; this exceeds sqrt(|Q(r)|) by a power, and any two such primes' product exceeds |Q(r)|. Therefore each root r yields at most one high prime and no resonant pair is actual. Root candidates ≤(1−δ)X+o. Same aggregate nonresonant pair bound and base-one give positive lower density clearance.

Top degree density-one: Martin, Lower bounds for the number of smooth values of a polynomial, Proposition 6, [arXiv:math/9807102, p. 5](https://arxiv.org/pdf/math/9807102), gives C(f;x,L, ξ L^{-δ}) ≤L(2δ/(1−δ)+O(log^{-1/3}L)), for irreducible integer-valued f not identically zero modulo any prime, ξ=max_{n≤x}|f(n)|, 0<δ<1/2, C counts NON-smooth values on x−L<n≤x. Divide Q by its fixed gcd of values (constant; integer-valued and no fixed prime divisor), which doesn't affect large primes. For p≥n^{d−o(1)}, r≈n, root candidates in r∼N satisfy largest prime >ξ (3N)^{-δ} for any fixed δ>0 and N sufficiently large, taking x=L=3N. Thus O(δ N)+o(N) candidates per dyadic interval; sum n≥X^γ to X, then δ↓0 yields o(X) total. Unique high prime per r and base-one. Aggregate pair bound once as above gives o(X) contacts. For p∼N^d and r∼N, stronger root count O(N/logN): Q(r)=k p with bounded nonzero integer k. Restrict r to residue classes mod |k| where Q(r)/k integer, then upper-bound sieve for prime values of resulting fixed polynomial gives O(N/logN) (fixed divisor/reducible cases only easier). This supplies K≪N/logN and the wider optimized H from pair bound.

All statements conditioned on root neighbourhood of FIXED Q; no claim covering arbitrary unpaired prime-square owner. In particular cannot conclude any n!+c squarefree from these restricted exclusions.


## Explicit high-band capacity, including finite polynomial families

Fix a finite family of nonconstant integer polynomials \(Q_i\), a fixed positive \(c\), and \(0<\varepsilon<1/3\). Count rows \(N\le n\le2N\) with an actual conditioned square owner \(p\ge n^A\) within \(H=N^{1/3-\varepsilon}\) of a canonical root of some \(Q_i\). Factor all the \(Q_i\) over \(\mathbb Q\), discard repetitions, and let \(\mathcal F\) be their distinct primitive irreducible factors \(F\) with degrees \(d_F\ge A\). Assume \(A>1\) and \(2A>\max_{F\in\mathcal F}d_F\); if the family is empty, there are no contacts for large \(N\). Then the number of rows is at most
\[
 \left(\frac{1}{A}\sum_{F\in\mathcal F}(d_F-1)+o(1)\right)N.
 \tag{*}
\]
Thus for a single polynomial of degree \(d\), when \(d-1<A\le d\), the lower clear proportion is \(1-(d-1)/A-o(1)\) on every sufficiently large dyad. For example any fixed irreducible quadratic has at least \(1/3-o(1)\) of rows clear of conditioned owners at all heights \(p\ge n^{3/2}\).

Here is the weighted count of possible roots. Put \(I=[N-H,2N+H]\cap\mathbb Z\). Any factor of degree \(<A\) cannot contribute for large \(N\), because \(0<|F(r)|\ll_F N^{\deg F}<N^A\le p\) for such \(r\). Finitely many coefficient primes do not affect this count. For an active irreducible factor \(F\) of degree \(d\), let \(\rho_F(p)\) count its distinct roots modulo \(p\). The prime ideal theorem gives
\[
 \sum_{p\le y}\rho_F(p)\log p\sim y,\qquad
 \sum_{p\le y}\frac{\rho_F(p)\log p}{p}\sim\log y .
\]
Indeed, except at finitely many primes, Dedekind factorization in the number field of a root identifies \(\rho_F(p)\) with the number of degree-one prime ideals over \(p\) (use an integral transform for a nonmonic polynomial). Higher residue degrees only contribute \(O_F(\sqrt y\log y)\), and partial summation yields the second formula. This is the same fixed-polynomial prime ideal theorem input used by [Dartyge–Martin–Tenenbaum, p. 115](https://personal.math.ubc.ca/~gerg/papers/downloads/PVFLPF.pdf).

The total log-factorization mass \(\sum_{r\in I}\log|F(r)|\) is \((d+o(1))N\log N\). Counting each root progression in \(I\), we have at least
\[
 \sum_{p\le N}\sum_{\substack{r\in I\\p\mid F(r)}}\log p
 =|I|\sum_{p\le N}\frac{\rho_F(p)\log p}{p}
          +O\!\left(\sum_{p\le N}\rho_F(p)\log p\right)
 =(1+o(1))N\log N
\]
in distinct small-prime incidences. Subtract this from the total log mass. Each distinct high-prime/root occurrence \(r\in I,\ p\ge N^A,\ p\mid F(r)\) has weight at least \(A\log N\), so there are at most \(((d-1)/A+o(1))N\) such occurrences. Multiplicities can only increase the available total mass; they are not required in the incidence count.

The resonant-pair argument above eliminates all finitely many resonant offset pairs at these heights because \(p^2>|F(r)|>0\), by \(2A>d\). The nonresonant resultants, summed over offsets only once across the entire prime range, yield \(O_F(H^3\log(H+2)/\log N)=o(N)\) pairs of actual target rows sharing a root occurrence. Each occurrence therefore contributes at most one target row plus the number of its pairs. This proves (*) by summing over the distinct factors, allowing any overlap to increase the upper count. These explicit proportions do not require a smooth-values estimate for the high band, although the previous smooth-values argument proves the stronger density-one result at top-degree height and the all-height result for irreducible quadratics.


### Width at the cubic-root scale

For the positive-density conclusions of parts 2 and 3, one may replace \(n^{1/3-\varepsilon}\) by \(h_0 n^{1/3}\) for a sufficiently small fixed \(h_0>0\) depending on the polynomial and the smooth-value lower-density constant. Indeed in the global count through \(X\) take \(H=h_0 X^{1/3}\). The aggregate nonresonant pair bound at high prime heights is \(O_Q(h_0^3 X)\), with a fixed implicit constant; all resonant pairs are impossible as before. Choose \(h_0\) so the pair excess is less than half the smooth-value root capacity deficit. The linear-height count remains \(o(X)\), since on each dyad \(H=O(N^{1/3})=o(N^{1/3}(\log N)^{2/3})\). Likewise the explicit high-band bound (*) for this width has an additional \(O_{\mathcal F}(h_0^3)N\) term. These yield positive-density clearance in fixed narrow cubic-root-scale corridors.
