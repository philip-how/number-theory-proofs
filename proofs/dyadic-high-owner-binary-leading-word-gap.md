# Binary leading-word and high 2-primary-index restrictions at actual isolated power owners

*AI-assisted unconditional partial result, 27 December 2026. No priority claim.* The restriction applies directly to an actual prime $p$ with $p^e\mid2^n+1$, for $e\ge2$, without hypotheses on the other factors or any model of the cofactor. It excludes growing binary neighborhoods at high owner heights and, in particular, a large power of two in $p-1$ or $p+1$. It does not exclude unrestricted isolated owners.

## 1. An exact arithmetic exclusion

Let $n,h,e$ be positive integers with $e\ge2,\ h\ge1,\ n\ge eh$. Write
$$
B=2^h,\quad m=n-eh=kh+b,\quad k\ge0,\quad 0\le b<h,\qquad
D=\binom{e+k-1}{k},\quad D_1=\binom{e+k}{k+1}.
$$
Let $p=aB+v$ be an odd prime, with odd positive integer $a<p$ and nonzero integer $v$. If
$$
\frac{|v|}{aB}\le\frac1{4(e+k+1)},\qquad
4D_1 2^{b-h}|v|^{k+1}<a,\qquad
4a^k 2^{-eh}<1,
\tag{1}
$$
and
$$
2^h>D^{e+k}+D,
\tag{2}
$$
then
$$
\boxed{p^e\nmid2^n+1.}
$$

**Proof.** Assume $Q=(2^n+1)/p^e\in\mathbf Z_{>0}$. Put $z=v/(aB)$, $J=a^{e+k}$, and use the integer truncated polynomial
$$
Q_*=\sum_{j=0}^k(-1)^j\binom{e+j-1}{j} a^{k-j}2^{m-jh}v^j .
$$
All exponents in this expression are nonnegative. Taylor's theorem for $(1+z)^{-e}$ at zero bounds the remainder after degree k by
$$
D_1 |z|^{k+1}(1-|z|)^{-(e+k+1)}<2D_1|z|^{k+1}
$$
under the first condition of (1). The factor bound follows, for $N=e+k+1$, from $\log(1/(1-|z|))\le |z|/(1-|z|)$ and $|z|\le1/(4N)$. Since
$$
JQ=a^k2^m(1+z)^{-e}+a^k2^{-eh}(1+z)^{-e},
$$
the second term has absolute value $<2a^k2^{-eh}$; the error in replacing the first term by $Q_*$ is $<2D_1 2^{b-h}|v|^{k+1}/a$. The two remaining inequalities of (1) make their sum less than one. Since $JQ$ and $Q_*$ are integers, we have the equality $JQ=Q_*$.

Multiply by $p^e$. The formal truncated series identity
$$
(1+z)^e\sum_{j=0}^k(-1)^j\binom{e+j-1}{j}z^j
 =1+\sum_{\ell=k+1}^{e+k} c_\ell z^\ell,\qquad c_\ell\in\mathbf Z
$$
is exact. Hence $p^e Q_*-J2^n$ is an integer linear combination of the monomials
$$
a^{e+k-\ell}2^{n-\ell h}v^\ell
\qquad(k+1\le\ell\le e+k),
$$
all of which have nonnegative exponents of $a$ and 2. But $p^eQ_*=J(2^n+1)$, so $v^{k+1}\mid J$. Because $p$ is prime and $1\le a<p$, $\gcd(a,v)=\gcd(a,p)=1$. Thus $|v|=1$.

