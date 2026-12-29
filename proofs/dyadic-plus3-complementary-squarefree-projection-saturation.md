# Fixed-prime saturation for actual squarefree +3 projections and near-root singleton complements

AI-assisted partial theorem. This extends the [moving actual square-projection theorem](dyadic-plus3-moving-square-projection-fixed-prime-saturation.md) to small **squarefree** actual factors, in both parities (including the even class-deficit prime 2). In particular it applies on the previously untreated complementary near-root regime of a true singleton square owner. The moving-coefficient input is the same named explicit-threshold \(\texttt{schmidt_subspace_effective}\) in the [independently comparator-verified Sernau Lean results](https://math.mit.edu/~drew/abc-lean/index.html), Theorems/Subspace.lean. The verification report checks the formal comparator; identification of its formal height and local-norm definitions with usual mathematical ones is a separate interpretation not independently formalized here. This deduction is not itself Lean-formalized. No fixed-shift squarefree conclusion is inferred.

## 1. Actual complementary projection

Fix a sufficiently small effective absolute constant \(\kappa>0\). Let \(F=2^n\), and suppose \(x>1\) is an actual squarefree divisor of \(F+3\), with
\[
                        x\le \exp(\kappa n/\log n).            \tag{1}
\]
It is coprime to 6. Put \(y=(F+3)/x,\sigma=(-1)^{n+1}, L=y+\sigma x, \Delta=L^2-12\sigma=Dw^2,\ K=\mathbb Q(\sqrt D)\), and
\[
 \lambda=(L+\sqrt\Delta)/2,\quad \alpha=\lambda-\sigma x,
 \quad \varepsilon=\lambda^2/3=u^k,\quad t=v_2(3-\sigma x^2),
 \quad N=n-2t .
\]
Here \(u>1\) is the positive fundamental unit, \(t=1\) for \(n\) odd and \(2\) for \(n\) even. The [natural projection-order theorem](dyadic-actual-projection-exact-ring-class-order.md) gives \(\lambda\) integral of norm \(3\sigma\), \(\alpha\) of norm \(-\sigma F\), \(\varepsilon\) integral of norm 1, and \(\alpha/2^t\) with principal ideal \(Q_2^N\), where \(Q_2\) is one oriented prime above the split rational prime 2. In the natural order the class order is exactly \(N\). In the maximal order write \(r=\operatorname{ord}[Q_2]\mid N\) and \(j=N/r\). We establish:

**Theorem.** For each fixed prime \(\ell\), eventually and uniformly over all actual squarefree factors (1),
\[
                            \ell\nmid k,\qquad \ell\nmid j.   \tag{2}
\]
In particular, for a true singleton \(2^n+3=p^2T\) with \(T\) squarefree, take \(x=T\) whenever (1) holds. For \(n\ge3\), \(T\equiv3\bmod8\), so \(T>1\). This is the projection attached to a **near-root large owner** \(p=\sqrt{(2^n+3)/T}\), even though the small projection factor is not itself a square. On smooth-\(N\) subrays (fixed support of the rational prime divisors of \(n-2t\)), the maximal-order ordinary class order of this projection is exactly \(N\) eventually, uniformly in the indicated range. No restriction of \(p\) to polynomial height is used in this application.

## 2. Moving radical approximation and the unit multiplier

We will use the moving approximation consequence proved in §2 of the cited moving square-projection theorem, with the following straightforward generalization of its field. For fixed prime \(\ell\) and moving \(x\) as in (1), take the normal field
\[
 E_x=\mathbb Q(2^{1/\ell},3^{1/\ell},x^{1/\ell},\zeta_\ell).
\]
Its degree is bounded in terms of \(\ell\) alone and its log discriminant is \(O_\ell(1+\log x)=o(n)\): products of bounded powers of the integral generators span the field, and an independent full subset is an integral lattice of bounded conjugate heights \(\exp(O_\ell(1+\log x))\), whose discriminant bounds the field discriminant. The same holds for the quadratic field \(\mathbb Q(\sqrt{d_0 x})\) with any fixed \(d_0\in\{1,2,3,6\}\). Consequently in either normal field it is impossible for all sufficiently large rows to have the approximate integer identity
\[
 T_0=\beta Q+\gamma+O(2^{-\delta n}),\quad
 Q=2^{q},\ q\asymp n,\quad \beta\text{ irrational},\quad
 h(\beta),h(\gamma)=o(n),
\tag{3}
\]
for fixed \(\delta>0\) and the particular moving radical coefficients of heights \(O_\ell(1+\log x)\) used below. Indeed use primitive vector \((T_0,Q,1)\), first infinite form \(T_0-\beta Q-\gamma\) and remaining coordinates \(Q,1\), 2-adic coordinate forms. At each infinite place of the normal field choose the conjugate coefficient form giving those same real coefficients under the chosen embedding. The product of absolute values over the two rational places before field normalization is at most \(O(2^{-\delta n})\), since \(Q\) is a power of 2. As in the cited effective proof the field-normalized product has the required extra fixed negative power of its height, with theorem threshold \(O_\ell(1+\log x)=o(n)\) while vector logarithmic height divided by field degree is \(\asymp n\). Bounded-height hyperplane, normalization of one coefficient to 1 and field trace give a nonzero rational relation \(aT_0+bQ+c=0\) with integer coefficients \(\exp(O_\ell(1+\log x))=\exp(o(n))\). Thus \(a\ne0\) for large \(n\). On dividing by \(aQ\) one finds the irrational \(\beta\) exponentially close to \(-b/a\), whose height is \(o(n)\); bounded-degree elementary Liouville separation \(|\beta+b/a|\ge\exp(-o(n))\) contradicts (3). This repeats the previous named effective argument and uses no variable-degree theorem.

First \(D>1\) since \(\Delta\) is nonsquare for large \(L\) by the fixed difference from the neighboring square. Also \(D\ne3\) uniformly in (1). If \(K=\mathbb Q(\sqrt3)\), finitely many principal ideals of absolute norm 3 in this fixed field yield \(\lambda=\gamma_0 v^a\), where \(\gamma_0>0\) is from a fixed finite set, \(v>1\) a fixed positive field unit and \(|a|=O(n)\). Since \(\lambda x=F(1+O(x^2/F))\), the form
\[
 \log\gamma_0+a\log v+\log x-n\log2
\]
is of magnitude \(\exp(-n\log2+o(n))\). It is nonzero because equality \(\lambda x=F\) would give incompatible absolute norms \(3x^2\) and \(F^2\). The ordinary real Matveev bound ([primary](https://doi.org/10.1070/IM2000v064n06ABEH000314)) gives log absolute value at least \(-C(1+\log x)\log(2n)\). Choosing \(\kappa\) sufficiently small for this absolute fixed-field constant excludes the case \(D=3\). Consequently \(k\) is odd, since a square root of \(\lambda^2/3\) in \(K\) would otherwise give \(\sqrt3\in K\). As \(\varepsilon\) has norm one, \(Nu=+1\).

For odd fixed \(\ell\mid k\) the argument of §3 of the cited moving-square theorem goes through with \(x\) in place of \(p^2\). With \(v=u^{k/\ell}\), \(\nu=\lambda/v^{(\ell-1)/2}\) is integral of norm \(3\sigma\), and \(\nu^\ell=3^{(\ell-1)/2}\lambda\); its real value is positive. Since \(\lambda=(F/x)(1+O(x^2/F))\), the other real embedding of \(\nu\) is exponentially small, and
\[
 \operatorname{Tr}\nu
   =\left(3^{(\ell-1)/2}/x\right)^{1/\ell}F^{1/\ell}
         +O(2^{-\delta n})
\]
uniformly in (1) for a fixed \(\delta>0\). On a fixed residue class \(n=s_0\bmod\ell\), this is (3) with \(Q=2^{\lfloor n/\ell\rfloor}\), \(\gamma=0\), \(\beta^\ell=3^{(\ell-1)/2}2^{s_0}/x\) irrational by its 3-adic valuation \((\ell-1)/2\), since \(3\nmid x\). The lemma excludes it. Thus all fixed primes are eventually absent in the multiplier \(k\).

## 3. Odd class-deficit primes

For fixed odd \(\ell\mid j\), choose an integral generator \(\rho\) of \(Q_2^{N/\ell}\). Since \(\ell\nmid k\) by Section 2, one can adjust this generator by a power of \(u\) and a sign to obtain
\[
                   \alpha/2^t=\rho^\ell\varepsilon^b,\qquad
                        |b|\le(\ell-1)/2 .
\]
The same uniform Laurent calculation as in §4 of the cited moving-square theorem gives
\[
\begin{aligned}
 \rho &= C_1 F^{(1-2b)/\ell}
                (1+d_1/F+O(\exp(o(n))/F^2)),\\
 \bar\rho &= C_2 F^{2b/\ell}
                (1-d_1/F+O(\exp(o(n))/F^2)),\\
 C_1^\ell &=2^{-t}3^b x^{2b-1},\qquad
 C_2^\ell=(-\sigma)2^{-t}3^{-b}x^{1-2b},\\
 d_1&=(3-2b(3+\sigma x^2))/\ell .
\end{aligned}
\]
The coefficients and all uniform error multipliers have size \(\exp(O_\ell(1+\log x))=\exp(o(n))\) under (1). The integer trace therefore has exactly the form (3), with growing exponent \(a_*=\max(1-2b,2b)\in[1,\ell]\), \(Q=2^{a_*\lfloor n/\ell\rfloor}\), and fixed-residue leading coefficient \(\beta=C_i2^{a_*s_0/\ell}\), for the dominating embedding. Its constant correction \(\gamma\) is \(C_2\) if \(b=0\), \(C_1 d_1\) if \(b=-(\ell-1)/2\), and zero otherwise; all remaining errors decay exponentially despite the moving subpower-height coefficients. For \(b\ne0\) the leading coefficient is irrational by its \(\ell\)-th power's 3-adic valuation \(\pm b\not\equiv0\bmod\ell\). For \(b=0\), the leading coefficient has \(\ell\)-th power \(2^{s_0-t}/x\); since \(x>1\) is squarefree odd coprime to3, at any prime of \(x\) the valuation is \(-1\), not divisible by \(\ell\). Hence the leading coefficient is irrational in this formerly nonsquare-label case also. The moving approximation lemma gives a contradiction uniformly. This eliminates all fixed odd deficit primes.

## 4. Even class deficit for a squarefree rather than square projection factor

If \(N\) is odd the deficit \(j\) is odd automatically. Let \(N\) be even, so \(n=2m\) and \(\sigma=-1\), and suppose \(2\mid j\). Choose an integral generator \(\rho\) of \(Q_2^{N/2}\). Then \(\alpha/2^t=\pm \rho^2 u^a\) for an integer \(a\). The two real values of \(\alpha=\lambda+x\) are positive for large \(n\) (the conjugate is \(x-3/\lambda>0\)); \(u\) has positive norm and positive real value, so the sign is positive. Since \(k\) is odd, the squareclass of \(u\) coincides with that of \(\varepsilon=\lambda^2/3\), i.e. that of 3. Thus there is \(\xi\in K^\times\) and a \(d_0\in\{1,2,3,6\}\) such that \(\alpha=d_0\xi^2\) (in fact \(t=2\) permits restricting \(d_0\) further, not needed). As \(N_{K/\mathbb Q}\alpha=F=2^{2m}\) and \(\operatorname{Tr}\alpha=y+x\), taking trace and norm gives
\[
 d_0(\operatorname{Tr}\xi)^2=\operatorname{Tr}\alpha+2d_0N_{K/\mathbb Q}\xi
                         =y+x\ \pm 2^{m+1}.
\]
Multiplying by \(x\) and using \(x y=F+3\) gives the exact equation
\[
 (2^m\pm x)^2+3=d_0x W^2,\qquad W=\operatorname{Tr}\xi\in\mathbb Q.
\tag{4}
\]
Here it is crucial that \(x\) is squarefree and coprime to 6. Hence \(d_0x\) is squarefree, so if \(W=a/b\) in lowest terms then \(b^2\mid d_0x\), forcing \(W\in\mathbb Z\). Take \(|W|\). Because \(x=2^{o(n)}\), both signs give \(Z=2^m\pm x>0\) for large \(n\). Taking the positive square root of (4) therefore gives
\[
 |W|=\frac{2^m}{\sqrt{d_0x}}\ \pm\sqrt{\frac{x}{d_0}}
                   +O(2^{-m}).
\]
This is the moving approximation (3) in the normal quadratic field \(\mathbb Q(\sqrt{d_0x})\), with dyadic \(Q=2^m\), leading irrational coefficient \(1/\sqrt{d_0x}\) since \(d_0x>1\) is squarefree, and both coefficient heights \(O(\log x)=o(n)\). The moving lemma rules it out. This proves the even prime saturation also for the squarefree small factor, a situation not covered by the previous fixed-field argument for a small **square** factor.

The conclusion (2) and its smooth-\(N\) consequence follow for both parities. In the application \(x=T\) is the actual small squarefree complement of a huge singleton square owner \(p\); the field and the class are attached to that actual factorization. No generic contradiction to that factorization follows from (2) alone.



## 5. Classical exclusion of the 2-deficit at a true huge-owner singleton

When the complementary projection is that of a true singleton \(2^n+3=p^2x\) with squarefree \(x\) as in (1), the exclusion of 2 from the maximal class deficit admits a separate **classical** proof, not using the named effective Subspace Theorem. It uses the fact that the large complementary factor is a square. For odd \(n\) it is automatic because \(N=n-2t\) is odd. For even \(n=2m\), keep \(X=2^m\), \(F=X^2\), and suppose \(2\mid j\) as in Section 4. Its trace-norm consequence (4) becomes
\[
                  d_0 W^2=p^2+x+s\,2X,\qquad s\in\{-1,1\}.
\tag{5}
\]
The derivation of (4), including integrality of \(W\), used no named approximation theorem. Nor did the exclusion of \(D=3\) and hence oddness of \(k\) in Section 2; those used the ordinary logarithmic-form bound.

Since \(x\equiv3\bmod8\), the left side of (4) before the division by \(x\) is \(4\bmod8\). More explicitly \(d_0 xW^2\equiv4\bmod8\) because \((X\pm x)^2+3\equiv4\bmod8\). If \(d_0\) is 2 or 6, then \(d_0xW^2\bmod8\) is either zero or respectively 6 or 2, never 4. Thus \(d_0\in\{1,3\}\).

Take \(W\ge0\). For either remaining \(d_0\), (5) implies the exact fixed-discriminant norm identity
\[
 (p^2+sX+pW\sqrt{d_0})(p^2+sX-pW\sqrt{d_0})=-3
\tag{6}
\]
because \((p^2+sX)^2-d_0 p^2W^2=X^2-p^2x=-3\). When \(d_0=1\), the two factors are integers of product \(-3\) and cannot have sum \(2(p^2+sX)\to\infty\). When \(d_0=3\), let \(g=p^2+sX+pW\sqrt3\) in the fixed field \(\mathbb Q(\sqrt3)\). It is integral and has norm \(-3\). Since \(p^2=(F+3)/x\gg X\) by (1), its large real value is
\[
 g=2p^2(1+O(x/X))=(2F/x)(1+O(x/X)).
\]
This follows also from \(p\sqrt3 W=p\sqrt{p^2+x+s2X}=p^2(1+O(x/X))\) using (5). There are finitely many principal integral ideals of norm 3 in the fixed field. Choose positive-at-the-embedding generators \(\gamma_0\) of these and a fixed positive fundamental field unit \(v>1\). Then \(g=\gamma_0v^a\) with \(|a|=O(n)\). The nonzero log form
\[
 \log\gamma_0+a\log v+\log x-(n+1)\log2
\]
has absolute value \(O(x/X)=\exp(-\tfrac12 n\log2+o(n))\); nonvanishing follows by absolute norms, since \(g x=2F\) would imply \(3x^2=4F^2\). The classical Matveev bound in this fixed field gives log absolute value at least \(-C(1+\log x)\log(2n)\). Decrease the small effective constant \(\kappa\) in (1) so that \(C\kappa<(\log2)/4\); then this is incompatible with the preceding upper bound uniformly at large \(n\).

Thus at every actual singleton with the small squarefree complement (1), the maximal class order of the complementary projection has **full 2-primary part**, unconditionally by fixed number field arithmetic and classical linear forms in logarithms. The other prime components still use the named effective moving Subspace input in this note. Neither result prohibits the actual singleton itself.



## 6. Qualification: the shared effective approximation input already excludes this near-root singleton sector

The structural complementary theorem is nonvacuous for arbitrary small squarefree **divisors** of an actual row (whose remaining cofactor need not be a square). For the specific singleton application \(2^n+3=p^2T\), however, the same named effective Subspace input used in §§2–4 already excludes the indicated small squarefree **parity kernel**. This distinction matters.

Indeed more generally write \(2^n+3=z^2T\), \(T\) positive squarefree, \(n=2m+v\), \(v=0\) or 1. Always \(T\equiv3\bmod8\) for \(n\ge3\), so \(T\ge3\) odd. If \(\log T=o(n)\) along any proposed infinite sequence, the exact equation gives
\[
 z=\sqrt{2^v/T}\,2^m+O(2^{-m}/\sqrt T).
\]
This is exactly the forbidden moving approximation of §2, with integer \(z\), \(Q=2^m\), irrational \(\beta=\sqrt{2^v/T}\), constant term zero and exponentially small error. The normal field may be taken to be \(\mathbb Q(\sqrt2,\sqrt T)\), of bounded degree and log discriminant \(O(\log T)=o(n)\); the coefficient height is \(O(\log T)\). The same effective threshold, rational relation via traces, and bounded-degree Liouville argument therefore apply without change (the moving-approximation proof requires only these sublinear height and discriminant bounds, not the specific upper bound (1) if they are available directly). Thus the named effective Subspace input rules out every such sequence, in particular all singleton complements satisfying (1) eventually.

This direct argument agrees with the earlier, more general [effective Ridout power-free kernel theorem near smooth backbones](effective-ridout-smooth-backbone-powerfree-kernels.md), which already implies \(T\ge F^\eta\) for some effective \(\eta>0\) at all sufficiently large \(n\) on applying its theorem with \(N=F=2^n,d=2,s=3\). That theorem uses the separately named effective Ridout input and gives the uniform quantitative positive exponent; we do not claim a new quantitative exponent here. The checked effective rational abc input, used elsewhere, gives still stronger square-part height restrictions.

Accordingly §§1–4 on complementary near-root **singleton** labels should not be interpreted as a separate strengthening of singleton existence constraints under the same named approximation hypotheses: that specific joint regime is already empty eventually. Section 5 is an independent classical argument for the 2-part, without either of those named effective approximation inputs. The structural projection-order assertions for general small squarefree divisors also remain separate. No claim of exclusion of all high or arbitrary square owners, or of squarefree infinitude for \(2^n+3\), is made.
