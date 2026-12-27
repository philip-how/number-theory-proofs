# Pointwise weighted digit capacity across growing prime bases

This supplements [Exact reciprocal-word complexity of actual factorial square cofactors](factorial-square-cofactor-digit-entropy.md). We use the same notation: \(c\ge1\) fixed, \(s=\pm1\), \(F=n!/c\), \(S=F+s>0\), actual prime \(n<p\le n^C\) with \(p^2\mid S\), \(Q=S/p^2\), and fixed \(C>1\). All conclusions below hold pointwise and uniformly for every such owner, not just on density-one rows.

## 1. Most prime bases are not Wieferich to the actual owner

For a fixed prime \(p\) and real \(Y<p\), let
\[
 B_p(Y)=\#\{\ell\le Y:\ell\text{ prime},\
             \ell^{p-1}\equiv1\pmod{p^2}\}.
\]
Take \(m=\lfloor2\log p/\log Y\rfloor\), assuming \(Y\ge2\), so \(m\ge2\). Products of \(m\) distinct primes counted by \(B_p(Y)\) are distinct positive integers \(\le Y^m\le p^2\), none equal to \(p^2\). Their distinct residues modulo \(p^2\) lie in the subgroup of order \(p-1\) defined by \(x^{p-1}=1\). Hence
\[
 \binom{B_p(Y)}m\le p-1,\qquad
 B_p(Y)\le m p^{1/m}.                                    \tag{1}
\]
The second implication follows from \(\binom Nm\ge(N/m)^m\) when \(N\ge m\), and is automatic when \(N<m\).

Fix \(0<\eta<1\). For \(2\le Y\le n^\eta\), our prime height range gives \(\log Y/\log p\le\eta\). Thus
\[
 m\ge(2-\eta)\frac{\log p}{\log Y},\quad
 m\le \frac{2C\log n}{\log Y},\quad
 B_p(Y)\le \frac{2C\log n}{\log Y}\,Y^{1/(2-\eta)}.       \tag{2}
\]
In a dyadic interval \((Y/2,Y]\) the sum of \(\log\ell/(\ell-1)\) over prime bases counted by \(B_p(Y)\) is therefore
\[
 O_C\left(\log n\,Y^{-(1-\eta)/(2-\eta)}\right)
\]
for \(Y\ge4\). Choose \(A>(2-\eta)/(1-\eta)\). Summing this estimate over dyadic intervals from \(Y\asymp(\log n)^A\) to \(n^\eta\), the total tends to zero: the geometric series is \(O_{C,\eta}((\log n)^{1-A(1-\eta)/(2-\eta)})\). The smaller primes, without any restriction on their base-Wieferich status, satisfy
\[
 \sum_{\ell\le2(\log n)^A}\frac{\log\ell}{\ell-1}
       =O_A(\log\log n).
\]
Here and below we use the classical Mertens estimate \(\sum_{\ell\le z}\log\ell/(\ell-1)=\log z+O(1)\). Consequently
\[
 \sum_{\substack{\ell\le n^\eta\\\ell^{p-1}\equiv1\bmod p^2}}
       \frac{\log\ell}{\ell-1}=O_{C,\eta}(\log\log n)      \tag{3}
\]
uniformly for every \(n<p\le n^C\). In particular, for fixed \(0<u<v<1\),
\[
 \sum_{\substack{n^u<\ell\le n^v\\\ell^{p-1}\not\equiv1\bmod p^2}}
       \frac{\log\ell}{\ell-1}=(v-u)\log n+O_{C,v}(\log\log n). \tag{4}
\]
The estimate (3) can even be converted to the weighted factorial valuation mass of all bad bases. For \(\ell\le n^\eta\), use \(v_\ell(F)\le n/(\ell-1)\), so their mass is \(O_{C,\eta}(n\log\log n)\). For the remaining \(\ell>n^\eta\), the entire mass is at most \(n((1-\eta)\log n+O(1))\), again by Mertens. Letting \(\eta\to1\), the factorial log-mass of bad bases is \(o(n\log n)\), uniformly in \(p\in(n,n^C]\). This statement does not assert that all prime bases are non-Wieferich.

## 2. Growing-base Hamming capacity with optimized window length

For a prime base \(b=\ell\le n\), let \(K=v_\ell(F)\). Let \(N_\ell(Q)\) and \(N_\ell^*(Q)\) respectively count the nonzero and nonmaximal digits among the low \(K\) base-\(\ell\) digits of \(Q\), counting the block with leading zeros if needed.

