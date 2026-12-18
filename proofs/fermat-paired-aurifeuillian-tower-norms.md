# Paired norm constraints for primitive factors in Aurifeuillian prime-power towers

*AI-assisted proof note. The congruences concern actual primitive factors and hold without a prime-size cutoff. They do not exclude a generic large Wieferich square witness with ordinary companions.*

## An elementary identity in the 3-power tower

For \(j\ge1\), set \(n=3^j,\ u=2^{(3^{j-1}-1)/2}\), and \(c=(-1)^{j-1}\). The two actual Aurifeuillian halves of \(\Phi_{4n}(2)\) in this sign convention are
\[
 A_\pm=4u^4+2u^2+1\mp c(4u^3+2u).
\]
Indeed for \(v=3^{j-1}\), write \(H_\sigma(v)=2^v+1+\sigma 2^{(v+1)/2}\). Then \(A_\pm=H_{\mp c}(3v)/H_{\pm c}(v)\), by ordinary polynomial division. The coprime positive integers \(A_\pm\) have product \((2^{2n}+1)/(2^{2n/3}+1)\). Their primes all have order \(4n\): older prime divisors cancel by lifting, and the only possible imprimitive prime here would be 3, which has base-2 order 2, not 4.

For \(p\mid A_\sigma\) write \(p=1+4n k_p\) and \(t_p=v_p(A_\sigma)\). Fix \(1\le m\le j\), use any least absolute residues \(\kappa_p\) of \(k_p\bmod 3^m\), and put \(S_\sigma=\sum_{p\mid A_\sigma}t_p\kappa_p\). Then
\[
 \begin{split}
 U&=S_+-S_-,\qquad V=S_++S_-,\qquad 3\nmid V,\\
 U^2+2V^2&\equiv0\pmod {3^m},\\
 \sum_{\sigma=\pm}\sum_{p\mid A_\sigma}t_p|\kappa_p|
 &\ge 3^{m/2}/\sqrt3 .
 \end{split}
\]
The last constant improves to 1 for even \(m\). Indeed \(U,V\) have the same parity, so \(U^2+2V^2\) is either 0 modulo 4 or 3 modulo 8. For even \(m\), a positive such multiple of \(3^m\) is at least \(3^{m+1}\).

To prove the norm congruence, set \(a=A_+-1,\ b=A_--1\). Their sum is \(4u^2(2u^2+1)\) and their difference is \(-4cu(2u^2+1)\). It follows identically that
\[
 (a-b)^4=4(a+b)\big((a-b)^2+2(a+b)^2\big).
\]
Lifting at 3 gives \(v_3(2u^2+1)=j\). With \(x=a/(4n), y=b/(4n)\) we obtain
\[
 n(x-y)^4=(x+y)\big((x-y)^2+2(x+y)^2\big),\qquad 3\nmid x+y.
\]
The integers \(x,y\) reduce to \(S_+,S_-\) modulo \(3^m\) by expanding the two actual factorizations. Thus the norm is a positive integer multiple of \(3^m\). The bound follows from \(\max(|U|,|V|)\le\sum_{\sigma,p} t_p|\kappa_p|\).

The separate branch valuations are also exact for \(j\ge2\):
\[
 v_3(A_+-1)=j+1,\qquad v_3(A_--1)=j.
\]
Use \(a=2u(2u^2+1)(u-c)\), \(b=2u(2u^2+1)(u+c)\), and \(v_3(u^2-1)=1\) with \(u\equiv c\bmod3\). Thus any \(p\mid A_+\) with \(v_3(p-1)=j\) and \(3\nmid t_p\) forces a second such prime in the **same** branch, regardless of height. This includes an exact-depth-two Wieferich owner of that rank depth. If all \(k_p\) in the anomalous branch are divisible by 3, at least one has 3-adic valuation exactly 1. The other branch always has an exact-rank-depth provider with multiplicity prime to 3. For instance \(j=4\) gives the anomalous branch \(106979941\cdot168410989\), whose two residual \(k_p\)'s are \(330185,519787\), congruent to 2 and 1 modulo 3. At \(j=1\) the anomalous branch is 1.

## The exact small-mass lattice in the 3-power tower

Put \(\pi=1+\sqrt{-2}\) in \(\mathbb Z[\sqrt{-2}]\). The local orientation of the norm congruence (or just the fact that \(3\nmid V\)) means that \(U+\sqrt{-2}V\) is divisible by either \(\pi^m\) or \(\bar\pi^m\), but not by the other prime over 3. Either choice gives the same absolute-value bounds by conjugation. For \(z=a+b\sqrt{-2}\), write \(M(z)=\max(|a|,|b|)\). Then the least possible \(M(U+\sqrt{-2}V)\) among pairs with the indicated norm, unit and parity constraints is
\[
 \begin{cases}
 M(\pi^m), &m\ \text{odd},\\[2pt]
 \min(M(\pi^{m+1}),\,2M(\pi^m)), &m\ \text{even}.
 \end{cases}
\]
This is the minimum for the **norm and parity conditions**, not a claim that an actual tower factorization attains it.

