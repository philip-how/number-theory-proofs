# Independent quadratic fields with small owner-ideal orders from exact square divisors

AI-assisted proof note, 22 December 2026. The independent field construction is unconditional. Extra field-size and unit-size estimates use the named externally checked abc inequalities. This is a necessary structure of actual exact repeated factors, not an elimination of them.

Fix \(s\in\{1,-1\}\) and a positive integer \(F\). Let \(p^e\parallel F+s\) be an actual exact prime-power divisor with \(e\ge2\), \(x=p^e\), \(Q=(F+s)/x\) a \(p\)-unit. Assume \(Q\to\infty\). For integers \(k\ge1\) with \(e(k-1)\) even, and \(\sigma\in\{-1,1\}\), define
\[
       L_{k,\sigma}=Q+\sigma p^{ek},\quad
       \tau_{k,\sigma}=\sigma s\,p^{e(k-1)},\quad
       \Delta_{k,\sigma}=L_{k,\sigma}^2-4\tau_{k,\sigma},\quad
       \lambda_{k,\sigma}=(L_{k,\sigma}+\sqrt{\Delta_{k,\sigma}})/2.
\]
Thus \(k=1\) recovers the two ordinary projection units in [the projection-field proof](actual-square-owner-projection-class-orders.md).

**Theorem.** There is a sufficiently small absolute \(c_0>0\) such that for
\[
         K=\left\lfloor c_0\sqrt{\log Q/(e\log p)}\right\rfloor
\]
with \(K\ge1\), all the squareclasses of \(\Delta_{k,\sigma}\), \(1\le k\le K,\ e(k-1)\) even, both signs, are independent in \(\mathbb Q^\times/\mathbb Q^{\times2}\) for sufficiently large \(Q\). In particular the fields are pairwise distinct, and their compositum has degree \(2^J\), where \(J=2K\) for even \(e\), and \(J=2\lceil K/2\rceil\) for odd \(e\). In every \(k\ge2\) field, \(p\) splits and the class order of either prime above \(p\) divides \(e(k-1)\).

For polynomial-height exact-depth-two factorial owners, \(K\gg\sqrt n\). More generally whenever \(e\log p=o(\log F)\), the number of fields tends to infinity; under checked rational abc this condition holds uniformly for actual exterior repeated factors of shifted factorials and fixed-base powers. The claim concerns actual exact depth, so that \(Q\) must be a \(p\)-unit.

## 1. Independent squareclasses by an integer polynomial gap

For a nonempty subset of the labels having size \(m\le2K\), form
\[
     P(T)=\prod_{(k,\sigma)}
                    ((T+\sigma p^{ek})^2-4\sigma s\,p^{e(k-1)}).
\]
This is monic of degree \(2m\), squarefree over \(\mathbb C\): each pair of roots lies within radius \(2p^{e(k-1)/2}\) of the center \(-\sigma p^{ek}\), with two distinct roots. The different centers' neighborhoods are disjoint for \(p\ge2,e\ge2\). Let \(S(T)\) be the degree-\(m\) polynomial part of the Laurent series of \(\sqrt{P(T)}\) at infinity with leading term \(T^m\). Its coefficients have common denominator dividing \(4^m\), by the binomial expansion of the square root of a monic polynomial. They have height at most \(\exp(O(m(eK\log p+\log(2m))))\): the roots have absolute value \(O(p^{eK})\), and the power series in \(T^{-1}\) has bounded absolute value on a circle of radius a sufficiently small constant times \(1/(mp^{eK})\). The Cauchy coefficient bound gives the stated estimate. Therefore \(R(T)=P(T)-S(T)^2\) is a nonzero polynomial of degree at most \(m-1\), coefficient denominator dividing \(16^m\), with the same type of height bound. It is nonzero because \(P\) is squarefree and nonconstant.

For the stated small choice of \(c_0\), this entire coefficient and denominator bound is much smaller than \(Q\): \(m(eK\log p+\log(2m))\ll c_0^2\log Q\) after enlarging the absolute bound, since \(e\log p\ge2\log2\) and \(m\le2K\). The root bound gives \(R(Q)\ne0\). Also \(P(Q)>0\), \(S(Q)>0\), both leading-term approximations valid here. Hence
\[
         0<\left|\sqrt{P(Q)}-S(Q)\right|
                  =\frac{|R(Q)|}{\sqrt{P(Q)}+S(Q)}
                  <4^{-m}
\]
for sufficiently large \(Q\). If \(P(Q)\) were an integer square, its square root and the rational \(S(Q)\) would differ by a nonzero rational of denominator dividing \(4^m\), impossible. Thus no nonempty product of the radicands is square, proving independence.

