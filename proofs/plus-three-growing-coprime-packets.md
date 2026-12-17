# Growing coprime packets for \(2^n+3\)

*AI-assisted. This treats actual integers and actual ordinary square divisors. It does not exclude common Wieferich witnesses or arbitrary larger ordinary squares.*

For each large \(X\), one can find a base exponent \(n\in[X,2X]\) such that the
\[
 2^n+3,\quad 2^{2n}+3,\quad\ldots,\quad2^{Kn}+3
\]
are pairwise coprime, with
\[
 K\ge (1/\sqrt{\log3}-o(1))\sqrt{\log X\,\log\log X}.
\]
There are also growing packets of this type in which **every** row is free of ordinary prime squares through \(X^{1-o(1)}\), taking \(K\to\infty\) with \(K=o(\sqrt{\log X\,\log\log X})\). Ordinary means \(2^{p-1}\not\equiv1\bmod p^2\).

## 1. Remove small target ranks pointwise

For every prime \(q\le K\) let
\[
 e_q=
 \begin{cases}
 \lceil\log_q(3^K+1)\rceil & q\le\sqrt K,\\
 \lceil\log_q(3^q+1)\rceil & q>\sqrt K,
 \end{cases}
 \qquad M_K=\prod_{q\le K}q^{e_q}.
\]
If \(M_K\mid n\) and \(p\mid2^n+3\), put \(u=\operatorname{ord}_p(-3)\). The primes 2 and 3 cannot divide the row, and \(u=1\) would give \(p\mid4\). If \(2\le u\le K\), take its least prime factor \(q\). When \(q>\sqrt K\), necessarily \(u=q\). Since \(p\le3^u+1\), the chosen \(e_q\) kills the entire \(q\)-part of \(\operatorname{ord}_p(2)\) in the order of \(2^n\), contradicting \(2^n=-3\bmod p\). Thus \(u>K\). If a prime divided two packet rows, the order of \(2^n\) modulo it would divide their multiplier difference, and the order of \(-3\) would then be at most \(K-1\). This is impossible.

The small \(q\)'s cost \(O(K^{3/2}/\log K)\) in \(\log M_K\). The large \(q\)'s cost \((\log3)\sum_{q\le K}q+O(K)\), hence
\[
 \log M_K\le(\log3/2+o(1))K^2/\log K.
\]
Choose \(K\) just below the stated threshold, so \(M_K\le X\); an integer multiple lies in \([X,2X]\).

## 2. Cutoffs for all rows at once

Put \(M=M_K\), \(J=X/M\), and let \(n=Mj\), with \(J\le j\le2J\) and \(j\) divisible by no prime at most \(K\). Write \(Q=\prod_{q\le K}q\) and \(V(K)=\prod_{q\le K}(1-1/q)\). Assume \(J\) exceeds a fixed positive power of \(X\) and \(K\) is in the range above. Then \(Q=J^{o(1)}\), and inclusion-exclusion gives \((1+o(1))JV(K)\) possible \(j\), with \(V(K)\sim e^{-\gamma}/\log K\). The product \(y=ij\), \(1\le i\le K\), determines both \(i\) and \(j\), since \(i\) is the entire part of \(y\) supported on primes at most \(K\).

We use the elementary order bounds
\[
 \sum_{p>R}\frac1{p u_p}\ll R^{-1/2},\qquad
 \sum_{p:u_p>K}\frac1{p u_p}\le \frac{\log2+o(1)}{K},
 \quad u_p=\operatorname{ord}_p(-3),
\]
where \(p=2,3\) may be omitted. For the first bound, on \(P<p\le2P\), the sum of \(\log p\) over \(u_p\le D\) is \(O(D^2)\) by the product of all nonzero \((-3)^d-1,\ d\le D\). The same sum is \(O(P)\) trivially. Partial summation gives \(\sum\log p/u_p\ll \sqrt P\), and dyadic summation gives, more precisely, \(O(R^{-1/2}/\log R)\) in the first bound. For the second use \(K<p\le K^2\) and Mertens on primes, then that refined tail above \(K^2\).