To see this, write \(U+\sqrt{-2}V=\pi^m(a+b\sqrt{-2})\). Modulo 2 the two coefficient parities force \(b\) even for odd \(m\) and \(a\equiv b\bmod2\) for even \(m\). For odd \(m\), the candidate quotient 1 gives \(M\le3^{m/2}\). Any quotient of norm greater than 3 cannot improve it since the total norm is at most \(3M^2\); with \(b\) even, the only eligible quotients of norm at most 3 are \(\pm1\). For even \(m\), quotient \(\pi\) provides \(M\le\sqrt3\,3^{m/2}\). It suffices to consider quotient norms at most 9, and the parity and forbidden-conjugate conditions leave, up to sign, \(\pi,\ 2,\ 2\sqrt{-2}\). The last can never beat 2: multiplication by \(\sqrt{-2}\) turns coefficients \(a,b\) into \(-2b,a\) and cannot decrease their maximum. This proves the formula.

## A paired algebraic constraint at every fixed odd prime \(r\ne5\)

Let \(r\ne5\) be an odd prime, \(\chi=(2/r)\), \(y=\sqrt2\), \(f_\sigma(Z)=Z^2+\sigma yZ+1\), and put
\[
 A_{j,\sigma}=\frac{f_{\sigma\chi^j}(y^{r^j})}
                    {f_{\sigma\chi^{j-1}}(y^{r^{j-1}})} .
\]
Raising the two pairs of primitive eighth roots to \(r\) proves the corresponding monic polynomial divisibility, and hence integrality after evaluation. The positive \(A_{j,\sigma}\) are coprime, their product is \(\Phi_{4r^j}(2)\), and all their factors have order \(4r^j\) by lifting, with \(r=5\) excluded as the imprimitive case. For \(r>5\), the earlier [mixed-color valuation proof](fermat-mixed-color-exact-valuations.md) already gives the common initial valuation and a first-digit companion obstruction at a Wieferich parent; that is not a new claim here.