Suppose \(\ell^{p-1}\not\equiv1\bmod p^2\). Then \(D=\operatorname{ord}_{p^2}(\ell)\ge p>n\). The reciprocal states
\[
 r_j=(p^2(Q\bmod\ell^j)-s)/\ell^j,\qquad 1\le j\le K,
\]
are distinct integers in \([1,p^2-1]\): their residues are \(-s\ell^{-j}\bmod p^2\), and \(K<n<D\). As in the preceding note, for any positive integer window length \(h<K\) and starts \(1\le j\le K-h\), the window word \(W_j\) is an integer in \([0,\ell^h-1]\) with
\[
 \ell^h r_{j+h}=r_j+p^2W_j.
\]
Here \(h\) need not be as large as \(\lceil\log_\ell(p^2)\rceil\). A fixed word specifies \(r_j\) modulo \(\ell^h\); since states are distinct in an interval of length \(<p^2\), this word occurs at most \(1+p^2/\ell^h\) times. This is the improvement over only using fully identifying words.

Fix a band \(0<u<v<1\), and integers \(r\ge1\), \(h>r\), such that
\[
 vr<1,\qquad u(h-r)>2C-1.                                \tag{5}
\]
For \(\ell\in(n^u,n^v]\), uniformly in that band, Legendre's formula gives
\[
 K=\frac{n}{\ell-1}+O_c(1+\log n/\log\ell)
   =\frac{n}{\ell-1}+O_{c,u}(1),\qquad K\asymp n/\ell.
\]
The number of length-\(h\) words of weight (number of nonzero digits) less than \(r\) is at most
\(\sum_{i=0}^{r-1}\binom hi(\ell-1)^i=O_h(\ell^{r-1})\).
Hence the fraction of starts with weight less than \(r\) is at most
\[
 \begin{aligned}
 O_{h,c,u}\left(\frac{\ell^{r-1}(1+p^2/\ell^h)}{K-h}\right)
 &\ll_{h,c,u} \frac{\ell^r}{n}+\frac{p^2\ell^{r-h}}n\\
 &\ll_{h,c,u} n^{vr-1}+n^{2C-1-u(h-r)}=o(1).
 \end{aligned}
\]
Both exponents are strictly negative by (5). The same argument, replacing the nonzero count by the number of digits differing from \(\ell-1\), also excludes low nonmaximal weight. Summing the window weights and noting that each digit is in at most \(h\) windows yields, uniformly across this band and the entire range of owners,
\[
 N_\ell(Q),\ N_\ell^*(Q)\ge(r/h-o(1))K.                   \tag{6}
\]
This uses only the actual cofactor congruence, not any assumed representation of \(Q\).

## 3. Integrated weighted capacity

Define the two nonnegative total digit masses
\[
 \mathcal N(Q)=\sum_{\ell\le n}N_\ell(Q)\log\ell,\qquad
 \mathcal N^*(Q)=\sum_{\ell\le n}N_\ell^*(Q)\log\ell,
\]
summing over prime bases. By (4), the sum of \(K\log\ell\) across the non-Wieferich prime bases in a fixed band \((n^u,n^v]\) equals
\[
 n(v-u)\log n+O_{c,C,u,v}(n\log\log n)+O_{c,u}(n^v\log n)
 = (v-u+o(1))n\log n.
\]
The last error bound safely accommodates the \(O_{c,u}(1)\) Legendre errors, without using a prime counting asymptotic. Thus (6) forces the contribution of that band to each total digit mass to be at least
\((r/h)(v-u)n\log n-o(n\log n)\).

For \(0<\tau<1\) away from the points where \(1/\tau\) is an integer, choose
\[
 r(\tau)=\lfloor1/\tau\rfloor,\qquad
 h(\tau)=r(\tau)+\lfloor(2C-1)/\tau\rfloor+1.
\]
These satisfy \(\tau r(\tau)<1\) and \(\tau(h(\tau)-r(\tau))>2C-1\) strictly, so remain admissible in (5) on a sufficiently small open band around \(\tau\). The quotient \(r(\tau)/h(\tau)\) is bounded by one and piecewise constant on every compact subinterval of \((0,1)\), with only finitely many jump points there. At the jump points where a strict margin fails, discard arbitrarily small neighborhoods; these have negligible total width. Apply the band result to finitely many disjoint closed subbands inside the constant intervals, then let their omitted total width go to zero. Finally let the compact interval expand to \((0,1)\); all omitted contributions are nonnegative and the integrand is bounded. This proves, uniformly over every actual \(n<p\le n^C\),
\[
 \liminf \frac{\mathcal N(Q)}{n\log n},\
 \liminf \frac{\mathcal N^*(Q)}{n\log n}
 \ \ge J(C):=\int_0^1
    \frac{\lfloor1/\tau\rfloor}
         {\lfloor1/\tau\rfloor+\lfloor(2C-1)/\tau\rfloor+1}\,d\tau. \tag{7}
\]
The uniform liminf means that for each \(\epsilon>0\), both lower bounds \(J(C)-\epsilon\) hold for all actual owners on every sufficiently large row. The analogous statement is vacuous at rows with no owner.