If $a>1$, reducing $JQ=Q_*$ modulo a leaves only the last term of $Q_*$; the factors $2^b,v^k$ are units modulo the odd integer a. Consequently $a\mid D$. The same bound $a\le D$ is trivial for $a=1$. Reducing the product equality modulo $B=2^h$ leaves only the same final term of $Q_*$, since all other terms are divisible by $2^{h+b}$; $p^e\equiv v^e\bmod B$ and $2^n\equiv0\bmod B$. Therefore
$$
a^{e+k}\equiv (-1)^k D\,2^b v^{e+k}\pmod {2^h}.
\tag{3}
$$
If $b>0$ the parity is impossible. If $b=0$, we have $|v|=1$, $a\le D$, and (2), so (3) forces equality over the integers:
$$
a^{e+k}=(-1)^k D v^{e+k}.
$$
For $k\ge1$ and $e\ge2$, the binomial coefficient satisfies $1<D<2^{e+k}$; the left side either equals 1 if $a=1$, or is at least $2^{e+k}$, contradicting equality. For $k=0$, $D=1$ and hence $a=1$; with $b=0$ this forces $m=0,\ n=eh$, and $JQ_*=Q=1$. The resulting $p^e=2^{eh}+1$ with $p=2^h\pm1$ is impossible: the minus choice is below $2^{eh}$, and the plus choice exceeds $2^{eh}+1$ for $h\ge1,e\ge2$. This treats all cases, including $v=\pm1$ at the exact resonance. $\square$

### Concrete owner-height ranges

For fixed $e\ge2,k\ge0$, consider $h\to\infty$ and $e+k\le n/h<e+k+1$ (so $k$ is the above integer). Fix $\rho\ge0$ with $k\rho<e$, allowing arbitrary $\rho$ for $k=0$. Then every odd prime with $p^e\mid2^n+1$ avoids all binary leading prefixes $a$ with $1\le a\le2^{\rho h}$ odd at distances
$$
0<|p-a2^h|\le c_{e,k} a^{1/(k+1)}2^{(h-b)/(k+1)}
$$
for a sufficiently small fixed positive constant $c_{e,k}$. Indeed the right side is at most $c_{e,k} aB$; choose $c_{e,k}\le1/(4(e+k+1))$ and $4D_1c_{e,k}^{k+1}<1$. The third inequality of (1) follows for large h from $k\rho<e$, and (2) follows because e and k are fixed. The closeness also implies $a<p$ for $h\ge2$. If $n/h\le e+k+1-\eta$ for fixed $0<\eta<1$, the excluded radius is at least a constant times $2^{\eta h/(k+1)}$. For example at square depth $e=2$ and $4\le n/h\le5-\eta$ (the high-owner range accessible in the Aurifeuillian rows), the exponent is $\eta h/3$, with a potentially growing leading word. Nothing is assumed about the other primes in the quotient. The binomial theorem conditions (1)–(2) remain exact for growing k as well.

## 2. A high 2-primary residual-index bound with no leading-word assumption

Fix an integer $e\ge2$. For all sufficiently large n, if an odd prime p satisfies $p^e\mid2^n+1$, and if $L=\log_2 p$ obeys
$$
L^2\ge100e\,n\log_2(2n),
\tag{4}
$$
then
$$
\boxed{\ \max\{\nu_2(p-1),\nu_2(p+1)\}
 <\frac{nL}{n+eL}+2\ } .
\tag{5}
$$
In particular this concerns superpolynomial and exponential prime heights. It improves on the trivial 2-adic bound by a gap of order $eL^2/(n+eL)$, irrespective of all other factors.

**Proof.** Let $h=\nu_2(p-v)$ for either $v=1$ or $v=-1$, so $p=a2^h+v$ with odd positive integer a, and suppose $h\ge h_0+2$ for $h_0=nL/(n+eL)$. We have $eL\le n+\log_2(1+2^{-n})\le n+1$. Also $h\le\log_2(p+1)\le L+1$. For large p one has $n\ge eh$: indeed $L\ge h+\log_2(1-2^{-h})=h-o(1)$, and $eL\le n+o(1)$ forces the integer $eh\le n$ for sufficiently large h. Thus all the parameters of §1 are available. We have $h\ge L/3$, because $n+eL\le2n+1\le3n$, and $k+e\le n/h\le3n/L$. Also $a<p$ and $|v|/(aB)=1/(p-v)\le1/[4(e+k+1)]$ for sufficiently large n, since (4) gives $L\gg_e\log n$.

