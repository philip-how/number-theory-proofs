# One-owner windows at factorial matching roots

*AI-assisted proof note. Unconditional. The window is large, but the conclusion limits multiplicity, not the existence of a single square divisor.*

Fix positive integers \(a,b\), an integer \(r\ge2\), and a finite set \(\mathcal C\) of nonzero integer shifts. Set
\[
                       R=(a n!/b)^{1/(r+1)}.
\]
There is a fixed \(\eta>0\) such that, for all sufficiently large \(n\), the following holds in the window \(|p-R|\le \eta\sqrt R\), with \(p\) any positive integer satisfying \(p^r\mid n!+c\) for some \(c\in\mathcal C\).

* For \(r\ge3\) there is at most one owner pair \((p,c)\) across the entire shift set.
* For \(r=2\) there is at most one owner pair for each shift. Two distinct shifts \(c,c'\) can share the window only if there is a fixed nonzero integer \(h\) with \(2a(c'-c)=-b h^3\), the explicit cubic
\[
             Z^3-3h^2Z-\frac{4a}{b}(c+c')
\]
splits completely over \(\mathbb Q\), and \(Z=2p+h\) satisfies
\[
                       8a n!=bZ(Z^2-3h^2)-4a(c+c').
\]
If both owners are prime, even the completely split case is excluded at 3, so **there is at most one prime owner across the entire shift set**. For integer rather than prime owners, the completely split exceptions give only \(O_{\mathcal C,a,b}((\log X)^2)\) rows in \(X\le n\le2X\).

Thus at square depth the one-owner window has radius a constant times \((n!)^{1/6}\). It complements the [larger-sieve zero-owner windows](factorial-matching-root-larger-sieve.md), which are narrower and usually empty.

## An integer coefficient comparison

Suppose both \(p\) for \(c\) and \(p'=p+h\) for \(c'\) lie in the window. If \(h=0\), then \(p^r\mid c'-c\); this implies the pairs coincide for large \(n\), so assume \(h\ne0\). Write
\[
 B=a(n!+c)/p^r-bp,\qquad
 B'=a(n!+c')/(p+h)^r-b(p+h).
\]
The mean-value theorem on the two intervals gives
\[
       |B|+|B'|\ll_r b\eta\sqrt R+o(1),\qquad
                         |h|\le2\eta\sqrt R.
\]
Indeed the derivative of \(a(n!+c)t^{-r}-bt\) is \(O_r(b)\) uniformly, and its value at \(R\) is \(acR^{-r}\). We also have \(p\sim R\).

Subtract the two exact equations:
\[
 a(c'-c)=b((p+h)^{r+1}-p^{r+1})+B'(p+h)^r-Bp^r.
\]
On division by \(p^r\), the leading integer \(m=b(r+1)h+B'-B\) differs from zero by \(O_r((b h^2+|B'h|)/p)+o(1)\); summing the finitely many further terms only changes the constant since \(|h|/p=o(1)\). Choosing \(\eta\) small enough in terms of \(b,r\) makes this less than 1, so \(m=0\). Now divide the remaining equation by \(h p^{r-1}\). The new leading integer is \(r[b(r+1)h/2+B']\), integral because \(r(r+1)\) is even. The identical type of error \(O_r((b h^2+|B'h|)/p)+o(1)\) forces it to vanish too. Consequently
\[
               B=\tfrac12 b(r+1)h,\qquad
               B'=-\tfrac12 b(r+1)h .
\]
After substitution the highest remaining term is
\[
         -\frac{b r(r-1)(r+1)}{12}\,h^3 p^{r-2}.
\]
The further terms have magnitude \(O_r(|h|/p)\) times this term, since \(B'\) is now proportional to \(h\). For \(r\ge3\) this cannot equal the fixed \(a(c'-c)\), even when \(|h|=1\). For \(r=2\) it is the entire remaining expression, equal to \(-b h^3/2\), proving the asserted relation. Writing \(Z=2p+h\) in the first equation gives the stated cubic factorial identity.

## The cubic exceptions

Since both shifts are nonzero and distinct, the cubic is separable: its discriminant is
\[
                     -432h^6cc'/(c'-c)^2.
