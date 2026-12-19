# Mixed-shift gap-four transfers in real and imaginary quadratic norm cones

*AI-assisted proof note. Unconditional. It restricts two factorial rows sharing one prime square. It does not rule out an isolated prime square or all shared prime squares.*

Fix nonzero integers \(c_0,c_1\), and put \(R=1+c_1/c_0\). Let \(p\) be a large odd prime and suppose it divides both shifted rows \(p-5-s\) and \(p-1-s\) to depth two, with shifts \(c_0,c_1\) respectively. Write
\[
 d=2s+5,\qquad y=(d^2-5)/4,\qquad z=dp-y.
\]
The factorial ratio has product \((y-dp+p^2)^2-1\) modulo \(p^2\), so the necessary transfer is \(p^2\mid z^2-R\), interpreted after clearing the fixed denominator. The rational-square and zero cases are handled by the [earlier factor analysis](factorial-gap-four-rational-band-fourth-lattice.md). For nonzero nonsquare \(R\), write \(R=D(w/h)^2\) with \(D\) a signed squarefree integer and \(h,w>0\) fixed integers.

## Exclusion along small norm-representation directions

Fix \(s\asymp S,\ p\asymp S^2\), with positive lower and upper constants. In \(\mathbb Q(\sqrt D)\), let \(\mathfrak p\) be the oriented prime above \(p\) for which \(\mathfrak p^2\mid (hz+w\sqrt D)\). The other prime above \(p\) cannot divide that element, since \(p\nmid 2Dhw\). Suppose there is an integral-coordinate element
\[
 \xi=a+b\sqrt D\in\mathfrak p,\qquad a^2-Db^2=Np,\qquad
    p\nmid N,\quad N>0 .
\]
Choose \(a>0\). For each fixed \(\eta>0\), there is a constant \(c>0\) depending on the fixed inputs such that no transfer is possible if
\[
       1\le N\le S^{1/2-\eta},\qquad |b|\le c\sqrt{S/N}.
       \tag{1}
\]
In particular this includes \(p^{1/4}\)-scale cones for fixed \(N\), for both real and imaginary \(D\). The condition \(p\nmid N\) is automatic in (1), and \(b\ne0,\ p\nmid b\) follows from the norm equality and \(p\nmid N\).

Define integers
\[
 \lambda=(hby+wa)/p,\quad j=(wN+2a(hbd-\lambda))/p,\quad
 \kappa=(Djb^2+wN^2)/a .
\]
For the first, reduce \(hz+w\sqrt D=0\) modulo \(\mathfrak p\), using \(\sqrt D=-a/b\) in the residue field. The identity
\[
 b(hz+w\sqrt D)\bar\xi=p\left(wN+(hbd-\lambda)\bar\xi\right)
\]
gives the second, since \(\bar\xi=2a\) modulo \(\mathfrak p\) and \(p\) has order one there. The norm equality and the definition of \(j\) give the third, with \(ja-\kappa=2N(hbd-\lambda)\). Put
\[
             v=(N\lambda-\kappa)/(Nhb),\qquad
             u=v+\kappa/(2Nhb).
\]
No cancellation modulo \(b\) is needed: \(\lambda p\equiv wa\bmod b\) and \(a^2\equiv Np\bmod b\) imply \(a(a\lambda-Nw)\equiv0\), while \(a\kappa\equiv wN^2\). Hence \(a^2(N\lambda-\kappa)\equiv0\bmod b\); since \(\gcd(a^2,b)\mid\gcd(a,b)^2\mid N\), \(v\) is on the grid \((N^2h)^{-1}\mathbb Z\). Direct substitution gives
\[
 d=u+\frac{ja}{2Nhb},\qquad
 y=\left(v+\frac{\kappa}{Nhb}\right)p-\frac{wa}{hb},\qquad
 y-vp=\frac{2Db(hbd-\lambda)}{Nh}.
\]
Substitute in \(4y=d^2-5\) and divide by \(a^2\):
\[
 \frac{j^2}{4N^2h^2 b^2}+\frac{ju}{Nhba}+\frac{u^2-5}{a^2}
 =\left(\frac{4v}{N}+\frac{4\kappa}{N^2hb}\right)
    \left(1-\frac{Db^2}{a^2}\right)-\frac{4w}{hab}.               \tag{2}
\]

