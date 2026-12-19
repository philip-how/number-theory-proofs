# Quantitative tame screening in the parabolic factorial endpoint

*AI-assisted proof note, 19 December 2026. This is a quantitative estimate for a necessary quadratic-character test. It is not an estimate for the frequency of actual prime or square divisors.*

Fix \(0<a<b\) and let \(X\le p\le2X\) range over primes. The complement index \(s=p-1-n\) is in a parabolic strip if \(a\sqrt X\le s\le b\sqrt X\). For each \(p\nmid c\), the necessary condition for an actual prime factor \(p\mid n!+c\) is
\[
         F_s:=\left(\frac{c(-1)^s s!}{p}\right)=1.
\]
Indeed Wilson gives \(c s!\equiv(-1)^s\bmod p\). The tests below work simultaneously for every \(c\) prime to \(p\), since changing \(c\) can only change the global orientation of the sign sequence.

For any fixed \(\epsilon>0\), outside \(O_{a,b,\epsilon}(X^{1/2+\epsilon})\) exceptional primes, at least \(2/7-o(1)\) of the offsets in the whole strip fail the test. More generally:
* In a predetermined complement interval of length \(H\) inside the strip the exceptional count is \(O_{a,b,\epsilon}(X^{1+\epsilon}/H)\).
* Simultaneously for all complement intervals of length at least \(H\), the exceptional count is \(O_{a,b,\epsilon}(X^{3/2+\epsilon}/H^2)\). In particular the conclusion is effective in the sense of a power-saving exceptional count for moving intervals of length at least \(X^{1/4+\eta}\), for any fixed \(\eta>0\) after taking \(\epsilon\) sufficiently small.

The \(o(1)\) in these statements can be a small power of \(X^{-1}\) (uniform in \(c\)), apart from endpoint errors \(O(1/H)\). Counts concern the test, not actual witnesses. The [prior character-distribution argument](factorial-character-distribution-over-primes.md) already gives the stronger fraction \(1/2-o(1)\) for almost all primes over very short complement ranges, using zero-density input. The point here is the explicit exceptional-count tradeoff with a degree-two large sieve and no zero-density estimate. Also the weaker \(1/4-o(1)\) fraction for unrestricted parity follows pointwise in every prime from ordinary Burgess on the *linear* increment \(g_s\) below, for lengths above \(p^{1/4+\eta}\); no novelty is claimed for that statement.

## Degree-two moment bounds

