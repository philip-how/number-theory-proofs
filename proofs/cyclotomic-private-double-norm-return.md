# Exact reverse prime-power norm return of a private noncontact source

31 December 2026. Follow-up to the elementary prime-seed reciprocal-privacy theorem. This is an exact arithmetic classification of the previously surviving type-3 primes, including their actual reciprocal cyclotomic return and local lifting. It is not an exclusion of these primes and not a fixed-shift squarefree theorem.

Fix coprime integers \(a\ge2,\ |c|>1\), with \(c\) signed. Let \(n,\ell\) be distinct odd primes and let \(q\) be an actual odd prime with \(q\nmid acn\ell\) dividing \(\Phi_{2\ell}(a^n,c)\), having \(v_\ell(q-1)=1\), and satisfying both noncontact conditions: \(-c\notin\langle a\bmod q\rangle\), \(-a\notin\langle c\bmod q\rangle\). Here \(\Phi_m(X,Y)\) is the homogeneous cyclotomic polynomial. These are the actual private type-3 sources in the prime-seed theorem.

Write \(g=-a\bmod q\), \(z=-a^n/c\bmod q=g^n/c\); then \(\operatorname{ord}(z)=\ell\), \(\ell\nmid D=\operatorname{ord}(g)\), and \(c=g^n z^{-1}\). As established by the prime-seed reciprocal-privacy result, \(n\mid D\). Write
\[
 D=n^t E,\qquad t\ge1,\quad \gcd(n,E)=1,\quad \ell\nmid E.
\]
The exact group and individual orders are
\[
 \operatorname{ord}(a)\in\{D/2,D,2D\},\qquad
 \operatorname{ord}(c)=\ell n^{t-1}E,\qquad
 |\langle g,c\rangle|=\ell n^t E.
\]
The first statement accommodates the sign change \(g=-a\) in the even component; the odd primary components coincide.

**Theorem 1 (return).** For every positive integer \(u\) and every \(s\ge1\),
\[
 q\mid \Phi_{2n^s}(c^u,a)
 \quad\Longleftrightarrow\quad
 s=t,\quad u\equiv0\bmod\ell,\quad nu\equiv1\bmod E. \tag{1}
\]
Thus the private noncontact is always an actual source for the reciprocal family at a unique auxiliary prime-power level \(n^t\), with one exact recurring phase modulo \(\ell E\). In particular a reverse prime-level return exists iff \(v_n(D)=1\). Whenever \(v_n(q-1)=1\), a prime-level return necessarily exists. High order saturation \(t>1\) is a genuine obstruction to any reverse prime-level return, not a mere sparsity effect.

**Proof.** Since \(q\nmid acn\ell\), homogeneous cyclotomic divisibility means that the corresponding ratio has exact indicated order modulo \(q\); the cyclotomic index is prime to its residual characteristic. In the current signed convention the reverse ratio is
\[
 w=-c^u/a=c^u/g=g^{nu-1}z^{-u}.
\]
The two factors lie in coprime-order cyclic subgroups of orders \(D,\ell\). The \(n\)-primary component of \(g^{nu-1}\) has exact order \(n^t\), since \(nu-1\) is prime to \(n\), independent of \(u\). The remaining \(E\)-component is trivial precisely when \(E\mid nu-1\), and the separate \(\ell\)-component is trivial precisely when \(\ell\mid u\). These observations give (1), including necessity of the unique level; they do not presume that a coset order is the same as the order of an actual ratio. The two congruences are jointly soluble by CRT because \(n\) is invertible modulo \(E\) and \(\ell\nmid E\). ∎

**Theorem 2 (exact reverse local depth).** Let \(u_0\) be any positive solution in (1), \(M=\ell E\), and \(\Delta=v_q(c^{q-1}-1)\), allowing \(\Delta=\infty\) only for the degenerate rational roots of unity (excluded by \(|c|>1\)). Define
\[
 B=v_q\!\left(\Phi_{2n^t}(c^{u_0},a)\right).
\]
Then along the return progression \(u=u_0+Mj\), \(j\ge0\), the actual valuations are:

- If \(B<\Delta\), every valuation equals \(B\).
- If \(B\ge\Delta\), there is a unique \(q\)-adic residue \(\xi\in\mathbb Z_q\) such that the actual valuation at integer \(j\) is
  \[
                       \Delta+v_q(j-\xi). \tag{2}
  \]
  In particular every finite depth \(\Delta,\Delta+1,\ldots\) recurs infinitely often.

The forward actual valuation satisfies the analogous statement along its exact active phase modulo \(\operatorname{ord}_q(a)\), with \(\Delta_a=v_q(a^{q-1}-1)\). This is actual norm depth, not merely a formal residue calculation.

