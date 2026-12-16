# Jacobi-sum tests at cubic, quartic, sextic, and eighth factorial indices

For a prime $p\equiv1\bmod d$, consider the two indices $m=(p-1)/d$ and $n=(d-1)(p-1)/d$, related by $m+n=p-1$. An ordinary hit at an index means that its factorial is $1$ or $-1$ modulo $p$; a square hit uses the same sign modulo $p^2$.

- For $d=4$, neither exact index has an ordinary hit for any prime $p>5$. In growing windows around the exact indices there are pointwise exclusions, apart from one specified offset and prime form on each side. Those two exceptional offsets cannot both have square hits.
- For $d=3$, any ordinary hit forces the trace of a cubic Jacobi sum to be one; in particular the possible primes are $O(\sqrt X)$ up to $X$. The only possible factorial signs are $+1$ at $m$ and $-1$ at $n$. The two indices cannot both have square hits.
- For $d=6$, ordinary hits are again confined to $O(\sqrt X)$ primes up to $X$, and the two indices cannot both have square hits. If $p\equiv13\bmod24$ neither exact index has an ordinary hit.
- For $d=8$, simultaneous hits near the two upper indices are excluded in growing offset windows. The exact three-eighths and five-eighths indices have only $X^{1/4+o(1)}$ possible hit primes up to $X$.

These are results about fixed rational indices and their neighbors, not a general exclusion of singleton square witnesses. Wilson reflects ordinary signed hits to the complementary index.

## The ordinary cubic and quartic tests

Write $\omega$ for the Teichmüller character at a chosen prime above $p$. If $\psi=\omega^{-(p-1)/d}$ for $d=3,4$, its Jacobi sum $J=J(\psi,\psi)$ has norm $p$ in the corresponding quadratic field. This follows from $g(\psi)^2=Jg(\psi^2)$ and the absolute values $\sqrt p$ of the nontrivial Gauss sums. Reducing the character values at the chosen prime gives
$$
 J\equiv\sum_{t\in\mathbb F_p} t^{(d-1)m}(1-t)^{(d-1)m}\pmod p.
$$
There is only one term in the binomial expansion whose exponent is a positive multiple of $p-1$, namely the term with shift $m$.

For $d=3$, $m$ is even and the sum is $-\binom{2m}{m}\equiv-((2m)!)^3\bmod p$, using $m!(2m)!\equiv-1\bmod p$. Also $J\equiv-1\bmod3$ in $\mathbb Z[\zeta_3]$: expand each character value $\zeta_3^e$ modulo $(1-\zeta_3)^2$, and note that the product of the values $\psi(t(1-t))$ for $t\ne0,1$ is $1$, so the exponents sum to a multiple of three. If $n!\equiv\pm1$, the unit $J$ reduces to $\mp1$. Its conjugate then reduces to zero by the norm identity. The integer trace $T=J+\bar J$ satisfies $|T|\le2\sqrt p$ and reduces to that same sign; for $p\ge7$ it must be exactly that sign. Since $T\equiv1\bmod3$, only $T=1$ is possible. Writing $J=(T+B\sqrt{-3})/2$ gives $4p=T^2+3B^2$, with $3\mid B$ from $J\equiv-1\bmod3$. This proves the count and the ordinary signs.

For $d=4$, the reduction is $-(-1)^m\binom{3m}{m}=-\binom{2m}{m}\bmod p$, since the factors $2m+j$, $1\le j\le m$, reduce to the negatives of $2m+1-j$. Write $J=x+iy$, so $p=x^2+y^2$. This Jacobi sum is a unit at the chosen prime because the binomial coefficient is nonzero modulo $p$; hence it reduces to its trace $2x$. If $(m!)^4\equiv1$, Wilson gives $((2m)!)^2\equiv-1$, and consequently $4x^2\equiv-1\bmod p$. The integer $4x^2+1$ is $k p$ for $1\le k\le4$ and $k\equiv1\bmod4$, so $k=1$. It follows that $y^2-3x^2=1$ and
$$
 p=4x^2+1=\frac{(2|y|-1)(2|y|+1)}3.
$$
For $|y|>2$ this factors nontrivially even after dividing one factor by three, and $|y|\le2$ leaves only $p=5$. This proves the quartic exclusion.

## The square lift and the sextic test

Let $H_j=\sum_{i\le j}1/i\bmod p$ and $W_p=((p-1)!+1)/p\bmod p$. Morita's gamma function satisfies
$$
 \frac{\Gamma_p(j+1+tp)}{\Gamma_p(j+1)}
 \equiv1+tp(H_j-W_p)\pmod{p^2}
 \qquad(0\le j<p,\ t\in\mathbb Z_p).
 \tag{1}