Use $\log_2 a\le L-h+2/p$. Then
$$
eh-k\log_2a
\ \ge\ n+eL-\frac{nL}{h}-\frac{2(n/h-e)}p
\ =\ (n+eL)\frac{h-h_0}{h}-o(1)
\ \ge\ \frac{2(n+eL)}{L+1}-o(1)>2 .
$$
The error tends to zero by (4), and the positive lower bound follows from $n\ge eL-1$, $e\ge2$, and $L\to\infty$. This proves the third inequality of (1).

For the middle inequality of (1), suppose instead it fails (recall $|v|=1$). Write $t=h-b\in[1,h]$. Then $4D_1 2^{-t}\ge a$, so $a\le4D_1$ and $t\le\log_2(4D_1/a)$. On the other hand $n+t=(e+k+1)h$ and $a2^h\equiv-v\bmod p$ show
$$
a^{e+k+1}2^t\equiv-(-v)^{e+k+1}\pmod p
$$
because $2^n\equiv-1\pmod p$. This positive integer is at least 2, so the congruence to $+1$ or $-1$ forces it to be at least $p-1$. Therefore
$$
L-1\le t+(e+k+1)\log_2a
 \le(e+k+1)\log_2(4D_1).
$$
But $D_1=\binom{e+k}{e-1}\le(e+k)^{e-1}$ and $e+k\le3n/L$. For all sufficiently large n, $n/L\ge1$ and $\log_2(e+k)\le2\log_2(2n)$, so the right side is at most
$$
(4n/L)\,2e\log_2(2n)\le0.08L
$$
by (4), contradiction. This proves the middle inequality of (1).

Finally $D\le(e+k)^{e-1}$, so
$$
\log_2(D^{e+k}+D)\le1+(e+k)(e-1)\log_2(e+k)
\le1+6(e-1)n\log_2(2n)/L
\le1+0.06L<h
$$
for sufficiently large n, using $h\ge L/3$. This is (2). All hypotheses of §1 now hold, contradicting the actual power divisor. Thus (5) follows.

### Consequence for true primitive Wieferich owners

If additionally $p$ has exact order $2n$ modulo p, its true residual index is $I=(p-1)/(2n)$. For p in (4) satisfying $p^e\mid2^n+1$, its odd part $\operatorname{odd}(I)$ satisfies
$$
\operatorname{odd}(I)=\frac{p-1}{2^{\nu_2(p-1)}\operatorname{odd}(2n)}
>\frac{2^{\,eL^2/(n+eL)}}{16n}.
\tag{6}
$$
Indeed $p-1>p/2$, $\operatorname{odd}(2n)\le2n$, and (5) gives the exponent. This is an unconditional lower bound on the odd part of the true residual index, even when the owner is of very large prime height. For example if $L/n\to c>0$, it gives
$\operatorname{odd}(I)>p^{ec/(1+ec)-o(1)}$; at lower heights (4) it still forces the logarithmic separation $L-\nu_2(p-1)>eL^2/(n+eL)-2$. It does not prevent an owner whose odd index part is large. Neither the binary gap nor the 2-primary bound implies unrestricted squarefree infinitude.

## Appendix I: all fixed odd shifts

The exact exclusion extends to any fixed nonzero odd integer $c$, replacing $2^n+1$ by $2^n+c$. Retain $e,h,a,v,B,m,k,b,D,D_1,J$ and all their hypotheses in §1, but replace the third inequality of (1) and the combinatorial condition (2) by
$$
4|c|a^k2^{-eh}<1,\qquad
2^h>(D+|c|+e+2)^{e+k+2}.
\tag{7}
$$
Then $p^e\nmid2^n+c$.

