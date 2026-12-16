# Factorial prime contacts at fifths

*AI-assisted proof note, December 2026. No priority claim.*

For \(p=5m+1\), use the order-five Jacobi sum \(J\) defined below, and write its quadratic trace as
\[
 L=J+\bar J=(x+z\sqrt5)/2 .
\]
At the lower fifth anchors \(m,2m\), its two quadratic-trace embeddings yield exact distinct tame tests. They give three results about **actual prime divisibility**, and therefore about actual square contacts:

- Neither \(m!\) nor \((2m)!\) can be a sign simultaneously modulo the same sufficiently large \(p\). More generally lower targets \(a,b\) at the two anchors are incompatible if \(a=\pm b^3\), and the same test applies to transferred targets at nearby rows.
- With arbitrary independently chosen offsets \(|s_1|,|s_2|\le S\) at the two lower anchors, and any fixed finite menu of nonzero constant integer shifts, the number of shared-prime contacts in \(X<p\le2X\) is
  \[
     O_\varepsilon\!\left(X^{1/2+\varepsilon}
          (S+1)^2\left(1+\frac{S\log(2+S)}{\log X}\right)\right).
  \]
  The implicit constant can depend on the menu. This saves a power for \(S\le X^{1/6-\eta}\), \(\eta>0\).
- The small-coordinate sector \(\min(|x|,|z|)\le X^\beta\) for \(\beta<1/2\) contains \(O_\varepsilon(X^{1/2+\beta+\varepsilon})\) eligible primes, even without a contact condition. Consequently the number of actual contacts in either fifth window of width \(S\le X^\delta\) on this sector is power-saving when \(\beta+\delta<1/2\).

The corresponding upper anchors \(4m,3m\) use Wilson-reflected targets. None of the bounds excludes generic single contacts in the full fifth sectors.

## Two conjugate Jacobi reductions

Take \(\chi=\omega^{-m}\) using the Teichmüller character at a chosen prime over \(p\) in \(\mathbb Q(\zeta_5)\), and \(J=J(\chi,\chi)\), \(J'=\sigma_2 J\) with \(\sigma_2:\zeta_5\mapsto\zeta_5^2\). Write \(F_i=(im)!\). The usual Jacobi norm identity \(J\bar J=p\) follows from the Gauss-sum product formula. On reduction modulo the chosen prime, the two binomial sums give
\[
 J\equiv-\binom{4m}{m}=-F_2/F_1^2,\qquad
 J'\equiv-\binom{3m}{2m}=1/(F_1F_2^2).
\]
Indeed expand \(t^{4m}(1-t)^{4m}\) and \(t^{3m}(1-t)^{3m}\). The only surviving positive power sums select the \(m\)-th and \(2m\)-th coefficients, and \(m\) is even. Wilson gives \(F_4F_1=F_3F_2=-1\bmod p\). The conjugate sums vanish (their degrees are at most \(4m<p-1\)).

The quadratic trace \(L\) is integral in \(\mathbb Q(\sqrt5)\), so \(x,z\) are integers. Both embeddings of \(L\) have size at most \(2\sqrt p\). Its two exact reductions are
\[
 J\equiv(x+z\sqrt5)/2,\qquad J'\equiv(x-z\sqrt5)/2 .
\]
Neither coordinate is zero. To see this, put \(\Delta=\zeta_5-\zeta_5^{-1}\) so that \(\Delta^2=-(5+\sqrt5)/2\) (choose the sign of \(\sqrt5\) accordingly). In the fixed anti-invariant lattice write \(J-\bar J=\Delta(g+h\sqrt5)/d\), with integers \(g,h=O(\sqrt p)\) and a fixed denominator \(d\). Since \(4p=L^2-(J-\bar J)^2\) is rational, its irrational coefficient gives
\[
             (g+5h)^2-20h^2=-d^2xz.
\]
If \(xz=0\), irrationality forces \(g=h=0\); then \(J\) is real and \(J^2=p\) in \(\mathbb Q(\sqrt5)\), impossible for \(p\equiv1\bmod5\). In addition, fixing \(x,z\) leaves a nonzero real-quadratic norm equation of size \(O(X)\). There are \(O_\varepsilon(X^\varepsilon)\) integral solutions with \(|g|,|h|\ll\sqrt X\), by the divisor bound for ideals and the logarithmic count per quadratic unit orbit. Each determines \(J\) and hence \(p\). Summing over the \(O(X^{\beta+1/2})\) pairs proves the thin-sector statement.

## Single and paired marker tests

Write a rational target at the nominal lower anchor as \(u/v\), with actual shifted-row hits transferred to the anchor by the rational factorial product \(\prod_i(i-1/5)\) or \(\prod_i(i-2/5)\), including the inverse product for negative offsets. By the preceding reductions \(J^2J'=F_1^{-5}\) and \((J')^2/J=-F_2^{-5}\). Thus the norms from \(\mathbb Q(\sqrt5)\) of the following integers are necessary prime divisibility markers:
\[
 \begin{array}{ll}
  1/5:&u^5(x+z\sqrt5)(x^2-5z^2)-8v^5,\\
  2/5:&u^5(x-z\sqrt5)^2+2v^5(x+z\sqrt5).
 \end{array}
\]
Both markers are nonzero. In the first, \(z(x^2-5z^2)\ne0\). In the second, cancellation of the irrational coefficient would require \(v^5=u^5 x\), leaving the nonzero rational coefficient \(u^5(3x^2+5z^2)\).

