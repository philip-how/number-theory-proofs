# Signed-digit complexity of actual repeated factors of shifted powers

*AI-assisted proof note.* This is a digit-complexity restriction on actual repeated factors, not a count of unrestricted prime-square witnesses.

Let \(a\ge2\), \(N=a^n\pm1>0\), and let \(G>1\) divide \(N\), with
\[
 0<v_p(G)<v_p(N)\qquad\text{for every }p\mid G .
\]
Thus \(G\) may be one prime \(p\) with \(p^2\mid N\), the whole square-root divisor \(\prod_p p^{\lfloor v_p(N)/2\rfloor}\) when nontrivial, or any product at strictly intermediate depths. Suppose \(G=\sum_{j=1}^k\epsilon_j a^{b_j}\), with \(\epsilon_j=\pm1\), \(b_j\ge0\). There is no upper restriction on the \(b_j\), and \(k\ge2\) since \((G,a)=1\).

Put \(h=\log_aG\). For every integer approximation parameter \(Q\ge2\) one has
\[
 h\ \le\ 2n/Q+Q^{k-1}(1+\log_a k)+\log_a n .
\]
In particular, for each fixed \(k\), \(h=O_k(n^{(k-1)/k})\) as \(n\to\infty\). And with \(Q=\max(2,\lceil8n/h\rceil)\), for all sufficiently large \(h\),
\[
 (k-1)\log Q>\log h-2\log\log h .
\]
For example, in base two, heights \(h\ge n/(\log n)^B\) for fixed \(B\) require \(\gg_B\log n/\log\log n\) signed terms. The same lower bound divided by two applies to the number of runs of ordinary binary 1-bits, since each run is a difference of two powers of two.

## Resultants after removing the base primes

At least one \(b_j=0\), because \(G\) is a unit modulo \(a\). Omit its trivial coordinate and simultaneously approximate the others by the elementary pigeonhole argument: there exist \(1\le d\le Q^{k-1}\) and nonnegative integers \(t_j\) with \(|db_j/n-t_j|\le1/Q\). Write \(n=d\ell+b_0\), \(0\le b_0<d\), and \(U=a^\ell\), so
\[
 N=F(U),\qquad F(T)=a^{b_0}T^d\pm1.
\]
Put \(e_j=b_j-\ell t_j\), and choose an integer \(E\ge0\) large enough that \(e_j+E\ge0\) for all \(j\). Then \(P(T)=\sum_j\epsilon_j a^{e_j+E}T^{t_j}\) is an integer polynomial with \(P(U)=a^E G\).

Factor \(F\) into primitive irreducibles \(f_i\) over the integers. For \(p\mid G,\ p\nmid d\), we have \(p\nmid a\); the derivative at \(U\) is a unit modulo \(p\). Exactly one \(f_i(U)\) is divisible by \(p\), to the full valuation \(v_p(N)\). This \(f_i\) cannot divide \(P\): by Gauss's lemma integer divisibility would force \(v_p(P(U))\ge v_p(N)\). Evaluating the integral resultant identity at \(U\) now gives \(p^{v_p(G)}\mid \operatorname{Res}(f_i,P)\ne0\).

For every complex root \(z\) of \(F\), \(|z|=a^{-b_0/d}\), and the base-\(a\) logarithmic modulus of each monomial is
\[
 e_j+E-(b_0/d)t_j=E+(n/d)(db_j/n-t_j).
\]
It lies between \(E-n/(dQ)\) and \(E+n/(dQ)\). Consequently \(\log_a|P(z)|\le E+n/(dQ)+\log_a k\). At each prime \(\lambda\mid a\), every \(\lambda\)-adic root of \(F\) has valuation \(-b_0v_\lambda(a)/d\). Therefore every monomial, and their sum, has valuation at least \(v_\lambda(a)(E-n/(dQ))\). In the resultant product formula the leading coefficient of \(f_i\) is supported on the base primes. Removing all these primes from the resultant cancels that coefficient and cancels the entire offset \(E\), because \(\sum_{\lambda\mid a}v_\lambda(a)\log_a\lambda=1\). The logarithm of the non-base part of each nonzero resultant is at most
\[
 \deg(f_i)(2n/(dQ)+\log_a k).
\]
Sum over the factors, whose total degree is \(d\). This bounds the mass in \(G\) outside \(p\mid d\) by \(2n/Q+d\log_a k\), with no dependence on the degrees of the representing monomials.

At an odd \(p\mid N\), lifting the exponent gives \(v_p(N)=v_p(a^{p-1}-1)+v_p(n)\), for either sign. Its contribution to the base-\(a\) log mass is at most \(p-1+v_p(n)\log_a p\). At \(2\) it is absent for even \(a\); for odd \(a\), the corresponding even-prime lifting formulas give at most \(2+v_2(n)\log_a2\). Summing \(p\mid d\) costs at most \(d+\log_a n\). This proves the explicit height bound.

For fixed \(k\), take \(Q\) comparable to \(n^{1/k}\). For \(Q=\max(2,\lceil8n/h\rceil)\), if the claimed digit inequality fails, then \(Q^{k-1}\le h/(\log h)^2\), \(k=O(\log h)\), and \(\log n=O(\log h)\) because \(Q\ge8n/h\). In the height bound the first term is at most \(h/4\) and the others are \(o(h)\), a contradiction.

