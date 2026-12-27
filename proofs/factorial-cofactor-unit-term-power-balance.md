# Direct actual cofactor power balance with a unique local unit summand

This is an unconditional actual-cofactor additive restriction with arbitrarily large power bases. It does not require the exponents to have a large common divisor as in the additive saturation sieve. The elementary local hypothesis is that at one fixed prime there is precisely one unit summand; for two positive powers, this is forced by parity.

Fix \(c\ge1\) integral, \(s=\pm1\), \(F=n!/c\), \(S=F+s>0\) for large \(n\). Let \(p>n\) be an actual exterior prime-square owner \(p^2\mid S\), \(Q=S/p^2\). Suppose
\[
 Q=\sum_{i=1}^t a_i V_i^{r_i},\qquad
 t\ge2,\quad a_i\ge1,\quad V_i\ge2,\quad r_i\ge1,
                                                               \tag{1}
\]
with integral variables, all summands positive. The number of summands may be arbitrary. Fix a rational prime \(\ell\) and assume exactly one summand \(a_j V_j^{r_j}\) is an \(\ell\)-unit (all others are divisible by \(\ell\)). Define
\[
 A=p^2a_j,\quad H=\log A,\quad V=V_j,\quad r=r_j,\quad
 D=\min\left(v_\ell(F),
        \min_{i\ne j}\{v_\ell(a_i)+r_i v_\ell(V_i)\}\right).
\]
For all sufficiently large \(n\) (depending only on fixed \(c,\ell\)), uniformly in the number, sizes and exponents of the summands,
\[
 \boxed{\qquad
 rD\ll_{c,\ell} H n\log n\,\bigl(\log(2+r/H)\bigr)^2 .
 \qquad}                                                  \tag{2}
\]
No upper height bound on \(p\) is needed in (2).

In particular, if the actual owner and the unit term coefficient satisfy \(p,a_j\le n^C\) for fixed \(C>1\), then
\[
 rD\ll_{c,\ell,C} n(\log n)^4.                             \tag{3}
\]
This is directly an exclusion of large-exponent additive profiles when all other summands have considerable local depth.

## 1. Proof of the balance inequality

Since every prime at most \(n\) divides \(F\) for large \(n\), \(Q\) is an \(\ell\)-unit, in agreement with the unique-unit hypothesis. Also \(p>n>\ell\), so \(A\) and \(V\) are \(\ell\)-units. The exact factorial identity gives
\[
 A V^r-s=F-p^2\sum_{i\ne j}a_i V_i^{r_i},
\]
with the right side having \(\ell\)-valuation at least \(D\). The integer \(A V^r-s\) is not zero, since \(A\ge p^2>1\), \(V\ge2\), and \(s=\pm1\). Its companion \(A V^r+s\) is nonzero as well. Hence
\[
 v_\ell(V^{2r}-A^{-2})
 =v_\ell((A V^r)^2-1)\ge D,                              \tag{4}
\]
since \(A\) is an \(\ell\)-unit. Positivity in (1) is used essentially for the size bound
\[
 r\log V\le\log Q\le\log S\ll_c n\log n,\qquad H\ge2\log p>2\log n.
                                                               \tag{5}
\]

