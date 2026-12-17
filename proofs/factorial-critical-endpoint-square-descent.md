# Critical square divisors near the factorial endpoint

*AI-assisted proof note, December 2026. The conclusion applies only to critical square divisors. Noncritical singleton square hits are not controlled.*

Fix a nonzero integer \(c\). Let \(p>n\) be an odd prime and put \(s=p-1-n\), \(W_p=((p-1)!+1)/p\), and \(H_j=\sum_{i=1}^j i^{-1}\pmod p\). Call a square hit \(p^2\mid n!+c\) *critical* when \(H_n=W_p\pmod p\). For every fixed \(C>0\), the number of \(n\le X\) admitting a critical square hit with \(p\le n+1+C\sqrt n\) is at most
\[
  (C^2/8+o(1))X.
\]
Thus a positive lower density of rows have no critical square hit in this prime range whenever \(C<\sqrt8\). This does not improve the cutoff for all square hits.

Indeed the complement of \(n!\) in \((p-1)!\) is
\[
 \prod_{j=1}^s(p-j)\equiv (-1)^s s!(1-pH_s)\pmod{p^2}.
\]
Therefore
\[
 n!s!\equiv(-1)^{s+1}(1+p(H_s-W_p))\pmod{p^2},
 \qquad H_s=H_n\pmod p,
\]
where the last equality is harmonic reflection and \(H_{p-1}=0\). Put \(M_s=c s!+(-1)^{s+1}\). At a square hit the congruence becomes
\[
 M_s\equiv-p(-1)^{s+1}(H_s-W_p)\pmod{p^2}.
\]
In particular a critical hit transfers to a genuine \(p^2\)-divisor of the smaller integer \(M_s\), while a noncritical hit transfers only to a prime dividing \(M_s\) exactly once. Conversely, a reflected square together with \(H_s=W_p\) suffices for the original square, because \(s!\) is a unit at \(p\).

In the stated endpoint range \(s\le C\sqrt X\) and \(p\ge s^2/C^2\). At each nonzero \(M_s\), the number of possible distinct critical primes at this offset is at most
\[
 \frac{\log|M_s|}{2\log(s^2/C^2)}
 \le (1/4+o(1))s \qquad (s\to\infty).
\]
The factor two in the denominator uses the actual square transferred by the critical condition. Each possible pair \((s,p)\) determines one \(n\). For any fixed bounded offsets, nonzero markers contribute only finitely many pairs. A zero marker can occur only at \(s=0,1\) and \(|c|=1\); those offsets contribute \(O(\pi(X+C\sqrt X))=o(X)\) regardless of the Wilson condition. Summing the bound over the other offsets proves the result.

An independent modular check verified the complement identity on all 5,735,166 pairs \(1\le n<p<10,000\) with \(p\) odd prime. In the same range there were 5,148 signed hits with \(0<|c|\le101\) and 19 critical hits, and the exact reflected-prime-depth split matched all of them. This finite check is not used in the proof.