Under (1), \(a\asymp \sqrt N S\), \(j/b\asymp\sqrt N\) with positive sign, and
\(\kappa/b=O(b^2/S+N^{3/2}/(S|b|))\). Indeed \(\lambda/b=h y/p+w a/(bp)=O(1)\), so \(d-\lambda/(hb)\asymp S\); the estimates for \(j,\kappa\) follow from their definitions. Both \(u,v\) are bounded and bounded below by positive constants since each differs from \(y/p\) by \(O(b^2/(NS)+\sqrt N/(S|b|))\). Multiply (2) by \(4N^2h^2b^2\). Its integer discrepancy
\[
               G=j^2-16Nh\lambda b=j^2-16Nh^2vb^2-16h\kappa b
\]
is \(O(Nb^2/S+b^4/S^2+N^{3/2}|b|/S)=O(c^2)+o(1)\). Take \(c\) small to force \(G=0\). The remaining equation is exactly
\[
 \frac{ju}{Nhb}+\frac{u^2-5}{a}
        +\frac{4D}{N}\left(v+\frac{\kappa}{Nhb}\right)\frac{b^2}{a}
        +\frac{4w}{hb}=0 .                                      \tag{3}
\]
The first term is positive of size \(N^{-1/2}\); the second and third are \(O(1/(\sqrt N S)+c^2/N^{5/2})\), and hence cannot cancel it for small enough \(c\). This proves \(|b|=O(\sqrt N)\). Then \(\kappa=O(N^{3/2}/S)=o(1)\), so \(\kappa=0\). Consequently
\[
 j=-\frac{wN^2}{Db^2},\qquad v=\frac{j^2}{16Nh^2b^2}
    =\frac{w^2}{16D^2h^2}\left(\frac{N}{b^2}\right)^3,\qquad b^2\asymp N .
\]
Multiply (3) by \(a\); its bounded terms leave \((jv+4Nw)a/(Nhb)=O(1)\). If \(jv+4Nw=0\), the exact remaining equality is \(v^2-5+4Dvb^2/N=0\), while \(v=4Db^2/N\). This gives the impossible rational \(2v^2=5\).