Indeed with $Q=(2^n+c)/p^e$ the same Taylor estimate applies, now with second term $c a^k2^{-eh}(1+z)^{-e}$. It gives $JQ=Q_*$ exactly as before. The formal binomial cancellation implies $v^{k+1}\mid cJ$; using $\gcd(a,v)=1$ we infer $v^{k+1}\mid c$, so $|v|\le|c|$. Reduction modulo a still gives $a\mid D$ by coprimality (trivial when $a=1$). Reduction modulo $2^h$ now gives
$$
c a^{e+k}\equiv(-1)^k D2^b v^{e+k}\pmod{2^h}.
$$
Parity forces $b=0$ since $a,c,v$ are odd. By (7), $a\le D$ and $|v|\le|c|$, the congruence lifts to the exact equality $c a^{e+k}=(-1)^k D v^{e+k}$: the absolute difference is less than the modulus.

Since $b=0$, $n=(e+k)h$, reduction of $p=a2^h+v$ and $p\mid2^n+c$ modulo p gives $c a^{e+k}\equiv-(-v)^{e+k}\pmod p$. This too lifts to an exact equality by (7), since $p\ge2^h-|c|$ and the two terms have sum of magnitudes at most $|c|D^{e+k}+|c|^{e+k}$, less than p. Comparing the two equalities and dividing by $v^{e+k}\ne0$ yields $D=(-1)^{e+1}$. Thus e is odd and $D=1$, which forces $k=0,a=1,n=eh$; the relation becomes $c=v^e$. But
$$
2^n+c=(p-v)^e+v^e\equiv e p(-v)^{e-1}\pmod {p^2},
$$
since e is odd. It has p-adic valuation exactly one because $p>e|v|$ by (7), contradicting the assumed exponent $e\ge2$. This proves the odd-shift extension.

The high 2-primary bound likewise extends. Fix $c\ne0$ odd and $e\ge2$. For sufficiently large n (depending on $c,e$), every actual prime $p^e\mid2^n+c$ satisfying (4) obeys
$$
\max\{\nu_2(p-1),\nu_2(p+1)\}<
\frac{nL}{n+eL}+C_c,\qquad C_c=2+\lceil\log_2(4|c|)\rceil .
$$
The proof of §2 remains unchanged in structure. For explicit verification suppose $h\ge h_0+C_c$ and $p=a2^h+v,\ v=\pm1$. For large n, $eL\le n+o(1)$ exactly as before (use $2^n+|c|$), $eh\le n,\ h\ge L/3$, and $e+k\le3n/L$. The added-term gap in that proof is at least $C_c(n+eL)/(L+1)-o(1)>\log_2(4|c|)$, so the first inequality in (7) holds. Failure of the Taylor tail inequality gives the same bounds on $a,t$, and the modular relation now gives $c a^{e+k+1}2^t\equiv-(-v)^{e+k+1}\pmod p$. Its magnitude is at least 2, so $|c|a^{e+k+1}2^t\ge p-1$. Consequently $L-1\le\log_2|c|+0.08L$, impossible for large n, using the same bound (4). Finally, with $T=D+|c|+e+2$, for fixed $c,e$ and sufficiently large n we have $\log_2 T\le2e\log_2(2n)$, from $D\le(e+k)^{e-1}$ and $e+k\le3n/L$. Hence $(e+k+2)\log_2 T\le10e n\log_2(2n)/L\le0.1L<h$. This proves the second inequality in (7) and the asserted contradiction. No multiplicative-order assumption is needed for the 2-adic conclusion. The all-owner shift statement, like §2, leaves the generic odd component of the owner unrestricted.

## Appendix II: a resonance-independent gap using the full actual power divisor

The leading-word radius in §1 depends on the remainder $b=n-eh-kh$ and can become weak near the upper resonance $b=h-1$. Using the full $p^e$ divisibility gives a second, independent lower bound which removes this issue. We state it for arbitrary fixed odd $c\ne0$; for $c=1$ the hypotheses of §1 can also be used in the Taylor equality step.

Use the same parameters as in §1 and put $s=e+k+1,\ t=h-b$. Assume $a<p$ odd, $v\ne0$, the first inequality of (1), and (7), so in particular $|v|<p$. Assume also
$$
p>|c|(4D_1|c|)^s+|c|^s .
\tag{8}
$$
Then an actual owner $p^e\mid2^n+c$ necessarily has
$$
\boxed{\
 |v|\ \ge\ \min\left\{
 \left(\frac{p^e}{8|c|D_1 a^{e+k}}\right)^{1/(k+1)},
 \left(\frac{p}{2^{s+1}}\right)^{1/(k+2)}
 \right\}.\
 }
