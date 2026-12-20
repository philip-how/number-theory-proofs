# A pointwise bound for growing packets of factorial divisors

*AI-assisted proof note. This is a multiplicity bound for actual prime divisors in a Wilson endpoint corridor. It counts square owners as a subset and does not exclude an isolated square.*

Let \(L=\log X/\log\log X\). Fix \(A\ge0\) and a finite set \(E\subset\mathbb Z\setminus\{0\}\). On any single row \(n\ge0\) let \(c\) be an integer with \(0<|c|\le X^A\). Count distinct odd primes \(p\in[X,2X]\), \(p>n\), at offsets \(s=p-1-n\le K\) such that \(p\mid n!+ce\) for some \(e\in E\). Put \(U=\log(K!)/\log X\), with \(K\) a nonnegative integer. The count is \(O_{A,E}((1+U)^2)\), uniformly in the row and the choice of \(c\). There are no exceptional rows or parity restrictions. More precisely, for any fixed \(\varepsilon>0\) and \(0\le a\le1\), along any growing \(U\le(\log X)^{a+o(1)}\) it is at most \((1/2+a/4+\varepsilon)U^2+O_{A,E,\varepsilon}(U+1)\). The corresponding bound with \(a=1\) is valid even if there is no upper bound on \(U\). For fixed shifts set \(c=1\), \(E\) equal to the shift menu.

For instance, with \(K=\lfloor(\log X)^{1+a}/\log\log X\rfloor\) and fixed \(0<a<1\), the pointwise bound is \(O((\log X)^{2a})\). This improves on the \(O(K/\log K)\) uniform short-interval prime count at that scale. It improves the pointwise conclusion of the [fixed-packet argument](factorial-variable-endpoint-packets.md); the simple total rarity of owner rows in a polylogarithmic window is a different, easier statement.

## The smaller interpolation denominator

Take \(J\ge2\) of the prime contacts, with distinct offsets \(s=s_0<s_1<\cdots<s_{J-1}=S\) of the same parity, and let \(p_i=T+s_i\), \(T=n+1\). Write \(e_i\in E\) for their multipliers, \(\epsilon_0=(-1)^n\), \(M=|c|\operatorname{lcm}_{e\in E}|e|\), and
\[
 \Delta_i=\prod_{j\ne i}(s_j-s_i),\qquad D=\operatorname{lcm}_i|\Delta_i| .
\]
Wilson gives \(ce_i s_i!\equiv\epsilon_0\pmod {p_i}\). With
\[
 R(T)=\epsilon_0\sum_i {M\over ce_i}\frac{S!}{s_i!}
        \frac{D}{\Delta_i}\prod_{j\ne i}(T+s_j)
\]
we have \(\prod_i p_i\mid DM S!-R(T)\). All coefficients are integers; evaluating at \(T=-s_i\) modulo \(p_i\) gives \(DM S!\) even if \(p_i\) divides one of the prefactors. Thus it suffices to make the quotient by \(\prod_i p_i\) smaller than one in absolute value.

Set \(v_i=(s_i-s)/2\) and \(W=(S-s)/2\). Each \(|\Delta_i|/2^{J-1}\) divides \(v_i!(W-v_i)!\), hence divides \(W!\). More sharply,
\[
 \log(D/2^{J-1})\le W(\log J+O(1)).
\]
Indeed the exponent of a prime \(\ell\) in \(|\Delta_i|/2^{J-1}\) is the sum over \(\ell^b\le W\) of the numbers of other nodes congruent to \(v_i\bmod\ell^b\). Each such number is bounded by \(\min(J-1,\lfloor W/\ell^b\rfloor)\); use the same bound after maximizing over \(i\). Splitting the sum at \(W/J\) gives the assertion from \(\sum_{m\le y}\Lambda(m)=O(y)\) and \(\sum_{m\le y}\Lambda(m)/m=\log y+O(1)\) for \(y\ge1\). The latter follows by factoring \(\lfloor y\rfloor!\), replacing each \(\lfloor y/m\rfloor\) by \(y/m\), and using the first estimate. If \(W/J<1\), use only the upper part, where \(\log W\le\log J\).

