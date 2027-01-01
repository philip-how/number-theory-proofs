# Uniform exclusion of small odd power divisors of general factorial quadratic trace units

1 January 2027. This is an actual factorial trace result for fixed noncritical offsets, not the earlier special traces \(2(n!/c)\pm1\), or a fixed-support smooth exponential sequence. It yields maximal-order unit-index restrictions in a quadratic field at an original exterior owner, but not a generic owner exclusion.

Fix a positive rational multiplier \(\lambda\), an integer \(C\), and \(\delta\in\{1,-1\}\), with \(\Delta=C^2-4\delta>0\) nonsquare. For sufficiently large \(n\) put \(F=\lambda n!\in\mathbb Z\), \(T=F+C\), and
\[
 \eta=(T+\sqrt{T^2-4\delta})/2>1.
\]
It is an algebraic integer unit with trace \(T\), norm \(\delta\), in the real quadratic field \(K_n=\mathbb Q(\sqrt{T^2-4\delta})\). For large \(n\), the displayed discriminant is nonsquare (between consecutive integer squares, using \(T>3\)); let \(\epsilon>1\) be the maximal-order positive fundamental unit, \(\eta=\epsilon^m\).

There is a fixed \(b=b(C,\delta,\lambda)>0\) such that for all sufficiently large \(n\):
1. **No odd prime \(\ell\le b\log n/\log\log n\) divides \(m\).** This is unconditional, via effective Chebotarev for the nonpower seed and elementary factorial prime-progression mass for the finitely many power seeds.
2. If \(\delta=-1\) then \(m\) is odd. If \(\delta=1\) and both \(C-2,C+2\) are nonsquares, then \(m\) is odd for sufficiently large \(n\). Thus subject to either condition, either \(m=1\) or \(m>b\log n/\log\log n\).
3. In these odd-index cases, if the absolute field discriminant \(d_n\) satisfies \(\log d_n\ge Bn\log\log n\) with sufficiently large fixed \(B\), then \(\eta\) is fundamental. In particular this holds whenever \(d_n\ge F^\kappa\) for any fixed \(\kappa>0\).

## 1. A fixed seed and the trace polynomial
Define integer Lucas trace polynomials \(L_0(Y,\delta)=2,\ L_1(Y,\delta)=Y,\ L_j=YL_{j-1}-\delta L_{j-2}\). For an odd prime \(\ell\), if \(\ell\mid m\), the positive unit \(\epsilon^{m/\ell}\) has norm \(\delta\) and integer trace \(y>0\), so \(L_\ell(y,\delta)=F+C\). Write the fixed seed \(\beta=(C+\sqrt\Delta)/2\) or its conjugate, chosen so \(|\beta|>1\); this is an algebraic integer unit of norm \(\delta\) in the fixed real quadratic field \(K=\mathbb Q(\sqrt\Delta)\). The other conjugate is \(\delta/\beta\). Roots of \(P_\ell(Y)=L_\ell(Y,\delta)-C\) are
\[
 y_j=\alpha\zeta_\ell^j+\delta\alpha^{-1}\zeta_\ell^{-j},\quad j\in\mathbb Z/\ell\mathbb Z,\qquad \alpha^\ell=\beta.
\]
They are distinct over characteristic zero: equality of traces of two nonzero quantities with fixed product \(\delta\) forces equality of quantities or that their product is \(\delta\), the latter impossible upon raising to \(\ell\) since \(\beta^2\ne\delta\). Modulo a prime above a rational prime not dividing \(\ell\Delta\), the same proof gives distinct reductions (the norm of \(\beta^2-\delta\) is \(-\delta\Delta\), and primitive \(\ell\)-th roots remain distinct).

## 2. Nonpower seeds: a small prime with no trace root
Suppose \(\beta\notin K^{\times\ell}\). It remains a nonpower in \(K(\zeta_\ell)\), because the degree of this extension of \(K\) divides \(\ell-1\) and a norm plus Bezout would otherwise make \(\beta\) an \(\ell\)-th power in \(K\). Thus \(L=K(\zeta_\ell,\alpha)\) is cyclic of degree \(\ell\) over \(K(\zeta_\ell)\) by Kummer theory. It is normal over \(\mathbb Q\), since conjugation of \(\beta\) sends an \(\ell\)-th root to \(\delta/\alpha\) times a root of unity. The translation automorphism \(\alpha\mapsto\alpha\zeta_\ell\) fixing \(K(\zeta_\ell)\) acts as an \(\ell\)-cycle on the trace roots: it has no fixed root.

