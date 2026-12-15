# Imprimitive primes in the large layers of \(2^n+1\)

*Research note, December 2026. An unconditional partial result related to [Erdős problem #1102](https://www.erdosproblems.com/1102), not a solution. AI-assisted derivation; no priority claim.*

**Theorem.** Fix \(0<\delta<1\). With at most \(O_\delta(X^{1-\delta/3})\) exceptional odd \(u\in[X,2X]\), simultaneously for every \(s\ge 0\) and every divisor \(d\mid u\) with \(d\ge u^\delta\), each prime divisor \(p\) of
\[
\Phi_{2d}\!\left(2^{2^s}\right)
\]
has \(\operatorname{ord}_p(2)=2^{s+1}d\). In particular, a prime divisor in such a layer cannot also divide any other layer of \(2^{2^su}+1\), and it occurs with multiplicity at least two precisely when \(2^{p-1}\equiv 1\pmod{p^2}\).

## Proof

Put \(A=2^{2^s}\) and \(D=2^{s+1}\). For odd \(u\), the factorization is \(A^u+1=\prod_{d\mid u}\Phi_{2d}(A)\). Each factor is odd. If \(p\) divides a layer, write \(\operatorname{ord}_p(A)=2t\), where \(t\) is odd. For any odd \(w\), \(p\mid A^w+1\) precisely when \(t\mid w\). In that case LTE gives
\[
v_p(A^w+1)=v_p(A^t+1)+v_p(w/t).
\]
Taking successive differences over divisors (Möbius inversion) shows that the only possible layers divisible by \(p\) are \(d=t\) and \(d=tp^v\) for \(v\ge1\). Indeed, the divisor sum of the proposed contributions, \(v_p(A^t+1)\) at \(t\) and one at each \(tp^v\), is exactly the displayed valuation for every odd \(w\). We call the latter occurrences imprimitive. The relation between the orders of \(2\) and \(A\) gives \(\operatorname{ord}_p(2)=Dt\), so \(p\equiv1\pmod{Dt}\) and \(t<p\).

Count bad odd \(u\in[X,2X]\), and put \(\epsilon=\delta/3\). If an imprimitive \(p\le X^\epsilon\) occurs in \(d\ge X^\delta\), then \(p^v=d/t\ge X^\delta/p\). Hence \(u\) is divisible by the least \(p\)-power at least \(X^\delta/p\). Summing the bound \(O(X^{1-\delta}p)\) for such rows over \(p\le X^\epsilon\) gives \(O(X^{1-\delta+2\epsilon})\), independently of \(s\). The least power in question is at most \(X^\delta<X\), so the bound needs no additional large rounding term.

For \(p>X^\epsilon\), first discard all \(u\) divisible by the square of any such prime; this costs \(O(X^{1-\epsilon})\). The remaining imprimitive case is \(d=tp\). Fix the cofactor \(j=u/d\), put \(Z=X/j\), and note \(tp\in[Z,2Z]\) and \(p\equiv1\pmod{Dt}\). For \(t\le T\), primes \(p>X^\epsilon\) dividing the fixed integer \(A^t+1\) number \(O_\epsilon(Dt/\log X)\), by its logarithmic size. Their sum is \(O_\epsilon(DT^2/\log X)\) for \(T\ge1\). For \(t>T\), the congruence and \(p\le2Z/t\) give \(O(Z/(Dt^2))\) possibilities per \(t\): write \(p=1+mDt\) with \(m\ge1\). The total is \(O(Z/(DT))\).

If \(T=(Z\log X/D^2)^{1/3}\ge1\), these two bounds give \(O_\epsilon(Z^{2/3}/(D\log X)^{1/3})\). Otherwise sum \(O(Z/(Dt^2))\) directly for all \(t\ge1\), giving \(O(Z/D)\). Summing over the dyadic \(D=2,4,8,\ldots\) gives \(O_\epsilon(Z^{2/3})\) in total (the second range contributes \(O(\sqrt{Z/\log X})\)). Now sum over \(j\le2X^{1-\delta}\); the result is \(O_\epsilon(X^{1-\delta/3})=o(X)\). Let \(X\to\infty\) and then \(R\to\infty\). This proves the density-one claim, since the estimates on dyadic intervals also give an exceptional set of size \(o(X)\) up to \(X\).

Finally, if \(p\) is primitive at a large layer \(d\), any imprimitive recurrence must be at the larger layer \(dp^v\); if that layer divides \(u\) it is also covered by the theorem. At the primitive occurrence, the multiplicity is \(v_p(2^{2^s d}+1)=v_p(2^{Dd}-1)=v_p(2^{p-1}-1)\) by LTE, because \(Dd\mid p-1\) and \(2^{2^s d}-1\) is a unit modulo \(p\). Thus large-layer square witnesses must be genuine base-2 Wieferich primes of exact order \(Dd\). The argument neither excludes those primes nor controls all smaller layers.