## 2. Small ideal orders at the actual owner

For any allowed \(k\) the trace \(L_{k,\sigma}\) is a \(p\)-unit and the norm of \(\lambda_{k,\sigma}\) equals \(\tau_{k,\sigma}\). For \(k\ge2\), the monic quadratic has two distinct roots modulo \(p\), one zero and one a unit. Therefore \(p\) splits (the discriminant is a unit square modulo \(p\), including at \(p=2\) by the odd trace and simple roots). The two valuations of the algebraic integer are \(e(k-1)\) and zero. Its principal ideal is exactly \(P_p^{e(k-1)}\) for one oriented prime above \(p\), so the class order divides \(e(k-1)\).

There is also a simpler direct distinctness argument at larger \(K\) without the independence claim. Suppose \(p^{2eK}=o(Q)\). When two transforms with \(k_1\le k_2\), \(k_1,k_2\ge2\), had the same real quadratic field and same orientation at \(p\), their ratio \(Z=\lambda_{k_2,\sigma_2}/\lambda_{k_1,\sigma_1}\) would be integral, with norm \(M=\sigma_2\sigma_1 p^{e(k_2-k_1)}\) and real value \(Z=1+O(p^{eK}/Q)\). Thus its trace differs from \(1+M\) by \(O(p^{2eK}/Q)=o(1)\). Being integral, the trace equals \(1+M\), making \(Z\) a rational root of \(T^2-(1+M)T+M\). The norm of a rational is its square, so \(M=1\) and \(Z=1\). Equality of trace and norm then forces identical labels. A field can therefore occur at most twice in this larger range (one label per orientation). The degree conclusion above uses the stronger polynomial-gap argument.

## 3. Field size and fundamental-unit consequences with checked abc