Work in the unramified local field containing \(y\). Let \(\xi\) be its Teichmüller representative, \(t=\log_r(y/\xi)\), and \(h=v_r(t)=v_r(2^{r-1}-1)\). Then \(\xi^r=\chi\xi\); put \(F_\sigma(z)=f_\sigma(\xi\exp z)\) and \(D_\sigma=F'_\sigma(0)/F_\sigma(0)\), so \(A_{j,\sigma}=F_\sigma(r^j t)/F_\sigma(r^{j-1}t)\). The denominators are units for \(r\ne5\). Taylor expansion at \(0\) gives
\[
 \frac{\log_r A_{j,\sigma}}{4r^j}
 \equiv \frac{r-1}{4r}D_\sigma t\pmod{r^j}.
\]
For the remainder, the coefficients of \(\log(F_\sigma(z)/F_\sigma(0))\) of degree \(s\) have valuation at least \(-v_r(s!)\) by differentiating \(F'_\sigma/F_\sigma\). At \(v_r(z)\ge1\) the terms of degree at least 2 then have valuation at least \(2v_r(z)\); dividing the difference by \(4r^j\) gives at least \(j+2h-2\). On the factorization side, writing \(p=1+4r^j k_p\) gives \(\log_r(p)/(4r^j)\equiv k_p\bmod r^j\).

Define \(S_\sigma\) using centered \(k_p\bmod r^m\) for \(m\le j\), and let \(U=S_+-S_-, V=S_++S_-\). Set \(z=\xi^2,\ w=y\xi\). Since \(w^2=2z\), direct subtraction and addition in \(D_\sigma=(2z+\sigma w)/(z+\sigma w+1)\) give
\[
 U\equiv RV\bmod r^m,\qquad R=\frac{(1-z)w}{2z^2}.
\]
For \(m\ge h\), \(v_r(V)=h-1\): the sum of the two derivatives is \(4z^2/(z^2+1)\equiv16/5\bmod r\), a unit. This identity specializes to \(R^2=-2\) for \(r=3\). For general \(r\), \(R\) is irrational: \(R^2=(1-z)^2/(2z^3)\); if this were rational, conjugating \(z\) to \(z^{-1}\) would force \(z^4=1\). The order of \(z\) is the order of 2 modulo \(r\), so this only permits \(r=3,5\), of which \(r=3\) gives the irrational square root. All conjugates of \(R\) have absolute value at most \(\sqrt2\), and \(2R\) is integral. Thus the nonzero integer
\[
 N_{\mathbb Q(R)/\mathbb Q}(2U-2RV)
\]
is divisible by \(r^m\). With \(d=[\mathbb Q(R):\mathbb Q]\) the total valuation-weighted centered residue mass is at least \(r^{m/d}/(2(1+\sqrt2))\).

There is also an effective near-square-root bound for every fixed \(r\), using the [checked effective Subspace Theorem](https://math.mit.edu/~drew/alpoge-anon-claude/#the-41-statements). Reduce \(U/V=U'/V'\) with coprime integers, and put \(L=m-h+1\). Then \(V'\) is an \(r\)-adic unit and \(|U'/V'-R|_r\le r^{-L}\) at the selected place. Take a fixed Galois number field containing \(R\), for example \(\mathbb Q(\zeta_{2(r-1)},\sqrt2)\). At every place over \(r\) use frames \((X-R_PY,Y)\), with \(R_P\) the conjugate that transports the selected place; at all infinite places use the coordinate frames. The finite normalized factors give a product at most \(r^{-[K:\mathbb Q]L}\) and the archimedean factors are at most 1. If the projective height of \((U',V')\) is at most \(r^{L/(2+\epsilon)}\), this satisfies the theorem's normalized smallness for the fixed choice of exponent \(2+1/(s+1)\le2+\epsilon\). Below its height threshold the height is already bounded; above it the theorem produces a bounded-height relation for \((U',V')\), also bounding their rational ratio by a constant depending only on \(r,\epsilon\). Those finitely many ratios can be excluded for sufficiently large \(L\) by evaluating their nonzero local distance to \(R\), an effective operation. Hence for fixed \(r,\epsilon>0\) and sufficiently large \(m\) (effectively), the total centered residue mass is greater than \(r^{(m-h+1)/(2+\epsilon)}\). This is a written application of the verified input, not itself a Lean formalization.

The paired inequalities force actual factor mass or companions whenever a proposed set of square owners cannot supply the required residual mass. In particular at \(r=3\) and \(m=j\), if only \(K\) primitive factors contribute and their multiplicities are at most \(H\), some contributor has \(p\gg n^{3/2}/(KH)\). Ordinary primes can provide the mass. No conclusion about absence of unrestricted square divisors or squarefree infinitude follows.


## Linear residual mass on infinitely many levels

At each fixed \(r\ne5\), a single fixed branch has the stronger bound
\[
      \sum_{p\mid A_{j,\sigma}}t_p\,|[k_p]_{r^j}|
      \ \ge\ \frac{r^j}{r+1}
\]
for infinitely many \(j\), where the brackets are centered representatives. This assertion is elementary once the stable congruences above are given; it does not use the effective Subspace Theorem. In particular, on these levels, if at most \(K\) factors in that branch contribute and their multiplicities are at most \(H\), some factor has \(p\gg_r r^{2j}/(KH)\).

In fact the stable constants \(C_\sigma=(r-1)D_\sigma t/(4r)\) in those congruences cannot both be rational integers, since their sum is nonzero and \((C_+-C_-)/(C_++C_-)=R\) is irrational. Fix a branch with \(C_\sigma\notin\mathbb Z\); let \(c_j\) be the centered representative of that constant modulo \(r^j\). If \(|c_j|<r^j/(r+1)\) and \(|c_{j+1}|<r^{j+1}/(r+1)\), their congruence modulo \(r^j\) forces equality, since their difference has absolute value less than \(r^j\). The bounds cannot both continue at every sufficiently large level, because stabilization would make \(C_\sigma\) a rational integer. Thus infinitely often \(|c_j|\ge r^j/(r+1)\). The actual signed sum has absolute value at least \(|c_j|\), because it represents the same class. This gives the asserted mass bound, and \(|[k_p]_{r^j}|\le k_p\) gives the prime-size consequence under the stated sparsity assumption.


As a corollary, the linear mass conclusion removes the need for a **number-of-factors** hypothesis if multiplicities are bounded. Write \(n=r^j\). For fixed \(H\), on the same infinite subsequence the chosen half either has a prime of multiplicity \(>H\), or has a prime
\[
      p\gg_{r,H} n^{3/2}\sqrt{\log n}.
\]
Indeed its primitive primes are all \(1\bmod 4n\). If they lie below \(P=c n^{3/2}\sqrt{\log n}\), the [Brun–Titchmarsh bound](https://doi.org/10.1112/S0025579300004708) counts \(O(P/(n\log(P/n)))\) such primes. With multiplicities at most \(H\) and each residue of size \(\le P/(4n)\), their total mass is \(O(Hc^2 n)\), too small if \(c\) depends sufficiently small on \(r,H\). The same argument on the elementary \(r=3\) square-root bound, now counting both halves, gives at every sufficiently large level either a multiplicity \(>H\) or a factor \(\gg_H n^{5/4}\sqrt{\log n}\). These disjunctions do not decide which alternative occurs.
