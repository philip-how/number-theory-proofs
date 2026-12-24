# A necessary high-wild-lift anomaly against the actual tame-incidence budget

*AI-assisted partial result for fixed shifts. This uses the actual first-level prime divisors of each anchored integer, not an assumed distribution of tame logarithms. It identifies a necessary wild-lift discrepancy on many individual rows of a hypothetical eventual-bad cover with sufficiently few native Wieferich owners. It does not bound the actual discrepancy from above and is not a squarefree-infinitude theorem.*

Use the setup of the [preceding actual full-wild private-owner isolation note](dyadic-actual-native-owner-height-capacity.md#5-isolating-the-full-wild-ordinary-private-branch): fixed integers \(b\ge2,c\ne0\) coprime, squarefree seed \(b^{n_0}+c\), \(n_0\ge1\), and \(u=-c/b^{n_0}\). Consider genuine anchored rows
\[
                         A_m=b^{n_0+Hm}+c,\quad 1\le m\le M .
\]
The anchor is a positive integer \(H\); all \(A_m\) are nonzero. For a prefix endpoint \(N\ge n_0+H\) take \(M=\lfloor(N-n_0)/H\rfloor\), so \(n_0+HM\le N<n_0+H(M+1)\); for an exactly specified anchored prefix one may take \(N=n_0+HM\). An odd prime \(p\nmid b c\) is native ordinary if \(\operatorname{ord}_{p^2}b=p\operatorname{ord}_p b\). It is full-wild for the target if \(q_p=\operatorname{ord}_{p^2}u=p\operatorname{ord}_p u\). These definitions depend on the fixed seed and rational target, not on the chosen multiplier. Fix a real constant \(\lambda>0\) and put \(Y=\lambda M\log M\), taking \(M\) large enough that \(Y>M\).

Let \(\mathcal T_m(Y)\) consist of the distinct native ordinary, full-wild target primes \(p>Y\), \(p\nmid H\), that actually divide \(A_m\) at least once. Thus this is its **actual tame-incidence set**, not a list of admissible primes or a model of tame phase allocation. Define
\[
   W_m(Y)=\sum_{p\in\mathcal T_m(Y)}\frac1{p-1},\qquad
   B_m(Y)=\#\{p\in\mathcal T_m(Y):p^2\mid A_m\}.                    \tag{1}
\]
For native ordinary \(p\nmid H\), the order of \(b^H\) modulo \(p^2\) is \(p\,\operatorname{ord}_p(b^H)\). If the tame phase exists, one of its \(p\) lifts gives a square contact. For a full-wild target its unique square lift is nonzero modulo \(p\), because an exponent divisible by \(p\) would give an order prime to \(p\); hence among the \(p-1\) nonzero lifts exactly one is a square contact. Since \(p>Y>M\), our sampled positive \(m\) is always nonzero modulo \(p\). Thus \(1/(p-1)\) in (1) is the finite, single-prime reference weight for a uniform nonzero wild lift, conditional on its actual tame incidence. We make no assertion that the actual lifts on the sampled interval are uniform, or independent across primes. Replacing \(1/(p-1)\) by \(1/p\) would have the same asymptotic bounds.

### Uniform deterministic upper bound on the reference weight

Distinct prime factors of \(|A_m|\) have product at most \(|A_m|\). Since \(\log |A_m|\le C_{b,c,n_0} HM\) uniformly, the elementary size bound gives
\[
 W_m(Y)\le
      \frac{2}{Y\log Y}\sum_{p\mid A_m,\ p>Y}\log p
                  \ll_{b,c,n_0,\lambda}\frac{H}{(\log M)^2}.        \tag{2}
\]
For large \(H\) a different uniform estimate is sharper. Put \(Z=\max(Y,HM)\). Then
\[
 \begin{aligned}
 W_m(Y)
   &\le \sum_{Y<p\le Z}\frac1{p-1}
                      +\frac{2\log |A_m|}{Z\log Z}\\
   &\le \log\!\left(\frac{\log Z}{\log Y}\right)+o(1)
                      +O_{b,c,n_0}(1/\log M)\\
   &\le \log\!\left(1+\frac{\log H}{\log M}\right)+o(1),              \tag{3}
 \end{aligned}
\]
uniformly in \(m\) and \(H\) as \(M\to\infty\). The prime reciprocal sum uses Mertens at both endpoints \(Z\ge Y\to\infty\); the accumulated error from replacing \(1/(p-1)\) by \(1/p\) is \(O(1/Y)\). The prime-factor tail above \(Z\) uses the same log-mass bound as (2). Since \(Z\ge HM\) and \(\log Y\ge\log M\) eventually, these bounds apply even for growing \(H\). In particular for \(H=M^{o(1)}\),
\[
                       \sup_{1\le m\le M} W_m(Y)=o(1).               \tag{4}
\]
For fixed \(H\) the stronger estimate (2) gives \(O((\log M)^{-2})\) uniformly.

### Necessary rowwise wild-lift discrepancy under an eventual-bad cover

Write \(R(N)\) for the number of distinct actual native Wieferich owners by index \(N\). Suppose the fixed shift is eventually nonsquarefree. On any infinite prefix subsequence with
\[
                       R(N)=o\bigl(\sqrt{\log N}\log\log N\bigr),    \tag{5}
\]
there are anchored prefixes \(H=H(N)=N^{o(1)}\), \(M=\lfloor(N-n_0)/H\rfloor=N^{1-o(1)}\) for which the actual high full-wild square-owner rows satisfy
\[
              \#\{1\le m\le M:B_m(\lambda M\log M)\ge1\}
                             \ge c_\lambda M                       \tag{6}
\]
for any fixed sufficiently small \(\lambda>0\), with \(c_\lambda>0\) fixed. Under the explicitly named checked rational abc input in §3 of the [preceding note](dyadic-actual-native-owner-height-capacity.md), one may replace (5) by \(R(N)=o(\sqrt{\log N}\log\log N\sqrt{\log\log\log N})\).

Here (6) follows from the actual finite phase count of §5 in that note, but using **the number of rows with some high full-wild owner** for that term of the union bound, not the number of distinct primes. For clarity, with either assumed low-native-count scale choose a native reciprocal cap \(\delta>0\), \(\delta+\lambda<1\), and choose \(Q\to\infty\) with \(R(N)/Q=o(1)\) and \(Q=o(\sqrt{\log N}\log\log N)\) in the elementary case (or \(Q\) little-oh of the displayed enhanced scale in the checked abc case). Such \(Q\) exists by the assumed little-oh bound, even if \(R(N)\) is bounded. The pure excess native order anchor has log cost \(O(Q^2/(\log Q)^2+Q)=o(\log N)\) by the raw cyclotomic capacity; in the checked abc case use \(O(Q^2/((\log Q)^2 L_2 Q)+Q)=o(\log N)\), where \(L_2 Q=\log\log Q\) for large \(Q\). This last little-oh holds uniformly if \(Q\) is chosen below the enhanced scale: split \(Q\le(\log N)^{1/4}\) or larger, in which case \(L_2 Q\sim\log\log\log N\). The anchor is supported on primes at most \(Q\), absorbs all small square periods, and has native reciprocal cost at most \(\delta+R(N)/Q\). The ordinary recurrent tail is \(2S_u(Q)=o(1)\). Regular ordinary private owners at primes \(p\le Y\) cost at most \(\pi(Y)=(\lambda+o(1))M\); larger private ordinary owners are full-wild and among the actual rows \(B_m(Y)\ge1\). The native rounding cost is \(R(N)/M=o(1)\). Thus eventual badness yields (6), with any \(c_\lambda<1-\delta-\lambda\) for large \(N\). No total prefix-owner count assumption is needed.

On **every one** of the rows counted in (6), (4) and \(B_m(Y)\ge1\) imply
\[
                  B_m(Y)-W_m(Y)\ge1-o(1),\qquad
                  B_m(Y)/W_m(Y)\longrightarrow\infty               \tag{7}
\]
uniformly among those rows (the denominator is positive there). Consequently
\[
      \sum_{m\le M}\bigl(B_m(Y)-W_m(Y)\bigr)\ge (c_\lambda-o(1))M,
 \qquad
      \frac{\sum_{m\le M}B_m(Y)}{\sum_{m\le M}W_m(Y)}
                                      \longrightarrow\infty .     \tag{8}
\]
This is a rowwise and aggregate necessary discrepancy against the actual tame-incidence reference budget. No assumed uniformity of the least tame phase normalized by \(p\) is involved.

There is also a fixed-anchor version useful when the native reciprocal-order sum \(\sum_{p\text{ native Wieferich owner}}1/q_p\) converges and \(R(N)=o(N)\). If the shift were eventually bad, choose a fixed sufficiently large small-prime cutoff and its canonical anchor. The compatible native reciprocal sum and ordinary recurrent tail can be made arbitrarily small, all native rounding costs \(R(N)/M=o(1)\), and the same finite cover argument forces (6) for all sufficiently large anchored prefixes. In this case (2) gives the quantitative rowwise discrepancy
\[
                           B_m(Y)/W_m(Y)\gg_{b,c,n_0,H,\lambda}
                                                   (\log M)^2      \tag{9}
\]
on each of those \(c_\lambda M\) rows (also for their aggregate ratio). More generally if a family of intervals and anchors is known to force (6) and \(H\le M^\epsilon\) for fixed \(\epsilon>0\), (3) bounds the reference mass on each forced row by \(\log(1+\epsilon)+o(1)\), still without a tame distribution hypothesis.

### Scope

Equations (2)–(9) are deterministic statements comparing the actual high full-wild square incidences to the natural single-prime lift weights over the **actual rowwise tame factors**. In the forced low-native-count regime, the reference budget is vanishing on every row although a positive proportion must exhibit a genuine square lift. To exclude the branch one would need an upper bound or cancellation theorem for this actual wild-lift discrepancy (or a different arithmetic obstruction). No such theorem is proved here. A hypothetical assertion that the actual discrepancy in (8) is \(o(M)\) would contradict the indicated eventual-bad regime; this is not an assertion that the hypothetical bound holds. In particular we do not model the tame phases as uniform modulo \(p\), where their true periods may be much smaller.

## Appendix: sparse tame support and polynomial-size anchors

Suppose in addition that \(b,|c|\) are multiplicatively independent. The established [uniform Kummer prime-support sieve](uniform-kummer-prime-support-menus.md) improves the high cutoff and permits the reference weight to vanish even when the anchor is of fixed polynomial size in \(M\).

Fix \(0<\gamma<1/4\) strictly smaller than the effective exponent \(\eta\) in (1) of that note. Put \(z_N=(\log N)^\gamma\). Consider an anchor \(H\) divisible by every prime at most \(z_N\), with \(M=\lfloor(N-n_0)/H\rfloor\), \(H\le N^\tau\) for some fixed \(0<\tau<1\). Every genuine row \(n=n_0+Hm\) has the same residue \(n_0\) modulo each auxiliary prime \(\ell\le z_N\). On any dyad \(V<p\le2V\), \(V\ge M^{1/3}\), the proof of the cited sieve, restricted to auxiliary primes at most \(z_N\), bounds the number of possible tame prime divisors of this whole progression by
\[
 \ll_{b,c,\tau,\gamma} \frac{V}{\log V\log z_N}.                         \tag{10}
\]
Indeed \(\log V\gg_\tau\log N\) and \(\gamma<\eta\) give \(z_N\le(\log V)^\eta\) eventually. In the cited proof use the same sieve-weight support \(R(V)\) and use only bad events for auxiliary primes up to \(z_N\); its Selberg denominator is \(\gg\log z_N\), by the same Euler-product truncation since \(s_\ell=1\) throughout that range. The same uniform error bound applies on restricting the weight support to products of these auxiliary primes. Fixed exceptional auxiliary primes are omitted as there. In particular (10) holds uniformly also for \(V\) arbitrarily larger than \(N\). It bounds possible first-level prime divisors, not square owners.

Set \(Y=\lambda M\,\log M\,\log\log M\) for fixed \(\lambda>0\). The total number of possible tame prime divisors through \(Y\) is
\[
      O_{b,c,\tau,\gamma}(\lambda M)+o(M),                           \tag{11}
\]
by (10) on dyadic intervals above \(\sqrt Y\) and adding \(O(\sqrt Y)=o(M)\) smaller primes. On those intervals \(\log V\asymp\log M\), \(\log z_N\asymp\log\log M\).

Suppose the fixed shift is eventually bad. Choose the pure-excess anchor construction from the preceding note with a base \(Q\ge z_N\) tending to infinity, absorbing all small square periods through \(Q\) and containing every prime at most \(Q\). Let \(W_H\le\delta+R(N)/Q\), where \(\delta>0\) is the chosen native reciprocal cap. Assume the chosen parameters give \(H\le N^\tau\), \(R(N)=N^{o(1)}\), \(R(N)/Q\le\rho+o(1)\), and \(\delta+\rho<1\). These conditions hold in the low-little-oh alternatives of (5): choose \(Q\ge z_N\) still little-oh of the relevant raw or checked-abc scale and with \(R(N)/Q=o(1)\). They also hold in the explicit positive-budget regimes (25) of the preceding note whenever its relevant right hand side with fixed \(\delta,\rho>0\) is at most \(\tau_0\log N\) for a fixed \(\tau_0<1\), \(\delta+\rho<1\). To see this take \(Q=\max(\lceil R(N)/\rho\rceil,\lceil z_N\rceil)\). In the first branch the cost is that of (25), and for any fixed \(\tau\in(\tau_0,1)\) it fits the indicated bound. If \(Q\) comes from \(z_N\), the raw anchor cost already is \(O(Q^2/(\log Q)^2+Q)=o(\log N)\). In either case \(R(N)=N^{o(1)}\) follows from the indicated low-growth or explicit cost conditions. The checked-abc regime retains the same named input.

Use exactly the rowwise union bound of (6), replacing its low-prime private-owner rounding \(\pi(Y)\) by (11), since every actual square owner also occurs at first level. All ordinary primes dividing the anchor are excluded by the all-small-prime screen, and all regular ordinary target-Wieferich private primes have \(p\mid m\le M<Y\). Ordinary recurrent loss \(2S_u(Q)\to0\), native rounding \(R(N)/M=o(1)\), and \(W_H\le\delta+\rho+o(1)\). Therefore, for \(\lambda>0\) sufficiently small in terms of the fixed constants, there is a fixed \(c>0\) such that
\[
 \#\{m\le M:B_m(Y)\ge1\}\ge cM.                                  \tag{12}
\]
These are actual rows, not an upper bound for a separate prime inventory.

For these anchors take \(Z=\max(Y,HM)\). The possible tame candidate set in (10) contains the actual set \(\mathcal T_m(Y)\). Summing the reciprocal weight on dyads from \(Y\) to \(Z\), followed by the actual log-mass tail as in (3), gives uniformly in \(m\)
\[
 \begin{aligned}
 W_m(Y)&\ll
 \frac{\log(\log Z/\log Y)+1/\log Y}{\log z_N}
                +\frac1{\log M}\\
       &\ll_{b,c,\tau,\gamma}\frac1{\log\log M}.                    \tag{13}
 \end{aligned}
\]
Indeed the sum of \(1/\log V\) over dyads is at most a constant times \(\log(\log Z/\log Y)+1/\log Y\) by integral comparison in the variable \(t=\log V\); the ratio of logarithms is uniformly bounded because \(H\le N^\tau\), \(M\gg N^{1-\tau}\). The larger cutoff also improves (2) to \(O(H/((\log M)^2\log\log M))\). Consequently every one of the \(cM\) forced rows in (12) satisfies \(B_m(Y)-W_m(Y)\ge1-o(1)\) and \(B_m(Y)/W_m(Y)\gg\log\log M\), uniformly, with the aggregate discrepancy conclusion as before. This is an unconditional application of the established support bound to the actual tame-incidence comparison; it does not bound the actual wild square lifts themselves or assume their uniformity.