$$
Indeed each full block of $p$ arguments contributes the same product as the first block modulo $p^2$, since $H_{p-1}=0\bmod p$. The Wilson contribution for starting at $1+tp$ is consequently $1-tp W_p$. The $j$ unit factors from the recurrence give $1+tpH_j$. This proves the formula for nonnegative integral $t$, and continuity extends it. At $j=n=(d-1)m$, the argument $1/d=n+1+pn/(1-p)$ allows $t\equiv n\bmod p$ in (1). At $j=m$, the argument $1-1/d$ likewise corresponds to $t\equiv m\bmod p$.

Use [Gross–Koblitz](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/gross_koblitz.pdf) with $\pi^{p-1}=-p$. For $d=3$ and $\psi=\omega^{-m}$, putting $U=\Gamma_p(1/3)$ gives $U=-g(\psi)/\pi^m$ and $U^3=J$, because $g(\psi)g(\psi^2)=p$. At a tame cubic hit the unit $J$ has trace one, so $J^2-J+p=0$ gives $J\equiv1-p\bmod p^2$. If the upper factorial is $-1$ even modulo $p^2$, (1) gives $U^3\equiv1-2p(H_n-W_p)$, requiring $H_n-W_p=1/2$. If the lower factorial is $+1$ even modulo $p^2$, the gamma reflection identity $\Gamma_p(1/3)\Gamma_p(2/3)=\pm1$ gives $J^{-1}\equiv1-p(H_m-W_p)$, requiring $H_m-W_p=-1$. As $H_m=H_n\bmod p$, the two requirements are incompatible.

