# Parity kernels on fixed-support dyadic exponent grids

*AI-assisted proof note related to [Erdős #1102](https://www.erdosproblems.com/1102).*

Let \(\operatorname{sf}(N)\) be the product of primes having odd valuation in \(N\), not the radical.

**Theorem.** Fix \(s\ge0\) and a finite nonempty set \(R\) of odd primes. For every \(u\) supported on \(R\),
\[
 \log\operatorname{sf}(2^{2^s u}+1)
 \ \ge\ \tfrac12\tau(u)\log u-O_{s,R}((1+\log u)^2).
\]
Section 6 improves the error to an effectively computable \(O_{s,R}(1)\) for arbitrary fixed supports using hyperelliptic bounds. If \(R\) lies in one dyadic band \((Y,2Y]\) and is disjoint from the prime divisors of \(F_s=2^{2^s}+1\), the same constant-order error has an elementary proof. In particular, on the equal-power grid \(u=(\prod_{r\in R} r)^j\) with \(|R|=k\ge2\), the lower bound is \(\gg_{s,R}(\log u)^{k+1}\). On a pure ray of an odd prime \(r\nmid F_s\) one has the explicit estimate
\[
 \operatorname{sf}(2^{2^s r^j}+1)
 \ \ge\ \prod_{i=1}^{j}(2^{s+1}r^i+1).
\]
These bounds exclude square divisors very near the square-root scale. They neither exclude intermediate square divisors nor ensure valuation one.

## 1. A non-square criterion

Let \(e>1\) be odd and squarefree, \(2m=\varphi(e)\), and \(P(X)=\Phi_e(-X)\). If \(X=2^L\) and \(L\ge 5m+2\), then \(P(X)\) is not a square.

Write \(Q(z)=z^{2m}P(1/z)=1+a_1z+\cdots+a_{2m}z^{2m}\). The cyclotomic Möbius product and reciprocity give \(a_1=\mu(e)\), which is odd. Write \(\sqrt{Q(z)}=\sum_{i\ge0}c_i z^i\) for the branch with constant term 1. The coefficients are dyadic rationals, as \(\binom{1/2}{j}\in 4^{-j}\mathbb Z\). In the binomial expansion, \(\binom{1/2}{i}a_1^i\) has valuation \(-i-v_2(i!)\), strictly less than every contribution with binomial index \(j<i\). Consequently
\[
 v_2(c_i)=-i-v_2(i!)\qquad(i\ge1).
\]
All positive-power terms of the truncation \(T(X)=\sum_{i=0}^m c_i X^{m-i}\) are integral, since \(L(m-i)-2i\ge0\) for \(i<m\). Its constant is at distance at least \(2^{-2m}\) from every integer. On the other hand, factor \(Q(z)\) into \(2m\) linear terms with unit-circle roots; the square root of each term has coefficients of absolute value at most 1. This gives \(|c_i|\le\binom{2m+i-1}{i}\). The tail after \(T(X)\) is bounded by
\[
 \sum_{i\ge m+1}\binom{2m+i-1}{i}X^{m-i}
 \ \le\ \frac{2}{X}\binom{3m}{m+1}\ \le\ \frac{2^{3m+1}}{X}.
\]
Successive terms have ratio \((2m+i)/((i+1)X)<3/X\), so twice the first term suffices. Our threshold makes the tail at most \(2^{-2m-1}\), smaller than the distance to every integer.

## 2. Counting distinct prime factors of odd valuation

For each \(d\mid u\), set \(e=\operatorname{rad}(d)\), \(k=d/e\). The cyclotomic identities are
\[
 B_d=\Phi_{2^{s+1}d}(2)=\Phi_d(-2^{2^s})=\Phi_e(-2^{2^s k}),
 \qquad 2^{2^s u}+1=\prod_{d\mid u}B_d .
\]
For the composition \(\Phi_d(Z)=\Phi_e(Z^k)\), a root of order \(t\) of the right side has \(t/\gcd(t,k)=e\); since \(e\) contains every prime of \(k\), this is equivalent to \(t=ek=d\). The other identities follow by the same order test. Because \(R\) is fixed, there are finitely many possible \(e\), and only finitely many indices \(d>1\) fail \(2^s k\ge 5\varphi(e)/2+2\). Delete those indices and \(d=1\).

Every odd prime \(p\mid B_d\) either has order \(2^{s+1}d\) modulo \(p\), in which case it is primitive, or \(2^{s+1}d=\operatorname{ord}_p(2)\,p^a\) for \(a\ge1\), in which case its valuation in \(B_d\) is one. For this standard rule, insert the lifting-the-exponent formula for \(v_p(2^b-1)\) into the Möbius product. If \(f=\operatorname{ord}_p(2)\) divides \(N=2^{s+1}d\), the sum reduces to \(b=fj\), \(j\mid N/f\). For \(N/f>1\) the constant \(v_p(2^f-1)\) cancels, leaving \(\sum_{j\mid N/f}\mu(N/(fj))v_p(j)\), which is one on positive powers of \(p\) and zero otherwise. If \(f\nmid N\) the sum is empty.

Any imprimitive \(p\) therefore belongs to \(R\); for a fixed \(p\) the affected indices lie on the single line \(d=d_p p^a\), with \(d_p\) the odd part of its order, and only when the dyadic part of the order is \(2^{s+1}\). Omit these lines, losing \(O_{s,R}((1+\log u)^2)\) from the sum of \(\log d\). Also omit the finitely many \(d\) for which a support prime can itself be primitive. In the common-band case neither additional omission is needed: if \(p,r\in R\), \(r>Y\) and \(p-1<2Y<2r\) with \(p-1\) even, so \(r\nmid p-1\). The only possible order with odd part supported on \(R\) would then equal \(2^{s+1}\), contrary to \(p\nmid F_s\).

Each remaining \(B_d\), being nonsquare, supplies a prime \(p_d\) to odd valuation. Its order is \(2^{s+1}d\), so \(p_d>2^{s+1}d\) and different \(d\) give distinct primes. Since \(p_d\notin R\), the order and lifting rule show its valuation is unchanged in the full row: the only possible extra layer indices would be \(d p_d^a\), not divisors of \(u\). Sum \(\log p_d\ge\log d\), using \(\sum_{d\mid u}\log d=\tfrac12\tau(u)\log u\), to obtain the claimed lower bound.

## 3. All layers on a pure ray

Let \(d=r^i\) with \(i\ge2\), \(X=2^{2^s r^{i-1}}\) and \(m=(r-1)/2\). Then
\[
 \sqrt{\Phi_r(-X)}
 =X^m(1+X^{-1})^{-1/2}(1+X^{-r})^{1/2}.
\]
Truncating the first binomial factor at index \(m\) gives
\[
 T(X)=\sum_{h=0}^m(-1)^h\binom{2h}{h}X^{m-h}/4^h .
\]
All its nonconstant terms are integral because \(v_2(X)\ge2m+1\). Its constant has absolute value \(C=\binom{2m}{m}/4^m\in[4^{-m},1/2]\), hence distance \(C\) from the nearest integer. The alternating-series remainder before the final factor is at most \(C/X\); the contribution of that factor is at most \(1/(2X^{m+1})\). Their sum is less than \(C\) for \(X\ge2^{2m+1}\). Thus every layer with \(i\ge2\) is nonsquare. For \(i=1\), use the nonsquare theorem for [squarefree odd indices](odd-valuations-dyadic-cyclotomic-layers.md). The common-band argument for \(R=\{r\}\), \(r\nmid F_s\), applies to these layers with no omissions and proves the explicit product bound.


## 4. Larger kernels on selected rows in every long interval

A related use of the squarefree-index theorem gives many large kernels even in a translated exponent interval. Fix \(s\) and \(0<\theta<1\). In any interval of positive exponents of length \(H\), at least \(H^{1-\theta+o(1)}\) exponents \(n\) have \(v_2(n)=s\) and
\[
 \log\log\operatorname{sf}(2^n+1)
 \ \ge\ (\theta\log2+o(1))\,\frac{\log H}{\log\log H}.
\]
The errors can be taken uniformly in the interval position. To see this set \(Y=\theta\log H\) and use all primes \(R\) in \((Y,2Y]\), with product \(B\). For large \(H\) the band is disjoint from prime divisors of \(F_s\). For every \(d>1\) dividing \(B\), the squarefree-index theorem and common-band argument supply distinct \(p_d>2^{s+1}d\) outside \(R\), of odd valuation in \(B_d\). These valuations stay odd in \(2^{2^sBt}+1\) for odd \(t\) such that no \(p_d\mid t\). Within any interval of \(M\) consecutive odd \(t\)'s, the excluded count is at most \(M\sum_{d>1}1/p_d+2^{|R|}\). The reciprocal sum is at most
\[
 2^{-s-1}\left(\prod_{r\in R}(1+r^{-1})-1\right)=O_s(1/\log Y).
\]
The prime number theorem gives \(\log B=(1+o(1))Y\) and \(|R|=(1+o(1))Y/\log Y\). Our exponent interval supplies \(M=H^{1-\theta+o(1)}\) odd multipliers, while \(2^{|R|}=H^{o(1)}\). Almost all these multipliers survive. Summing the retained prime logs gives \(\log\operatorname{sf}(2^n+1)\ge2^{|R|-1}\log B\), as claimed.


## 5. Simultaneously excluding every ordinary prime square

There is a simple choice of support that makes the preceding large-kernel bound compatible with removal of **every** square from a non-Wieferich prime. For each fixed \(s\ge0\) and \(0<\theta<1\), at least \(X^{1-\theta+o(1)}\) exponents in \([X,2X]\) have \(v_2(n)=s\), obey
\[
 \log\log\operatorname{sf}(2^n+1)
 \ \ge\ (\theta\log2+o(1))\frac{\log X}{\log\log X},
\]
and have no square factor from a non-Wieferich prime to base 2. If \(F_s\) is squarefree, these rows also exclude Wieferich-square witnesses of every prescribed bounded odd order component, for all sufficiently large \(X\).

Take \(Y=4\theta\log X\) and let \(B\) be the product of the primes \(r\equiv7\bmod8\) in \((Y,2Y]\). Set \(n=2^s Bt\), where \(t\) ranges over primes \(t\equiv7\bmod8\) with \(n\in[X,2X]\). The prime number theorem in this fixed class gives \(\log B=(1+o(1))Y/4\), \(|R|=(1+o(1))Y/(4\log Y)\), and \(X^{1-\theta+o(1)}\) such multipliers. Every prime \(r\equiv7\bmod8\) has odd order of 2, since 2 is a quadratic residue modulo \(r\) and \(v_2(r-1)=1\). No such prime can divide any \(2^n+1\). Thus \(\gcd(n,2^n+1)=1\). If \(p\mid2^n+1\) is non-Wieferich, its initial valuation at exponent \(\operatorname{ord}_p(2)/2\) is one, and lifting to \(n\) does not change it, as \(p\nmid n\).

For each \(d>1\) dividing \(B\) the same squarefree-layer argument as in §4 provides an odd-valuation prime \(p_d\), now without any need to sieve multipliers: no \(p_d\) can equal \(t\) or divide \(B\). This proves the claimed kernel estimate. The odd part of the order of any prime factor divides \(Bt\), so it is either 1 or \(>Y\) for large \(X\). In the former case the prime comes from \(F_s\) and its valuation is unchanged. Hence a squarefree seed removes the remaining bounded-order case. Wieferich primes of larger odd order component are not excluded.


## 6. An effective constant error for arbitrary fixed supports

The \(O_{s,R}((1+\log u)^2)\) loss in §2 comes from an elementary proof. Using effective hyperelliptic estimates it can be replaced by an effectively computable \(O_{s,R}(1)\) for every fixed \(R\), with no common-band condition.

Indeed, if \(B_d\) supplies no odd-valuation prime outside \(R\), then \(B_d=b y^2\) for one of the finitely many squarefree \(b\) supported on \(R\). For \(d>1\), write \(X=2^{2^s d/e}=2^\nu Z^2\), where \(\nu\in\{0,1\}\) and \(Z\) is an integer power of two. For fixed \(e=\operatorname{rad}(d),b,\nu\), we get
\[
 \Phi_e(-2^\nu Z^2)=b y^2 .
\]
The polynomial on the left has degree \(2\varphi(e)\ge4\) and no multiple roots: \(\Phi_e\) has simple nonzero roots, and the derivative of \(-2^\nu Z^2\) does not vanish above any of them. Hence [Bérczes–Evertse–Győry, Theorem 2.2](https://publi.math.unideb.hu/paper/1797/download/10_5486_PMD_2013_5748.pdf) gives an effective upper bound for \(Z\), and so for \(d\). The finitely many triples give a fixed exceptional set of indices. For all others choose an odd-valuation \(p_d\notin R\). It must be primitive because every imprimitive prime divides \(d\), and its valuation again stays odd in the full row. The proof now loses only the sum of the logs of these finitely many fixed indices.


## 7. All power-free kernels at once on a fixed support

For \(k\ge2\), let \(\operatorname{pf}_k(N)=\prod_p p^{v_p(N)\bmod k}\). On every fixed support as in the theorem, the effective constant-error bound holds **uniformly for all \(k\ge2\)**:
\[
 \log\operatorname{pf}_k(2^{2^s u}+1)
 \ \ge\ \tfrac12\tau(u)\log u-O_{s,R}(1).
\]
More precisely, for all sufficiently large \(d\) supported on \(R\), the valuations of the primitive prime factors of \(B_d\) have greatest common divisor one.

To prove this, first omit the finitely many \(d\) for which any \(p\in R\) can be primitive. At every remaining \(d\), primes in \(R\) are imprimitive and have valuation at most one by the rule in §2. If the valuations outside \(R\) have a common divisor \(g\ge2\), then \(B_d=b y^g\), with \(b\) a divisor of the fixed squarefree product \(\prod_{p\in R}p\). Here \(y>1\) for large \(d\) since \(B_d\) grows while \(b\) is bounded. Use the same polynomial \(f(Z)=\Phi_e(-2^\nu Z^2)\) as in §6. The effective Schinzel–Tijdeman bound of [Bérczes–Evertse–Győry, Theorem 2.3](https://publi.math.unideb.hu/paper/1797/download/10_5486_PMD_2013_5748.pdf) bounds \(g\) for each fixed \(e,\nu,b\); their Theorems 2.1 and 2.2 then give a bound for \(Z\) for each such \(g\). Therefore all these failures are contained in one effective finite set of \(d\), independent of \(k\). Outside that set and for any \(k\), at least one primitive prime outside \(R\) has valuation not divisible by \(k\). Its valuation is unchanged in the full row, and the sum of the logs of these primes gives the bound. Greatest common divisor one does not assert that any individual valuation is one.