\]
An irreducible cubic has a fixed auxiliary prime where it has no root modulo that prime, by the derangement argument (ignore the finitely many denominator and discriminant primes). This contradicts the factorial identity for all sufficiently large \(n\). If the cubic is a linear factor times an irreducible quadratic, every inert prime away from the fixed bad primes forces its entire valuation of \(n!\) into the linear factor at \(Z\). The total logarithm of this mass is \((1/2+o(1))\log n!\), whereas the linear factor has log size \((1/3+o(1))\log n!\). This uses the same elementary factorial-mass argument as the [fixed-centre cubic exclusion](factorial-cube-root-square-exclusion.md#apply-to-the-genuine-cubic-equation). Thus the cubic splits entirely over \(\mathbb Q\). Its discriminant must be a rational square, which forces \(-3cc'\) to be a rational square. The dyadic count for the resulting fixed polynomial(s) follows from the [uniform polynomial-factorial bound](factorial-polynomial-uniform-count-and-multiplicities.md#a-uniform-dyadic-count).

### The split case has no pair of prime owners

If the cubic splits over \(\mathbb Q\), divide its three roots by \(h\) and call the results \(u,v,w\). Then \(u+v+w=0\) and \(u^2+uv+v^2=3\). Put \(m=\min(v_3(u),v_3(v))\), and write \(u=3^m U,\ v=3^m V\) with \(U,V\in\mathbb Z_3\) and at least one unit. The expression \((U-V)^2+3UV\) has valuation zero if \(U,V\) differ modulo 3, and valuation one if \(U=V\ne0\bmod 3\). Since its valuation plus \(2m\) equals one, we must have \(m=0\), and \(u,v,w\) all give the same nonzero residue \(\sigma\) modulo 3. In particular each rational root \(h u,h v,h w\) is 3-adically integral and congruent to \(\sigma h\bmod3\).

The cubic factorial identity forces \(Z\equiv\sigma h\bmod3\) for all sufficiently large \(n\): after factoring the cubic, its product has positive 3-adic valuation, and all three differences have the same residue. Thus at least one of \(p=(Z-h)/2\) and \(p'=(Z+h)/2\) is divisible by 3. They are large, so they cannot both be prime.

## Separation without any rational centre

In fact the separation of prime owners admits a bound independent of any chosen scale. For fixed \(r\ge2\) and the same finite shift set, take any two distinct primes \(p<p'\) with \(p^r\mid n!+c\) and \(p'^r\mid n!+c'\). For all sufficiently large \(n\) they satisfy
\[
                        p'-p>\eta_r(p^{r+2}/n!)^{1/3}
\]
for a sufficiently small positive \(\eta_r\). In particular, throughout any fixed multiplicative band around \((n!)^{1/(r+1)}\), the separation is \(\gg (n!)^{1/(3(r+1))}\): no choice of a rational centre is needed. The bound becomes nonvacuous when \(p\) is sufficiently above \((n!)^{1/(r+2)}\).

Suppose instead that \(h=p'-p\) is positive and at most the stated bound. Write \(F=n!\), \(q=(F+c)/p^r\) and \(q'=(F+c')/(p+h)^r\). The proposed upper bound and \(p^r\le F+c\) imply \(h\ll p^{2/3}\), and \(h\ge1\) forces \(p\to\infty\). The rational centre may be chosen adaptively by setting \(a=rh,\ b=q-q'\). Here \(q>q'\): if not, \(q'(p+h)^r-q p^r\) is at least \(q((p+h)^r-p^r)\to\infty\), contradicting the fixed difference \(c'-c\). Taylor expansion now gives
\[
 b=O_r(Fh/p^{r+1})+O_{\mathcal C}(p^{-r}),\qquad
 B=a q-bp=O_r(Fh^2/p^{r+1})+O_{\mathcal C}(p^{1-r})
\]
and the same latter bound for \(B'=a q'-b(p+h)\). Crucially \(b(r+1)h+B'-B=0\) exactly by this adaptive choice of \(a\). The second integer comparison above, after division by \(h p^{r-1}\), therefore has error
\[
                   O_r(Fh^3/p^{r+2})+o(1).
\]
Take \(\eta_r\) sufficiently small to obtain \(B'=-b(r+1)h/2\). For \(r\ge3\) the cubic-in-\(h\) term dominates the fixed-shift left side \(a(c'-c)=O_{\mathcal C,r}(h)\), as \(p\to\infty\), \(b\ge1\), and \(h\ge1\). For \(r=2\) the exact relation reads \(b h^2=-4(c'-c)\), leaving a finite list of fixed \(a,b,h\). The cubic classification and the split-case prime argument already proved exclude each such pair for sufficiently large \(n\).

## Uniformity over polylogarithmically many shifts

For any fixed \(L>0\), both prime-owner conclusions hold simultaneously for all nonzero integer shifts \(|c|\le(\log n)^L\). In the coefficient comparisons the contributions of the shifts are still \(o(1)\), because the only nonvacuous windows have \(p\) of factorial size. For \(r\ge3\) the same main term dominates; at \(r=2\) the exact identities give \(h,a,b=(\log n)^{O_L(1)}\), whether the scale was fixed or adaptive. In the adaptive case this uses \(a=2h\) and \(b h^2=-4(c'-c)\); with fixed scale, only \(h\) grows. The first factorial equation gives \(\log p=(1/3+o(1))\log n!\).

For the cubic step, set \(T=bZ\) and use the monic polynomial
\[
       P(T)=T^3-3b^2 h^2 T-4a b^2(c+c'),\qquad
       P(bZ)=8a b^2n!.
\]
The coefficient height and discriminant are bounded by a fixed power of \(\log n\). For an irreducible cubic, the [index-safe local obstruction](factorial-cube-root-square-exclusion.md) supplies a prime \(\ell\ll\sqrt{|\operatorname{disc} P|}\) with no root over \(\mathbb Q_\ell\). In this range \(v_\ell(n!)>2v_\ell(\operatorname{disc} P)\), so the usual resultant bound and strong Hensel lemma give a contradiction. For a linear factor times an irreducible quadratic, the quadratic field discriminant and the bad-prime product are also bounded by fixed powers of \(\log n\), by the factor-height and resultant bounds. Uniformly in such quadratic discriminants, Siegel–Walfisz above \(\exp(\sqrt{\log n})\) gives half the factorial valuation mass in inert primes. Indeed partial summation gives \(\sum (\log\ell)/(\ell-1)=(1/2+o(1))\log n\) on those inert primes up to \(n\), and replacing \(n/(\ell-1)\) by \(v_\ell(n!)\) costs \(O(n)\) in weighted mass. This again exceeds the log size of the linear factor. For a completely split cubic the 3-adic proof is unchanged, since \(v_3(8a n!/b)>0\) uniformly.

The proof does not impose any restriction on a single isolated \(p\) in this window. In particular, it does not upgrade these broad one-owner windows to zero-owner windows.

## Density-one square spacing above the cube-root threshold

Fix a finite set of nonzero shifts and any \(\lambda>0\). For almost every \(n\), any two square-depth prime owners \(p<p'\), with \(p\ge\lambda(n!)^{1/3}\), obey
\[
                  p'-p> n^{1/3-\epsilon}\,(p^4/n!)^{1/3}
\]
for every fixed \(\epsilon>0\). More precisely the number of exceptional rows in \([X,2X]\) with a pair at gap at most \(C(p^4/n!)^{1/3}\) is \(O_{\lambda,\mathcal C,A}((1+C)^3(\log X)^2)\) for \(1\le C\le X^A\). This does not address anything below the stated lower threshold or forbid a single owner.

To see this, keep the adaptive definitions \(a=2h,\ b=q-q'\), with \(h=p'-p\) and \(F=n!\). By the unconditional scale-free gap already proved, \(h>\eta_2 (p^4/F)^{1/3}\), so \(h\gg_\lambda F^{1/9}\). Put
\[
 D=2B'+3b h,\quad Z=2p+h,\quad
 d=c'-c,\quad m=(c+c')/2.
\]
Expanding the difference and average of the two factorial identities about the midpoint gives the exact identities
\[
             D Z=b h^2+4d,\qquad
        16h(F+m)= b Z(Z^2-3h^2)+D(Z^2+h^2).
\]
The previously bounded second-coefficient error now gives \(|D|=O(1+C^3)\), rather than forcing zero. If \(D=0\), the first identity forces \(b h^2=-4d\), impossible at exponential \(h\). If \(d=0\), that identity gives \(h\mid 2Dp\) and \(h\mid 2Dp'\), so \(h\mid 2D\) by primality, also impossible.

Substitute \(DZ=bh^2+4d\) in the average and multiply by \(D^3\). The resulting identity is
\[
\begin{split}
16h(F+m)D^3
={}& b U^3-3 b h^2 D^2 U+D^2 U^2+D^4h^2,\\
 &U=bh^2+4d .
\end{split}
\]
Modulo \(h\) this forces \(h\mid16d^2(4bd+D^2)\). Write \(K=16d^2(4bd+D^2)/h\). The Taylor bound \(b\ll Fh/p^3\ll_\lambda h\) gives \(|K|\ll_{\lambda,\mathcal C}1\) directly from \(K=64d^3 b/h+16d^2D^2/h\), since \(D\) is polynomial in \(X\) and \(h\) is exponentially large. For each \((D,K)\), \(b=K h/(64d^3)-D^2/(4d)\). Substituting this affine form annihilates the constant term on the right of the displayed identity, so division by \(h\) gives a fixed rational polynomial in \(h\), of degree nine if \(K\ne0\) and of degree five otherwise. Its coefficient height and denominator are polynomial in \(X\), after clearing denominators, and its right side is a fixed nonzero rational multiple of \(F\) after absorbing the constant \(m\). The [uniform polynomial-factorial bound](factorial-polynomial-uniform-count-and-multiplicities.md#a-uniform-dyadic-count) counts \(O_{A}((\log X)^2)\) rows for each of the \(O((1+C)^3)\) choices of \((D,K)\). For \(0<\epsilon<1/3\), taking \(C=X^{1/3-\epsilon}\) with a fixed constant factor as needed for the dyad yields the stated density-one assertion. Larger \(\epsilon\) follow from any smaller positive choice.

## Pointwise square spacing well above the cube-root centre

The following are the first cases of the [fixed-level Dickson hierarchy](factorial-square-owner-dickson-hierarchy.md). They are included here with their low-degree calculations.

Fix the finite shift set. For some constants \(R_0>0,\eta_0>0\), all sufficiently large \(n\) have the following pointwise bound. If two distinct prime-square owners \(p<p+h\) have \(p\ge R_0 F^{1/3}\), with \(F=n!\), then
\[
                         h>\eta_0 (p^4/F)^{2/5}.
\]
This improves the local exponent \(1/3\) to \(2/5\) in that upper range, for the two-owner problem.

To prove it put \(L=(p^4/F)^{1/3}\). Suppose the new gap bound fails, so \(h\le\eta_0 L^{6/5}\). This is \(o(p)\), since \(p^2\le F+O(1)\), and the earlier spacing already gives \(h\gg L\). The same centered variables \(D,Z,d,m,b\) from the density-one argument have
\[
                 b/h=(2+o(1))F/p^3,\qquad |D|\ll h^3/L^3 .
\]
Indeed the second-coefficient comparison gives
\(|D|\ll (b h^2+|B'|h)/p+O(1/p)\), with \(b\ll Fh/p^3\), \(B'\ll Fh^2/p^3+O(1/p)\). In the case \(d=0\) the identity \(D Z=b h^2\) gives \(h\mid2D\) by the primality of the two owners, and hence a contradiction since \(|D|/h\ll L^{-3/5}\) (and \(D=0\) would force \(b h^2=0\)). If \(d\ne0\), the integral ratio parameter satisfies
\[
         K=64d^3 b/h+16d^2D^2/h,\qquad
         |D|^2/h\ll h^5/L^6\le C\eta_0^5.
\]
First choose \(R_0\) large and then \(\eta_0\) small, in terms of the fixed shifts, so \(|K|<1\). Thus \(K=0\).

Set \(t=h/2,\ z=Z/2,\ \delta=D/2\). The last identity gives \(bd=-\delta^2\), so \(\delta\ne0\), and the difference identity gives \(\delta z=b t^2+d\). The average identity is \(4t(F+m)=b z(z^2-3t^2)+\delta(z^2+t^2)\). Substitute \(U=bt/\delta\) to obtain
\[
                    F+m=-\frac d4 D_5(U),\qquad
                     D_5(U)=U^5-5U^3+5U .
\]
If \(U\) has reduced denominator \(v\), the monic integer polynomial \(D_5(U)\) has reduced denominator exactly \(v^5\). The displayed equation forces \(v^5\mid |d|\), giving a fixed finite menu of denominators independent of \(b,D\).

Consider the fixed polynomial \(D_5(U)+4m/d\). Its nonconstant turning values are \(\pm2\), each reached twice, as follows also from \(D_5(\lambda+\lambda^{-1})=\lambda^5+\lambda^{-5}\). Since \(c,c'\ne0\), the target \(-4m/d\) is not \(\pm2\), and the polynomial is separable with discriminant squareclass 5. It has at most one rational root: if distinct rationals \(U,V\) have equal \(D_5\)-value, write \(U=\lambda+\lambda^{-1}\) and \(V=\mu+\mu^{-1}\). The identity implies that \(\mu/\lambda\) or \(\mu\lambda\) is a nontrivial fifth root of unity. But \(\lambda,\mu\) each have degree at most two over \(\mathbb Q\); their compositum cannot contain the cyclic quartic field of fifth roots of unity, since its Galois group has exponent at most two.

The [fixed-quintic argument at higher depth](factorial-higher-depth-little-omega-spacing.md#the-bounded-gap-quintic-at-depth-three) uses exactly these properties to contradict a factorial equation. An irreducible quintic has a 5-cycle; a factorization of degrees 2 and 3 has disjoint splitting fields because the discriminant squareclass is not one. In those cases a fixed simultaneous derangement prime forbids the equation. In cases with one linear factor and a quartic or two quadratics, at least a quarter of the primes avoid every root on the other factors, forcing more factorial valuation mass into the linear factor than its log size \((1/5+o(1))\log F\). The finitely many allowed denominators of \(U\) are omitted in these prime tests. All cases are impossible, proving the claimed upper-range separation.

### Farther up the square-owner range

For sufficiently large fixed \(P_0\) and sufficiently small fixed \(\eta_1>0\), if \(p\ge P_0 F^{2/5}\) then the pointwise upper-range bound strengthens to
\[
                              h>\eta_1(p^{12}/F^3)^{1/7}.
\]
This improves the preceding exponent on this higher band, again only for pairs of owners.

Suppose instead that \(h\le\eta_1(p^{12}/F^3)^{1/7}\). Then \(h/p=O(F^{-1/14})\), and the previously proved lower gap ensures \(h\) is of factorial size. As before \(b/h\sim2F/p^3=o(1)\), and \(DZ=bh^2+4d\) gives \(D\asymp bh^2/p\asymp Fh^3/p^4>0\). If \(d=0\), then \(h\mid2D\) as before, while \(D/h=O(Fh^2/p^4)=o(1)\), so this case is impossible. If \(K=0\), the fixed degree-five argument already applies. Otherwise \(K\asymp D^2/h>0\), by the integer ratio identity and \(b/h=o(1)\).

From \(Kh=16d^2D^2+64d^3b\) and \(DZ=bh^2+4d\), multiply the latter by \(K^2\) and reduce modulo \(D\). This shows
\[
                        D\mid 4096d^6 b^3+4d K^2 .
\]
But
\[
              b^3/D\ll F^2/p^5\le P_0^{-5},\qquad
              K^2/D\ll D^3/h^2\ll F^3h^7/p^{12}\le \eta_1^7.
\]
Take \(P_0\) sufficiently large and \(\eta_1\) sufficiently small, in terms of the fixed shifts. The multiple of \(D\) is then smaller than \(D\) in absolute value, so it is zero. Hence \(K^2=-1024d^5 b^3\). In particular \(d<0\) and \(W=K/(16d^2b)>0\) is rational with \(W^2=-4db\).
Define \(U=D/W\), \(G=U^3-2U\), and \(V=U^2-1\). The difference equation gives \(h=(W/b)V\) and \(Z=(W/b)G\). Substitute in the average equation:
\[
     F+m=-\frac d4 D_7(U),\qquad
     D_7(U)=U^7-7U^5+14U^3-7U,
\]
using \(G(G^2-3V^2)+U(G^2+V^2)=V D_7(U)\). Although \(W\) can vary, the reduced denominator \(v\) of \(U\) satisfies \(v^7\mid |d|\), by monicity of \(D_7\) and the displayed equation.

For clarity, a single Galois argument applies to this Dickson polynomial and to \(D_5\) above. Let \(k=5\) or \(7\), and write \(D_k(\lambda+\lambda^{-1})=\lambda^k+\lambda^{-k}\). For fixed target \(A=-4m/d\ne\pm2\), the distinct roots of \(D_k(U)=A\) are \(\lambda\zeta^i+\lambda^{-1}\zeta^{-i}\), \(i\in\mathbb F_k\), where \(\zeta\) is a primitive \(k\)-th root of unity and \(\lambda^k+\lambda^{-k}=A\). An automorphism sends \(\zeta\) to \(\zeta^j\) and \(\lambda\) to \(\lambda^{\pm1}\zeta^a\); thus the action on the \(k\) roots is an affine group on \(\mathbb F_k\). If it contains a nontrivial translation, a derangement prime forbids the factorial congruence. Otherwise it embeds in the multiplicative group and has a common fixed point, by averaging any orbit (its order is coprime to \(k\)). Every nonidentity element fixes only that point. The group is not trivial: two distinct rational roots would put a primitive \(k\)-th root of unity in a compositum of two fields of degree at most two, impossible for \(k=5,7\). Thus at least half of the primes, by Chebotarev, have a unique possible root on the linear factor. Its factorial valuation mass is at least \((1/2+o(1))\log F\), whereas the linear factor's logarithmic size is \((1/k+o(1))\log F\). This contradiction rules out the degree-seven equation and proves the stated stronger upper-range bound.

### A further divisor step

For sufficiently large fixed \(P_1\) and sufficiently small fixed \(\eta_2>0\), the pointwise estimate for \(p\ge P_1 F^{3/7}\) improves further to
\[
                              h>\eta_2(p^{16}/F^4)^{1/9}.
\]
Suppose the bound fails. We again have \(h=o(p)\); the cases \(d=0\) and \(K=0\) are excluded as above. Put \(J=(K^2+1024d^5 b^3)/D\). The preceding divisor identity puts \(J\) on the fixed lattice \((4d)^{-1}\mathbb Z\). If \(J=0\), the degree-seven identity already forbids the pair. Otherwise \(b^3/D\ll F^2/p^5=o(1)\) gives \(J\asymp K^2/D>0\).

We have \(K h=16d^2(D^2+4db)\) and \(D J=K^2+1024d^5 b^3\). Squaring the latter modulo \(K\) and using the former gives
\[
       K\mid 64d^3 b\big((4dJ)^2+(4d)^2 2^{18}d^9 b^5\big).
\]
The displayed scaling clears the fixed denominator of \(J\). Also \(\gcd(K,b)=O_d(1)\). Indeed \(\gcd(D,b)\mid4d\) by \(DZ=bh^2+4d\); for any prime with \(v_\ell(b)>2v_\ell(4d)\), the \(D^2\) term controls the valuation of \(K h=16d^2(D^2+4db)\), bounding \(v_\ell(K)\le4v_\ell(4d)\). At smaller valuations the bound follows from \(v_\ell(b)\) itself. Thus the bracket, if nonzero, has size at least \(K/O_d(1)\). But
\[
       J^2/K\ll K^3/D^2\ll F^4h^9/p^{16}\le \eta_2^9,\qquad
       b^5/K\ll F^3/p^7\le P_1^{-7}.
\]
With the stated choices this forces \(J^2=-2^{18}d^9 b^5\).

Set \(W=J/(256d^4b^2)>0\) and \(U=bK/W^5\). Then \(W^2=-4db\), and the two divisor identities give
\[
                 D=W(U^2-1),\quad h=(W/b)(U^3-2U),\quad
                            Z=(W/b)(U^4-3U^2+1).
\]
Substitution in the average equation yields
\[
        F+m=-\frac d4 D_9(U),\qquad
        D_9(U)=U^9-9U^7+27U^5-30U^3+9U .
\]
Indeed, if \(w=U^3-2U\), \(g=U^4-3U^2+1\), then \(U^2-1=Uw-g\), and the resulting numerator divided by \(w\) is \(U(g^2+w^2)-4gw=D_9(U)\). The denominator \(v\) of \(U\) obeys \(v^9\mid |d|\), as before.

The corresponding affine action is now on \(\mathbb Z/9\mathbb Z\) rather than a prime field. A nontrivial translation is a derangement. If there are no translations, the group injects into the cyclic unit group of order six. If its generator is a derangement we are done; otherwise translate a fixed point of the generator to zero so the group acts by multiplication. A subgroup of even order has at least half its elements congruent to \(-1\bmod3\), each fixing just the common point zero. An order-three subgroup has nonidentity elements fixing exactly the same three common points, at a proportion two-thirds of the primes. The trivial group is impossible: rationality of all nine roots would in particular force a primitive ninth root of unity into the compositum of two quadratic fields by taking neighboring root labels. Thus in every non-derangement case the factorial valuation mass forced into the common rational linear factors exceeds their total logarithmic size, respectively \(1/9\) or \(3/9\) of \(\log F\). This excludes the degree-nine equation and proves the bound.
