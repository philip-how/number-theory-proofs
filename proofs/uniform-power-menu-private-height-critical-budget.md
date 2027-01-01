# Menu-independent private-owner height budget at the critical polynomial scale

1 January 2027. This improves the private-owner height inventory simultaneously across arbitrary fixed power colors. The key is to count the intrinsic full order of \(C\), not the order of the color \(C^u\); the total bound is independent of the size or number of the powers. It applies to actual first-power contacts and to all square owners, ordinary or common Wieferich. It yields a conditional necessary high-height alternative across many fixed shifts, not a fixed-shift squarefree result.

Fix odd \(C>1\) and \(a\ge2\) coprime to \(C\), and take positive shifts \(C^u\) with \(u\) positive integers. At an odd prime row \(r\in[X,2X]\), let \(p\) be an actual odd prime dividing \(a^r+C^u\), and let
\[
 D=\operatorname{ord}_p(-a),\quad E=\operatorname{ord}_p(C),\quad
 Q_p=\operatorname{ord}_{\mathbb F_p^\times/\langle C\rangle}(-a).
\]
Since \((-a)^r=C^u\bmod p\), \(Q_p\in\{1,r\}\). The private case \(Q_p=r\) has a stronger intrinsic height relation than the color cofactor \(f=D/r=\operatorname{ord}_p(C^u)\):
\[
                 rE=|\langle -a,C\rangle\bmod p|\mid p-1 .
\]
Indeed the quotient of the indicated generated subgroup by \(\langle C\rangle\) has order \(Q_p=r\), and \(|\langle C\rangle|=E\). In particular \(E\le(p-1)/r\) irrespective of the size of \(u\).

## 1. Uniform height budget across colors

Let \(\mathcal U\) be any finite set of distinct positive integers. For \(H\ge1\), consider all actual labels \((r,u)\), \(r\in[X,2X]\) prime and \(u\in\mathcal U\), possessing ANY private owner \(p\le XH\). Since \(rE\mid p-1\), every such \(p\) is \(>X\), \(E\le H\), and \(p\) divides the exact cyclotomic factor \(\Phi_E(C)\); exactness follows from \(\operatorname{ord}_p(C)=E\) and \(p\nmid E\). For a fixed \(E\), the elementary norm bound
\[
        \log|\Phi_E(C)|\le\phi(E)\log(C+1)
\]
gives at most \(O_C(\phi(E)/\log X)\) candidate primes \(p>X\), even without imposing any upper bound on these prime factors.

