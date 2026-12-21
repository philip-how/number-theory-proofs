# Shared factors across many shifted-factorial rows

*AI-assisted proof note, December 2026. The shared-factor bounds are unconditional. They do not exclude isolated square divisors.*

**Relationship to the existing support theorem.** The earlier [common-factorial support note](factorial-prime-support-common-factorial.md) already proves the leading coefficient `(2−log 3)/r` for a fixed shift menu, the direct dyadic density bound, and a sharper secondary coefficient for the first logarithmic weight. The binomial/private-prime bucket proof below is an alternative elementary derivation of that leading coefficient, not a new threshold. Its additional contributions are the fixed iterated-log weight family, the explicitly localized support-envelope version, and the linked Lean checks of finite arithmetic lemmas. Consult the earlier note for its stronger second-order criteria and harmonic-label refinements.

Fix \(U>1\) and a finite set of nonzero integer shifts. Suppose \(k\ge2\) distinct indices \(n_i\in[X,UX]\) have shifts \(c_i\) in that menu, and let \(G\) be the part of their common gcd \(\gcd_i(n_i!+c_i)\) supported on primes exceeding \(\max n_i\). For fixed shifts, the factors excluded from \(G\) are bounded uniformly: if \(p\le\max n_i\) divides the common gcd, use the row at the largest index, where a fixed \(p\mid c_i\) eventually occurs to exactly its valuation in \(c_i\). In particular, this statement controls the full common gcd up to a bounded factor for fixed shifts.

For fixed \(k\), we prove
\[
 \log G\ll_{k,U,c} X(\log X)^{1/k}.
\tag{1}
\]
Uniformly, if \(k\ge 2+\lceil\log_2\log X\rceil\), then
\[
 \log G\ll_{U,c} X\log\log X.
\tag{2}
\]
For each fixed \(m\ge1\) there is a constant \(C_m\) such that, if \(k\ge C_m(\log X)^{1/m}\), then
\[
 \log G\ll_{m,U,c}X .
\tag{3}
\]
The same high-prime conclusions apply to \(n_i!+f(n_i)\) for a fixed nonzero integer polynomial \(f\). More generally the proof allows nonzero polynomially bounded shifts with absolute ratios bounded above and below by fixed positive constants. For repeated equal indices with different fixed shifts the common gcd is already bounded by a nonzero difference of shifts.

## Proof

