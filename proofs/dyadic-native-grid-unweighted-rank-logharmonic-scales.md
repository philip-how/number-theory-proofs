# Unweighted reciprocal-rank sum and private grids on log-harmonic scales

This is a direct stronger-in-hypothesis consequence of the per-prime integrated sieve bound in [the harmonic-scale private-grid companion](dyadic-native-grid-integrated-rank-sieve-harmonic-scales.md). It removes the loglog rank weight altogether, sacrificing only the measure in which the exceptional dyadic height scales are finite. No global actual-height count is used.

Retain even \(a\ge2\), odd \(|b|>1\), \(\gcd(a,b)=1\). Let \(S=\{p\text{ odd}:p\nmid ab,\ b\in\langle a\bmod p\rangle\}\), \(d_p=\operatorname{ord}_p(a)\), and assume finitely many \(E\subset S\) have unbounded individual contact depths in \(a^n-b\). For \(T=2^J\), \(U=\lfloor T/3\rfloor\), use the actual E-stabilized prime grid \(\mathcal G_T\) with \(1\le n\le U\), \(r\in(T/2,T]\) prime, plus the growing low-rank freeze of the companion. Let \(h_p(T)\) be its number of actual hits by p.

Assume just
\[
\sum_{p\in S\setminus E}\frac1{d_p}<\infty.
\tag{1}
\]
Then there is a function \(K_J\to\infty\) and an exceptional set of positive integer dyadic indices \(\mathcal J_{\rm bad}\) with
\[
\boxed{\displaystyle
\sum_{J\in\mathcal J_{\rm bad}}\frac1{J\log(2+J)}<\infty
}\tag{2}
\]
such that on every remaining dyadic height scale \(J\to\infty\), almost every actual grid row has a native p with \(d_p>K_JT^2\). These p can be selected distinctly across the grid; each's actual primitive relation \((n,r)\) spans every congruence relation in a box of radius \(cK_J T\) for a fixed positive c. Each has \(\log p\le C_*T\), exact actual grid valuation \(s_b(p)\), and if the original depth-two owner set is finite it has valuation one outside fixed exceptions. The total scale measure \(\sum_J1/[J\log(2+J)]\) diverges, so this statement guarantees infinitely many such private superquadratic grids.

Equivalently, if private quadratic-rank actual incidence fails for a fixed threshold \(K\ge2\) on a dyadic set of divergent log-harmonic measure (the measure in (2)), then the native reciprocal-rank series in (1) **must diverge**. This is a disjunction under finite E, not a proof that the series always diverges.

**Proof.** The integrated companion proves uniformly for each p and fixed \(K\ge2\),
\[
\sum_{\substack{J\ge1,\ T=2^J\\U<d_p\le KT^2}}
 \frac{h_p(T)}{T^2}\ll\frac{K+\log\log(3d_p)}{d_p}.
\]
Whenever \(d_p\le K 2^{2J}\), for fixed K and sufficiently large \(d_p\) we have \(J\gg\log d_p\) with a positive absolute implied constant (the finite threshold may depend on K). Therefore \(\log(2+J)\gg\log\log(3d_p)\). Dividing each summand by \(\log(2+J)\), the preceding estimate yields
\[
\boxed{\displaystyle
\sum_{\substack{J\ge1,\ T=2^J\\U<d_p\le KT^2}}
 \frac{h_p(T)}{T^2\log(2+J)}
 \ll_K\frac1{d_p}.
}\tag{3}
\]
The small d_p below the fixed K-dependent threshold are harmless by the original bound and \(\log(2+J)\ge\log3\).

Define \(H_J(K)=T^{-2}\sum_{p\in S\setminus E,\ U<d_p\le KT^2}h_p(T)\). Tonelli and (1),(3) imply \(\sum_J H_J(K)/\log(2+J)<\infty\) for each fixed K. Choose a monotone stepwise \(K_J\to\infty\) by tail diagonal so \(\sum_J H_J(K_J)/\log(2+J)<\infty\): choose successive thresholds for K=k+2 with the relevant tail below \(2^{-k}\), then use that value on the corresponding interval of indices. Choose also \(\epsilon_J\to0\) slowly enough that
\[
 \sum_{J:\,JH_J(K_J)>\epsilon_J}\frac1{J\log(2+J)}<\infty.
\]
For example, on sufficiently late successive blocks set \(\epsilon_J=1/h\) once the remaining weighted H-tail is at most \(2^{-h}/h\); the exceptional measure on this block is at most h times that tail. This is (2).

Outside those scales, all middle-rank \(U<d_p\le K_JT^2\) hitters account for \(o(T^2/\log T)\) actual grid rows. The lower ranks \(Z(T)<d_p\le U\) also account for \(o(T^2/\log T)\) by the growing-freeze tail and (1), since each such p covers \(O(T^2/(d_p\log T))\) rows. The native-needs-unfrozen proof in the growing-freeze grid theorem says nearly every actual grid row must contain some p∈S\E with rank \(>Z(T)\). Thus all but o(grid) rows have a prime above the growing private threshold. For \(d_p>K_JT^2\), two distinct primitive grid pairs cannot both be in its congruence lattice, and every relation of sup norm ≤\(cK_JT\) has determinant zero with its actual primitive row (the determinant is a multiple of \(d_p\) and has smaller absolute value). These yield the distinctness and line assertions exactly as in the earlier private-grid theorem. The valuation statement follows since \(p>d_p>T\ge r\). This proves the theorem.

An unconditional quantitative variant follows by summing (3) over the rank band of any dyadic block \(J\in[M,2M]\): if \(\mathcal B\) denotes scales in that block with too few private native primes \(d_p>KT^2\) for a fixed K, then
\[
\sum_{\substack{p\in S\setminus E,\ \log p\le C_*2^{2M}\\
cM^{2/3}<d_p\le K2^{4M}}}\frac1{d_p}
\gg_{a,b,E,K}\sum_{J\in\mathcal B}\frac1{J\log(2+J)}.
\]
The lower bound follows by the same frozen-contact necessity; low ranks contribute \(O(1/(d_p J\log(2+J)))\) on each scale, and their block sum is bounded by O(1/d_p); middle ranks are bounded by (3). Unlike the loglog-weighted companion's harmonic-block bound, one such dyadic block need not carry a fixed positive mass; the displayed measure is the correct weaker scale normalization. No bank convergence is assumed for this block estimate.

Neither (1) nor its negation is established for unrestricted actual native banks. The present theorem is a necessary incidence-or-divergence conclusion under finite E, not a resolution of either fixed-shift squarefree problem.
