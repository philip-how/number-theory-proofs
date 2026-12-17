# The octic factorial anchor: an exact square-divisibility test

Let \(p=8r+1\) be prime and write \(p=a^2+2b^2=g^2+d^2\) with \(a,g\) odd and \(d>0\) even. Write
\[
 W_p=\frac{(p-1)!+1}{p},\qquad H_n=\sum_{1\le j\le n}\frac1j \pmod p.
\]
Take \(0\le n<p\), write \(s=n-r\), and take a nonzero integer \(c\) coprime to \(p\). Use the following integers \(U,V\):
\[
 \begin{cases}
  U=8^s,\quad V=\prod_{j=1}^s(8j-1),&s\ge0,\\
  U=\prod_{j=0}^{t-1}(-8j-1),\quad V=8^t,&s=-t<0 .
 \end{cases}
\]
Both are prime to \(p\). Put \(L=8a^2 d\,c^4U^4\), \(T=V^4\).

**Exact lift.** If \(n!\equiv-c\bmod p\), there is a unique \(\epsilon\in\{1,-1\}\) with \(L\equiv\epsilon T\bmod p\), and
\[
 p^2\mid n!+c
 \quad\Longleftrightarrow\quad
 L\equiv \epsilon T
 \left[1+\frac p2\left(H_n-W_p+\frac1{a^2}-\frac1{2g^2}\right)\right]
 \pmod {p^2}.
 \tag{1}
\]
The preliminary hypothesis modulo \(p\) is required; the marker alone is not a sufficient first-power test.

## Derivation

Use \(\chi=\omega^{-r}\), where \(\omega\) is the Teichmüller character, and let \(\phi\) be quadratic. The substitution through \(4x(1-x)=1-(2x-1)^2\) yields \(J(C,C)=C(4)^{-1}J(C,\phi)\) for \(C=\chi,\chi^2\). The twists cancel in \(J(\chi,\chi)^4J(\chi^2,\chi^2)^2\). Also the substitution \(x=y/(y-1)\) gives \(J(A,B)=A(-1)J(A,\overline{AB})\); by symmetry both \(J(\chi,\phi)\) and \(J(\chi^3,\phi)\) reduce to \(\chi(-1)J(\chi,\chi^3)\). Thus the former is fixed by \(\zeta_8\mapsto\zeta_8^3\), so lies in \(\mathbb Z[\sqrt{-2}]\), and the latter Jacobi sum \(J(\chi^2,\phi)\) lies in \(\mathbb Z[i]\). They have absolute norm \(p\), so can be written \(a+b\sqrt{-2}\) and \(g+di\) with appropriate signs; only sign-insensitive coordinates or \(d^2\) enter the calculations below. The absolute coordinates in the specified parity classes are unique, also by unique factorization in these two Euclidean quadratic rings.

The [Gross–Koblitz formula](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/gross_koblitz.pdf) gives
\[
 J(\chi,\chi)=-\frac{\Gamma_p(1/8)^2}{\Gamma_p(1/4)},\qquad
 J(\chi^2,\chi^2)=-\frac{\Gamma_p(1/4)^2}{\Gamma_p(1/2)}.
\]
The corresponding uniformizer powers cancel in each ratio. Thus both Jacobi sums are \(p\)-adic units and their twisted product
\[
 \mathcal J=J(\chi,\phi)^4J(\chi^2,\phi)^2
     =\Gamma_p(1/8)^8/\Gamma_p(1/2)^2.
\]
The \(p\)-adic gamma reflection formula gives \(\Gamma_p(1/2)^2=-1\) and
\(\Gamma_p(1/8)^8=\Gamma_p(r+1-p/8)^{-8}\). The unit-factor product across one \(p\)-block gives
\[
 \frac{\Gamma_p(r+1+pt)}{\Gamma_p(r+1)}
     \equiv 1+pt(H_r-W_p)\pmod {p^2}.
\]
Indeed the complete block contains one copy of each unit residue; compared with \((p-1)!\), residues \(1,\dots,r\) are lifted by \(p\). The same block formula iterates (the sum of reciprocals of all nonzero residues is zero modulo \(p\)); continuity supplies all \(t\in\mathbb Z_p\). It follows that \((r!)^8\mathcal J\equiv-[1+p(H_r-W_p)]\). Expanding each factor \(r+j=(8j-1+p)/8\), with reciprocal factors if \(s<0\), gives
\[
 n!/r!\equiv (V/U)[1+(p/8)(H_n-H_r)]\pmod{p^2}.
\]
Hence \((n!)^8 U^8\mathcal J\equiv -V^8[1+p(H_n-W_p)]\).

