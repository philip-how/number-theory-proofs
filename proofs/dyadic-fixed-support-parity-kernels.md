# Parity kernels on fixed-support dyadic exponent grids

*AI-assisted proof note related to [Erdős #1102](https://www.erdosproblems.com/1102).*

Let \(\operatorname{sf}(N)\) be the product of primes having odd valuation in \(N\), not the radical.

**Theorem.** Fix \(s\ge0\) and a finite nonempty set \(R\) of odd primes. For every \(u\) supported on \(R\),
\[
 \log\operatorname{sf}(2^{2^s u}+1)
 \ \ge\ \tfrac12\tau(u)\log u-O_{s,R}((1+\log u)^2).
\]
If \(R\) lies in one dyadic band \((Y,2Y]\) and is disjoint from the prime divisors of \(F_s=2^{2^s}+1\), the error is \(O_{s,R}(1)\). In particular, on the equal-power grid \(u=(\prod_{r\in R} r)^j\) with \(|R|=k\ge2\), the lower bound is \(\gg_{s,R}(\log u)^{k+1}\). On a pure ray of an odd prime \(r\nmid F_s\) one has the explicit estimate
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
