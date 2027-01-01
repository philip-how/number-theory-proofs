# Uniform critical-height budget across dilation/power menus

1 January 2027. Extension of the menu-independent private height theorem to actual original exponent dilations. The row prime is now a large factor of the original integer exponent, and the private branch is the intrinsic reciprocal quotient containing that factor. It applies to multiple fixed subsequences of ONE original shift as well as distinct power shifts. No claim that an actual owner must lie in this branch, or squarefree-infinitude result, is made.

Fix coprime independent integers \(a,C>1\), sign \(\sigma=\pm1\), \(A=-\sigma a\). Let \(\mathcal M\) be a finite menu of integer pairs \((v,u)\), with \(v\) positive odd, \(u\) positive, whose ratios \(u/v\) are pairwise distinct. Consider actual values
\[
                       a^{vr}+\sigma C^u
\]
at prime rows \(r\in[X,2X]\), with \(r\) sufficiently large odd. A prime factor \(p\) has \(A^{v r}=C^u\bmod p\). Write \(Q_p=\operatorname{ord}_{\mathbb F_p^\times/\langle C\rangle}(A)\), \(E_p=\operatorname{ord}_p(C)\). The large-factor private branch here means \(r\mid Q_p\) (it need not equal \(r\)). The integer \(Q_p\) divides \(vr\), and by cyclic group order
\[
              rE_p\mid Q_p E_p=|\langle A,C\rangle\bmod p|\mid p-1.
\]
Thus every such prime \(p\le XH\) has \(p>X,\ E_p\le H\), independent of \((v,u)\).

Assume \(X>\max(v,u)\) over the finite menu and \(\log X/\log C>\max |u v'-u'v|\) over distinct pairs; both hold eventually for fixed menus. These explicit conditions also allow growing menus. If one private prime occurs at two labels with row primes \(r,r'\), its intrinsic quotient \(Q_p\) is divisible by \(r\) but divides \(v'r'\); since \(r>v'\), necessarily \(r'=r\). At the same row, eliminating \(A^{vv'r}\) from the two actual relations gives \(C^{u v'}=C^{u' v}\bmod p\). Thus \(E_p\mid u v'-u'v\), a nonzero fixed determinant by the distinct ratio condition. But \(E_p>\log X/\log C\) since \(p>X\) and \(p\mid C^{E_p}-1\). This is impossible; the prime owns at most one actual label across the entire Cartesian bank.

For each intrinsic \(E\le H\), the allowable primes are \(>X\) and divide \(\Phi_E(C)\); the order condition is exact as \(p\nmid E\). Their log-product budget is at most \(\phi(E)\log(C+1)\). Therefore
\[
 \boxed{\#\{(r,v,u):\text{ any actual large-factor private owner }p\le XH\}
               \ll_C H^2/\log X .}
\]
The constant has no dependence on the number or magnitudes of the dilation/power pairs. At common native depths \(b\ge2\), with actual contact depth \(h\ge b\), base-\(a\) native depth \(s_a\ge b\), and \(p\nmid u\), the square/higher relation forces \(s_C\ge b\) because \(p\nmid vr\): \(p>X>\max v\), and \(r\mid Q_p\) implies \(p>r\). This also follows by comparing \(A^{vr(p-1)}\) and \(C^{u(p-1)}\) modulo \(p^b\). Then \(p^b\mid\Phi_E(C)\), and the named verified relative-abc cyclotomic deficit bound from the companion theorem gives the improved count
\[
              \ll_C H^2/((b-1)\log X\,\log\log(10H)).
\]
As before the ordinary branch is not covered by the repeated deficit.

For the special family of one fixed original shift \(u=u_0\), select arbitrarily many distinct fixed odd dilations \(v\). Their ratios are distinct automatically. Consequently among these genuine subsequences of \(a^n+\sigma C^{u_0}\), the fraction of labels admitting an owner of height \(p\le B X^{3/2}\) whose reciprocal quotient contains the row prime \(r\) is \(O_C(B^2/|\mathcal M|)\). The threshold uses \(X\), the row PRIME scale, not the full original exponent \(vr\); it must not be rescaled to \(B(vX)^{3/2}\) uniformly in the dilations.

As an unconditional growing-shift example take \(v=1,\ 1\le u\le R=\lfloor(\log X)/(2\log C)\rfloor\). Then the fraction of all Cartesian labels having a private owner \(p\le X^{3/2}\sqrt{\log X}/w(X)\) is \(O_C(w(X)^{-2})=o(1)\) for any \(w(X)\to\infty\) in the nontrivial height range. At common native depth \(b=2\), the named deficit estimate gives the further factor \(\sqrt{\log\log X}\) in this growing-menu height threshold. This is not a result on eventual nonsquarefreeness of a growing menu, whose thresholds are not uniform; it only counts actual low-height private contacts across the indicated actual values.

The complementary branch \(r\nmid Q_p\) has \(Q_p\mid v\), one of the finitely many divisor colors for a fixed dilation. It may provide square owners; no exclusion of that branch is made. In particular this result alone does not force large owners on a fixed subsequence or solve Erdős #1102.