Otherwise write \(jv+4Nw=Nw[4-(w^2/(16D^3h^2))(N/b^2)^4]\). For \(D<0\) the bracket is bounded away from zero. For \(D>0\) its positive root as a function of \(N/b^2\) is fixed and algebraic. If rational, separation of unequal rational numbers gives a lower bound of order \(N^{-1}\) for the bracket. If irrational, [Roth's theorem](https://doi.org/10.1112/S0025579300000644) gives, for every fixed \(\epsilon>0\), a lower bound \(\gg N^{-2-\epsilon}\), because the reduced denominator of \(N/b^2\) is at most \(O(N)\). The root is simple and the ratio lies in a fixed compact positive interval, so the same lower bound holds for the bracket. Thus the supposedly bounded term is \(\gg S/N^{2+\epsilon}\), which tends to infinity by (1) on choosing \(\epsilon\) sufficiently small. This completes the proof; ineffectivity starts only in this last application of Roth. For bounded \(N\), the bounded or unbounded \(b\) argument in [the same-sign norm note](factorial-gap-four-pell-primitivity.md) also gives the result effectively, by a direct sign check and fixed polynomial comparison.

An angular interpretation in the real case is that a balanced norm-\(p\) generator whose ratio \(b_0/a_0\) lies in a fixed compact part of the positive-norm cone cannot have an exceptionally close rational direction \(B/A\), when \(A^2-DB^2=N\) is in (1). Multiplying the generator by \(A-B\sqrt D\) produces \(b=Ab_0-Ba_0\). Ordinary Dirichlet approximation does not supply the strength in (1), so this does not exclude arbitrary generator directions.

## A discriminant-kernel bound, with no angle restriction

There is also a different count, allowing every direction. Write
\[
                  ((hz)^2-Dw^2)/p^2=L W^2,\qquad L>0\ \text{squarefree}.
\]
For \(s\asymp S,\ p\asymp P\ge C S\) with sufficiently large constant \(C\), the left side is positive and \(L W^2\asymp S^2\). The case \(L=1\) is impossible for large \(S\), since \((hz-pW)(hz+pW)=Dw^2\) would have a factor tending to infinity. In the real quadratic field \(\mathbb Q(\sqrt L)\), \(\alpha=hz+pW\sqrt L\) has norm \(Dw^2\) and real size \(\asymp SP\). There are \(O_{D,w}(1)\) integral ideals of absolute norm \(|D|w^2\), uniformly in \(L\), by prime ideal factorization. For each such ideal, norm-\(Dw^2\) positive-real generators are either absent or form an orbit under the totally positive norm-one units. The fundamental such unit is uniformly bounded away from one. Thus there are \(O_{D,h,w}(1)\) candidates for \(\alpha\) in the fixed-factor \(SP\) interval. Each determines its ordinate \(pW=O(SP)\), with at most one prime divisor in the stated dyad once \(C\) is large. Finally \(pd-(d^2-5)/4=z\) is strictly increasing in \(d\asymp S\), so each candidate gives at most one transfer.

For every odd prime \(\ell\mid L\) not dividing \(Dhw\), the norm equation forces \((D/\ell)=1\). The odd primes in these split classes have reciprocal prime sum \(\tfrac12\log\log Y+O_D(1)\) through \(Y\) because \(D\) is nonsquare. The [Halberstam–Richert bound](https://tenenb.perso.math.cnrs.fr/PPP/Eff-mean-values.pdf) for the squarefree indicator supported on these primes and the finitely many allowed exceptions counts \(O_{D,h,w}(Y/\sqrt{\log(2Y)})\) possible \(L\le Y\). Consequently the same bound holds for transfer pairs with this small squarefree discriminant kernel, even though the norm field used in the first part could be imaginary.

Finally choose in each norm orbit its least real element \(\alpha_0>\sqrt{|D|w^2}\), and write \(\alpha=\alpha_0\varepsilon_L^m\) with \(m\ge0\). For any fixed \(r\ge1\), the transfers with \(m\ge r\) number \(O_{D,h,w,r}((SP)^{1/r})\). Indeed \(\varepsilon_L^r\ll SP\); the positive integer trace of the unit determines \(L\) as the squarefree part of \((\operatorname{tr}\varepsilon_L)^2-4\). Count traces and apply the preceding orbit bound. This extra statement does not constrain small orbit exponents for generic \(L\).

## Square parts of the tame cofactor

Another sparse subclass is measured before the lift. In the quadratic band put
\[
        F(s)=h^2(s^2+5s+5)^2-Dw^2,\qquad M=F(s)/p .
\]
The tame transfer makes \(M\) an integer of order \(S^2\). For \(L_0\ge2\), the number of transfer pairs in \(s\asymp S,\ p\asymp S^2\) for which \(M\) has a square divisor \(q^2\) with \(q\ge L_0\) is
\[
 O_{D,h,w}\left(\frac{S}{\log S}
       +\frac{S(1+\log L_0)^3}{L_0}+S^{1/2+o(1)}\right),        \tag{4}
\]
with constants depending also on the band. Thus any growing lower bound on the square root of the square part gives \(o(S)\) transfers. This includes the case where the tame cofactor \(M\) is a square, but not a generic squarefree \(M\).

Indeed \(q\ll S\) and \(q^2\mid F(s)\). The polynomial \(F\) is separable: its critical points have \(y=0\) or \(s=-5/2\), and neither is a common zero since \(R\) is nonzero and nonsquare. Thus at a good prime power the number of roots is at most four. At each of the finitely many bad primes it is bounded uniformly in the power: the resultant with \(F'\) bounds the derivative valuation at all sufficiently deep roots, and Hensel lifting reduces the count to finitely many \(p\)-adic roots times a fixed local factor. Consequently the number of roots modulo \(q^2\) is \(O_F(4^{\omega(q)})\).

If some prime \(\ell>\log S\) divides \(q\), the condition \(\ell^2\mid F(s)\) counts \(O_F(S/\ell^2+1)\) rows. Sum over \(\log S<\ell\ll S\) to get \(O_F(S/\log S)\). Otherwise \(q\) is \(\log S\)-smooth. Sum \(4^{\omega(q)}(S/q^2+1)\) over \(L_0\le q\ll S\) in this smooth case. For the first term, drop smoothness and use \(4^{\omega(q)}\le d_4(q)\) and \(\sum_{m\le x}d_4(m)\ll x(1+\log x)^3\). For the second, Rankin's bound with exponent \(1/2\) gives
\[
 \sum_{\substack{q\ll S\\ P^+(q)\le \log S}}4^{\omega(q)}
 \ll S^{1/2}\prod_{\ell\le\log S}\left(1+\frac4{\sqrt\ell-1}\right)
 = S^{1/2+o(1)}.
\]
Finally each \(s\) has only \(O(1)\) primes \(p\asymp S^2\) dividing \(F(s)\), which proves (4) for transfers.

If \(q\ge S^\theta\) and \(P^+(q)\le S^{1-\eta}\) for fixed \(\theta,\eta>0\), there is a power saving. Let \(\alpha=\min(\theta/2,\eta/2)\). Multiply prime factors of \(q\) with multiplicity until their product \(q_0\) first exceeds \(S^\alpha\); then \(q_0\le S^{1-\eta+\alpha}\) and \(q_0^2\mid F(s)\). Sum \(O_F(4^{\omega(q_0)}(S/q_0^2+1))\) over the resulting range, even without smoothness restrictions, to obtain \(S^{1-\min(\alpha,\eta/2)+o(1)}\) rows. These tame-cofactor counts are separate from the norm discriminant bound in the preceding section.
