# Actual square witnesses in tight prime packets across nearby dyadic rows

*AI-assisted proof note. Unconditional.* This excludes only clustered packets, not unrestricted or isolated witnesses. It is independent of the phase-size hypotheses in the factorial Hermite result.

Fix s=±3, distinct nonnegative integers \(0=b_1<\cdots<b_J\) with \(J\ge2\), and fixed nonnegative row offsets \(t_1,\ldots,t_J\). Put \(T=\max_i t_i\). Suppose the distinct primes \(q_i=p+L b_i\) satisfy \(q_i^2\mid2^{n+t_i}-s\), with \(1\le L\le p\). Let \(F\in\mathbb Q[Y]\) be the unique polynomial of degree at most \(2J-1\) with values \(F(-b_i)=s2^{T-t_i}\) and derivatives \(F'(-b_i)=0\). If the row offsets are not all equal, write \(m=\deg F\) (so \(J+1\le m\le2J-1\)) and fix \(E_0\) clearing the coefficients. Then
\[
 p^{2J}\ll_{s,\mathbf b,\mathbf t} L^m 2^{n+T}.
\]
If all offsets are equal, the product of squares divides the common row outright, giving \(p^{2J}\ll 2^{n+T}\).

Indeed take \(E=L^m E_0\), \(R(Y)=E F(Y/L)\in\mathbb Z[Y]\), and \(B=2^{n+T}\). Taylor at \(-L b_i\) gives \(R(p)\equiv E s2^{T-t_i}\pmod{q_i^2}\), and the actual square hits give these same congruences for \(EB\). Thus \(EB-R(p)=k\prod_i q_i^2\). Since \(L\le p\), \(|R(p)|\ll p^m=o(p^{2J})\); any nonzero k gives the claimed bound.

Let \(C\ne0\) be the leading coefficient of \(E_0 F\). Reducing the quotient modulo L yields \(k p^{2J-m}\equiv-C\bmod L\), since p is a unit modulo L (otherwise a distinct q_i is divisible by p). Thus exact equality forces \(L\mid C\). For those finitely many scales, \(R(p)=E2^{n+T}\) has only finitely many integer p: the fixed nonconstant polynomial \(R\) has at least two distinct roots (its derivative vanishes at J distinct nodes), and two distinct linear factors of its value give a fixed-difference S-unit equation in a fixed splitting field, after enlarging S by primes dividing the leading coefficient, fixed denominators and E. Apply [Evertse’s finiteness theorem for two-variable \(S\)-unit equations](https://archive.numdam.org/item/CM_1984__53_2_225_0/). For any fixed nonzero residue representative \(p\equiv a\bmod L\) with \(a^{2J-m}\nmid C\), the same quotient congruence implies \(|k|\gg_a L\) once L is large, saving a factor L in \(p^{2J}\). If the row offsets are monotone along the ordered prime shape but not all equal, then \(m=2J-1\): write \(F'=\prod_i(Y+b_i)G(Y)\); consecutive difference integrals are all of one weak sign, and on any zero integral both signs occur, so G takes alternating signs on J−1 interval points and has degree at least J−2.

### Two-node check and growing offsets

For \(p^2\mid2^n-s\) and \((p+h)^2\mid2^{n+t}-s\), with positive \(h,t\), the exact equality branch is
\[
 h^3 2^{n+t} = s2^t h^3+s(1-2^t)p^2(3h+2p).
\]
This follows from the cubic \(F(Y)=s2^t+s(1-2^t)(3Y^2+2Y^3)\). Reduction mod h demands \(h\mid2s(2^t-1)\). For odd primes p,p+h>3, the exact branch also requires \(v_2(h)=1\) (if 4 divides h, the second term has valuation one), and \(3\mid h\), \(3v_3(h)=1+v_3(2^t-1)\). Thus t must be even and satisfy \(v_3(t)\equiv1\pmod3\), by LTE. If ANY of these necessary conditions fails, the nonzero-quotient bound is uniform for growing t and \(h\le p\):
\[
 p^4\ll h^3 2^{n+t}
\]
provided \(p\) exceeds a sufficiently large absolute multiple of \(2^t\), which ensures \(|R(p)|\ll2^t p^3\le p^4/2\). For instance a prime row gap t not divisible by 3 rules out the exact branch. Pair separation at fixed t then forces \(h\gg_t p^{4/3}/2^{n/3}\) once p and p+h are both such square witnesses. There is no implication for one isolated witness.


### A normalized packet gap with no exceptional exact branch

If \(n\ge3\) and \(n+t\) are odd with even \(t>0\), put \(a=2^{t/2}\) and use the normalized gap \(h=q-ap\), which is odd and hence nonzero. Assume \(q\asymp ap\), \(|h|\ll ap\), and \(p\) exceeds a sufficiently large constant times \(2^{3t/2}\), with constants on comparability fixed. Use the same cubic interpolation at nodes 0 and \(-h\) but evaluate at \(ap\) instead of p, since \(ap+h=q\). The congruences are still modulo \(p^2,q^2\). The exact branch, after dividing by \(2^t=a^2\), becomes
\[
 h^3 2^n=s\,[h^3+(1-2^t)p^2(3h+2ap)].
\]
The bracket is \(4\bmod8\): if \(t\ge4\), it reduces to \(h^3+3h\equiv4h\); if \(t=2\), use \(a=2\) and \(p,h\) odd to get \(h^3-9h-12p\equiv4\bmod8\). Since s is odd and \(n\ge3\), equality is impossible for all these normalized prime packets. The remainder polynomial has size \(O(2^t(ap)^3)\), which is less than \(p^2q^2/2\) under the stated size assumption. Consequently \(p^2q^2\ll |h|^3 2^{n+t}\), and comparison \(q\asymp ap\) cancels the added power \(2^t\), leaving
\[
 p^4\ll |q-2^{t/2}p|^3\,2^n .
\]
This is a bound for the proximity of two normalized square witnesses, not a bound on the number of isolated witnesses.

### Any number of normalized witnesses: the same modulo-eight obstruction

Let \(0=r_0<r_1<\cdots<r_{J-1}\) with \(J\ge2\), \(a_i=2^{r_i}\), \(q_0=p\), and let \(q_i=a_ip+h_i\) be distinct odd primes for \(i>0\). Put \(h_0=0\). Assume actual contacts \(q_i^2\mid 2^{n+2r_i}-s\). At the rational nodes \(x_i=-h_i/a_i\), prescribe \(F(x_i)=\beta_i=s/a_i^2\) and \(F'(x_i)=0\). Then
\[
 F(p)\equiv4\bmod8
\]
in the 2-adic integers, regardless of the odd gaps \(h_i\). In particular \(F(p)\ne2^n\) for \(n\ge3\).

To prove it, put \(\ell_i(Y)=\prod_{j\ne i}(Y-x_j)/(x_i-x_j)\). The Hermite summand is \(\beta_i[1-2(Y-x_i)\ell_i'(x_i)]\ell_i(Y)^2\), with \(\ell_i'(x_i)=\sum_{j\ne i}(x_i-x_j)^{-1}\). For \(i\ge1\), \(v_2(p-x_i)=-r_i\), and \(v_2(x_i-x_j)=-\max(r_i,r_j)\) at distinct indices. Thus the bracket is odd, and the entire \(i\)-th summand at \(Y=p\) has valuation
\[
 2\left((i-1)r_i-\sum_{j<i}r_j\right)\quad (i\ge1).
\]
The \(i=0\) square is an odd square, so it is 1 modulo 8; adding the nodes \(j\ge2\) changes its bracket by a multiple of 8 because \(r_j\ge2\). For \(i=1\), each additional factor in \(\ell_1(p)\) is an odd unit, so its square again has no effect modulo 8. The change to its bracket is divisible by 8 unless \(r_2-r_1=1\), when the \(j=2\) term changes the whole summand by \(4\bmod8\). In that case the \(i=2\) summand has valuation exactly 2, cancelling this change modulo 8. Otherwise it vanishes modulo 8. All \(i\ge3\) have valuation at least 6. Hence the total is the two-node value modulo 8, already shown to be 4.

For example fix the \(r_i\) and an odd integer gap shape \(b_i\) for \(i>0\), and set \(h_i=L b_i\) for odd \(1\le L\le p\). The Hermite polynomial is \(F_0(Y/L)\) for fixed \(F_0\); write \(m=\deg F_0\le2J-1\), and take \(E=L^m E_0\) clearing denominators. Taylor expansion at each rational node is valid modulo \(q_i^2\) because its denominator is a power of 2 and \(p-x_i=q_i/a_i\). The integer \(E(2^n-F(p))\) is therefore a nonzero multiple of \(\prod_i q_i^2\). As \(|EF(p)|\ll_{\mathbf r,\mathbf b}p^m\), whenever \(q_i\asymp a_i p\) this gives \(p^{2J}\ll_{\mathbf r,\mathbf b}L^m2^n\) for all large \(p\), without any exceptional equality branch.

### Clearing only the odd denominator

The normalized congruence is stronger than the estimate obtained by multiplying through by \(2^t\). In the two-row case it is directly
\[
 h^3 2^n\equiv s\,[h^3+(1-a^2)p^2(3h+2ap)]\pmod{p^2q^2}.
\]
Here division by \(a^2\) is valid at the odd modulus (both sides before division are divisible by \(a^2\)). The bracket is still \(4\bmod8\). Under \(q\asymp ap\) and \(|h|\ll ap\), the right side is \(O(a^3p^3)\). A sufficiently large absolute ratio \(p/a\) now suffices to absorb it in \(p^2q^2\), giving
\[
 a^2 p^4\ll |q-ap|^3\,2^n.
\]

There is also an arbitrary-shape bound for fixed \(\mathbf r\), with no proportional-gap assumption. Put \(\Delta_{ij}=a_iq_j-a_jq_i\), and let \(H=\max_{i<j}|\operatorname{oddpart}\Delta_{ij}|\). The differences are nonzero since the \(r_i\) are distinct and the \(q_i\) odd. The Hermite expression at \(Y=p\) is
\[
 F(p)=s\sum_i a_i^{2J-4}
       \frac{\prod_{j\ne i}q_j^2}{\prod_{j\ne i}\Delta_{ij}^2}
       \left(1-2q_i\sum_{j\ne i}\frac{a_j}{\Delta_{ij}}\right).
\]
Thus \(E=\prod_{i<j}|\operatorname{oddpart}\Delta_{ij}|^3\) clears all odd denominators of \(F\); since \(F(p)\) is 2-integral by the mod-eight argument, \(EF(p)\in\mathbb Z\). The congruences follow first using a full integer denominator before dividing out powers of two, which are units modulo the prime-square product. So \(E(2^n-F(p))\) is a nonzero multiple of that product.

Write \(N=3\binom J2\), assume \(q_i\asymp p\) with constants allowed to depend on \(\mathbf r\), and take \(H\le p\). In each term, cancelling odd denominators against \(E\) before taking absolute values gives
\[
 |EF(p)|\ll_{\mathbf r,J}
 p^{2J-2}H^{N-2J+2}+p^{2J-1}H^{N-2J+1}
 \ll_{\mathbf r,J}p^{2J-1}H^{N-2J+1}.
\]
Therefore if \(H^{N-2J+1}=o(p)\), then
\(p^{2J}\ll_{\mathbf r,J} H^N2^n\). For a triple this works for \(H=o(p^{1/4})\) and gives \(p^6\ll H^9 2^n\). This still requires multiple actual witnesses: it supplies no constraint on an isolated prime square.

## Higher prime powers: a universal normalized obstruction

Let \(0=r_0<r_1<\cdots<r_{J-1}\), \(J\ge2\), \(a_i=2^{r_i}\), and let \(q_i\) be distinct odd primes with \(q_0=p\). Fix an integer \(e\ge2\) and signs \(s_i\in\{s,-s\}\) for a fixed odd integer \(s\). Assume the actual contacts
\[
             q_i^e\mid 2^{n+e r_i}-s_i.
\]
Let \(x_i=p-q_i/a_i\), and let \(F\) be the degree-\(\le eJ-1\) Hermite interpolant with value \(s_i/a_i^e\) at \(x_i\) and zero derivatives of orders \(1,\ldots,e-1\) there. Then \(F(p)\) is 2-integral and has valuation at most 2, without any size or proximity hypothesis on the primes. More precisely, for \(e\) not a power of two it is odd; for a power of two \(e\ge2\) it has valuation 2 when \(s_0=s_1\) and valuation 1 when \(s_0=-s_1\).

Here is the argument for \(e\ge3\). Write \(\ell_i(Y)=\prod_{j\ne i}(Y-x_j)/(x_i-x_j)\). Its cardinal Hermite polynomial is \(\ell_i(Y)^e\) times the Taylor polynomial of \(\ell_i(Y)^{-e}\) about \(x_i\), truncated at degree \(e-1\). To evaluate the Taylor part at \(p\), set \(z_{ij}=(p-x_i)/(x_i-x_j)\). It is the total-degree-\((e-1)\) truncation of \(\prod_{j\ne i}(1+z_{ij})^{-e}\). Each \(z_{ij}\) is a unit at 2 for \(j<i\), and has valuation \(r_j-r_i>0\) for \(j>i\). The scaled prefactor \(a_i^{-e}\ell_i(p)^e\) has valuation zero for \(i=0,1\), and for \(i\ge2\) it has valuation
\[
                     e\sum_{0<j<i}(r_i-r_j)\ge e .
\]
Thus modulo 2 only the terms \(i=0,1\) matter. The former is \(s_0\); the latter is \(s_1\binom{2e-1}{e-1}\) by summing the single surviving binomial series for \(j=0\). This binomial coefficient is odd precisely when \(e\) is a power of two, by the no-carry criterion for binomial coefficients modulo 2.

Now suppose \(e=2^u\) with \(u\ge2\). For \(1\le k<e\),
\[
 v_2\binom{e+k-1}{k}=u-v_2(k),
 \qquad
 u-v_2(k)+k\ge3.
\]
The first identity follows from the product with leading factor \(e/k\), since \(1+e/j\) is odd for \(j<e\). So in either term \(i=0,1\), each positive Taylor power of a later-node variable vanishes modulo 8. The scaled prefactor is an odd unit to the power \(e\), hence 1 modulo 8. For the sole earlier variable in the \(i=1\) term, an odd factor to an even exponent is 1 modulo 8; the only odd exponents have binomial coefficient divisible by 4. Hence its odd argument has no effect modulo 8. Finally
\[
 \binom{2e-1}{e-1}=\prod_{k=1}^{e-1}(1+e/k)
                  \equiv 5\cdot3\cdot5\equiv3\pmod8,
\]
as only \(k=e/4,e/2,3e/4\) matter. Therefore \(F(p)\equiv s_0+3s_1\bmod8\). When \(e=2\), the earlier quadratic-cardinal calculation gives the same valuation conclusion: the first two contributions for the two-node packet are \(s_0+3s_1\) if \(r_1\ge2\), or \(5s_0+7s_1\) if \(r_1=1\), modulo 8. The possible correction by node 2 cancels the (i=1) correction just as in the preceding square calculation because every \(s_i\) is odd. In both cases \(F(p)\ne2^n\) for \(n\ge3\).

### Consequences for actual witness separation

Put \(\Delta_{ij}=a_iq_j-a_jq_i\),
\[
 H=\max_{i<j}|\operatorname{oddpart}\Delta_{ij}|,\quad
 N=(2e-1)\binom J2,\quad B=\prod_{i<j}|\operatorname{oddpart}\Delta_{ij}|^{2e-1}.
\]
The Hermite polynomials have odd denominators dividing \(B\), since
\[
 \ell_i(p)=a_i^{J-1}\prod_{j\ne i}q_j/\Delta_{ij},
 \qquad z_{ij}=a_jq_i/\Delta_{ij},
\]
and any one node difference enters with exponent at most \(2e-1\). The same denominator bound follows for the whole interpolant from its cardinal formula. The exact nonzero integer \(B(2^n-F(p))\) is divisible by \(\prod q_i^e\): the Hermite Taylor congruence holds after clearing all denominators, and division back by powers of 2 is legitimate. For fixed \(\mathbf r,e,J\), with \(q_i\asymp p\) and \(H\le p\), termwise cancellation against \(B\) gives
\[
 |BF(p)|\ll_{s,\mathbf r,e,J} p^{eJ-1}H^{N-eJ+1}.
\]
Indeed a Taylor monomial of degree \(k\le e-1\) contributes at most a constant times \(p^{e(J-1)+k}H^{N-e(J-1)-k}\). In particular if \(H^{N-eJ+1}=o(p)\), then
\[
                  p^{eJ}\ll_{s,\mathbf r,e,J} H^N2^n.
\]
For two primes this even tracks growing \(a=2^{r_1}\): if \(q_1\asymp ap\) and \(p\) exceeds a sufficiently large constant times \(a^{e-1}\), then
\[
                   a^e p^{2e}\ll_{s,e}|q_1-ap|^{2e-1}\,2^n.
\]
In this case the odd denominator is \(|q_1-ap|^{2e-1}\) and the same cardinal formula bounds \(|BF(p)|\) by \(O_{s,e}((ap)^{2e-1})\). These bounds separate clustered high-multiplicity witnesses at their natural scales; they make no assertion about a singleton.
