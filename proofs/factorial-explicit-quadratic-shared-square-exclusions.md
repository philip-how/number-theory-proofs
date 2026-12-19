# Explicit polynomial rows without nearby shared factorial square divisors

*AI-assisted proof note. This prevents two nearby rows from sharing a prime square, and separately excludes all prime divisors in two short endpoint/midpoint windows. It does not exclude an isolated square divisor at a remaining prime.*

Let
\[
      t\equiv165\pmod{462},\qquad n=(t+3)^2-4=t^2+6t+5,
\]
with \(t\) positive. For all sufficiently large such \(t\), no two values \(n!+c,(n+h)!+e\), with \(c,e\in\{-1,1\}\) and
\[
         1\le h\le c_0\sqrt{\frac{\log_6 t}{\log_7 t}},
\]
share a prime-square divisor, for a sufficiently small absolute \(c_0>0\). Here \(\log_j\) is the \(j\)-fold iterate of \(\log_2\). In particular this holds for every fixed finite menu of positive lags. Moreover for each fixed \(\varepsilon>0\), neither \(n!+1\) nor \(n!-1\) has **even a prime divisor** in either of the bands
\[
  n<p\le n+1+(1-\varepsilon)\frac{\log n}{\log\log n},\qquad
  |p-(2n+1)|\le(1-\varepsilon)\frac{\log n}{\log\log n}.
\]
This is a pointwise statement on every sufficiently large row of the progression, not a density inference from counting rare pairs in all rows.

## 1. The polynomial transfer and its exceptional square

Put \(P_h(Z)=\prod_{j=1}^h(Z+j)\). A shared prime square necessarily has \(p>n+h\), since the shifts are units, and forces
\[
                            p^2\mid P_h(n)-e/c.
\]
For \(h=1,2\) the marker is nonzero and smaller than \(p^2\) in absolute value. For \(h\ge3\), \(P_h-1\) is squarefree, and \(P_h+1\) is squarefree except for \(h=4\), when \(P_4+1=(Z^2+5Z+5)^2\). The facts used here are recorded in the [shared-square proof](factorial-shared-square-power-saving.md): \(P_h-1\) is irreducible by the evaluations at \(-1,\ldots,-h\); for \(P_h+1\), the critical points of \(P_h\) lie between its consecutive real roots, and for \(h\ge5\) the minimum absolute value at the corresponding midpoints is at least \(45/32>1\). The remaining cubic case is separable directly.

Write \(Q(T)=(T+3)^2-4\). The composite \(P_h(Q(T))-e/c\) is therefore squarefree except in the one stated exceptional case: a repeated root would require a critical point of \(Q\) mapping to a root of \(P_h-e/c\), but its only critical value is \(-4\), and \(P_h(-4)\ne\pm1\) for \(h\ge2\). The composite is monic of degree \(2h\).

