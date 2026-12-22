# Quantitative vanishing first factorial ranks (Erdős #1072, partial)

*AI-assisted proof note. These are first-power and exact-valuation-one contacts with actual fixed shifted factorials. They do not prove the density-one claim of Erdős #1072, the infinitely-many-maximal-ranks claim, or squarefree infinitude in #1102.*

For fixed nonzero integer \(c\), let \(f_c(p)\) be the least positive integer \(n\) with \(p\mid n!+c\), whenever such an \(n\) exists. In particular \(f_1\) is the function in [Erdős #1072](https://www.erdosproblems.com/1072). Write \(H=\lfloor\log X/\log\log X\rfloor\). The following counts are over genuine primes at most \(X\); all asymptotics are for \(X\to\infty\).

**Unconditional.** For every fixed \(\alpha<1\), 
\[
 \#\{p\le X:f_c(p)\le p/(\log p)^\alpha\}\ge(1-o(1))H.
 \tag{1}
\]
For every fixed \(C>1\),
\[
 \#\{p\le X:f_c(p)\le Cp/\log p\}\ge(1-1/C-o(1))H.
 \tag{2}
\]
These are simultaneously realizable with disjoint prime representatives for different fixed shifts in a finite menu, and in (2) the total over \(s\) shifts is at least \((s-1/C-o(1))H\).

**Using the stated externally verified rational abc theorem.** For every fixed \(\alpha<2/3\),
\[
 \#\{p\le X:\exists n\le p^{2/3}/(\log p)^\alpha,\
             v_p(n!+c)=1\}
 \ge(1-e^{-2}-o(1))H. \tag{3}
\]
The same count is available separately for each shift in a fixed menu with mutually distinct representatives. In particular \(f_c(p)\le p^{2/3}/(\log p)^\alpha\) for those primes, but the first occurrence is not necessarily the occurrence of valuation one.

## Proof of (1)–(2)

Use the [distinct-prime factorial matching](factorial-joint-large-prime-matching.md), which extends the phase argument of [Convariance](https://hexagonmath.org/pdf/2612.01395v1) and covers finite opposite-sign menus. For all sufficiently large \(H\) it assigns mutually distinct primes \(p>H\) dividing the actual \(n!+c\) to all but \(o(H)\) of the \(sH\) labels. Since \(c\) is fixed and \(\log(H!+|c|)\le\log X\) eventually by Stirling, every representative is at most \(X\).

For (1), first take \(0\le\alpha<1\); negative \(\alpha\) are then immediate. Discard the representatives \(p\le 2H(\log H)^\alpha\). Their number is \(O(H(\log H)^{\alpha-1})=o(H)\) by PNT. The function \(p/(\log p)^\alpha\) is increasing for sufficiently large \(p\), and at the cutoff it is \((2+o(1))H\). All surviving labels have \(f_c(p)\le n\le H\), proving (1).

For (2) fix \(a\) with \(1/C<a<1\) and discard \(p\le a H\log H\), losing at most \((a+o(1))H\) of the representatives across the entire menu. The monotonicity of \(p/\log p\) and its value \((a+o(1))H\) at the cutoff imply \(f_c(p)<Cp/\log p\) for every retained representative. Let \(a\downarrow1/C\). These estimates do not assert that most primes up to \(X\) occur in a small-rank set.

## Proof of (3)

Use the [exact-valuation-one matching theorem for intervals of ratio below \(e^2\)](factorial-exact-once-matchings-e2.md), which depends on the named independently checked rational abc inequality. On the terminal interval \([M,H]\), with \(M=\lfloor H/U\rfloor+1\) for any fixed \(1<U<e^2\), that theorem matches every label to a distinct valuation-one prime; all but \(o(H)\) may be chosen exceeding
\[
 Y_M=M^{3/2}\log M/(\log\log M)^2
\]
(using the quantitative version, or its slightly stronger initial stated cutoff). Again these primes are at most \(X\) by the value-size bound. For fixed \(\alpha<2/3\), the function \(p^{2/3}/(\log p)^\alpha\) is eventually increasing, and
\[
 \frac{Y_M^{2/3}}{(\log Y_M)^\alpha}
 \asymp_{U,\alpha} M
 \frac{(\log M)^{2/3-\alpha}}{(\log\log M)^{4/3}}\gg H
\]
in the sense that the ratio to \(H\) tends to infinity. Thus every retained prime has the advertised exact-once contact at \(n\le H\). There are at least \((1-1/U-o(1))H\) such labels per shift. Let \(U\uparrow e^2\).

For context, [Lai's unconditional largest-prime theorem](https://arxiv.org/abs/2103.14894) gives infinitely many \(p\) with \(f_1(p)/p<1/(1+9\log2)+\epsilon\); the older question and conjectures are recorded in [Hardy–Subbarao, Problem G](https://www.math.ualberta.ca/~subbarao/documents/2002_Pillai.pdf). Bounds (1)–(3) use the stronger distinct-factor matching and concern a growing set of exceptionally small first ranks. They are still polylogarithmic counts rather than the \(X/\log X\) scale required for almost-all primes.

For #1102, a valuation-one contact shows exactly how one prime occurs, but other primes of the same actual shifted factorial can still be squared. No fixed-shift squarefree claim follows.
