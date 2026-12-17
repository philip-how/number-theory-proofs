# Higher-power exclusion for primes near powers of two

*AI-assisted proof note, December 2026. This treats a thin prime family and does not establish squarefree infinitude.*

**Theorem.** Fix a nonzero odd integer \(c\), an odd integer \(a\) with \(d=|a|\ge3\), and an integer \(e\ge2\). There is an effective constant \(\eta=\eta(a,c,e)>0\) such that, for all sufficiently large \(k\) for which \(p=2^k-a\) is prime,
\[
 p^e\nmid 2^n+c\qquad \left(1\le n\le(e+\eta)\frac{k^2}{\log_2 d}\right).
\]
No non-Wieferich hypothesis is needed. The proof first reaches the coefficient \(e\) from below by using the higher digit; a separate 2-adic argument passes it.

## 1. The higher digit

Put \(N=2^k\) and \(p=N-a\). For \(q\ge1\) define
\[
 S_q(T)=\sum_{j=0}^{e-1}(-1)^j\binom{q+j-1}{j}a^{e-1-j}(T-a)^j,
\]
and set \(S_0(T)=a^{e-1}\). The inverse-binomial expansion gives \(S_q(N)\equiv a^{q+e-1}(a+p)^{-q}\pmod{p^e}\). Thus a hit implies
\[
\begin{aligned}
 &p^e\mid 2^r a^{q+e-1}+cS_q(N)
   &&(n=qk+r,\ 0\le r<k),                 &&(1)\\
 &p^e\mid a^{q'+e-1}+c2^s S_{q'}(N)
   &&(n=q'k-s,\ q'=q+1,\ 1\le s=k-r<k), &&(2)
\end{aligned}
\]
with the second formula for \(r>0\). In each case one multiplies the original congruence by a \(p\)-adic unit.

First suppose \(n\le(e-\varepsilon)k^2/\log_2d\) for fixed \(\varepsilon>0\). Here \(q'=O(k)\), \(p\asymp N\), and \(S_{q'}(N)=O(k^{e-1}p^{e-1})\). If \(r\ge(e+3)\log_2 k\), use (2). Its first term is \(O(N^{e-\varepsilon})\), and \(2^s\le N/k^{e+3}\), so the expression has absolute value less than \(p^e\). It cannot be zero because its two terms have opposite parity.

Otherwise both terms in (1) have absolute value \(o(p^e)\) and their sum is zero. For \(q=0\) this reduces to \(2^r+c=0\), impossible by parity since \(r=n\ge1\). For \(q\ge1\) the leading coefficient of \(S_q\) is \((-1)^{e-1}\binom{q+e-2}{e-1}\); its constant coefficient is \(a^{e-1}\binom{q+e-1}{e-1}\ne0\). All its coefficients are \(O(k^{e-1})\). Removing the leading monomial leaves a polynomial whose value at \(N\) is nonzero for large \(k\), since its highest nonzero integer coefficient dominates its lower terms. The equality (1) and leading-term comparison therefore give the nonzero real logarithmic form
\[
 (q+e-1)\log d+(r-(e-1)k)\log 2
 -\log\left(|c|\binom{q+e-2}{e-1}\right)
 =O(k^{e-1}2^{-k}).
\]
[Matveev's bound](https://www.mathnet.ru/php/archive.phtml?jrnid=im&option_lang=eng&paperid=314&wshow=paper) is \(\exp(-O_{a,c,e}((\log k)^2))\) for its absolute value: the only varying logarithmic height is \(O(\log k)\), and the integer coefficients are \(O(k)\). If the last logarithm is zero it is omitted. This proves the first range.

## 2. Passing the coefficient \(e\)

It remains to consider \((e-\tfrac12)k^2/\log_2d\le n\le(e+\eta)k^2/\log_2d\). Let \(\ell\) be the integer quotient by \(p^e\) in whichever expression (1) or (2) is used. Put \(B_q=\binom{q+e-1}{e-1}\). Reducing the expressions modulo \(N\), using \(p\equiv-a\) and \(S_q(0)=a^{e-1}B_q\), gives respectively
\[
 \begin{split}
 2^ra^q&\equiv(-1)^e a\ell-cB_q\pmod{2^k}, \qquad (3)\\
 a^{q'}&\equiv(-1)^e a\ell-c2^sB_{q'}\pmod{2^k}. \qquad (4)
 \end{split}
\]
In (3) the right side has 2-adic valuation exactly \(r\). Divide it by \(2^r\) to obtain an odd nonzero integer \(C\), with \(v_2(a^q-C)\ge k-r\). Since \(|\ell|\ll 2^r d^q/N^e+k^{e-1}/N\), we have \(\log|C|\le \eta k\log 2+O(\log k)\). In (4) let \(C\) be the right side, again odd and nonzero, so \(v_2(a^{q'}-C)\ge k\). Here \(|\ell|\ll d^{q'}/N^e+2^s k^{e-1}/N\), so \(\log|C|\le \max(\eta k,s)\log 2+O(\log k)\).

For multiplicatively independent odd integers \(a,C\), the \(p=2\), degree-one instance of the Bugeaud–Laurent bound, as stated in [Bennett–Bugeaud, Theorem 2.1](https://personal.math.ubc.ca/~bennett/BeBu.pdf#page=4), gives for \(j=q\) or \(q'\) and \(H\ge\max(\log|C|,\log2)\)
\[
 v_2(a^j-C)\ll_d H\left(1+\log^+\left(\frac{j}{H}+\frac1{\log d}\right)\right)^2 .
\]
This applies to signed odd integers; the residue-field factor is \(g=1\) and the real logarithmic height of \(a\) is \(\log d\).

Choose a small fixed \(\delta>0\) first. If \(r>(1-\delta)k\), take (4), so \(s<\delta k\); require later that \(\eta<\delta\). Using \(H=2\delta k\), the upper bound is \(O_{d,e}(\delta(1+\log(1/\delta))^2 k)\), less than \(k\) when \(\delta\) is small enough. If \(r\le(1-\delta)k\), use (3) and \(H=2\eta k\). For \(\eta\) small enough, its upper bound is less than \(\delta k\le k-r\). Thus both independent cases are impossible.

In the dependent case, \(d^j>|C|\) for large \(k\) in this range, by \(j\log_2 d\ge(e-\tfrac12)k-O(1)\) and the chosen small \(\eta,\delta\). If \(|C|=1\), the usual lifting-the-exponent identity gives \(v_2(a^j-C)=O_d(\log k)\). Otherwise \(|a|=u^A,\ |C|=u^B\) for some odd integer \(u>1\) and positive integers \(A,B\), with \(jA>B\). Factoring out the odd \(u^B\) reduces the valuation to \(v_2(u^{jA-B}\pm1)=O_d(\log k)\) by the same identity. Indeed \(1\le jA-B\le jA=O_{d,e}(k)\); for an odd base the difference valuation at even exponent is the sum of the two base valuations plus the exponent valuation minus one, and odd exponents and the plus sign cost no more. These bounds contradict (3) or (4). All choices can be made effectively.

For \(c=3,e=2\), this rules out squares at the indicated near-power primes well above \(n\). It does not control generic isolated high prime squares.