For a fixed \(h\), the [independently checked truncated Vojta inequality](https://math.mit.edu/~drew/vojta/) on the projective line marked at infinity and the \(2h\) roots gives
\[
              \log\operatorname{rad}|P_h(Q(t))-e/c|
                                      \ge (2h-1-o(1))\log t .
\]
Indeed the log-canonical degree is \(2h-1\), the finite contact counts are those of the integral polynomial outside finitely many primes, and the exceptional set on the line is finite. At a shared square, the opposite estimate is
\[
 \log\operatorname{rad}|P_h(Q(t))-e/c|
  \le \log|P_h(Q(t))-e/c|-\log p
  \le (2h-2)\log t+O(1),
\]
as \(p>n+h\sim t^2\). These bounds contradict one another.

The same conclusion is uniform for the displayed growing lags. Use the degree-explicit radical estimate tracked in the [checked-effective-abc/Belyi argument](factorial-shared-square-power-saving.md#tracking-the-degree-for-growing-lags), applied now to the monic squarefree composite of degree \(2h\). Its log coefficient height is \(O(h\log(2h))\) and its roots are \(O(\sqrt{h}+1)\) in absolute value. In that argument the parameter \(E\) may be bounded by \(\exp(C h^2\log(2h))\), after increasing the absolute constant \(C\); the additive log-radical error is bounded by a four-high tower at \(O(E)\). With sufficiently small \(c_0\) in the displayed range, \(E=o(\log_5 t)\), so this error is \(o(\log t)\). Taking the fixed degree-scaled allowance from that argument gives a lower exponent \(2h-1-1/8\), still contradicting the last upper bound (whose \(O(h)\) error is \(o(\log t)\)). No uniform version of an unspecified fixed-polynomial constant is used.

It remains to clear \(h=4\) and opposite signs. At the designated rows, the quadratic marker has the exact factorization
\[
     n^2+5n+5=(n-t)(n+t+6)
       =(t^2+5t+5)(t^2+7t+11).
\]
The first factor is less than \(n\). The second is divisible by \(11\) since \(11\mid t\), and its cofactor after dividing by \(11\) is less than \(n\) for large \(t\). Thus no \(p>n+4\) divides this marker at all. This step is elementary and is why the progression is explicit.

## 2. The two individual prime-divisor windows

Here \(t+3\equiv0\pmod{42}\), making \(n+1,n+2,2n+1\) composite for every large \(t\): they are respectively divisible by \(3,2,7\). In the near-endpoint window set \(s=p-1-n\). The cases \(s=0,1\) are the first two excluded prime lines. For \(s\ge2\), Wilson reflection implies \(p\mid s!\pm1\). At \(s\le(1-\varepsilon)\log n/\log\log n\) this is a nonzero integer of size less than \(p\) when \(n\) is large.

For the midpoint window let \(m=(p-1)/2\), \(j=|n-m|\). The case \(j=0\) is the third excluded prime line. For \(j>0\), Wilson pairing forces
\[
       p\mid ((2j-1)!!)^2-(-1)^{m+1}4^j
\]
at either signed contact. At \(2j\le(1-\varepsilon)\log n/\log\log n\), its nonzero absolute value is less than \(p\). These are the basic [endpoint and midpoint markers](factorial-rational-anchor-corridors.md#endpoint-and-midpoint-corridors); the CRT progression removes their identity lines simultaneously with the gap-four exception. Nothing in the argument prevents a square prime in the large complementary prime range.


## 3. Polynomial neighborhoods for a fixed menu of lags

For any fixed integers \(D\ge2\), \(L\ge2\), there is a fixed \(\tau_{D,L}>0\) with the following property. For all large \(t\), all integer \(|u|\le t^{\tau_{D,L}}\), and \(n=t^D+u\), there is no shared prime square at \(n,n+h\) for the unit shifts and \(1\le h\le L\), other than the excluded **opposite-sign case at \(h=4\)**. By shrinking \(\tau_{D,L}\), the same statement covers each pair of rows in a bounded neighborhood of such \(n\) for which the lag is in the fixed list (apply it to the earlier row with the new \(u\)).

This version uses the [Moving Binary Forms theorem in the December 11 abc preprint](https://raw.githubusercontent.com/openai/math/main/preprints/The-abc-conjecture-December-11-2026/build/main.tex), as stated, not merely the fixed-divisor inequality. For \(h\ge2\) any integer value \(P_h(u)\) is divisible by \(h!\), so \(u\) is not a root of \(P_h\pm1\) and the nonexceptional transfer composite \(F_{h,u}(T)=P_h(T^D+u)-e/c\) is squarefree. Include infinity by homogenizing and multiplying by the infinity factor; its degree is \(Dh+1\), its coefficients are primitive because the affine polynomial is monic, and its log height is \(O_{D,L}(\log(2+|u|))\). For fixed small \(\eta>0\) the theorem gives
\[
 \log\operatorname{rad}|F_{h,u}(t)|\ge
         (Dh-1-\eta)\log t-O_{D,L,\eta}\bigl(\log(2+|u|)\bigr).
\]
For a shared square, the upper bound is \((Dh-D)\log t+O_{D,L}(1)\) by \(p>n+h\). Taking \(\tau_{D,L}\) small relative to the fixed coefficient loss gives the contradiction. This moving-coefficient argument does not claim that \(\tau_{D,L}\) is uniform for growing \(L\).

## 4. Why the same quadratic splitting cannot clear both lag-four directions

No nonconstant quadratic \(Q\in\mathbb Q[T]\) can make both \(Y(Q(T))\) and \(Y(Q(T)-4)\) reducible over \(\mathbb Q\), where \(Y(Z)=Z^2+5Z+5\). This is an obstruction to the simultaneous **factorization strategy**, not to excluding a backward hit by a different method.

Take \(\alpha=(-5+\sqrt5)/2\). Reducibility of \(Y(Q(T))\) is equivalent to \(Q(T)-\alpha\) splitting over \(\mathbb Q(\sqrt5)\): any root already determines its corresponding root of \(Y\), and degrees then multiply by two. For \(Q(T)=AT^2+BT+C\), simultaneous splitting would give square roots \(u+v\sqrt5,\ u'+v'\sqrt5\) of the discriminants of \(Q-\alpha\) and \(Q-(\alpha+4)\). Their \(\sqrt5\) coefficients imply \(uv=u'v'=A\), and the second discriminant exceeds the first by \(16A\). Set \(r=u'/u\ne0,\pm1\) and \(w=u/v\). Comparing rational parts shows
\[
          (r^2-1)w^2-16w-5(r^2-1)/r^2=0.
\]
Thus \(y=r((r^2-1)w-8)\) satisfies \(y^2=5r^4+54r^2+5\).

Map this quartic to \(E:\ Y^2=X^3+54X^2+25X\) by \(X=5r^2,\ Y=5ry\). Its 2-isogenous partner is \(E':Y^2=X^3-108X^2+2816X=X(X-44)(X-64)\). In the standard [2-isogeny descent](https://www.imsc.res.in/~anupdixit/rankproblem.pdf#page=2), the images are represented by signed squarefree divisors \(d\) of the respective linear coefficients, with primitive equation \(w^2=d u^4+a u^2v^2+(b/d)v^4\) for the curve with coefficients \(a,b\). On \(E\), the classes \(-1,-5\) are excluded modulo 16: in each primitive parity case the right side is a nonsquare (when both entries are odd it is 12). The point \((5,40)\) gives class 5, so the image is \(\{1,5\}\). On \(E'\) the image is positive since \(X<0\) gives negative right side. This leaves \(\{1,2,11,22\}\); the classes 2 and 22 have outer coefficients 2 and 3 modulo 5 and middle coefficient 2. If one variable is zero mod 5 the right side is a nonsquare; if both are units the outer fourth-power terms cancel and the middle term is again a nonsquare. The point \((44,0)\) gives class 11, so the image is \(\{1,11\}\). The descent rank formula gives \(2^{\mathrm{rank}\,E}=2\cdot2/4=1\).

At the good primes 3 and 7 the curve has respectively 4 and 8 points, as direct substitution shows. The usual torsion reduction bound gives at most four rational torsion points, and \((5,40)\) doubles to \((0,0)\), so \(E(\mathbb Q)=\{\mathcal O,(0,0),(5,40),(5,-40)\}\). Hence \(5r^2\) can only be \(0\) or \(5\), contradicting \(r\ne0,\pm1\). This shows why §1 handles one orientation of the exceptional pair rather than both by a quadratic splitting.



## 5. An explicit quartic progression clears both directions

Let
\[
        Q(T)=\frac{T^4-110T^2+200T+225}{300},\qquad
        T\equiv3173656640963655\pmod {3873143523549300},\qquad n=Q(T).
\]
For every sufficiently large positive \(T\) in this progression, neither \(n!+1\) nor \(n!-1\) shares any prime-square divisor with either sign at **any row \(n+h\) with \(0<|h|\le c_1\sqrt{\log_6 T/\log_7 T}\)**, for a sufficiently small absolute \(c_1>0\). Both individual endpoint and midpoint exclusions from §2 hold here too. The progression supplies an explicit family of order \(X^{1/4}\) up to \(n=X\). In contrast to the quadratic construction, this handles opposite signs at lag four in both directions.

Set
\[
\begin{aligned}
 F_1&=(T^2+5T-65)^2-5(T+10)^2,&
 F_2&=(T^2-5T-15)^2-5T^2,\\
 F_3&=(T^2-5T-45)^2-5(3T-30)^2,&
 F_4&=(T^2+5T+5)^2-45T^2 .
\end{aligned}
\]
Polynomial multiplication gives \(90000Y(Q)=F_1F_2\) and \(90000Y(Q-4)=F_3F_4\). The congruences
\[
 T\equiv255\pmod{300},\quad
 T\equiv33\pmod{311},\quad T\equiv34\pmod{331},\quad
 T\equiv50\pmod{349},\quad T\equiv299\pmod{359}
\]
make \(Q(T)\) integral and make the four distinct displayed primes divide \(F_1,F_2,F_3,F_4\), respectively. These are elementary residue substitutions, and each prime exceeds 300. Since \(F_i\sim T^4\) and \(Q(T)\sim T^4/300\), each \(F_i\) divided by its designated prime is positive and smaller than \(Q(T)-4\) for large \(T\); the designated primes are also smaller than \(Q(T)-4\). Every prime divisor of \(Y(Q)\) or \(Y(Q-4)\) is consequently below \(Q(T)-4\). This removes the exceptional transfer for both starts without trying to obtain a squarefree radical bound for its square marker. A way to find these identities is to split the quartics \(Q(T)-\alpha\) and \(Q(T)-(\alpha+4)\) into two quadratics over \(\mathbb Q(\sqrt5)\), with \(\alpha=(-5+\sqrt5)/2\), then take their norms; the displayed identities suffice for verification.

For all other lags the transfer composites are squarefree for starts \(Q(T)\) and \(Q(T)-h\). Indeed the cubic \(T^3-55T+50\) of critical points of \(Q\) is irreducible modulo 3 (its reduction takes value 2 at every element of \(\mathbb F_3\)). At a root of this cubic the critical value of \(Q\) equals \((-55T^2+150T+225)/300\), of trace \(-215/12\) from the cubic field. It is not an algebraic integer, and neither is any of its integer translates. All roots of the monic transfer polynomials \(P_h\pm1\) **are** algebraic integers, so the derivative of \(Q\) introduces no repeated root in these compositions. The transfer polynomials themselves are squarefree in the nonexceptional cases already described.

After clearing \(300^h\), a nonexceptional composite has degree \(4h\), log coefficient height \(O(h\log(2h))\), and roots of absolute value \(O((h+1)^{1/4}+1)\). Clearing denominators changes the radical only at primes dividing 300. The same effective estimate of §1 gives log radical at least \((4h-1-1/8)\log T-o(\log T)\) uniformly in the stated lag range. A shared square would instead give at most \((4h-4)\log T+O(h)\), since its prime is greater than both physical indices, which are asymptotic to \(T^4/300\). This is a contradiction. Lags one and two are again immediate.

The remaining congruences in the displayed progression are \(T\equiv0\pmod7\), \(T\equiv0\pmod {11}\), and \(T\equiv2\pmod {13}\). Substitution gives \(7\mid n+1\), \(11\mid n+2\), and \(13\mid 2n+1\). Thus these three prime lines are composite, and the same first-power marker bounds of §2 apply. The quartic example still permits isolated square owners outside the two stated individual windows.


**Two full five-row blocks.** For all sufficiently large \(T\) in the quartic progression, the ten entries in each of the two blocks \(n-4,\ldots,n\) and \(n,\ldots,n+4\), taking both unit shifts on each row, are pairwise free of shared prime squares. Indeed, the nonexceptional transfer argument applies with \(Q+j\) for every fixed integer row offset \(j\): every critical value is still nonintegral. Within either block the only possible lag-four exception starts at one of \(n-4,n\), which the explicit factors clear. More generally in a symmetric block of radius \(O(\sqrt{\log_6 T/\log_7 T})\) with small fixed constant, the same effective argument clears every pair of entries except possibly opposite signs at lag four starting at other rows. Neither formulation removes a prime square that divides just one entry.

**Verification artifacts.** The [Lean certificate](../formal/FactorialQuartic/ExplicitQuartic.lean) verifies the quartic identities, progression integrality, CRT constraints, factor bounds, and the absence of actual opposite-sign shared square divisors at lag four in both directions. It was kernel-checked with Lean 4.29.0 and Mathlib commit `8a178386ffc0f5fef0b77738bb5449d50efeea95`; its printed axioms are only `propext`, `Classical.choice`, and `Quot.sound`. The growing-lag radical estimate and the separate quadratic-splitting obstruction are not formalized in that file. The [Node certificate](../computations/explicit-factorial-progressions.js) separately checks the algebra, CRT, positivity, and finite local descent calculations using exact integers.


## 6. The quartic rows can also clear four interior logarithmic bands

Refine the quartic progression to
\[
             T\equiv22539374258710155\pmod {34858291711943700}.
\]
This is the subprogression obtained by taking the old progression parameter \(5\bmod9\). Its rows satisfy
\[
                n\equiv1\bmod9,\qquad n\equiv22\bmod25,\qquad n\ \text{odd}.
\]
In fact the new modulus is divisible by 2700, so the first residue follows by reducing the quartic numerator modulo 2700. For the second, write \(T=5s\) with \(s\equiv1\bmod5\), and reduce \(Q(T)=(25s^4-110s^2+40s+9)/12\) modulo 25. Odd \(T\) gives numerator \(4\bmod8\), and hence odd \(n\).

For every fixed \(0<\eta<1/6\), for all sufficiently large such rows, neither \(n!+1\) nor \(n!-1\) has a prime divisor in any of the following split-prime bands:
\[
\begin{array}{ll}
 p=3m+1,\quad & |n-m|\le\eta\log p/\log\log p
                       \quad\text{or}\quad |n-2m|\le\eta\log p/\log\log p,\\
 p=4m+1,\quad & |n-m|\le\eta\log p/\log\log p
                       \quad\text{or}\quad |n-3m|\le\eta\log p/\log\log p .
\end{array}
\]
Also the exact first- and fifth-sixth lines \(n=m,5m\) with \(p=6m+1\) have no such prime divisor.

For thirds use the [classical cubic factorial identity](factorial-jacobi-anchor-square-gates.md): for \(p=3m+1\), \(L(m!)^3\equiv1\bmod p\) and \(4p=L^2+27b^2\), \(L\equiv1\bmod3\). At row \(n=m+s\), the step ratio to \(m!\) reduces to the rational \(\gamma_s(0)\) defined by the products of \(j-1/3\); its numerator and denominator have size \(p^{\eta+o(1)}\). Either signed contact forces \(L=\pm\gamma_s(0)^3\) as an integer equality: after denominator clearing, the congruence has size \(O(p^{1/2+3\eta+o(1)})<p\). For \(s>0\) the ratio has denominator divisible by 3 and numerator prime to 3; for \(s\le-2\) it has a denominator divisible by 4. For \(s=-1\), its cube is divisible by 3, impossible for \(L\). Thus only \(s=0\) remains, with \(L^2=1\), giving \(4n+1=9b^2\) at \(p=3n+1\), contrary to \(4n+1\equiv2\bmod3\). At the reflected third, reflection maps a signed contact to another signed contact at the lower third; the same analysis leaves only the exact line \(n=2m\), impossible on odd rows.

For quarters, for \(p=4m+1=a^2+b^2\) the [classical quartic identity](factorial-interior-jacobi-tubes.md#quartiles) gives \(4a^2(m!)^4\equiv-1\bmod p\), hence \(4b^2(m!)^4\equiv1\bmod p\). In the same windows one has \(|b|=\gamma_s(0)^2/2\), now using steps \(j-1/4\), because the denominator-cleared signed square-root congruence has size \(p^{1/2+2\eta+o(1)}<p\). Positive and zero offsets give a noninteger value; negative offsets \(\le-2\) leave a denominator divisible by 5. The only remaining lower offset is \(s=-1\), giving \(|b|=8\) and \(a^2=4n-59\), a nonsquare modulo 3. Its reflected candidate has offset \(+1\), hence \(3a^2=4n-193\), impossible because \(n\equiv22\bmod25\) makes the right side divisible by 5 but not 25.

For the exact sixths, the [sextic identity](factorial-jacobi-anchor-square-gates.md#a-single-formula-for-the-three-anchors) gives \(A^4(m!)^6\equiv(-1)^{m+1}\bmod p\), with \(4p=A^2+3b^2\) and \(A\equiv1\bmod3\). At the first sixth \(m=n\) is odd, so a signed contact gives \(A^4\equiv1\bmod p\) with \(p\equiv3\bmod4\), and therefore \(A^2\equiv1\bmod p\). As \(A^2<4p\) and \(A^2\equiv p\equiv1\bmod3\), one has \(A^2=1\) or \(A^2=1+3p\). The latter gives \(b^2=2m\), impossible for odd \(m\). The former gives \(b^2=8m+1=8n+1\), a nonsquare modulo 5 on this progression. At the fifth sixth \(n=5m\) is already impossible because \(n\equiv2\bmod5\). These are restrictions at specified interior lines and windows, not on all intermediate primes.


**An effective neighborhood with a growing lag menu.** In §3 one can simultaneously take
\[
       |u|\le 2^{(\log_5 t)^\rho},\qquad
       h\le c_{D,\rho}\sqrt{\frac{\log_6 t}{\log_7 t}},
       \qquad 0<\rho<1,
\]
for sufficiently small \(c_{D,\rho}>0\), still with the opposite-sign lag four omitted. This version uses the degree-tracked effective abc argument of §1 rather than a uniform constant in the moving binary forms theorem. For the monic composite \(P_h(T^D+u)\mp1\), its degree is \(Dh\) and its log coefficient height is \(O_D(h\log(2+h+|u|))\). The parameter in the cited Belyi construction may therefore be bounded by
\(\exp(C_Dh^2\log(2h))(1+\log(2+|u|))\).
The displayed restrictions bound it by a fixed constant times \((\log_5 t)^{\rho+C'_D c_{D,\rho}^2+o(1)}=o(\log_5 t)\). Thus the four-high additive error is \(o(\log t)\). The resulting log radical lower bound \((Dh-1-1/8)\log t-o(\log t)\) again contradicts the loss \(D\log t\) from a shared prime \(p^2\) with \(p>n+h\).

The refined congruence \(n\equiv397\bmod450\) used in §6 is also verified in the linked Lean file; the analytic band exclusions deduced from it are proved in the text.