**Proof.** When a unit ratio \(w\) has exact odd order \(m\) modulo \(q\) and \(q\nmid m\), all other cyclotomic factors of \(w^m-1\) are units at \(q\); moreover \(v_q(w^m-1)=v_q(w^{q-1}-1)\), by LTE (both exponents have the same order multiple prime to \(q\)). Thus for all return indices
\[
 \begin{split}
 v_q(\Phi_{2n^t}(c^{u_0+Mj},a))
 &=v_q((c^{u_0+Mj}/g)^{q-1}-1)\\
 &=v_q(TU^j-1),
 \end{split}
\]
where \(T=(c^{u_0}/g)^{q-1}\in1+q\mathbb Z_q\), \(U=c^{M(q-1)}\in1+q\mathbb Z_q\). Here \(\log\) is the convergent local logarithm. Since \(M\mid q-1\), \(\log U\) has valuation \(\Delta\), and \(\log T\) has valuation \(B\). For odd \(q\), \(\log\) is an isometry in valuation on \(1+q\mathbb Z_q\), so the displayed valuation equals \(v_q(\log T+j\log U)\). If \(B<\Delta\), it is \(B\) for every integer \(j\). Otherwise \(\xi=-\log T/\log U\in\mathbb Z_q\) gives (2). A p-adic ball of exact finite depth contains an infinite integer progression; all such integers can be taken arbitrarily large positive. Equality \(TU^j=1\) at an integer return is impossible because it would give \(|c|^{u_0+Mj}=a\), contrary to coprimality and \(|c|>1\). The forward case is identical, noting that the exact ratio of order \(\ell\) persists when its exponent is advanced by \(\operatorname{ord}_q(a)\mid q-1\). ∎

## First-digit comparison, with actual ordinary status

Set \(\beta_a=(a^{q-1}-1)/q\bmod q\) and \(\beta_c=(c^{q-1}-1)/q\bmod q\). At the forward prime seed, valuation at least two is equivalent to
\[
                            n\beta_a-\beta_c=0\bmod q.
\]
At the reverse return of (1), valuation at least two is equivalent to
\[
                            u\beta_c-\beta_a=0\bmod q.
\]
This follows by expanding the corresponding \((q-1)\)-st power modulo \(q^2\), independently of \(t\).

If precisely one base is ordinary at \(q\), the forward prime seed and every reverse return with \(q\nmid u\) have depth exactly one; more precisely:
- if \(\beta_a=0,\beta_c\ne0\), forward depth is exactly one, and reverse depth is at least two iff \(q\mid u\);
- if \(\beta_a\ne0,\beta_c=0\), reverse depth is exactly one for every return, and forward depth is exactly one since \(n\ne q\).
If both bases are ordinary, the reverse valuation is at least two on exactly one residue class of return indices modulo \(q\); if the forward seed has depth at least two, that class is \(nu\equiv1\bmod q\). If both bases are Wieferich, every forward and reverse norm contact has valuation at least two. These statements impose no ordinary status assumption on a private type-3 source.

## General cyclic canonical return

More generally, for any odd prime \(q\nmid ac\), set \(g=-a\bmod q\), \(D=\operatorname{ord}(g)\), \(C=\operatorname{ord}(c)\). For each rational prime \(r\) write \(d_r=v_r(D),c_r=v_r(C)\). Define the two disjoint prime-primary products
\[
 U=\prod_{r:d_r>c_r}r^{d_r},\qquad
 V=\prod_{r:c_r>d_r}r^{c_r}.
\]
The quotient order of \(g\) modulo \(\langle c\rangle\) is \(\prod_{r:d_r>c_r}r^{d_r-c_r}\). The smallest possible **actual order** of \(c^u/g\), as \(u\in\mathbb Z\), is \(U\), attained on exactly one class modulo \(\prod_{r:d_r\le c_r}r^{c_r}\). The proof is primary by primary: if \(d_r>c_r\), multiplication by a unit of lower order cannot change the full \(r^{d_r}\) order of the \(g\) component. If \(d_r\le c_r\), the \(g\) component lies in the cyclic component generated by \(c\), and its cancellation determines one residue \(u\bmod r^{c_r}\); this cancellation is necessary to attain the minimum. CRT combines the conditions. In fact, the full attainable order set is \(U\) times all divisors of \(\prod_{r:d_r\le c_r}r^{c_r}\), as varying a cyclic component exponent attains every divisor of its order. The analogous forward statement for \(g^v/c\) exchanges \(D,C\), with minimum \(V\). For odd \(v\), \(g^v/c=-a^v/c\), as in the original signed norm. For reverse \(u\) no parity restriction is needed. This general statement is for cyclic group ratios; it does not assert that every attainable ratio order yields an odd prime-power cyclotomic index, especially when the order is even or composite.

In particular both noncontacts force two nontrivial coprime mandatory primary order products; the private prime-seed source is the special case \(U=n^t,V=\ell\). Actual reverse norm return is stronger than merely knowing its quotient order, but it does not make \(q\) a contact of \(c^u+a\) or \(a^v+c\). A square divisor of either higher auxiliary norm is not a square divisor of either fixed-shift family. No fixed-shift closure follows.
