# Wild-character completion and a conditional Wieferich counting criterion

*Proof note, 16 December 2026. AI-assisted derivation; no priority claim.*

There is an exact obstruction to getting a valuation-one result merely by replacing tame Weil completion by wild-character completion modulo \(p^2\). A separate conditional counting criterion does imply actual squarefree dyadic rows. It does not establish the required Wieferich count.

## Exact stationary completion can still be trivial

Let \(\chi\) be a character modulo \(p^2\) with wild frequency \(c\ne0\), so \(\chi(1+pu)=e_p(cu)\). Let \(\rho\) be a twisting character whose frequency is \(b\). For a fixed polynomial \(P\), write \(x=a+pt\), and keep only unit terms with \(aP(a)\ne0\bmod p\). The inner sum over \(t\bmod p\) in
\[
 \sum_{x\bmod p^2}\chi(P(x))\rho(x)
\]
vanishes unless \(b=-c\,aP'(a)/P(a)\bmod p\), where it contributes a factor \(p\). This follows by the first Taylor expansion of \(P(a+pt)\) modulo \(p^2\). In the relevant elementary case \(P(x)=1+x\), the map \(a\mapsto a/(1+a)\) is injective on its domain. Each surviving \(b\) therefore has a single stationary residue and its complete sum has **exact** magnitude \(p\), not merely an upper bound of that size.

Let \(H\) be an order-\(d\) subgroup of the Teichmüller units modulo \(p^2\). To complete a sum over \(H\), one may first use the tame annihilator, selecting the reductions of \(H\), and then average over the \(p\) wild frequencies to impose the Teichmüller lift. For \(P=1+x\) there are exactly as many surviving wild frequencies as selected residues other than \(-1\); each has magnitude \(p\). Taking absolute values even **after** this exact sparsity calculation therefore gives only the trivial bound \(d\) (or \(d-1\)). Any nontrivial conclusion needs cancellation between the stationary phases.

For example, if \(\omega(a)\) denotes the Teichmüller lift of a nonzero residue and \(a\ne-1\), then
\[
 q_p(1+\omega(a))=-\frac{L_p(-a)}{1+a},\qquad
 L_p(X)=\sum_{j=1}^{p-1}X^j/j\quad\bmod p .
\]
Indeed \((1+a)^p\equiv1+a^p-pL_p(-a)\bmod p^2\), and \(a^p\) is the Teichmüller lift modulo \(p^2\). The missing cancellation is thus tied to the finite-logarithm phase on the actual rank orbit. A tame character estimate for a fixed-degree polynomial is a different input.

## Conditional squarefree prime rows

Let \(W(Y)\) count base-2 Wieferich primes through \(Y\). Assume classical \(abc\) and
\[
 \liminf_{Y\to\infty}\frac{W(Y)\log\log Y}{\log Y}<\infty .
\]
Fix any finite menu of dyadic colors \(s\) whose seeds \(2^{2^s}+1\) are squarefree. Along a subsequence of upper cutoffs for prime exponents \(r\), the relative proportion of \(r\) for which **all** the terms \(2^{2^s r}+1\) in the menu are squarefree, as well as \(2^r-1\), tends to one.

To see it, \(abc\) implies that for each fixed \(\epsilon>0\) any prime square dividing \(2^n\pm1\) has \(\log p\le\epsilon n\) for sufficiently large \(n\). Use the radical bound \(\operatorname{rad}(2(2^n\pm1))\le2(2^n\pm1)/p\) in the \(abc\) triple. For a prime base exponent \(r\) in a fixed plus color, the squarefree seed's primes keep valuation one outside its finitely many prime divisors \(r\); other square witnesses necessarily have exact order \(2^{s+1}r\) and are Wieferich. For the minus sign on prime \(r\), all square witnesses have exact order \(r\) and are Wieferich. Any one prime can therefore spoil at most one \(r\) in the whole menu.

Along arbitrarily large \(Y\) we have \(W(Y)\le C\log Y/\log\log Y\) for some fixed \(C\). With \(D=\max(1,\max_s2^s)\), take \(r\le X=\log Y/(\epsilon D)\). The square-size estimate puts every witness from these rows below \(Y\); the prime number theorem gives a spoiled relative proportion at most \(C\epsilon D+o(1)\). Let \(\epsilon\) decrease to zero and choose a subsequence. Conversely, under \(abc\), eventual nonsquarefreeness in even one specified squarefree color forces \(W(Y)\log\log Y/\log Y\to\infty\), by the same argument with every sufficiently large prime \(r\) spoiled and with \(\epsilon\) arbitrary. No bound of the required kind for actual high-rank Wieferich primes is used or claimed.
