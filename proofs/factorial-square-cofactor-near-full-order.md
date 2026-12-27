# Almost-full multiplicative order for actual polynomial-height factorial square cofactors

This strengthens the pointwise order bound in the preceding multi-base capacity note. Fix \(c\ge1\) integral, \(s=\pm1\), \(F=n!/c\), \(S=F+s>0\), and \(C>1\). Consider actual exterior prime-square divisors \(n<p\le n^C\), \(p^2\mid S\), with cofactor \(Q=S/p^2\). All statements concern sufficiently large \(n\) so \(F\) is integral. We prove two quantitative exceptional-row bounds. In particular, for every fixed \(\epsilon>0\), on a density-one set of \(n\),
\[
 \operatorname{ord}_F(Q)\ge F^{1-\epsilon}
\]
simultaneously for every actual owner \(p\) in this height range, and the stronger order bound
\[
 \operatorname{ord}_F(Q)\ge F\exp(-O_{c,C,m}(n))
\]
holds outside \(O_{c,C,m}(X^{2/3+1/m}\log X)\) rows of \([X,2X]\) for any fixed integer \(m>3\).

The order conclusion is a necessary consequence of actual ownership. It is not an existence or exclusion theorem for arbitrary singleton owners.

## 1. Local order relation and factorial contact count

Since \(Q\equiv s p^{-2}\bmod F\), \(Q\) is coprime to \(F\). For odd prime \(\ell\le n\) set \(e_\ell=v_\ell(F)\) and \(t_\ell(p)=v_\ell(p^{2(\ell-1)}-1)\). We have \(e_\ell\ge1\) for all \(\ell\le n\) once \(n\) is large enough (including the finitely many primes dividing \(c\)). Since \(p>n\), \(t_\ell(p)\ge1\). Raising \(Q\) modulo \(\ell^{e_\ell}\) to the even exponent \(\ell-1\) preserves its \(\ell\)-primary order and gives a residue congruent to \(p^{-2(\ell-1)}\). The ordinary lifting-the-exponent formula for the odd prime \(\ell\) therefore gives
\[
 v_\ell(\operatorname{ord}_{\ell^{e_\ell}}(Q))
    =\max(0,e_\ell-t_\ell(p)).
\]
By the Chinese remainder decomposition, all these local \(\ell\)-primary powers, for different \(\ell\), divide \(\operatorname{ord}_F(Q)\). Hence for any set \(\mathcal L\) of odd prime bases \(\ell\le n\),
\[
 \log\operatorname{ord}_F(Q)
 \ge\sum_{\ell\in\mathcal L}(e_\ell-t_\ell(p))\log\ell.    \tag{1}
\]
We will use (1) only on bases where \(t_\ell(p)\) is below an assigned threshold, dropping the others.

For completeness, each fixed prime \(p>X\) has \(O(X^{2/3})\) ordinary contacts \(n\in[X,2X]\), \(n<p\), with \(n!\equiv-sc\bmod p\) (take \(X\) large so \(p\nmid c\)). List the contacts in increasing order. At most \(O(X/H)\) consecutive gaps exceed \(H\). For each positive gap \(d\le H\), the earlier contact \(u\) is a root modulo \(p\) of the monic polynomial \(\prod_{j=1}^d(u+j)-1\), with degree \(d\). There are at most \(d\) such earlier contacts, since all rows are distinct residues below \(p\). Thus there are \(O(X/H+H^2+1)\) contacts, and \(H=\lceil X^{1/3}\rceil\) proves the claim. The same bound holds for square contacts.

## 2. Counting high-depth bases by products inside Teichmuller subgroups

Fix \(X\) large and put \(P=(2X)^C\). For any odd prime \(\ell\le2X\) and integer \(k\ge1\), define the finite set
\[
 \mathcal B_{\ell,k}
 =\{p\text{ prime}:\ X<p\le P,\ p>\ell,\
             p^{2(\ell-1)}\equiv1\bmod\ell^k\}.
\]
The condition \(p>\ell\) is important and is automatic whenever \(p\) is an actual owner on a row \(n\ge\ell\). All primes in this set are in the subgroup
\[
 G_{\ell,k}=\{x\in(\mathbb Z/\ell^k\mathbb Z)^\times:
                               x^{2(\ell-1)}=1\}.
\]
This has exactly \(\ell-1\) elements: the unit group for an odd prime power is cyclic of order \(\ell^{k-1}(\ell-1)\), and its gcd with \(2(\ell-1)\) is \(\ell-1\). In particular any product of primes in \(\mathcal B_{\ell,k}\) stays in this subgroup.

If \(M=|\mathcal B_{\ell,k}|\) and \(j\ge1\) satisfies \(P^j\le\ell^k\), the products of \(j\) distinct primes from this set give distinct integers \(\le\ell^k\). None equals \(\ell^k\), since every factor exceeds \(\ell\). Thus they give distinct residues in \(G_{\ell,k}\), and
\[
 \binom Mj\le\ell-1,\qquad M\le j\ell^{1/j}.              \tag{2}
\]
For the latter inequality use \(\binom Mj\ge(M/j)^j\) when \(M\ge j\), and otherwise it is automatic.