For simultaneous contacts, let the two transferred rational targets be \(a,b\). The trace reductions give
\[
 x\equiv-b/a^2+1/(a b^2),\qquad
 z\sqrt5\equiv-b/a^2-1/(a b^2)\pmod p .
\]
If \(a=b^3\) the first expression vanishes; if \(a=-b^3\) the second does. Since \(x,z\ne0\) have size \(O(\sqrt p)\), neither can vanish modulo \(p\) for large \(p\), proving the incompatibility and the sign claim.

For fixed offsets and constant shifts, clear denominators of the first trace condition. The resulting integer at each possible \(x\) has log-height \(O(\log X+(|s_1|+|s_2|)\log(2+|s_1|+|s_2|))\), giving the desired divisor count if nonzero. If it is zero as an integer it fixes \(x\), and the \(O(\sqrt X)\) remaining \(z\)'s each cost \(O_\varepsilon(X^\varepsilon)\) by the nonzero norm equation above. Summing over the offset pairs proves the shared-prime bound. Wilson changes an upper target to a signed reciprocal at the reflected lower row; both possible signs may be tested without changing the estimate.


## Exact simultaneous contacts at all lower anchors of a prime denominator

For **every fixed prime denominator \(\ell\ge5\)** and every fixed nonzero integer shift \(c\), only finitely many primes \(p\equiv1\bmod\ell\) have
\[
 p\mid (jm)!+c\qquad\text{for every }1\le j\le(\ell-1)/2,\qquad m=(p-1)/\ell .
\]
Also only finitely many such \(p\) have every one of these factorials equal to a sign modulo \(p\), with the signs chosen independently. This is a simultaneous-contact theorem: it does not force a factorial row to be free of prime factors elsewhere.

At \(\ell=5\) the independent signs were treated above. For one fixed integer \(c\), the trace \(x\) in the fifths calculation would be \(1/c-1/c^3\bmod p\). Its size \(O(\sqrt p)\) makes this a rational equality for large \(p\). It is not integral at \(|c|>1\) and is zero at \(|c|=1\), again impossible.

For \(\ell\ge7\) use \(K=\mathbb Q(\zeta_\ell)\), its real subfield \(F\), \(\chi=\omega^{-m}\), and \(L=J(\chi,\chi)+\overline{J(\chi,\chi)}\). Write \(J_a=\sigma_a J\). At the chosen place over \(p\), expansion of the binomial sum gives \(J_a\equiv-F_{2a}/F_a^2\ne0\) for \(1\le a\le(\ell-1)/2\), where \(F_i=(im)!\); for the upper half of \(a\bmod\ell\) the sums vanish because their polynomial degrees are below \(p-1\). For the lower half, the surviving term has shift \(am\), and Wilson gives the displayed expression. Thus the conjugates of \(L\) reduce precisely to those lower-half values of \(J_a\). In the independent-sign case Wilson implies that they are signs. In the same-shift case they take just the two fixed rational values \(1/c,-1/c^3\).

The trace \(L\) actually generates \(F\). Any automorphism fixing \(J\) must stabilize the set of lower-half nonzero orientations. A multiplier \(h>1\) in this half cannot stabilize it: \(b=\lceil\ell/(2h)\rceil\) also lies in the half, but \(\ell/2<hb<\ell\). As a stabilizing multiplier must be in the half by applying it to \(1\), this proves \(\mathbb Q(J)=K\). Now \(J\bar J=p\), so \(J\) solves a quadratic equation over \(\mathbb Q(L)\), forcing \(\mathbb Q(L)=F\).

