# Fixed-shift squarefreedom is not determined by factorial p-adic distances

*AI-assisted proof note, December 2026. This is an unconditional comparison result for profinite sequences, not a theorem about squarefree values of genuine shifted factorials. The comparisons do not retain the factorial recurrence.*

For a prime \(p\), write \(v_p\) for the usual valuation on \(\mathbb Z_p\), with \(v_p(0)=\infty\). A profinite integer \(A=(A_p)_p\in\widehat{\mathbb Z}=\prod_p\mathbb Z_p\) is called squarefree here if \(v_p(A_p)\le1\) for every prime \(p\). This agrees with the ordinary definition for a positive integer.

**Theorem.** Fix any nondecreasing real function \(\omega(X)\to\infty\). There are two sequences \(A_n^+,A_n^-\in\widehat{\mathbb Z}\) with all of the following properties.

1. For each prime \(p\), all \(n,m\ge1\), and either model,
   \[
   A^\pm_{n,p}\equiv n!\pmod p,\qquad
   v_p(A^\pm_{n,p})=v_p(n!),\qquad
   v_p(A^\pm_{n,p}-A^\pm_{m,p})=v_p(n!-m!).
   \]
   In particular the full equality partitions of labelled factorial rows at every power \(p^k\), including all local fibre sizes and their reductions modulo lower powers, agree with the genuine factorials, with higher residue labels permitted to be permuted.
2. The coordinate is exactly \(n!\) whenever \(n\ge p\), or \(n!\le p/3\) with \(n<p\). Thus for each fixed row only finitely many coordinates are changed; for every fixed prime the whole tail is unchanged. For each large prime even among the exterior rows \(1\le n<p\), all but \(O(p^{2/3}\log p)\) coordinates are unchanged in either model. The exact protected initial block reaches \((1+o(1))\log p/\log\log p\).
3. In the plus model, for every fixed positive squarefree integer \(c\), every sufficiently late \(A_n^++c\) is squarefree.
4. In the minus model, for every fixed positive integer \(c\) and every \(e\ge2\), there are infinitely many distinct \(n,p\) with \(p>n\) and \(v_p(A^-_{n,p}+c)=e\). For every fixed squarefree \(c\), nevertheless the number of nonsquarefree rows \(n\le X\) is \(O_c(X^{2/3}\omega(X)+1)\). In particular the sequence of bad exterior contacts can be chosen so sparse that a prescribed slowly increasing count still gives a density-zero set of bad rows.

Neither construction asserts that the profinite row values come from ordinary integers. Indeed, if one altered row came from an integer, its difference from \(n!\) would vanish in \(\mathbb Z_p\) at each unchanged coordinate, which is impossible unless that difference is zero.

## 1. Gap bound and sparse lift swaps

Fix a prime \(p\), a nonzero residue \(b\bmod p\), and a positive real \(T\). The number of \(1\le n\le T\) with \(n<p\) and \(n!\equiv b\bmod p\) is \(O(1+T^{2/3})\), with an absolute constant uniform in \(p,b\). To prove it, sort the rows. An adjacent gap \(h\) has starting row \(t\) satisfying
\[
                  \prod_{j=1}^h(t+j)-1=0\quad\bmod p.
\]
For each fixed \(h\) there are at most \(h\) starting rows, because the monic polynomial of degree \(h\) is nonzero, and the starting residues are distinct since the rows lie below \(p\). The gaps up to \(H\) therefore number \(O(H^2)\), and larger gaps number at most \(T/H\). Take \(H=\max(1,\lfloor T^{1/3}\rfloor)\).

Work with the negative coordinate \(z=-n!\), so that its congruence to \(c\) modulo \(p^2\) is the obstruction. In each unit class modulo \(p\), there are \(O(p^{2/3})\) different \(p^2\)-balls represented by rows \(n<p\). But at least \(\lfloor p/2\rfloor\) residues in each such class have representatives in
\[
                 U_p=[\,\lceil p^2/2\rceil,\ p^2-1\,]\cap\mathbb Z .
\]
Take \(L_p=\lfloor\log p\rfloor\). For every represented ball with a low representative in \([1,L_p]\), swap it with an unrepresented ball in its own tame class whose representative belongs to \(U_p\). For large \(p\) there is room by the displayed counts. There is at most one low ball in each tame class because \(L_p<p\), so these swaps have disjoint supports. Each protected ball is represented and upper: if \(n!\le p/3\), the representative of its negative is \(p^2-n!\in U_p\). Thus no protected ball is swapped. The permutation is the identity elsewhere, in particular on the nonunit class. Only \(O(p^{2/3}L_p)\) represented rows can be affected, by the gap bound applied to each low ball’s tame class.

