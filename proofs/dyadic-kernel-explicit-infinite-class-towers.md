# Explicit infinite 2-class towers from the odd-depth kernels of fixed dyadic rows

For a positive integer \(x\), write \(\operatorname{sf}(x)\) for its odd-valuation squarefree kernel, i.e. the unique positive squarefree integer \(d\) for which \(x/d\) is an integer square. This note gives an unconditional class-rank bound for abelian fields obtained from actual terms \(2^n+1\). The dyadic decomposition subfield supplies the key degree reduction, and norming the explicit radicands also produces totally real examples, including infinitely many quadratic twists of a fixed field. The construction does not require a primitive odd-depth prime factor of the dyadic term and is compatible with additional even-depth (including depth-two Wieferich) owners. It is not a solution to the fixed-shift squarefreeness problem.

## Theorem

Let \(n>1\) be odd and suppose \(f=\operatorname{ord}_n(2)\) is odd. Define
\[
 E=\mathbf Q(\zeta_n),\qquad
 E_0=E^{\langle\sigma_2\rangle},\qquad
 D=\operatorname{sf}\left(\frac{2^n+1}{3}\right),\qquad
 g=[E_0:\mathbf Q]=\frac{\varphi(n)}f ,
\]
where \(\sigma_2(\zeta_n)=\zeta_n^2\). For **every subfield** \(H\subseteq E_0\), set \(h=[H:\mathbf Q]\), \(K_H=H(\sqrt D)\). Then \(K_H\) is abelian over \(\mathbf Q\), of degree \(2h\), and
\[
 \boxed{\ \operatorname{2\!-rank}\mathrm{Cl}(K_H)\ge h-1.\ }     \tag{1}
\]
Here \(\mathrm{Cl}\) denotes the ordinary class group, even if \(K_H\) is totally real. In particular:

- If \(H\) is CM and \(h\ge10\), \(K_H\) has an infinite Hilbert 2-class-field tower.
- If \(H\) is totally real and \(h\ge14\), \(K_H\) has an infinite ordinary Hilbert 2-class-field tower.
- For \(n=2^k-1\) with odd \(k\ge7\), the CM choice \(H=E_0\) satisfies the criterion. For every odd \(k\ge9\), the totally real choice \(H=E_0^+\) (of degree \(g/2\)) satisfies it.
- There are infinitely many distinct degree-48 totally real fields with infinite ordinary 2-class-field towers obtained as quadratic twists of one fixed degree-24 field by these actual kernels.

## 1. The actual factorization and all odd places

Because \(2\) has odd order modulo \(n\), it has odd order modulo every prime dividing \(n\). Thus no such prime divides \(2^n+1\). In particular \(3\nmid n\), so \(v_3(2^n+1)=1\) by LTE. We have \(n\ge7\) under the order hypothesis (the smaller odd \(n>1\) have even order), and hence
\[
 (2^n+1)/3\equiv3\bmod8,\qquad D\equiv3\bmod8.
\]
The cyclotomic field \(E\) is unramified at 2, whereas \(\mathbf Q_2(\sqrt D)/\mathbf Q_2\) is ramified quadratic (the local squareclass is 3). Consequently \(\sqrt D\notin E\), and in particular not in \(H\).

The actual row admits the factorization
\[
 \prod_{j=1}^{n-1}\alpha_j=\frac{2^n+1}{3},\qquad
 \alpha_j=2+\zeta_n^j.                                        \tag{2}
\]
For an odd rational prime \(p\) dividing the right side, \(p\nmid n\). Thus \(E/\mathbf Q\) is unramified at \(p\), and the reductions of \(\zeta_n^j\), \(0\le j<n\), are distinct at every prime of \(E\) over \(p\): reduction on roots of unity of order prime to \(p\) is injective. At each such prime at most one of the factors in (2) vanishes, and its valuation is exactly \(v_p((2^n+1)/3)\), because the local ramification index of \(E/\mathbf Q\) is one. If this valuation is odd, \(p\mid D\) and the prime of \(E\) ramifies in \(E(\sqrt D)/E\) with index two. If it is even the valuation is already even. It follows that for every individual \(\alpha_j\), its valuation at every odd prime of \(E(\sqrt D)\) is even.

