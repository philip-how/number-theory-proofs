# Jacobi-sum tests at the cubic, quartic, and sextic factorial indices

For a prime $p\equiv1\bmod d$, consider the two indices $m=(p-1)/d$ and $n=(d-1)(p-1)/d$, related by $m+n=p-1$. An ordinary hit at an index means that its factorial is $1$ or $-1$ modulo $p$; a square hit uses the same sign modulo $p^2$.

- For $d=4$, neither exact index has an ordinary hit for any prime $p>5$.
- For $d=3$, any ordinary hit forces the trace of a cubic Jacobi sum to be one; in particular the possible primes are $O(\sqrt X)$ up to $X$. The only possible factorial signs are $+1$ at $m$ and $-1$ at $n$. The two indices cannot both have square hits.
- For $d=6$, ordinary hits are again confined to $O(\sqrt X)$ primes up to $X$, and the two indices cannot both have square hits. If $p\equiv13\bmod24$ neither exact index has an ordinary hit.

These are results about fixed rational indices, not a general exclusion of singleton square witnesses. Ordinary hit conditions at either reflected index imply the ordinary condition at the other by Wilson's theorem.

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
for its sign $\epsilon$. For $h>0$ one has $A=\prod_{j=1}^h(3j-2)$ and $B=3^h$. For $h=-k<0$ one has $|A|=3^k$, with denominator the product of $3j+2$ for $0\le j<k$ and the appropriate sign. If $2\sqrt p\,|A|^3+|B|^3<p$, the congruence is an integer equality, forcing $|A|=1$ by coprimality. For $h\ne0$ the sole remaining possibility is $h=1$, when $T=\pm27$ would contradict $T\equiv1\bmod3$. Thus, for every fixed $\epsilon'>0$, all sufficiently large $p\equiv1\bmod3$ exclude even ordinary hits at nonzero offsets
$$
 |h|\le(1/6-\epsilon')\log p/\log\log p,
$$
since $|A|,|B|\le\exp((1+o(1))|h|\log |h|)$. Wilson transfers this exclusion to the mirrored band.

There is also an averaged statement for either the cubic or sextic index. For each fixed $C$, at most $O_C(\sqrt X\log X)$ pairs $(p,h)$ with $X\le p\le2X$ and $|h|\le C\log X/\log\log X$ can give an ordinary hit in either band. In the sextic case the offset test generalizes to $A^6 T^4+\phi(-1)B^6\equiv0\bmod p$. For each $h,T$ the test integer (in either case) has size $X^{O_C(1)}$, so if nonzero it has only $O_C(1)$ prime divisors at least $X$. If zero, it fixes at most two values of $T$ for that offset and sign, and $4p=T^2+3B_0^2$ again allows only $O(\sqrt X)$ primes. This gives the claim on summing over offsets.

## Fixed offsets from the quarter index

At $m=(p-1)/4$, let $(m+h)!/m!\equiv A/B\bmod p$ in reduced integers. A signed hit at $m+h$ implies
$$
 4x^2 B^4+A^4=k p,\qquad p=x^2+y^2,
$$
with the same Gaussian coordinates as before. Whenever $p>A^4$, one has $1\le k\le4B^4$. Thus
$$
 k y^2-(4B^4-k)x^2=A^4.
$$
The degenerate value $k=4B^4$ forces $B=1$ by coprimality and then forces $A$ even. For the quarter index, if $h>0$ the denominator is $4^h$ and the numerator is odd; if $h<0$ the numerator has absolute value $4^{|h|}$ and the denominator is a product of $4j+1$ for $0\le j<|h|$. Consequently degeneracy can occur only for $h=-1$, where it forces $|y|=8$ and $p=x^2+64$. This necessary condition gives $O(\sqrt X)$ prime possibilities.

For each other fixed $h$ there are $O_h(\log X)$ possible primes up to $X$. Indeed for each $k<4B^4$ the equation is
$$
 (ky)^2-D x^2=kA^4,\qquad D=k(4B^4-k)>0.
$$
If $D$ is a square, factor the left-hand side. Otherwise view it as a norm equation in the real quadratic field $\mathbb Q(\sqrt D)$. There are at most $\tau(kA^4)^2$ ideals of that norm, and the generators of each principal ideal differ by units. Fundamental units in real quadratic fields are uniformly bounded away from one. Since the two conjugate values of $ky+x\sqrt D$ have absolute size $O_h(\sqrt X)$ and fixed nonzero product, each unit orbit contributes $O_h(\log X)$ solutions. No classification of which candidate primes give hits is needed.

More uniformly, on $X\le p\le2X$ and $|h|\le c\log X/\log\log X$ with fixed $0<c<1/4$, one has $|A|,B\le X^{c+o(1)}$ and $p>A^4$ for all sufficiently large $X$. There are at most $X^{4c+o(1)}$ choices of $k$ per offset, and each of the nondegenerate norm equations contributes $X^{o(1)}$ solutions by the same ideal count and unit argument, uniformly as $D$ varies. Thus there are $O(X^{4c+o(1)})$ nondegenerate prime-offset possibilities and $O(\sqrt X)$ additional possibilities from $h=-1$. The three-quarter results follow by reflection, with offset sign reversed.