To implement the permutation on \(\mathbb Z_p\), on a ball represented by \(u\in\{0,\ldots,p^2-1\}\) use translation by \(\pi(u)-u\), where \(\pi(u)\) is its assigned representative. This map \(g_p\) is a bijective isometry: if two points lie in the same ball their difference is preserved exactly; if not, the valuation is either zero or one and is preserved by the tame-class permutation. It fixes zero, preserves individual valuations, and is the identity on protected balls. At the finitely many small primes take \(g_p\) to be the identity everywhere.

## 2. The eventually squarefree model

Set \(A^+_{n,p}=-g_p(-n!)\). The local agreements and all-depth distance equalities follow from the isometries. For \(n\ge p\), the factorial is a nonunit, so it is fixed exactly. For each fixed row \(n\), the condition \(n!\le p/3\) protects it at every sufficiently large \(p\). The exact recurrence can therefore fail at a given prime only at indices adjacent to one of its \(O(p^{2/3}\log p)\) altered rows; the theorem does not require those failures to vanish. The growth of the protected length is Stirling's formula, or the usual logarithmic factorial estimate.

For fixed \(c>0\) and sufficiently large \(p\) with \(L_p\ge c\), an exterior contact \(n<p\) is impossible: the image of the represented balls avoids the entire interval \([1,L_p]\). The finitely many remaining exterior primes only involve the finitely many rows below those primes. On the rows \(n\ge p\) the content is unchanged. When \(p\nmid c\) such a row cannot be bad at \(p\), and when \(p\mid c\) and \(c\) is squarefree it cannot be bad once \(n\ge2p\), since \(p^2\mid n!\). Thus every squarefree positive translate is eventually squarefree in the plus model.

## 3. Swaps imposing recurring exterior failures

Enumerate requirements \((c,e,j)\) with \(c\ge1,e\ge2,j\ge1\). For requirement \(i\) choose an integer \(n_i\) larger than all prior designated primes and as large as needed below, with \(n_i\ge2c_i\) and \(\log n_i>c_i+1\). For every prime \(\ell\le n_i\), the integer \(n_i!/c_i\) is divisible by \(\ell\) (for \(\ell\mid c_i\), \(\lfloor n_i/\ell\rfloor\ge v_\ell(c_i)+1\) when \(n_i\ge2c_i\)). A prime divisor \(p_i\) of \(n_i!/c_i+1\) is therefore larger than \(n_i\). It is an actual first-power contact: \(n_i!\equiv-c_i\bmod p_i\). In particular \(p_i>2c_i\), and the choices give distinct primes and distinct designated rows.