For $d=6$, take $\chi=\omega^{-m}$, $\psi=\chi^2$, $\phi=\chi^3$, and $J=J(\psi,\psi)$ of trace $T$. Let $U=\Gamma_p(1/6)$ and $Q=g(\phi)/\pi^{3m}$. The [Hasse–Davenport duplication formula](https://mathweb.ucsd.edu/~revans/EG_Hiroshima.pdf) gives
$$
 g(\chi)g(\psi^{-1})=\overline\chi(4)g(\psi)g(\phi).
$$
Using $g(\psi)^3=pJ$ and $g(\psi)g(\psi^{-1})=p$, and noting $\overline\chi(4)^3=1$, we obtain $U^3=J^2Q^3$. As $Q^2=-\phi(-1)$ this says $U^6=-\phi(-1)J^4$. The unit $J$ reduces to $T$ modulo $p$. Thus an ordinary hit forces
$$
 T^4\equiv-\phi(-1)\pmod p,\qquad |T|\le2\sqrt p.
$$
For $X\le p\le2X$ there are $O(\sqrt X)$ possible traces. For each trace the nonzero integer $T^4\pm1$ has only $O(1)$ prime divisors $p\ge X$. If it vanishes, $T=\pm1$ and the quadratic norm equation again allows only $O(\sqrt X)$ primes. If $p\equiv13\bmod24$, the required fourth root of $-1$ is impossible.

It remains to check double square hits in the other two residue types:
- If $p\equiv7\bmod12$, then $\phi(-1)=-1$ and $T^4\equiv1$ implies $T^2\equiv1\bmod p$ (since $-1$ is not a square). As $T\equiv1\bmod3$, writing $T^2=1+kp$ with $0\le k\le3$ gives $k=0$ or $3$. The latter forces $(T-3B)(T+3B)=4$ upon using $4p=T^2+3B^2$, impossible for $p>1$. Thus $T=1$. Now $J\equiv1-p\bmod p^2$, so $U^6=J^4\equiv1-4p$. At an upper square hit (1) forces $H_n-W_p=4/5$ for $p>5$; a lower square hit uses the inverse sixth power and forces $H_m-W_p=-4$. This is incompatible since $p\nmid24$.
- If $p\equiv1\bmod24$ and both reflected factorials hit modulo $p^2$, Wilson reflection gives $H_n=W_p$. Thus $U^6\equiv1$, so $J^4\equiv-1\bmod p^2$. The norm polynomial $J^2-TJ+p=0$ gives $J\equiv T-p/T\bmod p^2$; here $T$ is a unit. Put $Z=T^2-2p$. We obtain $Z^2+1=c p^2$ for some $c\in\{1,2,3,4\}$, since $|Z|\le2p$. The neighboring-square difference excludes $c=1,4$, and reduction modulo three excludes $c=3$. If $c=2$, multiplying $Z+p\sqrt2$ by $1+\sqrt2$ shows
$$
 T^4-2(Z+p)^2=1.
$$
This last equation has no nontrivial integer solution: $T$ is odd and the two consecutive coprime integers $(T^2-1)/2,(T^2+1)/2$ have product $(Z+p)^2/2$, twice a square. The first is even and hence twice a square, so $T^2-1$ is a square, forcing $T^2=1$. This would give $p=1$, a contradiction.

## A prime cannot hit both the cubic and sextic indices

For $p\equiv1\bmod6$, the cubic and sextic ordinary hits are mutually exclusive. In fact, in the notation above put $V=\Gamma_p(1/3)$. The same Gauss sum duplication formula before taking powers gives the exact relation
$$
 U=\overline\chi(4)\,V^2Q.
$$
A cubic hit forces $V\equiv1\bmod p$ and $T=1$, as shown above. If $p\equiv1\bmod4$ then $Q^2=-1$; multiplying an element of order four by a cube root of unity cannot give $1$ or $-1$. If $p\equiv3\bmod4$, then $Q^2=1$. In that case a simultaneous sextic hit would require $\overline\chi(4)=1$, equivalently $\psi(2)=1$.

But pairing $t$ with $1-t$ in $J(\psi,\psi)$ shows $J\equiv\psi(1/4)=\psi(2)\pmod{2}$ in the Eisenstein integers: the unique fixed term is $t=1/2$ and the other terms occur twice. If $\psi(2)=1$, this makes the trace even, contrary to $T=1$. This proves mutual exclusion, including for the mirrored indices by Wilson's theorem.

## Mutual exclusion at the eighth indices

For $p\equiv1\bmod8$, put $m=(p-1)/8$. The group of indices $\{m,7m\}$ and the group $\{3m,5m\}$ cannot both contain an ordinary hit.

To see this, put $U_j=\Gamma_p(j/8)$ and $\chi=\omega^{-m}$. Quadratic duplication and Gross–Koblitz give
$$
 U_1U_5=\overline\chi(4)\,U_2U_4.
$$
The reflection identity gives $U_3U_5=\pm1$, and $\Gamma_p(1/2)^4=1$. If both hit groups are present, then $U_1,U_3$ reduce to signs modulo $p$, so the fourth power of the displayed identity forces $U_2^4\equiv1\bmod p$: the character factor satisfies $\overline\chi(4)^4=1$. But $U_2=\Gamma_p(1/4)$ reduces to the three-quarter factorial up to a sign, and the quartic argument excludes fourth power one at either quartic index. This proves the claimed exclusion.

## Narrow bands around the cubic index

For the upper cubic index $n_0=2(p-1)/3$ and a fixed offset $h$, write $(n_0+h)!/n_0!\equiv A/B\bmod p$ in reduced signed integers. A signed factorial hit implies
$$
 A^3T+\epsilon B^3\equiv0\bmod p
$$
for its sign $\epsilon$. For $h>0$ one has $A=\prod_{j=1}^h(3j-2)$ and $B=3^h$. For $h=-k<0$ one has $|A|=3^k$, with denominator the product of $3j+2$ for $0\le j<k$ and the appropriate sign. If $2\sqrt p\,|A|^3+|B|^3<p$, the congruence is an integer equality, forcing $|A|=1$ by coprimality. For $h\ne0$ the sole remaining possibility is $h=1$, when $T=\pm27$ would contradict $T\equiv1\bmod3$. Thus, for every fixed $\epsilon>0$, all sufficiently large $p\equiv1\bmod3$ exclude even ordinary hits at nonzero offsets
$$
-(1/3-\epsilon)\frac{\log p}{\log\log p}\le h
  \le(1/6-\epsilon)\frac{\log p}{\log\log p}.
$$
For $h>0$, the product numerator may grow like $\exp((1+o(1))h\log h)$ and the denominator is only $3^h$. For $h<0$, these roles reverse, which permits the larger window on the negative side. Wilson transfers the exclusion to the reflected window.

There is also an averaged statement for either the cubic or sextic index. For each fixed $C$, at most $O_C(\sqrt X\log X)$ pairs $(p,h)$ with $X\le p\le2X$ and $|h|\le C\log X/\log\log X$ can give an ordinary hit in either band. In the sextic case the offset test generalizes to $A^6 T^4+\phi(-1)B^6\equiv0\bmod p$. For each $h,T$ the test integer (in either case) has size $X^{O_C(1)}$, so if nonzero it has only $O_C(1)$ prime divisors at least $X$. If zero, it fixes at most two values of $T$ for that offset and sign, and $4p=T^2+3B_0^2$ again allows only $O(\sqrt X)$ primes. This gives the claim on summing over offsets.

## Pointwise bands around the quartic indices

There is a stronger quartic test for any small rational fourth power. Keep $p=x^2+y^2$, $m=(p-1)/4$, and the Jacobi sum chosen above. Suppose
$$
 (m!)^4\equiv (A/B)^4\bmod p,\qquad \gcd(A,B)=1,\quad p\nmid AB.
$$
Then $4A^4x^2+B^4\equiv0\bmod p$, by the binomial congruence and Wilson. Replacing $x^2$ by $-y^2$ gives
$$
 p\mid (2A^2y-B^2)(2A^2y+B^2).
$$
If $2A^2\sqrt p+B^2<p$, one of the two factors is literally zero. Coprimality forces $|A|=1$ and $B$ even, and $2|y|=B^2$. This uses the factorization of the integer, rather than counting primes by the associated Pell equations.

For an ordinary signed hit at $m+h$, take the rational residue $A/B$ of $m!/(m+h)!$ at $p=0$ in the factorial product. For $h>0$, the numerator is $4^h$ and the denominator is $\prod_{j=1}^{h}(4j-1)$; for $h=-k<0$, the numerator is $\prod_{j=0}^{k-1}(4j+1)$ and the denominator is $4^k$, ignoring an irrelevant sign. These fractions are already reduced. Only $h=-1$ can have $|A|=1$ and even $B$; then $B=4$, $|y|=8$, and $p=x^2+64$.

Consequently, for every fixed $\epsilon>0$ and all sufficiently large $p\equiv1\bmod4$, there are **no ordinary signed hits** in the lower quartic window
$$
 -(1/4-\epsilon)\frac{\log p}{\log\log p}\le h
   \le(1/2-\epsilon)\frac{\log p}{\log\log p}
$$
except possibly at $h=-1$ for primes of that form. The bounds follow since the product has size at most $\exp((1+o(1))|h|\log|h|)$ and the pure power of four is $p^{o(1)}$. For the upper quartic window, Wilson reflects offsets and the sole possible offset is $+1$. The same rational test applies to any fixed nonzero signed shift by replacing the target $1$ at the tested index by that shift, or by its reciprocal when reflecting. The stated exceptional offset and prime form concern the target $\pm1$.

### Square lifts of the exceptional reflected quartic pair

In the same embedding, put $U=\Gamma_p(1/4)$ and $J=J(\psi,\psi)$, with $\psi=\omega^{-m}$. By Gross–Koblitz and the Gauss sum quotient, $J=-U^2/\Gamma_p(1/2)$; since $\Gamma_p(1/2)^2=-1$, we have $U^4=-J^2$. The conjugate $\bar J$ is divisible by $p$, so if $2|y|=B^2$,
$$
  -J^2\equiv B^4-2p\pmod{p^2},
  \qquad
  -J^{-2}\equiv B^{-4}(1+2p/B^4)\pmod{p^2}.
$$
The first identity follows from $(J-\bar J)^2=-4y^2$ and $J\bar J=p$.

Put $r=m-1$, $r'=p-1-r=3m+1$, and use $B=4$ for the exceptional signed pair. Morita's recurrence gives $\Gamma_p(-1/4)=4\Gamma_p(3/4)$ and $\Gamma_p(5/4)=-\Gamma_p(1/4)/4$. The two arguments are respectively $r+1-p/4$ and $r'+1-3p/4$. Thus (1), reflection, and the two identities above give the following exact lifts at an ordinary hit, with its sign fixed by its residue:
$$
 \begin{aligned}
 r!\equiv\pm1\bmod p^2 &\quad\Longleftrightarrow\quad H_r-W_p=-2/B^4\bmod p,\\
 r'!\equiv\pm1\bmod p^2 &\quad\Longleftrightarrow\quad H_{r'}-W_p=2/(3B^4)\bmod p.
 \end{aligned}
