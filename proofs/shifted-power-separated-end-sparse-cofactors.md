# Separated-end sparse cofactors of actual shifted powers

AI-assisted partial theorem, 29 December 2026. This is unconditional and uses the classical \(p\)-adic Schmidt Subspace Theorem. It concerns actual repeated-divisor equations, not hypothetical local contacts. It does not resolve unrestricted fixed-shift squarefreeness or Erdős #1102.

## 1. Statement

Fix integers \(a\ge2,\ c\ne0,\ h\ge2,\ k\ge1\), positive integer coefficients \(A_1,\ldots,A_k\), and \(\delta>0\). Consider solutions in positive integers \(n,z\) and nonnegative integers \(m_1>\cdots>m_k\) of
\[
 a^n+c=z^h D,\qquad D=\sum_{i=1}^k A_i a^{m_i}.
\tag{1}
\]
Assume at least one of the following:
* **Top-separated:** \(m_1-m_i\ge\delta n\) for every \(i>1\).
* **Bottom-separated:** \(m_i-m_k\ge\delta n\) for every \(i<k\).

Then \(z\) is bounded by a constant depending only on the fixed data. Thus for any fixed finite digit menu and number of nonzero digits with either end gap of linear size, only finitely many distinct primes can occur as actual \(h\)-power divisors whose remaining cofactor has that profile. The prime may have arbitrary height and need not be native or of prescribed order. For \(k=1\) the gap requirements are empty. Finiteness is ineffective.

This differs from the [general-base divisor weight theorem](general-base-algebraic-divisor-rigidity.md): that theorem constrains *any* divisor, with an irreducibility hypothesis and height-dependent weight threshold. Here we use the full actual power-divisor equality, permit arbitrary signed shifts including \(c=\pm1\), without any irreducibility assumption, and obtain a bounded removed power base under a different separated-end hypothesis. Neither theorem covers all sparse profiles.

## 2. Two standard ingredients and notation

