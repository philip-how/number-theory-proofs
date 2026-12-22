# A subpolynomial exceptional-count bound for the Erdős–Graham type F3 problem

December 22, 2026.

**Main result.** Using the classical abc inequality as an explicitly attributed external formally checked theorem, the number of triples
\[
 (a,N,H),\qquad 1\le a<N,\quad H\ge2,\quad N+H\le X,\qquad
 \operatorname{sf}\left(\prod_{i=1}^H(N+i)\right)=\operatorname{sf}(a!)
 \tag{1}
\]
is \(O_\epsilon(X^\epsilon)\) for every \(\epsilon>0\). Here \(\operatorname{sf}(m)\) is the positive squarefree component of \(m\). This counts all non-singleton type \(F_3\) intervals with their factorial index, including intervals of unbounded length.

Consequently we obtain a strengthened error term in the asymptotic conjectured by Erdős and Graham in [*On products of factorials*, 1976, p. 346](https://www.renyi.hu/~p_erdos/1976-25.pdf), and stated as equation (1.5) in [Terence Tao, *Products of consecutive integers with unusual anatomy*, arXiv:2603.27990v3](https://arxiv.org/html/2603.27990v3):
\[
 \#(\mathcal F_3\cap[1,X])=C_{\rm distinct}\sqrt X+O_\epsilon(X^\epsilon),\qquad
 C_{\rm distinct}=\sum_{D\in\{\operatorname{sf}(a!):a\ge1\}}\frac1{\sqrt D}.
 \tag{2}
\]
Tao's Theorem 1.9 established an unconditional \(X^{1/2+o(1)}\) bound for the contribution outside \(\mathcal F_3^1\). Subsequently [Fedir Yudin, *Square products of factorials and a conjecture of Erdős and Graham*, arXiv:2610.01899v1, Theorem 3.1](https://arxiv.org/html/2610.01899v1#S3) proved the full asymptotic unconditionally by bounding the count of all non-singleton endpoints by \(O_\epsilon(X^{2/5+\epsilon})\). The present result is **a stronger exceptional-count bound using abc**, not the first proof of the asymptotic. It reduces the entire non-singleton contribution to \(X^{o(1)}\), even counting representations with multiplicity. The multiplicity-weighted count of actual factorial triples has a different constant:
\[
 \#\{1\le a_1<a_2<a_3\le X:a_1!a_2!a_3!\text{ is a square}\}
 \ =\ C_{\rm mult}\sqrt X+O_\epsilon(X^\epsilon),\quad
 C_{\rm mult}=\sum_{a\ge1}\frac1{\sqrt{\operatorname{sf}(a!)}}.
 \tag{3}
\]

**Dependencies and status.** This is an implication of classical abc, not a new proof of abc. The exact classical statement is available in the [Mathlib-only statement from the Alpöge–Anonymous–Claude development](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/further/statements/AbcConjecture.lean), whose [independent verification report by Andrew Sutherland (MIT)](https://math.mit.edu/~drew/alpoge-anon-claude/further/#abcconjecture) reports that all eight checks pass, using only the three standard Lean axioms. We take this externally certified theorem as an input; our deductions were independently checked by AI mathematical reasoning, not formalized or externally peer reviewed. The other non-elementary inputs are the unconditional Lemmas 4.1 and 4.2 of Tao's v3 preprint and the classical polynomial radical consequence of abc. The prior unconditional asymptotic and power-saving error are due to Yudin; this note concerns the stronger subpolynomial exceptional-count estimate. We make no priority claim for that strengthening. This concerns a separate Erdős–Graham asymptotic, not the still-open fixed-shift squarefree-infinitude cases of Erdős #1102.

## 1. Fixed-polynomial radical bounds applied in bounded blocks

Write \(D=\operatorname{sf}(a!)\), \(d_i=\operatorname{sf}(N+i)\). The standard polynomial consequence of abc gives, for each **fixed** \(h\ge3\) and \(\rho>0\),
\[
 \operatorname{rad}\left(\prod_{i=1}^h(T+i)\right)
     \gg_{h,\rho} T^{h-1-\rho}.
\]
See [Luca and Pomerance, *On the radical of a perfect number*, equation (8)](https://math.dartmouth.edu/~carlp/LucaPomeranceNYJM.pdf), or the explicit rational-root polynomial construction in [the companion proof, §6](factorial-f3-at-most-one-smooth-abc.md#6-an-additional-fixed-length-height-restriction-from-the-same-abc-input). Since \(\operatorname{rad}(F)^2\le F\operatorname{sf}(F)\), it follows that
\[
 \log\operatorname{sf}\left(\prod_{i=1}^h(T+i)\right)
 \ge (h-2-2\rho)\log T-O_{h,\rho}(1).
 \tag{4}
\]
All constants are allowed to depend on fixed \(h,\rho\).

Work first in a dyadic endpoint range \(X/2<N+H\le X\). Tao's Lemma 4.1 gives \(H<N\) and \(a=O(H\log N)\); Lemma 4.2 gives \(H\le\exp((\log N)^{2/3+o(1)})\). In particular
\[
 N\asymp X,\quad \log N=\log X+O(1),\quad H,a=X^{o(1)},
 \tag{5}
\]
uniformly for solutions in this range.

Fix any \(0<\delta<1/4\). Choose a fixed \(h\) large enough that \((2+2\rho)/h<\delta/4\), with \(\rho=1/2\), say. Divide the interval of length \(H\) into \(\lfloor H/h\rfloor\) disjoint full blocks and a remainder shorter than \(h\). In each full block, the product of its term kernels is at least the squarefree component of their product. Applying (4) with \(T\) the start of that block yields
\[
 \sum_{i=1}^H\log d_i
 \ \ge\ \lfloor H/h\rfloor\left((h-2-2\rho)\log N-O_{h,\rho}(1)\right).
 \tag{6}
\]
No uniform abc bound for a polynomial of growing degree is used: the polynomial in (4) is the same fixed polynomial for every block. For a sufficiently large fixed \(H_0=H_0(\delta)\) and then all sufficiently large \(X\), (6) is at least \((1-\delta)H\log X\) whenever \(H\ge H_0\), using (5) and allowing slack in the choice of \(H_0\).

A prime \(p>H\) occurs in at most one \(d_i\), and occurs there if and only if \(p\mid D\). For each \(p\le H\), the number of term kernels it divides is at most \(H/p+1\). Thus its contribution to the combined kernel mass is bounded by
\[
 \sum_{p\le H}(H/p+1)\log p=O(H\log(2H)).
\]
This is \(o(H\log X)\) uniformly by (5). If
\[
 S=\sum_{\substack{p\mid D\\p>H}}\log p,
\]
then for all \(H\ge H_0(\delta)\) and \(X\) sufficiently large,
\[
   (1-2\delta)H\log X\le S\le \sum_{i=1}^H\log d_i\le H\log X.
 \tag{7}
\]
The use of the mass near its extremal size, instead of just the primes in \((a/2,a]\), is the decisive extra information from abc.

As a structural consequence, along any sequence of solutions with \(H\to\infty\) and \(N\to\infty\),
\(\log D\sim H\log N\), hence \(a\log 2\sim H\log N\) by the factorial kernel asymptotic \(\log\operatorname{sf}(a!)=(\log2+o(1))a\). Also all but \(o(H)\) term kernels have logarithmic size \((1-o(1))\log N\), with the error tending to zero sufficiently slowly. This observation is not needed for the count beyond the uniform inequality (7).

## 2. Short-interval larger sieve

Now fix a pair \((a,H)\) with \(H\ge H_0\) allowing at least one solution in the dyadic range. Each prime in the definition of \(S\) must divide exactly one term in every such solution; consequently \(N\) is restricted to the \(H\) residue classes \(-1,\ldots,-H\bmod p\).

Partition \([1,X]\) into intervals of diameter at most \(L=X^{1-3\delta}\). Let \(m\) be the number of distinct solutions \(N\) in any one interval. For each \(p\mid D,\ p>H\), Cauchy–Schwarz gives at least \((m^2/H-m)/2\) pairs of starts with the same residue modulo \(p\). Summing over primes and comparing with the logarithms of the pairwise differences (each at most \(L\)) gives
\[
 (m^2/H-m)S \le m(m-1)\log L.
\]
For \(m\ge1\) this is
\[
 m(S/H-\log L)\le S-\log L.
\]
By (7), \(S/H-\log L\ge\delta\log X>0\), and \(S-\log L\le H\log X\). Thus \(m\le H/\delta\). The argument is translation invariant and applies inside every short interval without a distributional hypothesis.

There are \(O(X^{3\delta}+1)\) intervals. For this fixed pair, the number of possible starts is \(O_\delta(H(X^{3\delta}+1))=X^{3\delta+o(1)}\). By (5), the total number of pairs \((a,H)\) is \(X^{o(1)}\), so we have proved that the number of triples (1) with \(H\ge H_0(\delta)\) in the dyadic range is \(X^{3\delta+o(1)}\).

## 3. Bounded lengths without abc

Consider the finitely many lengths \(2\le H<H_0(\delta)\). By (5), \(a=O_{H_0}(\log X)\). Every prime dividing one of the term kernels \(d_i\) is at most \(\max(a,H)\), for a prime above this bound occurs in at most one term and would give a prime divisor of \(D\) above \(a\). Each \(d_i\) therefore has at most
\[
 2^{\pi(O_{H_0}(\log X))}=\exp(O_{H_0}(\log X/\log\log X))=X^{o(1)}
\]
possibilities. Even summing over \(a\), there are only \(X^{o(1)}\) possibilities for the first two kernels \(d_1,d_2\).

For each fixed pair \(d_1,d_2\), the equations \(N+1=d_1u^2,\ N+2=d_2v^2\) imply
\[
 (2N+3)^2-d_1d_2(2uv)^2=1.
 \tag{8}
\]
If \(d_1d_2\) is a square, this is impossible with \(u,v>0\). Otherwise (8) determines a positive norm-one unit of the real quadratic field \(\mathbb Q(\sqrt{d_1d_2})\), namely \(2N+3+2uv\sqrt{d_1d_2}\), lying between 1 and \(4X+O(1)\). Such units are positive integer powers of the least positive norm-one unit greater than 1 in the full ring of integers. This generator is at least \((3+\sqrt5)/2\), since its trace is an integer at least 3. Hence there are \(O(\log X)\) possibilities uniformly in the pair \(d_1,d_2\); \(N\) is determined by the trace. Restricting to those units that actually come from (8) only reduces the count. The bounded-length contribution is \(X^{o(1)}\).

Combining the two ranges and taking \(\delta>0\) arbitrarily small, for each \(\epsilon>0\) the count in the dyadic range is \(O_\epsilon(X^\epsilon)\). Summing over dyadic ranges (with a smaller exponent initially if needed) proves (1). Multiplying by \(H=X^{o(1)}\) also shows that the total number of integers contained in non-singleton type \(F_3\) intervals with endpoint at most \(X\) is \(X^{o(1)}\).

## 4. Asymptotic for right endpoints; factorial triples with multiplicity

The single-term case is \(n=\operatorname{sf}(a!)t^2\) with \(a<n-1\). Tao's equation (1.17) gives the leading constant \(C_{\rm distinct}\), with the sum in (2) over distinct kernels. Yudin's §3.2 obtains the sharper singleton count \(C_{\rm distinct}\sqrt X+O(\log X)\): only \(O(\log X)\) distinct kernels are below \(X\) by their exponential growth, and the discarded tail contributes \(O(\log X)\) by dyadic summation. Every endpoint in \(\mathcal F_3\setminus\mathcal F_3^1\) comes from (1), so the additional error is \(O_\epsilon(X^\epsilon)\). This proves (2). In Yudin's notation, removing the squares (the endpoints requiring only two factorials) gives \(D_3(X)=(C_{\rm distinct}-1)\sqrt X+O_\epsilon(X^\epsilon)\).

For the distinct ordered triples \(a_1<a_2<a_3\), set \(a=a_1,\ N=a_2,\ H=a_3-a_2\). The square condition is exactly (1) with \(H\ge1\) since \(a_2!a_3!=(a_2!)^2\prod_{i=1}^H(a_2+i)\). The non-singleton count is covered directly by the main theorem. In the singleton case each fixed \(a\) gives
\[
 \#\{t\ge1:a+1<D(a)t^2\le X\}
\]
triples, where \(D(a)=\operatorname{sf}(a!)\). For fixed \(a\) this is asymptotic to \(\sqrt{X/D(a)}\); for all \(a,X\), after division by \(\sqrt X\), it is bounded by \(D(a)^{-1/2}\). The latter is summable, since \(D(a)\) grows at least exponentially by the prime number theorem in \((a/2,a]\). Dominated convergence gives the leading term. More precisely, choose \(B>0\) large enough that \(D(a)>X\) whenever \(a>B\log X\), using the exponential lower bound. The tail of the main-term series after this cutoff is \(O(1)\) after multiplication by \(\sqrt X\), on increasing \(B\) if necessary. Rounding each term among the \(O(\log X)\) retained indices introduces \(O(\log X)\) error in total, and the restriction \(n>a+1\) removes only finitely many triples independent of \(X\), since eventually \(D(a)>a+1\). Thus the singleton count is \(C_{\rm mult}\sqrt X+O(\log X)\), proving (3) with the asserted error.

There is a multiplicity distinction in the suggested triple-count constant following Tao's Theorem 1.10: the distinct-kernel constant in (2) cannot be the coefficient for all distinct triples, since for example both \(a=3\) and \(a=4\) have \(D(a)=6\) and yield separate triples at every sufficiently large \(n=6t^2\). By Erdős–Selfridge, two factorial kernels can be equal only at adjacent indices where the later index is a square (see also Tao immediately after (1.17)). Therefore
\[
 C_{\rm mult}=C_{\rm distinct}+\sum_{m\ge2} D(m^2)^{-1/2}>C_{\rm distinct}.
\]
Numerically the partial sum through \(a=1000\) for the multiplicity-weighted constant is about \(4.26529317557\), versus Tao's distinct-kernel value \(3.709751\ldots\). The exact series, rather than the numerical approximation, is the asserted constant.

Thus using the named external classical abc result we strengthen Yudin's unconditional endpoint error term from exponent \(2/5+\epsilon\) to arbitrary \(\epsilon>0\), including the multiplicity-corrected factorial-triple estimate. This does not prove nonexistence of all intervals of length at least four, nor anything about a fixed shift of a factorial taking infinitely many fully squarefree values.