$$
Here the fourth-power test is equivalent to lifting the already known sign, since 4 is a unit at $p$. Since $H_{r'}=H_r\bmod p$, the two square hits cannot occur together.

## Pointwise simultaneous bands around the eighth indices

For $p\equiv1\bmod8$, put $a=(p-1)/8$ and let $R_u(h)$ be the rational reduction of $(ua+h)!/(ua)!$ obtained by replacing $ua$ by $-u/8$ in its factors. In particular,
$$
 R_u(h)=8^{-h}\prod_{j=1}^h(8j-u)\quad(h\ge0),\qquad
 R_u(-k)=\frac{(-1)^k8^k}{\prod_{j=0}^{k-1}(8j+u)}\quad(k>0).
$$
As in the eighth-index argument above, $(U_1/U_3)^4=U_2^4$. If both $7a+h_1$ and $5a+h_3$ have ordinary signed hits, this and gamma reflection give
$$
 \left(\left(\frac{p-1}{4}\right)!\right)^4
     \equiv\left(\frac{R_7(h_1)}{R_5(h_3)}\right)^4\bmod p.
$$
Write $h^+=\max(h,0)$, $h^-=\max(-h,0)$, and $L=\log p/\log\log p$. If
$
 h_1^++h_3^-\le(1/4-\epsilon)L,\qquad
 h_3^++h_1^-\le(1/2-\epsilon)L,
$
the reduced numerator and denominator have sizes at most $p^{1/4-\epsilon+o(1)}$ and $p^{1/2-\epsilon+o(1)}$, respectively. Indeed, the pure powers of eight are $p^{o(1)}$, and the product lengths are bounded by the two displayed sums. These inequalities include the symmetric rectangle $|h_1|,|h_3|\le(1/8-\epsilon)L$. Thus the quartic factorization applies. Its degenerate case requires that the reduced ratio have numerator $\pm1$ and an even denominator. The 2-adic valuation of the ratio is $-3(h_1-h_3)$, so $h_1>h_3$.

If both offsets are nonnegative, pair the numerator's factors from $j=2$ onward with the denominator's from $j=1$ onward: each matched numerator factor is larger, and the remaining first numerator factor is 1. Thus the odd numerator product is larger unless $(h_1,h_3)=(1,0)$. When both are negative, the odd numerator product has more factors, and after removing its first factor 5, each matched numerator factor is larger. When $h_1\ge0>h_3$, the odd numerator is a product with a factor at least 5 and the denominator is a power of two. Hence a simultaneous hit is possible only for $(h_1,h_3)=(1,0)$, ratio $1/8$, and $|y|=32$. The next argument eliminates even this pair.

In the same-offset case $h_1=h_3$, the powers of eight cancel, and each side has only one product. This rules out both hits for the wider range $|h_1|=|h_3|\le(1/4-\epsilon)\log p/\log\log p$: the quartic test applies and the denominator is odd. Wilson gives the corresponding statements for the lower eighth indices with reflected offsets. These are simultaneous exclusions, not bounds on individual hits at an octic anchor.

### The individual three-eighths and five-eighths indices

The exact five-eighths index $5a$, and hence its reflected index $3a$, can have an ordinary signed hit for at most $O_\eta(X^{1/4+\eta})$ primes $p\le X$ for every $\eta>0$. In fact the two quadratic representations at a hit can be written
$$
 p=u^2+2v^2=x^2+16v^4.
$$
This also removes the last case of the simultaneous band argument: $|y|=32$ would require $4v^2=32$.

For the proof, let $\chi=\omega^{-a}$ and put $K=J(\chi,\chi^3)$. The automorphism $\zeta_8\mapsto\zeta_8^3$ swaps the two characters, so symmetry of the Jacobi sum puts $K$ in $\mathbb Z[\sqrt{-2}]$. Its norm is $p$, because $g(\chi)g(\chi^3)=Kg(\chi^4)$; write $K=u+v\sqrt{-2}$. Gross–Koblitz in the same embedding gives
$$
 K=-U_1U_3/U_4,\qquad U_4^2=-1,\qquad (U_1/U_3)^4=U_2^4=-J_4^2,
$$
where $J_4=x+iy=J(\chi^2,\chi^2)$ is the quartic Jacobi sum above. If $(5a)!\equiv\pm1\bmod p$ then $U_3^4\equiv1$, so $K^4\equiv-J_4^2\bmod p$. Both $K$ and $J_4$ are units at the chosen place; their conjugates reduce to zero there. Hence $K\equiv2u$, $J_4\equiv2x$, and $x\equiv iy\bmod p$. It follows that
$$
  2u^2\equiv\pm y\bmod p.
$$

Pairing $t$ and $1-t$ in $J_4$ shows $J_4\equiv\chi^2(1/4)\equiv1\bmod2$. Thus $x$ is odd and $y$ is even; $p\equiv1\bmod8$ then gives $4\mid y$. Also $u$ is odd. The even integer $2u^2\pm y$ divisible by $p$ lies strictly between $-p$ and $3p$, so it is 0 or $2p$. The zero case would give $|y|=2u^2$, impossible modulo 4. The other case gives $|y|=2(p-u^2)=4v^2$. In particular $0<|v|\le X^{1/4}/2$ and
$$
 (u-x)(u+x)=2v^2(8v^2-1).
$$
For each $v$ the divisor bound gives $O_\eta(X^\eta)$ choices of $(u,x)$, hence of $p$. This proves the individual estimate and, together with the preceding band argument, makes the simultaneous exclusion pointwise with no exceptional pair for all sufficiently large $p$.

### Fixed offsets from five-eighths

For each fixed integer $h$, ordinary signed hits at $5a+h$, or at its reflected index $3a-h$, are confined to $O_h(\sqrt X)$ primes $p\le X$. To see this, write $R_5(h)=A/B$ in reduced form. An ordinary hit gives $U_3^4\equiv(B/A)^4$, so the octic identities give $2A^4u^2\equiv\pm B^4y$. Thus 
$$
 2A^4u^2=k p\pm B^4y,
$$
where $k$ is even and, for sufficiently large $p$, $0\le k\le2A^4$. For each interior $k$, the equation implies
$$
 |(2A^4-k)u^2-2kv^2|\ll_h\sqrt X
$$
on $X\le p\le2X$. Both $|u|$ and $|v|$ are then comparable to $\sqrt X$ with constants depending on $h$, so there are $O_h(1)$ values of $|v|$ per $|u|$. At $k=0$ there are $O_h(X^{1/4})$ possible $u$; each fixes $|y|$, and $x^2-2v^2=u^2-y^2$ has $X^{o(1)}$ solutions of size $O(\sqrt X)$ by the ideal-divisor and unit count in $\mathbb Q(\sqrt2)$. Its zero norm case is impossible for prime $p$. At $k=2A^4$ there are instead $O_h(X^{1/4})$ possible $v$, and the same bound follows by factoring $u^2-x^2=y^2-2v^2\ne0$. Summing dyadic ranges proves the claim.

## Elementary exclusions around the midpoint

Let $m=(p-1)/2$, and fix a positive integer $c$. For all sufficiently large odd primes $p$, there are no ordinary hits $(m+h)!\equiv\pm c\bmod p$ in the following windows, with the two stated exceptions. Write $L=\log p/\log\log p$.

- If $p\equiv1\bmod4$: $|h|\le(1/2-\epsilon)L$, without exceptions.
- If $p\equiv3\bmod4$: $|h|\le(1-\epsilon)L$, except for $(h,c)=(0,1),(-1,2)$. Both exceptions always give an ordinary hit in one of the two signs. At either exception the sign lifts modulo $p^2$ exactly when $H_{m+h}=W_p\bmod p$.

In fact Wilson's theorem gives $(m!)^2\equiv(-1)^{m+1}\bmod p$, and the rational reduction $R(h)=A/B$ of $(m+h)!/m!$ comes from substituting $m=-1/2$ in the factorial product. For $h>0$, $A/B=\prod_{j=1}^h(2j-1)/2^h$; for $h=-k<0$, it is $(-2)^k/\prod_{j=0}^{k-1}(2j+1)$. A hit forces $A^2\equiv(-1)^{m+1}c^2B^2\bmod p$. For $p\equiv1\bmod4$, $0<A^2+c^2B^2<p$ in the stated window. For $p\equiv3\bmod4$, use the factors $A\pm cB$ instead; they have absolute size less than $p$ in the larger window. Hence $R(h)=\pm c$ identically, which for integer $c$ gives exactly $(h,c)=(0,1),(-1,2)$ by coprimality of the odd product and the power of two.

For the first lift, pairing $j$ with $p-j$ in Wilson's product gives
$$
 (m!)^2\equiv(-1)^{m+1}\bigl(1+p(H_m-W_p)\bigr)\pmod{p^2}.
$$
For the second, divide by $m^2=(p-1)^2/4$ and use $H_{m-1}=H_m+2\bmod p$. In both cases the squared test fixes the sign already known modulo $p$. In particular the two lifted exceptions cannot occur at the same prime.

## A duplication test at arbitrary indices

Put $M=(p-1)/2$, $U_j=\Gamma_p(j/(p-1))$, and choose $1\le j<M$. If $j!$, $(M-j)!$ and $(2j)!$ all have ordinary signed hits, then $2^{8j}\equiv1\bmod p$. This confines simultaneous hits to $O(p/\log p)$ choices of $j$ per prime. If all three signs lift modulo $p^2$, a further necessary condition is
$$
 H_{M-j}-W_p\equiv4j q_p(2)\bmod p,\qquad
 q_p(2)=\frac{2^{p-1}-1}{p}\bmod p .
$$
For a base-2 non-Wieferich prime, the Wilson reflection $(M+j)!$ thus cannot also have a square hit.

Indeed quadratic Hasse–Davenport and gamma reflection give
$$
 (U_j/U_{M-j})^4=\omega(2)^{8j}U_{2j}^4
$$
exactly: duplication gives $U_jU_{j+M}=\omega^{j}(4)U_{2j}U_M$, and reflection makes both $U_{j+M}U_{M-j}$ and $U_M$ fourth roots of unity. By (1) and reflection,
$$
 U_k^4\equiv(k!)^{-4}\bigl(1-4pk(H_k-W_p)\bigr)\pmod{p^2}.
$$
Under the ordinary three-hit hypothesis, $2^{8j}=1\bmod p$ and its Teichmüller lift is exactly one. The order of 2 is at least $\log_2(p+1)$, proving the count. Under the square hypotheses, writing $D_k=H_k-W_p$ and comparing the order-$p$ terms gives $jD_j=(M-j)D_{M-j}+2jD_{2j}$. Separating even and odd denominators gives $2H_{2j}=H_j+H_{M-j}-H_M$, with $H_M=-2q_p(2)\bmod p$ from the binomial expansion of $2^p$. Substitution gives $MD_{M-j}=jH_M$. Finally the Wilson reflection identity modulo $p^2$ gives $H_{M-j}=W_p$ if both factorials of that complementary pair lift: their product is the same sign as its residue and also equals that sign times $1+p(H_{M-j}-W_p)$. This proves the incompatibility. The test imposes no bound on single hits at a general index.

## A short-gap exclusion for shared prime powers

Fix $c\ne0$ and $k\ge2$. On a set of starting indices $n$ of natural density one, the $k+3$ integers
$
 n!+c,\ (n+1)!+c,\ldots,(n+k+2)!+c
$
have pairwise disjoint sets of prime $k$-th power divisors, after ignoring the fixed primes $p$ with $p^k\mid c$. For $k=2$, the distance-three assertion follows from the classical cubic tail; extending the distance to four uses Proposition 1.4 of the September 2026 preprint [Squarefree values of quartics and power-free values of polynomials](https://github.com/openai/math/tree/main/preprints/Squarefree-values-of-quartics-and-power-free-values-of-polynomials-September-24-2026). These are statements about a witness shared by two rows, not an exclusion of individual prime-power divisors.

Write $P_h(T)=\prod_{a=1}^{h}(T+a)$. More generally, for fixed nonzero $c_1,c_2$, a prime $p$ with $p^k\nmid\gcd(c_1,c_2)$ dividing both translates to depth $k$ must exceed $n+h$ once $n$ is large. For $p\le n$, both factorials are eventually zero modulo $p^k$: this is immediate for $p\le n/k$, while for $p>n/k$ divisibility of $n!+c_1$ by $p$ would imply $p\mid c_1$, impossible for large $n$. For $n<p\le n+h$, divisibility of $(n+h)!+c_2$ implies $p\mid c_2$, also impossible. Eliminating $n!$ now gives
$
 p^k\mid c_1P_h(n)-c_2.
$

When $h\le k+2$ and $c_1P_h-c_2$ is separable, the number of such $n$ in $X<n\le2X$ is $o(X)$. For sufficiently large $p$, the content and pairwise resultants of distinct irreducible factors are prime to $p$, so one factor alone must be divisible by $p^k$. For degree less than $k$, size rules this out. For degree exactly $k$, size gives $p\ll X$, and the bounded number of Hensel roots per prime gives $O(X/\log X)$ possible $n$. For degree $k+1$ use the large-prime estimates of [Reuss, *Power-Free Values of Polynomials*](https://arxiv.org/abs/1307.2802), Lemma 3 and Section 6; for degree $k+2$ use the cited quartic and higher-power preprint's Proposition 1.4 and its factorwise discussion in (2.8), including its reference to Xiao for degrees at least nine. Only large-prime tails are needed, with no local admissibility assumption. For cubes in the square case, [Helfgott, *On the Square-Free Sieve*](https://arxiv.org/abs/math/0309109), Proposition 4.19, is another source for the tail. Dyadic summation gives an exceptional set of natural density zero. A finite union over each gap and each starting offset inside the block proves the block statement.

For the same shift, the reduction is to $P_h-1$, always separable. For $h=1,2,3$, its critical values (if any) are different from $1$ by direct calculation. For $h=4$, $P_4=(T^2+5T+5)^2-1$ has critical values $-1,9/16$. For each $h\ge5$, the $h-1$ critical points lie one per interval between consecutive roots. In every such interval, the product of the distances from its midpoint to the five nearest roots is at least $(1/2)^2(3/2)^2(5/2)>1$; any further distance exceeds $1$. Hence the absolute value at each extremum exceeds $1$.

There are simple stronger bounds in short gaps. For the same shift, if $h\le k$, then $0<P_h(n)-1<(n+h)^k<p^k$ for large $n$, so no shared witness exists. For arbitrary fixed shifts in the square case, gap one is impossible by size, and gap two has only $O_{c_1,c_2}(\log X)$ possible $n\le X$. Indeed if the quadratic $a n^2+b n+d=c_1P_2(n)-c_2$ is nondegenerate, its quotient by $p^2$ lies in a fixed finite range. For each nonzero quotient $t$, the equation
$
 (2an+b)^2-4atp^2=b^2-4ad
$
gives finitely many factorizations if $4at$ is a square, or finitely many generalized Pell orbits with $O(\log X)$ members of the required size if it is not. Here $at>0$ for all sufficiently large $n$. The repeated-root case $c_2/c_1=-1/4$ forces $p\mid2n+3$, so $p=2n+3$ and Wilson's theorem at $m=(p-1)/2=n+1$ gives $(n!)^2\equiv\pm4\pmod p$. This cannot match $c_1^2\bmod p$ for large $p$, since $4\mid c_1\ne0$. The same-shift block result does not assert the gap-four exclusion for opposite shifts: $P_4+1$ is the square of a quadratic, and the separable-polynomial argument does not apply to it.


## A prime-uniform short-gap square exclusion for positive shifts

Fix a finite menu of positive integers \(C\). Outside a set of primes of cardinality \(O_C(Y^{1-\delta})\) through \(Y\), for some \(\delta>0\), there are no contacts
\[
 1\le n<n+h<p,\qquad h\in\{1,2,3,4\},\qquad
 p^2\mid n!+c,\quad p^2\mid(n+h)!+d,\qquad c,d\in C.
\]
For equal shifts the assertion holds simultaneously for **every** shift modulo \(p^2\), since the controlling polynomial is independent of it. In particular the entire fiber of any unit factorial residue modulo such a prime square has minimum gap at least five. The count by actual factorial row \(n\le Y\) is also \(O_C(Y^{1-\delta})\). This does not rule out an isolated hit.

Put \(P_h(T)=\prod_{j=1}^h(T+j)\). The two contacts force \(p^2\mid cP_h(n)-d\) by canceling the unit \(n!\). A separable polynomial of degree at most four yields the required power saving on \(X<n\le2X,\ p>n+h\), as follows. Above the finitely many primes dividing content or pairwise resultants, a square divisor comes from one irreducible factor. Linear factors are too small. For a separable quadratic \(AT^2+BT+D\), where \(A\ne0\), write its value \(m p^2\). Here \(m\) is a bounded integer since \(p>X\); for large \(X\), \(Am>0\). Then
\[
 (2An+B)^2-4Am p^2=B^2-4AD\ne0.
\]
For each \(m\) this is a fixed norm equation, with only \(O_{A,B,D}(\log X)\) solutions of size \(O(X)\) in the quadratic field, by the finite number of ideal divisors of the fixed norm and its rank-one unit group. If \(Am\) is a square, factor the two linear terms to get finitely many. Cubic factors have a power-saving large-square bound by [Reuss](https://arxiv.org/abs/1307.2802), the reduction in Lemma 3 and the estimates in §6; the unbalanced region in that reduction also has a power saving. For irreducible quartics use [the large-prime tail, Proposition 1.4](https://github.com/openai/math/tree/main/preprints/Squarefree-values-of-quartics-and-power-free-values-of-polynomials-September-24-2026), which does not require local squarefree admissibility for its tail bound. Summing the dyadic row counts is a power saving. At each row only \(O_C(1)\) primes \(p>n+h\) can divide any nonzero controlling polynomial of size \(O_C(n^4)\), so the same power saving counts the primes themselves, even when a bad prime is counted from a much smaller dyadic interval of rows. Fixed polynomial zeros give only \(O_C(1)\) possible rows; on those rows the actual shifted factorial integers bound the primes, except if both are zero, which cannot happen for positive shifts.

For \(h=1,2,3\), \(P_h-d/c\) is separable for positive rational \(d/c\): the quadratic critical value is \(-1/4\), and the cubic critical values are irrational after centering as \(x^3-x\). For \(h=4\), \(P_4=(T^2+5T+5)^2-1\) has critical values \(-1,9/16\). At the sole positive resonance \(d/c=9/16\) the polynomial is a scalar multiple of
\[
 (2T+5)^2(4T^2+20T+15).
\]
The quadratic factor is handled as above. A prime \(p>n+4\) dividing \(2n+5\) must equal \(2n+5\). Writing \(m=(p-1)/2=n+2\), Wilson's theorem gives
\[
 (n!)^2\equiv(16/9)(m!)^2\equiv\pm16/9\bmod p .
\]
An actual contact would require \(9c^2\equiv\pm16\bmod p\), impossible for large \(p\) at fixed integer \(c\). This removes the repeated linear factor using the actual factorial congruence.

The same power saving holds for certain gaps five and six: namely \(d/c=P_h(t)>0\) for a fixed rational \(t\). For gap five the rational root leaves degree at most four; for gap six reflection \(T\mapsto-7-T\) gives a second distinct rational root, since the center has negative value. These polynomials are separable at positive rational levels. For gap five, center at \(x=T+3\), so \(P_5=x(x^2-1)(x^2-4)\). A multiple root requires \(z=x^2\) to satisfy \(5z^2-15z+4=0\); the conjugates are positive irrational numbers whose critical-value squares \(z(z-1)^2(z-4)^2\) differ (reduction modulo \(5z^2-15z+4\) gives a nonconstant linear polynomial). Thus the critical value cannot be rational. For gap six, in \(z=(T+7/2)^2\) the cubic has roots \(1/4,9/4,25/4\); its derivative has nonsquare discriminant \(112\), so a repeated \(z\)-root at a rational level would force two conjugate repeated roots in a cubic. The center is already excluded. This gives, for example, gaps five and six with \(d=h!c\).
