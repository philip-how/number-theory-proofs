# Near-root square divisors of shifted factorials

*Proof note, 16 December 2026. AI-assisted derivation; no priority claim.*

Write $1+n!/c=D u^2$ with $D$ signed squarefree. For $0<|c|\le n/2$, outside the exact-square case $D=1$, the following hold uniformly as $n\to\infty$.

- Unconditionally, $|D|>n^{4\sqrt e-\epsilon}$ for every fixed $\epsilon>0$.
- Unconditionally, $|D|$ cannot be a product of distinct primes $p_0p_1\cdots p_r$ with $p_0\le n^{2\sqrt e-\epsilon}$, $p_i\le n^{\sqrt e-\epsilon}$ for $i\ge1$, and $2^r=o(\log n)$. This excludes some profiles with $|D|$ as large as $\exp(C\log n\log\log n)$.
- Under Dedekind GRH, $|D|\ge \exp(\Omega(\sqrt n))$. For a fixed prime $\ell$, the corresponding statement holds for the radical of the $\ell$-free kernel if $1+n!/c$ is not an exact $\ell$-th power.

Every square divisor $z^2$ of $n!+c$ leaves a cofactor divisible by $|D|$. These are near-root or specified cofactor exclusions; they do not resolve the generic prime-square witnesses in Erdős #1102. The bounds here are separate from the one-sign simple-prime estimates of [Goel's spectral preprint](https://hexagonmath.org/pdf/2612.02373v1), which, using its deeper input, imply much larger kernels.

## Quadratic normalization and the uniform bound

For each $p\mid c$ with $p^a\|c$, both $p^a$ and $2p^a$ occur in $n!$, giving $v_p(n!)\ge2a$. Thus $1+n!/c\equiv1$ modulo every prime $p\le n$. At $2$, $v_2(n!)\ge\lfloor n/2\rfloor$ while $v_2(c)\le\log_2 n$, so $1+n!/c\equiv1\pmod8$ for large $n$. It follows that $D\equiv1\pmod8$ and that all primes of $|D|$ exceed $n$. When $D\ne1$, its primitive quadratic character $\chi_D$ has odd squarefree conductor $|D|$ and satisfies $\chi_D(m)=1$ for $1\le m\le n$.