A useful variant allows repeated factors. Products of at most \(R\) primes from the set, repetitions allowed, with \(P^R\le\ell^k\), correspond to \(\binom{M+R}{M}\) distinct exponent vectors, hence distinct integers by unique factorization, again strictly below \(\ell^k\) and lying in distinct residues of \(G_{\ell,k}\). Therefore
\[
 \binom{M+R}{M}\le\ell-1.                                \tag{3}
\]

## 3. Order at least \(F\exp(-O(n))\) off a power-saving exceptional set

Choose any fixed integer \(m\ge4\). For each odd prime \(\ell\le2X\), choose
\[
 k_\ell=\left\lceil\frac{m\log P}{\log\ell}\right\rceil.
\]
By construction \(P^m\le\ell^{k_\ell}\), so (2) implies
\[
 |\mathcal B_{\ell,k_\ell}|\le m\ell^{1/m}\ll_m X^{1/m}.
\]
For a prime \(X<p\le P\) define its bad-base mass on this bank by
\[
 W(p)=\sum_{\substack{3\le\ell\le2X,\ \ell\ {\rm prime}\\
                    p\in\mathcal B_{\ell,k_\ell}}}
                  \frac{\log\ell}{\ell-1}.
\]
Interchanging the two finite sums and using Mertens' estimate \(\sum_{\ell\le z}\log\ell/(\ell-1)=\log z+O(1)\) gives
\[
 \sum_{X<p\le P,\ p\ {\rm prime}}W(p)
 \ll_m X^{1/m}\log X.
\]
Consequently at most \(O_m(X^{1/m}\log X)\) primes have \(W(p)>1\). Discard all rows \(n\in[X,2X]\) at which an actual square owner belongs to this exceptional prime set. By the contact count in Section 1, the number of discarded rows is
\[
 O_m(X^{2/3+1/m}\log X).                                  \tag{4}
\]
There is no assumption on how the same exceptional prime behaves on different rows.

Fix a remaining row and any actual \(n<p\le n^C\le P\), so \(W(p)\le1\). Every odd prime \(\ell\le n\) is included in the bank and satisfies \(p>\ell\). If it is a bad base, i.e. \(p\in\mathcal B_{\ell,k_\ell}\), its total omitted valuation mass is bounded by
\[
 \sum_{\ell\ {\rm bad},\ \ell\le n} e_\ell\log\ell
 \le n\sum_{\ell\ {\rm bad},\ \ell\le n}\frac{\log\ell}{\ell-1}
 \le n,
\]
using \(e_\ell\le n/(\ell-1)\). If it is good, then \(t_\ell(p)<k_\ell\). The entire good-bank loss in (1) is bounded by
\[
 \begin{aligned}
 \sum_{\ell\ {\rm good},\ \ell\le n}t_\ell(p)\log\ell
 &\le \sum_{\ell\le2X,\ \ell\ {\rm prime}} k_\ell\log\ell\\
 &\le m\log P\,\pi(2X)+\vartheta(2X)
 =O_{C,m}(X).
 \end{aligned}
\]
The last estimate uses just Chebyshev's prime counting bounds (or the prime number theorem). Finally omitting the base \(2\) costs \(e_2\log2\le n\log2\). As \(\log F=\sum_{\ell\le n}e_\ell\log\ell\), (1) over good odd bases proves
\[
 \boxed{\quad \log\operatorname{ord}_F(Q)\ge \log F-O_{c,C,m}(n).\quad} \tag{5}
\]
This holds simultaneously over all actual polynomial-height owners on every row outside (4). Since \(m>3\), (4) is \(o(X)\), and summing dyadic intervals gives the same density-one conclusion over all positive integer rows. For any \(\delta>0\), choosing \(m\ge4\) with \(1/m<\delta\) yields exceptional count \(O_{m}(X^{2/3+\delta})\), absorbing the logarithm. The constants in (5) may depend on \(m\).

## 4. Fixed fractional loss with the smaller \(O(X^{2/3})\) exception

For a fixed desired fractional loss, the number of exceptional primes per dyadic interval can instead be bounded independently of \(X\).

Fix \(0<\eta<1\) and \(0<\alpha,\beta<1\). Restrict the odd prime bank to \(\ell\le Y=X^\eta\) and choose
\[
 k_\ell=\lceil\alpha X/\ell\rceil.
\]
Let \(R_\ell=\lfloor k_\ell\log\ell/\log P\rfloor\). The function \(\log t/t\) decreases for \(t\ge3\), so, uniformly over this bank,
\[
 R_\ell\ge
 \frac{\alpha X\log Y}{Y\log P}-1
 \gg_{\alpha,\eta,C}X^{1-\eta}.
\]
Choose a fixed integer \(J\) with \(J(1-\eta)>\eta\). If \(|\mathcal B_{\ell,k_\ell}|\ge J\), (3), using \(R_\ell\) repetitions, yields at least
\(\binom{J+R_\ell}{J}\ge R_\ell^J/J!\gg_{\alpha,\eta,C,J} X^{J(1-\eta)}\) distinct elements of \(G_{\ell,k_\ell}\). For all sufficiently large \(X\), this exceeds \(X^\eta\ge\ell-1=|G_{\ell,k_\ell}|\), a contradiction. Thus every \(\ell\) in this bank has at most \(J-1\) bad primes \(p\).

