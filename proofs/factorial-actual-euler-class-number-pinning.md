# Pinned Euler factors and coupled class-number bounds at actual factorial squareparts

AI-assisted analytic note, using the named independently kernel-checked primitive Dirichlet GRH and rational abc statements. It concerns pointwise class-number and regulator scales at actual shifted factorials. It does not preclude an unrestricted exterior prime square.

Fix $c\ne0$, let $F=n!/|c|$ and $s\in\{-1,1\}$, and write
$$
 F=dU^2,\qquad F+s=u^2Q,
$$
where $d,Q$ are positive squarefree integers. The large-$n$ normalization gives divisibility by every prime at most $n$, including arbitrarily high powers of two. Consequently $u,Q$ are odd and coprime to $F$. The repository's [checked-abc radical-deficit argument](factorial-radical-deficit-checked-abc.md) gives $u=F^{o(1)}$ and $Q=F^{1-o(1)}$ uniformly, so these squarefree parameters are nontrivial for all sufficiently large rows under that input. In the actual singleton depth-two case $u=p$ with $p>n$, the exterior prime in question. Write $L=\log F$, and for a squarefree signed integer $m\ne1$ let $\chi_m$ denote the primitive quadratic Dirichlet character of $\mathbb Q(\sqrt m)$, i.e. the Kronecker symbol of its fundamental discriminant.

## 1. Uniform Euler reduction to the same cutoff