For fixed $1<t<\sqrt e$, take $H=\lfloor n^t\rfloor$. Since $H<n^2$, the count of integers up to $H$ with a prime factor exceeding $n$ is exactly $\sum_{n<p\le H}\lfloor H/p\rfloor=(\log t+o(1))H$. The sum of $\chi_D$ to $H$ is therefore at least $(1-2\log t-o(1))H$. If $|D|\le n^A$ for a fixed $A<4\sqrt e$, choose $t>A/4$. The [Burgess bound](https://arxiv.org/abs/1203.5219) for squarefree conductor gives $o(H)$ on taking its moment parameter a sufficiently large fixed integer. This is a contradiction. Every prime of $D$ is coprime to $c$ and occurs to odd valuation in $n!+c$, which proves the assertion about the cofactor.

## Differencing on a factored conductor

Here is a direct $q$-van der Corput argument; see [Irving, Sections 3–4](https://arxiv.org/abs/1503.07156) for the general method. Suppose the factorization in the second bullet exists. Take $t$ just below $\sqrt e$ with $t>\sqrt e-\epsilon/3$, and put $H=\lfloor n^t\rfloor$, $L=\lfloor n^\eta\rfloor$ for small fixed $\eta>0$ such that $Lp_i\le H$ for $i\ge1$ and $L<n$. Write $\chi_{p_i}$ for the Legendre symbol; $\chi_D$ is the product of these characters.

At step $i$ average over $h_1,\dots,h_i\in[1,L]$, with $b_j=h_jp_j$. The remaining function is the product of $\chi_{p_v}(x+\sum_{j\in S}b_j)$ over $S\subseteq\{1,\dots,i\}$ and $v\in\{0,i+1,\dots,r\}$. It is summed on the interval where every shifted argument lies in $[1,H]$. Let $U_i$ be the average absolute sum divided by $H$. Extend by zero and average $L$ translates at spacing $p_{i+1}$. The new support is of length at most $H+Lp_{i+1}\le2H$. Cauchy and expansion bound the normalized square by $O(L^{-1})$ plus $O(L^{-1})$ times the sum over $1\le h\le L$ of the absolute shifted correlations divided by $H$. In each correlation the factors at $p_{i+1}$ square to one, except on at most $2^i$ residue classes, costing $O(2^i(H/p_{i+1}+1))$. The support intersection is precisely the next interval. Averaging and applying Jensen gives
$$
U_i^2\le C\bigl(U_{i+1}+L^{-1}+2^i(n^{-1}+H^{-1})\bigr)
$$
with an absolute $C$.

At the last step the product at $p_0$ has $2^r$ distinct roots modulo $p_0$ except for $O(4^r/L)$ of the tuples. Indeed any collision of distinct subset sums imposes one nontrivial linear constraint on an $h_j$ with coefficient $\pm p_j$, and $L<p_0$. Weil's bound and interval completion therefore give
$$
U_r\ll 4^r/L+2^r/\sqrt{p_0}+2^r\sqrt{p_0}\log(2p_0)/H.
$$
All errors are $O(n^{-\kappa})$ for some fixed $\kappa>0$, since $H/\sqrt{p_0}\gg n^{\epsilon/6}$ and $2^r=o(\log n)$. The recurrence implies $U_0\ll n^{-\kappa/2^r}=o(1)$. For instance the bounds $U_i\le M n^{-\kappa/2^{r-i}}$ propagate backwards with a fixed $M$ chosen to satisfy $M^2\ge C(M+1)$. This contradicts the smooth-number lower bound.

## Prime anchors that exclude exact powers

Fix distinct positive shifts $c_1,\dots,c_s$. Choose a fixed odd $h\ge5$ with $h-1\ge\max_i c_i$, put $M=(h-1)!$, and take $n=p-h$ for large primes $p$. Wilson's theorem gives $n!\equiv-1/M\pmod p$. Consequently $1+n!/c_i\equiv R_i=(c_iM-1)/(c_iM)\pmod p$. Each numerator is $3\bmod 4$ and all its prime factors exceed $h-1$. The numerators are pairwise coprime: a shared prime would divide $c_i-c_j$ and hence $M$. Each $R_i$ thus has a private odd valuation, so the $R_i$ are independent rational squareclasses. The all-nonsquare sign vector occurs on a proportion $2^{-s}$ of the anchor primes by Chebotarev. The exceptional class is absent simultaneously on those rows.

For any fixed finite set of prime exponents take their product $k$ and choose $h$ large enough that a prime $q\in((h-1)/2,h-1]$ exceeds $k$ and the shifts. Then $v_q(R_i)=-1$ for all $i$. The same valuation at a place over $q$ of $\mathbb Q(\zeta_k)$ defines a functional on the span of their Kummer classes. By Kummer duality an automorphism of $\mathbb Q(\zeta_k,R_i^{1/k}:1\le i\le s)$ acts over $\mathbb Q(\zeta_k)$ on each root by the same multiplier $\zeta_k^{-1}$. Its rational conjugacy class has positive Chebotarev density; its conjugates give common primitive multipliers, so at those $p\equiv1\bmod k$ none of the $R_i$ is an $\ell$-th power modulo $p$ for any $\ell\mid k$. This simultaneously removes the exact-power exceptions.

## The GRH bound

For each fixed prime $\ell$ write $1+n!/c=D_\ell u^\ell$ with $D_\ell$ $\ell$-free, incorporating the sign in $u$ for odd $\ell$. If it is not an exact power, adjoining $D_\ell^{1/\ell}$ to $\mathbb Q(\zeta_\ell)$ gives a degree-$\ell$ extension. The nontrivial rational power class cannot disappear in the base extension of coprime degree $\ell-1$, by taking norms. Here one uses positive $D_\ell$ for odd $\ell$ and signed $D_2=D$.

Every base prime ideal of norm at most $n$ splits: the local rational number $1+n!/c$ is an $\ell$-th power by Hensel's lemma, including at $\ell$ since the valuation of $n!/c$ there tends uniformly to infinity. The absolute discriminant of the extension has log $O_\ell(1+\log\operatorname{rad}(|D_\ell|))$ by the polynomial discriminant and the compositum bound. The [GRH least-prime Chebotarev bound](https://www.numdam.org/item/10.5802/aif.3274.pdf) now gives $\log\operatorname{rad}(|D_\ell|)\gg_\ell\sqrt n$. All primes of $D_\ell$ exceed $n$, so the radical divides the cofactor of any $\ell$-th-power divisor. For positive $c$, the anchor construction removes the exact-power exceptions on its positive proportion of prime-indexed rows.

## Logarithmic losses at the critical exponent

For fixed $r$ the power margins in the factored-conductor criterion can be replaced by explicit logarithmic losses. More generally suppose $2^r\log\log n=o(\log n)$, put $a=6\cdot 2^r$, and assume $p_i\le n^{\sqrt e}/(\log n)^{a+1}$ for $i\ge1$ and $p_0\le n^{2\sqrt e}/(\log n)^{4a+4}$. This profile is also excluded.

Take $H=\lfloor n^{\sqrt e}\rfloor$ and $L=\lfloor(\log n)^a\rfloor$. In the recurrence above all errors are $O((\log n)^{-a+3})$. For example $4^r/L\ll (\log n)^{-a+2}$ and $2^r\sqrt{p_0}\log(2p_0)/H\ll(\log n)^{-2a}$. The remaining inverse powers of $n$ are smaller because $a\log\log n=o(\log n)$. Thus $U_0=O((\log n)^{-3})$.

At this endpoint the lower estimate has a secondary term. The count of nonsmooth integers is $H\sum_{n<p\le H}p^{-1}-\sum_{n<p\le H}\{H/p\}$. The prime Mertens estimate with its classical prime-number-theorem error makes the first term $H/2+o(H/\log n)$. By the prime number theorem the second term is $(H/\log H)(\int_0^1\{1/u\}\,du+o(1))$: first sum over $u=p/H\in[\delta,1]$ and then let $\delta$ decrease to zero, using $\pi(\delta H)=O(\delta H/\log H)$ for fixed $\delta$. The integral is $1-\gamma$ by summing over reciprocal integer intervals, with $\gamma$ Euler's constant. Hence $\sum_{m\le H}\chi_D(m)\ge (2(1-\gamma)+o(1))H/\log H$, a contradiction.


## No odd perfect powers in the normalized factorials

There is no exact-power exception to the GRH conclusion for any odd prime exponent once $n$ is large. More precisely, uniformly for $0<|c|\le n/2$, $1+n!/c$ is never an integer power of exponent divisible by an odd prime. This uses only the distribution of primes in progressions, not a spectral estimate.

Otherwise write $1+n!/c=\pm y^\ell$, $y\ge2$, with $\ell\ge3$ prime. According to the sign, $\Phi_\ell(y)$ or $\Phi_{2\ell}(y)$ divides $n!/|c|$. Each has log $(\ell-1)\log y+O(1)\ge(2/3-o(1))n\log n$, using the cyclotomic quotient of $y^\ell\pm1$ and $y\pm1$. Each prime divisor is $1\bmod\ell$ except possibly $\ell$, which occurs with valuation at most one by LTE. The logarithmic factorial mass supported on these primes is at most
$$
n\sum_{\substack{p\le n\\p\equiv1\bmod\ell}}\frac{\log p}{p-1}+\log\ell
\le (1/2+o(1))n\log n
$$
uniformly in $\ell$: if $\ell>n$ there is no support at all. For each fixed $\ell$, the sum is $(1/(\ell-1)+o(1))\log n$ by the prime number theorem in progressions and partial summation. For the remaining $\ell\le(\log n)^2$, the part up to $\ell^2$ is $O((\log\ell)^2/\ell)=O(1)$ by summing over the integers $1\bmod\ell$. Above $\ell^2$, Brun–Titchmarsh and partial summation give $O((\log n)/(\ell-1))$ with an absolute constant. This is less than, say, $(\log n)/3$ upon excluding a sufficiently large fixed finite menu, which was covered by the first estimate. Finally for $\ell>(\log n)^2$, direct summation over integers $1\bmod\ell$ gives $O((\log n)^2/\ell)=O(1)$. This contradicts the lower bound on the cyclotomic factor. In particular the conditional $\ell$-kernel estimate above applies globally for every fixed odd $\ell$.


## No fourth powers, and a uniform fourth-power-free cofactor

For all sufficiently large $n$, $1+n!/c$ is not a fourth power, uniformly for $0<|c|\le n/2$. Only $c>0$ needs treatment. If $1+n!/c=y^4$, then $y^2+1$ divides $n!/c$; its odd prime divisors are $1\bmod4$ and its 2-adic valuation is at most one. Put $F=\prod_{p\equiv1\bmod4}p^{v_p(n!)}$. The prime number theorem in progressions yields
$$
\log F=\tfrac12\log(n!)+\tfrac n2(C-\log 2)+o(n),\qquad
C=\sum_{p\ \mathrm{odd}}\frac{\chi_4(p)\log p}{p-1}
=-\frac{L'(1,\chi_4)}{L(1,\chi_4)}
-\sum_{p\equiv3\bmod4}\frac{2\log p}{p^2-1}<0.
$$
To justify the factorial asymptotic, $v_p(n!)/n$ tends to $1/(p-1)$; the contributions from powers $p^j$, $j\ge2$, have absolutely summable tails. For $j=1$ interchange the sum over odd $p>Y$ and the count $\lfloor n/p\rfloor$. The bound $|\sum_{p\le x}\chi_4(p)\log p|\ll_B x/\log^B x$ makes the tail after division by $n$ at most $O_B((\log Y)^{1-B})$, by summing up to $n/Y$. This permits passage to the limit. The Euler-product identity for $C$ follows from the same convergence; $L'(1,\chi_4)>0$ by the alternating decreasing series beginning $\log3/3-\log5/5+\cdots$. Now $\log(y^2+1)\ge \tfrac12\log(n!)-O(\log n)>\log(2F)$, a contradiction. Together with the odd-exponent argument there are no perfect powers of exponent at least three in the normalized rows.

Even if the normalized row *is* a square, a large cofactor remains after removing fourth powers. Suppose $1+n!/c=y^2$, and write $y=dv^2$ with $d>1$ squarefree by the fourth-power exclusion. Every prime of $d$ exceeds $n$. Also $(d/p)=1$ for every prime $p\le n$, $p\equiv1\bmod4$, because $y\equiv\pm1\pmod p$ and both signs are quadratic residues. We claim $d>n^{2\sqrt e-\epsilon}$.

Take $H=\lfloor n^{t/2}\rfloor$, $1<t<\sqrt e$, and consider the norms $a^2+b^2$ for $1\le a,b\le H$ with $a$ odd and $b$ even. For $n$-smooth norms the character $(\frac{a^2+b^2}{d})$ is one: inert odd primes of $\mathbb Q(i)$ have even exponent, and reciprocity has no sign because the norm is $1\bmod4$. A nonsmooth norm has just one prime factor $p>n$, necessarily split in $\mathbb Q(i)$ since $a,b<p$. For each such $p$, the two Gaussian prime lattices, each a rotated and scaled square lattice of determinant $p$, give at most $H^2/(2p)+O(H/\sqrt p+1)$ points altogether after imposing the parity coset. The total error for $p\le2H^2$ is $O(H^2/\log H)$, and prime Mertens in the split class bounds the nonsmooth proportion by $\log t+o(1)$. Hence the character sum over the parity box is $\gg_t H^2$.

On the other hand, [Heath-Brown's binary quadratic character bound, Lemma 2](https://arxiv.org/pdf/1411.4816) gives $o(H^2)$ if $H\gg d^{1/4+\delta}$ for fixed $\delta>0$. To apply it, write $a=2u+1$, $b=2v$, absorb the inverse of 2 modulo the odd modulus $d$ as an integer translation of the $u$-box, and use the form $u^2+v^2$. For $d\le n^{2\sqrt e-\epsilon}$, choose $t$ sufficiently close to $\sqrt e$ and $\delta$ sufficiently small. This contradiction proves the claim.

Thus for all the normalized rows, the fourth-power-free part of $|1+n!/c|$ exceeds $n^{4\sqrt e-\epsilon}$ for every fixed $\epsilon>0$ once $n$ is large. When $D\ne1$, it is divisible by $|D|$; in the square case it is $d^2$. Since all its prime factors exceed $n$, the same lower bound holds for the cofactor after removing any fourth-power divisor from $n!+c$. Under GRH the uniform bound strengthens to $\exp(\Omega(\sqrt n))$: the square case uses the least prime split in $\mathbb Q(i)$ and nonsplit in $\mathbb Q(\sqrt d)$, which cannot be at most $n$. This does not exclude Brocard-type squares themselves.
