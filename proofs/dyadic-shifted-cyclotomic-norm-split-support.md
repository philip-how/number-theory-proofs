# Full-split support and rational ranks of shifted cyclotomic norms

*AI-assisted proof note, December 2026. No priority claim.*

Let \(D=2^a r^j\), with \(r\) an odd prime and \(a,j\ge1\), \(K=\mathbb Q(\zeta_D)\), and
\[
V_m=\Phi_m(\zeta_D-2),\qquad N_m=|N_{K/\mathbb Q}V_m|.
\]
These norms come from the [actual nonunit Kummer bank](dyadic-primitive-owner-nonunit-kummer-bank.md). They have unusually strong split-prime support when the two cyclotomic degrees have small gcd. At every actual primitive owner, their rational power classes also give arbitrarily large banks detecting the owner's exact depth. These are structural constraints, not a proof of squarefree infinitude.

## 1. Residue-degree equality

If a prime \(q\nmid Dm\) divides \(N_m\), select a place over \(q\) where \(V_m\) vanishes. In its residue field \(z=\bar\zeta_D\) has exact order \(D\), and \(x=z-2\) has exact order \(m\). They generate the same field over \(\mathbb F_q\), so
\[
\boxed{f=\operatorname{ord}_D(q)=\operatorname{ord}_m(q).}
\]

Suppose \(m=\ell^k>r\) is an odd prime power, \(\ell\ne r\), with
\(\gcd(\varphi(D),\varphi(m))=2\). Then \(f\le2\). When \(a=1\), the groups of units modulo \(D\) and \(m\) each have a unique involution. If \(f=2\), Frobenius sends both \(z\) and \(x\) to their inverses. Consequently
\[
(z-2)(z^{-1}-2)=1,\qquad (z-1)^2=0,
\]
contradicting \(z\)'s exact order. Thus \(f=1\), and every such \(q\) is \(1\bmod Dm\).

The primes dividing \(Dm\) are easily checked. At \(2\), \(x=z\) has odd order \(r^j\ne m\); at \(r\), in color \(a=1\), \(z=-1\) and \(x=-3\) cannot have order \(m>r\). At \(\ell\), the reduction of \(\Phi_{\ell^k}\) has root \(1\) only, so \(z=3\) lies in the prime field. If the norm is divisible by \(\ell\), then \(\ell\equiv1\bmod D\), and the unique place with \(z=3\) contributes exactly one factor \(\ell\), by unramified odd LTE. In particular in color \(a=1\) all rational factors other than this possible single \(\ell\) are \(1\bmod Dm\).

### Higher fixed colors

If \(a\ge2\) and \(f=2\), then \(z^q=\xi z^\epsilon\), with \(\epsilon=\pm1\) the sign on the odd-power component and \(\xi^{2^a}=1\). Since \(x^q=x^{-1}\), one obtains one of
\[
\xi z^2-2(\xi+1)z+3=0,\qquad
2z^2-(\xi+3)z+2\xi=0.
\]
Let \(F_a(X)\in\mathbb Z[X]\) be the product of both polynomials over all \(\xi^{2^a}=1\). It is fixed for fixed \(a\). Its resultant with \(\Phi_D\) is nonzero: at a complex primitive \(D\)-th root \(z\), the equation \((z-2)(\xi z^\epsilon-2)=1\) is impossible by absolute values, since \(|z-2|>1\) and \(|\xi z^\epsilon-2|\ge1\). The resultant has logarithmic height \(O_a(D)\). Every degree-two exception \(q\nmid Dm\) divides it and has \(q\ge\sqrt{D+1}\), hence there are \(O_a(D/\log D)\) such primes. Each has only \(O_a(1)\) residue orientations satisfying \(F_a\).

For distinct labels in \([L,2L)\), the shifted cyclotomic polynomials have resultant \(\pm1\): a common root in characteristic \(q\) would give equal prime-to-\(q\) parts of their labels, making their ratio a prime power at least \(2\). Thus evaluations have disjoint ideal supports, and each exceptional orientation can affect only one label. There are only \(O_a(1)\) additional labels with \(r\)-support (the residue \(z\) is a primitive \(2^a\)-th root and \(m\) is determined as the order of \(z-2\)). The checks at \(2,\ell\) above still apply. Consequently all but \(O_a(D/\log D)\) labels in such an interval have the same fully split rational support, with the possible single \(\ell\) factor.

## 2. Rational norms do not become perfect powers infinitely often at an actual owner