At this prime write \(r_i\) for the residue ball containing \(g_{p_i}(-n_i!)\). The ball represented by \(c_i\le L_{p_i}\) is unused by exterior rows and lies in the same tame fibre, but is distinct from \(r_i\). Neither ball can be occupied by a protected row: its tame value is \(c_i<p_i/2\), but a protected row \(n'<p_i\) has \(-n'!\bmod p_i\) represented by a number at least \(2p_i/3\). (Rows \(n'\ge p_i\) are nonunits.) Swap these two balls. Use translation on the first by
\[
                c_i-p_i^{e_i}-g_{p_i}(-n_i!),
\]
and on the other by its negative, keeping the other balls fixed. This is another bijective isometry and preserves all the protected points. Its composition with \(g_{p_i}\) makes the new negative coordinate of the designated row exactly \(c_i-p_i^{e_i}\) in \(\mathbb Z_{p_i}\). At other primes use \(g_p\) unchanged, and define \(A^-_{n,p}\) as the negative of the resulting coordinate. The assigned exterior contact has exact valuation \(e_i\). The infinite list of requirements gives every stated recurrence while retaining every pairwise distance. Each extra swap affects at most \(O(p_i^{2/3})\) exterior rows, since it changes only one tame fibre.

For the quantitative sparsity, first replace \(\omega(X)\) by \(\min(\omega(X),\log(X+2))\) if necessary. Choose positive integers \(M_i\) tending to infinity such that \(\omega(X)\ge i\) for all \(X\ge M_i\), and choose \(n_i>M_i!+M_i\). For a fixed \(c\), the new low ball at any selected prime \(p_i\) for which \(L_{p_i}\ge c\) can cause a new obstruction only if \(c=c_i\): both are then below \(p_i\) and have to be equal as integer representatives of the ball. A new bad row \(n\le X\) at such a prime also satisfies the genuine tame condition \(p_i\mid n!+c\), so for \(X\ge c\) the prime is at most \(X!+X\). In particular \(X>M_i\) and \(i\le\omega(X)\). For each such prime the number of eligible rows is \(O(1+X^{2/3})\) by the gap bound. The finitely many early obstructions of the plus model and small selected-prime obstructions contribute \(O_c(1)\). This proves the claimed sparsity while retaining infinitely many failures.

## Modular cross-check

Using exact integer arithmetic modulo \(p^5\), the swap rules were checked at 35 small primes (including 1009 and 1013). All 4,562,159 labelled row pairs retained their truncated difference valuation in the plus model and in each tested minus model; the latter included 96 prescribed depth-four contacts. The protected rows and the unchanged tame values were also checked. This is only a finite check of the formulas; the theorem uses the exact valuation argument above.

## Scope

Earlier [integer smooth-radical comparisons](factorial-exact-radical-smooth-comparisons.md) preserve archimedean closeness and exact factorial prime supports, and can force bad behavior after sparse modifications of the factorial recurrence. The preservation proved here is different: both comparisons give exactly the actual tame factorial values at **every** prime, exactly the actual pairwise distances at **every** depth, and even agree with the actual factorial in all but finitely many prime coordinates of each row. Those data do not encode the exact positions of the exterior lifted balls relative to a fixed translating integer. The profinite constructions do not preserve the prescribed factorial recurrence or assert any recurrence or eventual squarefreeness for the true shifted factorials.


## 4. Genuine first-power witnesses close to the endpoint

The planted primes can, moreover, be drawn from ordinary prime divisors of the genuine shifted factorial in the near-endpoint range. The step below uses the [rational-shift distinct-prime matching theorem](factorial-joint-large-prime-matching.md), which extends the Taylor phase method of [Convariance](https://hexagonmath.org/pdf/2612.01395v1). It concerns a first power of the prime only.

**Corollary.** Fix a nonzero integer \(c\) and a real \(C>1\). Writing \(\mathcal P_{c,C}(X)\) for the primes \(p\le X\) which admit a positive \(n<p\) with \(p\mid n!+c\) and
\[
                         p-n\le C n/\log n,
\]
one has
\[
        \liminf_{X\to\infty}\frac{\#\mathcal P_{c,C}(X)}{\log X/\log\log X}
        \ \ge\ 1-\frac1C.
\]
In particular the least prime factor greater than \(n\) is \(n(1+o(1))\) along an infinite sequence of rows for each such \(c\).

Indeed, put \(H=\lfloor\log X/\log\log X\rfloor\). Apply the matching theorem with the one rational shift \(f_h=-(-1)^h/c\), for \(h\le H\). It assigns distinct primes \(p>H\) dividing \(c h!-(-1)^h\) to all but \(o(H)\) choices of \(h\), after harmless deletion of bounded initial rows or a common sign. Every matched prime is at most \(X\), since
\[
         \log(|c|H!+1)
       \le H\log H+O_c(1)
       \le \log X-\frac{\log X\,\log\log\log X}{\log\log X}+O_c(1)
\]
for large \(X\). Fix \(1/C<a<1\). The prime number theorem bounds the number of matched primes at most \(aH\log H\) by \((a+o(1))H\). Keep all the others. For any kept pair put \(n=p-1-h\); it is positive for large \(X\), and Wilson gives
\[
              n!(-1)^h h!\equiv-1\pmod p .
\]
The marker congruence \(c h!\equiv(-1)^h\bmod p\) implies \(n!\equiv-c\bmod p\). Since \(t/\log t\) is increasing for large \(t\), \(p>aH\log H\) gives \(p/\log p\ge(a-o(1))H\). Also \(n=p-O(H)\sim p\) uniformly. It follows that \(p-n\le(a^{-1}+o(1)) n/\log n<C n/\log n\). There are at least \((1-a-o(1))H\) distinct primes left. Taking the lower limit and then \(a\downarrow1/C\) proves the inequality.

The primes and rows from this corollary tend to infinity. Thus in the profinite construction one may take these near-endpoint contacts instead of the initial elementary prime choices, for example with \(C=2\). For any nominated fixed depth \(e\) these choices can satisfy \(p^e\le n!+c\), the size bound that a genuine \(e\)-th-power divisor would have to satisfy. One may additionally add requirements with \(e\) chosen as the greatest integer with \(p^e\le n!+c\); because \(p=n+O(n/\log n)\), this gives \(e=n-(1+o(1))n/\log n\). The construction plants that depth in the comparison, not in the actual shifted factorial.


## 5. Rigidity for archimedean integer comparisons

There is no corresponding flexibility if ordinary integer values stay close to factorials while preserving enough of the actual adjacent-difference divisibility. For an ordinary integer sequence \(B_n\), write
\[
  D_n=n!-(n-1)!=(n-1)(n-1)!,\qquad
  Q_n=\frac{D_n}{\gcd(D_n,B_n-B_{n-1})},\qquad
  \epsilon_n=\max_{j\in\{n-1,n\}}\left|\frac{B_j}{j!}-1\right|.
\]
If \(Q_n\epsilon_n\to0\), then there is a fixed integer \(K\) such that \(B_n=n!+K\) for all sufficiently large \(n\). Indeed both \(D_n\) and \(B_n-B_{n-1}\) are divisible by \(D_n/Q_n\), whereas
\[
  |B_n-B_{n-1}-D_n|\le \epsilon_n(n!+(n-1)!)=o(D_n/Q_n).
\]
Thus the difference is eventually zero, and summing adjacent differences gives the result. If furthermore \(v_\ell(B_n)\to\infty\) for any one fixed prime \(\ell\), then \(K=0\).

In particular an integer comparison with \(B_n/n!\to1\) that retains the actual lower valuations of adjacent differences at all primes at most \(n\) has \(Q_n=1\), since every prime factor of \(D_n\) is at most \(n\). This shows exactly where the profinite setting differs: the full local distances by themselves allow the two tails above, but adding the ordinary integer difference size can remove that freedom.


## 6. A recurrence-preserving trade-off up to the second digit

There is a separate profinite comparison preserving the actual factorial recurrence modulo \(p^2\) at every step simultaneously. Unlike the preceding exact-ball comparisons, it does not keep the initial factorial value at every prime to all depths.

At each prime choose a unit \(\lambda_p\in1+p\mathbb Z_p\), and define
\[
 B_{n,p}=\begin{cases}\lambda_p n!,&n<p,\\ n!,&n\ge p.\end{cases}
\]
For two indices below \(p\), the difference is multiplied by a unit; for two indices at least \(p\), it is unchanged; across the boundary it is a unit before and after. Thus all actual valuations, pairwise distances and tame values are retained. The recurrence \(B_{n+1,p}=(n+1)B_{n,p}\) is exact except at \(n=p-1\), where the difference is \((1-\lambda_p)p!\), divisible by \(p^2\).

For all sufficiently large \(p\), choose \(\lambda_p\bmod p^2\) among the \(p\) lifts of 1 so as to avoid every second-depth exterior contact for \(1\le c\le\lfloor\log p\rfloor\). For each such \(c\), at most \(O(p^{2/3})\) genuine tame rows \(n<p\) solve \(n!\equiv-c\bmod p\), by the gap bound in the main proof. Each row forbids precisely one lift, so altogether at most \(O(p^{2/3}\log p)<p\) lifts are forbidden. Any remaining lift works. At finitely many small primes use \(\lambda_p=1\). This gives eventual squarefreeness in the profinite model for every fixed positive squarefree shift, by exactly the same finite-prime argument as before.

For the opposite model, choose a sparse sequence of true tame contacts \((n_i,p_i,c_i)\) with \(p_i>n_i\), covering infinitely many requirements for every positive \(c\) and every depth \(e\ge2\), as in sections 3–4. At \(p_i\) replace the selected \(\lambda_{p_i}\) by the unit \((-c_i+p_i^{e_i})/n_i!\), which is congruent to 1 modulo \(p_i\). The designated exterior hit has exact depth \(e_i\), and the recurrence modulo \(p_i^2\), valuations and distances are still retained. For a fixed \(c\), any added bad row \(n\le X\) requires \(p_i\mid n!+c\), so the same sparse choice \(p_i>M_i!+M_i\) bounds the number of contributing selected primes by \(\omega(X)\) for sufficiently large \(X\). Each prime contributes \(O(1+X^{2/3})\) eligible tame rows; the finitely many early contributions are harmless. Thus all fixed squarefree shifts can again have density-one good rows but infinitely many exact failures at every depth.

This comparison trades agreement at the initial lift \(B_{1,p}=1\) for exact recurrence modulo \(p^2\) everywhere. Imposing both \(B_{1,p}=1\bmod p^2\) and the recurrence modulo \(p^2\) from every step would force the genuine factorial residues by induction. Hence the new comparison is genuinely profinite and sharply identifies another missing piece of exact information; it is not an integer recurrence counterexample.