There is a simple explicit lower bound. On \(1/(j+1)<\tau<1/j\), \(j\ge1\), the numerator equals \(j\), and
\[
 h(\tau)\le j+\lceil(2C-1)(j+1)\rceil\le2C(j+1).
\]
The first inequality uses the strict lower endpoint bound on \(\tau\); the second follows from \(\lceil x\rceil\le x+1\). Consequently
\[
 J(C)\ge\sum_{j\ge1}\frac{j}{2C(j+1)}
                \left(\frac1j-\frac1{j+1}\right)
       =\frac{\zeta(2)-1}{2C}.                            \tag{8}
\]
This is a positive proportion of the full factorial weighted digit capacity, since \(\sum_{\ell\le n}K\log\ell=\log F\sim n\log n\). It is not an assertion of digit normality or algorithmic incompressibility of \(Q\).

## 4. Large multiplicative order of the actual cofactor

There is an independent pointwise local-order consequence. Because \(Q\equiv s p^{-2}\pmod F\), \(Q\) is coprime to \(F\). For an odd prime \(\ell\le n\) with \(e=v_\ell(F)\ge1\), write \(t_\ell=v_\ell(p^{2(\ell-1)}-1)\ge1\). As \(\ell-1\) is even,
\[
 Q^{\ell-1}\equiv p^{-2(\ell-1)}\pmod{\ell^e}.
\]
The \(\ell\)-primary order of this residue equals that of \(Q\), since raising to \(\ell-1\) preserves the \(\ell\)-primary order. If \(e\le t_\ell\) it is trivial; otherwise the ordinary lifting-the-exponent formula for odd \(\ell\) gives
\[
 v_\ell(\operatorname{ord}_{\ell^e}(Q))
      =\max(0,e-t_\ell).                                 \tag{9}
\]
The local bound
\[
 t_\ell\log\ell\le2(\ell-1)\log p
\]
follows merely from the size of the nonzero integer \(p^{2(\ell-1)}-1\).

For every fixed \(0<\rho<1/2\), uniformly over odd primes \(\ell\le n^\rho\), we have \(t_\ell=o(n/\ell)\), since \(p\le n^C\) and \(\ell^2\log n/(n\log\ell)\to0\) uniformly (bound \(\log\ell\ge\log3\)). Legendre's estimate \(e=n/(\ell-1)+O_c(1+\log n/\log\ell)\) then shows that (9) retains a \((1-o(1))\)-fraction of \(e\) simultaneously throughout this prime bank.

For a global bound, use the lcm of the local orders in the Chinese remainder decomposition of \((\mathbb Z/F\mathbb Z)^\times\). Since the distinct \(\ell\)-primary factors in (9) all divide this lcm,
\[
 \log\operatorname{ord}_F(Q)
 \ge\sum_{3\le\ell\le Y,\ \ell\text{ prime}}(e-t_\ell)\log\ell
\]
for any \(Y\le n\) with \(e\ge1\) there. Take \(Y=\sqrt n\), disregarding \(\ell=2\). By Legendre and Mertens,
\[
 \sum_{3\le\ell\le\sqrt n}e\log\ell
      =\tfrac12 n\log n+O_c(n).
\]
The rounding error is \(O_c(\sqrt n\log n)\), absorbed in \(O_c(n)\); excluding \(2\) costs only \(O(n)\). By the prime number theorem or the Chebyshev upper bound \(\pi(Y)\ll Y/\log Y\),
\[
 \sum_{3\le\ell\le\sqrt n} t_\ell\log\ell
      \le2\log p\sum_{\ell\le\sqrt n}\ell
      \ll_C(\log n)\frac{n}{\log n}\ll_C n.
\]
Therefore every actual polynomial-height square cofactor satisfies
\[
 \log\operatorname{ord}_F(Q)\ge\tfrac12 n\log n-O_{c,C}(n),
 \qquad
 \operatorname{ord}_F(Q)\ge F^{1/2}\exp(-O_{c,C}(n)).      \tag{10}
\]
In fact the order relation depends only on the congruence \(Q\equiv s p^{-2}\bmod F\), so (10) also describes the order of that rational residue at nonowners. It is not a new existence theorem for actual square owners.

## Scope

The weighted digit capacity in (7)--(8) is pointwise across all growing prime bases, with no Wieferich assumption on the actual owner. The separate local and global order constraints apply to every such cofactor. They are necessary constraints; neither prohibits an arbitrary rough cofactor with sufficiently many ordinary digits and sufficiently large order. No fixed-shift squarefreeness infinitude follows.
