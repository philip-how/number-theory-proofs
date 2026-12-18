# Bounded-gap square repeaters on disjoint dyadic towers

*AI-assisted proof note.*

For any fixed integer \(H\ge1\), there exist one fixed positive integer \(A=A_H\) and infinitely many distinct prime colors \(C_1,C_2,\ldots\) such that, for
\[
n_{i,j}=A\,2^{C_i^j},\qquad j\ge0,
\]
no odd prime \(p\ge5\) supplies actual square hits across a gap \(1\le h\le H\) in one color and also across a gap \(1\le k\le H\) in a different color. The hits in the two colors need not use the same gap or the same starting index. This applies to ordinary and common-Wieferich primes alike; it strengthens the [prior two-color persistence observation](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/dyadic-tower-square-owner-dynamics.md). For odd-only gaps \(1,3,\ldots,H\), one can take \(A=1\). These are restrictions on actual repeaters, not on singleton witnesses.

Here is the proof including the finite exceptional cleanup. Given a repeated owner \(p\), let \(T=\operatorname{ord}_{p^2}(2)\), \(M=\operatorname{oddpart}(T/\gcd(T,A))\), and \(d=\operatorname{ord}_M(2)\), with order \(1\) at modulus \(1\). Comparing the two exponents gives \(T\mid A\,2^{C_i^j}(2^{C_i^j(C_i^h-1)}-1)\). Since the last factor is odd, the full two-part of \(T\) already divides the earlier exponent. Its odd part after dividing out \(A\) is coprime to \(2\). Thus the actual hit has \(\operatorname{ord}_{p^2}(-3)=M\), and
\[
d\mid C_i^j(C_i^h-1).
\]
These hold even for the initial row, with no tower saturation hypothesis.

Construct the prime colors by CRT and Dirichlet, taking each \(C_i\equiv3\pmod8\), larger than all prime factors of each \(C_a\prod_{h=1}^H(C_a^h-1)\), \(a<i\), and primitive modulo \(q^2\) at every odd prime \(q\) dividing those products. Such a CRT class is reduced; a primitive root modulo \(q^2\) remains primitive modulo every higher \(q^a\). If one \(d\) occurs for an earlier and a later color, every odd prime \(q\mid d\) is in the later construction's CRT list, so is not the later color, and the full order \(\varphi(q^b)\) modulo \(q^b\Vert d\) must divide the *later* gap \(k\). At \(2\), \(C_i\equiv3\bmod8\) gives order \(2\) modulo \(4\) and \(2^{b-2}\) modulo \(2^b\) for \(b\ge3\); in particular if \(k\) is odd, only \(2^1\) is possible. For \(1\le k\le H\), put
\[
D_k=2^{2+v_2(k)}\prod_{\substack{q\text{ odd prime}\\q-1\mid k}}q^{1+v_q(k)},\quad D=\operatorname{lcm}_{k\le H}D_k.
\]
Then \(d\mid D\), \(M\mid 2^D-1\) and \(p^2\mid U:=|(-3)^{2^D-1}-1|\). This last finite prime set is independent of the multiplier \(A\). Take \(A=\operatorname{lcm}_{p^2\mid U}\operatorname{ord}_{p^2}(2)\) (or simply \(A=U!\)); since \(T\mid A\) at each candidate, all such rows have \(2^{n_{i,j}}\equiv1\pmod{p^2}\), impossible for a square owner \(p\ge5\). For odd gaps alone, instead prescribe \(C_i\equiv-1\bmod q\) at every prior odd prime marker (with \(C_i\equiv3\pmod4\)). Then at an odd later gap no odd \(q\mid d\) remains, and \(d\mid2\). Thus \(M\mid3\) and \(p^2\mid (-3)^3-1=-28\) contradict \(p\ge5\), so no multiplier is necessary. A single infinite family works eventually for each fixed bound on odd gaps by prescribing all odd \(h\le i\) at the \(i\)-th CRT step.