## An actual prime-rank exclusion with three signed binary terms

Fix \(s\ge1\) and \(n=2^s r\) with \(r\) prime. On a positive proportion of these prime rows, no prime \(p\) of exact base-2 order \(2^{s+1}r\) can be both a square witness for \(2^n+1\) and a number with at most three signed binary terms, at **any** height.

By [Kurlberg–Pomerance, Lemma 20](https://math.dartmouth.edu/~carlp/PDF/par11.pdf#page=13), a positive proportion of the primes \(r\) satisfy \(\operatorname{ord}_r(2)>r^{0.677}\). Normalize a signed representation by cancelling or carrying repeated positions. A two-term positive odd prime is \(2^A\pm1\), and cannot be base-2 Wieferich: its depth in the corresponding \(2^A\pm1\) is one, and \(p\nmid A\), so lifting the exponent gives depth one also in \(2^{p-1}-1\). At three terms write \(p=2^A\pm2^B\pm1\), \(1\le B<A\), with \(A\le\log_2p+2\). Its primitive order implies \(4r\mid p-1\). If the constant digit is \(+1\), then \(r\mid 2^{A-B}\pm1\), so \(\operatorname{ord}_r(2)\le2A\). If the constant digit is \(-1\), reduction modulo 4 forces \(B=1\), and the only new case is \(p=2^A-3\). This gives \(r\mid 2^{A-2}-1\), again \(\operatorname{ord}_r(2)\le2A\) (the exponent-zero case is not prime). The fixed-weight bound gives \(A=O_s(r^{2/3})\), a contradiction for all sufficiently large primes in the indicated positive-proportion family.


## Intermediate prime mass in a divisor with other factors

The strict-depth condition need not hold at every prime of the represented integer. For any divisor \(G>1\) of \(N\), define
\[
 G_{\rm mid}=\prod_{\substack{p\mid G\\v_p(G)<v_p(N)}}p^{v_p(G)} .
\]
Suppose \(G=\sum_{j=1}^k c_j a^{b_j}\), now with arbitrary nonzero integer coefficients \(c_j\), and write \(L=\sum_j|c_j|\). For every integer \(Q\ge2\),
\[
 \log_a G_{\rm mid}\le 2n/Q+Q^{k-1}(1+\log_a L)+\log_a n .
\]
Indeed, for each prime of \(G_{\rm mid}\) the selected irreducible factor still cannot divide \(P\), regardless of full-depth primes in \(G\). Bound the archimedean polynomial values by \(L\) times the largest monomial modulus; all coefficient valuations at a base prime are nonnegative, so the lower local bounds are unchanged. At least one \(b_j=0\) still follows from \(G\mid N\). No mass of the full-depth factors is bounded by this refinement. For example, applied to the squarefree kernel, it bounds only the product of odd-valuation primes that occur to depth at least three, if the entire kernel has a short radix representation.


## Independent fixed shifts, including \(2^n+3\)

Let \(a\ge2\) and \(c\ne0\) be fixed with \((a,c)=1\), and replace \(N\) by \(a^n+c>0\). The digit-weight conclusions still hold (with constants allowed to depend on \(a,c\)) for either of the following:
- \(G=p\) is a single prime with \(p^2\mid N\); no lower bound on \(p\) is required.
- \(G\) is any strict intermediate divisor as above, all of whose supporting primes are greater than \(n\). In particular \(G\) can be the whole square-root part supported above \(n\).

To check this, normalize a signed representation by cancelling opposing terms and carrying \(a\) identical terms, without increasing \(k\). At each position the coefficient then has magnitude at most \(a-1\). If the largest occupied position is \(b\), the highest coefficient must be positive and the most the other \(k-1\) positions can subtract is \(a^b-a^{b-k+1}\) when \(k-1\le b\). Thus \(b\le h+k-1\), with the same inequality immediate when \(k-1>b\). In the contrary regime of the digit lower bound (or when \(k\) is fixed), this gives \(b\le 2n\) for large \(n\).

Now use \(F(T)=a^{b_0}T^d+c\) in the same construction. It is primitive with leading coefficient supported on the primes of \(a\). At those primes every root has the same valuation as before, since \(c\) is a unit. Archimedean root moduli acquire the additional factor \(|c|^{1/d}\), which costs at most \(O_{a,c}(1)\) per root in the logarithmic estimate because \(t_j/d=O(1)\) by the bound on the original positions. The resultant argument therefore bounds the mass at all represented \(p\nmid d\) by
\[
 2n/Q+d(\log_a k+O_{a,c}(1)).
\]
No \(p\mid N\) divides \(ac\). When proving the logarithmic digit lower bound, a contrary assumption gives \(d\le h/(\log h)^2\); thus all the supporting primes in either case are greater than \(d\), because either \(p=a^h\) or all \(p>n\). The bound contradicts large \(h\) exactly as before. For the fixed-\(k\) estimate take \(Q\asymp n^{1/k}\), so \(d=O_k(n^{(k-1)/k})<n\). In the single-prime case the alternative \(p\le d\) already gives \(h=O(\log n)\); otherwise the resultant bound applies. This proves the same \(O_{a,c,k}(n^{(k-1)/k})\) logarithmic height estimate. The argument does not control arbitrarily high powers of small primes at a general independent shift, where the earlier lifting-the-exponent estimate need not hold.
