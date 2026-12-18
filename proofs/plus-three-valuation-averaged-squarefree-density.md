# Conditional squarefree density for \(2^n+3\) by averaging anchor valuations

This is a conditional advance on the common-Wieferich tail for \(\,2^n+3\), not a solution of #1102. The new point is that one does not need any reciprocal-order summability for all common primes whose ratio order meets a fixed finite set of prime factors. Exact anchor valuations average out their local loss simultaneously.

Let \(\mathcal W_+\) be the primes \(p\ge5\) that are Wieferich to both 2 and 3 and satisfy \(-3\in\langle2\rangle\bmod p\). These are precisely the possible nonordinary prime owners for +3, and each has an actual square hit: the Teichmüller subgroup modulo \(p^2\) reduces isomorphically onto \(\mathbb F_p^\times\), so the tame relation lifts for common Wieferich primes. Write \(W_+(H)\) for their count, \(d_p=\operatorname{ord}_p2\), \(r_p=\operatorname{ord}_p(-3/2)\), and \(U(H)\) for the ordinary primes \(p\le H\) with an actual square hit \(p^2\mid2^n+3\) at \(1\le n<p\). Let \(L_j\) be the \(j\)-fold logarithm, understood for sufficiently large arguments, and \(F(H)=(\log H)L_4(H)\).

**Theorem.** Suppose
\[
W_+(H)=o(F(H)),\qquad \liminf_{H\to\infty}U(H)/F(H)=0.
\]
If for one fixed squarefree \(Q>1\)
\[
\sum_{\substack{p\in\mathcal W_+\\ \gcd(r_p,Q)=1}}1/r_p<\infty,
\]
then squarefree \(2^n+3\) has positive upper natural density. If \(U(H)=o(F(H))\), the lower natural density is positive as well. The two count assumptions hold, in particular, from corresponding \(O(\log H)\) bounds (a finite liminf of \(U(H)/\log H\) suffices for upper density). The new summability can allow divergence on every color \(q\mid r_p\) for \(q\mid Q\). None of the count or residual support bounds is verified asymptotically here.

**Height inputs.** On \(\mathcal W_+\), a rank-two pigeonhole with \(2,-3\) in the group of size \(d_p\) gives \(d_p\gg(\log p)^2\): two grid vectors in a grid of side \(\lceil\sqrt{d_p}\rceil+1\) coincide, and their nonzero difference gives a nonzero rational marker of log height \(O(\sqrt{d_p})\) equal to 1 modulo \(p\). Multiplicative independence ensures the numerator of its difference from 1 is not zero. The ordinary elementary \(r_p\gg\log p\) follows from \(p\mid(-3)^{r_p}-2^{r_p}\).