Each \(\zeta_n^j\) is a square already in \(E\), since \(n\) is odd. We may remove it and use the radicand
\[
 \beta_j=1+2\zeta_n^{-j}=\alpha_j/\zeta_n^j .
\]
It has the same valuations as \(\alpha_j\). Every product of these radicands therefore has even valuations at all odd primes of \(E(\sqrt D)\).

## 2. The decomposition subfield and the independent dyadic digits

Put \(d=\varphi(n)\) and \(R=\mathcal O_E/2\mathcal O_E\). Since \(n\) is odd, 2 is unramified in \(E\), with residue degree \(f=\operatorname{ord}_n(2)\) and \(g=d/f\) distinct prime factors. The group \(\langle\sigma_2\rangle\) is its decomposition group at each dyadic place, since \(E/\mathbf Q\) is abelian. Thus 2 splits completely in \(E_0\), and also in every subfield \(H\subseteq E_0\). Moreover
\[
 R\cong\prod_{\nu=1}^g\mathbf F_{2^f},\qquad
 R^{\sigma_2}\cong(\mathbf F_2)^g.
\]
The inclusion \(\mathcal O_{E_0}/2\hookrightarrow R\) has image \(R^{\sigma_2}\): it is the componentwise inclusion of the base residue fields \(\mathbf F_2\), as the completions of \(E_0\) at 2 are all \(\mathbf Q_2\). The field \(E_0\) is CM since the complex conjugation of order two does not lie in the odd-order subgroup \(\langle\sigma_2\rangle\). Each subfield \(H\) of this abelian extension is either totally real or CM.

For a product of the radicands \(\beta_j\), the first principal dyadic digit, after removing 1 and dividing by 2 modulo 2, is additive:
\[
 \frac{\prod_j\beta_j^{x_j}-1}{2}\bmod2
       =\sum_j x_j\zeta_n^{-j}\bmod2\quad(x_j\in\mathbf F_2).  \tag{3}
\]
The digit is zero whenever such an element is square in a number field unramified at 2: at each local completion, a square root of a unit with residue 1 itself has residue 1 (the residue field has characteristic two). It is of the form \(1+2y\), whose square is 1 modulo 4. This proves the assertion at all the dyadic coordinates.

The elements \(\zeta_n^{-j}\bmod2\), \(1\le j<n\), span \(R\) as a binary vector space. All powers \(0\le j<n\) span because \(\mathcal O_E=\mathbf Z[\zeta_n]\); the omitted power 1 is the negative sum of all the others. Let \(\mathcal O\) run over the doubling orbits of nonzero residue indices modulo \(n\), and set
\[
 b_{\mathcal O}=\prod_{j\in\mathcal O}\beta_j\in E_0.
\]
Their digits are the corresponding orbit sums \(\sum_{j\in\mathcal O}\zeta_n^{-j}\). These span \(R^{\sigma_2}\): the averaging operator \(\sum_{i=0}^{f-1}\sigma_2^i\) on \(R\) is a projection onto the invariant subspace, since \(f\) is odd; applied to any \(\zeta_n^{-j}\) it gives its orbit sum, because each member of the orbit occurs the odd number \(f/|\mathcal O|\) of times. The digits of these orbit products therefore span the whole \((\mathbf F_2)^g\) of the split dyadic places of \(E_0\).

## 3. Norming to any subfield and the everywhere-unramified extensions

Given \(H\subseteq E_0\), define
\[
 b_{\mathcal O,H}=N_{E_0/H}b_{\mathcal O}.
\]
Their digits span \(\mathcal O_H/2\mathcal O_H\cong(\mathbf F_2)^h\). Indeed because 2 splits completely in both fields, the norm on principal units modulo 4 adds their digits over each fiber of split dyadic primes from \(E_0\) to \(H\). This addition map \((\mathbf F_2)^g\to(\mathbf F_2)^h\) is surjective, regardless of the parity of \([E_0:H]\). The preceding orbit sums span its entire source. Consequently we may choose \(h\) normed radicands giving independent digits. Their squareclasses are linearly independent already in \(H^\times/H^{\times2}\) by the zero-digit condition proved above.