Now suppose \(p\) is a true primitive prime, \(\operatorname{ord}_p(2)=D\), of depth \(e=v_p(2^{D/2}+1)\). Each conjugate
\(\alpha_i=\zeta_D^i-2\) (primitive \(i\)) has a different private prime ideal above \(p\), because only its corresponding orientation reduces to \(2\). In particular the \(\alpha_i\) are multiplicatively independent modulo roots of unity.

For every fixed integer \(k\ge2\), only finitely many positive integers \(n\) satisfy
\[
Z_n=\frac{\prod_i(\alpha_i^n-1)}{\prod_i(\alpha_i-1)}=y^k,\qquad y\in\mathbb Z.
\]
Here \(Z_n\) is a positive rational integer (norm of a geometric sum, with conjugate pairs), and for prime \(n=\ell\) it is \(N_\ell\).

**Proof.** Expanding the numerator gives a simple power sum with distinct roots (by multiplicative independence), and its unique dominant root at the complex absolute value is \(\prod_i\alpha_i\), of modulus \(>1\), since every \(|\alpha_i|>1\). Theorem 2 of [Corvaja–Zannier, *Some New Applications of the Subspace Theorem*, Compositio Math. 131 (2002), 319–340](https://doi.org/10.1023/A:1015594913393) therefore says that infinitely many perfect \(k\)-th powers would give a power-sum \(k\)-th root on an arithmetic progression. The theorem allows our number field \(K\), the monic equation \(Y^k-Z=0\), and an algebraic power sum on that progression.

Restrict the progression further to remove torsion from the finitely generated multiplicative group of all roots on both sides. Equality of exponential sums (Vandermonde independence of distinct bases) then gives an identity in its Laurent polynomial group algebra over \(\overline{\mathbb Q}\):
\[
C\prod_i(c_i X^{v_i}-1)=P(X)^k .
\]
The vectors \(v_i\) are nonzero and independent, hence no two parallel, by the actual private valuations above \(p\). Each binomial splits into distinct irreducible factors after a primitive-vector monomial coordinate change; factors from nonparallel vectors are disjoint. The left side is nonconstant and has only simple irreducible factors, a contradiction. This proves the claim.

## 3. A rational Kummer bank with exact depth

Fix an actual \(p,e\), and take arbitrarily many distinct prime labels \(\ell\) in a sufficiently large interval \([L,2L)\) satisfying
\[
\ell\equiv1\bmod p^H(p-1),\qquad H>e.
\]
Such labels exist by the prime number theorem in arithmetic progressions, and can avoid the finite perfect-power exceptions just proved. In the \(p\)-adic embeddings, there is exactly one nonunit \(\alpha_i\), of valuation \(e\). There
\(\Phi_\ell(\alpha_i)-1\) has valuation \(e\). At every unit embedding,
\[
\Phi_\ell(x)-1=x\,\frac{x^{\ell-1}-1}{x-1}
\]
has valuation at least \(H\), either by odd LTE if \(x\equiv1\bmod p\), or directly from the chosen exponent otherwise. Thus
\[
\boxed{v_p(N_\ell-1)=e.}
\]

For \(M\) such labels form the matrix of rational prime valuations of their norms, modulo \(p\). No column is zero by §2. Each row meets at most \(\varphi(D)\) columns, by the disjoint *ideal* supports. A row basis must cover every nonzero column, so the rank is at least \(M/\varphi(D)\). An independent subset of norms stays independent modulo \(p\)-th powers in \(\mathbb Q^{\rm ab}\): a rational non-\(p\)-th-power has irreducible binomial of degree \(p\), and adjoining a root cannot be abelian because a normal root field would contain the \(p\)-th roots of unity. Independence extends to every \(p^n\) by removing a common exponent valuation and absorbing roots of unity in \(\mathbb Q^{\rm ab}\). This gives arbitrarily large rational Kummer rank, with every selected direction of exact local depth \(e\).

If moreover \(\gcd(p-1,\varphi(D))=2\) (possible only for lowest color and prime odd rank \(D=2r\)), CRT permits the labels additionally to satisfy \(\gcd(\ell-1,\varphi(D))=2\): avoid \(0,1\) modulo each odd prime divisor of \(\varphi(D)\), none of which divides \(p-1\), and enforce \(\ell\equiv3\bmod4\) when required. Section 1 then gives the full-split rational support \(q\equiv1\bmod D\ell\), apart from any permitted single label prime \(\ell\).

These norm banks use the actual owner to establish private algebraic valuations and to detect exact local depth. Their rational prime supports and local splitting conditions do not isolate or contradict an unrestricted Wieferich square witness.