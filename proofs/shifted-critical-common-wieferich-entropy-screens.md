# Fully rough successors and common-Wieferich entropy screens for fixed \(2^n\pm3\)

*AI-assisted partial proof, 23 December 2026. This excludes actual square owners in the stated finite rank/period horizons; it does not resolve either fixed-shift singleton tail of Erdős #1102.*

For either fixed \(c=3\) or \(-3\), a supporting prime \(p>3\) has \(-c\in\langle2\bmod p\rangle\). Put
\[
 d=\operatorname{ord}_p(2),\quad b=\operatorname{ord}_p(-2c),
 \quad b_0=\operatorname{ord}_p(-c),\quad e_0=d/b .
\]
We write \(e_0\) for the integer order drop, to distinguish it from \(\exp(1)\). At an actual square hit \(p^2\mid2^n+c\),
\[
                     e_0=\gcd(d,n+1).
\]
An ordinary prime has true square-hit period \(T=pd\). Otherwise an actual hit requires a common-Wieferich prime to bases 2 and 3, and its true period is \(T=d\). In each case there is at most one square-hit residue class modulo \(T\). Write \(a\) for the corresponding residue of \(m=n+1\) modulo \(T\), \(g=\gcd(a,T)\), \(q=T/g\). In the ordinary case \(g=e_0\) or \(pe_0\), with \(q=pb\) or \(b\), respectively; in the common-Wieferich case \(g=e_0,\ q=b\). These relations apply to actual classes, not merely to tame candidates.

## 1. Statement

