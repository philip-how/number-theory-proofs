# Exact all-depth rational Kummer genus sectors of factorial radical towers

AI-assisted partial result, 27 December 2026. Internally checked by a separate proof pass. This extends the degree-\(p\) rational-genus result to every prime-power radical level, detecting the exact depth relative to the least small-prime Fermat depth. It is a structural result at actual owners, not an exclusion of singleton owners.

Fix an integer \(c>0\), let \(n\) be sufficiently large in terms of \(c\), and put \(F=n!/c\). Let \(p>n\) be an odd prime, \(t=\pi(n)\), and \(m=p^k\) for any integer \(k\ge1\). Thus \(1\le v_\ell(F)<p\) for each prime \(\ell\le n\). Put
\[
 K=\mathbb Q(\zeta_m),\qquad L=K(F^{1/m}),\qquad
 M=K(\ell^{1/m}:\ell\le n\text{ prime}).
\]
For a unit \(u\in\mathbb Q_p^\times\) write
\[
 \eta(u) = \frac{\log_p(u^{p-1})}{p(p-1)}\in\mathbb Z_p.
\]
Here the logarithm on \(1+p\mathbb Z_p\) is the usual convergent series. This is the unit coordinate for rational local \(m\)-power classes, with kernel modulo \(m\) exactly the \(m\)-th powers among rational \(p\)-adic units. Let
\[
 a=\min\bigl(k,\min_{\ell\le n\ {\rm prime}}v_p(\eta(\ell))\bigr),\qquad d=\min(k,v_p(\eta(F))).
\]
As usual the valuation of zero is infinite. In particular \(0\le a\le d\le k\). At an actual contact \(p\mid F+s\), \(s\in\{1,-1\}\), \(h=v_p(F+s)\), one has \(d=\min(k,h-1)\) by lifting the simple root \(F\equiv -s\bmod p\).

**Theorem.** Among all composita obtained by adjoining \(m\)-th roots of rational numbers to \(L\), the maximal everywhere-unramified such extension \(E/L\) lies in \(M\) and is Galois over \(\mathbb Q\). Its Galois group as a finite abelian group is
\[
 \operatorname{Gal}(E/L)\simeq
 (\mathbb Z/p^k\mathbb Z)^{t-2}\oplus
 \mathbb Z/p^{\,k-(d-a)}\mathbb Z.
\]
A zero exponent means the trivial group. If \(d=a\) this is simply \((\mathbb Z/p^k\mathbb Z)^{t-1}\). Every prime of \(L\) over \(p\) or a rational prime \(\ell\le n\) splits completely in \(E/L\). The exact \(\mathbb Z/p^k\)-module occurs as a quotient of the ordinary class group (and of its quotient imposing these splitting conditions), with conjugation by \(\operatorname{Gal}(L/\mathbb Q)\) induced by the cyclotomic scalar character.

For the unconditional height range \(p\le\exp((2e-\epsilon)\sqrt n)\), with \(\epsilon>0\) fixed and \(n\) sufficiently large, the rational unit rank theorem in [the degree-\(p\) note](factorial-rational-kummer-genus-and-split-towers.md) gives \(a=0\). Thus at an actual contact of depth \(h\) the distinguished cyclic factor is \(p^{\max(0,k-h+1)}\); all \(t-2\) other factors have order \(p^k\). The rational-genus order loses exactly \(p^{\min(k,h-1)}\) relative to an ordinary contact. Varying \(k\ge h-1\) gives the exact actual depth, not just its parity or the distinction between \(h=1\) and \(h\ge2\).

## Proof

**Rational power classes remain injective.** Both over the global extension \(\mathbb Q(\zeta_m)/\mathbb Q\) and the local extension \(\mathbb Q_p(\zeta_m)/\mathbb Q_p\), restriction on \(m\)-power multiplicative classes is injective. Indeed if \(x^m=u\) and \(x\) lies in the cyclotomic field, for every cyclotomic automorphism \(\sigma\) write \(\sigma(x)/x=\zeta_m^{b_\sigma}\), with \(b_\sigma\in\mathbb Z/m\). The group is abelian, and the cocycle equations for \(\sigma,\tau\) imply
\[
 (\chi(\tau)-1)b_\sigma=(\chi(\sigma)-1)b_\tau .
\]
Choose \(\tau\) with \(\chi(\tau)\not\equiv1\bmod p\), possible since \(p>2\). The coefficient \(\chi(\tau)-1\) is a unit modulo \(m\). Hence \(b_\sigma=(\chi(\sigma)-1)b\) for a common \(b\). The element \(x/\zeta_m^b\) is invariant and is an \(m\)-th root of \(u\) in the ground field. This proves the injection, with no coprime-degree assumption on the cyclotomic extension.