The cancellation at close indices and nonvanishing using a prime between separated indices have precedents in [Lai, Lemma 2.4](https://www.cambridge.org/core/journals/bulletin-of-the-australian-mathematical-society/article/on-the-largest-prime-divisor-of-n-1/2919EE40454E1FFF2D9C4C18CA028EA0). The case \(k=2\) of (1) is the [previous separation bound](factorial-exact-once-matchings.md#1-separating-common-prime-factors). Here the simultaneous approximation is in all \(k\) coordinates.

If two consecutive indices \(n_i<n_{i+1}\) have gap at most \(X^{3/4}\), \(G\) divides the nonzero integer
\[
 c_i\prod_{n_i<j\le n_{i+1}}j-c_{i+1}.
\]
It is nonzero for large \(X\) even for the comparable moving shifts. Its logarithmic height is \(O(X^{3/4}\log X)\), sufficient for all three claims. Otherwise every gap exceeds \(X^{3/4}\). By [Baker–Harman–Pintz](https://doi.org/10.1112/plms/83.3.532) each such gap contains \(\gg_U X^{3/4-0.525}\) primes, by partition into intervals of length a sufficiently large constant times \(X^{0.525}\). We will use only fixed, \(O(\log\log X)\), or bounded-support selections of the rows. In each case there is a prime in each relevant gap not dividing any of the chosen shifts: a polynomially bounded shift has only \(O(1)\) prime divisors exceeding \(X\). This includes any intervening gap used when some row coefficients vanish.

For a nonzero integer vector \(a=(a_i)\), write the reduced positive fraction \(\prod_i(n_i!)^{a_i}\) as \(A/B\), and put \(b=\sum_i |a_i|\), \(\ell=\sum_i a_i n_i\). Legendre's formula and the weighted prime count give
\[
 \log A+\log B
 \ll_U |\ell|\log X+bX.
\tag{4}
\]
Indeed \(v_q(n_i!)=n_i/(q-1)+O(1+\log X/\log q)\), and the sums of the errors weighted by \(\log q\) over \(q\le UX\) are \(O_U(X)\), using \(\pi(UX)\ll_U X/\log X\). The main term uses \(\sum_{q\le UX}\log q/(q-1)\ll_U\log X\).

Every factorial is a unit modulo \(G\), as is every shift \(c_i\) when \(G>1\); hence \(A/B\equiv\prod_i(-c_i)^{a_i}\bmod G\). Clearing denominators gives a marker of logarithmic height \(O_U(|\ell|\log X+bX)\), also absorbing the polynomial height of the shifts. It is nonzero: at the largest supported index choose a prime between it and the preceding supported index, avoiding the shifts. It divides that largest factorial and none of the earlier supported factorials. If only one index is supported, choose a prime in \((n_i/2,n_i]\) avoiding the shifts. The two rational numbers in the marker have distinct valuations at the chosen prime. Consequently
\[
 \log G\ll_{U,D} |\ell|\log X+bX.
\tag{5}
\]

For fixed \(k\), order the \((Q+1)^k\) values \(\sum_i u_i n_i\), \(u_i\in\{0,\ldots,Q\}\). Two have a difference of size \(O_U(k X/Q^{k-1})\) (equal values are permitted). Their difference vector has \(b\le kQ\), and \(Q\asymp(\log X)^{1/k}\) in (5) proves (1). For (2) retain only \(k_0=2+\lceil\log_2\log X\rceil\) rows, take \(Q=1\), and use the more precise average gap \(O_U(k_0 X/(2^{k_0}-1))\), so both terms in (5) are \(O_U(X\log\log X)\). For (3), order instead the \(\binom{k}{m}\) sums of \(m\) distinct indices. Two give a difference vector supported on at most \(2m\) rows with \(|\ell|\ll_{m,U}X/\binom{k}{m}\) and \(b\le2m\). When \(k\ge C_m(\log X)^{1/m}\), this makes (5) \(O_{m,U}(X)\). Only the at most \(2m\) nonzero coefficients matter in finding a prime to prove nonvanishing.

For example, fixing \(0<\epsilon<1\), a prime with \(\log p\ge X(\log X)^\epsilon\) can divide at most a constant number of the rows, for all sufficiently large \(X\): choose fixed \(k>1/\epsilon\) in (1). If such primes cover a positive fraction of fixed-shift square-divisor rows in a block, there are \(\gg X\) distinct square owners in that range. This does not put most owners there.

## An unconditional density criterion for one factorial shift

Fix a nonzero squarefree integer \(c\), and let \(\mathcal S_c\) be the primes that square-divide \(n!+c\) for some \(n<p\). Negative shifts are read for sufficiently large \(n\), when \(n!+c>0\). For large \(n\), no \(p\le n\) can square-divide the term: if \(p\nmid c\) it cannot even divide it, while for the finitely many \(p\mid c\) the valuation in the term is eventually one. The following implication is unconditional:
\[
 \sum_{p\in\mathcal S_c}
       \frac{\log\log(3p)}{\log p}<\infty
 \quad\Longrightarrow\quad
 n!+c\text{ is squarefree for a density-one set of }n .
\tag{6}
\]
To see this, put \(L_p(X)=\#\{X<n\le2X:p^2\mid n!+c\}\). At consecutive hits \(n,n+h\), the prime square divides \(P_h(n)-1\), where \(P_h(T)=\prod_{i=1}^h(T+i)\). All hits are below \(p\). For gaps \(h\le H\), the polynomial modulo \(p\) gives at most \(h\) possible starting rows for each \(h\); there are \(O(X/H)\) larger gaps. Optimizing \(H\asymp X^{1/3}\) gives \(L_p(X)\ll X^{2/3}\). Alternatively every gap costs \(\gg\log p/\log X\) by the size of \(P_h(n)-1\), so \(L_p(X)\ll1+X\log X/\log p\). Since an actual witness has \(\log p\ll X\log X\), the endpoint \(1\) is absorbed. If \(X\ge(\log p)^3\), the first bound divided by \(X\) is \(\ll1/\log p\); otherwise the second divided by \(X\) is \(\ll\log\log(3p)/\log p\). Summing over \(p>X\), convergence makes the proportion of covered rows tend to zero in every dyadic block, which implies density one of squarefree values.

If the squarefree values have density zero, the proof conversely forces at least a constant amount of this weight in every shell \(X<p\le\exp(CX\log X)\); iteration over disjoint shells gives cumulative weight \(\gg\log^*Y\) through \(p\le Y\). It also forces \(\gg X^{1/3}\) distinct actual owners per block, by \(L_p(X)\ll X^{2/3}\). The [checked effective abc estimate](factorial-radical-deficit-checked-abc.md#exact-valuation-mass-and-the-high-tail) improves the shell's upper bound to \(\exp(CX\log X/L_3(X))\), giving, with that checked input, the count consequence
\[
 \#\{p\in\mathcal S_c:p\le Y\}
 \gg\left(\frac{\log Y\,L_4(Y)}{\log\log Y}\right)^{1/3}
\]
under density-zero squarefreeness. Neither the convergence in (6) nor a contradictory upper bound on the forced mass is established here.


## Dominant valuations and unbounded-exponent independence on sparse comparable rows

The pair bound also gives an unconditional conclusion for multiplicative relations, with no bound on the exponents in the relation. Let \(F_i=n_i!+c_i>0\) run over \(t=o(\sqrt{\log X})\) distinct labels from a fixed shift menu on \([X,UX]\); equal indices with distinct shifts are permitted. For each row,
\[
 \sum_p\left(v_p(F_i)-\sum_{j\ne i}v_p(F_j)\right)_+\log p
 =\log F_i-\log\gcd\!\left(F_i,\prod_{j\ne i}F_j\right)
 \ge \log F_i-O_{U,C}(tX\sqrt{\log X}).
\]
The inequality follows from the pair bound and \(\gcd(F_i,\prod_{j\ne i}F_j)\mid\prod_{j\ne i}\gcd(F_i,F_j)\). For equal indices use the fixed nonzero shift difference instead. Thus every row has almost its entire logarithmic mass at prime valuations that dominate the combined valuations of all the other rows, in the weighted sense displayed above.

In any proposed relation \(\prod F_i^{u_i}=1\) with nonzero integer exponents, select \(i\) with \(|u_i|\) maximal. At a dominating prime for that row its contribution cannot cancel the others, a contradiction. This proves multiplicative independence over the integers throughout these sparse, comparable selections, regardless of their spacing.

Using the [checked effective-abc exact-once mass estimate](shifted-rows-local-private-exact-once-primes.md#exact-once-mass) as an additional input, the same selections have \((1-o(1))\log F_i\) logarithmic mass at **private primes of valuation one** in each row. Indeed all repeated-prime mass costs only \(o(\log F_i)\), and all nonprivate exact-once primes cost at most the pair-gcd budget. This extends the private-factor conclusion to sparse selections across a whole fixed multiplicative block. It says nothing about a second, isolated prime square in a selected row.

## A stronger cumulative witness criterion and iterated-logarithm weights

The finite arithmetic behind the short-gap rigidity, including the sufficient integer growth inequality, private-prime argument, actual factorial transfer, and finite bucket-cardinality bound, is now [kernel-checked in Lean 4](../formal/FactorialCapacity/BUILDING.md). The asymptotic counting and integrals remain conventional proofs.

The following unconditional refinement improves the previous \(\log^*Y\) cumulative necessary lower bound to a triple logarithm, with an explicit constant, and supplies weaker sufficient hypotheses for fixed-shift infinitude. The proof uses the actual factorial transfer at a prime power and elementary binomial valuations; no abc or prime-gap theorem is required. It does not prove that any of these hypotheses holds.

Let \(\log_j\) denote \(j\)-fold natural logarithms, with all weights below restricted to sufficiently large arguments. Fix \(k\ge1\) and put
\[
 w_k(n)=\frac{1}{n\log n\log_2 n\cdots\log_k n},\qquad
 V_k(p)=\frac{\log_2 p}{\log p\displaystyle\prod_{j=3}^{k+1}\log_j p},
 \qquad C_*=1-\tfrac12\log3.
\]
An empty product is one. Fix a nonzero squarefree integer \(c\), and retain only sufficiently large indices. For every prime \(p>|c|\), one has the uniform capacity bound
\[
       \sum_{\substack{n<p\\p^2\mid n!+c}} w_k(n)
                    \le(C_*+o(1)) V_k(p)\qquad(p\to\infty). \tag{7}
\]
More generally for a fixed higher power \(p^e\) in place of \(p^2\), the constant is \((2-\log3)/e\).

Consequently:

* If \(\sum_{p\in\mathcal S_c} V_k(p)<\infty\) for any one fixed \(k\), then \(n!+c\) is squarefree infinitely often, indeed the squarefree rows have upper natural density one and full limiting mass with the weights \(w_k\). For \(k\ge2\) the summability requirement is weaker than (6); it does not claim natural density one.
* If the nonsquarefree rows have lower natural density \(\rho\), then
\[
 \liminf_{Y\to\infty}\frac{\displaystyle\sum_{\substack{p\in\mathcal S_c\\p\le Y}} V_k(p)}
                             {\log_{k+2}Y}
                         \ \ge\ \frac{\rho}{C_*}. \tag{8}
\]
For eventual nonsquarefreeness or density-zero squarefreeness, \(\rho=1\), and \(1/C_*=2.2188\ldots\). In particular \(k=1\) demands at least \((2.2188-o(1))\log_3Y\) in the cumulative weight from (6), a stronger growth condition than the disjoint-shell lower bound. More generally the upper natural density of the squarefree rows is at least one minus \(C_*\) times the liminf in (8).

### Proof of the capacity bound

Write \(L=\log p\). Any hit has \(n!\ge p^2-|c|\), and successive hits \(n<m<p\) give
\[
             p^2\mid A_n-1,\qquad A_n=\frac{m!}{n!}
                          =\prod_{j=n+1}^m j.
\]
Indeed \(c\) is a unit, so the two factorial congruences cancel. In particular their logarithmic factorial heights \(t_n=\log(n!)\) are at least \(2L-O_c(1)\) and separated by at least \(2L\). We use this in the initial range, then improve the effective spacing of most hits for rows whose size is a power of \(L\).

Fix auxiliary positive constants \(\epsilon,\eta_0\), and partition the middle range \(L^{1+\epsilon}\le n\le L^3\) into finitely many shells
\[
                       L^b\le n\le L^{b+\Delta},
 \qquad 1+\epsilon\le b<b+\Delta\le3
\]
with a fixed suitably fine mesh (endpoints can be rounded without changing the estimates). On one shell take
\[
                  H=\left\lfloor\frac{(2-\eta_0)L}
                                     {(b+\Delta-1)\log L}\right\rfloor .
\]
Any successive hit gap \(h=m-n\le H\) with both ends in the shell must still satisfy the crude lower bound
\(h\ge 2L/((b+\Delta)\log L)\) by the size of \(A_n\). Thus all such gaps have \(h\asymp_{\epsilon,\eta_0}H\) and \(\log h=\log L+O(\log\log L)\).

**Most gaps exceed \(H\).** Divide the allowed short gap lengths into a bounded number of multiplicative buckets, each with largest permitted length at most \(1+\eta\) times the smallest integer length \(a\), for sufficiently small fixed \(\eta>0\) depending on \(\epsilon,\eta_0\). Also divide the shell into blocks of starting rows of length \(T=\lceil K H\rceil\), where \(K=\sqrt{\log L}\).

Consider two short gaps \((n_i,n_i+h_i]\) starting in one such row block and belonging to the same length bucket. Their products \(A_i\) are divisible by \(a!\), and their reduced integer values \(A_i/a!\) are congruent to \((a!)^{-1}\bmod p^2\). Moreover
\[
\begin{aligned}
 \log(A_i/a!)
 &\le h_i(b+\Delta)\log L-a\log a+O(a)\\
 &\le H\bigl(b+\Delta-1/(1+\eta)+o(1)\bigr)\log L
                  < 2L ,
\end{aligned}
\]
by taking \(\eta\) small enough relative to \(\epsilon,\eta_0\); the strict margin is uniform in the finitely many shells. Hence congruence would give equality of the original integer products.

This equality is impossible, for a stronger reason than mere distinct gap lengths. The binomial coefficient
\(\binom{n_i+h_i}{h_i}=A_i/h_i!\) has logarithm at least \(h_i\log((n_i+h_i)/h_i)\gg_\epsilon H\log L\). If all primes dividing \(A_i\) were at most \(T+H\), Legendre's floor differences in the binomial valuations would give
\[
 \log\binom{n_i+h_i}{h_i}
  \le \pi(T+H)\log(n_i+h_i)\ll_\epsilon K H=o(H\log L),
\]
a contradiction. Indeed the exponent of any prime \(q\) in the binomial is at most the number of its powers up to \(n_i+h_i\), namely \(\log(n_i+h_i)/\log q\). Thus \(A_i\) has a prime divisor greater than \(T+H\). The two consecutive-hit intervals are disjoint, and their union lies in an interval of diameter at most \(T+H\). Such a prime divides an integer in the first interval and cannot divide any integer of the other. The products are distinct.

There is therefore at most one short gap per length bucket per row block. Remove the starting rows of all short gaps with both ends in the shell. With \(M=O_{\epsilon,\eta_0}(1)\) buckets, their total \(w_k\)-mass is bounded by
\[
 M\left(w_k(L^b)+T^{-1}\int_{L^b}^{L^{b+\Delta}}w_k(t)\,dt\right),
\]
up to harmless integer endpoint adjustments, by monotonicity of \(w_k\). This is \(o(\log L/(L P_k))\), where \(P_k=\prod_{j=3}^{k+1}\log_j p\); the growing factor \(K\) supplies the saving. The remaining hit rows within the shell are \(H\)-separated, since each retained starting row's next original hit is farther than \(H\) unless it is the final hit in the shell. Their total weight is at most
\[
 \begin{aligned}
 w_k(L^b)+H^{-1}\int_{L^b}^{L^{b+\Delta}}w_k(t)\,dt
 &\le (1+o(1))\frac{\log L}{(2-\eta_0)L P_k}
                (b+\Delta-1)\log\frac{b+\Delta}{b}.
 \end{aligned}
\]
Here the additional iterated logarithms beyond the first are asymptotically uniform across the shell. Summing this finite family of bounds and letting the mesh tend to zero gives the coefficient \((2-\eta_0)^{-1}\int_{1+\epsilon}^3(b-1)/b\,db\).

**The other row scales.** On the initial range \(n<L^{1+\epsilon}\), every hit has \(t_n=\log(n!)\ge2L-O_c(1)\), with successive heights separated by at least \(2L\). By Stirling and the uniform lower bound \(n\gg L/\log L\), \(w_k(n)=(1+o(1))/(t_nP_k)\). Summing over the separated heights yields at most \((\epsilon/2+o(1))\log L/(L P_k)\). On the tail \(n\ge L^3\) use the bound \(L_p(X)\ll X^{2/3}\) proved for (6). The dyadic tail contributes \(O(1/(L\log L\,P_k))\), which is negligible. Finally let \(\eta_0,\epsilon\downarrow0\), obtaining
\[
           \frac12\int_1^3 \frac{b-1}{b}\,db
                       =1-\tfrac12\log3=C_*.
\]
This establishes (7). For fixed \(e\) one replaces each \(2L\) by \(eL\) and uses \(e-\eta_0\) in the definition of \(H\); the same argument gives \((2-\log3)/e\). The proof never assumes that a singleton hit has another contact at the same prime; isolated hits are counted by the endpoint term in the spacing estimates.

### From capacities to fixed-shift consequences

Because \(c\) is squarefree, all square primes for sufficiently large rows exceed the row, and finitely many primes dividing \(c\) give no late square hits. The sum of the weights of all nonsquarefree rows is at most the sum of their actual owners' capacities, by nonnegative double counting. Thus convergence of the indicated \(V_k\)-sum gives finite nonsquarefree weight, whereas \(\sum_n w_k(n)=\infty\). The squarefree rows have full limiting weighted mass and upper natural density one: positive lower natural density of the complementary rows would force infinite complementary weight by partial summation.

For the quantitative converse, all owners on rows \(n\le N\) have \(p\le\exp(O_c(N\log N))\) by the size of the factorial. Choose \(N=\lfloor \log Y/(C\log\log Y)\rfloor\) with sufficiently large fixed \(C\), so all such late-row owners are \(p\le Y\). A set of rows of lower natural density \(\rho\) has \(w_k\)-mass at least \((\rho-o(1))\log_{k+1}N\), by partial summation. For fixed \(k\), \(\log_{k+1}N\sim\log_{k+2}Y\). Summing (7) and absorbing finitely many small primes proves (8). A contradiction would now follow from a sufficiently small cumulative weight for actual squared-prime owners; no such unconditional estimate is asserted.

### An explicit non-summability counting threshold

Writing \(W_c(Y)=|\{p\in\mathcal S_c:p\le Y\}|\), the cumulative condition also forces a near-logarithmic necessary number of owners along arbitrarily large cutoffs:
\[
 \boxed{\quad
   \limsup_{Y\to\infty}\frac{W_c(Y)(\log_2 Y)^2}{\log Y}
                       \ \ge\ \frac{\rho}{C_*}.
       \quad} \tag{9}
\]
Indeed set \(z=\log Y\) and \(f(z)=\log z/z\). If \(W_c(e^z)\le A z/(\log z)^2\) eventually, partial summation gives, for \(k=1\),
\[
 \sum_{\substack{p\in\mathcal S_c\\\log p\le z}} f(\log p)
 \ \le O(1)+\frac{A}{\log z}
     +A\int^z \frac{\log t-1}{t(\log t)^2}\,dt
 \ \le (A+o(1))\log\log z .
\]
Compare (8) and let \(A\) decrease to the counting limsup. Thus in the eventual-failure case the number of distinct square owners must exceed \((2.2188-o(1))\log Y/(\log_2Y)^2\) for arbitrarily large \(Y\). This is a stronger *limsup* count requirement than the earlier pointwise lower bound of order \((\log Y/\log_2Y)^{1/3}\); it is not a pointwise bound at every cutoff. Conversely a counting limsup \(A<1/C_*\) guarantees a positive upper natural density of squarefree rows, at least \(1-C_*A\), even when the original weight sum in (6) is not known to converge. No estimate on the true counting limsup is proved here.

## Simultaneous capacity for a fixed menu of shifts

The constant in (7) is not multiplied by the size of a fixed finite menu. Let \(C\) be any finite set of distinct nonzero squarefree integers, with signed shifts evaluated at sufficiently large indices. Put
\[
 \mathcal S_C=\bigcup_{c\in C}\mathcal S_c,\qquad
 W_C(Y)=|\{p\in\mathcal S_C:p\le Y\}|.
\]
For each fixed \(k\), uniformly as \(p\to\infty\),
\[
       \sum_{\substack{n<p,\ c\in C\\p^2\mid n!+c}} w_k(n)
                        \le (C_*+o_C(1)) V_k(p). \tag{10}
\]
If \(\rho_c\) is the lower natural density of the nonsquarefree rows for shift \(c\), then
\[
 \liminf_{Y\to\infty}
     \frac{\sum_{p\in\mathcal S_C,\ p\le Y}V_k(p)}{\log_{k+2}Y}
          \ge \frac{\sum_{c\in C}\rho_c}{C_*},\qquad
 \limsup_{Y\to\infty}\frac{W_C(Y)(\log_2Y)^2}{\log Y}
          \ge \frac{\sum_{c\in C}\rho_c}{C_*}. \tag{11}
\]
In particular, if eventual nonsquarefreeness holds for *all* these shifts, the right-hand side of both inequalities is \(|C|/C_*\), with primes in the union counted only once. Conversely, a counting limsup \(A<|C|/C_*\) for the union guarantees at least one fixed \(c\in C\) has upper squarefree density at least \(1-C_*A/|C|>0\); no determination of which shift by the proof is required.

To prove (10), list all the same-prime labels \((n,c)\) in increasing order of \(n\). For large \(p\) at most one label occurs at any row, since \(p^2>\max_{c,d\in C}|c-d|\). For two consecutive labels \((n,c),(m,d)\), the gap product \(A=m!/n!\) satisfies
\[
                         p^2\mid cA-d.
\]
The integer on the right is nonzero for sufficiently large \(n\), as \(A\ge n+1\) and the menu is fixed. Thus \(\log A\ge2\log p-O_C(1)\), the same raw gap bound to leading order. At the bottom of the logarithmic range the factorial-height spacing is similarly \(2\log p-O_C(1)\).

In the middle-range proof of (7), keep the length buckets and blocks of starting rows, and additionally partition the short gaps by the rational value \(d/c\). There are at most \(|C|^2\) of these values. Within one such bucket and block the reduced products are congruent to the same unit \(d c^{-1}(a!)^{-1}\bmod p^2\); their size and the private-prime argument are unchanged. Thus the removal bound costs just another fixed multiplicative factor in its negligible term, and **the retained gap-spacing inequality and its leading integral are unchanged**. For clarity, the underlying finite signed mixed transfer and equal rational-ratio bucket obstruction are also included in the [Lean source](../formal/FactorialCapacity/FactorialCapacity.lean). The tail fibre bound is \(O_C(X^{2/3})\) by at most \(|C|^2h\) roots for any short gap \(h\) of the nonzero polynomials \(cP_h(T)-d\bmod p\), and the same long-gap count. This proves (10).

Sum over the actual bad labels up to \(N\), counting all menu shifts (even when several fail at the same row). Their total \(w_k\)-mass is at least \((\sum_c\rho_c-o(1))\log_{k+1}N\), by partial summation for each of the finitely many shifts. Each label has an owner, and (10) bounds the capacity of every prime in the union. The same cutoff and partial-summation argument used in (8)–(9) proves (11). This is only a statement for a fixed finite menu; no uniformity for a growing set of shifts is claimed. The necessary count remains unbounded in the absence of an actual upper estimate for \(W_C\).

## A stronger direct dyadic count: lower natural density from the witness counting limsup

The preceding weighted argument bounds lower densities of bad labels. The local short-gap proof in fact gives a stronger result by bounding the **upper** bad density through a direct sum over one physical row block. Fix the same finite menu \(C\), and define
\[
 {\cal A}=\limsup_{Y\to\infty}
                  \frac{W_C(Y)(\log_2Y)^2}{\log Y}.
\]
If \({\cal A}<\infty\), then unconditionally
\[
 \limsup_{N\to\infty}\frac1N\sum_{c\in C}
           \#\{n\le N:n!+c\text{ is not squarefree}\}
                   \le C_*{\cal A},\qquad C_*=1-\tfrac12\log3 . \tag{12}
\]
In particular for **one fixed** \(c\), \({\cal A}<1/C_*\) guarantees positive **lower** natural density of squarefree values, at least \(1-C_*{\cal A}\). The estimate \(W_c(Y)=o(\log Y/(\log_2Y)^2)\) would guarantee natural density one of the squarefree values even without the summability hypothesis (6). No such actual upper bound is established here.

### Physical-block estimate

Use rows \(N<n\le2N\) and set \(t=\log N\), \(L=\log p\). Write \(F(L)=W_C(e^L)\). Omitting the bounded initial rows as before, all square owners have \(p>n\), and \(L\le B_0 N\log N\) for some absolute \(B_0>0\) once \(N\) is sufficiently large (depending on the fixed menu). Let
\[
       A_N=\sup_{N^{1/3}\le L\le B_0 N\log N}
                          \frac{F(L)(\log L)^2}{L}.
\]
In particular \(\limsup_N A_N\le{\cal A}\). The proof below works with \(A_N\) itself, including when it varies; all errors apart from rounding negligible per row are proportional to it.

The low range \(L\le N^{1/3}\) has at most \(F(N^{1/3})\le 9A_N N^{1/3}/t^2\) relevant primes. The elementary fibre bound \(O_C(N^{2/3})\) per prime gives total \(O_C(A_N N/t^2)\).

Fix \(0<\epsilon<1/6,\ \eta>0\) small. In the middle range
\[
               N^{1/3}\le L\le N^{1-\epsilon},
\quad H=\left\lfloor\frac{(2-\eta)L}{t-\log L}\right\rfloor,\quad
               T=\lceil\sqrt t\,H\rceil .
\]
For one prime, consecutive same-prime labels (allowing all shifts in \(C\)) have raw gap at least \((2L-O_C(1))/\log(2N)\); those gaps \(h\le H\) have \(h\asymp_\epsilon H\), uniformly. Divide these short lengths into multiplicative buckets with ratio \(1+\eta_b\), for sufficiently small fixed \(\eta_b>0\) in terms of \(\epsilon,\eta\); additionally group by the ordered shifts. Divide the physical rows into blocks of starting indices of length \(T\). For two gaps in the same block and bucket, let \(a\) be the minimum integer length of that bucket. The two products divided by \(a!\) are congruent modulo \(p^2\) by the same transfer congruence. Their logarithms are at most
\[
 h\log(2N)-\log(a!)
 \ \le\ H\left(t-\frac{\log L}{1+\eta_b}+o(t)\right)<2L
\]
uniformly in the middle range. Indeed \(\log h=\log L+O_\epsilon(\log t)\), and \(t-\log L\ge\epsilon t\), giving a fixed strict margin by the choice of \(\eta_b\).

Each gap product contains a prime larger than \(T+H\): the logarithm of its binomial coefficient is at least \(h\log((n+h)/h)\gg_\epsilon Ht\), whereas if all prime factors were at most \(T+H\), this logarithm would be at most \(\pi(T+H)\log(2N)=O_\epsilon(\sqrt t\,H)\). This prime is private to its product among the disjoint successive gap intervals starting in that one block. The two congruent small reduced products cannot be equal. Consequently only a bounded number (depending on \(C,\epsilon,\eta\)) of short gaps start in each block. Delete the earlier endpoints of these gaps. Their number is \(O(N/T+1)\); the remaining hits are \(H\)-separated within the row block. Since \(H\ll_\epsilon N^{1-\epsilon}/t\), the per-prime count is at most
\[
                 (1+o_{C,\epsilon,\eta}(1))
                       \frac{N(t-\log L)}{(2-\eta)L}. \tag{13}
\]
This is the local version of the finite bucket argument, still on the actual factorials.

Set \(a=N^{1/3},\ b=N^{1-\epsilon}\), and \(f(L)=(t-\log L)/L\). It is positive and decreasing on \([a,b]\). Summation by parts with \(F(L)\le A_N L/(\log L)^2\) yields
\[
 \sum_{a\le\log p\le b,\ p\in\mathcal S_C} f(\log p)
 \le O(A_N/t)+A_N\int_a^b
                   \frac{t+1-\log L}{L(\log L)^2}\,dL .
\]
After substituting \(u=\log L\) and then \(v=u/t\), the integral is
\(\int_{1/3}^{1-\epsilon}(1-v)/v^2\,dv+O(1/t)\).
Together with (13), the middle contribution divided by \(N\) is bounded by
\[
       \frac{A_N}{2-\eta}
                       \int_{1/3}^{1-\epsilon}\frac{1-v}{v^2}\,dv
                      +o_{C,\epsilon,\eta}(A_N).
\]

For the high range \(b\le L\le B=B_0 N\log N\), brute factorial-height spacing gives per-prime capacity \(O_C(1+Nt/L)\). The total of the endpoint term is \(O_C(F(B))=O_C(A_N N/t)\); for the other part summation by parts gives
\[
 \sum_{b\le\log p\le B,\ p\in\mathcal S_C}\frac1{\log p}
 \le \frac{F(B)}B+\int_b^B\frac{F(L)}{L^2}\,dL
 \le A_N\left(O(t^{-2})+
          \int_{(1-\epsilon)t}^{\log B}\frac{du}{u^2}\right).
\]
Multiplying by \(Nt\) gives \(O_C(A_N\epsilon N)+o_C(A_NN)\), uniformly for small \(\epsilon\). The low contribution was negligible. Finally let \(\eta,\epsilon\downarrow0\) after the large \(N\) limit. The middle integral tends to \(2-\log3\), proving that the number of actual bad labels in the block is at most
\[
                          (C_*+o(1)) A_N N . \tag{14}
\]
The \(o(1)\) is for fixed menu; it can be selected by slowly decreasing \(\epsilon,\eta\). Each counted bad label has at least one prime owner, so the sum of per-prime upper bounds is a valid upper bound. Summing dyadic row blocks, including the bounded initial portion, proves (12). The conclusion is still a conditional criterion for squarefreeness: without a bound on the actual witness count it gives no numerical density in the original fixed-shift problem.

As a local necessary condition, if at least \(\rho N\) bad labels occupy every sufficiently large dyadic block, then (14) requires
\[
         \sup_{N^{1/3}\le L\le B_0 N\log N}
                 \frac{W_C(e^L)(\log L)^2}{L}
                     \ge \frac{\rho-o(1)}{C_*}.
\]
Thus a hypothetical cover must meet the near-logarithmic normalized count threshold in every such range of prime heights, rather than only along an arbitrary unbounded sequence of cutoffs.


### Discarding canonical rational contacts before applying the support estimate

One need not bound the support of every canonical endpoint witness (in particular, no rarity hypothesis for Wilson primes is required by the following variant). Let \(D(n),J(n)\ge1\) be nondecreasing integer functions such that
\[
                 J(2N)D(2N)^2\log(2D(2N))=o(\log N).
\]
Discard a contact if its physical row has the form
\[
       n=\left\lfloor\frac{a(p-1)}d\right\rfloor+h,\qquad
       1\le a\le d\le D(n),\quad |h|\le J(n).
\]
This can discard any fixed set of canonical rational anchors and bounded offsets, and also slowly growing families of them. Let \(W_{\rm off}(Y)\) count the primes \(p\le Y\) that have at least one *remaining* actual contact with any shift in the fixed finite menu. If
\[
              \limsup_{Y\to\infty}
                 \frac{W_{\rm off}(Y)(\log_2Y)^2}{\log Y}=A_{\rm off}<\infty ,
\]
then the same upper density bound \(C_*A_{\rm off}\) as in (12) holds for all bad labels, including those discarded.

To check this, on \(N<n\le2N\) put \(D=D(2N)\), \(J=J(2N)=o(N)\). For a specified triple \((a,d,h)\) the candidate primes lie below \(O(Nd/a)\), so their number is \(O(Nd/(a\log N))\) by the elementary prime-counting upper bound. Each prime supplies at most one row for that triple. Summing first over the \(O(J)\) offsets, then over \(1\le a\le d\le D\), bounds the number of discarded row-prime contacts by
\[
       O\!\left(\frac{NJ}{\log N}\sum_{d\le D}d\sum_{a\le d}a^{-1}\right)
       =O\!\left(\frac{NJD^2\log(2D)}{\log N}\right)=o(N).
\]
The finite number of shifts costs at most a fixed factor. The gap and bucket proof of (13) works without change for an arbitrary retained subsequence of contacts at each prime: successive retained hits have the same actual transfer congruence, and their gap intervals are disjoint. Its short-gap polynomial bound and the subsequent summation by parts thus apply to \(W_{\rm off}\). Add the \(o(N)\) discarded labels and sum dyadic row blocks.

For \(c=1\) this removes \(n=p-1\) outright, even if one makes no assumption on the number of Wilson primes. A prime that also has an off-anchor contact is still counted in \(W_{\rm off}\). The variant is a direct corollary of the support estimate and elementary prime counting; the needed off-anchor support bound remains unknown.
