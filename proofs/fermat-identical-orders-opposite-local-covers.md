# Opposite squarefree covers with identical base-2 orders at every prime

*AI-assisted proof note. The opposite-cover construction is unconditional; the refinement giving arbitrarily small reciprocal-prime weight uses Dedekind ERH. These are profinite bases, not ordinary integer bases.*

Fix finitely many colors \(s\ge0\) for which the actual Fermat seed \(F_s=2^{2^s}+1\) is squarefree. After prescribing the exact coordinate \(2\in\mathbf Z_p\) at any finite prime set, there are profinite bases \(a,b\in\widehat{\mathbf Z}\), both congruent to \(2\) modulo **every** prime, such that:

- For each chosen \(s\), the row \(a^{2^s u}+1\) is locally squarefree for only finitely many positive odd multipliers \(u\).
- For each chosen \(s\), \(b^{2^s r}+1\) is locally squarefree for all sufficiently large odd **prime** multipliers \(r\).

Here locally squarefree means that no coordinate is divisible by its prime square. In either profile each selected seed stays squarefree. Both models therefore have literally the same full mod-prime orbits, ranks and signed tame incidence data as the integer \(2\). With Dedekind ERH, for any \(\epsilon>0\) one can additionally choose each model to differ from the actual \(2\in\mathbf Z_p\) only on a prime set whose reciprocal sum is less than \(\epsilon\). The construction does not preserve the archimedean size of an integer base.

## Local rank and square depth

For odd \(p\) let \(\omega_p\) be the Teichmüller root of unity of \(2\bmod p\), of order \(d_p=\operatorname{ord}_p(2)\). For any integer \(e\ge1\), \(x=\omega_p+p^e\) has
\(v_p(x^{d_p}-1)=e\), because the first Taylor coefficient is a unit. Thus the entire square depth at each actual first-order primitive rank can be altered independently while preserving all tame data. Half-orders giving \(-1\) follow from the unique involution in the cyclic group of odd-prime-power units; extra divisibility on a multiple of the primitive row follows by LTE.

For the first profile, for each \((s,r)\) choose a genuine primitive prime divisor \(p\) of \(\Phi_{2^{s+1}r^k}(2)\) outside the prescribed finite set. By Zsigmondy's theorem one can take \(k=1\) except for finitely many pairs (the index-six exception or a rank whose primitive primes were all frozen); a larger \(k\) resolves each such exception. The exact orders make all chosen primes distinct. At these primes set \(a_p=\omega_p+p^2\) and elsewhere set \(a_p=2\). An odd multiplier divisible by \(r^k\) is now square-hit. Only a finite set of multipliers can avoid all those divisibilities: it is supported on the finitely many exceptional primes \(r\), and each exponent is bounded. Chosen primes cannot divide any seed even to first order, because their exact order has a nontrivial odd part.

For the second profile, keep \(b_p=2\) except at **actual** base-2 Wieferich primes outside the frozen set whose exact order is \(2^{s+1}r\) for some selected \(s\) and odd prime \(r\). At these set \(b_p=\omega_p+p\). For a prime multiplier \(r\), any actual tame contact requires exact order \(2^{s+1}\) or \(2^{s+1}r\). In the latter case a non-frozen prime now has valuation one and cannot receive ordinary exponent lifting (its prime \(p>r\)). The finitely many frozen primes account for only finitely many \(r\). In the former case \(p\) divides the original squarefree seed and a lift can only occur when \(p=r\), again finitely often. This proves the opposite behavior.

## Reciprocal sparsity of the changed places

Let \(U\) be all primes of order \(2^{s+1}r\) for one of the selected colors and odd prime \(r\). Under Dedekind ERH,
\[
                \#\{p\le Y:p\in U\}\ll_S
                       \frac{Y\log\log Y}{\log^2Y}.
\]
For clarity, the [Hooley-style prime-ideal proof](dyadic-marked-degree-and-target-conductor.md#quantitative-scarcity-of-small-order-primes-below-a-given-height) also bounds the **logarithmic mass** of primes with residual index \((p-1)/\operatorname{ord}_p(2)\ge(\log Y)^{20}\) by \(O(Y\log\log Y/\log Y)\): discard \(p\le Y^{3/4}\) and use that \((\log Y)^{20}\) is bigger than \(L^2\) for \(L=(\log Y)^8\); the rest of the divisor argument is unchanged. Dividing by \(\log p\asymp\log Y\) on the retained range gives the claimed count for the large-index primes. For the other primes, write \(p=kr+1\) with \(k\ll_S(\log Y)^{20}\). The elementary two-linear-form upper sieve bounds simultaneous primes \(r\) and \(kr+1\) by
\[
       \ll \frac{k}{\varphi(k)}\frac{Y/k}{\log^2(Y/k)}
           \ll\frac{Y}{\varphi(k)\log^2Y}.
\]
The bound is uniform in \(k\) (each prime not dividing \(k\) forbids two classes except the parity case, which can only reduce the count). Sum using \(\sum_{k\le K}1/\varphi(k)\ll\log(2K)\), from \(k/\varphi(k)=\sum_{d\mid k}\mu^2(d)/\varphi(d)\) and a convergent Euler product. For a standard upper-sieve treatment of two linear forms see [Ford's shifted-prime estimates](https://ford126.web.illinois.edu/wwwpapers/hxyz.pdf).

Partial summation yields \(\sum_{p\in U,p>Z}1/p\ll_S\log\log Z/\log Z\); in particular the series converges. Freeze all \(p\le Z\) as well as the initially prescribed primes. The second profile changes only a subset of \(U\cap(Z,\infty)\). The first changes that type of prime plus finitely many exceptions from larger \(k\); choose these finite exception primes as far out as necessary (their exact orders tend to infinity with \(k\)). Choosing \(Z\) and the finite exception primes sufficiently large gives the arbitrary reciprocal weight bound.

This limits arguments that only use full order data, or that discard a tail of summable exceptional local perturbations. It does not rule out an argument exploiting the actual integer \(2\), the simultaneous coherence of all of its square-level digits, or the necessary archimedean heights of its factors. Finite truncations of either profile can be matched by integer CRT, but not the infinite behavior by that argument.