More generally suppose all conjugate traces reduce to one of two fixed rational targets \(u\ne v\). Clear their denominators with \(d>0\) and let \(y=2dL-d(u+v)\). Since \(p\) splits completely, the congruences at all embeddings give
\[
 y^2=C+p\gamma,\qquad C=d^2(u-v)^2\ne0,\qquad \gamma\in\mathcal O_F.
\]
All conjugates of \(\gamma\) are bounded independently of \(p\) since \(|\sigma(L)|\le2\sqrt p\). There are therefore only finitely many \(\gamma\) in this fixed integer lattice. Also \(\gamma\ne0\), since \(y\) generates \(F\), of degree at least three. If the two targets coincide, \(dL-du\) is divisible by \(p\) in \(\mathcal O_F\), and the size of every conjugate forces \(L=u\) for large \(p\), already impossible.

Fix one of the finitely many possible \(\gamma\), and put \(E=\mathbb Q(\gamma)\). Because \(y\) generates \(F\) and \(y^2\in E\), \([F:E]\le2\). In either case \([E:\mathbb Q]\ge3\): \([F:\mathbb Q]=(\ell-1)/2\), and when this is even it is at least six for \(\ell\ge7\). If \(F=E\), the integer \(\operatorname{Norm}_{E/\mathbb Q}(C+p\gamma)\) is the square of \(\operatorname{Norm}(y)\). Otherwise write \(F=E(\sqrt\Delta)\) with \(\Delta\) integral and nonzero, and \(y=\sqrt\Delta\,u_0\) for \(u_0\in E\). Choose a fixed \(d_0\) with \(d_0/\sqrt\Delta\) integral, put \(D=\operatorname{Norm}_E(\Delta)\), and \(e=[E:\mathbb Q]\). Then
\[
 D d_0^{2e}\operatorname{Norm}_E(C+p\gamma)
       =\big(D\operatorname{Norm}_E(d_0u_0)\big)^2 .
\]
In both cases the right square is integral and the left is a fixed polynomial in \(p\) of degree \(e\ge3\) with distinct roots \(-C/\sigma(\gamma)\). Siegel's theorem on integral points of this nonsingular hyperelliptic curve gives finitely many \(p\), with no effective cutoff asserted. This proves the simultaneous-contact claim. In particular it also prevents simultaneous square contacts at all these anchor rows, without addressing isolated square divisors.


### Effectivity for the integer-shift and independent-sign claims

The two claims in the opening paragraph of this section in fact have an elementary effective cutoff. In the notation of the proof, suppose \([F:\mathbb Q(\gamma)]=2\). Its involution would send \(L\) to \(u+v-L\). For a fixed integer shift with \(|c|>1\), the sum \(u+v=1/c-1/c^3\) is not an integer, whereas the sum of these two integral traces would be a rational algebraic integer. In the sign case (including \(c=\pm1\)), the involution would send \(L\) to \(-L\). A lift \(\sigma_h\) to \(K\) would then send \(J\) to either \(-J\) or \(-\bar J\), by the quadratic equation with norm \(p\). In the latter case apply complex conjugation to get \(\sigma_{-h}J=-J\). In either case the corresponding multiplier preserves the lower-half support, so is the identity, impossible for a nontrivial action on \(F\). Thus \(\gamma\) generates \(F\) in both cases.

Set \(T=d(u-v)\), \(C=T^2\), \(f=[F:\mathbb Q]\). For large \(p\), the trace \(\tau=\operatorname{Tr}_F(y)\) is exactly one of the finitely many integers \(T\sum_i \epsilon_i\), since these are its possible residues modulo \(p\) and it has size \(O(\sqrt p)\). Let \(\gamma_i\) be the distinct nonzero conjugates of \(\gamma\). The polynomial
\[
 \mathcal P_{\gamma,\tau}(Z)=
    \prod_{\epsilon_i=\pm1}
        \left(\tau-\sum_{i=1}^f\epsilon_i\sqrt{C+Z\gamma_i}\right)
\]
lies in \(\mathbb Z[Z]\) by sign symmetry and Galois invariance. It is nonzero: the linear radicands have distinct roots and independent squareclasses in \(\overline{\mathbb Q}(Z)^\times/(\overline{\mathbb Q}(Z)^\times)^2\), by valuations at these roots, so flipping one sign prevents a factor from being identically zero. The relation \(y_i^2=C+p\gamma_i\) makes \(p\) a root. This proves finiteness effectively without Siegel for these targets. For example, with \(G=(4d+|d(u+v)|)^2+C\) bounding \(|\gamma_i|\), Cauchy's coefficient bound and then the root bound give
\[
 p\le 1+\left(f|T|+f\sqrt{C+G}\right)^{2^f}
\]
after the initial trace comparison holds. This is deliberately coarse.