\tag{9}
$$

**Proof.** For an actual owner the middle inequality of (1) must fail, by Appendix I. Hence
$$
a2^t\le4D_1|v|^{k+1}.
\tag{10}
$$
Since $n+t=sh$, $a2^h=p-v$, and $2^n\equiv-c\pmod{p^e}$, the integer
$$
Z=c a^s2^t+\sum_{j=0}^{e-1}\binom{s}{j}p^j(-v)^{s-j}
$$
is divisible by $p^e$ (expand $(p-v)^s$, discarding powers $p^j$ with $j\ge e$). It is nonzero: if $Z=0$, the second summand is divisible by $v^{k+2}$, while $\gcd(v,2a)=1$ from the oddness of p and a and the primality of p with $a<p$. Thus $v^{k+2}\mid c$. In that situation $|v|\le|c|$, and (10) gives $a\le4D_1|c|$ and $a^s2^t\le(4D_1|c|)^s$. The ordinary-prime congruence $c a^s2^t+(-v)^s\equiv0\pmod p$ would then be impossible: this integer is nonzero by parity (its first term even, second odd) and has absolute value at most the right hand side of (8), smaller than p. This excludes $Z=0$.

Taking magnitudes in $p^e\mid Z$ and using (10) yields
$$
p^e\le |Z|
\le4|c|D_1a^{e+k}|v|^{k+1}+2^s p^{e-1}|v|^{k+2}.
$$
For the second term we use $|v|<p$, so every power $p^j|v|^{s-j}$ with $0\le j\le e-1$ is at most $p^{e-1}|v|^{s-e+1}=p^{e-1}|v|^{k+2}$, and the sum of binomial coefficients is at most $2^s$. At least one of these two bounds is at least $p^e/2$, giving (9). No sign assumption on c or v is used.

For example fix $e\ge2,k\ge0,c\ne0$ odd, and let $e+k\le n/h<e+k+1$ with $h\to\infty$. If $p=a2^h+v$ with odd leading prefix satisfying $a=p^{o(1)}$ and the indicated Taylor relative-neighborhood condition, then (7)–(8) hold automatically. Equation (9) forces
$$
|p-a2^h|\ge C_{e,k,c}\,p^{1/(k+2)}
$$
eventually, with a positive constant depending only on those fixed parameters: the first candidate exponent in (9) is $e/(k+1)-o(1)>1/(k+2)$, and the second is the stated power times a constant. More generally (9) remains an explicit inequality for growing k and moving a whenever its displayed hypotheses hold. Unlike the first radius in §1 it has no dependence on the remainder b, so it applies even arbitrarily close to an integer resonance of $n/h$. These are restrictions on actual owner heights and binary structure, including arbitrary cofactor support and all fixed odd shifts, not a proof that all owners satisfy a forbidden neighborhood.

## Appendix III: rational binary anchors

The same argument works uniformly for rational leading words, so it is not restricted to the integer grid \(p\approx a2^h\). Fix an odd nonzero shift \(c\). Keep \(n,h,e,B,k,b,D,D_1,s,t,M=e+k\) as in the preceding sections, with \(s=M+1,\ t=h-b\). Let \(a,d\) be coprime positive odd integers less than the odd prime \(p\), and write
\[
 dp=aB+v,\qquad v\ne0.
\]
In particular \(v\) is odd, \(\gcd(v,ad)=1\), and suppose
\[
 \frac{|v|}{aB}\le\frac1{4s},\qquad
 4|c|d^e a^k2^{-eh}<1,\qquad
 B>d(D+|c|+e+2)^{M+2}.                                  \tag{11}
\]
Then any actual owner \(p^e\mid2^n+c\) must satisfy
\[
 a2^t\le 4D_1d^e|v|^{k+1}.                              \tag{12}
\]
Even without the last condition of (11), if \(a>D\) the first two conditions suffice for (12).

