# When ordinary-safe semigroups would force high-order Wieferich primes

*AI-assisted proof note. This is an unconditional implication from the size of a carrier, not a lower bound of this size for Wieferich primes without a hypothesis.*

Let \(S\) be a set of odd primes and let \(N_S(X)\) count \(S\)-supported integers at most \(X\). Suppose its squarefree supported exponents \(n\) have no ordinary square in one fixed sign \(2^n\pm1\). Write \(Q\) for the omitted odd primes, and retain the sign's predecessor class \(p\equiv3\bmod8\) for plus or \(p\equiv7\bmod8\) for minus. Let \(\mathcal W_S\) consist of actual base-2 Wieferich primes in that class whose odd predecessor is squarefree and \(Q\)-free and whose order is at least \(c\sqrt{p/\log\log p}\), for a sufficiently small absolute \(c>0\).

If \(\mathcal W_S\) has at most \(K\pi(Y)/\log\log Y\) primes in every sufficiently large dyadic band \((Y,2Y]\), then
\[
                   N_S(X)\ll (1+K)\frac X{\log\log X}.
 \tag{1}
\]
In particular a carrier exceeding this order by an unbounded factor forces actual high-order Wieferich counts exceeding this dyadic scale by an unbounded factor along some bands. This uses no zero hypothesis.

In fact the predecessor sieve in the [full-square ceiling](dyadic-all-squarefree-semigroup-ceiling.md) supplies, on its good bands, \(\gg e^{-J(v)}Y/\log Y\) eligible primes, where \(v=\log\log Y\) and \(J(v)=\sum_{q\in Q,\ q\le e^{e^v}}1/q\). An eligible \(p\in S\) yields the physical squarefree exponent \(n=p(p-1)/2\). Euler's criterion gives \(2^{(p-1)/2}\equiv\mp1\bmod p\), and raising to \(p\) gives the same sign modulo \(p^2\). Ordinary safety therefore makes \(p\) itself Wieferich. Its odd order rank is supported on \(S\). Primes of order at most \(H\) in a band have number \(O(H^2/\log Y)\), by the logarithm of \(\prod_{j\le H}(2^j-1)\). On the invoked good bands with \(v\in[U/2,U]\) and \(J(U)\le\log U\), taking \(H=c\sqrt{Y/\log\log Y}\) loses at most half their eligible prime count.

Summing these eligible reciprocal weights across the good bands and subtracting possible omissions into \(Q\) gives true Wieferich mass at least
\[
 c_1 Ue^{-J(U)}-[J(U)-J(U/2-C_0)] .
\]
The assumed band bound gives \(O(K)\) for that mass, by summing \(1/(\log Y\log\log Y)\) over the dyadic bands in the time interval. Thus \(J(U)-J(U/2-C_0)\ge c_1Ue^{-J(U)}-O(K)\) when \(J(U)\le\log U\). On \(U_j=2(U_{j-1}+C_0)\), induction gives \(e^{J(U_j)}\gg U_j/(1+K)\). Indeed below a sufficiently small constant times that target the \(O(K)\) term is at most half the first term. A jump in \(J\) of at most one forces an increment in \(e^J\) of order \(U_j\), a contradiction; a larger jump gives a factor \(e\) and preserves the inductive lower bound since \(U_j/U_{j-1}<e\). The case \(J(U_j)>\log U_j\) is immediate. Monotone interpolation and the integer upper sieve in the cited ceiling prove (1).

## The exact order-based obstruction at positive carrier density

Suppose \(N_S\) has positive upper natural density, and \(S\) is ordinary-safe in **all** dyadic colors with both signs. Then \(\sum_{q\in Q}1/q<\infty\), as follows by avoiding each finite part of \(Q\). On squarefree \(S\)-supported odd parts, the lower relative prime harmonic density of actual base-2 Wieferich primes forced by this assumption is at least
\[
 D_S=
 \prod_{q\in Q}\left(1-\frac{q}{q^2-1}\right)
 \prod_{q\in S}\left(1-\frac1{q^2-1}\right)>0.
 \tag{2}
\]
If safety includes arbitrary supported multiplicities, drop the second product. The primes counted here have their odd order supported on \(S\) (squarefree in the first case). One may impose the additional condition that the odd order is at least \(\sqrt p/w(p)\) for any prescribed positive \(w(p)\to\infty\). A fixed \(2\)-adic order color can also be imposed, multiplying (2) by its [order mass](dyadic-greedy-marker-exact-asymptotic.md).

To see this, for an odd prime \(q\) and \(j\ge1\) the exact frequency of \(q^j\mid\operatorname{ord}_p(2)\) is \(q^{2-j}/(q^2-1)\). Conditional on \(v_q(p-1)=a\ge j\), failure is exactly the event that \(2\) is a \(q^{a-j+1}\)-th power modulo \(p\), of relative density \(q^{-(a-j+1)}\). This is computed by splitting in the cyclotomic radical field, subtracting the next cyclotomic rung to give the exact \(a\); the radical degree is full by Eisenstein at 2. Summing with the density \(q^{-a}\) of the exact rung gives the formula.

The local frequencies are independent for finitely many distinct odd \(q\), and of any finite \(2\)-adic gate. For the full-radical Galois groups at an odd \(q\), the abelianization is exactly cyclotomic: a unit acting as \(-1\) modulo \(q\) acts with invertible difference from the identity on the odd radical group. A nontrivial solvable quotient has nontrivial abelianization, so any nontrivial Galois subextension has an abelian subfield ramified at \(q\), since \(q\) is totally ramified in the cyclotomic tower. The compositum of the other fields is unramified there. This proves disjointness by induction. Truncating the \(q\)-adic rungs costs at most the frequency of the associated high cyclotomic split, hence the independence applies to the exact order conditions.

Pass from finite products to (2) in natural prime density. For omitted large \(q\), the event \(q\mid\operatorname{ord}_p(2)\) implies \(q\mid p-1\); the portion \(q\le Y^{1-\delta}\) is bounded by Brun–Titchmarsh using convergence of \(\sum_{q\in Q}1/q\). The rest costs \(O(\delta\pi(Y))\) by the large predecessor-factor estimate in the full-square ceiling. Let the cutoff tend to infinity first and then \(\delta\to0\). The tail of \(q^2\mid\operatorname{ord}_p(2)\) is bounded by the tail of \(q^2\mid p-1\), with a convergent Brun–Titchmarsh sum and a trivial large-square bound. Thus the eligible primes (before deleting \(Q\) itself) have the exact natural density (2). Deleting \(p\in Q\) costs zero *harmonic* prime density, not necessarily zero natural prime density. To restrict the odd order to high values, first discard the vanishing-density set with \(2\)-adic part of the order exceeding \(\sqrt{w(p)}\) using the cyclotomic progression, and use the logarithmic product bound above to discard full order less than \(\sqrt p/\sqrt{w(p)}\).

Finally let \(r\) be the odd part of the order of an eligible \(p\in S\). The odd exponent \(pr\) is supported and is squarefree when \(r\) is. For order \(r\) use \(2^{pr}-1\); for order \(2^e r\), \(e\ge1\), use \(2^{2^{e-1}pr}+1\). In either case \(p^2\) actually divides that value by raising the corresponding congruence to \(p\). Ordinary safety forces the prime to be Wieferich, proving (2). The known lower density of [non-Wieferich primes](non-wieferich-density-asymmetric.md) consequently limits how large the product (2) can be for any proposed positive-density ordinary-safe carrier. Neither implication excludes isolated Wieferich primes on the thin carriers presently available.