For \(i>0\), later-node factors in \(|\Delta_0/\Delta_i|\) have product at most \(\binom{W}{v_i}\), by inserting every possible later node; earlier nonzero factors greater than one have product at most \(2^{v_i}\), by inserting every integer \(v_j\in(v_i/2,v_i)\). The ratio of term \(i\) of \(R(T)\) to term zero has absolute value at most \(C_E 2^{v_i}\binom{W}{v_i}(s+1)^{-2v_i}\), since \(p_0/p_i\le1\). The sum over \(i>0\) is \(O_E(W/s^2)\) when \(W=o(s^2)\). The same ratio estimate with the binomial factor \(\binom{J+v_i}{v_i}\) is also valid: insert at most \(J\) later nodes with positive distances \(1,\ldots,J\) from \(v_i\). This gives total ratio at most \(C_E((1-2/(s+1)^2)^{-J-1}-1)\). In particular it can be made smaller than \(1/2\) by taking \(s\ge C'_E\sqrt{J+1}\).

Under either dominance estimate (sum less than \(1/2\)), the absolute quotient is at most
\[
 C_E\left(\frac{|c|\,D\, S!}{X^J}
          +\frac{D}{|\Delta_0|}\frac{S!}{s! X}\right).
\]
If this tends to zero, the interpolation equality \(DM S!=R(T)\) is exact, and dominance then gives
\[
 s!\ \ge\ \frac{\prod_{j>0}p_j}{2|ce_0|\,|\Delta_0|}.
\tag{1}
\]

## Applying the certificate in height bands

Partition the heights \(\log(s!)/\log X\) into bins of a fixed width \(w\), of upper height \(B\), and take \(J=\lfloor B\rfloor+C_A\), where \(C_A\) is a sufficiently large fixed integer. In any bin of upper endpoint \(B\ge2\), \(s!>X^{B-w}\) for the initial offset of a packet. For the \(w<1\) used here, this implies \(s\gg L\) and \(\log(s+1)\ge(1-o(1))\log\log X\) uniformly. Since \(S!/s!\le X^w\), it gives \(W\le(w/2+o(1))L\). Each such bin trivially has at most \((w/2+o(1))L+1\) available positions of the required parity, so no tests are needed once \(B>2L\). Otherwise \(J\le2L+O_A(1)\); then \(W=o(s^2)\) and
\[
 \log D\le(aw/2+o(1))\log X
\]
if \(U\le(\log X)^{a+o(1)}\), with \(a=1\) unconditionally for the tested bins. The two quotient terms tend to zero if \(w<(1+a/2)^{-1}\) and \(C_A>A+4\): the first has exponent at most \(A+B-J+aw/2+o(1)\), the second at most \(w(1+a/2)-1+o(1)\), on the scale of \(\log X\). Meanwhile \((J-1)\log(2W)\le(2+o(1))\log X\), so (1) forces \(\log(s!)/\log X\ge J-1-A-2-o(1)>B\) for \(C_A>A+5\).

For the finitely many bins with \(B<2\), \(J\) is bounded and \(S=O(L)\). Here \(D\le\prod_i|\Delta_i|\) is a fixed power of \(O(L)\). Discard a bounded set of small offsets so that the second dominance estimate applies. The same quotient tends to zero since the factorial ratio is at most \(X^w\), and (1) contradicts the height bound. Every discarded offset specifies at most one prime on a given row, including the possible zero Wilson markers at \(s=0,1\).

Thus each bin has at most \(B+O_{A,E}(1)\) contacts (including the bins covered trivially). Sum over the bins to get \(U^2/(2w)+O_{A,E,w}(U+1)\). Taking fixed \(w\) sufficiently near \((1+a/2)^{-1}\) from below proves the stated coefficients.

## Larger row-dependent shifts

Let \(A_X\ge0\) vary with \(X\) and suppose \(A_X+U\le C L\) for a fixed \(C\). For \(0<|c|\le X^{A_X}\) the same argument gives \(O_{C,E}((1+U)(1+A_X+U))\) contacts on each row. Use half-unit bins and \(J=\lfloor A_X+B\rfloor+C_0\). The first bin has \(S!\le X^{1/2}\); all subsequent bins have \(s!>X^{1/2}\). In either case \(W\le(1/4+o(1))L\) and \(S!/s!\le X^{1/2}\). The refined denominator implies \(D\le X^{1/4+o(1)}\). Discard offsets \(s\le C'_{C,E}\sqrt{A_X+U+1}\), and apply the second dominance estimate. The quotient tends to zero and (1) contradicts the upper height once \(C_0>C+5\), since \((J-1)\log(2W)\le(C+o(1))\log X\). Each bin contributes \(O_C(1+A_X+B)\) contacts, and the discarded offsets cost only \(O_{C,E}(\sqrt{1+A_X+U})\). No conclusion about a fixed shift's singleton witnesses follows.
