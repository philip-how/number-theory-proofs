# Reconstructing near-endpoint factorial square hits from a Wilson quotient

*Proof note, 16 December 2026. AI-assisted derivation; no priority claim.*

Fix any $\epsilon>0$ and any finite set of positive integer shifts. For each sufficiently large prime $p$, there is **at most one** pair $(n,c)$ from this menu with
$$
 0\le p-1-n\le (2-\epsilon)\frac{\log p}{\log\log p},
 \qquad p^2\mid n!+c.
$$
The assertion concerns one fixed prime and a growing corridor of rows at the top of its nonzero factorial table. It does not bound all isolated witnesses across primes.

Let $k=p-1-n$, $\sigma_k=(-1)^{k+1}$, $H_k=\sum_{j=1}^k1/j$, and $W_p=((p-1)!+1)/p$, taking $H_0=0$. Wilson's theorem and the elementary expansion of the last $k$ factors of $(p-1)!$ modulo $p^2$ give
$$
 n!\equiv \frac{\sigma_k}{k!}\bigl(1+p(H_k-W_p)\bigr)\pmod{p^2}.
$$
Writing $B_{k,c}=c k!+\sigma_k$, a square hit therefore requires $p\mid B_{k,c}$ and
$$
 W_p\equiv H_k+\sigma_k B_{k,c}/p\pmod p. \tag{1}
$$

Here is a more quantitative version. Let $L=\operatorname{lcm}(1,\ldots,J)$, $M=\max_{k\le J,c}|B_{k,c}|$, and assume $1\le J<p$. There is an absolute constant $C$ such that if
$$
 p>C L\sqrt{M+p(H_J+1)},
$$
then at most one pair $(k,c)$ with $0\le k\le J$ and $c>0$ in the chosen menu satisfies (1) and the tame divisibility. To prove this, use pigeonholing multiples of $W_p$ modulo $p$ once, independently of $k$ and $c$, to get a reduced rational $a/b\equiv W_p\bmod p$ with $1\le b\le B$ and $|a|\ll p/B$, where $B=\lfloor p/\sqrt{M+p(H_J+1)}\rfloor$. On clearing denominators in (1), the difference is an integer multiple of $p$ of magnitude at most
$$
 L\bigl(|a|+b(H_J+M/p)\bigr)\ll L\sqrt{M+p(H_J+1)}.
$$
Make the absolute constant large enough; the congruence must then be the exact rational equality $a/b=H_k+\sigma_k B_{k,c}/p$.

For $k\ge2$, the denominator of $H_k$ in lowest terms has 2-adic valuation $\lfloor\log_2 k\rfloor$, because among $1,\ldots,k$ exactly one index attains that valuation. The fractional parts of $H_k$ are distinct for all $k\ge2$: equal fractional parts would give the same reduced denominator and hence the same dyadic band, whereas the difference between two $H_k$ in one band is strictly between zero and one. Thus the fractional part of $a/b$ determines $k\ge2$ uniquely, and equality then determines $c$. The integral fractional part cannot compete with $k\ge2$. At $k=0$ the exact value is $-(c-1)/p\le0$, whereas at $k=1$ it is $1+(c+1)/p>1$, so there is no collision there either. For a fixed menu $\log L=O(J)$ and $M\le \exp(J\log J+O(J))$. The range in the theorem follows.

For uniqueness alone one can allow a larger corridor: subtract the two equations (1) and clear with $L$. If $L(2M/p+H_J)<p$, the resulting congruence is equality of the two rationals $H_k+\sigma_kB_{k,c}/p$; the same fractional-part argument proves uniqueness without reconstructing $W_p$. For a fixed menu the prime number theorem gives $\log L\sim J$, while Stirling's formula gives $\log M=J\log J-J+O(\log J)$. Thus $J\log J+o(J)<2\log p$ is sufficient with a suitable error margin.

In particular, in that corridor a putative hit with $k\ge2$ forces the reduced Wilson representative to have exactly the denominator of $H_k$. A small integral representative, including $W_p\equiv0\bmod p$, rules out every such $k$ whenever the same clearing-denominator inequality holds. This is a deterministic restriction; no assumption on the distribution of Wilson quotients is made.