For ordinary \(p\) and a given multiplier \(i\), a square hit imposes one class of \(j\) modulo \(pT_i\), where \(T_i=\operatorname{ord}_p(2^{iM})\). In a compatible class \(u_p\mid T_i\), and \(p>K\) implies \(p\nmid iM\), so the wild factor \(p\) is present in the period. For \(p\le3^{\sqrt K}\) the chosen \(M\) also kills the \(q\)-part of \(\operatorname{ord}_p2\) for every \(q\le K\), since \(q^{e_q}\ge3^{\sqrt K}\). Thus this class is coprime in modulus to \(Q\) and its rough-row cost is at most \(JV(K)/(p u_p)+O(2^{\pi(K)})\). Summing over all \(i\) and these primes costs at most \((\log2+o(1))JV(K)\), as far as the length terms go. For \(3^{\sqrt K}<p\le J^{1/3}\) simply ignore roughness in the length term \(J/(p u_p)\); the first tail estimate makes the summed cost \(o(JV(K))\). The total residue-class error below \(J^{1/3}\) is at most \(KJ^{1/3}2^{\pi(K)}=o(JV(K))\).

For \(p>J^{1/3}\), count across **all** products \(y\le2KJ\) in one class modulo \(pT\), \(T=\operatorname{ord}_p(2^M)\). Because each surviving product has at most one representation, each prime can remove at most \(1+2KJ/(p u_p)\) of the pairs, and hence at most that many bases. The repeat terms sum to \(o(JV(K))\) by the first tail. For any
\[
  Y=c\,JV(K)\log J,\qquad 0<c<1-\log 2,
\]
the one-per-prime terms cost at most \((c+o(1))JV(K)\). A positive proportion of the rough bases therefore clear **all** ordinary prime squares up through \(Y\) in every row. If \(K=o(\sqrt{\log X\,\log\log X})\), then \(M_K=X^{o(1)}\) and \(Y=X^{1-o(1)}\). More precisely, taking \(K=\lfloor(\log\log X)^a\rfloor\) for any fixed \(0<a<1/2\) gives \(M_K=(\log X)^{o(1)}\) and \(Y=X(\log X)^{1-o(1)}\), even though the number of packet members tends to infinity. Since the largest row exponent is at most \(2KX\), this is also a cutoff of the stated scale \(N(\log N)^{1-o(1)}\) in terms of each individual packet exponent \(N\). This conclusion does not assert that even one row is wholly squarefree.

## 3. Several shifts, with fixed seed primes removed

The coprimality construction extends to a fixed integer base \(A\ge2\) and a fixed menu of nonzero shifts \(c\) with \(|c|\ge2\), whose absolute values are pairwise multiplicatively independent. Ignore the fixed primes dividing \(A\) or one of the \(c(c+1)\). For each shift, the small-target-rank argument above is unchanged with \(3\) replaced by \(|c|\); take a common multiple of the resulting moduli.

For distinct shifts \(c,d\) and \(1\le i,j\le K\), set \(g=(i,j)\). A shared prime across the two rows divides the nonzero integer
\[
 (-c)^{j/g}-(-d)^{i/g}.
\]
For every prime not dividing \(A\) in those marker integers, add \(p-1\) to the least-common-multiple conditions for \(n\). The log cost is \(O(K^3)\): there are \(O(K^2)\) markers of log size \(O(K)\). At each such prime \(A^n=1\), so a shared prime would divide both \(c+1\) and \(d+1\), already ignored. Thus one obtains \(\gg(\log X)^{1/3}\) rows per shift at a base \(n\in[X,2X]\), with pairwise disjoint prime supports outside the fixed seed set. This last assertion concerns coprimality only; the extra modulus for cross-shift primes need not preserve the square-sieve periods in §2.

## 4. Dependent shifts with a larger packet