Define \(W(p)\) as in Section 3 with this new bank and thresholds. By interchanging sums, \(\sum_p W(p)\le (J-1)(\log Y+O(1))\). Hence at most \(O_{\eta,\beta,J}(1)\) primes have \(W(p)>\beta\log X\). Discard the rows where any such prime is an actual owner. Section 1 bounds their number by
\[
 O_{\alpha,\eta,\beta,C,J}(X^{2/3}).                       \tag{6}
\]

For a remaining row \(n\in[X,2X]\) and any actual owner \(p\), its omitted bad-base valuation mass is at most \(\beta n\log X\). The good-bank loss is bounded by
\[
 \sum_{\ell\le Y} k_\ell\log\ell
 \le \alpha X\sum_{\ell\le Y}\frac{\log\ell}{\ell}+\vartheta(Y)
 =\alpha\eta X\log X+O_{\alpha,\eta}(X).
\]
The total valuation mass of the odd bank itself is
\[
 \sum_{3\le\ell\le Y}e_\ell\log\ell
 =\eta n\log X+O_{c,\eta}(n).
\]
For this last estimate use \(e_\ell=n/(\ell-1)+O_c(1+\log n/\log\ell)\), so the accumulated Legendre error is \(O_c(\pi(Y)\log n+\vartheta(Y))=o(n)\), and removing \(2\) costs \(O(n)\). Therefore (1) proves
\[
 \log\operatorname{ord}_F(Q)
 \ge \bigl(\eta(1-\alpha)-\beta\bigr)n\log X-O_{c,\alpha,\eta,\beta}(n).
\]
Given fixed \(0<\epsilon<1\), take \(\eta\) sufficiently close to \(1\) and then \(\alpha,\beta>0\) sufficiently small that \(\eta(1-\alpha)-\beta>1-\epsilon\). Since \(\log F=n\log X+O_c(n)\) on \([X,2X]\), the strict margin gives
\[
 \boxed{\quad \operatorname{ord}_F(Q)\ge F^{1-\epsilon}.\quad}
\]
The exceptional-row bound in (6) is now \(O_{c,C,\epsilon}(X^{2/3})\). Again this is simultaneous over all actual owners on every remaining row.

## 5. Exact maximal-order scale

For perspective, the Carmichael exponent of the factorial modulus is itself eventually
\[
 \lambda(F)=\frac{F}{2\operatorname{rad}(F)}.
\]
Here is a check, so the comparison scale is explicit. For sufficiently large \(n\), all primes \(\ell\le n\) divide \(F\), and \(e_2=v_2(F)\ge3\). At the local factor \(2^{e_2}\) the exponent is \(2^{e_2-2}\), while the local exponent at any odd \(\ell^{e_\ell}\) is \(\ell^{e_\ell-1}(\ell-1)\). Thus the lcm contains \(2^{e_2-2}\prod_{3\le\ell\le n}\ell^{e_\ell-1}\). Conversely the additional prime powers contributed by \(\ell-1\) already divide that product for all sufficiently large \(n\). For \(2\) this follows from \(e_2-2\gg n\) compared to \(v_2(\ell-1)\le\log_2 n\). For odd prime \(q\le\sqrt n\), \(e_q-1\ge\lfloor n/q\rfloor-v_q(c)-1\ge\sqrt n-O_c(1)>\log_2 n\). For odd \(\sqrt n<q\le n/2\), large \(n\) ensures \(q\nmid c\) and \(e_q-1\ge1\), whereas \(v_q(\ell-1)\le1\). Finally an odd \(q>n/2\) cannot divide \(\ell-1\) for any prime \(\ell\le n\): the only possible multiple below \(n\) would be \(q\) itself, making \(\ell=q+1>2\) even. This proves equality.

The prime number theorem now gives \(\log\lambda(F)=\log F-\vartheta(n)-\log2=\log F-(1+o(1))n\). Thus the scale of the error \(O(n)\) in (5) is natural even for the largest possible order of a unit modulo \(F\).

## Scope

The new ingredient is a high-depth Teichmuller subgroup count by distinct products of polynomially bounded primes, followed by the elementary \(O(X^{2/3})\) contact bound to transfer from a small exceptional prime set to a small exceptional factorial-row set. The near-full-order conclusion describes the actual cofactor without any sparse representation assumption. Equivalently it describes the residue \(s p^{-2}\bmod F\) on the indicated actual-owner rows. It gives no reason that a general cofactor with this large order cannot exist, and does not establish squarefree infinitude for a fixed shift.
