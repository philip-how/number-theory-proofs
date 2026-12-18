# Half carry minors in the cyclotomic prime-power tower

*AI-assisted proof note. This is an explicit floor-matrix presentation of a classical Stickelberger quotient and its invariant factors. It is not a new cyclotomic class-number theorem or an exclusion of factorial square divisors.*

Fix an odd prime \(p\ge5\). Put \(N=p^a\), \(m=\varphi(N)/2\), and index \(A_{0,a}\) by the integers \(i,j\) with \(3\le i,j<N/2\) and \(p\nmid ij\), with entry \(\lfloor ij/N\rfloor\). In the notation of the classical relative class number \(h^-\), and the minus Iwasawa \(\lambda^-\) of the tower \(\mathbf Q(\zeta_{p^a})\), the following hold:

1. \(\left|\det A_{0,a}\right|=h^-(\mathbf Q(\zeta_N))\).
2. The mod-\(p\) nullity of \(A_{0,a}\) eventually equals \(\lambda^-\).
3. For each sufficiently large \(a\) there are exactly \(\lambda^-\) nonunit \(p\)-adic Smith factors. On passing from \(a\) to \(a+1\), the valuation of **each** of these factors increases by exactly one, counting multiplicity.

## 1. The determinant and floor presentation

Let \(I=\{1\le j<N/2:p\nmid j\}\), and write \(C_{ij}=\lfloor ij/N\rfloor\) for unit indices. Use \(M_{ij}=2[ij]_N-N\) on \(I\times I\), where \([u]_N\) is the least nonnegative residue. Its odd-character transform, followed by character inversion, is the product of the factors \(\sum_{j\in I}(2j-N)\chi(j)=\sum_{1\le j<N,\ p\nmid j}j\chi(j)\). These give the relative class number product; the imprimitive odd characters have unchanged \(L(0,\chi)\) on lifting from their primitive conductor, since that conductor is a power of the same prime. The prime-power Hasse unit index is 1 and the root-of-unity count is \(2N\). Thus \(|\det M|=(2N)^{m-1}h^-\). In \(M_{ij}=2ij-N-2NC_{ij}\) the low rows/columns indexed by \(1,2\) have no carry. Affine elimination with those rows gives \(\det M=(-2N)^{m-1}\det A_{0,a}\), proving (1).

Put \(G_a=(\mathbb Z/N\mathbb Z)^\times\),
\(\theta_a=N^{-1}\sum_{j\in G_a} j\,\sigma_j^{-1}\), and
\(R_a=\mathbb Z_p[G_a]/(\sigma_{-1}+1)\). Here the coefficients \(j\) are standard positive representatives. The row \((b-\sigma_b)\theta_a\) has carry coefficients \(C_{bj}\); in the quotient \(R_a\) these become \(C_{bj}-C_{b,N-j}\) for \(j\in I\). The rows at \(b=i\) and \(N-i\) add to \(2j-N\), and the row at \(b=2\) is the constant \(-1\). Hence the difference rows generate the module with rows \(1,2j,2A_{0,a}\), the last rows extended by two zero coordinates. This presentation reduces by integer column operations to \(\operatorname{diag}(1,2,2A_{0,a})\). In particular there is no change to the nonunit Smith factors at the odd prime \(p\).

Choose one positive integer \(g\) primitive modulo \(p^2\), hence primitive at every layer. Write \(T=\sigma_g\), so \(R_a=\mathbb Z_p[T]/(T^m+1)\). The row generators form an ideal: translating a row for \(b\) by \(\sigma_c\) gives the row for \(bc\) minus \(b\) times the row for \(c\), and reducing \(bc\bmod N\) adds only multiples of \(N\theta_a\), which the row for \(N-1\) supplies in the minus quotient. Moreover \(v_p(g^m+1)=a\) by lifting the exponent, so \(N\in(g-T)R_a\). If \(b\equiv g^j\bmod N\), then \(b-T^j\in(g-T)R_a\). The converse generator \(g-T\) is represented by the row for \(g\bmod N\) up to a multiple of \(N\). Thus the row ideal is principal:
\[
                    J_a=(\beta_a),\qquad \beta_a=(g-T)\theta_a .
\]
This is integral as a row element. We have the presentation
\[
 \operatorname{coker}(A_{0,a}\otimes\mathbb Z_p)\cong R_a/(\beta_a).
\]
The two removed pivots are units. This is a Stickelberger quotient, not an asserted isomorphism with the cyclotomic ideal class group.

## 2. Stabilization and individual exponents

The \(\theta_a\) are compatible in the minus quotients under restriction: grouping lifts \(j+k p^{a-1}\) adds \((p-1)/2\) times the sum over \(G_{a-1}\), which vanishes there by pairing \(u,-u\). The integral \(\beta_a\) are therefore compatible. Decompose into the \((p-1)/2\) odd characters of the prime-to-\(p\) factor. With \(\gamma\) a compatible generator of the pro-\(p\) factor and \(U=\gamma-1\), each component is a power series \(\beta_\chi(U)\in\mathbb Z_p[[U]]\), taken modulo \((1+U)^{p^{a-1}}-1\) at level \(a\). Write \(\lambda_\chi\) for the order of the reduced power series in \(\mathbb F_p[[U]]\), possibly infinite at this point. The exact mod-\(p\) rank deficiency contributed by this component is
\[
                   \min(\lambda_\chi,p^{a-1}).
\]