On \(\mathcal W_+\), the order of \(-3/2\) does not lift modulo \(p^2\), so \(p^2\mid(-3)^{r_p}-2^{r_p}\). Checked effective abc, specifically the \(\log\) radical bound in [Sutherland's independent report](https://math.mit.edu/~drew/abc/), applied to \(2^{r_p},3^{r_p},|(-3)^{r_p}-2^{r_p}|\), gives \(\log p\ll r_p/L_3(r_p)\) by reducing the radical by at least the extra factor \(p\). The three integers form a coprime sum triple after rearrangement, in either parity. Consequently \(r_p\gg F(p)\), using also \(r_p\gg\log p\). The same checked bound applied to \((2^n,3,2^n+3)\) gives \(\log p\ll n/L_3(n)\) uniformly on actual square owners, as in the existing [effective high-square note](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/effective-abc-high-square-witnesses.md).

**Finite anchor and profiles.** Select a fixed \(Y\) including all factors of \(Q\), large enough that each of \(Q\sum_{p>Y}1/(p r_p)\) and the displayed residual tail over \(p>Y\) is less than \(1/16\). The first sum converges by the prime number theorem and \(r_p\gg\log p\). Let \(M\) contain every \(\operatorname{ord}_{p^2}2\) for odd \(p\le Y\); take their lcm, so \(M\) has no prime factor exceeding \(Y\). For each vector \(e=(e_q)_{q\mid Q}\) with positive integer coordinates set \(A=M\prod_{q\mid Q}q^{e_q}\), and use the progression
\[
n=1+A(1+Qm),\qquad 1\le m\le X.
\]
Every low prime is safe, since \(2^n+3\equiv5\bmod p^2\) for odd \(p\le Y\); 2 and 3 never hit.

At \(p\in\mathcal W_+\), a solvable square condition in \(m\) has one class of period \(t_p=d_p/\gcd(d_p,AQ)\). If it has any solution then
\[
r_p=\frac{d_p}{\gcd(d_p,n-1)},\qquad r_p\mid Q t_p.
\]
The divisibility follows because the order of \(2^A\) divides \(Q\) times the order of \(2^{AQ}\), and \(2^{n-1}\) is a power of \(2^A\). In particular, for residual \(p\) with \(\gcd(r_p,Q)=1\), \(r_p\mid t_p\), and the reciprocal-period cost above \(Y\) is less than \(1/16\), uniformly in all the valuations. For a prime with some \(q\mid\gcd(r_p,Q)\), an actual hit requires
\[
e_q=v_q(d_p)-v_q(r_p)-v_q(M)
\]
because \(v_q(n-1)=v_q(M)+e_q\) exactly. Thus this prime contributes in at most \(V^{k-1}\) of the \(V^k\) vectors with \(e_q\in[1,V]\), where \(k=\omega(Q)\).

**Average bound.** Put \(B=M Q^{V+1}\), so \(AQ\le B\) throughout the average. At any contributing vector \(1/t_p\le\min(Q/r_p,B/d_p)\). The average of the total nonresidual reciprocal-period weight is at most
\[
\frac{1}{V}\sum_{p\in\mathcal W_+}\min(Q/r_p,B/d_p)=o(1).
\]
Here is the rigorous tail split. Put \(u=\log p\) and \(N(u)=W_+(e^u)=o(u L_3(u))\) (constant log-base choices do not matter). Up to \(u=B^2\), \(r_p\gg u L_3(u)\); by partial summation, \(\sum 1/r_p=o(\log B)\), since \(N(u)=o(u L_3(u))\) and the derivative magnitude of \(1/(uL_3(u))\) is \(O(1/(u^2 L_3(u)))\). For \(u>B^2\), the \(B/d_p\) sum is \(O(B\int_{B^2}^\infty L_3(u)/u^2\,du)=o(1)\). Also \(\log B\asymp_Q V\) with \(M,Q\) fixed. Markov shows that the proportion of vectors with any fixed positive nonresidual budget tends to zero. Freeze one vector with nonresidual sum less than \(1/16\).

**Actual floor terms and ordinary high primes.** For ordinary \(p>Y\), order lifting and \(p\nmid AQ\) make the progression's period \(t'_p=p\,d_p/\gcd(d_p,AQ)\); the same tame relation gives \(r_p\mid Q t'_p/p\), hence \(1/t'_p\le Q/(p r_p)\). Ordinary primes \(p\le CX\) for a fixed \(C>1+A(1+Q)\) remove at most \(X/16+\pi(CX)\), less than \(X/8\) for large \(X\). Every larger ordinary prime has \(p>n\) throughout the fixed progression for sufficiently large \(X\), so is counted by \(U(H)\) if in range and can hit at most one multiplier. All common prime losses cost at most \(X/8+W_+(H)\), including one floor error per prime.

Take \(H\) along the indicated liminf and \(X=\lfloor c F(H)\rfloor\) with a small positive constant \(c\) depending on this fixed progression and the checked abc constant. Then \(\log p\ll n/L_3(n)\) puts every actual owner below \(H\), since \(F(H)/L_3(F(H))\asymp\log H\). The two floor counts are \(o(X)\); thus at least \(X/2\) multipliers survive for large \(H\) in the chosen sequence, giving upper density at least \(1/(2A Q)\). Under \(U(H)=o(F(H))\), one can choose \(H=\exp(CX/L_3(X))\) for every large \(X\), with \(C\) fixed sufficiently large, yielding positive lower density.