Each \(b_{\mathcal O,H}\), viewed in \(E\), is a product of the \(\beta_j\), because all the relative automorphisms act by permuting their indices. Therefore its valuation at every odd prime of \(E(\sqrt D)\) is even by Section 1. This descends to \(K_H=H(\sqrt D)\): at any odd rational prime \(p\nmid n\), the extension \(E/H\) is unramified and stays unramified after local base change to \(K_H\), so the valuation is unchanged. At \(p\mid n\) the radicands are units as no such prime divides the product in (2). Thus every product of the normed radicands has even valuation at all odd primes of \(K_H\).

A square root of an element of even valuation at an odd local prime generates an unramified extension, possibly trivial: remove a square of a uniformizer, then use that a nonsquare residue unit gives the unramified quadratic extension. At each dyadic completion of \(H\), the residue field is \(\mathbf F_2\) and the first digit of any product of the normed radicands is either 0 or 1. If it is 1 divide the representative locally by \(D\); if 0, leave it alone. Since \(D\equiv3\bmod4\), the resulting radicand is \(1+4u\) for integral local \(u\). This operation does not change its squareclass over \(K_H\), which contains \(\sqrt D\).

The extension of the completion of \(H\) obtained by adjoining \(\sqrt{1+4u}\) is unramified or trivial: writing the square root as \(1+2y\) reduces the equation to \(y^2+y=u\), a monic quadratic with separable reduction. Its base change to a completion of \(K_H\) is still unramified. Finally if \(H\) is real, each \(b_{\mathcal O,H}\) is totally positive, because complex conjugation belongs to \(\mathrm{Gal}(E_0/H)\) and the norm factors at every real embedding occur in complex-conjugate pairs. The field \(K_H\) is then totally real, since \(D>0\), and the square-root extensions are unramified at all real places. In the CM case there are no real places.

The kernel of \(H^\times/H^{\times2}\to K_H^\times/K_H^{\times2}\) is the one-dimensional squareclass of \(D\), since \(K_H/H\) is quadratic. Thus the image of the chosen \(h\)-dimensional span has dimension at least \(h-1\). Kummer theory now gives a multiquadratic extension of \(K_H\) of degree at least \(2^{h-1}\) unramified at every place, including real places. It belongs to the ordinary Hilbert class field, proving (1).

## 4. Explicit infinite towers and the fixed-field family

For a number field with signature \((r_1,r_2)\), the Golod–Shafarevich inequality and the standard class-tower relation-rank bound imply an infinite Hilbert 2-class-field tower if its 2-class rank exceeds \(2+2\sqrt{r_1+r_2+1}\); see Hajir–Maire, *Tamely Ramified Towers and Discriminant Bounds for Number Fields*, Compositio Math. 128 (2001), 35–53, Theorem 3, with the ramification set empty, doi:10.1023/A:1017537415688. For \(K_H\), the signature is \((0,h)\) if \(H\) is CM and \((2h,0)\) if \(H\) is real. Thus (1) suffices as soon as
\[
 h-1>2+2\sqrt{h+1}\quad\text{(CM)},\qquad
 h-1>2+2\sqrt{2h+1}\quad\text{(real)}.
\]
These hold respectively for integers \(h\ge10\) and \(h\ge14\), by direct verification at the endpoints and monotonicity of the difference thereafter.

If \(n=2^k-1\), then \(\operatorname{ord}_n(2)=k\) by the elementary inequality \(2^j-1<n\) for \(0<j<k\). For odd \(k\), every prime divisor of \(n\) is at least 7 since 3 and 5 have even base-two orders. For \(p\ge7\) one has \(p-1>p^{9/10}\): it holds at 7 by \(6^{10}>7^9\) and the ratio is increasing. Thus \(g=\varphi(n)/k\ge n^{9/10}/k\). For \(k\ge9\) this is greater than 28 (it holds at 9 and is increasing, since increasing \(k\) by one multiplies the numerator by more than \(2^{9/10}\) and the denominator by at most \(10/9\)). For \(k=7\), \(n=127,\ g=18\). We obtain the stated CM towers for all odd \(k\ge7\) using \(h=g\), and totally real towers for all odd \(k\ge9\) using \(h=g/2\).