Every candidate \(p\) has intrinsic \(Q_p\), hence determines at most one possible row \(r=Q_p\) in its private branch. At the same row, two different color contacts would force \(C^u=C^{u'}\bmod p\), so \(E\mid u-u'\). Since \(p\mid C^E-1\) gives \(E>\log X/\log C\), this is impossible for all sufficiently large \(X\) for any fixed menu. More generally it is impossible for any growing menu satisfying \(\max_{u,u'\in\mathcal U}|u-u'|<\log X/\log C\), even if the individual exponents are much larger. Thus each counted private prime supplies at most one actual label across the entire row-color bank.

Summing over \(E\le H\), regardless of the menu, proves the crucial bound
\[
 \boxed{\quad
 \#\{\text{labels with any private owner }p\le XH\}
       \ll_C H^2/\log X .
 \quad}
\]
The implied constant does NOT depend on the number or sizes of the power exponents. This is a height bound, not a true-rank bound: only the former gives \(E\le H\) uniformly in the powers.

If \(R=|\mathcal U|\) and \(H=B\sqrt X\) for any fixed \(B>0\), the fraction of all Cartesian labels having even one private owner \(p\le B X^{3/2}\) is \(O_C(B^2/R)\), for large \(X\). Thus one can make the exceptional proportion arbitrarily small by choosing a sufficiently large fixed menu, even at an arbitrarily large fixed multiple of the critical polynomial height. No assumption is made that the other labels actually have square owners. This extends the single-power \(o(X^{3/2})\) cutoff in a menu-uniform but proportion-only sense, not as an improved individual exponent.

## 2. Common native depth variant

At an actual owner of depth \(h\), suppose \(p\nmid u\) and \(p\ne r\) (automatic eventually for fixed colors and \(p>X\)). The relation of principal \(p\)-adic logarithms from \((-a)^r=C^u\bmod p^h\) shows
\[
             \min(h,s_a)=\min(h,s_C),
 \qquad s_a=v_p(a^{p-1}-1),\quad s_C=v_p(C^{p-1}-1),
\]
because both \(r,u\) are units modulo \(p\); equivalently compare the two unit multiples of local logarithms modulo \(p^h\). In particular an actual common-native-depth \(b\ge2\) owner, meaning \(h,s_a\ge b\), has native depth \(s_C\ge b\). Since \(E=\operatorname{ord}_p(C)\mid p-1\) and the quotient is prime to \(p\), \(p^b\mid\Phi_E(C)\) at exact order \(E\).

Use the previously verified relative-abc cyclotomic deficit estimate
\(\delta(\Phi_E(C))\ll_C E/\log\log(10E)\), where
\(\delta(M)=\log M-\log\operatorname{rad}M\). This is the named relative-abc consequence from the companion theorem, not an elementary estimate proved here. Each common-depth \(b\) prime \(p>X\) costs at least \((b-1)\log X\) of that actual deficit, so the same menu-independent proof gives
\[
 \#\{\text{labels with such a private owner }p\le XH\}
 \ll_C \frac{H^2}{(b-1)\log X\,\log\log(10H)}.
\]
For arbitrary fixed \(B>0\) and \(H=B\sqrt{X\log\log X}\), the fraction across a fixed \(R\)-color menu is \(O_C(B^2/((b-1)R))\), uniformly in the actual heights below that bound. As before the imposed common depth must occur; the ordinary branch is not covered by this deficit refinement. The finite-power assumption ensures \(p\nmid u\) eventually; for growing menus retain that explicit restriction.

## 3. Necessary consequence if every fixed translate eventually fails

For the intended base \(a=2\), take \(C=3\), or more generally positive \(a,C\) as above with \(a+C\) squarefree. Suppose the fixed reciprocal recurring-square bank
\[
     J_{\rm rec}=\{p\text{ odd prime}:p^2\mid C^v+a
                             \text{ for infinitely many positive integers }v\}
\]
is finite. For every \(p\in J_{\rm rec}\), coprimality to \(aC\) is automatic (a prime dividing one cannot divide the fixed reciprocal value). Put \(M_a=\operatorname{lcm}_{p\in J_{\rm rec}}\operatorname{ord}_{p^2}(a)\) and \(M_C=\operatorname{lcm}_{p\in J_{\rm rec}}\operatorname{ord}_{p^2}(C)\), with empty lcm one. On all rows \(r\equiv1\bmod M_a\), and every **odd** power \(u\equiv1\bmod M_C\), the value \(a^r+C^u\) is congruent to the squarefree anchor \(a+C\bmod p^2\) for all bank primes, so none can own a square there. If \(a\) is odd, then \(a^r+C^u\equiv a+C\bmod4\) for odd exponents, excluding a square at 2 as well; if \(a\) is even the values are odd.

For every actual square owner at a sufficiently large prime row, \(Q_p=1\) implies recurring square divisibility in the fixed reciprocal \(C^v+a\): if \(C\) is ordinary, tame phases lift to depth two, and if \(C\) is Wieferich, the original square Fermat relation forces \(a\) Wieferich because \(r\) is invertible modulo \(p\). (The possible \(p=r\) is excluded by Fermat's theorem and sufficiently large \(r\) for each fixed shift.) In the second case the tame relation already holds modulo \(p^2\) by Teichmüller reduction. Thus the fixed progression and allowed powers admit only private square owners.

The prime number theorem in the fixed progression \(r\equiv1\bmod M_a\) supplies \(\asymp X/\log X\) prime rows. If in addition every fixed power shift \(a^n+C^u\) in this allowed set is eventually nonsquarefree (as property P for \(2^n+1\) would require for \(a=2,C=3\)), then each sufficiently large label has a private square owner, for every fixed finite menu of such powers. For any fixed \(B>0\), the uniform height budget now shows
\[
 \frac{\#\{\text{labels all of whose square owners exceed } B X^{3/2}\}}
      {R\,\#\{\text{progression prime rows}\}}
       \ \ge 1-O_{C,M_a}(B^2/R)
\]
for large \(X\). Taking arbitrarily large FIXED \(R\) makes this high-only label proportion arbitrarily close to one; the constant has no dependence on the selected powers. Thus eventual failure across all these fixed shifts would require many actual isolated owners beyond arbitrarily large constants times the critical height scale, not merely arbitrary ordinary contacts. The conditional finite reciprocal-bank hypothesis and eventual-failure hypothesis are essential to this last application.

For clarity there is no uniform eventual-failure threshold over infinitely many shifts. One may diagonalize to a growing finite menu only with a sufficiently slowly diverging size after all its fixed-shift thresholds, and additionally retain the menu-difference condition from Section 1. This also permits a sufficiently slowly diverging \(B=B(X)\) with \(B^2=o(R)\), but does not give a fixed polynomial exponent larger than \(3/2\) or prove squarefreeness of any fixed translate.