## Sharp size of the required Wilson denominator

Let \(D_s=\operatorname{lcm}(1,\dots,s)\) and let \(b_s\) be the reduced denominator of \(H_s\). Then
\[
 0\le \log D_s-\log b_s\ll s^{2/3}.
\]
For this, take \(T=\lfloor s^{1/3}\rfloor\). The total logarithmic weight of powers of primes \(q\le s/T\) in \(D_s\) is \(O(s/T+\sqrt s\log s)\), by the prime number theorem upper bound for the first powers and by summing all higher powers. At \(q>s/T\) the exponent in \(D_s\) is one for large \(s\), and
\[
 qH_s\equiv H_{\lfloor s/q\rfloor}\pmod q
\]
in the local ring at \(q\). This follows by separating the terms whose denominators are multiples of \(q\). If \(q\) is absent from \(b_s\), it must divide the nonzero reduced numerator of \(H_j\) for some \(j\le T\). All these distinct primes have total logarithmic weight at most the sum of the logarithms of those numerators, \(O(\sum_{j\le T} j)=O(T^2)\), since \(H_jD_j\le (1+\log j)D_j\). The bounds give the assertion. In particular \(\log b_s\sim s\).

Consequently a Wilson rational representative forced to equal \(H_s+\sigma_s B_{s,c}/p\) must have this almost-full reduced denominator. The restriction is stronger than requiring the correct power of 2 in the denominator. To quantify it uniformly over a varying menu, fix \(0\le\alpha<1\), \(\eta,\epsilon>0\), and \(0<\beta<1-\alpha\). Put \(L_p=\log p/\log\log p\). Suppose \(W_p\equiv a/b\pmod p\), \(1\le b\le\exp(\beta L_p)\) and \(|a|\le p^{1-\eta}\). Then for all large \(p\) there are **no nonzero-marker square hits** with
\[
 0<|c|\le p^\alpha,\qquad 0\le s\le (2-\alpha-\epsilon)L_p ,
\]
where a nonzero marker means \(B_{s,c}=c s!+\sigma_s\ne0\). Indeed the maximum marker in this corridor is \(p^{2-\epsilon+o(1)}\), and \(D_s,b\) are \(p^{o(1)}\). The absolute clear-denominator difference in (1) is therefore less than \(p\); it is zero, so \(b_s\mid b\). But \(p\mid B_{s,c}\ne0\) and \(\log|B_{s,c}|\le\alpha\log p+s\log s+O(1)\) imply \(s\ge(1-\alpha-o(1))L_p\). This contradicts \(b\ge b_s=\exp((1-o(1))s)\). The exceptional zero markers at \(s=0,1\) retain their exact Wilson residue requirements. This gives a deterministic obstruction for actual Wilson digits, not a statement about the density of primes satisfying the short-representative condition.

One can also retain the uniqueness conclusion without assuming any special Wilson representative, uniformly over this varying signed menu. Let \(S=\lfloor(2-\alpha-\epsilon)L_p\rfloor\). The least absolute integer representative of \(D_S W_p\bmod p\) has to equal \(D_S(H_s+\sigma_s B_{s,c}/p)\) at a hit, since that latter integer has absolute value \(<p/2\). Its fractional part after division by \(D_S\) recovers \(s\ge2\) as in the fixed-menu proof, and equality recovers \(c\). At \(s=0,1\), \(|c|<p-1\) leaves only the respective possibilities \(c=1,-1\) passing the tame test. Their Wilson residues \(0,1\) are distinct. Thus there is at most one pair \((s,c)\) across the entire signed menu, not merely across a fixed finite menu. For \(s\ge2\), the 2-adic valuation of the same integer representative also recovers \(\lfloor\log_2s\rfloor\) by subtracting it from \(v_2(D_S)\).


### Mean deficit and the minimal representative