### A short exact seventh-denominator calculation

For \(\ell=7\) and the independent-sign case the exceptional set is empty. For \(p\ge289\), \(\operatorname{Tr}(L)\) equals the sum of the three signs, since \(|\operatorname{Tr}(L)|\le6\sqrt p\). All signs equal would force \(L=\pm1\), as \(L\mp1\in p\mathcal O_F\) and each embedding is smaller in magnitude than \(p\). Negate \(L\) if necessary to leave trace \(1\).

Let \(t=\operatorname{Tr}(\gamma)\), \(u=\sigma_2(\gamma)\), \(s=\sigma_2(L)\) and \(z=\operatorname{Norm}(L)\), with \(\gamma=(L^2-1)/p\) and \(\sigma_2\) denoting the second elementary symmetric function in this paragraph. The identities for the symmetric functions of the squares give
\[
 s=-1-pt/2,\qquad z=s+\frac{p^2}{2}(t^2/4-u).
\]
In particular \(t\) is even, \(0\le t\le12\), and \(t^2/4-u\) is integral. If it is nonzero,
\[
 |z|\ge p^2/2-6p-1>8p^{3/2}\qquad(p\ge289),
\]
contrary to \(|L_i|\le2\sqrt p\). Otherwise \(z=s\), and the irreducible cubic of \(L\) would factor as \((X-1)(X^2+s)\). The remaining primes are \(29,43,71,113,127,197,211,239,281\); direct modular multiplication gives no simultaneous signs at \((p-1)/7,2(p-1)/7,3(p-1)/7\) for any of them.


## Composite denominators

The effective argument in fact works for **every odd denominator \(D\ge5\)**, testing only the lower *reduced* anchors \(jm\) with \(1\le j<D/2\), \((j,D)=1\), where \(p=Dm+1\). The lower-half support of \(J(\omega^{-m},\omega^{-m})\) is now
\[
 S=\{a\bmod D:(a,D)=1,\ 1\le a<D/2\}.
\]
Its multiplicative stabilizer is still trivial: if \(h>1\) in \(S\) stabilizes it, let \(b\) be the first power of two with \(bh>D/2\). Then \(b<D/2\), \(bh<D\), and \(b\) is a unit because \(D\) is odd. This contradicts stability. The same binomial proof gives the lower-half nonzero residues \(-F_{2a}/F_a^2\); to read them only the reduced lower anchors are needed, since both \(2a\) and \(D-2a\) are units. Thus the trace again generates the full real subfield. Its degree is at least two, and the effective argument applies without change to independent signs and to one fixed integer shift.

In particular, at **every fixed denominator \(D\ge4\)** there are only finitely many primes \(p\equiv1\bmod D\) for which *all* the lower anchors \(jm\), \(1\le j<D/2\), give the same fixed integer shift contact. The analogous statement holds for independent signs. Denominators with an odd divisor at least five inherit its reduced anchors. If \(4\mid D\), use the exact quarter: the quartic test with \(R=1\) forces \(1\pm2c^2h\equiv0\bmod p\), impossible for large \(p\) since the integer has size \(O_c(\sqrt p)\) and cannot be zero. The remaining denominator \(D=6\) includes both the third and sixth. A fixed integer contact at the exact third forces \(|c|=1\) for large \(p\) by \(1+c^3 T\equiv0\bmod p\) and the trace bound, and the [third–sixth incompatibility](factorial-cubic-quartic-sextic-anchors.md#a-prime-cannot-hit-both-the-cubic-and-sextic-indices) then applies.

For denominator \(9\), the reduced lower anchors are \(m,2m,4m\). Its real trace also has degree three, so the explicit \(p\ge289\) septic argument applies verbatim to independent signs. The split primes below 289 are \(19,37,73,109,127,163,181,199,271\), and direct modular multiplication at the three reduced anchors excludes each. Thus the denominator-nine sign obstruction, like the seventh, has no exceptional split prime.