Take any \(3/5\le\rho<1\), or conditional on the [named independently checked two-generator Dedekind ERH](https://math.mit.edu/~drew/erh/) any \(9/16\le\rho<1\). Put \(A=1/(1-\rho)>2\), \(L=\log X\), \(Y=\log y\), \(u=L/Y\), and fix \(0<\nu<A/2,\ y'=L^\nu\). For \(0<\theta\le1/2\), define
\[
 F_\theta(t)=\theta t\log(\theta t)
       -(1-(1-\theta)t)\log(1-(1-\theta)t),\qquad
 B_\theta=\max\left(0,\sup_{0<t<1}F_\theta(t)/t\right).
\]
Adopt any one of the following smoothness choices:
* if \(\theta>1/\exp(1)\), \(y=(\exp(1)A)^{-A}L^A\exp(-\eta/(\log L)^2)\) for any fixed \(\eta<A/2\);
* for every \(\theta>0\), \(y=CL^A\) for a fixed \(C\) with \(B=1+\log A+\log C/A>B_\theta\);
* at \(\theta=1/\exp(1)\), \(y=(\exp(1)A)^{-A}L^A\exp(K(\log Y_*)^2/Y_*^2)\), where \(Y_*=\log((\exp(1)A)^{-A}L^A)\) and \(K>0\) is a sufficiently large fixed constant.

Put
\[
 P_0=\lfloor(\log\log L)/100\rfloor,\qquad
 Q=\operatorname{lcm}(1,\ldots,P_0)^2,\qquad
 S_r=\Psi(X,[y',y]),\quad S_*=S_r/\varphi(Q).
\]
The family of rows now satisfies \(n=m-1\) with \(m\equiv1\bmod Q\), not the multiplicative anchor \(n+1=Mm\) in the preceding rough-successor theorem.

For each sign, let \(\mathcal W\) be any prescribed fixed family of actual supporting common-Wieferich primes with
\[
 \#\{p\in\mathcal W:d\le D\}\ll D^\rho/\log(2D),\qquad
 e_0>1,\qquad b\ge d^\theta .                                      \tag{1}
\]
There is **no hypothesis of summability of \(1/\varphi(b)\)**. One may also include a fixed family satisfying the same rank count, with \(e_0=1\) and \(b_0\ge d^\beta\) for some fixed \(\beta>\rho\).

**Theorem.** There are \(\gg S_*\) distinct actual \(n\in[X,2X]\) with \(m=n+1\) squarefree and all its prime factors in \([y',y]\), no square owner \(p\le P_0\), and simultaneously for both signs:
\[
 \begin{array}{ll}
 \text{ordinary true period }T=pd\le o((S_*\log S_*)^{1/\rho}),\\
 \text{prescribed common-Wieferich true period }T=d\le o((S_*\log S_*)^{1/\rho})
       \quad(p\in\mathcal W),
 \end{array}
\]
are completely screened. The ordinary prime-height cutoff \(p\le o(S_*\log S_*)\), the moderate-index period cutoff \(pd\le o((S_*\log S_*)^2)\), and the earlier unconditional Ford period gain continue to hold as in the [critical ordinary screen](shifted-smooth-prime-exponents-actual-square-sieve.md), using \(S_*\) and the respective sharper ordinary endpoint counts there. All little-oh horizons are arbitrary prescribed functions satisfying the stated growth bounds.

In particular, **every remaining possible actual owner at every prime height and native depth, whether ordinary or common-Wieferich, has squarefree \(e_0=\gcd(d,n+1)\) and either \(e_0=1\) or all its prime factors are in \([L^\nu,y]\)**. The earlier small-prime part dividing \(M\) is no longer present. No common-Wieferich rarity assumption is made.

In the first smoothness choice,
\[
 \log S_*=\rho L+(A^2/2-\eta A+o(1))L/Y^3;
\]
in the second, \(\log S_*=\rho L+Bu+o(u)\); and in the third, with \(B=1+\log A+Y/A-\log L\),
\[
 B=(K/A+o(1))(\log Y)^2/Y^2,\qquad
 \log S_*=\rho L+Bu+o(Bu).
\]
Each gives a superlinear complete period horizon.

## 2. A congruence anchor preserving full roughness

The prime number theorem gives \(Q=(\log L)^{1/50+o(1)}\), so \(Q\) is a fixed power of \(\log y\), with prime factors below \(y'\). The [Matthiesen–Wang rough-smooth estimates](https://arxiv.org/abs/2211.16892), Lemmas 3.3 and 3.4, apply because \(A>2\) and \(\nu<A/2\). For the smooth saddle \(\alpha=\alpha(X,y)\), they give
\[
 S_r=(1+o(1))\Psi(X,y)\prod_{\ell<y'}(1-\ell^{-\alpha}),\quad
 \Psi(2X/h,[y',y])\ll S_rh^{-\alpha}\quad(1\le h\le X/y).       \tag{2}
\]
They also give \(\Psi(X/h,[y',y])=(1+o(1))S_rh^{-\alpha}\) for \(1\le h\le\exp(L^{1/3})\). In these formulas \(\alpha=\rho+O(1/Y)\) for the choices in Section 1. The omitted Euler product has logarithm of absolute value \(O(L^{\nu/A+o(1)})\); the \(\log\varphi(Q)\) loss is only \(O(\log\log L)\). Thus both losses are negligible at the stated surplus scales. The smooth saddle expansions for the first two choices were established in the preceding [rough-critical note](shifted-rough-critical-successor-screens.md). The same PNT expansion works for every fixed \(\rho>1/2\) with \(A=1/(1-\rho)\), not just the two minimal endpoints. The third expansion is verified in Section 6.

For a direct lower bound in the new progression, take rough-smooth \(w\in[2X/y,(5/2)X/y]\). Equation (2) and its ratio form show that their number is \(\gg S_r y^{-\alpha}\): the two endpoints have asymptotic counts in the fixed ratio \((5/4)^\rho>1\). Each \(w\) is coprime to \(Q\). The Siegel–Walfisz prime number theorem supplies \(\gg y/(\varphi(Q)Y)\) primes \(\ell\in[3y/5,3y/4]\) with \(\ell\equiv w^{-1}\bmod Q\), uniformly over these reduced classes, since \(Q\ll(\log y)^1\). Then \(m=\ell w\in[6X/5,15X/8]\), belongs to the rough-smooth alphabet and is \(1\bmod Q\). Each such \(m\) occurs in at most \(O(u)\) decompositions, since every such \(\ell\) has log size \(Y+O(1)\). The saddle equation gives \(y^{1-\alpha}\asymp L=uY\). Consequently we obtain \(\gg S_*\) candidates \(n=m-1\in[X,2X]\).

For \(p>3,\ p\le P_0\), the unit order modulo \(p^2\) divides \(p(p-1)\mid Q\), so \(2^n\equiv1\bmod p^2\). Neither \(1+3=4\) nor \(1-3=-2\) is divisible by \(p\). Primes 2 and 3 never divide the signed values for \(n\ge1\). Thus all small primes really are screened with this anchor.

Restrict to squarefree \(m\): the loss is \(\ll S_r\sum_{\ell\ge y'}\ell^{-2a_0}=o(S_*)\) by (2), for any fixed \(1/2<a_0<\rho\). Impose the two simultaneous typicality conditions of the preceding rough-critical proof: (a) at least \(R=\lfloor L^{1/8}\rfloor\) distinct prime factors in every full dyadic bin above \(z_0\), the least power of two \(\ge L^\omega\), where \(\max(\nu,A/4)<\omega<A/2\); (b) \(\gg u\) distinct prime factors in \([y/2,y]\). Under the tilted independent geometric prime measure on the rough alphabet, the prime-presence means are \(\ell^{-\alpha}\); in each dyadic bin the total mean is \(\gg L^{1/4+o(1)}/Y\), and on the top half it is \((1-2^{-1/A}+o(1))u\). Chernoff gives exceptional probabilities exponentially small in a positive power of \(L\). Conversion to an actual count costs \(O(\sqrt{LY})S_r\) by the HT prefactor and (2), so both exceptional counts are \(o(S_*)\). A near-full high-prime typicality condition is **not** needed in the proof below.

## 3. Small reduced moduli: remove the reciprocal-tail hypothesis for \(e_0>1\)

For any compatible square phase, \(g\mid m\), hence \(g\) lies in the rough alphabet and \((g,Q)=1\). The quotient \(m/g\) belongs to a reduced class modulo \(q\) and also \(g^{-1}\bmod Q\). These can be combined into one reduced class modulo \(J_q=\operatorname{lcm}(q,Q)\), or are incompatible.

Take \(T_0=\exp(c_0(\log L)^2)\), for a sufficiently small constant \(c_0>0\). If \(T\le T_0,\ q\le y^{3/4}\), removing \(g\) consumes only \(O(\log L)\) top-half prime factors, leaving \(\gg u\) such factors in each typical \(m/g\). Count \(m/g=\ell w\) with \(\ell\in[y/2,y]\). For each \(w\le4X/(gy)\) in the rough alphabet, invertible modulo \(J_q\), the prime \(\ell\) lies in a single reduced class. Since \(J_q\le qQ\le y^{4/5}\) eventually, Brun–Titchmarsh gives \(O(y/(\varphi(J_q)Y))\) possible \(\ell\). Divide by the \(\gg u\) factor multiplicity and apply (2), with \(gy\ll T_0 y\ll X/y\). The resulting bound, including \(q=1\), is
\[
     \ll \frac{S_r g^{-\alpha}}{\varphi(J_q)}
      = S_*\,g^{-\alpha}\frac{\varphi((q,Q))}{\varphi(q)}.       \tag{3}
\]
The comparison constants are fixed. This estimate uses no rough-smooth distribution theorem for growing moduli.

We use the following elementary quantitative reciprocal-order tail, valid for any fixed integer \(v\), \(|v|>1\), and \(a_0>1/2\):
\[
 \sum_{p\ge V,\,p\nmid v}\frac{p^{-a_0}\log\log(3p)}
                                    {\operatorname{ord}_p(v)}
       \ll_{v,a_0} V^{1/2-a_0}(\log(3V))^{O(1)}.               \tag{4}
\]
Indeed in a prime dyad \([P,2P]\), those of order at most \(2U\) divide the nonzero product of \(v^j-1\) for \(j\le2U\), whose log absolute value is \(O(U^2)\). Thus each order dyad \(U\le\sqrt P\) has \(O(U^2/\log P)\) primes, of weighted cost \(O(P^{-a_0}U\log\log P/\log P)\); sum geometrically. Orders above \(\sqrt P\) use the trivial count \(O(P)\). Summing the prime dyads proves (4).

For ordinary \(p>P_0\), if \(g>1\) then \(p\ge y'\): either \(p\mid g\mid m\) or \(e_0>1\) divides \(m\) and \(p>d\ge e_0\ge y'\). Also \(g^{-\alpha}/\varphi(q)\ll p^{-a_0}/\varphi(b)\), by the two exact alternatives \(q=pb,b\). In (3) we can bound the extra factor \(\varphi((q,Q))\le Q\) and use (4) with \(v=-2c\); the tail from \(y'\) is power-saving in \(L\), beating \(Q=(\log L)^{O(1)}\). If \(g=1\), then \(q=pd,\ b=d\). As \(p>P_0\), \(p\nmid Q\). Put \(h=(d,Q)=(q,Q)\). An actual row is \(n=m-1\equiv0\bmod h\), so \(2^n=-c\bmod p\) implies \(b_0\mid d/h\). Using \(\varphi(xy)\ge\varphi(x)\varphi(y)\) and totient monotonicity under divisibility, (3) costs at most
\[
                O(S_*/((p-1)\varphi(b_0))).
\]
Its tail is \(o(S_*)\) by (4) with \(v=-c\). This controls every ordinary small-\(q\) phase, even when \(Q\) and \(d\) have a large common divisor.

For a common-Wieferich prime from (1), \(g=e_0>1,\ q=b,\ gq=d\). A compatible rough row forces \(g\ge y'\), hence \(d\ge y'\). In a rank dyad \(D\le d<2D\),
\[
 g^{-\alpha}/\varphi(q)
       \ll D^{-\alpha} b^{\alpha-1}\log\log(3D)
       \ll D^{-\alpha-\theta(1-\alpha)}\log\log(3D).
\]
Summing (3) with the rank count (1) costs at most
\[
 S_* Q\sum_{D\ge y'\ {\rm dyadic}}
       D^{\rho-\alpha-\theta(1-\alpha)}(\log(3D))^{O(1)}
       =o(S_*),
\]
since the exponent tends to the strictly negative \(-\theta(1-\rho)\). This proves the claimed removal of the reciprocal-anchor hypothesis. For the optional \(e_0=1\) family, (3) instead costs \(O(S_*/\varphi(b_0))\) by the same \(h=(d,Q)\) argument; the rank count and \(b_0\ge d^\beta,\ \beta>\rho\) give a convergent dyadic tail from \(d\ge\log_2 P_0\to\infty\), since \(p\mid2^d-1\).

## 4. The divisor count and the intermediate and sparse period ranges

We combine the two families and signs using the count
\[
                  N(U)\ll U^\rho/\log(2U).                    \tag{5}
\]
For ordinary primes the unconditional \(3/5\) and named-ERH \(9/16\) inputs are exactly those in the [previous critical note](shifted-smooth-prime-exponents-actual-square-sieve.md); a larger \(\rho\) preserves the bound. The common-Wieferich count is (1). For a compatible typical \(m\), if it supplies at least \(D_1\) distinct divisors \(v\mid m/g\) in \([q,Hq]\), the count of compatible \(m\) is
\[
             O((H+1)\Psi(2X/T,[y',y])/D_1).                   \tag{6}
\]
Indeed \(m/g=vw\), so \(w\le2X/T\), and for fixed \(w\), \(v\) belongs to one reduced class modulo \(q\). Discarding the additional congruence modulo \(Q\) in this bound only costs the polylogarithmic comparison \(S_r/S_*=\varphi(Q)\).

Fix \(h_0>0\) so \((\rho-\alpha)_+\le h_0/\log L\). Choose \(0<c_0<1/(128h_0)\). For \(T\le T_0,\ q>y^{3/4}\), the previous dyadic divisor reservoir argument supplies \(\gg R\) divisors \(v\in[q,4q]\): if \(q>y/4\), multiply distinct factors in the first bin until the residual target first falls below \(y/4\); the residual is then \(>y/(8z_0)>2z_0\). Otherwise use the terminal bin directly, as \(q\gg z_0\). The next full dyadic bin is below \(y\); deleting \(g\) and the greedy factors consumes only \(O(\log L)\) of its \(R\) distinct factors. By (2), (5), and (6), all these periods cost
\[
 \ll S_*\,\varphi(Q)R^{-1}T_0^{(\rho-\alpha)_+}
                            (1+\log\log T_0)=o(S_*).
\]

For \(T>T_0\) ordinary primes have \(p>y\), hence \(p\nmid m\) and \(q=pb\ge p\ge\sqrt T\). By (1) and the optional \(e_0=1\) condition, every considered prime therefore satisfies \(q\ge T^\theta\). Put \(t=\log T/L,\ s=\log g/L\); then \(s\le(1-\theta)t\). Fix \(c_\nu>0\) with \(\log y'\ge c_\nu Y\) for large \(X\). For \(0<t<\delta\) sufficiently small and fixed, \(m/g\) has at least \(u/2\) distinct prime factors, since \(m\) is squarefree and its log size after division is at least \((1-\delta)L+O(1)\). Take \(k=\lfloor\log q/Y\rfloor\), with
\[
          \theta\log T/(3A\log L)\le k\le2\delta u
\]
eventually, since \(\log T\ge c_0(\log L)^2\). Each \(k\)-subset of these factors has log product at most \(\log q\). Extend using unused factors until the product lies in \([q,yq]\); no more than \(O_\nu(k)\) new factors suffice, because each supplies at least \(c_\nu Y\). There are enough unused factors as \(\delta\) is small; the full retained product exceeds \(q\). For a fixed final divisor the initial subsets are among its \(O_\nu(k)\) factors, so \(D_1\ge(u/(C_\nu k))^k\) for some fixed \(C_\nu\). Choose \(\delta\) so small that
\[
      \log(1/(2C_\nu\delta))>
                      (3A/\theta)(h_0+(A+4)/c_0).
\]
Then \(D_1\ge\exp((h_0+(A+4)/c_0)\log T/\log L)\). Use (2) in (6) with \(H=y\). By (5), each such dyad costs \(O(S_r L^{-3+o(1)})\); there are \(O(L)\) dyads, so the total is \(o(S_*)\). This avoids the high-prime typicality hypothesis even in the sparse range.

## 5. Weighted subset entropy for true central and near-end periods

Here is an elementary uniform reservoir for \(T\le X,\ t\ge\delta,\ a_1=1-t\ge c_2/Y^3\), where \(c_2>0\) is fixed. Write the distinct prime logs of \(m/g\) as \(x_1,\ldots,x_N\), each between \(c_\nu Y\) and \(Y\), with
\[
 P=\sum x_i=\log(m/g)=(1-s)L+O(1),\quad
 W=\log(m/T)=a_1 L+O(1).
\]
We have \(N\asymp u\), mean \(\mu=P/N\asymp Y\), \(W/P\gg a_1\) and \(1-W/P=\log q/P\gg_{\delta,\theta}1\). Put \(k_0=W/\mu\). Choose
\[
 k=\lfloor k_0-C_1\sqrt{k_0}\rfloor
\]
with fixed \(C_1>4/c_\nu\). Uniformly in this range \(k_0\gg u/Y^3\to\infty\), and a uniformly random \(k\)-subset has sum of mean \(k\mu\) and variance at most \(kY^2\) (the finite-population sampling-without-replacement variance formula). By Chebyshev, at least half the subsets have sums between \(W-O(Y\sqrt{k_0})\) and \(W\), as the gap between \(W\) and the mean is at least \(4Y\sqrt{k_0}\) and at most \(O(Y\sqrt{k_0})\). Append unused prime factors until the log sum first reaches \(W-Y\), if necessary. Each factor has log at least \(c_\nu Y\) and at most \(Y\), so the final sum is in \([W-Y,W]\) and at most \(O_\nu(\sqrt{k_0})\) additions suffice. The retained mass and \(N-k\gg u\) ensure availability. Every such final divisor \(w\mid m/g\) has \(m/(gw)\in[q,yq]\). A fixed final \(w\) arises from at most \(\binom{k+O(\sqrt{k_0})}{k}\) subsets, since the prime factors are distinct.

Let \(H_2(z)=-z\log z-(1-z)\log(1-z)\). Stirling and \(N\ge P/Y\) yield at least \(D_1\) complementary divisors in (6) with \(H=y\), where
\[
 \begin{aligned}
 \log D_1
 &\ge N H_2(W/P)-O(\sqrt u\log u)\\
 &\ge (1-s)uH_2\!\left(\frac{1-t}{1-s}\right)
                                 -O(\sqrt u\log u).            \tag{7}
 \end{aligned}
\]
For the first line the entropy derivative in the relevant range is \(O(\log u)\), \(k-k_0=O(\sqrt u)\), and the collision-binomial log is \(O(\sqrt u\log u)\). For the second the \(O(1)\) errors in \(P,W\) produce only \(O(\log u)\) further errors. In particular the total error is \(o(u/Y^j)\) for every fixed \(j\), uniformly down to \(a_1\ge c_2/Y^3\). This proof uses the complete rough alphabet and actual squarefree factorization, not an arbitrary-modulus equidistribution theorem.

For fixed central \(t\in[\delta,1-\delta_2]\), the saddle estimate of the critical ordinary note gives
\[
 \log\!\left(T^\rho\Psi(2X/T,y)/S_*\right)
       =u[-Bt-(1-t)\log(1-t)+o(1)],                           \tag{8}
\]
where \(B=1+\log A+\log C/A\) for fixed \(C\), and \(B=o(1)\) for the moving critical choices. The rough Euler and progression losses are \(o(u)\). Subtracting (7), the exponent in units \(u\) is bounded by
\[
 -Bt+(t-s)\log(t-s)-(1-s)\log(1-s)
       \le -Bt+F_\theta(t),                                  \tag{9}
\]
because the expression increases in \(s\le(1-\theta)t\), with derivative \(\log((1-s)/(t-s))\). Also, if \(r=1-(1-\theta)t\), direct differentiation gives
\[
              (F_\theta(t)/t)'=\frac{t+\log r}{t^2}.
\]
The numerator is strictly concave in \(t\), vanishes at zero, has derivative \(\theta>0\) there, and takes the value \(1+\log\theta\) at one. Therefore for \(\theta\ge1/\exp(1)\), \(F_\theta(t)<0\) for \(0<t<1\), and \(B_\theta=0\). For \(\theta<1/\exp(1)\), there is a unique interior maximizer \(t_*\), satisfying \(1-(1-\theta)t_*=\exp(-t_*)\), and
\[
 B_\theta=\exp(-t_*)+\theta\log(\theta t_*)<1.
\]
It is positive because \(F_\theta(1)=0\) and \(F'_\theta(1)=1+\log\theta<0\). Under any choice in Section 1, (9) is uniformly strictly negative on the fixed central interval. The errors in (7)–(8) and \(\log(y+1)\) are \(o(u)\). Thus (5)–(6) show these central periods cost \(o(S_*)\).

## 6. The near-end window and endpoint counts

For fixed \(B>B_\theta\ge0\), the positive \(Bu\) surplus allows the same Rankin end estimate as the critical ordinary proof. For large fixed \(h>0\) and small \(\delta_2>0\), take \(\sigma=\rho+h/Y\). Then \(\log\zeta(\sigma,y)=(\exp(B-1-h)+o(1))u\) and, for \(1-\delta_2\le t\le1\),
\[
  T^\rho\Psi(2X/T,y)\le X^\rho
             \exp((h\delta_2+\exp(B-1-h)+o(1))u).
\]
Choose \(h,\delta_2\) to make the coefficient \(<B/4\). One divisor \(v\in[q,yq]\) always exists by greedily multiplying factors of \(m/g\), since \(m\ge X\ge T\). Equations (5)–(6) then bound the end cost by \(o(S_*)\).

For the first moving critical choice, put \(K_\eta=A^2/2-\eta A>0\), and choose \(c_2>0\) with \((1-\rho)c_2<K_\eta/2\). The raw recurrence contribution for \(T\ge X\exp(-c_2 L/Y^3)\) is
\[
 \ll X\sum_{T\ge X\exp(-c_2L/Y^3)}1/T
   \ll X^\rho\exp((1-\rho)c_2 L/Y^3)=o(S_*),                 \tag{10}
\]
using (5). For the remaining end window \(c_2/Y^3\le a_1=1-t\le\delta_2\), the saddle bound from the preceding exact-critical proof is uniform:
\[
       T^\rho\Psi(2X/T,y)
          \le X^\rho\exp(a_1u(-\log a_1+o(1))).
\]
It follows directly from \(\alpha(2X/T,y)=\rho-(1+\log a_1+o(1))/Y\) and \(\log\zeta(\alpha(2X/T,y),y)=(1+o(1))a_1u\), since \(|\log a_1|=O(\log Y)\) and \(a_1u\gg L/Y^4\). Combining with (7) leaves the exponent at most \(uF_\theta(1-a_1)+o(a_1u)\) relative to \(X^\rho\). Here \(F_\theta(1-a_1)\le-c a_1\) when \(\theta>1/\exp(1)\), by \(F_\theta(1)=0,\ F'_\theta(1)>0\) and sufficiently small fixed \(\delta_2\). The error of (7) and \(\log(y+1)\) are \(o(a_1u)\). Thus the entire window costs \(o(X^\rho)\) by (5)–(6).

At the threshold \(\theta=1/\exp(1)\), we verify the third smoothness choice. Let \(B=1+\log A+Y/A-\log L\); then \(B=(K/A+o(1))(\log Y)^2/Y^2\). Write \(\lambda=1-\alpha(z,y)=1/A+w/Y\) and \(\log z=a_1L+O(1)\). Uniformly for \(c_2/Y^3\le a_1\le1\), PNT partial summation in the saddle equation gives
\[
 w=1+\log a_1-B+\log(1+A w/Y)+o(Y^{-3}),\quad
 \log\zeta(\alpha(z,y),y)=a_1u(1+O(1/Y)).
\]
The PNT error is smaller than every fixed inverse power of \(Y\), and the higher prime-power correction is bounded since \(\alpha(z,y)\to\rho>1/2\); also \(w=O(\log Y)\) by the ordinary saddle asymptotics. Solving the first equation gives \(w=1+\log a_1-B+O((1+|\log a_1|)/Y)\), so for some fixed \(C_2\) independent of sufficiently large fixed \(K\) (for large enough \(X\)),
\[
 T^\rho\Psi(2X/T,y)
 \le X^\rho\exp\{a_1u[-\log a_1+B+C_2(1+|\log a_1|)/Y]\}.    \tag{11}
\]
This is a Rankin bound; the \(O(1)\) log discrepancy in \(z\) is absorbed because \(a_1u/Y\to\infty\). For \(a_1=1\) the more precise expansion from the same saddle equation is
\[
 w=1-B+A/Y+O(B/Y+Y^{-2}),\qquad
 \log\zeta(\alpha(X,y),y)=u(1+A/Y+O(Y^{-2})).
\]
The HT logarithmic prefactor is \(O(\log L)\), and the rough/progression losses are \(o(Bu)\); subtraction proves \(\log S_*=\rho L+Bu+o(Bu)\).

Now \(F_\theta(1)=F'_\theta(1)=0\) and \(F''_\theta(1)=(2\theta-1)/\theta<0\), so \(F_\theta(1-a_1)\le-c a_1^2\) for sufficiently small fixed \(\delta_2\). Combining (7), (11) relative to \(S_*\) leaves in units \(u\) at most
\[
 -c a_1^2-(1-a_1)B+C_2a_1(1+|\log a_1|)/Y+o(B).
\]
For \(a_1\ge c_2/Y^3\), the sum of the first and third terms is \(O((\log Y)^2/Y^2)\), by maximizing \(-c a_1^2+C_3(\log Y)a_1/Y\) over positive \(a_1\). Choose \(K/A\) sufficiently large that this upper bound is less than \(B/4\), and take \(\delta_2<1/4\). The exponent is then \(\le-Bu/4\) even after the error in (7) and the factor \(y+1\). The raw recurrence bound (10) remains \(o(S_*)\) for any fixed \(c_2>0\) by this larger surplus. This proves the endpoint statement at the leading critical constant with the stated moving second-order increase. No optimality of this increase is claimed.

Finally each square class in the raw high-period range costs \(O(X/T+1)\) rows. The \(X/T\) sum is \(o(S_*)\) by (10), or by the analogous bound from \(T\ge X\) in the fixed-\(B\) case. The endpoint \(+1\) count up to \(o((S_*\log S_*)^{1/\rho})\) is \(o(S_*)\) by (5). For the stated additional ordinary horizons it is \(o(S_*)\) by the established sharper ordinary endpoint counts. This ends all the deletions and proves Section 1. Squarefree full roughness of every actual \(e_0\) follows from \(e_0=\gcd(d,m)\).

## 7. Concrete unconditional and named-ERH common-Wieferich rank branches

The abstract count in (1) need not be left as a rarity assumption about common-Wieferich primes. Here are two directly countable branches, including reduced moduli strictly below \(\sqrt d\).

**Unconditional, high \(p\) relative to a log-smooth target order.** Fix \(0<\theta\le\beta_1<1,\ B_1>0,\ 0<\gamma<1\), and \(\sigma_1=\max(0,1-1/B_1)\). Suppose
\[
 d^\theta\le b\le d^{\beta_1},\quad
 P^+(b)\le C_1(\log(2b))^{B_1},\quad \log p\ge b^\gamma .
\]
If \(\beta_1(1+\sigma_1-\gamma)<\rho\), the count (1) holds, with \(e_0>1\) automatic for large \(d\). Indeed the count of such log-smooth \(b\le2U\) is \(O_\epsilon(U^{\sigma_1+\epsilon})\). An elementary Rankin proof chooses exponent \(\sigma_1+\epsilon/2>0\); the truncated Euler product at \(C_1(\log(4U))^{B_1}\) has log \(o(\log U)\), because \(B_1(1-\sigma_1-\epsilon/2)<1\) (if the exponent exceeds one, the Euler product is bounded). Each fixed \(b\in[U,2U]\) permits at most \(O(U^{1-\gamma})\) primes, all dividing \((-2c)^b-1\), with log sizes \(\ge U^\gamma\). Sum target-order dyads through \((2D)^{\beta_1}\) and choose \(\epsilon\) small. For example \(\theta=2/5,\ \beta_1=1/2,\ B_1=1,\ \gamma=1/2\) gives rank exponent \(1/4+o(1)<3/5\). This is unconditional and genuinely includes \(d^{2/5}\le b<\sqrt d\); it does not assert existence or density of any particular common-Wieferich primes.

**Conditional on the named Dedekind ERH, smooth intermediate order drop and small residual index.** Write \(i=(p-1)/d\). Fix \(\tau,\lambda_1>0,\ B_1>0,\ \sigma_1=\max(0,1-1/B_1)\). Consider
\[
 i\le d^\tau,\quad e_0\ge d^{\lambda_1},\quad
 P^+(e_0)\le C_1(\log(2d))^{B_1},\quad b\ge d^\theta .
\]
All such supporting primes (including ordinary primes) have rank count in a dyad \(D\le d<2D\) at most \(D^{\rho_1+o(1)}\), where
\[
            \rho_1=\max\{\,1-\lambda_1(2-\sigma_1),
                           1/2+3\tau/2+\lambda_1\sigma_1\,\}. \tag{12}
\]
For each such prime choose a divisor \(h\mid e_0\) in \([D^{\lambda_1},D^{\lambda_1}C_1(\log(4D))^{B_1}]\) by successively multiplying its prime factors. There are at most \(D^{\lambda_1\sigma_1+o(1)}\) possible log-smooth \(h\), by the preceding Rankin argument with arbitrary fixed exponent loss. Since \(ih\mid (p-1)/b\), the supporting prime splits completely in the mixed field
\[
 K_{i,ih}=\mathbb Q(\zeta_{ih},2^{1/i},(-2c)^{1/(ih)}).
\]
The degree is \(\gg i^2h\varphi(ih)\), and normalized log discriminant is \(O(\log(2ih))\). These are the mixed-field estimates of [the prior common-Wieferich splitting note](plus-three-common-wieferich-order-splits.md), here with \(-2c=\mp6\) in place of \(-3\). To verify the unchanged degree estimate, a Kummer dependency making \(2^{hu}(-2c)^v\) an \(ih\)-th power in the cyclotomic field has its positive radical in an abelian cyclotomic enlargement. Its pure rational radical has degree at most two, since a real pure radical of degree greater than two cannot generate a normal real field. Rational valuations at 3 and 2 give \(ih\mid2v\) and \(ih\mid2(hu+v)\), hence \(i\mid2u\); the kernel is bounded by four. The radical tower degrees are thus \(\gg i,\gg ih\) and the binomial discriminants give the same normalized bound. Only primes dividing \(6ih\) ramify.

The named ERH prime-ideal count divided by the field degree gives the uniform complete-split upper bound in a prime dyad \(P\asymp iD\):
\[
 O\!\left(\frac{iD}{i^2h\varphi(ih)\log D}
                   +\sqrt{iD}(\log D)^{O(1)}\right).
\]
As in the mixed-field note this uses only tame splitting, never an estimate on Fermat quotients. Here each \(i\) gives only boundedly many prime dyads, and fields have indices polynomial in \(D\). For the main term use \(\varphi(ih)\gg ih/\log\log(3ih)\), \(h\ge D^{\lambda_1}\), and \(\sum_i i^{-2}<\infty\); this costs \(D^{1-2\lambda_1+\lambda_1\sigma_1+o(1)}\). Summing the errors through \(i\ll D^\tau\) and the possible \(h\) costs \(D^{1/2+3\tau/2+\lambda_1\sigma_1+o(1)}\). This proves (12). Any strict \(\rho_1<\rho\) gives (1) with all logarithmic losses absorbed. There is no separate assumption of reciprocal-order summability, even for \(b<\sqrt d\).

For a first explicit branch, at the named-ERH critical \(\rho=9/16,\ A=16/7\), take \(i\le d^{1/40},\ e_0\ge d^{1/4},\ P^+(e_0)\le C_1\log(2d),\ b\ge d^{2/5}\). Formula (12) gives \(\rho_1=43/80<9/16\); hence this family is screened at the same exact critical smoothness and slightly smaller window as the ordinary family.

For a second branch, take \(\rho=3/4,\ A=4\) and \(B_1=4\), keeping \(i\le d^{1/40},\ e_0\ge d^{1/4},\ b\ge d^{2/5}\). Formula (12) gives \(\rho_1=29/40<3/4\). For any fixed \(\delta_3>0\), on the actual smooth successors of the theorem and for \(d\ge X^{\delta_3}\), the smoothness \(P^+(e_0)\le y\ll_{\delta_3}(\log(2d))^4\) holds automatically. Therefore under the named ERH all such actual common-Wieferich owners with \(d\ge X^{\delta_3}\) through the superlinear rank horizon are excluded, with **no additional order-drop smoothness assumption** in that rank range. This remains only a specified actual-owner branch. The unrestricted small-index/large-rank and singleton high tails are not closed.

## 8. A strict rank-count gap removes **all** target-order restrictions and improves the rank horizon

The abstract theorem above has a stronger immediate variant that is particularly useful for the concrete branches. Keep the ordinary screen and any one of its smoothness choices (e.g. the first with \(\theta=1/2\)). Suppose a fixed family of supporting common-Wieferich primes has \(e_0>1\) and
\[
                     N_{\mathcal W}(D)\ll D^{\rho'}/\log(2D),
                      \qquad 0<\rho'<\rho .
\tag{13}
\]
There is **no condition at all on \(b\)**, and its whole true-rank screen can extend to the larger prescribed horizon
\[
                        d\le o((S_*\log S_*)^{1/\rho'}).
\tag{14}
\]
This horizon grows as \(X^{\rho/\rho'+o(1)}\) when the prescribed little-oh factor has subpower decay.

Indeed for \(T=d\le T_0,\ q=b\le y^{3/4}\), equation (3) applies and \(g=e_0\ge y'\) on any compatible rough row. Since \(gq=d\),
\[
 g^{-\alpha}/\varphi(q)\ll D^{-\alpha}
                            b^{\alpha-1}\log\log(3D)
                 \ll D^{-\alpha}\log\log(3D).
\]
Summing with (13) from \(D\ge y'\), even with the \(Q\) factor, costs \(o(S_*)\) by the strict rank gap. For \(T\le T_0,\ q>y^{3/4}\), the dyadic reservoir of Section 4 is independent of any order comparison, and (13) is stronger than (5). For \(T_0<T\le X/y\), **one** divisor \(v\in[q,yq]\) always exists (as \(m/g\ge T/g=q\)); use \(D_1=1\) in (6). By (2) and (13) the whole range costs
\[
 \ll S_*\,Q y\sum_{D\ge T_0\ {\rm dyadic}}D^{\rho'-\alpha}
                         =o(S_*),
\]
because \(\log T_0\asymp(\log L)^2\) and \(\alpha\to\rho>\rho'\). Finally the raw multiplicity sum for \(T\ge X/y\) is \(O(X^{\rho'}y^{1-\rho'})=o(S_*)\) by (13), and the \(+1\) count through (14) is \(o(S_*)\). This applies simultaneously with every ordinary deletion in the main theorem.

Consequently in both concrete Section 7 branches the restriction \(b\ge d^\theta\) may be **dropped altogether**: their proved rank exponents are strictly below the respective \(\rho\). The unconditional smooth-\(b\), high-\(p\) branch retains \(b\le d^{\beta_1},\ \beta_1<1\), ensuring \(e_0>1\); in the named-ERH intermediate-drop branch \(e_0\ge d^{\lambda_1}\) already ensures this. Choose any fixed \(\rho_1<\rho'<\rho\) where \(\rho_1\) is the explicit exponent in (12), or the unconditional exponent \(\beta_1(1+\sigma_1-\gamma)\). For example, in the unconditional example the common-Wieferich rank horizon may reach \(X^{2+o(1)}\) up to a prescribed little-oh factor by taking \(\rho'=3/10\), while the ordinary critical horizon still has \(\rho=3/5\). In the \(9/16\) GRH example any \(43/80<\rho'<9/16\) gives a fixed power improvement of the common-Wieferich rank horizon beyond \(X\), with no lower target order required. The \(A=4\) automatic smoothness example likewise needs no lower bound on \(b\) in its actual rank range \(d\ge X^{\delta_3}\).

## 9. Equal rank exponent without any target-order restriction at a larger constant

Even if the family count is only \(N_{\mathcal W}(D)\ll D^\rho/\log(2D)\) with no strict exponent gap, all target-order and reciprocal-summability hypotheses can be omitted at a larger smoothness constant. Assume merely \(e_0>1\) in this family. Adopt
\[
 y=CL^A,\quad C>A^{-A},
 \qquad\hbox{or}\qquad
 y=A^{-A}L^A\exp(Y_0^{-J}),\quad Y_0=\log(A^{-A}L^A),
\tag{15}
\]
with any fixed \(J>0\) in the second choice. For this section choose the prime cutoff \(P_0=\lfloor c_\rho\log\log L\rfloor\) where \(0<c_\rho<\min(1/100,(1-\rho)/100)\), so \(Q=(\log L)^{2c_\rho+o(1)}\). Use the same rough alphabet, progression, and candidate abundance \(S_*\) as Section 2. The ordinary screen is preserved; in fact the proof below controls the ordinary and common-Wieferich family counts directly.

At fixed \(C>A^{-A}\), \(B=1+\log A+\log C/A>1\), so \(\alpha-\rho=(B-1+o(1))/Y>0\). For the moving choice in (15), \(B-1=Y_0^{-J}/A\); applying the saddle equation at \(z=X\) as in Section 6 gives \(w=1-B+\log(1+A w/Y)+o(Y^{-M})\) for any fixed \(M\). First \(w=o(1)\), then expanding the log gives \(w=-(B-1)(1+O(1/Y))\) by taking \(M>J+1\). Thus in both cases
\[
                \alpha-\rho\gg Y^{-J_0}
\tag{16}
\]
for some fixed \(J_0>0\). The count has \(\log S_*=\rho L+Bu+o(u)\) (in the moving case \(B=1+o(1)\)). This follows from the same PNT saddle and Euler-product expansions. In particular it has a positive \(u\)-scale surplus.

Increase the small-period dividing point to \(T_0=\exp(L^{1/16})\). Removing \(g\) or the greedy first-bin factors now consumes at most \(O(L^{1/16}/Y)=o(R)\) factors of a dyadic bin or of the top half, so the CRT bound (3) and the dyadic reservoir bound are still valid. The ordinary small-\(q\) argument of Section 3 is unchanged. For common-Wieferich \(q=b\le y^{3/4}\), compatibility again forces \(g=e_0\ge y'\). Every \(b\) satisfies \(b\gg\log p\gg\log d\), because \(p\mid(-2c)^b-1\) and \(d<p\). Thus (3), the rank count, and \(\alpha>\rho\) give the total common-Wieferich small-\(q\) bound
\[
 \ll S_*Q\sum_{D\ge y'\ {\rm dyadic}}
       D^{\rho-\alpha}(\log D)^{-(2-\alpha)}\log\log(3D)
 \ll S_*Q(\log L)^{-(1-\alpha)}\log\log L=o(S_*).
\]
Indeed \(D^{\rho-\alpha}\le1\), \(\alpha\to\rho<1\), and \(2c_\rho<1-\rho\). For \(q>y^{3/4}\) and \(T\le T_0\) the dyadic reservoir cost is \(O(S_*Q R^{-1}(1+\log\log T_0))=o(S_*)\), since the factor \(T_0^{(\rho-\alpha)_+}=1\). For \(T_0<T\le X/y\) use only one divisor in (6); summation by dyads using (2), (5), and (16) gives
\[
 \ll S_*Qy\sum_{D\ge T_0\ {\rm dyadic}}D^{\rho-\alpha}
 \ll S_*Qy\,Y^{J_0}\exp(-c L^{1/16}/Y^{J_0})=o(S_*).
\]
Finally the raw multiplicity sum for \(T\ge X/y\) is \(O(X^\rho y^{1-\rho})=o(S_*)\) by the \(u\)-scale surplus, and the same endpoint count as Section 1 applies. Thus all primes in the prescribed common-Wieferich family are screened through \(d\le o((S_*\log S_*)^{1/\rho})\), without any condition on \(b\). The first choice of (15) has constant larger than the limiting arbitrary-\(\theta>0\) entropy threshold \(B_\theta<1\), and the moving choice approaches this constant from above. There is still a rank-count hypothesis, and the unrestricted \(e_0=1\) family is not addressed.

## 10. All small target orders with nontrivial order drop, without a family rank count

There is also an unrestricted small-target-order screen on these same rows. Keep any one of the ordinary smoothness choices in Section 1 (taking \(\theta=1/2\) if there is no other common-Wieferich family). Write \(P_0=\lfloor c_Q\log\log L\rfloor\), with \(c_Q=1/100\) in the main theorem or \(c_Q=c_\rho\) in Section 9, so \(Q=(\log L)^{2c_Q+o(1)}\). Fix any real \(\kappa<1-2c_Q\) and put
\[
                      B_2=L^{\nu\rho}(\log L)^\kappa .
\]
Then one may additionally exclude **every actual common-Wieferich prime for either sign with \(e_0>1\) and \(b\le B_2\)**, at arbitrary height and arbitrary rank, without any rank-count or reciprocal-summability assumption.

For a direct proof choose a fixed \(1-\rho<\xi<1\). For the count of small reduced moduli impose the stronger top-prime typicality condition that \(m\) contains at least \(c_J u\) distinct prime factors in \([y/J,y]\), where \(J>2\) is sufficiently large and \(\xi<c_J<1-J^{-1/A}\). Exactly the tilted-probability argument in Section 2 gives exceptional count \(o(S_*)\): the mean in this fixed band is \((1-J^{-1/A}+o(1))u\), and the strict inequality permits Chernoff concentration. If the common-Wieferich rank is \(d\le X^\xi\), then dividing by \(g=e_0\le X^\xi\) consumes at most \((\xi+o(1))u\) top-band factors, so it leaves \(\gg u\). Since \(q=b\le B_2\) and \(\nu\rho<A/2\), the joint CRT modulus stays below \(y^{3/4}\) eventually. The Brun–Titchmarsh argument for (3), now with fixed \(J\) in place of 2 and \(gy\le X^\xi y\ll X/y\), gives
\[
   \#\{\text{compatible typical }m\}
              \ll S_*Q\, (y')^{-\alpha}/\varphi(b),
\]
as \(e_0>1\) and full roughness imply \(g\ge y'\). Every compatible \(p\) in this branch satisfies \(p>d\ge e_0\ge y'\), so \(\log p\ge\nu\log L\). For each fixed \(b\), all these primes divide \((-2c)^b-1\), of logarithmic absolute size \(O(b)\). Thus there are at most \(O(b/\log L)\) such primes, and
\[
 \sum_{p:\ b\le B_2,\ p\ge y'}\frac1{\varphi(b)}
               \ll B_2\log\log(3L)/\log L.
\]
Here the sum is over supporting primes, and the elementary bound \(b/\varphi(b)\ll\log\log(3b)\) suffices. Since \(\alpha-\rho=O(1/Y)\) and \(Y\asymp\log L\), one has \((y')^{-\alpha}L^{\nu\rho}=O(1)\). The sum over the small-rank branch is therefore \(O(S_*(\log L)^{2c_Q+\kappa-1+o(1)}\log\log(3L))=o(S_*)\) by the strict bound on \(\kappa\). For \(d>X^\xi\), each actual square class has at most \(O(X^{1-\xi}+1)\) rows. The total number of candidate primes over \(b\le B_2\) is at most \(O(B_2^2)\) by the same elementary divisibility count even without \(\log p\ge\nu\log L\). Thus their raw loss is \(O(B_2^2(X^{1-\xi}+1))=o(S_*)\), as \(1-\xi<\rho\). This proves the claimed unrestricted-height exclusion for small targets with nontrivial actual order drop.

The \(e_0=1\) family is not controlled by this argument, nor are large unrestricted \(b\) and the remaining singleton high tails.

## 11. Broad actual-rank consequences without a separately imposed smooth index or target order

The preceding screens give two useful parameter-free formulations in the sense that membership can be checked from the actual order relations, without assuming any unproved scarcity of common-Wieferich primes.

**Unconditional large order drop, all prime heights.** For any fixed \(0<\beta_3<1\), the supporting primes in the branch \(b\le d^{\beta_3}\) have rank dyad count
\[
 \#\{p:D\le d<2D,\ b\le d^{\beta_3}\}
       \ll D^{2\beta_3}/\log(2D).
\tag{17}
\]
Indeed each \(b\le(2D)^{\beta_3}\) has at most \(O(b/\log(2D))\) such primes, because they divide \((-2c)^b-1\) and \(p>d\ge D\). Summing over the possible positive integers \(b\) gives (17). Here \(e_0=d/b>1\) for large \(d\); the finitely many small ranks contribute only finitely many primes, which are eventually in the small-prime screen.

For every fixed \(\beta_3<\rho/2\), (17) has a strict rank gap. Section 8 therefore excludes **all** actual common-Wieferich owners with \(b\le d^{\beta_3}\) through the stronger horizon (14), without a height bound, smoothness condition, residual-index restriction, or distribution hypothesis. Taking \(\theta=1/2\) in the ordinary construction retains the exact critical smoothness choice. In particular at the unconditional \(A=5/2,\ \rho=3/5\), any fixed \(b\le d^{3/10-\epsilon}\) is covered. More generally, for every fixed \(\epsilon_0>1/2\), taking \(\rho\ge3/5\) sufficiently close to one gives the same result for \(e_0\ge d^{\epsilon_0}\), since this implies \(b\le d^{1-\epsilon_0}\) (the case \(\epsilon_0\ge1\) is included by any smaller \(\epsilon_0\in(1/2,1)\)).

At the equal boundary \(b\le d^{\rho/2}\), take any fixed \(0<\theta<\rho/2\). The branch \(b<d^\theta\) has the strict gap (17) with exponent \(2\theta<\rho\), while \(d^\theta\le b\le d^{\rho/2}\) has the equal rank bound (1) directly from (17), and therefore admits the Section 1 entropy theorem. The complete equal-boundary family is covered through the Section 1 rank horizon with fixed \(C\) such that \(B>B_\theta\). If \(\rho>2/\exp(1)\), choose \(1/\exp(1)<\theta<\rho/2\); then even the exact critical and slightly smaller smoothness window remain available. The strict-gap subfamily has its larger horizon, but no such power improvement is asserted for the whole equal-boundary family.

**Named-ERH branch with automatically smooth actual order drop.** Fix \(0\le\tau<1/3\), \(\epsilon_1>0\), and \(\delta_4>0\). Choose a positive constant
\[
 \lambda_1=\min\big(\epsilon_1/2,\ (1-3\tau)/4\big).
\]
Take \(A>2\) sufficiently large and fixed, \(\rho=1-1/A\ge9/16\), so
\[
 \rho_1=\max\{1-\lambda_1(2-\rho),\
                         1/2+3\tau/2+\lambda_1\rho\}<\rho.
\tag{18}
\]
Such an \(A\) exists: as \(\rho\uparrow1\), the first expression tends to \(1-\lambda_1<1\), while the second tends to at most \(3/4+3\tau/4<1\). The count (12) applies with \(B_1=A,\ \sigma_1=\rho\); its proof allows \(\tau=0\) as the bounded-index case since the sum over \(i\) then has only boundedly many terms.

At any actual rough-smooth successor of this theorem with \(d\ge X^{\delta_4}\), \(e_0\mid m\) implies \(P^+(e_0)\le y\ll_{\delta_4}(\log(2d))^A\). Thus every actual common-Wieferich prime satisfying
\[
                  d\ge X^{\delta_4},\qquad
                  i=(p-1)/d\le d^\tau,\qquad e_0\ge d^{\epsilon_1}
\tag{19}
\]
automatically belongs to the rank family with bound (18); there is no additional smoothness condition on \(e_0\). Since \(\epsilon_1>\lambda_1>0\), the intermediate divisor in the proof of (12) exists. Choose fixed \(\rho_1<\rho'<\rho\); the strict gap of Section 8 applies with no lower bound on \(b\), and the entire branch (19) is screened through (14), conditional only on the named Dedekind ERH. This includes all fixed \(\tau<1/3\) and arbitrarily small fixed positive order-drop exponent \(\epsilon_1\) by a corresponding larger polylogarithmic smoothness exponent. It does not cover unrestricted subpower drops \(e_0=d^{o(1)}\), arbitrary residual indices, or the complete singleton tail.