For a fixed set of distinct positive odd integers \(h\le H\), take the shifts \(c_h=3^h\) and restrict the multipliers \(1\le i\le K\) to those coprime to the product of the labels \(h\). This keeps a positive proportion. A cross-shared prime between labels \(h,\ell\) would force
\[
 \operatorname{ord}_p(-3)\mid (h j-\ell i)/\gcd(i,j).
\]
The numerator cannot vanish for distinct labels: at primes dividing \(h\ell\), the multiplier coprimality makes the valuations of \(hj\) and \(\ell i\) those of \(h,\ell\) alone. Thus a cross-shared prime has target order at most \(HK\) in each label. Use the small-rank modulus at one threshold \(U=C K\), with fixed \(C>H\), and use \(3^H\) as the bound on the target bases in its definition. For each label, this kills all target orders in \([2,U]\), as before. The only remaining shared primes belong to the fixed seed set. Since \(\log M_U=O_H(K^2/\log K)\), packet sizes of order \(\sqrt{\log X\,\log\log X}\) are possible here.

The square sieve of §2 applies simultaneously outside the seed set. To see the constants, write \(m\) for the number of labels and choose \(C>\max(H,m\log2)\). On the rough base family, the low-prime loss is at most \((m K/U)(\log2+o(1)) J V(K)\); apply the same order sum to each fixed target \(-3^h\). In the high-prime range, for a fixed label the products of the multiplier and rough base remain unique, so charge at most \(m\pi(Y)\) and the same negligible repeated-incidence bound. Thus a fixed positive constant times \(J V(K)\log J\) is again a simultaneous cutoff. The gain in attainable packet size over §3 comes from the nonzero differences of exponents, not from a claim about independence of the different prime-square phases.

## 5. Consecutive multiples: shorter packets, a simpler square sieve

Instead of comparing multiples of a single selected row, take the \(K\) exponents \(M_K(t+1),\ldots,M_K(t+K)\). A shared prime would force \(\operatorname{ord}_p(2^{M_K})\) to divide a difference of two multipliers of size at most \(K-1\); this contradicts the same target-order bound \(u_p>K\). Thus **every** such packet is pairwise coprime and has diameter \((K-1)M_K\). In every additive interval of sufficiently large length \(H\), the construction supplies \((1/\sqrt{\log3}-o(1))\sqrt{\log H\,\log\log H}\) rows. Indeed the interval contains \(K\) consecutive multiples once \(KM_K\le H\), and the extra \(\log K\) cost does not change the rank constant.

There is also an improvement in the square cutoff. Group the exponents into disjoint blocks
\[
 n_{j,i}=M_K(Kj+i),\qquad J<j\le2J,\quad 1\le i\le K .
\]
Here \(J\) is an integer tending to infinity. The \(y=Kj+i\) form a single interval of \(KJ\) distinct integers. Every compatible ordinary prime \(p\) has one square-hit class in \(y\) modulo \(pT\), \(T=\operatorname{ord}_p 2^{M_K}\), and \(u_p\mid T\). This holds because a divisor has \(p>K\), so \(p\nmid M_K\). Hence there are at most
\[
 KJ \sum_{p:u_p>K}\frac{1}{p u_p}+\pi(Y)
   \ \le\ (\log 2+o(1))J+\pi(Y)
\]
row hits through \(Y\). A hit spoils just one block. For \(Y=cJ\log J\) with \(0<c<1-\log2\), a positive proportion of blocks therefore avoid **every** ordinary prime square up to \(Y\) in all \(K\) rows. The \(o(1)\) assumes \(K\to\infty\), as in §2. At physical scale \(X\asymp K M_KJ\), this saves the roughness loss in §2.

The auxiliary [exact gcd construction](plus-three-short-additive-coprime-packets.md) gives a different, base-independent property: all exponent pair differences equal their pairwise gcds. It is not needed for the stronger base-specific packet size above.

## 6. A rank-resolved necessary condition for eventual failure