We also obtain infinitely many towers of one bounded field degree. Let \(m=511=7\cdot73\), and let \(H_*\) be the maximal real subfield of the fixed field \(\mathbf Q(\zeta_m)^{\langle\sigma_2\rangle}\). Since \(\operatorname{ord}_m(2)=9\) and \(\varphi(m)=432\), this is a totally real field of degree 24. Take \(n=2^k-1\) for all positive odd multiples \(k\) of 9. The divisor \(m\mid n\) makes \(\mathbf Q(\zeta_m)\) a subfield of \(\mathbf Q(\zeta_n)\), and its \(\sigma_2\)-fixed field belongs to the \(\sigma_2\)-fixed field \(E_0\) of the latter. Hence \(H=H_*\) fits the theorem for every such \(n\). The resulting degree-48 totally real \(K_{H_*}\) have 2-class rank at least 23 and infinite ordinary Hilbert 2-class-field towers.

These give infinitely many distinct twists: the full odd-depth kernel \(\operatorname{sf}(2^n+1)=3D\) tends to infinity along these \(n\), for example by the unconditional bound \(\operatorname{sf}(2^n+1)\gg n^2/\log^2n\) already proved for odd \(n\) in [the uncentered Pell kernel theorem](dyadic-uncentered-Pell-kernel-split-two-class.md). The map from rational squareclasses to \(H_*^\times/H_*^{\times2}\) has finite kernel (it corresponds to the finitely many quadratic subfields of the fixed finite field \(H_*\)). Thus infinitely many distinct rational squarefree kernels \(D\) give infinitely many distinct quadratic extensions of \(H_*\), and hence distinct abelian degree-48 fields over \(\mathbf Q\).

There are classical and extensive results about infinite class-field towers in cyclotomic fields (for example I. E. Shparlinski, *Infinite Hilbert class field towers over cyclotomic fields*, Glasgow Math. J. 50 (2008), 27–32, doi:10.1017/S0017089507003977). No priority claim is made here. The particular elementary feature is that the actual fixed dyadic row supplies all the radicands (2), its odd-depth kernel makes their odd valuations even, and the odd-order dyadic decomposition subgroup permits invariant first-digit orbit sums of full dimension. Norming through split dyadic places then preserves the entire dimension of the chosen subfield, while the complex-conjugate factors ensure total positivity for real subfields.

The even-depth owners are compatible with this entire construction. In particular the resulting infinite class-field towers must not be interpreted as an exclusion of such owners or as a solution of Erdős #1102.

## 5. Additive rank and smaller fixed-degree examples

The rank estimate (1) in fact improves to
\[
 \operatorname{2\!-rank}\mathrm{Cl}(K_H)\ge h-1+\operatorname{2\!-rank}\mathrm{Cl}(H).
\]
The \(h\) chosen independent digit-radicands over \(H\) span a subspace disjoint from the unramified quadratic squareclasses over \(H\). Any nonzero vector in that span has a dyadic coordinate 1, so at that split dyadic place \(H_v=\mathbf Q_2\) its unit is \(3\bmod4\): this defines a ramified extension since the only unramified squareclasses of \(\mathbf Q_2\) are 1 and 5. All everywhere-unramified extensions of \(H\) remain unramified over \(K_H\), including at real places. Combine both squareclass banks and lose at most one dimension upon adjoining \(\sqrt D\). This proves the improvement.

Even the \(h-1\) bound gives two smaller fixed-degree examples achieving the two sufficient integer cutoffs of Section 4.

**Degree-20 CM.** The prime 151 has base-two order 15: \(2^{15},2^5,2^3\bmod151\) are respectively \(1,32,8\). Hence its decomposition fixed field \(H\subset\mathbf Q(\zeta_{151})\) has degree \(150/15=10\) and is CM. For every positive odd multiple \(k\) of 15, \(151\mid n=2^k-1\); this fixed \(H\) lies in the dyadic decomposition field \(E_0\) of the theorem. The resulting degree-20 \(K_H\) have 2-class rank at least 9 and infinite Hilbert 2-class-field towers.

