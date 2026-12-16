# Effective abc and the high square-witness tail

*AI-assisted deductions for [Erdős #1102](https://www.erdosproblems.com/1102). The analytic counting hypotheses below remain open.*

Write \(L_k(x)=\log_2^{(k)}x\) for iterated base-two logarithms, used only for sufficiently large \(x\).

## 1. A uniform bound on actual square witnesses

The [pinned Lean statement of effective abc](https://github.com/openai/math/blob/0a7d702ba75d/lean/ComparatorChallenges/EffectiveABC.lean), which passed [independent verification](https://klein.mit.edu/~drew/abc/), gives the radical bound \(\log\operatorname{rad}(abc)>(1-\eta)\log c\) above the threshold
\[
 \log c\ge T(\eta)=2^{D^3},\qquad
 D=2^{S^{50}},\qquad S=2^{\lceil 64000/\eta\rceil}.
\]
Here the triple is primitive and positive and \(0<\eta<1/2\). In particular
\[
 L_3(T(\eta))=50\lceil64000/\eta\rceil+\log_2 3.
\]
For any fixed \(A>3.2\cdot10^6\), choose \(\eta=A/L_3(\log c)\) for large \(c\); the threshold condition holds. This gives the deficit bound \((3.2\cdot10^6+o(1))\log c/L_3(\log c)\).

If \(p^2\mid a^n+b\) with fixed \(a\ge2\) and fixed nonzero \(b\), apply this to the triple from \(a^n,b,a^n+b\), fixing its sign and dividing out the bounded common divisor. The radical of the triple is at most \(O_{a,b}(a^n+|b|)/p\), up to a bounded factor from any prime dividing the fixed coefficients. Thus every square witness satisfies
\[
 \log p\ \le\ (3.2\cdot10^6+o(1))(\log a)\frac{n}{L_3(n)}.
\]
This is uniform in the witnesses and over each fixed finite set of shifts. The same argument for \(n!+b\) gives \(\log p\le(3.2\cdot10^6+o(1))n\log n/L_3(n)\), since \(\log\operatorname{rad}(n!)=O(n)\).

## 2. What eventual nonsquarefreeness of the Fermat rays would force

Fix a squarefree Fermat seed \(F_s=2^{2^s}+1\). If \(2^{2^s r}+1\) is nonsquarefree for all sufficiently large odd primes \(r\), choose one square witness \(p_r\) for each such \(r\). The odd part of its order is either 1 or \(r\); the former comes from the squarefree seed and cannot lift to depth two unless \(r\) divides the fixed seed. Also \(p_r\ne r\) for large \(r\), because \(r\mid2^{2^s r}+1\) would give \(r\mid F_s\). Thus the witnesses are base-2 Wieferich primes of exact order \(2^{s+1}r\), distinct for distinct \(r\). Put \(C_s=3.2\cdot10^6\,2^s\log 2\). The preceding cap gives
\[
 \log p_r\le(C_s+o(1))\,\frac{r}{L_3(r)}.
\]
For any fixed \(\delta>0\), all sufficiently large \(r\le (1-\delta)(\log X)L_4(X)/C_s\) therefore have their chosen witness at most \(X\). The prime number theorem gives
\[
 \liminf_{X\to\infty}
 \frac{\#\{p\le X:p\text{ base-2 Wieferich},\
            \operatorname{ord}_p(2)=2^{s+1}r,\ r\text{ an odd prime}\}\,\log\log X}
      {(\log X)L_4(X)}
 \ \ge\ \frac{1}{C_s}.
\]
The same witnesses and Mertens' theorem give
\[
 \sum_{\substack{p\le X,\ p\text{ base-2 Wieferich}\\
        \operatorname{ord}_p(2)=2^{s+1}r,\ r\text{ an odd prime}}}
 \frac{1}{(\log p)L_4(p)}
 \ \ge\ (1/C_s-o(1))\log\log\log X ,
\]
since for the chosen primes \((\log p_r)L_4(p_r)\le(C_s+o(1))r\). Any upper bound contradicting these necessary inequalities on one squarefree seed slice would prove the desired squarefree infinitude on that slice. Different fixed seeds have disjoint rank sets. Neither required Wieferich upper bound is known here.

## 3. Weaker early-hit hypotheses for \(+3\)

For common base-2/base-3 Wieferich primes \(p\ge5\), put \(r_p=\operatorname{ord}_p(-3/2)\). Their order for this ratio is unchanged modulo \(p^2\): both bases and \(-1\) lie in the subgroup of order \(p-1\) among the units. Hence \(p^2\mid (-3)^{r_p}-2^{r_p}\). The same abc bound applied to \(3^{r_p}\) and \(2^{r_p}\), using their sum or difference as appropriate, gives
\[
 r_p\gg (\log p)L_4(p).
\]
In particular the reciprocal-order assumption in [the individual anchor criterion](plus-three-early-square-hits.md) follows from \(\sum_{p\,\mathrm{common}}\big((\log p)L_4(p)\big)^{-1}<\infty\).

Let \(S(H)\) count all primes \(5\le p\le H\) that genuinely satisfy \(p^2\mid2^n+3\) for at least one \(1\le n<p\). Under the individual criterion's common-prime reciprocal-order assumption, it now suffices that
\[
 \liminf_{H\to\infty}\frac{S(H)}{(\log H)L_4(H)}=0
\]
to obtain positive upper density of squarefree values. To see this, keep the fixed anchor \(n=1+Lm\), the ordinary cutoff \(bX\log X\), and \(1\le m\le X\) from that proof. Choose \(X=\lfloor c_0(\log H)L_4(H)\rfloor\) with small fixed \(c_0>0\); the effective cap puts all square witnesses below \(H\). Ordinary witnesses beyond the cutoff are genuinely early and hit at most once. For common primes with multiplier period at most \(X\), use the convergent reciprocal tail as before, bounding the floor error by the period term. For common primes with period greater than \(X\), each hits at most once; those with \(p>1+LX\) are genuinely early, while those up to that bound are only \(O_L(X/\log X)\) in number. Thus on the stated subsequence all remaining hit losses are \(o(X)\). No bound on the raw number of common Wieferich primes is needed if the actual-hit count is used.

The [multi-translate criterion](plus-three-multi-translate-high-cover.md) likewise only needs a finite liminf of \(V_J(H)/((\log H)L_4(H))\), where \(V_J\) is its genuine primitive early-witness count. In its proof take the same larger \(X=\lfloor c_0(\log H)L_4(H)\rfloor\), with \(c_0\) chosen for the fixed anchor modulus; the additive term \(3^j\) has no effect on the leading cap for each fixed finite list of prime \(j\)'s. The high-witness injection gives order \(KX\) distinct primes for any fixed cohort of \(K\) failing good shifts, so bounded liminf permits only finitely many such failures. The multi-translate reciprocal condition \(\sum_{p\,\mathrm{common}}\log(2r_p)/r_p<\infty\) is implied by the corresponding sum of \(\log\log p/((\log p)L_4(p))\), using the lower bound on \(r_p\). These are weaker requirements than before, but they are not proved by abc.


## 4. Exact-once mass at individual cyclotomic orders

There is also a positive consequence of the checked bound that does not require a Wieferich count. For \(m>1\), let
\[
 R_m=\prod_{\substack{p:\ \operatorname{ord}_p(2)=m\\v_p(\Phi_m(2))=1}}p .
\]
Then, with an absolute implied constant,
\[
 \log R_m\ \ge\ \varphi(m)\log2
       -O\!\left(\frac{m}{L_3(m)}+\log m\right).
\]
In particular \(\log R_m=(1-o(1))\varphi(m)\log2\) on a density-one set of orders, and on every sequence of orders with \(\varphi(m)/m\) bounded away from zero. Thus every sufficiently large order on a fixed prime-support grid has a primitive factor to valuation one. This is a statement about exact orders and their individual layers, not squarefreeness of those layers.

To prove it let \(V=2^m-1\). The abc bound for \(1+V=2^m\) gives
\[
 \log V-\log\operatorname{rad}(V)\ll m/L_3(m).
\]
The full sum \(\sum_{p:\,v_p(V)\ge2}v_p(V)\log p\) is at most twice that defect. Every prime dividing \(\Phi_m(2)\) either has exact order \(m\) or divides \(m\) and occurs at depth one in the layer, by the order and lifting formula for cyclotomic factors. The latter primes contribute at most \(\log m\); repeated primitive factors contribute at most the full sum above. Finally
\(\log\Phi_m(2)=\varphi(m)\log2+O(1)\) by its Möbius product and the convergent sum of \(|\log(1-2^{-d})|\). This proves the estimate. The density-one assertion follows from \(\sum_{m\le X}m/\varphi(m)=O(X)\) by the divisor expansion of \(m/\varphi(m)\). In particular the fraction with \(\varphi(m)/m<L_3(X)^{-1/2}\) tends to zero, and one may discard \(m\le\sqrt X\). For fixed support, the ratio is bounded below by the product of \(1-1/p\) over its support primes.

As a concrete recurrence consequence, arbitrary finite assignments of positive exact valuations to exponent translates \(2^{n+j}\pm1\) can be realized simultaneously on one progression, using distinct primes. Fix \(n_0\) so every \(n_0+j>0\), and fix the dyadic valuations of these exponents by prescribing the residue of \(n\) modulo a sufficiently high power of two. For each assignment choose a new large odd prime \(r\), larger than all primes chosen previously. For a plus sign with \(s=v_2(n_0+j)\), choose an exact-once prime \(p\) from order \(2^{s+1}r\); for a minus sign use order \(r\). These primes exist for all large \(r\) by the estimate just proved and satisfy \(p>r\). If the desired valuation is \(e\), impose \(r\mid n+j\) and \(n+j\equiv p^{e-1}\bmod p^e\), so the exponent's \(p\)-valuation is exactly \(e-1\). The odd moduli \(r p^e\) are pairwise coprime and independent of the dyadic prescription. Lifting from each exact-once prime now gives exactly the assigned valuation. This extends the [finite forced-square patterns](fermat-squarefree-rank-reductions.md) to exact depths even when different assignments use the same exponent.