To exclude the finite set of bad reduction primes dividing \(2\Delta\), adjoin a fixed cyclotomic field \(E=\mathbb Q(\zeta_M)\), \(M=4\prod_{p\mid\Delta,\ p\text{ odd}}p\); each bad rational prime is ramified in \(E\). The automorphism extends to the Galois compositum \(L'=LE\) by surjectivity of restriction. Every conjugate of this automorphism still acts without a fixed trace root. The least-prime theorem of Lagarias–Montgomery–Odlyzko (also Zaman, *Bounding the least prime ideal in the Chebotarev Density Theorem*, arXiv:1508.00287, Theorem 1.1) gives an unramified rational prime \(q\) with this Frobenius conjugacy class and \(q\le |d_{L'}|^{A}\), where \(A\) is an absolute effective constant. This prime is outside the fixed bad set; it is also not \(\ell\), ramified in the cyclotomic subfield. Since the roots have distinct reductions, the absence of a fixed root means \(P_\ell\) has no root in \(\mathbb F_q\).

For the bound, the base \(K(\zeta_\ell)\) has degree \(O(\ell)\) and log discriminant \(O_{C,\delta}(\ell\log(2\ell))\) by the cyclotomic discriminant formula and the discriminant-of-compositum inequality. The relative discriminant of \(L/K(\zeta_\ell)\) divides the polynomial discriminant ideal of \(Z^\ell-\beta\), namely a unit times \((\ell^\ell)\); its log norm is \(O(\ell^2\log(2\ell))\). The tower discriminant formula and a further compositum with fixed \(E\) give
\[
 \log |d_{L'}|\ll_{C,\delta}\ell^2\log(2\ell).
\]
This yields \(q\le\exp(O_{C,\delta}(\ell^2\log(2\ell)))\) directly, but the stronger abelian-subgroup least-prime theorem improves the exponent. For \(\ell>[E:\mathbb Q]\) outside a fixed finite set, \([K(\zeta_\ell,E):K]\) is coprime to \(\ell\). By the same norm argument \(\beta\) remains a nonpower over \(K_0=K(\zeta_\ell,E)\). Hence \(L'/K_0\) is cyclic of prime degree \(\ell\), with its translation subgroup \(H\) of order \(\ell\) inside \(\operatorname{Gal}(L'/\mathbb Q)\). The conjugacy class of a nonidentity translation meets \(H\), and \(K_0=(L')^H\). Apply Thorner–Zaman, *An explicit bound for the least prime ideal in the Chebotarev density theorem*, arXiv:1604.01750, Theorem 1.1, with this abelian subgroup. Let \(Q\) be the largest norm of a character conductor for \(L'/K_0\). All nontrivial characters of this cyclic prime-order group have the same conductor (their kernels on every ramification group are identical). The conductor-discriminant formula thus gives
\[
 |d_{L'}|=|d_{K_0}|^\ell Q^{\ell-1},
 \qquad |d_{K_0}|Q\le |d_{L'}|^{1/(\ell-1)} .
\]
The theorem bounds the least rational prime of the chosen conjugacy class by
\[
 \ll |d_{K_0}|^{694}Q^{521}
       +|d_{K_0}|^{232}Q^{367}[K_0:\mathbb Q]^{290[K_0:\mathbb Q]} .
\]
Since \(\log|d_{L'}|\ll_{C,\delta}\ell^2\log(2\ell)\) and \([K_0:\mathbb Q]=O_{C,\delta}(\ell)\), it follows that
\[
             q\le\exp(O_{C,\delta}(\ell\log(2\ell))).
\]
The finitely many smaller nonpower \(\ell\) are already handled by the preceding least-prime argument. Uniformly for \(\ell\le b\log n/\log\log n\) with small enough fixed \(b>0\), the above prime is \(\le n\) and hence divides \(F\) for all sufficiently large \(n\) (the fixed rational multiplier is harmless). But \(L_\ell(y,\delta)=F+C\) would give a root of \(P_\ell\) modulo \(q\), impossible.

## 3. Power seeds: a factorial logmass obstruction

There are only finitely many odd primes with \(\beta\in K^{\times\ell}\): an \(\ell\)-th root in \(K\) of this fixed unit would itself be an algebraic integer unit (and so would its inverse), and the real unit group is \(\{\pm1\}\epsilon_K^{\mathbb Z}\); \(\beta\) has a nonzero fixed exponent. For each such fixed \(\ell\), let \(\gamma\in K\) have \(\gamma^\ell=\beta\). It is a unit of norm \(\delta\). Put \(z=\gamma+\delta/\gamma\in\mathbb Z\). Then
\[
 L_\ell(Y,\delta)-C=(Y-z)G(Y),\qquad G\in\mathbb Z[Y]\text{ monic of degree }\ell-1 .
\]
The nontrivial roots of \(G\) are precisely the displayed trace roots with \(j\ne0\) and \(\alpha=\gamma\). At a rational prime \(p\nmid 2\ell\Delta\), Frobenius acts on \(\gamma\) as \(\gamma\) if split in \(K\), or \(\delta/\gamma\) if inert. In the split case it sends index \(j\) to \(pj\); in the inert case it sends index \(j\) to \(-pj\). Distinct reduction of trace roots holds as in Section 1. Thus if \(p\mid G(y)\), then
\[
             p\equiv\chi_K(p)\pmod\ell ,
\]
where \(\chi_K\) is the real quadratic Dirichlet character of \(K\). The good primes satisfying this condition have natural density \(1/(\ell-1)\): if the quadratic field is disjoint from \(\mathbb Q(\zeta_\ell)\), use independence in the compositum; otherwise it is the unique quadratic subfield, necessarily real, hence \(\ell\equiv1\bmod4\), and only \(p\equiv1\bmod\ell\) qualifies (the character at \(-1\) is \(+1\)). Equivalently this is a union of fixed reduced prime progressions of the indicated density.

The factorial logmass of primes in such a fixed union is \((1/(\ell-1)+o(1))\log F\), by PNT in fixed progressions and partial summation: \(v_p(n!)=n/(p-1)+O(\log n/\log p)\), summed error \(O(n)\), and the fixed rational multiplier changes total mass by \(O(1)\). The fixed bad primes also contribute \(O(n)\). Since \(F=(y-z)G(y)\), the entire prime-power logmass of \(G(y)\) is bounded by this allowed factorial mass, whereas monicity of \(L_\ell\) and \(G\) gives
\[
 \log|G(y)|=(\ell-1)\log y+o(1)=((\ell-1)/\ell+o(1))\log F .
\]
As \((\ell-1)/\ell>1/(\ell-1)\) for every odd prime \(\ell\ge3\), this is impossible. There are finitely many such \(\ell\), so all are excluded simultaneously for sufficiently large \(n\). Notice that no equidistribution of factorial valuation residues is required.

## 4. Even indices and discriminant scale

When \(\delta=-1\), \(m\) must be odd because a unit has norm ±1. When \(\delta=1\) and \(m\) is even, write \(\eta=u^2\), \(u\) a unit of norm \(\rho=\pm1\) with integer trace \(y\). Then \(y^2=T+2\rho=F+C+2\rho\). Thus to exclude even indices in the **full** maximal-order unit group, it suffices that both \(C+2\) and \(C-2\) are nonsquares: for either fixed nonsquare there is a fixed prime where it is a quadratic nonresidue (or it is zero only in the excluded critical offset); that prime divides \(F\) for large \(n\). If counting powers only inside the norm-one group, the \(C+2\) condition alone suffices. In all cases unit norm and the full group distinction are explicit; no square/nonresidue claim is made for positive square offsets.

For an algebraic integer fundamental unit \(u>1\) of norm ±1 in a real quadratic field of discriminant \(d_n\), \(u-u'\) is an integer multiple of \(\sqrt{d_n}\), not zero, so \(u+1\ge |u-u'|\ge\sqrt{d_n}\). Hence \(\log u\ge\frac12\log d_n-O(1)\). Our \(\log\eta=\log F+O(1/F)\), so \(m\ll \log F/\log d_n\) when \(d_n\to\infty\). If \(\log d_n\ge Bn\log\log n\), the upper bound on \(m\) is strictly below the odd prime cutoff for a large enough fixed \(B\); in the odd-index cases it must equal 1. In particular a fixed positive power lower bound on \(d_n\) suffices.

## 5. Application to every fixed positive exterior factorial shift

Fix any \(c>0\). Choose a fixed prime \(M\nmid 2c\) such that \(Mc+4\) is nonsquare. Such primes exist: \(Mc\) is automatically nonsquare, and among \(M\le Y\) at most \(O_c(\sqrt Y)\) integers can satisfy \(Mc+4=z^2\), less than the prime count. Set \(F=M n!\), \(C=Mc+2\), \(\delta=1\). Then \(C-2=Mc\) and \(C+2=Mc+4\) are both nonsquare, and \(\Delta=Mc(Mc+4)=(Mc+2)^2-4\) is positive nonsquare. Thus the full maximal-order index is odd, with no small odd prime factor. The actual unit has
\[
 T^2-4=M(n!+c)\big(M(n!+c)+4\big).
\]
An actual exterior owner \(p>n\) in \(n!+c\) has the **exact same** discriminant-product depth, since for sufficiently large \(n\), \(p\nmid 2M\), and the second limb is \(4\bmod p\). For odd primes outside fixed \(M\), the two limb supports are disjoint as \(\gcd(M(n!+c),M(n!+c)+4)\mid4\), so the squarefree kernel of the original limb outside \(2M\) contributes directly to the field discriminant. If the original limb is \(p^h\) times a squarefree cofactor coprime to \(p\), this gives \(d_n\gg_{M,c}(n!+c)/p^h\). On any polynomial-height isolated owner with fixed actual depth, the field discriminant therefore has a positive-power lower bound and its explicit unit is fundamental in the full maximal order. The same conclusion holds whenever the original squarefree kernel is at least \(\exp(Bn\log\log n)\) with a suitably enlarged fixed \(B\). This identifies a canonical actual-owner companion regulator and excludes small unit-power defects without any repeated-part assumption; on the specified cofactor profile it gives exact primitivity. It does not exclude the primitive owner itself or prove fixed-shift squarefree infinitude.
