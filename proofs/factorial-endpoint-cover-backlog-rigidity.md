# What a near-complete shifted-factorial endpoint cover would force

These are necessary conditions on a hypothetical endpoint cover, not a proof that the cover fails. They supplement the [prime-free aperture theorem](factorial-endpoint-averaged-prime-aperture.md).

Fix a nonzero integer \(c\) and a parity on which \(M_s=|c\,s!-(-1)^s|\) never vanishes. Use the aperture baseline \(G_*\) from the earlier note, and let \(G(t)=G_*(t)+O(t^{1/4}\log t)\) be eventually increasing with \(G'(t)\sim t^{-1/2}\). Let \(T(Y)\) count the rows \(n\le Y\) of the chosen parity with no prime \(n<p\le n+G(n)\) dividing \(n!+c\) to the desired depth (at least one, or any prescribed depth). On each other row choose one actual witness \(p_n\), arbitrarily. Its Wilson complement is \(s_n=p_n-1-n\).

* If \(T(Y)=o(Y)\), then in every fixed band \(a\sqrt X\le s\le b\sqrt X\), all but \(o(\sqrt X)\) eligible parents \(s\) would have \((1-o(1))s\log s\) of their marker's logarithmic prime-factor mass in distinct **exact-once** selected primes \(p=(1+o(1))s^2/4\). In particular they would have at least \((1-o(1))s/2\) such primes.
* If \(T(Y)=O(Y^{3/4}\log Y)\), then in every fixed interval \(aX\le p\le bX\) there would be \(\gg_{a,b} X/\log X\) distinct primes each selected on \(\Theta_{a,b}(\log X)\) physical rows with their complements in a single block of length \(O_{a,b}(X^{1/4}\log X)\). On these complements the prime divides the marker exactly once, despite inheriting the prescribed depth on the physical rows. Constants may also depend on \(c\), \(G\), and the constant in the cover hypothesis.

For a fixed finite shift menu the conclusions hold separately for every shift if a covered row is required to have a witness for **every** shift and \(T\) counts rows failing that requirement. This last formulation does not apply to covering just one shift per row.

## The unused budget and the delay moment

Let \(f(s)=G^{-1}(s+1)\) when the inverse is defined, with an arbitrary bounded convention for the finitely many small complements. The witness eligibility implies \(n\ge f(s_n)\) for large \(s_n\). Wilson's theorem gives \(p_n\mid M_{s_n}\), and for fixed \(s\) the selected primes cannot be reused on another physical row, since \(n=p_n-1-s\). Thus
\[
U(Y)=\sum_{\substack{s\le G(Y)-1\\s\ {\rm eligible}}}
\left(\log M_s-\sum_{\substack{n\le Y\ {\rm covered}\\s_n=s}}\log p_n\right)\ge0.
\]
By Stirling and the defining baseline, its total capacity is
\(\frac Y2(\log Y-1)+O(Y^{3/4}(\log Y)^2)\). Each chosen prime contributes at least \(\log n\), so
\[
U(Y)\ll Y^{3/4}(\log Y)^2+T(Y)\log Y.
\tag{1}
\]
Each chosen row \(n\) in a fixed range \(AX\le n\le BX\), \(0<A<B\), contributes its unused weight to \(U(Y)\) throughout \(\max(f(s_n),AX/2)\le Y<n\). Integrating (1), and using \(\log p_n\asymp\log X\), yields
\[
\sum_{AX\le n\le BX\ {\rm covered}}\min(n-f(s_n),AX/2)
\ll_{A,B} X\big(X^{3/4}\log X+T(BX)\big).
\tag{2}
\]
We have \(f(s)=(s^2/4)(1+O(1/\log s))\) as \(s\to\infty\), and \(f'(s)\sim s/2\) wherever \(G\) is differentiable as assumed. The estimate of \(f\) by \(s^2/4\) is only for the relative scale. In what follows the microscopic prime intervals are centered using \(f\) itself.

## Factorization concentration

When \(T(Y)=o(Y)\), choose \(D=o(X)\) so that \(D\gg X^{3/4}\log X+T(BX)\) by a factor tending to infinity. In any fixed parent band \([a\sqrt X,b\sqrt X]\) choose \(A<a^2/4\) and \(B>b^2/4\). The chosen children assigned to this band by \(BX\) must be at least \(AX\) for large \(X\). Equation (2) gives only \(o(X)\) such children with delay greater than \(D\); their total log weight is \(o(X\log X)\). By (1), at \(BX\) all not-yet-assigned prime powers and leftover multiplicities of assigned primes contribute only \(o(X\log X)\) of backlog. In particular, the selected weights attached to primes of valuation at least two in their markers total at most that backlog, since using them once leaves at least the same weight behind.

After removing all these contributions, the remaining selected factors have valuation one in their markers, and each has \(p=f(s)+O(D+\sqrt X)=(1+o(1))s^2/4\). Thus the total exceptional mass over the parent band is \(o(X\log X)\). Each marker has mass \((1+o(1))s\log s\asymp\sqrt X\log X\). Markov's inequality gives exceptional mass \(o(s\log s)\) in all but \(o(\sqrt X)\) parents, proving the first assertion. Each counted prime contributes \((2+o(1))\log s\).

## Mandatory clusters

Under the stronger hypothesis take \(D=C X^{3/4}\log X\) with sufficiently large fixed \(C\). To localize the prime count to \([aX,bX]\), restrict the physical rows to a fixed proper interior subinterval of comparable length. Their primes lie inside \([aX,bX]\) since \(p_n=n+O(\sqrt X)\). There are still \(\gg_{a,b}X\) chosen rows of delay at most \(D\) by (2). Discarding primes whose marker valuation exceeds one costs \(O(X^{3/4}\log X)=o(X)\) rows from (1). This leaves \(\gg_{a,b}X\) chosen rows.

Partition the applicable \(s\asymp\sqrt X\) into disjoint blocks of width \(H\asymp D/\sqrt X\). For a block, \(p_n=f(s_n)+s_n+1+O(D)\) lies in an interval of length \(O(D)\). Block-prime intervals have increasing centers separated by \(\asymp D\), so each prime belongs to \(O(1)\) blocks. Brun–Titchmarsh bounds each block's possible primes by \(O(D/\log X)\); there are \(O(X/D)\) blocks. Hence at most \(O(X/\log X)\) pairs (prime, block) can occur.

For fixed parent \(s\) and even positive gap \(h\), the shared-prime condition is
\(p\mid \prod_{j=1}^h(s+j)-1\). The log size is \(O(h\log X)\), so at most \(O(h)\) primes \(p\asymp X\) can occur for that pair. A (prime, block) pair with at least \(t\ge3\) selected parents contributes \(\gg t\) consecutive parent gaps of size at most \(O(H/t)\), since the total diameter is at most \(H\). Summing the short gaps over all \(O(\sqrt X)\) parent starts shows that the number of (prime, block) pairs with occupancy at least \(t\) is \(O(\sqrt X H^2/t^3)=O(X(\log X)^2/t^3)\). This remains valid after the exact-once deletion. Pairs with occupancy below \(\eta\log X\) account for \(O(\eta X)\) rows by the total pair count. Pairs above \(R\log X\) account for \(O(X/R^2)\) by summing the tail. With fixed small \(\eta\) and large \(R\), the middle occupancies carry \(\gg X\) rows and give \(\gg X/\log X\) pairs. Since each prime lies in only \(O(1)\) blocks, this proves the asserted count of distinct primes.

For a menu covered simultaneously, run (1)–(2) separately for each label's witness, using the same \(T\). Each marker budget sees the full parity row mass minus the uncovered rows, so all arguments apply for every fixed shift in the menu. In contrast, if one may cover only one shift per row, the sum of the marker budgets can have leading-order slack.

Neither existing lower bounds on large prime factors nor distinct-prime matchings force unused marker mass outside the required annulus. These conditions therefore do not yet contradict a near-complete cover.