Consequently the rational prime labels \(\ell\le n\) span \(B=(\mathbb Z/m)^t\) in \(K^\times/(K^\times)^m\), by their independent rational valuations. The vector \([F]\) in \(B\) is primitive (indeed every coordinate is a unit modulo \(p\)), of order \(m\), so \(L/K\) has degree \(m\) and is contained in \(M/K\). All these Kummer extensions are Galois over \(\mathbb Q\); the cyclotomic automorphism acts on each radical Galois group by the scalar \(\chi\) because rational radicands are fixed.

**Local degrees.** At a prime of \(K\) over \(\ell\le n\), \(K/\mathbb Q\) is unramified locally, and every rational \(\ell\)-adic unit is an \(m\)-th power in \(\mathbb Q_\ell\): \(p\nmid\ell-1\), and the principal unit group is uniquely \(m\)-divisible. The only nontrivial radical direction in \(M\) is therefore that of \(\ell\), with degree \(m\), already realized by \(F\) since \(v_\ell(F)\) is prime to \(p\). Thus \(M/L\) is locally split at every such prime. At any other rational prime \(q\ne p\) all the radicands are local units, so \(M/K\) is unramified there.

At \(p\) the injection proved above identifies the rational-unit subgroup with \(\mathbb Z/m\) via \(\eta\bmod m\). More explicitly, \(\mathbb Z_p^\times\simeq\mu_{p-1}\times(1+p\mathbb Z_p)\); raising to \(p-1\), dividing the logarithm by \(p(p-1)\), and reducing modulo \(m\) induces the quotient onto \(\mathbb Z/m\). The map \(\lambda:B\to\mathbb Z/m\) sending \([\ell]\) to \(\eta(\ell)\bmod m\) has image \(p^a\mathbb Z/m\), while \(\lambda([F])\) generates \(p^d\mathbb Z/m\).

Every local extension obtained over \(K_p=\mathbb Q_p(\zeta_m)\) by adjoining \(m\)-th roots of rational \(p\)-adic numbers is totally ramified over \(K_p\). It is Galois over \(\mathbb Q_p\), and its abelian \(p\)-group over \(K_p\) is acted on by the tame cyclotomic automorphism by the scalar \(\chi(\tau)\). Its quotient by inertia is contained in the cyclic residue Galois group over \(\mathbb Q_p\) (the base \(K_p\) is totally ramified), where conjugation is trivial. The scalar \(\chi(\tau)-1\) is invertible on the \(p\)-group, so this quotient is zero. Accordingly the local degrees in \(M/K\) and \(L/K\) are \(p^{k-a}\) and \(p^{k-d}\) respectively, and their relative degree is purely ramified.

**Maximal split submodule.** Define
\[
 B'=\lambda^{-1}(p^d\mathbb Z/m).
\]
It contains \([F]\). Exactly the radicals corresponding to \(B'\) are already in the local \(p\)-adic field of \(L\), by the local rational-class injection and Kummer correspondence. Therefore the field \(E=K(\sqrt[m]{b}: [b]\in B')\) is everywhere unramified over \(L\) and split at \(p\) and all \(\ell\le n\).