Put \(g_s=F_s F_{s+1}=\left(\frac{-(s+1)}p\right)\). Each \(g_s\) and each \(g_{s+i}g_{s+j}\) for distinct bounded offsets is a character of a linear or degree-two polynomial in \(s\). The dual form of [Heath–Brown's quadratic large sieve](https://doi.org/10.4064/aa-72-3-235-275) yields, for any such test \(T_p(s)\) and any interval \(I\) of length \(H\) in the strip,
\[
             \sum_{X\le p\le2X}\left|\sum_{s\in I}T_p(s)\right|^2
                                  \ll_\epsilon X^{1+\epsilon}H.
                  \tag{1}
\]
To check the coefficient sizes, group positive polynomial values by their squarefree cores. In the linear case, for each core \(m\) there are \(O(\sqrt{\sqrt X/m})\) occurrences in the whole strip. Summing the squared multiplicities gives \(O(\sqrt X\log X)\), and for a short interval the simpler bound by that quantity is not enough for (1). Instead the **linear** tests can simply be handled pointwise by Burgess when \(H\ge X^{1/4+\eta}\). For a general shorter predetermined window, the claimed conclusion is understood when the exceptional estimate is nontrivial, and one can use the same method on the linear tests as follows. If \(s+a=m y^2\) and \(s'+a=m y'^2\) in a length \(H\) interval, then \(y'-y\ll H/\sqrt{m\sqrt X}\). Thus the squared multiplicities sum to at most \(H+O(H^2/\sqrt X\cdot\log X)\): for each \(m\) the repeated pairs are bounded by \(O(H/\sqrt{m\sqrt X})\) times the number of occurrences; when repeats are possible that count is itself \(O(H/\sqrt{m\sqrt X})\). Since \(H=O(\sqrt X)\), this is \(O(H\log X)\).

For a quadratic with fixed distinct shifts \(a_0,b_0\), write \((s+a_0)(s+b_0)=m v^2\). If \(m>1\) then \(2s+a_0+b_0+2v\sqrt m\) is an integral element of norm \((a_0-b_0)^2\) in the real quadratic field. Only \(O_{a_0,b_0}(1)\) integral ideals have that norm, uniformly in the field, by prime ideal factorization. Generators with the same ideal differ by a unit, and all these positive generators lie in a fixed-ratio interval at height \(\asymp\sqrt X\). The least positive unit greater than 1 in a real quadratic field is bounded away from 1 uniformly, so there are \(O_{a,b,a_0,b_0}(1)\) occurrences per core. When \(m=1\) use integer factorization of the same fixed difference of squares. Hence the squared coefficient norm is \(O(H)\). A fixed sign or an even squarefree core is handled by separating \(p\bmod8\) and absorbing the sign or factor of 2 into the character. The core size is \(O(X)\), so the sieve yields (1), absorbing logarithms into \(\epsilon\).

For moving intervals, split the ambient strip of length \(O(\sqrt X)\) into dyadic pieces at every scale and represent any interval as the union of \(O(\log X)\) such pieces. Cauchy and (1), summed over each scale, give
\[
             \sum_{X\le p\le2X}
                  \max_I\left|\sum_{s\in I}T_p(s)\right|^2
                                   \ll_\epsilon X^{3/2+\epsilon}.
                  \tag{2}
\]
Rounding the ambient length up to a power of two and filling unused locations by zeros does not change the argument.

## A finite five-sign certificate

Let \(N_i=1_{\{F_{s+i}=-1\}}\), \(i=0,\ldots,4\), and \(g_i=F_{s+i}F_{s+i+1}\), \(i=0,\ldots,3\). For both orientations of every sign sequence one has
\[
 4N_0+6N_1+8N_2+6N_3+4N_4
 +g_0+2g_1+2g_2+g_3
 +g_0g_1+g_1g_2+g_2g_3-g_0g_2-g_1g_3+g_0g_3\ \ge\ 8.           \tag{3}
\]
For verification, encode \(-1\) by 1 among the four \(g_i\)'s in their displayed order. For the 16 binary words \(0000,0001,\ldots,1111\), the minima over the two starting signs are
\[
                  8,8,12,8,\ 12,8,8,8,\ 8,12,8,8,\ 8,8,8,8 .
\]
Summing (3) over the interval, the sign count is multiplied by \(28\), with bounded errors at the four end positions. All terms involving the increments have mean \(o(1)\) outside the exceptional set by (1) or (2), taking the discrepancy threshold to be \(H X^{-\delta}\) and absorbing \(X^{2\delta}\) in the stated \(\epsilon\). The certificate therefore gives \(28\,\#\{F_s=-1\}\ge8H-o(H)\). Global reversal obeys the same certificate with the same increments, so either sign occurs at least that often. This also holds separately on either prime class \(p\bmod4\). For \(p\equiv1\bmod4\) the tests at shifts \(c,-c\) coincide, and for \(p\equiv3\bmod4\) exactly one fails at every offset.

The five-sign average is over consecutive offsets of **both** parities. For a prescribed offset parity, the degree-two test \(F_s F_{s+2}=g_sg_{s+1}\) instead gives \(1/4-o(1)\) by transition counting; (1) and (2) remain valid on that parity. The quantitative result above is deliberately not substituted into the endpoint aperture proof: at its narrow block width \(H\asymp X^{1/4}\sqrt{\log X}\) even the predetermined-window exceptional count is on the scale of the actual prime aperture, and available candidates still need not coincide with actual charges.
