# Recovering a parent's \(p\)-adic depth from mixed cyclotomic layers

An unconditional local result. It describes a normalized product of primitive factors, not the valuation of each factor. In particular it does not prove squarefree infinitude for \(2^n+1\).

## 1. Any parent order

Let \(p\ge5\) be prime, \(a\) an integer with \(|a|>1\) and \(p\nmid a\), \(m=\operatorname{ord}_p(a)\), and \(h=v_p(a^m-1)\). Write \(\omega\in\mathbf Z_p\) for the unique \(m\)-th root of unity congruent to \(a\) modulo \(p\). Set
\[
G_m(X)=(X^m-1)/\Phi_m(X),\quad
\gamma=\frac m2-\frac{\omega G_m'(\omega)}{G_m(\omega)},\quad
\delta=v_p(\gamma).
\]
The denominator is a unit because \(X^m-1\) is separable modulo \(p\). Also \(\gamma\ne0\): under any complex embedding, for each root \(\xi\) of \(G_m\) one has \(\operatorname{Re}(\omega/(\omega-\xi))=1/2\); therefore \(\operatorname{Re}\gamma=\varphi(m)/2>0\).

For \(j\ge1\), let \(Z=a^{p^{j-1}}\), \(t=h+j-1\), and \(C_j=\Phi_{mp^j}(a)/p\). Then \(C_j\) is an integer prime to \(p\), and
\[
v_p(C_j-1)=t+\delta\qquad(t>\delta).
\]
In fact the local normalized cofactor map on the Teichmüller branch, defined by
\[
S(u)=\frac{\Phi_m((\omega(1+u))^p)}{p\,\Phi_m(\omega(1+u))},
\]
extends at \(u=0\), and for every integer \(R>\delta\) with \(R\ge1\), maps \(p^R\mathbf Z_p\) bijectively onto \(1+p^{R+\delta}\mathbf Z_p\). On this disk
\[
v_p(S(u)-S(v))=v_p(u-v)+\delta \qquad(u\ne v).
\]

**Proof.** The classical cyclotomic product identity gives \(\Phi_{mp^j}(a)=\Phi_m(Z^p)/\Phi_m(Z)\). Write \(\Phi_m(\omega(1+u))=u A(u)\) with \(A(0)\) a unit; its logarithmic linear coefficient is \(A'(0)/A(0)=(m-1)/2-\omega G_m'(\omega)/G_m(\omega)\). With \(f(u)=(1+u)^p-1\),
\[
S(u)=\frac{f(u)}{pu}\frac{A(f(u))}{A(u)}
=1+(p-1)\gamma u+\mathcal R(u).
\]
The coefficients of \(\mathcal R\) at degrees \(2,\ldots,p-2\) are integral; all later coefficients belong to \(p^{-1}\mathbf Z_p\). Thus \(v_p(\mathcal R(u)-\mathcal R(v))\ge v_p(u-v)+R\) on \(p^R\mathbf Z_p\). This follows termwise by factoring \(u^k-v^k\), even for the higher terms, since \((k-1)R-1\ge R\) for \(k\ge p-1\). After scaling the domain and image, \(S\) is a unit linear map plus a map contracting by at least \(p^{-1}\); solving by successive approximation proves surjectivity. The integer value uses \(u=Z/\omega-1\), which has valuation \(t\) by lifting the exponent. On the full disk \(R=1\), \(S\equiv1\bmod p\) and \(v_p(S(u)-1)\ge v_p(u)\), even if the linear coefficient is nonunit. This proves integrality and the exact single factor \(p\) removed. The usual order criterion then makes every prime factor of \(C_j\) primitive at index \(mp^j\): a nonprimitive prime divisor of this layer would have to be the largest prime divisor of \(mp^j\), namely \(p\). The order criterion follows by using \(v_q(a^{d q^k}-1)=v_q(a^d-1)+k\) for \(d=\operatorname{ord}_q(a)\) and \(q\) odd in the Möbius product; at \(q=2\) only powers of \(2\) can give a nonprimitive layer.

For \(m=\ell^k\) with \(\ell\) prime, \(G_m=X^{m/\ell}-1\). At \(U=\omega^{m/\ell}\) the coefficient is
\[
\gamma=\frac m2-\frac{m}{\ell}\frac{U}{U-1}.
\]
For \(m=2^e\ell^k\) with \(\ell\) odd and \(e,k\ge1\), use \(G_m=(X^{m/2}-1)(X^{m/(2\ell)}+1)\); at \(U=\omega^{m/(2\ell)}\) the coefficient is \(m/4-(m/(2\ell))U/(U+1)\). In either odd-\(\ell\) case, a nonunit \(\gamma\) requires
\[
p\mid \ell^\ell-(\ell-2)^\ell .
\]
In the first case the exceptional residue is \(U=\ell/(\ell-2)\), in the second its negative. The same fixed list suffices for all exponents \(k\), all \(e\), and all bases. For pure powers of two, \(\gamma=m/4\) when \(m\ge2\), and \(\gamma=1/2\) when \(m=1\).

## 2. An exact centered formula at dyadic orders

For this section \(p\) may be any odd prime, including \(3\). If \(m\) is a power of two, set \(Y=Z\) for \(m=1\) and \(Y=-Z^{m/2}\) otherwise. Then \(v_p(Y-1)=t\) and \(C_j=\Phi_p(Y)/p\). For every odd prime \(p\),
\[
v_p\!\left(C_j-Y^{(p-1)/2}\right)=
\begin{cases}
2t,&p\ge5,\\
2t-1,&p=3.
\end{cases}
\]
Indeed \(C_j/Y^{(p-1)/2}=(1/p)\sum_{k=-(p-1)/2}^{(p-1)/2}Y^k\) is a polynomial in \(w=Y+Y^{-1}-2\). Its constant is \(1\), its linear coefficient is \((p^2-1)/24\) (sum the \(k^2\) coefficients of the symmetric pairs), and every higher coefficient is integral except the top \(1/p\). To see the latter, multiply by \(p\), reduce modulo \(p\), and use \(\sum_{k=0}^{p-1}Y^k=(Y-1)^{p-1}\) in characteristic \(p\). For \(p\ge5\) the polynomial is an isometric bijection from \(p^2\mathbf Z_p\) to \(1+p^2\mathbf Z_p\) by the same contraction argument: \(w\) has valuation \(2t\), and the top degree is at least \(2\). For inputs actually arising from \(Y\), it thus recovers \(Y\) up to inversion by solving \(Y+Y^{-1}=2+w\). For \(p=3\) the polynomial is exactly \(1+w/3\).

## 3. Actual Fermat colors

Fix \(s\ge0\), \(A=2^{2^s}\), and an odd prime \(r\) large in terms of the fixed colors below. Suppose \(p\) has exact order \(r\) for \(-A\), and \(h=v_p(A^r+1)\). In the parent color, the local coefficient is a unit: a defect would give \((A+1)r\equiv2A\pmod p\). Writing \(p=kr+1\), this would force \(p\le(A+1)r-2A\) and \(p\mid 2Ak+A+1\), impossible for large \(r\). Thus \(v_p(\Phi_{rp^j}(-A)/p-1)=t\) for every \(j\ge1\).

For any different fixed color with \(B=2^{2^b}\), the \(p\)-adic depth of the principal unit of \(-B\) is still \(h\): the power linking \(A\) and \(B\) is a power of \(2\). Let \(\eta\) be the Teichmüller representative of \(-B\), \(U=\eta^r\), and set \(\Gamma=\eta\Phi'_r(\eta)/\Phi_r(\eta)\). Here \(U\ne1\), so there is no factor \(p\) to remove. The same expansion, using the unit polynomial \(\Phi_r(\eta(1+u))\), gives
\[
v_p(\Phi_{rp^j}(-B)-1)=t+v_p(\Gamma)\qquad(t>v_p(\Gamma)).
\]
The derivative is not zero, as its real part in any complex embedding is \((r-1)/2>0\), by the same root argument as above. Its reduction is \(rU/(U-1)-B/(B+1)\). In every higher color \(U=-1\), and the same bounded-\(k\) argument proves that the derivative is a unit. All these conclusions are simultaneous for any fixed finite palette.

For a lower color \(B^D=A\), \(D=2^{s-b}\ge2\), one has \(U^D=-1\). Vanishing modulo \(p\) requires \(U=Bk/(Bk+B+1)\) modulo \(p\). Therefore an exceptional \(p\) must divide both of the explicit integers
\[
P_{B,D}(k)=(Bk)^D+(Bk+B+1)^D,\qquad
F_{B,D}(r)=B^D+((B+1)r-B)^D.
\]
The former gives \(p\gg_{B,D}r^{D/(D-1)}\). Let \(Q\) be the product of all exceptional prime powers in \(F_{B,D}(r)\). Then \(Q\equiv1\bmod r\) and \(F_{B,D}(r)/Q\) is odd and congruent to \(2B^D\bmod r\); for \(r>2B^D\) it is at least \(r\). Thus \(Q\ll_{B,D}r^{D-1}\), whereas each factor counted with multiplicity is \(\gg_{B,D}r^{D/(D-1)}\). The sum of their valuations is at most \(D-2\) for large \(r\). In particular the adjacent lower color \(D=2\) has no exceptions, at any prime height. For two distinct lower colors the root sets of their polynomials \(P\) are disjoint: every complex root satisfies \(\operatorname{Re}k=-(1+1/B)/2\). Their nonzero integral resultant rules out simultaneous exceptions for all sufficiently large \(p\). Thus a fixed finite palette has at most one exceptional lower color for any sufficiently large primitive \(p\).

In an exceptional lower color, put \(e=v_p(F_{B,D}(r))\). The numerator of \(\Gamma\), after multiplication by units, is \(\eta((r-1)U+1)-rU\). The factor \((r-1)U+1\) is a unit when the numerator vanishes modulo \(p\). Replacing \(\eta\) by \(-B\) gives a numerator of exact valuation \(e\): only one simple branch of \(U^D=-1\) can vanish modulo \(p\). The replacement changes it by a term of exact valuation \(h\). Therefore \(v_p(\Gamma)=\min(e,h)\) if \(e\ne h\); only the diagonal \(e=h\) permits extra cancellation. The bound \(e\le D-2\) makes the adjustment explicit for every \(h\ge D-1\).

For the second-lower color \(D=4\), outside \(O_A(R^{1/2})\) possible exponents \(r\in[R,2R]\), the case \(e\ge2\) does not occur. Indeed \(p^2\ll_A R^3\) implies \(k\ll_A R^{1/2}\), and each \(k\) has only \(O_A(1)\) prime factors \(p\gg_A R^{4/3}\) of \(P_{B,4}(k)\). Hence on all but a power-sparse set of prime exponents, a genuine parent Wieferich witness (\(h\ge2\)) transfers the exact depth to the second-lower color with the known correction \(e\in\{0,1\}\), for every \(j\).

These formulas constrain the collective residue of a descendant's primitive factors. They do not prevent cancellation between factors and do not exclude singleton Wieferich obstructions in the parent row.

**Checks.** Direct integer modular evaluations covered 8,820 layer configurations, including 196 with \(h\ge2\), 88 satisfying \(0<\delta<t\), and 916 dyadic configurations including \(p=3\). The classical cyclotomic identities used above are recorded in the [Encyclopedia of Mathematics](https://encyclopediaofmath.org/wiki/Cyclotomic_polynomials).