**Generalization.** Replace \(2,3,1\) by coprime multiplicatively independent positive bases \(a,c\) with \(a\ge2,c>0\) and any fixed squarefree anchor \(a^{n_0}+c\). Replace \(r_p\) by \(\operatorname{ord}_p(-c/a^{n_0})\) and the progression by \(n=n_0+A(1+Qm)\). Fixed primes dividing \(a c\) are harmless by coprimality (and treat modulus 4 directly when \(a\) is odd). All the rank, radical, period and valuation arguments are unchanged with constants depending on \(a,c,n_0\).

**Remaining gap.** The method does not control common primes with ratio-order primes avoiding every chosen finite \(Q\), unless their residual reciprocal sum converges, and does not independently prove the ordinary early count. It removes a genuine portion of the previously assumed joint-W summability, not the generic ordinary singleton tail. The comparison is with the full \(\sum_{\mathcal W}1/r_p\) assumption in [the existing single-shift anchor note](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/plus-three-early-square-hits.md#-a-weaker-conditional-criterion-via-the-anchor-quotient) and its checked-effective upgrade.

## Exact local-limit density, even without residual positivity

Let \(\delta_Y\) be the finite periodic density of exponents avoiding square factors at all \(p\le Y\); it is computed on the lcm of the corresponding lifted orders. Put \(\delta_\infty=\lim_{Y\to\infty}\delta_Y\). Under \(W_+(H)=o(F(H))\), \(\sum_{p\in\mathcal W_+}1/d_p<\infty\) by the same rank-two \(d_p\gg(\log p)^2\) and partial summation. The ordinary reciprocal periods also have convergent sum \(\sum_{p\ \mathrm{ordinary}}1/(p d_p)\). For fixed \(Y\), all real square losses at \(Y<p\le X\) on \(n\le X\) cost at most \(X\) times these convergent tails plus \(\pi(X)=o(X)\). For \(p>X\), the checked cap still puts every witness below \(H\) at \(X=\lfloor cF(H)\rfloor\) (absolute small \(c\) now suffices); each common prime hits at most \(1+X/d_p\) rows, and an ordinary prime is early and hits at most once. Thus the remaining floor errors are at most \(U(H)+W_+(H)\). Taking the liminf subsequence for \(U\), then sending \(Y\to\infty\), proves the **exact upper density equals \(\delta_\infty\)**. Under \(U=o(F)\), the **natural density exists and equals \(\delta_\infty\)**. Neither exact-density conclusion requires the residual summability; it may leave \(\delta_\infty=0\). The profile sieve in the theorem gives \(\delta_\infty>0\) under that residual condition.

In particular the common-W-free rows alone already have a natural density equal to their own finite periodic limit assuming only \(W_+=o(F)\), since no ordinary early-count bound is needed for that subproblem. This separates the physical high singleton loss (zero density under the count) from the local positivity question. For a quantitative finite-local approximation, \(0\le\delta_Y-\delta_\infty\le\sum_{p>Y,\ \mathrm{ordinary}}1/(p d_p)+\sum_{p>Y,\ \mathcal W_+}1/d_p\), with the second tail \(O(1/\log Y)\) if \(W_+(H)=O(\log H)\).

## Stronger profile: rough-order budget with the surviving part of the base-2 order

For fixed \(Y\ge5\), let \(Q_Y=\prod_{q\le Y}q\) over primes and \(d_{p,>Y}=\prod_{q>Y}q^{v_q(d_p)}\). Define
\[
 B_W(Y)=\sum_{\substack{p>Y,\ p\in\mathcal W_+\\(r_p,Q_Y)=1}}\frac1{d_{p,>Y}},\qquad
 B_O(Y)=\sum_{\substack{p>Y,\ p\text{ ordinary}\\(r_p,Q_Y)=1}}\frac1{p\,d_{p,>Y}}.
\]
One can restrict \(B_O\) to tame-admissible primes \(-3\in\langle2\rangle\bmod p\), since the others never hit. **It is enough that \(B_W(Y)+B_O(Y)<1\) for one fixed \(Y\)** under the same early-hit count hypotheses. In particular \(\liminf_{Y\to\infty}B_W(Y)<1\) suffices: when \((r_p,Q_Y)=1\) and the prime is tame-admissible, \(r_p\mid d_{p,>Y}\), so \(B_O(Y)\ll\sum_{p>Y}1/(p r_p)\to0\). Restricting the ordinary sum to admissible primes is needed for this last comparison; one can do so in its definition.

Use \(Q=Q_Y\), \(M=1\), and \(n=1+A(1+Qm)\), \(A=\prod_{q\le Y}q^{e_q}\). Choose \(E\) greater than every valuation appearing in the finitely many small lifted orders through \(Y\). Average over \(e_q\in[E+1,E+V]\) so every small prime is automatically excluded. The common nonresidual average is exactly the previous \(o(1)\) estimate with \(B=Q^{E+V+1}\). The **ordinary nonresidual** primes also contribute \(o(1)\) in average: any \(q\mid(r_p,Q)\) fixes \(e_q=v_q(d_p)-v_q(r_p)\) by the same exact tame relation, and \(1/t'_p\le Q/(p r_p)\), a summable upper bound for the fixed \(Q\). Thus the ordinary nonresidual average is \(O(Q/V)\sum_p1/(p r_p)=o(1)\). A residual common prime retains the full prime-to-\(Q\) part \(d_{p,>Y}\) in its period; an ordinary one retains \(p d_{p,>Y}\). Therefore the combined reciprocal-period cost can be made arbitrarily close to \(B_W+B_O<1\) for a fixed choice of valuations, without any \(Q_Y\) loss in the residual terms.

For the floor treatment one may simplify both versions above: split ordinary primes at \(C X\) for a fixed \(C>1+A(1+Q)\) after freezing the chosen progression. Every \(p\le CX\) adds a floor error of at most one, \(\pi(CX)=o(X)\). Every larger ordinary prime exceeds \(n\) throughout the block, hence is early and hits at most one row. Use the same effective \(H\) cap and \(U(H)+W_+(H)=o(X)\) on the chosen sequence. The strict budget gives a positive surviving proportion of this progression.

This rough-order budget includes the theorem above: when \(Y\) grows past every prime factor of the fixed \(Q\) from that theorem, \(B_W(Y)\le\sum_{p>Y,\ p\in\mathcal W_+,\ (r_p,Q)=1}1/r_p\to0\). It also separates an additional subfamily automatically. For any fixed \(Y\) and \(\eta>0\), the residual primes for which the \(Y\)-smooth part \(d_p/d_{p,>Y}\le(\log p)^{1-\eta}\) contribute a convergent series, since \(d_p\gg(\log p)^2\) and hence \(1/d_{p,>Y}\ll(\log p)^{-1-\eta}\), summable against \(W_+(H)=o((\log H)L_4(H))\) by partial summation. At the convergence level, the remaining issue is the simultaneous branch with \(Y\)-rough ratio order and anomalously large orders in powers of the fixed primes at most \(Y\). This is not an automatic bound on the full \(B_W(Y)\), let alone on its limit over growing \(Y\).

A useful sufficient form is
\[
 \sum_{p\in\mathcal W_+}\frac{1}{\max(r_p,P^+(d_p))}<\infty.
\]
Indeed any residual term in \(B_W(Y)\) has \(r_p>1\) and \(P^+(d_p)>Y\), and both \(r_p\) and \(P^+(d_p)\) divide \(d_{p,>Y}\). Dominated convergence gives \(B_W(Y)\to0\). In particular the condition follows if \(\max(r_p,P^+(d_p))\gg(\log p)(L_2(p))^{1+\eta}\) on the active common primes for fixed \(\eta>0\), or outside a subfamily already having the displayed convergent reciprocal sum. This is by partial summation against \(W_+(H)=o(F(H))\); the iterated-log factor \(L_4\) is negligible compared with \(L_2^\eta\). Thus one can use either a sufficiently large ratio order **or** a sufficiently large prime divisor of the base-2 order, independently for each prime. Neither distribution on the exceptional common-prime subset is proved here.