We use the normalized rational-point version of the \(S\)-adic Subspace Theorem: for a finite set of rational places \(S\) including infinity, \(N\) independent linear forms \(L_{v,i}\) at each \(v\in S\) with algebraic coefficients in the respective completion, and \(\varepsilon>0\), the inequality
\[
 \prod_{v\in S}\prod_{i=1}^N \frac{|L_{v,i}(\mathbf x)|_v}{\|\mathbf x\|_v}
 < H(\mathbf x)^{-N-\varepsilon}
\tag{2}
\]
for rational projective points is confined to finitely many proper rational linear subspaces (with the usual harmless finite exceptions). Here \(\|\mathbf x\|_v=\max_i |x_i|_v\), \(H=\prod_v\|\mathbf x\|_v\), with rational absolute values normalized by the product formula. This is the version used at both finite and infinite places in Corvaja and Zannier, [On the diophantine equation \(f(a^m,y)=b^n\)](https://matwbn.icm.edu.pl/ksiazki/aa/aa94/aa9412.pdf), pp. 30–31, 33–34, citing Schmidt, Theorem 1D'. Our Taylor approximation follows that classical method; the multiple-exponent descent and the binomial identity below address the present cofactor equation.

**Collision lemma.** Let \(Q\) be a nonzero rational Laurent polynomial in \(d\ge1\) variables. Any integer vectors \(t\) for which \(Q(a^{t_1},\ldots,a^{t_d})=0\) lie in a finite union of proper affine integer hyperplanes. Indeed write \(Q=\sum_{e\in E}b_e Y^e\) with distinct integer vectors, nonzero coefficients. If \(|E|=1\) there are no zeros. Otherwise choose \(e\cdot t\) maximal and \(f\cdot t\) maximal among the remaining terms. Cancellation implies
\[
 |b_e| a^{e\cdot t}\le \Big(\sum_{g\in E\setminus\{e\}} |b_g|\Big)a^{f\cdot t}.
\]
Consequently \(0\le(e-f)\cdot t\le C_Q\). The finitely many pairs and integer differences give the assertion. A nonempty hyperplane section of \(\mathbb Z^d\) is a translate of a rank \(d-1\) free abelian lattice, with an integer basis, so it can be parametrized again by integer vectors in dimension \(d-1\).

We will seek a contradiction from any sequence with \(z\to\infty\). Necessarily \(n\to\infty\) on a subsequence, since \(z^h\le a^n+c\), and \(m_1\le n+O(1)\). For each rational prime \(r\mid a\), \(v_r(a^n+c)=v_r(c)\) for all sufficiently large \(n\), so the part of \(z\) supported on primes dividing \(a\) is bounded. Thus the \(a\)-free part of \(z\), namely \(z/\prod_{r\mid a}r^{v_r(z)}\), tends to infinity along a subsequence. We keep this subsequence throughout.

## 3. Top-separated rows

Put \(\Delta_i=m_1-m_i\), \(i>1\), and fix the residue \(u\in\{0,\ldots,h-1\}\) of \(n-m_1\bmod h\) on a subsequence, writing \(\ell=(n-m_1-u)/h\). Set \(X_0=a^{-n}\), \(X_i=a^{-\Delta_i}\) for \(i>1\). Then exactly
\[
 (z/a^\ell)^h=\frac{a^u(1+cX_0)}{A_1+\sum_{i>1}A_i X_i}.
\tag{3}
\]
All the \(X\)'s are \(O(a^{-\gamma n})\) for \(\gamma=\min(1,\delta)>0\); the positive real \(h\)-th root of the right side is analytic at the origin with fixed algebraic Taylor coefficients and nonzero constant term. Truncating to total degree \(J\), where \(J\) is fixed sufficiently large, gives a polynomial \(F(X)\) with
\[
 |z-a^\ell F(X)|_\infty=O(a^{n/h}a^{-(J+1)\gamma n})=O(e^{-\eta n})
\tag{4}
\]
for some \(\eta>0\). This follows either by multiplying the two convergent binomial expansions or by the ordinary multivariate analytic remainder estimate. The normalization \(a^\ell\) is itself an \(S\)-unit for \(S=\{\infty\}\cup\{r:r\mid a\}\).

Work on an infinite subsequence with \(\mathbf v=(n,\Delta_2,\ldots,\Delta_k)=v_0+B t\) for some fixed integer \(v_0\), full-column-rank integer \(B\), and \(t\in\mathbb Z^d\); initially \(v_0=0,B=I,d=k\). Here and below \(t=O(n)\) on the sequence, by a fixed rational left inverse of \(B\). With \(Y_j=a^{t_j}\), each variable \(X_i\) becomes a fixed nonzero rational constant times a Laurent monomial in \(Y\). Combine terms of \(F(X)\) with equal Laurent characters and drop zero coefficients. The remaining expression is
\[
 F(X)=\sum_{j=1}^{s}\lambda_j Y^{e_j},
\]
with distinct \(e_j\), fixed algebraic \(\lambda_j\). At least one term survives because its values tend to the nonzero constant \(F(0)\). Take the rational vector
\[
 \mathbf x=(z,\beta_1,\ldots,\beta_s),\qquad \beta_j=a^\ell Y^{e_j}.
\]
Every \(\beta_j\) is a rational \(S\)-unit, and each coordinate has size/denominator at most exponential in \(n\). At every place outside \(S\) the maximum norm is exactly one; at places of \(S\) it follows that \(H(\mathbf x)\le e^{C n}\) with fixed \(C\). Also \(H\to\infty\): the height of the coordinate ratio \(z/\beta_1\) is at least the \(a\)-free part of \(z\).

Take coordinate forms everywhere except for the first form at infinity, replaced by \(z-\sum\lambda_j\beta_j\). The forms are independent; multiplying the unnormalized numerator absolute values in (2) cancels the \(\beta_j\) by the product formula, while the other factors \(|z|_r\le1\) for finite \(r\in S\). Thus the product is \(O(e^{-\eta n})\) by (4). The product of all denominator norms is \(H^{s+1}\). Choosing sufficiently small \(\varepsilon>0\) gives (2) for all sufficiently large \(n\). Hence on another infinite subsequence a fixed nonzero rational relation
\[
 b_0z+\sum b_j\beta_j=0
\tag{5}
\]
holds.

If \(b_0=0\), divide by \(a^\ell\). Distinct monomials yield a nonzero Laurent relation, so the collision lemma restricts the sequence to a proper affine hyperplane in \(t\). If \(b_0\ne0\), (5) yields \(z/a^\ell=P(Y)\) for a rational Laurent polynomial \(P\). Substitute into (3) to get
\[
 \left(A_1+\sum_{i>1}A_i X_i(Y)\right)P(Y)^h
 =a^u(1+cX_0(Y)).
\tag{6}
\]
If not an identity of Laurent polynomials, the collision lemma again restricts the sequence to a proper affine hyperplane. In either nonidentity case parametrize that hyperplane by integer vectors of dimension \(d-1\) and reapply the same Taylor and height argument. The estimates remain valid on the retained sequence and the distinct Laurent characters are recombined anew.

If (6) is an identity, the right side is a nonconstant squarefree Laurent binomial: \(X_0(Y)=a^{-n_0}Y^{e_0}\), with \(e_0\ne0\) because \(n\to\infty\) on the sequence. In characteristic zero, choosing a coordinate with nonzero component of \(e_0\), its logarithmic partial derivative is a nonzero monomial, hence a unit in the Laurent polynomial ring. No irreducible repeated factor is possible. This ring is a UFD, so \(P^h\) dividing the right side for \(h\ge2\) implies \(P\) is a unit, \(P=C_0Y^e\), \(C_0\in\mathbb Q^\times\). Then \(z=C_0 a^{\ell+e\cdot t}\); its \(a\)-free part is bounded independently of \(t\). This contradicts the retained sequence. The dimension strictly decreases in every nonidentity case, and dimension zero would fix \(n\), also a contradiction. This proves the top-separated assertion.

## 4. Bottom-separated rows

For \(r\mid a\), (1) implies \(m_k v_r(a)\le v_r(a^n+c)=v_r(c)\) for sufficiently large \(n\). Thus \(m_k=m_*\) can be fixed on an infinite subsequence. Let \(\Delta_i=m_i-m_*\) for \(i<k\). The exact identity at any fixed rational prime \(r\mid a\) is
\[
 z^h=\frac{a^{-m_*}(c+a^n)}{A_k+\sum_{i<k}A_i a^{\Delta_i}}.
\tag{7}
\]
Write \(X_0=a^n\), \(X_i=a^{\Delta_i}\) for \(i<k\). Their \(r\)-adic absolute values are at most \(\exp(-\gamma n v_r(a)\log r)\). The right side tends \(r\)-adically to the nonzero rational \(c/(a^{m_*}A_k)\). Since \(z\in\mathbb Z_r\), compactness supplies a subsequence with \(z\to z_0\in\mathbb Z_r\), where \(z_0^h=c/(a^{m_*}A_k)\). In particular \(z_0\ne0\) is algebraic over \(\mathbb Q\) and belongs to \(\mathbb Q_r\).

In a sufficiently small fixed neighborhood of the origin the \(r\)-adic binomial expansion about \(z_0\) defines the analytic \(h\)-th root of (7) tending to \(z_0\); it gives the value \(z\) along the subsequence by local uniqueness (the derivative \(h z_0^{h-1}\ne0\) in \(\mathbb Q_r\)). This holds also if \(r\mid h\), by shrinking the neighborhood. Truncate this fixed series to degree \(J\). For variables tending to zero the remainder is \(O_{r,J}((\max |X_i|_r)^{J+1})\), so we can make
\[
 |z-F(X)|_r \le e^{-C_1 n}
\tag{8}
\]
for any prescribed fixed \(C_1>0\) by taking \(J\) sufficiently large and then \(n\) large.

Repeat the affine-lattice argument with \(\mathbf v=(n,\Delta_1,\ldots,\Delta_{k-1})\) and monomials \(\beta_j=Y^{e_j}\) (no \(a^\ell\)). The normalized product now uses the noncoordinate first form at the finite place \(r\). The unnormalized product is bounded by (8) times \(|z|_\infty\), because other finite \(z\)-factors are at most one and the monomial product cancels. Since \(|z|_\infty\le O(a^{n/h})\), choose \(C_1>\log(a)/h+1\) to obtain exponential decay. The same height bound and rational Subspace Theorem relation follow. A relation not involving \(z\), or an exact equation with \(z=P(Y)\) which is not a Laurent polynomial identity, cuts down the affine dimension by the collision lemma. In the identity case
\[
 \left(A_k+\sum_{i<k}A_iX_i(Y)\right)P(Y)^h
 =a^{-m_*}\big(c+X_0(Y)\big)
\tag{9}
\]
has nonconstant squarefree Laurent binomial on the right, by the same derivative argument. Again \(P\) is a unit, so \(z=C_0 a^{e\cdot t}\) has bounded \(a\)-free part. This contradiction completes the proof.

## 5. Scope

For actual repeated prime owners \(a^n+c=p^h D\), any of these profiles with \(p\to\infty\) is excluded. The digit positions may vary arbitrarily subject to the end-gap condition; the arithmetic does not presume an affine relation beforehand. It is the Subspace Theorem that forces successive affine restrictions. If both end gaps are \(o(n)\), or a leading/trailing cluster has variable internal gaps, the fixed-degree Taylor estimate used here need not apply. In particular very short cofactors with growing but sublinear digit positions are not controlled. More explicitly, for any sequence of solutions with \(z\to\infty\) and \(k\ge2\), both \((m_1-m_2)/n\) and \((m_{k-1}-m_k)/n\) must tend to zero, since any positive limsup would produce one of the excluded subsequences. For \(k=2\) or \(3\) these gaps span the entire digit range; as \(m_k=O(1)\), this gives \(\log_a D=o(n)\) and therefore \(\log_a z=n/h-o(n)\). Thus a bounded two- or three-digit cofactor can occur at an unbounded owner only in the near-maximal removed-power regime. For \(k\ge4\) there is a further uniform restriction. On the sequence \(z\to\infty\) we have \(m_1<n\) for all sufficiently large \(n\). Splitting at any \(i<k\) in (1) gives
\[
 0\ne z^h\sum_{j>i}A_j a^{m_j}-c\equiv0\pmod {a^{m_i}}.
\]
Nonvanishing holds once \(z^h>|c|\), and its absolute value is \(O(z^h a^{m_{i+1}})\). It follows that
\[
 m_i-m_{i+1}\le h\log_a z+O(1)=n-m_1+O(1).
\]
Summing the \(k-3\) interior gaps and the two \(o(n)\) end gaps, using \(m_k=O(1)\), gives \(m_1\le(k-3)(n-m_1)+o(n)\). In particular
\[
 \liminf_{n\to\infty}\frac{\log_a z}{n}\ge \frac1{h(k-2)}.
\]
Thus fixed-digit cofactors of any actual repeated power with \(z\to\infty\) force an exponentially large removed power base, even when neither end is separated. This conclusion uses the end-gap exclusions but is not a prohibition on such high owners.

Fixed-width end clusters can also be combined into single fixed coefficients on a subsequence, giving the same exclusion whenever all other digits are a linear distance away from that cluster. Generic cofactors and singleton-owner occurrence remain open. No numerical cutoff or squarefree infinitude is inferred.