Fix an order threshold \(U\), take \(M=M_U\), and let \(L=\lfloor X/M\rfloor\). Put \(Y=2^{X/2}+2\), an upper bound for any square-dividing prime across these rows. Let \(H_U(Y)\) count primes \(p\le Y\) with target order \(u_p>U\) for which some positive \(n<p\) satisfies \(p^2\mid2^n+3\). Write \(\mathcal W\) for the primes that are both base-2 and base-3 Wieferich and actually support a square hit. If \(S(X)\) counts the squarefree rows in \(1\le n\le X\), then
\[
 S(X)\ \ge\
 L\left(1-\sum_{p:u_p>U}\frac1{p u_p}
          -\sum_{\substack{p\le Y,\ p\in\mathcal W\\ U<u_p\le L}}\frac1{u_p}\right)
 -\pi(X)-H_U(Y).
\]
To see this, restrict to \(n=My\), \(1\le y\le L\); they avoid all target ranks through \(U\). Ordinary \(p\le X\) contribute at most \(1+L/(p u_p)\) rows per prime, and \(p>X\) give at most one row at a prime counted by \(H_U(Y)\). A nonordinary supporting prime is common Wieferich by raising its square-hit equality to \(p-1\). Its square period in the original exponent is \(\operatorname{ord}_p2\le p-1\), so every such prime is also counted by \(H_U(Y)\). In the compressed exponent \(y\) it charges one endpoint, plus at most \(L/u_p\) when the compressed period is at most \(L\), in which case \(u_p\le L\). The ordinary tail is \(O(1/U)\) by §2.

This is a tradeoff for actual witnesses: a shortage of early high-rank primes can only be offset by the reciprocal weight of common Wieferich primes in the specific target-rank band \((U,L]\). It is a localized version of the [global early-hit criterion](plus-three-early-hit-density-criterion.md), not an estimate on either unknown term.

## 7. The periodic loss is in fact negligible

For the fixed \(+3\) packet modulus, consider only primes that can divide a row with exponent a multiple of \(M_K\). If \(p\le K^2\), then \(T=\operatorname{ord}_p(2^{M_K})\) has no prime factor at most \(K\): even the smaller prescribed powers \(q^{e_q}\) exceed \(K^2\) for large \(K\). On support \(K<u_p\mid T\le p-1<K^2\), so \(T=u_p\) is a single prime \(q>K\). Write \(p=mq+1\), with \(m\le K\). In a dyadic band \(Q<q\le2Q\), \(Q\ge K/2\), the uniform two-linear-form Selberg upper-bound sieve gives
\[
 \#\{q\ \mathrm{prime}: Q<q\le2Q,\ mq+1\text{ prime}\}
 \ll \frac{m}{\varphi(m)}\frac{Q}{(\log Q)^2}.
\]
For odd \(m\) the band contributes nothing once \(q>2\). For even \(m\), the local root count is one at primes dividing \(m\) and two at other odd primes; these give the stated singular factor uniformly. Sieving at \(Q\) to a sufficiently small fixed power has negligible remainder, uniformly in \(m\), since each product of sieve primes has at most \(2^{\omega(d)}\) root classes. The prime values in question exceed the sieve cutoff.

Since \(p u_p\ge mQ^2\), summing this estimate with the weight \(1/(p u_p)\), then using \(\sum_{m\le K}1/\varphi(m)\ll\log K\) and summing the dyadic \(Q\)-bands, gives \(O(1/(K\log K))\). For \(p>K^2\) the rank-one order tail of §2 gives the same bound. Thus the periodic contribution in §5 is \(O(J/\log K)=o(J)\). In particular, for **any fixed \(c<1\)**, a positive proportion of the additive packets simultaneously avoid all ordinary squares through \(cJ\log J\); for \(Y=o(J\log J)\) the surviving proportion tends to one. The same refinement in §2 replaces its admissible constant by any fixed \(c<1\) in the normalization \(Y=cJV(K)\log J\).

A sharper choice of the modulus gives additive packets of order \((\log H)^{2/3}(\log\log H)^{1/3}\) in length \(H\), retaining and enlarging the ordinary-square cutoff. See [unoccupied rank depths](plus-three-unoccupied-rank-packets.md).