Limit: this does not rule out different singleton owners on every one of the rows in every color. It also does not force any whole color free of all repeating owners.

## The two signs can be mixed

The separation also holds when every hit chooses its own sign in \(2^n\pm3\). The ratio of the targets at two hits is \(\pm1\), so the comparison uses \(T\mid2(n_{j+h}-n_j)\). This leaves the odd part condition and \(d\mid C_i^j(C_i^h-1)\) unchanged, and the two-part of \(T\) exceeds that in the earlier exponent by at most a factor of two. The order of 3 modulo \(p^2\) then divides \(2M\). Use \(U=3^{2(2^D-1)}-1\) instead, again choosing \(A\) divisible by the orders of all candidate primes. For odd gaps \(d\mid2\), \(M\mid3\), and \(3^6-1=8\cdot7\cdot13\) has no prime-square factor \(p\ge5\), so \(A=1\) still works.

## Size bounds for the repeating-owner set in a fixed prime color

Fix a prime \(C\), a positive integer \(A\), and \(H\ge1\). Allow the two actual square hits in a repeat to have independent signs of \(3\). At a repeat \(p\) across \(1\le h\le H\), set \(T=\operatorname{ord}_{p^2}(2)\), \(M=\operatorname{oddpart}(T/\gcd(T,A))\), \(d=\operatorname{ord}_M(2)\). Since their target ratio is \(\pm1\), \(T\mid2(n_{j+h}-n_j)\); hence \(d\mid C^j(C^h-1)\) and the order of \(3\) modulo \(p^2\) divides \(2M\). For every prime \(q\mid M\), its rank \(R=\operatorname{ord}_q(2)\) belongs to a finite union of geometric progressions \(R=e C^a\), with \(e\) dividing some \(C^h-1\) and \(a\ge0\). The radical of \(R\) belongs to a fixed alphabet, so \(\varphi(R)\gg_{C,H} R\).

For \(1/2<\sigma\le3/4\), prove
\[
 \sum_{\operatorname{ord}_q(2)=R}q^{-\sigma}
 \ll_{C,H}\frac{R^{1-2\sigma}}{\log(2R)}.
\]
Through \(R^{3/2}\), use \(q\equiv1\bmod R\), costing \(O(R^{(1-3\sigma)/2})\), absorbed uniformly. From \(R^{3/2}\) through \(R^2\), Brun–Titchmarsh gives \(O(Y/(R\log R))\) primes through any height \(Y\) in range, then partial summation. Beyond \(R^2\), the primes divide \(2^R-1\), so at most \(O(R/\log R)\), each weight at most \(R^{-2\sigma}\). This proves the claim. On summing the geometric ranks \(R=e C^a\) with \(\eta=\sigma-1/2\), the prime sum is \(O_{C,H}(1+\log(1/\eta))\). Let \(\mathcal M\) be the monoid on all these primes. Its Euler product satisfies \(\sum_{M\in\mathcal M}M^{-\sigma}\ll_{C,H}\eta^{-K}\) for finite \(K=K(C,H)\). Taking \(\eta=1/\log Y\) gives
\[
 |\mathcal M\cap[1,Y]|\ll_{C,H}Y^{1/2}(\log Y)^K,\qquad
 \sum_{M\in\mathcal M,\,M>Y}M^{-1}\ll_{C,H}Y^{-1/2}(\log Y)^K.
\]
Also \(\varphi(M)\gg_{C,H}M\) uniformly, as the underlying prime set has convergent reciprocal sum.