To prove this, suppose (12) fails. The two Taylor error terms in §1 acquire the common factor \(d^e\). With \(J=a^M\), the same strict error bound gives the integer equality \(JQ=d^eQ_*\). Multiplying by \((aB+v)^e\) and canceling \(d^e\) gives exactly
\[
 (aB+v)^e Q_* = J(2^n+c).
\]
The polynomial cancellation in §1 therefore gives \(v^{k+1}\mid cJ\), and coprimality gives \(v^{k+1}\mid c\). Reducing \(JQ=d^eQ_*\) modulo \(a\) gives \(a\mid D\), since \(d, v,2\) are units modulo \(a\). This already contradicts \(a>D\). As before the displayed product equality modulo \(B\) gives
\[
 c a^M\equiv (-1)^kD 2^b v^M\pmod B.
\]
Parity forces \(b=0\), and the last condition of (11) lifts this to equality in the integers. Since \(p\mid2^n+c\) and \(aB\equiv-v\pmod p\), we also have \(ca^M\equiv-(-v)^M\pmod p\). Here \(|v|\le |c|\), \(a\le D\), and \(p\ge(B-|c|)/d>|c|D^M+|c|^M\) by (11), so the second congruence lifts exactly too. Thus \(D=(-1)^{e+1}\), which is impossible except \(e\) odd, \(k=0\), \(a=1\), \(n=eh\), \(c=v^e\). In that exceptional algebraic case,
\[
 2^n+c=(dp-v)^e+v^e\equiv e d p(-v)^{e-1}\pmod{p^2}.
\]
Its valuation is one since \(d<p\), \(p>e|v|\) by (11), and \(p\nmid v\). This contradiction proves (12).

There is again a resonance-independent gap. In addition to (11) assume
\[
 p>|c|(4D_1d^e|c|)^s+|c|^s.                             \tag{13}
\]
Then
\[
 |dp-a2^h|\ge \min\left\{
 \left(\frac{p^e}{8|c|D_1d^e a^M}\right)^{1/(k+1)},
 \left(\frac{p}{2^{s+1}d^{e-1}}\right)^{1/(k+2)}
 \right\}.                                               \tag{14}
\]
Indeed the integer
\[
 Z=ca^s2^t+\sum_{j=0}^{e-1}\binom{s}{j}(dp)^j(-v)^{s-j}
\]
is zero modulo \(p^e\). If \(Z=0\) then \(v^{k+2}\mid c\) by coprimality. By (12), \(a2^t\le4D_1d^e|c|\), hence \(a^s2^t\le(4D_1d^e|c|)^s\). The first-power congruence \(ca^s2^t+(-v)^s\equiv0\pmod p\) contradicts (13), since the sum is odd, nonzero and of absolute value less than \(p\). Thus \(|Z|\ge p^e\). The first Taylor condition ensures \(|v|<dp\), so each monomial in the sum has absolute value at most \((dp)^{e-1}|v|^{k+2}\) apart from its binomial coefficient. By (12),
\[
 p^e\le 4|c|D_1d^e a^M |v|^{k+1}
              +2^s (dp)^{e-1}|v|^{k+2}.
\]
At least one summand is at least \(p^e/2\), giving (14).

For example, for fixed \(e,k,c\), suppose \(e+k\le n/h<e+k+1\) and \(h\to\infty\), and let the odd coprime rational anchor \(a/d\) have \(a,d=p^{o(1)}\). At primes satisfying the indicated relative-neighborhood condition, \(h=(1+o(1))\log_2p\), so (11), (13) hold eventually. Dividing (14) by \(d\) yields
\[
 \left|p-\frac ad 2^h\right|\ge p^{1/(k+2)-o(1)} .
\]
For fixed \(a,d\) the right-hand side can be replaced by a positive constant depending on \(e,k,c,a,d\) times \(p^{1/(k+2)}\). This is a direct unconditional restriction on the actual prime-power owner, with unrestricted quotient. It does not imply that every owner is close to a rational binary anchor of small numerator and denominator.