Suppose \(\log\operatorname{rad}(F)=o(\log F)\) and use the [checked rational and fixed-field abc statements](https://math.mit.edu/~drew/abc-lean/) as in the projection-field proof. The actual repeated-factor condition implies \(e\log p=o(\log F)\): the radical of \(F+s\) is at most \((F+s)/p^{e-1}\), and \(e/(e-1)\le2\). In the independent range of §1 we therefore have uniformly \(ek\log p=o(\log F)\). Let \(D_{k,\sigma}=\operatorname{sf}(\Delta_{k,\sigma})\). Taking \(r^2=\sigma s\), \(r=1\) or \(i\), there is an exact identity
\[
      p^e\bigl(L_{k,\sigma}\pm2p^{e(k-1)/2}r\bigr)
                     =F+\sigma(p^{e(k+1)/2}\pm\sigma r)^2 .
\]
The two sides of the near-square are in \(\mathbb Q\) or the fixed Gaussian field, with the added square and all the coefficients other than \(F,Q\) of logarithmic size \(o(\log F)\). As in the earlier projection proof, fixed-field abc applied separately to the two rational factors or to the Gaussian factor yields
\(\operatorname{rad}(\Delta_{k,\sigma})=F^{2-o(1)}\). In the Gaussian case ramification or conjugate overlap away from primes dividing \(2p\) is impossible by the imaginary coefficient; their bounded additional radical log cost is \(O(\log p)\). In the rational case the gcd of the two factors divides \(4p^{e(k-1)/2}\), with log size \(o(\log F)\). Since \(\Delta_{k,\sigma}=F^{2-o(1)}\) by its size, the squarefree parameter satisfies
\[
                            D_{k,\sigma}=F^{2-o(1)}.
\]
Let \(\varepsilon_{k,\sigma}>1\) be the positive fundamental unit of this field. When \(k\ge2\), the principal generator \(\lambda_{k,\sigma}\) of the primitive ideal of norm \(p^{e(k-1)}\) can be balanced by powers of \(\varepsilon_{k,\sigma}\). Its nonrational conjugate difference must then still be at least \(\sqrt{D_{k,\sigma}}\), giving
\[
         D_{k,\sigma}\le4p^{e(k-1)}\varepsilon_{k,\sigma},
                   \qquad \varepsilon_{k,\sigma}\ge F^{2-o(1)} .
\]
In contrast, the two \(k=1\) fields have fundamental units of size \(F^{1-o(1)}\), and have owner-prime class order at least \((1-o(1))\log F/\log p\) whenever \(p\) splits there, by the same balancing principle. Thus an actual exact repeated factor gives a growing bank of independent very large discriminant fields, with controlled small orders of its oriented ideal in the new fields, and a pronounced change of unit size from the original two projection fields.

The argument still allows isolated square owners, which need not contradict these ideal-class conditions.


### Norm back to the smooth backbone and a regulator penalty for smaller class orders

For \(k\ge2\), let \(P\) denote the oriented prime above the actual owner \(p\), \(a=e(k-1)\). Then
\[
                   Z=1-\sigma p^{ek}/\lambda_{k,\sigma}
\]
is an algebraic integer of norm \(-sF\). Indeed \(\lambda-\sigma p^{ek}\) has the same \(P\)-valuation as \(\lambda\) because \(ek>a\), and norm \(-\sigma p^a F\) by the trace equation. Division by \(\lambda\) preserves integrality at every finite place, and its norm is \(-sF\). At the positive real embedding \(Z=1+o(1)\); its other embedding is then asymptotic to \(-sF\). This supplies the smooth-backbone norm relation in each new field, distinct from the two original projection fields.

In the size regime of §3, let \(r\mid a\) be the exact ordinary class order of \(P\) and put \(m=a/r\). For fixed \(m\), the regulator has the stronger estimate
\[
                     \log\varepsilon_{k,\sigma}
                            \ge(m+1-o(1))\log F.
\]
To see this, choose a generator \(\gamma\) of \(P^r\) and write \(\lambda=\pm\gamma^m\varepsilon^j\), changing \(\gamma\) by a unit to make \(0\le j<m\). Every \(\gamma^u\varepsilon^v\) with \(1\le u<m\) generates a nonrational primitive ideal of norm \(p^{ru}=F^{o(1)}\), so its conjugate difference of size at least \(\sqrt D\) gives \(\big|\log|\gamma^u\varepsilon^v|\big|\ge(1-o(1))\log F\). If \(\gcd(j,m)>1\), choose \(u=m/\gcd(j,m)<m\), \(v=uj/m\). Its logarithmic absolute value is \((u/m)\log\lambda\le\frac12\log F+o(\log F)\), impossible. Thus \(\gcd(j,m)=1\). For \(m>1\), choose \(1\le u<m\) inverse to \(j\bmod m\), \(v=(uj-1)/m\). Its log is
\[
            \frac{u\log\lambda-\log\varepsilon}{m}.
\]
For fixed \(m\) this cannot be positive and of size at least \((1-o(1))\log F\). The negative case forces \(\log\varepsilon\ge(m+u-o(1))\log F\) as claimed. For \(m=1\) use the original balancing bound. This argument does not assert the same strengthened coefficient uniformly for unbounded \(m\).


### Exact order two for a nonresidue cofactor (plus shift)

Suppose \(e\) is even, \(s=\sigma=1\), the actual \(p\) is odd, \(v_2(F)\to\infty\) (e.g. factorial or dyadic backbones), and \((Q/p)=-1\). Then every transformed field of §3 with \(k\ge2\) has **even** class order of its oriented prime above \(p\). In particular, for exact depth \(e=2\) and \(k=2\), this order is exactly two.

Indeed the norm of \(\lambda=\lambda_{k,+}\) is \(p^{e(k-1)}\), a square. It is not a square in its quadratic field: a square root there would be integral, with norm \(\pm p^{e(k-1)/2}\); the trace formula for its square would make \(L_{k,+}+2p^{e(k-1)/2}\) or \(L_{k,+}-2p^{e(k-1)/2}\) an integer square. Each of these integers instead has radical \(F^{1-o(1)}\) by the two separate rational applications of abc in §3. The square case would give radical at most \(F^{1/2+o(1)}\), impossible.

The quadratic extension by \(\sqrt\lambda\) is thus nontrivial. It is unramified at all odd finite primes: the valuations of \(\lambda\) are zero except at the chosen prime above \(p\), where the valuation \(e(k-1)\) is even, and odd local residue characteristic makes the square root of a local unit unramified or split. At 2, the identity
\[
      (\lambda-p^{ek})(\bar\lambda-p^{ek})=-p^{e(k-1)}F
\]
makes one conjugate locally close to the rational square \(p^{ek}\) when \(ek\) is even, or more generally when \(p^{ek}\) is a square in the local field. In the present exact-even-depth application \(e\) is even, so this always holds. The norm is a rational square, so the other conjugate is square locally as well. Both real embeddings are positive. Hence for even \(e\) the extension is everywhere unramified (the even-depth hypothesis is used here).

At the two primes above \(p\), the unit residues of \(\lambda\) after stripping the even valuation are \(Q\) and \(1/Q\). Our nonresidue hypothesis makes their Frobenius in this quadratic extension nontrivial. Global class reciprocity for an everywhere-unramified quadratic extension then makes the class order even, while §2 bounds it by \(e(k-1)\). This proves the claim for even \(e\), and gives exact order two in the stated depth-two case. No corresponding nonsquarefree conclusion for a generic unrestricted cofactor follows.
