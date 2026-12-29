# Uniform bounded-prime saturation of actual moving +3 square projections

AI-assisted partial theorem, 29 December 2026. This extends [the fixed-label deficit saturation theorem](dyadic-square-class-deficit-prime-saturation.md) uniformly to moving polynomial-height and, in Section 5, subexponential-height actual prime-square factors, and simultaneously removes every fixed prime from the possible maximal-unit index even beyond the previously proved tiny-height fundamental-unit range. The input for moving coefficients is the named explicit-threshold number-field Subspace Theorem \(\texttt{schmidt_subspace_effective}\) in the [independently comparator-verified Sernau version of the Alpöge–Anonymous–Claude Lean results](https://math.mit.edu/~drew/abc-lean/index.html), Theorems/Subspace.lean, used as in the [moving factorial mirror theorem](factorial-moving-mirror-cubic-effective-index-gap.md). The verification report checks the formal comparator; identification of its formal height and local-norm definitions with the usual mathematical ones is a separate interpretation not independently formalized here. The deductions here are not themselves Lean-formalized. No assertion of fixed-shift squarefree infinitude is made.

## 1. Actual projections and conclusion

Fix \(A_0>0\). On every sufficiently large row \(n\) take **any** actual prime-square factor \(x=p^2\mid 2^n+3\) with \(p\neq2,3\) and \(p\le n^{A_0}\), without fixing the prime across rows or assuming \(p^3\nmid2^n+3\). Put
\[
 F=2^n,\quad y=(F+3)/x,\quad \sigma=(-1)^{n+1},\quad L=y+\sigma x,
 \quad \Delta=L^2-12\sigma=D w^2,\quad K=\mathbb Q(\sqrt D),
\]
with \(D\) squarefree positive, and define
\[
 \lambda=(L+\sqrt\Delta)/2,\quad
 \alpha=\lambda-\sigma x,\quad
 \varepsilon=\lambda^2/3=u^k .
\]
Here \(u>1\) denotes the fundamental unit in the chosen real embedding. These are the earlier actual quadratic projection constructions: the sign is compatible, \(D>1\) and \(D\neq3\) for all sufficiently large polynomial-height labels by the unconditional projection floor, \(\lambda\) is integral of norm \(3\sigma\), \(\varepsilon>1\) is an integral unit of norm one, and \(k\) is odd. Also \(Nu=+1\). Write \(t=v_2(3-\sigma x^2)\in\{1,2\}\) (respectively odd and even \(n\)), and \(N=n-2t\). The oriented split-two ideal in the maximal order \(Q_2\) satisfies
\[
 (\alpha/2^t)=Q_2^N,\qquad
 r=\operatorname{ord}_{\operatorname{Cl}(O_K)}[Q_2]\mid N,\qquad j=N/r .
\]
These facts including exact unit and class order in the natural projection order are established in [the ring-order theorem](dyadic-actual-projection-exact-ring-class-order.md). The maximal-order unit multiplier \(k\) and dyadic class deficit \(j\) need not be one a priori. Prior [primitivity](dyadic-projection-unconditional-primitivity.md) gives \(k=1\) in a much smaller height range, and prior fixed-label saturation excludes fixed deficit primes with \(p\) fixed.

**Theorem.** For every fixed prime \(\ell\), for all sufficiently large \(n\) uniformly over the indicated actual factors \(p^2\),
\[
                 \ell\nmid k,\qquad \ell\nmid j .             \tag{1}
\]
For \(\ell=2\) these conclusions are the prior unconditional results (odd \(k\), and [2-primary class saturation](dyadic-square-class-deficit-prime-saturation.md)). We prove (1) for each fixed odd prime \(\ell\). Consequently on any such moving sequence of actual factors, each of \(k,j\) is either one or has least prime factor tending to infinity. On the additional subrays where \(N=n-2t\) is supported on a fixed finite prime alphabet, the ordinary maximal class order is exactly \(r=N\) eventually, uniformly over all actual polynomial-height square factors. No assertion is made that such a factor exists.

## 2. A moving-radical approximation consequence of the named input

Throughout, \(\ell,A_0\) are fixed. Let \(K'_p=\mathbb Q(2^{1/\ell},3^{1/\ell},p^{1/\ell},\zeta_\ell)\), the splitting field of the three rational radical polynomials. Its degree is bounded by \(\ell^3(\ell-1)\), and \(\log|\operatorname{disc}K'_p|=O_{\ell,A_0}(\log n)\). For example products of the integral generators' powers with bounded exponents span the field, with each conjugate size at most \(n^{O_{\ell,A_0}(1)}\); choose a full independent subset as an integral lattice basis and bound its trace discriminant by the determinant bound. The field discriminant divides this lattice discriminant. All algebraic coefficients below are fixed-degree products, inverses and sums of these radicals and rational numbers of height \(O_{\ell,A_0}(\log n)\).

We use the following consequence. Suppose \(Q=2^{q}\), \(q\asymp n\), and an integer \(T_0\) of size at most \(2^{O(n)}\) satisfies
\[
 T_0=\beta Q+\gamma+O(2^{-\delta n}),\qquad
 \beta,\gamma\in K'_p,\quad h(\beta),h(\gamma)=O_{\ell,A_0}(\log n),
                                                               \tag{2}
\]
where \(\beta\) is irrational on every such row and \(\delta>0\) is fixed. Then (2) is impossible for sufficiently large \(n\).

Indeed use the primitive integer vector \((T_0,Q,1)\), archimedean forms \((x_1-\beta x_2-\gamma x_3,x_2,x_3)\), and coordinate forms at 2. At each infinite place of the normal field \(K'_p\), choose conjugates of the coefficients that map under its embedding to the displayed real values. At every place above 2 use the coordinates. The sum of log norms of these finite places divided by the field degree is bounded; the number of forms in the union of all inventories and their heights (including an initial 1 as in the named theorem) are bounded in number and \(O_{\ell,A_0}(\log n)\) in logarithmic height. The unnormalized product per rational place is
\[
 |T_0-\beta Q-\gamma|\,Q\cdot |T_0|_2 Q^{-1}
 \ll 2^{-\delta n}.
\]
As in the moving factorial Subspace proof, in \(K'_p\) the normalized product is bounded by \(H_{K'_p}^{-3}2^{-[K'_p:\mathbb Q]\delta' n}\) for fixed \(\delta'>0\), where \(H_{K'_p}\) is the field-height of this primitive rational vector. Its logarithmic height divided by the degree is \(\asymp n\) since the vector includes \(Q\). Choose the fixed theorem parameter large enough so that the extra factor supplies its required fixed negative power of \(H_{K'_p}\). The explicit size threshold is a fixed multiple of \(1+O_{\ell,A_0}(\log n)\), strictly smaller than this vector's logarithmic height for large \(n\). The named theorem supplies a nontrivial relation over \(K'_p\) of logarithmic projective height \(O_{\ell,A_0}(\log n)\). Normalize a coefficient to 1, take field traces (at that coefficient the trace is the field degree, nonzero) and clear the bounded-height rational denominators. This gives
\[
 aT_0+bQ+c=0,\qquad a,b,c\in\mathbb Z,\quad
 \max(|a|,|b|,|c|)\le n^{O_{\ell,A_0}(1)},\quad (a,b,c)\ne0 .
\]
Since \(Q\) is exponential in \(n\), \(a\ne0\), as otherwise \(bQ+c=0\) would force both zero. Substituting (2) and dividing by \(Q\) gives
\[
 |\beta+b/a|\le 2^{-\delta'' n}
\]
with some fixed \(\delta''>0\), because \(|\gamma|,|c/a|\) are at most polynomial in \(n\). But an irrational algebraic number of bounded degree and height \(O(\log n)\) cannot be that close to a rational of height \(O(\log n)\): the nonzero difference has bounded degree and height \(O(\log n)\), so the elementary product-formula height bound gives absolute value \(\ge n^{-O_{\ell,A_0}(1)}\). This proves the stated moving approximation consequence.

## 3. Uniform removal of each fixed odd prime from the unit multiplier

Suppose an actual row has \(\ell\mid k\). Put \(v=u^{k/\ell}\) and
\[
 \nu=\lambda/v^{(\ell-1)/2}.
\]
It is integral of norm \(3\sigma\), because \(v\) is an integral unit of norm one; and \(\nu^\ell=3^{(\ell-1)/2}\lambda\) by the relation \(\lambda^2=3v^\ell\). The real value of \(\nu\) is positive. Uniformly for \(x=p^2\le n^{2A_0}\), the large root gives
\[
 \lambda=\frac{F}{x}\bigl(1+O(n^{O_{A_0}(1)}/F)\bigr).
\]
Consequently, taking traces and using the fixed norm of \(\nu\),
\[
 \operatorname{Tr}\nu
  =\left(\frac{3^{(\ell-1)/2}}{x}\right)^{1/\ell}F^{1/\ell}
       +O(2^{-\delta n})
\]
for some fixed \(\delta>0\), uniformly in \(p\). Indeed the relative error in the first term is bounded by a polynomial in \(n\) times \(F^{-1}\), and the other embedding is \(O(n^{O(1)} F^{-1/\ell})\). Fix the residue \(s=n\bmod\ell\) among finitely many possibilities, so the displayed trace is in (2) with \(Q=2^{\lfloor n/\ell\rfloor}\), \(\gamma=0\),
\[
 \beta^\ell=3^{(\ell-1)/2}p^{-2}2^s .
\]
The positive real \(\beta\in K'_p\) is irrational since its \(\ell\)-th power has 3-adic valuation \((\ell-1)/2\) and \(p\neq3\); this is not divisible by \(\ell\). Its height is \(O_{\ell,A_0}(\log n)\). The moving approximation consequence rules out the trace for all sufficiently large rows. Thus \(\ell\nmid k\) uniformly, without requiring full maximal fundamentalness of \(\varepsilon\).

## 4. Uniform removal of each fixed odd prime from the class deficit

Suppose instead that \(\ell\mid j\) at a sufficiently large row, so \(Q_2^{N/\ell}\) is principal with integral generator \(\rho\). Then
\(\alpha/2^t=\pm\rho^\ell u^a\). Since we have proved \(\ell\nmid k\), choose \(b\) with \(bk\equiv a\bmod\ell\), \(|b|\le(\ell-1)/2\), and absorb the unit \(u^{(a-bk)/\ell}\) into \(\rho\); the sign can also be absorbed because \(\ell\) is odd. Thus
\[
               \alpha/2^t=\rho^\ell(\lambda^2/3)^b .           \tag{3}
\]
We must use the moving \(x\) expansions uniformly. From the fixed quadratic norm and \(L=(F+3+\sigma x^2)/x\), with \(x\) polynomial in \(n\), the square-root expansion at infinity gives
\[
\begin{aligned}
 \lambda &= (F/x)(1+(3+\sigma x^2)/F+O(n^{O(1)}/F^2)),\\
 \alpha &= (F/x)(1+3/F+O(n^{O(1)}/F^2)),\\
 \bar\lambda &= (3\sigma x/F)(1-(3+\sigma x^2)/F+O(n^{O(1)}/F^2)),\\
 \bar\alpha &= -\sigma x(1-3/F+O(n^{O(1)}/F^2)).
\end{aligned}
\]
These follow from \(\lambda=L-\sigma 3/L+O(L^{-3})\), then \(\bar\lambda=3\sigma/\lambda\). Constants in \(n^{O(1)}\) are uniform in the given polynomial range. Taking odd real \(\ell\)-th roots in (3) and its conjugate yields
\[
\begin{aligned}
 \rho &= C_1 F^{a_1/\ell}(1+d_1/F+O(n^{O(1)}/F^2)),&
 a_1&=1-2b,& C_1^\ell&=2^{-t}3^b x^{2b-1},\\
 \bar\rho &= C_2 F^{a_2/\ell}(1+d_2/F+O(n^{O(1)}/F^2)),&
 a_2&=2b,& C_2^\ell&=(-\sigma)2^{-t}3^{-b}x^{1-2b},
\end{aligned}
\]
where \(d_1=(3-2b(3+\sigma x^2))/\ell\), \(d_2=-d_1\). All \(C_i,d_i\) are in \(K'_p\) and have logarithmic heights \(O_{\ell,A_0}(\log n)\). This explicitly includes the possible negative conjugate sign because \(\ell\) is odd. The expansions have uniform errors since the finite set of \(b\) is bounded and \(x^2/F\) is exponentially small.

The integers \(a_1,a_2\) sum to 1. Their larger value \(a_*\) is in \([1,\ell]\), the smaller is nonpositive. If \(b=0\), the smaller exponent is zero and contributes \(C_2+O(2^{-\delta n})\) to the integer trace; all other corrections decay. If \(b=-(\ell-1)/2\), the larger exponent is \(\ell\) on the first line, and its first correction contributes \(C_1d_1+O(2^{-\delta n})\); the other line decays. In every other case the smaller exponent is negative and the larger is less than \(\ell\), so all corrections decay. Polynomial factors in \(n\), including the moving \(C_i,d_i\), are absorbed into a smaller fixed positive \(\delta\).

Fix \(b,\sigma,t,s=n\bmod\ell\) among their finitely many possibilities. Then the trace \(T_0=\rho+\bar\rho\) is exactly of the forbidden approximation form (2), with
\[
 Q=2^{a_*\lfloor n/\ell\rfloor},\qquad
 \beta=C_i2^{a_*s/\ell}\quad(i\text{ the larger exponent}),
\]
and \(\gamma=C_2\) in the zero-exponent case, \(C_1d_1\) in the exponent-one case, and 0 otherwise. The leading coefficient is irrational for every such row: if \(b\ne0\), its \(\ell\)-th power has 3-adic valuation \(b\) or \(-b\), nonzero and of absolute value at most \((\ell-1)/2\); if \(b=0\), it has \(p\)-adic valuation \(-2\), not divisible by the odd prime \(\ell\). All coefficient heights are \(O_{\ell,A_0}(\log n)\). Apply the moving approximation consequence, obtaining a contradiction uniformly for large \(n\). This proves (1).

The fixed-prime unit and class-deficit saturation is thus uniform over actual moving prime-square labels of all polynomial heights under the named effective approximation input. The kernel characterization and actual conductors from the prior ring-order theorem continue to hold; this proof does not prove that any such actual \(p^2\) is absent, that either index is bounded, or that the original fixed shift is infinitely often squarefree.



## 5. A uniform subexponential prime-height range

In fact the same fixed-prime saturation holds at all actual square factors \(p^2\mid 2^n+3\) with
\[
                 p\le \exp(\kappa n/\log n)                 \tag{4}
\]
for a sufficiently small effective absolute constant \(\kappa>0\). This includes \(p\le\exp(n^{1-\eta})\) for every fixed \(\eta>0\) eventually. The threshold for excluding each fixed \(\ell\) can still depend on \(\ell\). We justify the extra range rather than assuming that the small-height unconditional primitivity proof already establishes it.

Under (4), \(x=p^2=2^{o(n)}\) and \(x<F^{1/2}\). The elementary projection identities and exact natural-order results apply, with \(t\in\{1,2\}\), \(\lambda\) integral of norm \(3\sigma\), and \(\Delta=L^2-12\sigma\) nonsquare by the fixed-product integer-root argument (or the consecutive-square gap for \(L\to\infty\)). Thus \(D>1\) and \(\varepsilon\) is an integral norm-one unit. We first establish \(D\ne3\) uniformly in (4). Suppose \(K=\mathbb Q(\sqrt3)\). In this fixed field the integral element \(\lambda\) has absolute norm 3. There are only finitely many integral ideals of norm 3; choose positive-at-the-chosen-embedding generators \(\gamma\) for those that are principal and a fixed fundamental positive unit \(v>1\). Then \(\lambda=\gamma v^a\) with \(|a|=O(n)\) since \(\lambda\asymp F/x\) and \(\log x=o(n)\). Its actual projection identity gives
\[
 \lambda p^2=2^n(1+O(p^4/2^n)).
\]
The real logarithmic form
\[
 \Lambda=\log\gamma+a\log v+2\log p-n\log2
\]
is nonzero because equality \(\lambda p^2=2^n\) would give incompatible absolute norms \(3p^4\) and \(2^{2n}\). Its upper absolute bound is \(\exp(-n\log2+o(n))\). The ordinary Matveev lower bound for a nonzero real logarithmic form in bounded-degree algebraic numbers ([primary theorem](https://doi.org/10.1070/IM2000v064n06ABEH000314)) gives
\[
 \log|\Lambda|\ge -C(1+\log p)\log(2n)
\]
with an effective absolute \(C\), since all arguments except \(p\) are from a fixed finite set and the coefficients are \(O(n)\). Choose \(\kappa>0\) small enough so that \(C\kappa<(\log2)/2\) (decreasing it if necessary to account for harmless asymptotic constants). The lower bound then contradicts the preceding upper bound uniformly in (4) for large \(n\). Hence \(D\neq3\). As before an even \(k\) would put \(\sqrt3=\lambda/u^{k/2}\) in the quadratic field, so \(k\) is odd and \(Nu=1\).

The class-deficit prime two proof extends directly as well. In fact the prior proof's only relevant height restriction after \(k\) odd and \(D\ne3\) is \(x=2^{o(n)}\). For clarity, if \(N\) is even and \(2\mid j\), write \(\alpha/2^t=\pm\rho^2u^a\) using the principal \(Q_2^{N/2}\). Negative norm excludes \(\sigma=+1\), and \(\sigma=-1,n=2m\) gives positive generators. The oddness of \(k\) makes the squareclass of \(u\) that of 3. Using the square \(x=p^2\), the trace and norm identity then gives, as in the prior saturation proof,
\[
 (2^m\pm x)^2+3=d_0 W^2,\qquad d_0\in\{1,2,3,6\},\quad W\in\mathbb Z.
\]
The case \(d_0=1\) contradicts consecutive-square gaps. Otherwise this is a fixed-field norm \(-3\) equation, with positive generator equal to \(2^{m+1}(1+O(x/2^m))\) at the larger real embedding. Factoring its principal ideal of norm 3 gives a fixed finite generator \(\gamma_0\) times a fixed fundamental unit \(v_0\) to an exponent \(O(m)\). The nonzero form \((m+1)\log 2-\log\gamma_0-a_0\log v_0\) is exponentially small since \(x=2^{o(m)}\), contradicting the fixed-argument logarithmic bound. Nonzero follows from the negative norm on the field side. This excludes a factor 2 in \(j\) exactly as before.

Finally consider any fixed odd prime \(\ell\). The proofs of §§2–4 have the following direct uniform replacement of their height estimates. All coefficients from the radicals \(2^{1/\ell},3^{1/\ell},p^{1/\ell}\) and the finitely many rational expansions involving \(x=p^2\) now have logarithmic heights \(O_\ell(1+\log p)=O_\ell(n/\log n)=o(n)\), and the splitting field discriminant bound is of the same order by the integral monomial lattice argument. All bounds that previously were polynomial in \(n\) in the Laurent expansions and their uniform errors are now \(\exp(O_\ell(1+\log p))=\exp(o(n))\); since the underlying powers \(F^{a/\ell}\) and \(F^{-1}\) have fixed exponents, every error asserted to decay exponentially still decays at some fixed positive exponential rate after absorbing these subexponential factors. Every leading coefficient's irrationality proof is unchanged. In the moving approximation lemma the named theorem threshold is now \(o(n)\), whereas the primitive vector logarithmic height divided by its bounded field degree is \(\asymp n\) because it contains \(Q\) and 1. It therefore supplies a rational integral relation whose coefficients are \(\exp(O_\ell(1+\log p))=\exp(o(n))\). The final Liouville separation lower bound for the nonzero irrational-rational difference is \(\exp(-O_\ell(1+\log p))=\exp(-o(n))\), still contradicting the negative fixed exponential approximation. Thus every step of the fixed-prime unit-multiplier and class-deficit exclusions holds uniformly in (4).

In particular the same exact ordinary maximal class order \(r=N=n-2t\) holds eventually on smooth-\(N\) subrays, i.e. when \(N\) is supported on a prescribed fixed finite prime menu, at all the actual square projections (4). The order and maximal field in this statement are moving with the chosen actual owner. This stronger height range does not by itself show that an actual owner cannot exist, or handle a multiplier or defect whose least prime factor grows with \(n\).
