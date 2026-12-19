# Simultaneous smooth-shift exclusions at factorial centers

*AI-assisted proof note. These windows exclude one specified prime at each factorial row, not all prime divisors of the row. Earlier [Jacobi-anchor estimates](factorial-jacobi-anchor-square-gates.md) give much wider bands for a fixed finite menu; the distinction here is a common prime selected by a Frobenius condition and simultaneous exclusion for every smooth shift, with no height bound on the shift.*

The main result is a [growing family of denominators](#3-a-growing-family-of-denominators): the same prime has at least one lower and one reflected window at every prime denominator up to a growing cutoff. First, the fixed-center versions give the exact locations.

There is an absolute \(\delta>0\) such that, writing \(H=\lfloor\delta\log X\rfloor\), for every \(\varepsilon>0\) and sufficiently large \(X\) there are \(\gg_\varepsilon X^{1-\varepsilon}\) primes \(X<p\le2X\), \(p\equiv1\bmod24\), with the following property:
\[
 p\nmid n!+c
 \quad\text{if}\quad
 \min_{j\in\{1/4,1/3,2/3,3/4\}} |n-j(p-1)|\le H
 \quad\text{and}\quad \left(\frac cp\right)=1.
 \tag{1}
\]
For each of the same primes, every nonzero signed integer \(c\) whose prime factors are at most \(4H+1\) has \(\left(\frac cp\right)=1\), so (1) holds simultaneously for all of them. One may also include any fixed finite set of extra prime factors.

A separate family of \(\gg_\varepsilon X^{1-\varepsilon}\) primes \(X<p\le2X\), \(p\equiv9\bmod16\), satisfies
\[
 p\nmid n!+c\quad\text{for all } |n-(p-1)/2|\le H
 \quad\text{and every nonzero fourth-power residue }c\bmod p.
 \tag{2}
\]
Here every signed integer with prime factors at most \(2H+1\), or in any fixed finite additional prime menu, is a nonzero fourth-power residue. The same \(\delta\) can be used by choosing it small enough for both constructions.

## 1. Factorial characters at the exact centers

Write \(\chi(j)=(j/p)\). If \(p\equiv1\bmod12\) and \(m=(p-1)/3\), the Dirichlet class-number formula for the fundamental discriminant \(-3p\) gives
\[
 h(-3p)=2\sum_{1\le j\le m}\chi(j).
\]
Indeed, group its weighted sum \(-\sum_{a=1}^{3p}a\chi_{-3p}(a)/(3p)\) by \(a=j,j+p,j+2p\) with the Kronecker character \(\chi_{-3p}(a)=(\frac{-3p}{a})\). The weights from \(\chi_{-3}\) reduce the sum to \(-\sum_{1\le j<p,\ j\equiv2\bmod3}\chi(j)\). The sums over \(j\equiv0,1\bmod3\) agree by \(j\mapsto p-j\); the former is \(\sum_{1\le j\le m}\chi(j)\) since \(\chi(3)=1\). As \(4\mid m\), the parity of the number of nonresidues among \(1,\ldots,m\) gives \(\chi(m!)=(-1)^{h(-3p)/4}\). [Piccolo, §3.3, equation (3.2)](https://www.impan.pl/shop/en/publication/transaction/download/product/114456#page=8) gives \(8\mid h(-3p)\) exactly when \(-3\) is a fourth power modulo such a prime. Thus on this progression \(\chi(m!)=(-3)^{(p-1)/4}\), identifying the two signs.

Similarly for \(p\equiv1\bmod8\) and \(m=(p-1)/4\), grouping the \(-4p\) formula by \(j,j+p,j+2p,j+3p\) gives \(h(-4p)=2\sum_{1\le j\le m}\chi(j)\): the four weights are \(-2p,-2p,2p,2p\) for \(j\equiv0,1,2,3\bmod4\) before dividing the weighted sum by \(-4p\). The classes 0 and 1 agree by reflection and the class 0 sum is the displayed partial sum. Hence
\[
 \chi(m!)=(-1)^{m/2}(-1)^{h(-4p)/4}.
\]
For this case [Koymans–Milović, §2.1](https://discovery.ucl.ac.uk/id/eprint/10073321/1/KM1_Compositio.pdf#page=6) recall that \(8\mid h(-4p)\) precisely when \(p\) splits in \(\mathbb Q(\zeta_8,\sqrt{1+i})\). Write \(\sqrt{1+i}=\zeta_{16}\sqrt[4]{2}\); the Frobenius fixes \(\zeta_8\) and acts on \(\zeta_{16}\) by \(\zeta_{16}\mapsto(-1)^{m/2}\zeta_{16}\). Its sign on \(\sqrt[4]{2}\) is \(2^{(p-1)/4}\). The displayed signs combine to give \(\chi(m!)=2^{(p-1)/4}\) throughout \(p\equiv1\bmod8\). Thus one may select the nonresidue cases at both centers without fixing \(p\bmod16\).

If these two factorials are nonresidues, then \(r(m+j)\equiv rj-1\bmod p\) at \(m=(p-1)/r,\ r=3,4\). If all primes up to \(4H+1\) are residues and \(-1\) is a residue, these step factors are themselves residues for the entire window; multiplying or dividing them does not change the factorial character. Wilson reflection gives \(n!(p-1-n)!\equiv(-1)^{p-n}\bmod p\), so the upper reflected windows have the same character. This proves (1) once the prime population is shown.

For (2), put \(m=(p-1)/2\). Wilson gives \((m!)^2=-1\bmod p\) here, so \(m!\) has order 4. The fourth-power subgroup has order \((p-1)/4\equiv2\bmod4\), so it does not contain \(m!\); it does contain \(-1\). If all primes up to \(2H+1\) are fourth powers, every step factor in the analogous identity for \(r=2\) is a fourth power. The whole window stays outside the subgroup.

## 2. Prime selection and quantitative count

For the four windows take \(K=\mathbb Q(i)\), \(E_2=K(\sqrt[4]{2})\), \(E_3=K(\sqrt[4]{-3})\), and \(E'=\mathbb Q(i,\sqrt{\ell}:\ell\le4H+1\text{ prime, or in the extra menu})\). The two \(E_j\) are cyclic of degree 4 over \(K\). For \(E_3\), the prime over 3 is totally ramified by Eisenstein and \(E_2\) is unramified there, so their intersection is \(K\). Over \(K\) the compositum \(E=E_2E_3\) has group \(C_4\times C_4\). Complex conjugation acts by inversion, so its commutator over \(\mathbb Q\) is the subgroup of squares of \(C_4\times C_4\). Its fixed field is \(\mathbb Q(i,\sqrt 2,\sqrt{-3})\). This is exactly \(E\cap E'\) for \(H\) large, because \(E'/\mathbb Q\) is abelian and contains those square roots.

In \(L=EE'\) there is therefore a unique element \(g\) which acts by the nonidentity square in both cyclic factors of \(E/K\) and is trivial on \(E'\). It is central since its restrictions are central and determine it uniquely; its singleton conjugacy class forces precisely the desired two quartic signs and the small primes to split in \(E'\). The cyclotomic conditions \(p\equiv1\bmod24\) follow from splitting in \(\mathbb Q(i,\sqrt2,\sqrt{-3})\). The extension \(L/K\) is abelian. Write \(q=O(1)\prod_{\ell\le4H+1}\ell\) with the fixed factors needed to include \(E'\subseteq\mathbb Q(\zeta_q)\). All characters of \(\operatorname{Gal}(L/K)\) are products of restrictions of characters from the fixed extension \(E/K\) and the multiquadratic extension \(E'/K\), since a character of a subgroup of a finite abelian group extends to the full group. The latter factors are base changes of Dirichlet characters of conductor dividing \(q\), so the maximum norm of a Hecke conductor for \(L/K\) is at most \(O(q^2)=\exp(O(H))\).

For the midpoint take \(E'=K(\sqrt[4]{\ell}:\ell\le2H+1\text{ prime, or in the extra menu})\) and \(L=E'\mathbb Q(\zeta_{16})\), again abelian over \(K\). The maximal abelian-over-\(\mathbb Q\) subfield of \(E'\) has elementary-abelian group: over \(K\) the Galois group has exponent 4 and complex conjugation inverts it, so abelianization kills its squares. Since \(E'\) contains \(\zeta_8\), it follows \(E'\cap\mathbb Q(\zeta_{16})=\mathbb Q(\zeta_8)\). The Frobenius trivial on \(E'\) and sending \(\zeta_{16}\) to its ninth power is compatible on this intersection and central. It gives the desired prime class. The conductor norm bound is again \(\exp(O(H))\). Away from 2 all ramified places lie over the designated primes and every conductor exponent is at most one by tame abelian ramification. At 2 the local characters have order dividing 4 and factor through the fixed finite quotient \(K_2^\times/(K_2^\times)^4\), so the local conductor exponents are bounded absolutely. This also covers the fixed cyclotomic factor.

In both cases \([L:\mathbb Q]\le\exp(O(H/\log(2H)))=X^{o(1)}\). Apply [Thorner–Zaman, Theorem 1.4](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-p.pdf#page=6) with the abelian subgroup \(\operatorname{Gal}(L/K)\) and the singleton class of \(g\). Since \(K\) is fixed and \(\log Q=O(\delta\log X)\) for the maximum conductor norm \(Q\), taking \(\delta>0\) sufficiently small makes the relative error less than \(1/20\) at both \(X\) and \(2X\), for the same field \(L\). Its main term is \([L:\mathbb Q]^{-1}(\operatorname{Li}(t)-\theta\operatorname{Li}(t^\beta))\), with \(\theta=0\) absent an exceptional zero. For \(\theta=0\) or \(-1\) the main term's dyadic increment is a fixed positive fraction of its value at \(2X\), and is \(\gg X/\log X\) before division by the degree. In the only suppressing case \(\theta=1\), put \(B(t)=\operatorname{Li}(t)-\operatorname{Li}(t^\beta)\). For \(\beta>1/2\) one has
\[
 B(X)\le \frac{X(1-X^{\beta-1})}{\beta\log X},
 \qquad B(2X)-B(X)\ge\frac{X(1-X^{\beta-1})}{\log(2X)}.
\]
A smaller \(\beta\) would already be negligible. Thus the dyadic increment beats the two relative errors even if the exceptional correction is substantial. Siegel's theorem for real Hecke characters of the fixed field \(K\) gives \(1-\beta\gg_{K,\epsilon}Q^{-\epsilon}\) for every \(\epsilon>0\); see also [Khale et al., Lemma 3.1](https://arxiv.org/abs/2008.09677). Consequently the count is \(\gg_\varepsilon X^{1-\varepsilon}\), since \([L:\mathbb Q]=X^{o(1)}\) and \(1-X^{\beta-1}\gg\min(1,(1-\beta)\log X)\). This use of Siegel does not give an effective starting \(X\) for the latter asymptotic lower bound.

As a finite cross-check, the two factorial character identities agree with direct modular evaluation for all 1,257 eligible quarter primes and all 619 third primes also congruent to 1 modulo 8 below 50,000. The calculation is not an input to the proof.

## 3. A growing family of denominators

There is also a simultaneous version with a growing number of separated windows at the same prime. Let \(Y=Y(X)\to\infty\), \(Y=o(\log X)\), and let \(H\ge1\) be integral with \(Z=Y(H+1)\le\delta\log X\) for a sufficiently small absolute \(\delta>0\). Write
\[
 {\mathcal Q}=\{q\le Y:q\text{ prime},\ q\equiv3\bmod4\}.
\]
For every \(\varepsilon>0\) there are \(\gg_\varepsilon X^{1-\varepsilon}\) primes \(X<p\le 2X\) such that **for every \(q\in{\mathcal Q}\)** some \(1\le u\le(q-1)/2\) has both width-\(H\) windows centered at \(u(p-1)/q\) and \((q-u)(p-1)/q\) free of contact with \(p\) for every signed \(Z\)-smooth nonzero shift. The \(2|{\mathcal Q}|\) selected windows are pairwise disjoint, since distinct reduced fractions have gap at least \(1/Y^2\). One may include the two quarter windows as well. In particular \(Y=H=\lfloor\sqrt{\delta'\log X}\rfloor\) works for any sufficiently small fixed \(\delta'>0\).

### The factorial parity identity

For \(p\equiv1\bmod4q\), put \(m=(p-1)/q\) and \(S_v=\sum_{1\le j\le v}(\frac jp)\). Then
\[
 h(-qp)=2\sum_{u=1}^{(q-1)/2}\left(\frac uq\right) S_{um}.
 \tag{3}
\]
To see this, group the Dirichlet class-number sum at residue \(r\) modulo \(p\), and put \(A(u)=\sum_{j=0}^{q-1}j(\frac{u+j}{q})\), where \(u\equiv r\bmod q\). Since \(A(u+1)-A(u)=q(\frac uq)\), the resulting expression
\[
 -\frac1q\sum_{u=0}^{q-1}A(u)T_u,\qquad
 T_u=\sum_{\substack{1\le r<p\\r\equiv u\bmod q}}\left(\frac rp\right),
\]
telescopes: \(T_0=S_m\), and \(T_u=S_{um}-S_{(u-1)m}\) for \(1\le u<q\), by multiplication by \(q^{-1}\equiv-m\bmod p\) and using \((\frac qp)=(\frac{-1}p)=1\). This gives \(\sum_{u=1}^{q-1}(\frac uq)S_{um}\); pairing \(u\) with \(q-u\) and using \(S_{(q-u)m}=-S_{um}\) proves (3). Since \(4\mid m\), it follows that
\[
 \prod_{u=1}^{(q-1)/2}\left(\frac{(um)!}{p}\right)=(-1)^{h(-qp)/4}.
 \tag{4}
\]
Indeed each \(\left(\frac{(um)!}{p}\right)=(-1)^{S_{um}/2}\), and each coefficient \((\frac uq)\) in (3) is odd.

### The class-number sign for general prime \(q\)

Here one can remove the class-number-one restriction in the quoted Piccolo family. Put \(F_q=\mathbb Q(\sqrt{-q})\), \(J=\mathbb Q(\sqrt{-qp})\), and let \(J_4\) be the degree-four unramified cyclic extension inside the Hilbert class field of \(J\). It exists: the 2-part of \(\mathrm{Cl}(J)\) is cyclic by genus theory, and (3) gives \(4\mid h(-qp)\). Its quadratic subextension over \(J\) is the genus field \(J_2=\mathbb Q(\sqrt{-q},\sqrt p)\). The Galois group of \(J_4/\mathbb Q\) is dihedral (complex conjugation inverts the class group). Thus \(J_4/F_q\) is a Klein-four extension. It is unramified outside the two primes over \(p\): at \(q\) the ramification index in \(J_4/\mathbb Q\) is two, already accounted for by \(F_q/\mathbb Q\). At the primes over the odd prime \(p\) it is tame, hence its conductor divides \(p\mathcal O_{F_q}\).

Genus theory also gives odd class number for \(F_q\), whose fundamental discriminant has only one prime factor. The ray exact sequence modulo \(p\mathcal O_{F_q}\) now shows that the ray class group modulo squares is the residue unit group modulo squares, of order four since \(p\) splits. The global units are squares in both residue components: for \(q>3\) use \(p\equiv1\bmod4\), and for \(q=3\) use \(p\equiv1\bmod12\) for the sixth roots of unity. Consequently \(J_4/F_q\) is the maximal exponent-two ray extension for that modulus.

The ideal of \(J\) over the ramified rational prime \(q\) represents the nontrivial class of order two. Its square is principal, and it cannot be principal itself: a generator would have norm \(q\), whereas an element \((a+b\sqrt{-qp})/2\) with \(b\ne0\) has norm at least \(qp/4>q\), and a rational integer has square norm. In the cyclic 2-primary class group its Frobenius in \(J_4/J\) is trivial exactly when \(8\mid h(-qp)\). The prime \(q\) splits relatively in \(J_2/J\) and \(J_2/F_q\), since \(p\equiv1\bmod q\), so its Frobenius agrees with that of the ideal \((\sqrt{-q})\) of \(F_q\) in \(J_4/F_q\). In the ray description this latter Frobenius is trivial exactly when the images of \(\sqrt{-q}\) in both residue fields modulo \(p\) are squares. The images are opposite and \(-1\) is a square, so this is equivalent to \(-q\) being a fourth power modulo \(p\). Thus (4) is the quartic sign of \(-q\) for every prime \(q\equiv3\bmod4\) in the stated progression.

### Simultaneous selection

Over \(K=\mathbb Q(i)\) take the compositum of \(K(\sqrt[4]{-q})\) for \(q\in{\mathcal Q}\), and include \(K(\sqrt[4]{2})\) if the quarter windows are desired. These cyclic degree-four extensions are linearly disjoint: the extension for \(q\) has full inertia at a prime over \(q\) by Eisenstein and every other field in the list is unramified there, which gives disjointness by induction. For the optional \(K(\sqrt[4]2)\), begin the induction with that fixed field. The commutator of the compositum over \(\mathbb Q\) is again the square subgroup over \(K\), since conjugation acts by inversion in each factor.

Adjoin the abelian field
\[
 E'=\mathbb Q\big(i,\ \zeta_q\ (q\in{\mathcal Q}),\
                   \sqrt{\ell}\ (\ell\le Z\text{ prime})\big).
\]
The intersection is the maximal abelian subfield of the compositum of quartic fields: \(E'\) contains all the necessary square roots. Prescribe the nonidentity square in each cyclic quartic factor and trivial action on \(E'\). This is again one central Frobenius element. Every selected prime has all the congruences \(p\equiv1\bmod4q\), all the negative quartic signs, and all primes up to \(Z\) quadratic residues. For each \(q\), (4) guarantees at least one lower nonresidue anchor. Its width-\(H\) neighbors are again nonresidues because their successive factors, multiplied by \(q\), reduce to the signed integers \(qj-u\), of absolute value at most \(Z\). The reflected windows follow as before. For the optional quarter windows assume \(Y\ge4\), so that the same smoothness budget covers their step factors.

For the prime count, \(E'\) lies in the cyclotomic field of modulus \(8\prod_{2<\ell\le Z}\ell\). The cyclic quartic factors contribute only bounded conductor at 2 and exponent at most one at primes over their respective \(q\), by the same local argument used for the midpoint. Thus the largest conductor norm over \(K\) is \(\exp(O(Z))\), while
\[
 \log [L:\mathbb Q]=O\big(Y+Z/\log(2Z)\big)=o(\log X).
\]
The \(Y\) term includes the cyclotomic fields for \({\mathcal Q}\); the other term includes the small-prime quadratic radicals. The same Thorner–Zaman and fixed-field Siegel argument gives the claimed dyadic count, uniformly under \(Z\le\delta\log X\).

The product sign (4) was also checked by direct factorial evaluation for all 1,374 eligible \((q,p)\) with \(q\in\{3,7,11,19,43,67,163\}\) and \(p<30000\). The general-denominator result does not depend on this finite check or on the class-number-one list.

### Joint distribution of denominator signs

The same argument also gives a joint law on the primes that split in \(E'\). For \(q\in\mathcal Q\), assign to \(p\) the sign on the left of (4). If \(Z=o(\log X)\), the resulting vector is asymptotically uniform on \(\{1,-1\}^{|\mathcal Q|}\), in the strong sense that **each vector** has relative frequency \(2^{-|\mathcal Q|}(1+o(1))\) in the dyad, uniformly in the vector. The optional quarter sign can be appended. If instead \(Z\le\delta\log X\), for sufficiently small absolute \(\delta\) each frequency is bounded above and below by absolute positive multiples of its uniform value. Thus, as \(|\mathcal Q|\to\infty\), all but a vanishing proportion of the primes splitting in \(E'\) have \((1/2+o(1))|\mathcal Q|\) negative denominator signs, each giving at least one pair of excluded windows.

To verify the uniformity even in the exceptional-zero case, every sign class is a square in \(\operatorname{Gal}(L/K)\). For an odd \(q\), lift the rotation in \(K(\sqrt[4]{-q})/K\) which multiplies the fourth root by \(i\), acting trivially in the other cyclic factors, by an involution from the cyclotomic group for \(E'\): choose the rational automorphism \(-1\bmod q\) and \(1\) at every other odd prime in the modulus and modulo 8. It fixes \(K\) and flips exactly \(\sqrt{-q}\) in the common abelian subfield, since \(\sqrt{-q}\in\mathbb Q(\zeta_q)\) and is imaginary. The two restrictions are compatible. The square of the lift is the desired central element for the single \(q\). For the quarter factor use \(5\bmod8\) and identity at the odd primes to flip \(\sqrt2\). Products of these squares are squares since \(L/K\) is abelian. In particular, the real exceptional character, if present, takes value \(+1\) on every sign class. All classes therefore have the same main term, including the exceptional correction. Theorem 1.4 gives relative error \(o(1)\) if \(Z=o(\log X)\), or a sufficiently small absolute error under the stated fixed-\(\delta\) bound. The dyadic comparison used above preserves both estimates, and on primes splitting in \(E'\) the sign classes partition the primes. Normalizing yields the frequency statements. Concentration then follows from the elementary binomial law with these uniform relative bounds.

## 4. Prescribed tame signs immediately beyond a logarithmic window

The exclusion at a certified center does not force an adjacent sign profile. Here is an exact example. Fix \(0<\rho<1\), let \(H=\lfloor\delta'\log X\rfloor\) for sufficiently small \(\delta'>0\), \(Z=3H+1\), and list the primes \(\ell_i\equiv2\bmod3\) in \((Z,(1+\rho)Z]\) in order. Put \(h_i=(\ell_i+1)/3\). For **every prescribed sign sequence** at the \(h_i\), there are \(\gg_\varepsilon X^{1-\varepsilon}\) primes \(X<p\le2X\), uniformly over all the sequences, such that \(p\equiv1\bmod12\) and, at \(m=(p-1)/3\),
\[
  \left(\frac{(m+h)!}{p}\right)=-1\quad (|h|\le H),
  \qquad
  \left(\frac{(m+h_i)!}{p}\right)
        =\text{the prescribed sign at }h_i .
\]
In fact the sign is constant between successive \(h_i\). The prime number theorem in the fixed progression \(2\bmod3\) gives \(\asymp H/\log H\) change points and a maximum spacing \(o(H)\) including the ends. Thus one can match the signs of any prescribed finite union of subintervals at the scale \(h/H\), up to \(o(H)\) rows of discrepancy near the boundaries.

Indeed, impose the nontrivial central quartic sign at the third and let every prime up to \((1+\rho)Z\) other than the \(\ell_i\) have quadratic sign \(+1\). For a forward offset \(h\), the factorial sign is the negative of the character of \(\prod_{1\le j\le h}(3j-1)\). Within the specified range each \(\ell_i\) first occurs at \(h_i\) and cannot occur again, since \(2\ell_i>(1+\rho)Z\). Choosing its quadratic sign to be the ratio of the new desired sign to the preceding one realizes the sequence. The choices of signs on the new primes are unconstrained by \(E_3\), whose common abelian subfield with the multiquadratic field is only \(\mathbb Q(i,\sqrt{-3})\). They specify one central Frobenius class. The same fixed-base conductor bound and dyadic Thorner–Zaman argument count primes uniformly, since the logarithmic conductor budget is \(O(Z)\), the group order is \(X^{o(1)}\), and the possible exceptional correction was allowed with either sign. A positive prescribed sign merely permits a residue-compatible contact; it does not assert any divisibility.