None of the reduced series is zero. Otherwise the nullity would be at least \(p^{a-1}\), and so would the \(p\)-valuation of the determinant. This contradicts the eventual linear growth of \(v_p(h^-)\) by Iwasawa's class number theorem and Ferrero–Washington's \(\mu=0\) theorem for cyclotomic towers of abelian fields. To identify the sum of the \(\lambda_\chi\), take the determinant over the roots \(U=\zeta-1\), \(\zeta^{p^{a-1}}=1\), in each component. For a primitive \(p^k\)-th root and \(k\) large enough that \(\lambda_\chi/\varphi(p^k)<1\), the first unit coefficient determines the valuation exactly: higher degrees have larger valuation, and smaller coefficients have valuation at least one. Thus each such layer contributes exactly \(\lambda_\chi\) to the determinant valuation. Comparing successive levels proves \(\sum_\chi\lambda_\chi=\lambda^-\), giving (2).

For (3), Weierstrass preparation makes
\[
             B=\bigoplus_{\chi\ {\rm odd}}\mathbb Z_p[[U]]/(\beta_\chi)
\]
free of rank \(\sum\lambda_\chi\) over \(\mathbb Z_p\). The level-\(a\) cokernel is \(B/(\gamma^{p^{a-1}}-1)B\). Multiplication by \(\gamma\) is unipotent modulo \(p\); explicitly, if \(p^{a-1}\ge\max_\chi\lambda_\chi\), the endomorphism \(E_a=\gamma^{p^{a-1}}-1\) is divisible by \(p\). For such levels the binomial expansion gives
\[
 E_{a+1}
 =p E_a\left(I+\sum_{j=2}^{p-1}\frac{\binom pj}{p}E_a^{j-1}
                         +\frac{E_a^{p-1}}p\right).
\]
The factor in parentheses is integral and is the identity modulo \(p\), because \(p\) is odd. It is therefore invertible. The determinants are nonzero by (1), so passage to the next level adds exactly one to the valuation of every Smith factor of \(E_a\). This proves (3) with the displayed sufficient threshold.

For example, for \(p=37\) and \(g=2\), reduction of \(\beta_2\) has a single simple root \(32\) among the odd roots of unity modulo \(p\); for \(p=157\) and \(g=5\), the corresponding roots are \(62,66\), both simple. These checks use \(\theta_a=N^{-1}\sum_{j=0}^{m-1}(2[g^{-j}]_N-N)T^j\) in the minus quotient and ordinary polynomial reduction. The level-one determinant valuations are respectively 1 and 2. Consequently the \(p\)-primary floor-minor cokernels in these two examples are \(\mathbb Z/37^a\mathbb Z\) and \((\mathbb Z/157^a\mathbb Z)^2\) at every \(a\ge1\).

## 3. How the same matrix reads factorial digits

For any integer \(i\) coprime to \(N\), multiplication by \(i\) permutes the unit residue representatives, so the following is an exact rational product:
\[
 i^{\varphi(N)}
 =\prod_{j\in G_a}\frac{ij}{[ij]_N}
 =\prod_{j\in G_a}\left(1+N\,\frac{\lfloor ij/N\rfloor}{[ij]_N}\right).
\]
Expanding modulo \(N^2\) gives the Euler quotient version of the carry identity,
\[
 \frac{i^{\varphi(N)}-1}{N}
   \equiv \sum_{j\in G_a}\frac{\lfloor ij/N\rfloor}{ij}\pmod N.
\]
For \(n<p\) and \(n!\equiv\varepsilon\bmod p\) with \(\varepsilon=\pm1\), sum this identity over \(i\le n\). The Euler quotient is additive on products modulo \(N\). Lifting the exponent then shows that the resulting weighted carry sum vanishes modulo \(N\) exactly when \(v_p(n!-\varepsilon)\ge a+1\). This retains the actual physical rows; it requires no factorial normalization at other rows. The Smith laws govern the whole matrix and give no rarity estimate for that particular weighted sum or the simultaneous tame sign.

## References and scope

- The classical Stickelberger ideal and index are due to Iwasawa in this setting. For determinant antecedents at prime-power conductor, see [Sands and Schwarz](https://doi.org/10.1006/jnth.1995.1057) and [Tsumura](https://doi.org/10.3792/pjaa.76.99). The new presentation here is in terms of the specified floor minor, not a different class number formula.
- [Ferrero and Washington, The Iwasawa \(\mu_p\) vanishes for abelian number fields](https://annals.math.princeton.edu/1979/190-2/p05).
- The Euler quotient expansion is of classical Lerch type; see [the companion note](factorial-middle-arc-carry-and-farey.md) for the prime-level formula and literature. The exact floor-minor presentation and elementary binomial argument yield the individual Smith progression in this model; they are not an identification of class-group invariant factors.