**Degree-28 totally real.** The prime 6553 has base-two order \(117=3^2\cdot13\): the remainders of \(2^{117},2^{39},2^9\) are \(1,4608,512\). The cyclic decomposition fixed field in \(\mathbf Q(\zeta_{6553})\) has degree \(6552/117=56\). Its unique degree-14 subfield \(H\) is totally real since the corresponding subgroup of order four contains complex conjugation. For every positive odd multiple \(k\) of 117 we have \(6553\mid n=2^k-1\); this fixed \(H\) lies in \(E_0\). The degree-28 real twists have ordinary 2-class rank at least 13, enough for infinite ordinary Hilbert 2-class-field towers since \(13>2+2\sqrt{29}\).

For a finite primality check, the remainders of 6553 at the primes \(2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79\) (all primes up to its square root) are respectively \(1,1,3,1,8,1,8,17,21,28,12,4,34,17,20,34,4,26,54,21,56,75\). For 151 the remainders at \(2,3,5,7,11\) are \(1,1,1,4,8\). The order checks above exclude every proper maximal divisor of the asserted orders.

Both sequences give infinitely many distinct fields by the same growing-kernel and finite rational-squareclass-kernel argument as Section 4. The degrees attain the stated sufficient cutoffs using \(h-1\) alone, not an absolute minimum among fields with infinite towers.

## 6. Splitting of actual even-depth inert owners throughout a class tower

There is a depth-sensitive splitting consequence. In the setting of the theorem, let \(p\) be a native prime with \(\operatorname{ord}_p(2)=2n\) and even \(d_p=v_p(2^n+1)>0\). Thus \(p\ne3\), \(p\nmid D\), and \(p\equiv1\bmod n\), so \(p\) splits completely in every \(H\subseteq E_0\). Suppose \((D/p)=-1\). The local extension \(K_H/H\) is unramified inert quadratic at each of these primes, with local residue extension \(\mathbf F_p\subset\mathbf F_{p^2}\).

In (2), every individual radicand has valuation at any prime over this \(p\) equal to 0 or the even integer \(d_p\), already in \(E\), not just after the twist. Orbit products and all normed radicands therefore have even valuations already over \(H\), because \(E/H\) is unramified there. After removing a square power of \(p\), each local radicand comes from a unit of \(\mathbf Q_p\). Every nonzero element of \(\mathbf F_p\) becomes square in \(\mathbf F_{p^2}\). Thus all the unramified quadratic extensions constructed above **split at every prime over \(p\) in \(K_H\)**. The unramified quadratic characters from \(H\) added in Section 5 also split there, since an unramified local quadratic extension becomes trivial over the unramified degree-two base extension.

The inert criterion can be tested directly on the actual leading Fermat digit. Set \(w=(2^{p-1}-1)/p^{d_p}\), which is a \(p\)-unit by the native order and LTE. The binomial expansion of \(2^{p-1}=\bigl(-1+(2^n+1)\bigr)^{(p-1)/n}\) gives
\[
 (2^n+1)/p^{d_p}\equiv n w\bmod p ,
 \qquad (D/p)=\operatorname{Legendre}_p(n w/3).
\]
The second expression denotes the Legendre symbol of the displayed residue \(nw/3\); the other removed even-depth factors contribute only a square. This applies in particular to exact depth two.

If there are \(t\) distinct actual even-depth native owners satisfying this inert sign, let \(S\) consist of all the primes over them in \(K_H\), so \(|S|=ht\). The \(S\)-split class quotient has 2-rank at least \(h-1+\operatorname{2\!-rank}\mathrm{Cl}(H)\), because our entire unramified quadratic bank already splits at \(S\). Requiring the primes of \(S\) to split completely in the maximal unramified pro-2 tower adds at most \(|S|\) Frobenius relations to a pro-2 presentation; after eliminating redundant generators the relation-rank-minus-generator-rank bound increases by at most \(|S|\). The same Golod–Shafarevich criterion therefore gives an infinite everywhere-unramified 2-tower in which **every prime over the \(t\) owners splits completely**, whenever
\[
 h-1+\operatorname{2\!-rank}\mathrm{Cl}(H)
 >2+2\sqrt{r_1(K_H)+r_2(K_H)+1+ht}.
\]
This statement is specifically conditional on the presence of the indicated even-depth native primes; it does not assert that any exist, nor exclude them. It describes a distinction their even valuation gives in the constructed unramified bank.
