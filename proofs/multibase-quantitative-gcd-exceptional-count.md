# Quantitative common-gcd exceptional exponents for independent multi-base menus

1 January 2027. Direct higher-dimensional version of the [single-system quantitative gcd estimate](quantitative-gcd-single-system-log-three-halves-optimal.md). The exponent in the quantitative exceptional count improves as the number of multiplicatively independent bases increases. This is an unconditional bound on exceptional exponents and on simultaneous low-order source inventories, not a squarefree-infinitude theorem.

Let (s\ge2), and fix multiplicatively independent integers (A_1,\ldots,A_s>1). Put (C=\sum_i\log A_i). For (0<\tau<1), define
\[
 G_N=\gcd(A_1^N-1,\ldots,A_s^N-1).
\]
Then
\[
 \#\{N\ge1: \log G_N\ge\tau N\}
 \le \exp\bigl(O_{\mathbf A,s}(\tau^{-s/(s-1)})\bigr).
\]
The estimate asserts a count, not a bound on the largest exceptional exponent.

**Proof.** Set (m=\lceil(2C/\tau)^{1/(s-1)}\rceil+1), (r=(m+1)^s-1); thus (r\tau\ge 2mC). At a candidate exponent (N), let (X_i=A_i^N). Use (r) coordinates
\[
 x_{\boldsymbol j}=\frac{\prod_i X_i^{j_i}-1}{G_N},
 \quad 0\le j_i\le m,\quad \boldsymbol j\ne\boldsymbol0.
\]
The coordinates are integers, and are primitive because the coordinate list includes the (s) unit coordinate vectors, whose values have gcd one by definition of (G_N). Write (x_{\boldsymbol0}=0), (\boldsymbol M=(m,\ldots,m)). The absolute projective height is
\[
 H=(e^{mCN}-1)/G_N,\qquad \log H\le N(mC-\tau).
\]
Use the coordinate linear forms at infinity. At each finite place (q\mid \prod_i A_i), use the (r) linear forms (x_{\boldsymbol j}-x_{\boldsymbol M}) indexed by (\boldsymbol j\ne\boldsymbol M), including zero. This is a unimodular change of coordinates: the zero index is (-x_{\boldsymbol M}), and the remaining forms recover all other coordinates. All coefficients are (0,\pm1), determinant absolute value one, form heights and degrees one, and at most (2r) distinct forms occur across all places. Since any such (q) divides at least one base, that base's (N)th power minus one is prime to (q), hence (q\nmid G_N). The finite sup norm is one by primitivity. Distinct monomial values follow from multiplicative independence, so each evaluated form is nonzero.

For (t_{\boldsymbol j}=\sum_i j_i\log A_i), the normalized absolute value of a real form is at most
\[
 \frac{e^{Nt_{\boldsymbol j}}-1}{e^{NmC}-1}
 \le e^{-N(mC-t_{\boldsymbol j})}.
\]
At a finite form with index \(\boldsymbol j\ne\boldsymbol M\), its value has norm at most (\exp[-N(\sum_i j_i v_q(A_i))\log q]): the monomial at \(\boldsymbol j\) divides the one at \(\boldsymbol M\), and (G_N) is a unit at (q).

Let (w_{iv}\) denote these nonnegative weights, respectively (mC-t_{\boldsymbol j}) and ((\sum_i j_i v_q(A_i))\log q). Their total is exactly (W=(r-1)mC): the real sum is (rmC-\sum_{\boldsymbol j\ne0}t_{\boldsymbol j}), and the finite sum is (\sum_{\boldsymbol j\ne\boldsymbol M}t_{\boldsymbol j}). If (H>1), each logarithmic normalized form value divided by \(\log H\) is at most (-w_{iv}/(mC-\tau)). Since (W/(mC-\tau)\ge r+1), the entire set of candidates satisfies the single exponent system
\[
 d_{iv}=-(r+1/2)w_{iv}/W,\qquad \sum d_{iv}=-r-1/2.
\]
All exponents are nonpositive and dominate the actual log ratios.

Apply Evertse–Ferretti, quantitative Subspace Theorem, Theorem 3.1 and formulas (3.1)–(3.10), Annals of Mathematics 177 (2013), 513–590, DOI 10.4007/annals.2013.177.2.4. The rational linear forms above have determinant and coefficient heights one, at most (2r) distinct forms, and fixed parameter (1/2). Hence at height (H>r^{2r}) all candidates lie in (exp(O(r))) proper rational subspaces, from their explicit bound (10^9 2^{2r}r^{14}(1/2)^{-3}\log(6R)\log(2\log(3R))), (R\le2r). No varying exponent or discretization is required.

A linear relation for any one proper subspace becomes, upon multiplying by (G_N), a nonzero exponential polynomial in the real variable (N) with at most (r+1) pairwise distinct positive bases, including 1. It is nonzero because the monomials are independent and the rational coefficient vector is not zero. The usual divide-by-one-base and derivative induction via Rolle's theorem gives at most (r) distinct real zeros. Low heights, including (H=1) and equality at the threshold, obey (H\ge\tfrac12 e^{mCN/2}) as (G_N\le\min_i A_i^N). Thus their exponents satisfy (N=O_{\mathbf A,s}(r\log r/m)). Total candidates are bounded by \(\exp(O(r))\), and (r=O_{\mathbf A,s}(\tau^{-s/(s-1)})). QED.

