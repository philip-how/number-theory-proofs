# Reconstructing near-endpoint factorial square hits from a Wilson quotient

*Proof note, 16 December 2026. AI-assisted derivation; no priority claim.*

Fix any \(\epsilon>0\) and any finite set of positive integer shifts. For each sufficiently large prime \(p\), there is **at most one** pair \((n,c)\) from this menu with
\[
 0\le p-1-n\le (2-\epsilon)\frac{\log p}{\log\log p},
 \qquad p^2\mid n!+c.
\]
The assertion concerns one fixed prime and a growing corridor of rows at the top of its nonzero factorial table. It does not bound all isolated witnesses across primes.

Let \(k=p-1-n\), \(\sigma_k=(-1)^{k+1}\), \(H_k=\sum_{j=1}^k1/j\), and \(W_p=((p-1)!+1)/p\), taking \(H_0=0\). Wilson's theorem and the elementary expansion of the last \(k\) factors of \((p-1)!\) modulo \(p^2\) give
\[
 n!\equiv \frac{\sigma_k}{k!}\bigl(1+p(H_k-W_p)\bigr)\pmod{p^2}.
\]
Writing \(B_{k,c}=c k!+\sigma_k\), a square hit therefore requires \(p\mid B_{k,c}\) and
\[
 W_p\equiv H_k+\sigma_k B_{k,c}/p\pmod p. \tag{1}
\]

Here is a more quantitative version. Let \(L=\operatorname{lcm}(1,\ldots,J)\), \(M=\max_{k\le J,c}|B_{k,c}|\), and assume \(1\le J<p\). There is an absolute constant \(C\) such that if
\[
 p>C L\sqrt{M+p(H_J+1)},
\]
then at most one pair \((k,c)\) with \(0\le k\le J\) and \(c>0\) in the chosen menu satisfies (1) and the tame divisibility. To prove this, use pigeonholing multiples of \(W_p\) modulo \(p\) once, independently of \(k\) and \(c\), to get a reduced rational \(a/b\equiv W_p\bmod p\) with \(1\le b\le B\) and \(|a|\ll p/B\), where \(B=\lfloor p/\sqrt{M+p(H_J+1)}\rfloor\). On clearing denominators in (1), the difference is an integer multiple of \(p\) of magnitude at most
\[
 L\bigl(|a|+b(H_J+M/p)\bigr)\ll L\sqrt{M+p(H_J+1)}.
\]
Make the absolute constant large enough; the congruence must then be the exact rational equality \(a/b=H_k+\sigma_k B_{k,c}/p\).

For \(k\ge2\), the denominator of \(H_k\) in lowest terms has 2-adic valuation \(\lfloor\log_2 k\rfloor\), because among \(1,\ldots,k\) exactly one index attains that valuation. The fractional parts of \(H_k\) are distinct for all \(k\ge2\): equal fractional parts would give the same reduced denominator and hence the same dyadic band, whereas the difference between two \(H_k\) in one band is strictly between zero and one. Thus the fractional part of \(a/b\) determines \(k\ge2\) uniquely, and equality then determines \(c\). The integral fractional part cannot compete with \(k\ge2\). At \(k=0\) the exact value is \(-(c-1)/p\le0\), whereas at \(k=1\) it is \(1+(c+1)/p>1\), so there is no collision there either. For a fixed menu \(\log L=O(J)\) and \(M\le \exp(J\log J+O(J))\). The range in the theorem follows.

For uniqueness alone one can allow a larger corridor: subtract the two equations (1) and clear with \(L\). If \(L(2M/p+H_J)<p\), the resulting congruence is equality of the two rationals \(H_k+\sigma_kB_{k,c}/p\); the same fractional-part argument proves uniqueness without reconstructing \(W_p\). For a fixed menu the prime number theorem gives \(\log L\sim J\), while Stirling's formula gives \(\log M=J\log J-J+O(\log J)\). Thus \(J\log J+o(J)<2\log p\) is sufficient with a suitable error margin.

In particular, in that corridor a putative hit with \(k\ge2\) forces the reduced Wilson representative to have exactly the denominator of \(H_k\). A small integral representative, including \(W_p\equiv0\bmod p\), rules out every such \(k\) whenever the same clearing-denominator inequality holds. This is a deterministic restriction; no assumption on the distribution of Wilson quotients is made.