It is maximal even among rational numbers not originally in \(B\). If a rational \(u\) has valuation not divisible by \(m\) at some \(q>n,\ q\ne p\), then \(L/\mathbb Q\) is unramified at \(q\), and adjoining an \(m\)-th root of \(u\) adds ramification there. If \(v_p(u)\) is nonzero modulo \(m\), this independent rational valuation coordinate cannot be generated by the unit class of \(F\) in \(\mathbb Q_p^\times/(\mathbb Q_p^\times)^m\); the local injection and total-ramification result then imply a nontrivial ramified extension of \(L\) at \(p\). Thus every rational radicand admissible for an unramified extension has class in \(B\), and among \(B\) exactly \(B'\) is admissible. All infinite primes of \(L\) are complex, so there is no infinite ramification condition to add.

It remains to calculate \(B'/\langle[F]\rangle\). If \(d=a\), then \(B'=B\) and the primitive \([F]\) is a free basis member, giving \(t-1\) cyclic factors of order \(m\). If \(d>a\), divide the homomorphism \(\lambda\) by \(p^a\) and regard it as a surjection \(\bar\lambda:B\to\mathbb Z/p^{k-a}\). Modulo \(p\), \(\bar\lambda([F])=0\), while \([F]\ne0\). Choose a basis of \(B\) beginning with \([F]\) and a second vector having unit \(\bar\lambda\) value. Scale the second vector to make that value 1 and subtract its multiples from the remaining basis vectors to give them value 0. The coefficient of the second vector must be divisible by \(p^{d-a}\) in \(B'\); the coefficient of \([F]\) is unrestricted since its image is already divisible by \(p^{d-a}\). Modding out \([F]\) leaves the claimed cyclic factors. Kummer duality identifies \(\operatorname{Gal}(E/L)\) with the character dual of this quotient, hence with exactly the same finite abelian type. Global reciprocity gives the corresponding quotient of the ordinary class group splitting the specified primes. The conjugation action is scalar because this group is a subgroup of \(\operatorname{Gal}(M/K)\), with the normal radical part acting trivially. This concludes the proof.

The distinction is exact at every actual depth and radical level, but only for the sector generated by rational radicals. We do not infer the exact full class group, an infinite tower at these higher levels, or the impossibility of the actual square contact.

## Exact wild filtration and root discriminant

Write \(r=k-d\), \(s=k-a\) and \(\phi=\varphi(p^k)\). At the selected place over \(p\), the extensions of \(K_p\) induced by \(L\) and \(M\) are cyclic of orders \(p^r\) and \(p^s\). All generating classes are rational units. Every character of exact order \(p^j\) (\(1\le j\le s\)) in either tower has conductor exponent \(2p^{j-1}\), by the rational-unit case of [the own-prime radical conductor calculation](fermat-actual-owner-p-primary-kummer-conductors.md), equation (5). In particular all upper ramification breaks are \(2p^{j-1}-1\), for precisely the indicated range of \(j\).

For completeness the unit-case conductor follows directly from the nonnormal radical fields: after removal of prime-to-\(p\) torsion and \(p\)-powers, write the primitive rational unit as \(v\in1+p\mathbb Z_p\) with \(v_p(v-1)=1\). The polynomial \((1+X)^{p^i}-v\) is Eisenstein, with different degree \(i p^i\), since its derivative is \(p^i\) times a unit. Over \(\mathbb Q_p\), the permutation representation of the degree-\(p^i\) radical field splits successively into the blocks induced from primitive characters of orders \(p^j\), \(j\le i\), over \(\mathbb Q_p(\zeta_{p^j})\). Subtracting successive permutation conductors gives \(j p^j-(j-1)p^{j-1}\). Subtract the cyclotomic discriminant exponent \(p^{j-1}(jp-j-1)\) via conductor induction (residue degree one). The result is \(2p^{j-1}\). For \(k>j\), base change through the higher cyclotomic tower preserves this break because the first upper break of each successive cyclotomic step is \(p^i-1\), \(i\ge j\), strictly larger than \(2p^{j-1}-1\). More explicitly, in the compositum, immediately above the smaller break the radical character is trivial while the cyclotomic quotient is still full, which permits canceling its projection without changing the radical character at the smaller break; the inverse Herbrand function is the identity below the cyclotomic break. Thus no conductor loss occurs under these base changes.

Conductor-discriminant gives the relative discriminant exponent in \(K_p\):
\[
 D(u)=\sum_{j=1}^u(p^j-p^{j-1})2p^{j-1}
     =\frac{2(p^{2u}-1)}{p+1}, \qquad D(0)=0.
\]
The exponents for \(L/K\) and \(M/K\) at \(p\) are exactly \(D(r)\) and \(D(s)\). In the relative local extension \(M/L\), the discriminant exponent, measured in the local ring of \(L\), is \(D(s)-p^{s-r}D(r)\), by the discriminant tower formula and residue degree one. Its inertia group is cyclic of order \(p^{s-r}=p^{d-a}\); the field \(E\) above is precisely the fixed field of this inertia group in \(M/L\) (all other ramified primes are already split).

These calculations give exact absolute root discriminants:
\[
 \operatorname{rd}(L)=
 p^{\,k-1/(p-1)+D(r)/(\phi p^r)}
       \prod_{\ell\le n,\ \ell\ {\rm prime}}\ell^{1-p^{-k}},
 \qquad
 \operatorname{rd}(M)=
 p^{\,k-1/(p-1)+D(s)/(\phi p^s)}
       \prod_{\ell\le n,\ \ell\ {\rm prime}}\ell^{1-p^{-k}}.
\]
Indeed the base cyclotomic field has root-discriminant exponent \(k-1/(p-1)\) at \(p\); the relative local exponent per degree is respectively \(D(r)/p^r\) and \(D(s)/p^s\), weighted by the base degree \(\phi\). Each prime \(\ell\le n\) is tamely ramified to degree \(p^k\) in both fields, and there is no other ramification. Finally \(\operatorname{rd}(E)=\operatorname{rd}(L)\) because the extension is unramified.

For the rank-one height corridor \(a=0\), the normalized \(p\)-contribution beyond the base cyclotomic field is \(2(p^{k-d}-p^{-(k-d)})/((p+1)\phi)\), strictly decreasing with the actual depth \(d\) up to the level cutoff \(k\). This is another exact depth invariant at actual factorial contacts; it is not an exclusion.