**Simultaneous low-order prime inventory.** Put (eta=(s-1)/s). For any fixed (epsilon>0), choose (K) large enough (depending only on the bases and epsilon), (	au=K/(\log L)^\beta). For all sufficiently large (L), among primes (ell\in[L,4L]), at most (L^\epsilon) can occur in an exceptional exponent (N=\ell e), with (1\le e\le T<L/4). Indeed the bound above is (exp(O(K^{-1/\beta}\log L))\le L^\epsilon); such an exponent has at most one prime divisor in the auxiliary range since (N\le4LT<L^2).

For every other auxiliary and each (e\le T), all primes (q>L) that have simultaneously (\operatorname{ord}_q(A_i)\mid\ell e) for every (i) divide (G_{\ell e}). Their summed logarithmic mass is therefore at most (\tau\ell e), and their count at most (\tau\ell e/\log L). The same upper bound applies to any selected subfamily of genuine contacts with these simultaneous orders. In particular their normalized weight after summing in (e\le T) with reciprocal (\ell\varphi(e)) is
\[
 \sum_{e\le T}\frac{\#\{q>L:\operatorname{ord}_q(A_i)\mid\ell e\ (\forall i)\}}{\ell\varphi(e)}
 \ll_{\mathbf A,s} \frac{\tau T}{\log L},
\]
using (\sum_{e\le T}e/\varphi(e)\ll T) (expand (e/\varphi(e)=\prod_{p\mid e}(1+1/(p-1))); the resulting Euler product after summing multiples converges). Consequently the normalized inventory is arbitrarily small for (T=\kappa(\log L)^{2-1/s}) with small fixed \(\kappa\), and tends to zero with a slowly diverging loss in this cutoff. For a loss (g(L)\to\infty), choose (\tau=\sqrt{g(L)}(\log L)^{-\beta}) with (g(L)=o((\log L)^{2\beta})), and (T=(\log L)^{2-1/s}/g(L)); the discarded auxiliaries number (L^{o(1)}\).

The last assertion screens actual simultaneous low orders only. It does not assert that a fixed translated sequence produces a prime in this simultaneous multi-base subfamily, nor does it turn the bound into a squarefree result.


## Application to genuine native owners of a fixed shifted power

Fix \(a\ge2\) and a finite menu of signed shifts \(c_i\) with \(|c_i|>1\), such that \(a,|c_1|,\ldots,|c_k|\) are multiplicatively independent; take \(k\ge1\), \(s=k+1\). For an integer \(r\ge1\), define \(N_r=a^r+1\). For each prime \(q\mid N_r\) let \(h_q=v_q(N_r)\), and let \(m_q\) be the largest integer \(0\le m\le h_q\) such that for every \(i\) there exists a nonnegative exponent \(n_i\) (possibly depending on \(q,m,i\)) with
\[
 q^m\mid a^{n_i}+c_i .
\]
This permits arbitrary heights and arbitrary contact indices in all fixed families; no frozen progression or primality of \(r\) is assumed. Put \(M_r=\prod_{q\mid N_r}q^{m_q}\).

Then \(M_r\mid \gcd(a^{2r}-1,|c_1|^{2r}-1,\ldots,|c_k|^{2r}-1)\). Indeed for each \(q\) and \(m=m_q>0\), \(q^m\mid a^r+1\) implies \(a^{2r}\equiv1\pmod{q^m}\), while \(a^{n_i}\equiv-c_i\pmod{q^m}\) implies \(c_i^{2r}\equiv a^{2rn_i}\equiv1\pmod{q^m}\). Thus each selected prime power divides every member of that gcd, and multiplying coprime prime powers proves the assertion. The argument also works for \(a^r-1\).

Take any fixed \(\epsilon>0\), choose a large constant \(K\) in the quantitative gcd theorem, and use \(\tau=K/(\log X)^{k/(k+1)}\). Except for at most \(X^\epsilon\) integers \(r\in[X,2X]\), the theorem bounds the actual total common-depth mass by
\[
 \log M_r\le 2\tau r .
\]
In particular the same bound holds on all but \(O(X^\epsilon)\) of the prime ranks. Each actual repeated prime \(q^2\mid a^r+1\) with \(\log q>\tau r\) cannot be a square owner in **every one** of these \(k\) fixed shifted families, at any indices at all. The statement controls the common exact depth, including arbitrary depths, rather than just the radical of a transformed value. For a larger finite menu such that every selected \(k\)-tuple is independent together with \(a\), apply the bound to all \(k\)-tuples and take a finite union of exceptions: every such high repeated prime can occur as a square owner in at most \(k-1\) of those families. Total shared mass in that \(k\)-fold sense is at most the sum over the finitely many tuple bounds.

This conclusion is a genuine all-height necessary restriction on actual shared prime powers in fixed families. It neither prohibits a square owner of the original row by itself nor proves that a squarefree row exists.