If \(A,V\) are multiplicatively independent, use Bugeaud–Laurent, J. Number Theory 61 (1996), Corollary 1 (primary [paper](https://irma.math.unistra.fr/~bugeaud/travaux/logpadicdef.pdf), fourth PDF page), in the rational degree-one case at the fixed prime \(\ell\). As recorded in the preceding factorial perfect-power and additive gap proofs, for positive multiplicatively independent rational \(\ell\)-units \(\alpha_1,\alpha_2\), integral positive exponents \(b_1,b_2\), and assigned heights \(H_i\ge\max(h(\alpha_i),\log\ell)\), the exact bound is
\[
 \frac{24\ell}{(\log\ell)^4}H_1H_2
 \max\{\log(b_1/H_2+b_2/H_1)+\log\log\ell+0.4,\,
                    10\log\ell,10\}^2
\]
for \(v_\ell(\alpha_1^{b_1}-\alpha_2^{b_2})\). Apply it with
\[
 \alpha_1=V,\quad\alpha_2=A^{-1},\quad
 b_1=2r,\quad b_2=2,\quad
 H_1=\max(\log V,\log\ell),\quad H_2=H
\]
(the latter is valid for all sufficiently large \(n\)). The maximum is \(O_\ell(\log(2+r/H))\), since \(H_1\ge\log2\). Also \(H_1\ll_\ell\log V\). Combining (4)--(5) gives
\[
 D\ll_\ell H\log V\,(\log(2+r/H))^2
 \ll_{c,\ell}\frac{H n\log n}{r}(\log(2+r/H))^2,
\]
which is (2).

If \(A,V\) are multiplicatively dependent, write \(A=w^a,V=w^b\) with an integer \(w>1\) and positive integers \(a,b\) by common primitive prime-valuation vector. The integer \(N=a+rb\) satisfies \(N\log w=\log(A V^r)\le\log S\ll_c n\log n\) by (1) and positivity. The common base \(w\) is an \(\ell\)-unit. For odd \(\ell\), apply LTE with the residue order of \(w\bmod\ell\), if it divides \(2N\), and otherwise the valuation is zero. For \(\ell=2\) use ordinary even-exponent LTE for the odd integer \(w\). In either case
\[
 v_\ell(w^{2N}-1)\ll_\ell \log w+\log(2+N).
\]
By (4), \(D\ll_\ell \log w+\log n\). Since \(r\log w\le r\log V\ll_c n\log n\) and \(r\le O_c(n\log n)\) by \(V\ge2\), this gives \(rD\ll_{c,\ell} n(\log n)^2\). The right side of (2) is at least a fixed positive constant times \(n(\log n)^2\) by \(H>2\log n\) and \(\log(2+r/H)\ge\log2\). This proves (2) in the dependent case also. Under the polynomial cap in (3), \(H=O_C(\log n)\) and \(\log(2+r/H)=O_c(\log n)\), proving (3).

## 2. Large power-depth exclusion

If every nonunit summand has base divisible by \(\ell\), then
\[
 D\ge\min\left(v_\ell(F),\ \min_{i\ne j}r_i\right).
\]
The factorial valuation is \(n/(\ell-1)+O_{c,\ell}(\log n)\). Hence with a polynomial-height owner and polynomial-height unit coefficient, (3) excludes (1) whenever every exponent \(r_i\ge n^{1/2+\epsilon}\) for any fixed \(\epsilon>0\): if \(1/2+\epsilon<1\), then \(rD\gg n^{1+2\epsilon}\), and if \(1/2+\epsilon\ge1\), then \(rD\gg n^{3/2+\epsilon}\), both exceeding \(n(\log n)^4\) for sufficiently large \(n\). Likewise for \(p,a_j\le\exp(n^\beta)\) with fixed \(0<\beta<1\), (2) gives \(rD\ll n^{1+\beta}(\log n)^3\), so exponents all at least \(n^{(1+\beta)/2+\epsilon}\) are excluded under the same local hypothesis.

The use of a fixed prime \(\ell\) is essential to the uniform logarithmic-form constant here. There is no restriction on the heights of the other coefficients beyond their occurrence in positive summands.

## 3. Two powers: parity forces the hypothesis

Take
\[
 Q=a V^r+b W^k
\]
with positive odd coefficients \(a,b\), integer bases \(V,W\ge2\), and positive exponents \(r,k\). Since for large \(n\), \(F\) is even, \(S\) is odd and \(p\) is odd, \(Q\) is odd. Exactly one summand is odd, so exactly one of the bases \(V,W\) is odd. If, for instance, \(V\) is odd and \(W\) even, use \(\ell=2\) in (3) to obtain
\[
 r\min\{v_2(F),k\}\ll_{c,C}n(\log n)^4
 \qquad(p,a\le n^C).
\]
With the roles reversed one has the corresponding \(k\min\{v_2(F),r\}\) bound. Thus for polynomial-height actual owners and polynomial-height positive odd coefficients, **no cofactor can be the sum of two arbitrary-base powers with both exponents greater than \(n^{1/2+\epsilon}\)**, for all sufficiently large \(n\). More explicitly the threshold \(r,k\ge K\sqrt n(\log n)^2\), for a sufficiently large constant \(K\) depending on \(c,C\), is excluded as well, since \(v_2(F)=n+O_c(\log n)\) and \(K\sqrt n(\log n)^2<n/2\) eventually.

This includes potentially squarefree cofactors; it does not require that either summand is itself a factor of the cofactor and does not use common exponent lcm saturation.

## 4. More unit-subset patterns forcing the hypothesis

Suppose at a fixed odd prime \(\ell\le n\) all exponents \(r_i\) are multiples of \(\ell-1\). Then \(V_i^{r_i}\bmod\ell\) is 0 or 1 according to whether \(\ell\mid V_i\). If all coefficients are \(\ell\)-units, the unit summands correspond exactly to the subset
\(I=\{i:\ell\nmid V_i\}\). The actual cofactor condition implies
\[
 \sum_{i\in I}a_i\equiv s p^{-2}\pmod\ell .
\]
In particular that subset sum is a nonzero unit and \(s\sum_{i\in I}a_i\) is a quadratic residue modulo \(\ell\). Therefore if, among all nonempty subsets of the coefficient list, the only ones meeting these two modular conditions are singletons, the unique-unit hypothesis of Section 1 is forced, and all other bases are divisible by \(\ell\).

For example for \(t\le3\), all coefficients 1, and each exponent divisible by 4, use \(\ell=5\), for either sign \(s\). The possible positive subset counts are 1,2,3; \(2,3\) are nonresidues and \(1,-1\) are residues modulo 5. Thus exactly one base is coprime to 5, so the large exponent exclusion holds for the sum of up to three powers of exponents divisible by 4. For \(t=2\), the previous parity theorem is stronger because it does not require the exponent divisibility condition.

These are direct necessary cofactor-balance restrictions. If multiple terms are units at every fixed-prime bank, or exponents and divisibility profiles are not as stated, the method does not give (2) for a single summand. It does not establish fixed-shift squarefreedom or exclude arbitrary singleton square owners.