For comparison with the earlier denominator argument, [Shiu's leading-digit criterion](https://arxiv.org/abs/1607.02863) says precisely that, for \(q^a\le s<q^{a+1}\), the top \(q\)-power is missing from the harmonic denominator if and only if \(q\) divides the numerator of \(H_{\lfloor s/q^a\rfloor}\). This follows by separating the terms with denominator divisible by \(q^a\). We record the following mean refinement of the pointwise bound above:
\[
 \sum_{s\le N}(\log D_s-\log b_s)
   \ll N^{7/5}(\log N)^{1/5}.
\]
In particular \(\log D_s-\log b_s=O_\epsilon(s^{2/5+\epsilon})\) on a density-one set of offsets. This need not be typical **among** actual square hits.

Here is a short-root pair bound for the proof. For primes \(q\in(P,2P]\) let \(Z_q\) count \(1\le j\le K\), \(j<q\), such that \(H_j=0\bmod q\), and put \(A=\sum_q Z_q\log q\). The numerator height bound used above gives \(A\ll K^2\). Also put \(H=\lfloor(P/\log N)^{1/3}\rfloor\) when \(2\le H\le K\le N\) and the considered \(P\) is a fixed power of \(N\). Partition the \(j\)-range into \(B_0=\lceil K/H\rceil\) intervals. By Cauchy–Schwarz, the weighted number of pairs in the same interval is at least
\[
 \frac{A^2}{2B_0\sum_{P<q\le2P}\log q}-\frac A2.
\]
For such a pair \(j,j+h<q\) with \(1\le h\le H\), let \(R_h(T)=\prod_{i=1}^h(T+i)\). Then \(H_{j+h}-H_j=R'_h(j)/R_h(j)\), and the denominator is a unit, so \(q\mid R'_h(j)\). This positive integer has logarithm \(O(h\log(2K))\), and summing over the \(O(K)\) possible \(j\) at each \(h\) bounds the weighted number of pairs by \(O(KH^2\log N)\). The resulting quadratic inequality gives
\[
 A\ll PK/H+K\sqrt{PH\log N}
   \ll KP^{2/3}(\log N)^{1/3}.
\]

For primes \(q\le N^{1/3}\), the total possible loss is \(O(N^{4/3})\) by counting each such prime with weight at most \(\log N\) for each \(s\). At the remaining primes the leading power \(q^a\), when present, has \(a=1\) or \(2\). Put \(K=\lfloor N/P^a\rfloor\) in a dyadic prime block. Each leading digit \(j\) accounts for at most \(q^a\le(2P)^a\) offsets, and if its top power is missing the loss is at most \(a\log q\). Thus the block contributes at most
\[
 O\!\left(\min\left\{\frac{N^2}{P^a},\ NP^{2/3}(\log N)^{1/3}\right\}\right)
\]
whenever the second bound is needed; below its crossover \(P=N^{3/(3a+2)}(\log N)^{-1/(3a+2)}\), the required \(H\le K\) holds, and above the crossover the simpler \(A\ll K^2\) suffices. Summing geometrically on either side gives \(O(N^{7/5}(\log N)^{1/5})\) for \(a=1\), and \(O(N^{5/4}(\log N)^{1/4})\) for \(a=2\). The density-one assertion follows by Markov's inequality on dyadic intervals.

For a fixed nonzero \(c\), take any putative hit with \(s\le(2-\eta-\epsilon)L_p\), where \(0<\eta<1\) and \(\epsilon>0\). Among all representatives \(a/b\equiv W_p\bmod p\) with \(|a|\le p^{1-\eta}\), \(b>0\) and \(p\nmid b\), the **least** possible denominator is exactly \(b_s\). Indeed the natural rational \(H_s+\sigma_s B_{s,c}/p\) has reduced denominator \(b_s\) and numerator of absolute value \(p^{1-\eta-\epsilon+o(1)}+p^{o(1)}\), so it is allowed. Any allowed representative with denominator at most \(b_s\) must equal that rational: after cross multiplication, the integer difference is divisible by \(p\), and has magnitude \(<p\). Finally the greatest prime factor of \(b_s\) is the largest prime at most \(s\) for \(s\ge2\), since that prime is \(>s/2\) and appears in exactly one summand of \(H_s\). Thus the minimal Wilson denominator also localizes the offset to one gap between consecutive primes. These facts do not establish any distribution of minimal denominators of the actual Wilson quotients.