In a dyadic prime band \(P<p\le2P\), a base-2 Wieferich repeater has \(p\equiv1\bmod M\) and \(p^2\mid3^{2M}-1\). For \(M\le\sqrt P\) the marker \(3^{2M}-1\) costs \(O(M/\log P)\) primes per \(M\). For \(\sqrt P<M\le P^{3/4}\) Brun–Titchmarsh costs \(O(P/(M\log P))\). Larger \(M\) cost \(O(P/M)\), negligible by the tail estimate at \(P^{3/4}\). Thus the count through \(P\) is \(O_{C,H}(P^{3/4}(\log P)^{K-1})\), for every fixed prime color. A base-2 ordinary repeater outside the fixed prime factors of \(A\) has \(p\mid M\), so \(R=\operatorname{ord}_p(2)\) is itself in the geometric rank list. Sum the marker bound \(O(R/\log R)\) through \(R\le\sqrt P\), BT \(O(P/(R\log P))\) through \(P^{3/4}\), and trivial \(O(P/R)\) beyond. The result is the stronger \(O_{A,C,H}(\sqrt P/\log P)\) for ordinary repeaters.


## Choosing the colors with a smaller logarithmic loss

For any fixed \(H\) and \(\epsilon>0\), one can choose the separating prime colors above so that each has at most \(O_{A,C,H,\epsilon}(P^{3/4}/(\log P)^{1-\epsilon})\) base-2 Wieferich repeaters through height \(P\). It suffices to take each new color \(C\) arbitrarily large with \(\tau(C^h-1)=O_H(1)\) for \(1\le h\le H\).

Here is the standard sieve verification that this is compatible with the color construction. At one step its previously prescribed reduced CRT class is fixed. Extend it by primitive roots modulo \(q^2\) for the finitely many odd primes \(q\le H+1\), and \(3\bmod8\) at 2. The valuations at these primes in \(C^h-1\) are bounded in terms of \(H\) by the primitive-root order or the lifting-the-exponent identity. Any already prescribed \(q>H+1\) has order \(q-1>H\), so is not a factor of any \(C^h-1\). At any other prime \(q>H+1\), fewer than all reduced classes are roots of \(F(T)=\prod_{h=1}^H(T^h-1)\), and at most \(\deg F\) are roots.

Sieve prime \(C\in[Y,2Y]\) in the fixed CRT class, for divisibility of \(F(C)\) by those remaining primes up to \(Y^{\delta_H}\). The lower-bound beta sieve applies with dimension at most \(\deg F\) and level \(Y^{2/5}\), when \(\delta_H>0\) is sufficiently small. To verify the distribution input, intersections for squarefree \(d\) have the usual prime main term times \(\nu(d)/\varphi(d)\), with at most \(\nu(d)\le(\deg F)^{\omega(d)}\) progressions modulo the fixed CRT modulus times \(d\). Bombieri–Vinogradov bounds the total unweighted maximum progression error by \(O(Y/\log^A Y)\) for arbitrary \(A\). The multiplicity weights follow by Cauchy–Schwarz: the second moment with one factor of the maximum error costs at most \(O(Y\sum_{d\le Y^{2/5}}\nu(d)^2/d)=Y(\log Y)^{O_H(1)}\) by the pointwise \(O(Y/d)\) bound and the elementary Euler product. This makes the total remainder negligible relative to the sieve main term. The local sieve product has at worst dimension \(\deg F\) by the prime Mertens product and \(\nu(q)/\varphi(q)\le \deg F/(q-1)\), with finitely many small primes handled by the prescribed class. Hence arbitrarily large eligible \(C\) exist. Each unsieved prime factor of \(F(C)\) is \(>Y^{\delta_H}\), and \(F(C)\ll_H Y^{\deg F}\); together with the fixed valuations this gives the desired \(O_H(1)\) bound on the divisor counts.

On such colors the constants in the rank-layer sum can be taken uniformly in \(C\) (since \(\varphi(R)\gg_H R\) and the list of divisors \(e\) has bounded size). The \(a\ge1\) part of its Euler-product logarithm, for \(\sigma=1/2+\eta\), is at most
\[
 \frac{O_H(1)}{\log C}\sum_{a\ge1}\frac{\exp(-2\eta a\log C)}a.
\]
The \(a=0\) ranks affect only the \(\eta\)-independent constant. Thus the exponent \(K\) in the counting proof can be taken \(O_H(1/\log C)\); choose each \(C\) large enough for \(K<\epsilon\). This still controls only repeated contacts, not isolated owners.