For the unit \(J(\chi,\phi)=a+b\sqrt{-2}\), the conjugate equals \(p/J(\chi,\phi)\); the trace identity now gives \(J(\chi,\phi)\equiv2a-p/(2a)\bmod p^2\). The same calculation for \(J(\chi^2,\phi)\) gives \(2g-p/(2g)\). Therefore
\(\mathcal J\equiv64a^4g^2[1-p/a^2-p/(2g^2)]\).
Within the given tame residue class \(n!\equiv-c\bmod p\), the eighth-power map is injective modulo \(p^2\). The square test is consequently equivalent to
\[
 64a^4g^2 c^8 U^8+V^8+
 pV^8(H_n-W_p+1/a^2+1/(2g^2))\equiv0\pmod{p^2}.
\]
Since \(g^2=p-d^2\), its reduction modulo \(p\) gives \(L^2\equiv T^2\), and the \(p\)-correction from replacing \(g^2\) by \(-d^2\) uses \(64a^4 c^8 U^8\equiv T^2/d^2=-T^2/g^2\bmod p\). Thus
\(L^2\equiv T^2[1+p(H_n-W_p+1/a^2-1/(2g^2))]\); the root in the signed tame residue class gives (1).

## Two restricted exclusions

* Put \(A_*=\min(a^2,2b^2)\). The tame marker implies that \(p\) divides \(8A_*d\,c^4 U^4\pm V^4\), since \(a^2\equiv-2b^2\bmod p\) and sign is free. If \(A_*d\le p^{1-\eta}\) for fixed \(\eta>0\) and fixed \(c\), this forbids even first-power hits for \(0\le s\le\kappa\log p/\log\log p\) with \(\kappa<1/4\): the marker is a nonzero odd integer of size \(o(p)\). It also forbids hits for \(2\le -s\le\kappa\log p/\log\log p\) when \(\kappa<\eta/4\). In that range \(|U|>1\) is odd and cannot divide \(V^4\). At the lag \(-1\) the possible equality \(A_*d\,c^4=512\) is left out.
* Suppose \(H_n=W_p\bmod p\), \(s\ge0\), \(|a|\le p^\alpha\), and \(|g|\le p^\beta\). Any square hit requires
\[
 p^2\mid 4a^2g^2(L-\epsilon T)-\epsilon pT(2g^2-a^2)
\]
by (1). This integer is odd. It has size \(o(p^2)\) if \(4\alpha+2\beta+1/2<2\) and \(s\le\kappa\log p/\log\log p\) with \(\kappa<(1-2\max(\alpha,\beta))/4\). The three size exponents, apart from \(o(1)\), are at most \(4\alpha+2\beta+1/2\), \(2\alpha+2\beta+4\kappa\), and \(1+2\max(\alpha,\beta)+4\kappa\). This forbids critical square hits in this restricted cone even when the tame size bound is unavailable.

Direct modular products agreed with the identities and gate for 2,185 tests at \(|s|\le4\) and \(p\le8000\) using shifts selected to satisfy the tame condition, including two square hits. At \(p=601\), \(r=75\), the fixed-shift test has \(r!\equiv348581\bmod p^2\), giving a first-power hit for \(c=-1\) but not a square. The exclusions are local to the stated cones; they do not control general singleton square divisors of shifted factorials.