The named analytic input is [the independently checked primitive Dirichlet GRH statement](https://math.mit.edu/~drew/erh/), OpenAI math commit $0a7d702ba75d$. Granville and Soundararajan, [The distribution of values of $L(1,\chi_d)$](https://arxiv.org/pdf/math/0206031), GAFA 13 (2003), Lemma 2.1 and the paragraph immediately following it (printed page 999), deduce under GRH the uniform approximation for nonprincipal primitive characters of conductor $f\to\infty$,
$$
 L(1,\chi)=\prod_{\ell\le(\log f)^2}(1-\chi(\ell)/\ell)^{-1}(1+o(1)).
 \tag{1}
$$
Indeed their zero-free-rectangle lemma first gives the logarithmic von Mangoldt truncation at $(\log f)^2(\log\log f)^6$ with error $O(1/\log\log f)$; the contribution from primes between the two cutoffs is $O(\log\log\log f/\log\log f)$ by the prime number theorem. Prime-power tail corrections are negligible. We use this standard GRH consequence with its precise exponent two, not a weaker estimate with a larger cutoff exponent.

For the fields $m=\pm Q,\pm dQ,\pm d$, all conductors in (1) tend to infinity. For the first four, $\log f=(1+o(1))L$, since $\log Q\sim L$ and $\log d=O(n)$. For the base fields $\pm d$, $\log d=(\log 2+o(1))n$: by Legendre valuations the primes above $\sqrt n$ with odd factorial valuation occupy the intervals $(n/(2j),n/(2j-1)]$, $j\ge1$. Summing prime log weights on the first finitely many intervals gives the corresponding partial alternating harmonic sum times $n$ by the prime number theorem; the remaining prime log mass is $O(n/j)$, and division by the fixed integer $|c|$ affects only bounded log weight. Thus $\log f\asymp n$ for the base fields as well.

We may replace the cutoff in (1) by the common $Y=L^2$ in every one of these Euler products: the sum of prime reciprocals between the old and new cutoffs is $o(1)$ by Mertens, since their logarithms have ratio $1+o(1)$ in all cases, including the base fields with $\log f\asymp n$ and $L\asymp n\log n$. In particular
$$
 \sum_{n<\ell\le Y}\frac1\ell=\log 2+o(1),
 \quad
 \sum_{\substack{n<\ell\le Y\\\ell\equiv a\bmod4}}\frac1\ell
 =\tfrac12\log 2+o(1)\quad(a=1,3).
 \tag{2}
$$
The latter uses the prime number theorem in the two fixed progressions and partial summation. For ratios of Euler factors above $n$, all prime-power terms of degree at least two have total $O(\sum_{\ell>n}\ell^{-2})=o(1)$.

At every odd prime $\ell\le n$ the congruence $Q\equiv s u^{-2}\pmod\ell$ holds. Moreover $Q\equiv s\pmod8$ since $u$ is odd and $8\mid F$. Thus for $s=1$, $Q\equiv1\bmod8$ and $\chi_Q(\ell)=1$ for all primes $\ell\le n$, including two, and $\chi_{-Q}=\chi_{-1}\chi_Q$ where $\chi_{-1}$ is the primitive character of conductor four. For $s=-1$, $-Q\equiv1\bmod8$ and $\chi_{-Q}(\ell)=1$ for all primes $\ell\le n$ including two, and $\chi_Q=\chi_{-1}\chi_{-Q}$. These product identities follow from the fundamental discriminants: the odd discriminant of $sQ$ is $sQ$ itself, prime to four. This also makes the characters $\chi_{\pm dQ}$ equal to $\chi_{s(\pm d)}\chi_{sQ}$, since $\gcd(d,Q)=1$ and the discriminants of $sQ$ and the other factor are coprime; every ramified prime of the other factor remains a zero, including two if ramified.

## 2. Coupled squarepart-field class numbers

Define two normalized logarithmic deviations
$$
 A=\log\frac{L(1,\chi_{sQ})}{e^\gamma\log n},\qquad
 B=\log\frac{L(1,\chi_{-sQ})}{\pi/4},
$$
where $\gamma$ is Euler's constant. Then
$$
 |A|+|B|\le\log 2+o(1).
 \tag{3}
$$
Indeed below $n$ the first Euler product is the ordinary Mertens prime product $(e^\gamma+o(1))\log n$, while the second is the initial Euler product of the fixed character $\chi_{-1}$ tending to $L(1,\chi_{-1})=\pi/4$. This follows either from the convergent Euler product via the prime number theorem in progressions or its usual Dirichlet $L$-value calculation. Write $\delta_\ell=\chi_{sQ}(\ell)$ for $\ell>n$. From (1) and the tail accounting,
$$
 A=\sum_{n<\ell\le Y}\frac{\delta_\ell}{\ell}+o(1),\qquad
 B=\sum_{n<\ell\le Y}\frac{\chi_{-1}(\ell)\delta_\ell}{\ell}+o(1).
$$
Their sum and difference each have magnitude at most $\log2+o(1)$ by (2), since each restricts to one of the two odd residue classes with coefficient two and $|\delta_\ell|\le1$. For real $A,B$, $|A|+|B|=\max(|A+B|,|A-B|)$. This proves the coupled bound, stronger than merely separately bounding each value within a factor two.

For squarefree $m>1$, let $h_m,R_m$ denote the ordinary class number and regulator of $\mathbb Q(\sqrt m)$, and let $h_{-m}$ be the ordinary class number of $\mathbb Q(\sqrt{-m})$. The Dirichlet class number formulas are $h_mR_m=\sqrt{D_m}L(1,\chi_m)/2$ for the positive fundamental discriminant, and $h_{-m}=\sqrt{|D_{-m}|}L(1,\chi_{-m})/\pi$ for $m>3$ (only the two rational roots of unity). Here all relevant moving $m$ tend to infinity. Therefore (3) becomes the following exact-scale coupled estimates.

* For the positive shift, $D_Q=Q$, $D_{-Q}=-4Q$:
$$
 \left|\log\frac{2h_QR_Q}{e^\gamma\sqrt Q\log n}\right|
 +\left|\log\frac{2h_{-Q}}{\sqrt Q}\right|
 \le\log2+o(1).
 \tag{4+}
$$
In particular
$$
 (1/4-o(1))\frac{\sqrt F}{u}\le h_{-Q}
 \le(1+o(1))\frac{\sqrt F}{u}
$$
and
$$
 (e^\gamma/4-o(1))\frac{\sqrt F\log n}{u}\le h_QR_Q
 \le(e^\gamma+o(1))\frac{\sqrt F\log n}{u}.
$$

* For the negative shift, $D_Q=4Q$, $D_{-Q}=-Q$:
$$
 \left|\log\frac{\pi h_{-Q}}{e^\gamma\sqrt Q\log n}\right|
 +\left|\log\frac{4h_QR_Q}{\pi\sqrt Q}\right|
 \le\log2+o(1).
 \tag{4-}
$$
In particular
$$
 (e^\gamma/(2\pi)-o(1))\frac{\sqrt F\log n}{u}\le h_{-Q}
 \le(2e^\gamma/\pi+o(1))\frac{\sqrt F\log n}{u}
$$
and
$$
 (\pi/8-o(1))\frac{\sqrt F}{u}\le h_QR_Q
 \le(\pi/2+o(1))\frac{\sqrt F}{u}.
$$

The coupled bounds retain the correlation: the product and ratio of the two normalized positive quantities in (4+) or (4-) are each bounded between $1/2-o(1)$ and $2+o(1)$. They are not allowed to simultaneously attain independent factor-two extremes.

For the imaginary squarepart field let $O=\mathcal O_{\mathbb Q(\sqrt{-Q})}$ and $R=\mathbb Z+uO$. Its ordinary ring class number is exactly
$$
 |\operatorname{Pic}(R)|=u\,h_{-Q}\prod_{\ell\mid u}(1-\chi_{-Q}(\ell)/\ell).
$$
This is the standard conductor class-number formula, also obtained from the local kernel product in the [explicit reduced-form spectrum note](factorial-imaginary-maximal-class-kernels.md). There is no extra unit index because $Q>3$ and all the units are rational. The product is $1+o(1)$ uniformly here: each $\ell\mid u$ exceeds $n$, and
$$
 \sum_{\ell\mid u}\frac1\ell
 \le\frac{\log u}{n\log n}=o(1).
$$
Thus the corresponding ring class number ranges are (for the positive and negative signs respectively)
$$
 [1/4-o(1),\,1+o(1)]\sqrt F,\qquad
 [e^\gamma/(2\pi)-o(1),\,2e^\gamma/\pi+o(1)]\sqrt F\log n.
$$
The squarepart is visible in the maximal class number scales but cancels from these ring class number scales. In particular the actual singleton prime $p$ contributes exactly the factor $p-\chi_{-Q}(p)$ to the ratio of these two class numbers, consistent with the previous exact local kernel characterization.

## 3. Pinned mixed-field ratios relative to the factorial kernel

Write $L_m=L(1,\chi_m)$ for nontrivial signed squarefree parameters. The mixed fields satisfy the further coupled constraint
$$
 \left|\log\frac{L_{dQ}}{L_{sd}}\right|
 +\left|\log\frac{L_{-dQ}}{L_{-sd}}\right|
 \le2\log2+o(1).
 \tag{5}
$$
Indeed their primitive characters agree at all primes through $n$ with the indicated base characters, as established above. For odd $\ell>n$ the first difference in character values is
$$
 \delta'_\ell=\chi_{sd}(\ell)(\chi_{sQ}(\ell)-1),
 \qquad |\delta'_\ell|\le2,
$$
and the second difference equals $\chi_{-1}(\ell)\delta'_\ell$. Consequently the logarithm of the first ratio is $\sum_{n<\ell\le Y}\delta'_\ell/\ell+o(1)$, and that of the second is $\sum_{n<\ell\le Y}\chi_{-1}(\ell)\delta'_\ell/\ell+o(1)$. Sum and difference again restrict to the two progressions, with magnitude at most $2\log2+o(1)$ each, which proves (5).

By the class number formulas, these are exact ratios of normalized class-number or class-number–regulator products. Setting
$$
 \mathcal C(m)=
 \begin{cases}
 2h_mR_m/\sqrt{D_m},&m>0,\\
 \pi h_m/\sqrt{|D_m|},&m<0
 \end{cases}
$$
(with $h_m$ meaning the class number of $\mathbb Q(\sqrt m)$, and moving imaginary fields of size $|m|>3$), the two ratios in (5) equal $\mathcal C(dQ)/\mathcal C(sd)$ and $\mathcal C(-dQ)/\mathcal C(-sd)$, respectively. In the first case both regulators are those of the full maximal orders. For the actual positive shift the [fundamental-unit theorem](factorial-pell-fundamental-unit.md) identifies the real mixed regulator with $\log(2F+1+2Uu\sqrt{dQ})$, when its stated hypotheses are used, and the formula can then be substituted. No regulator identification is needed for the analytic coupled estimate itself.

These character pinning bounds use the same exact congruence for every actual row, rather than selecting a density-one subfamily, and explicitly account for the prime two, ramified factors and the correlation between real and imaginary quadratic characters. They give pointwise necessary class-number scales for actual squarepart owners. Neither the pinned scales nor the conductor ratio produce a conflicting upper bound on the class groups or rule out an arbitrary isolated exterior square prime. Erdős #1102 remains open.
