# Quadratic-size simple primitive primes for complex Lehmer pairs

Let \((\alpha,\beta)\) be a Lehmer pair: \(S=(\alpha+\beta)^2\) and \(Q=\alpha\beta\) are nonzero coprime rational integers, and \(\gamma=\alpha/\beta\) is not a root of unity. This note treats the case where the entries cannot both be made real by a common multiplication by \(i\) or \(-i\). Together with the [real-pair result](real-lehmer-simple-primitive-primes.md), it covers all Lehmer pairs in this definition.

Write \(B_m=\Phi_m(\alpha,\beta)\) for the homogeneous cyclotomic value, where \(m>2\). It is a nonzero rational integer: the homogeneous polynomial is symmetric of even degree and conjugates of the two entries differ by swapping or simultaneous negation. Put \(h=\log\max(|\alpha|,|\beta|)\) and \(S_m^*\) for the sum of \(\log p\) over primitive rational primes occurring exactly once in \(B_m\). Here primitive means that the residue of \(\alpha/\beta\) at a prime above \(p\) has order \(m\), with \(p\nmid Q\). In the large-index theorem the primes can be restricted further to unramified primes \(p\ge7\) for the ratio field.

**Theorem.** Uniformly over complex Lehmer pairs,
\[
 S_m^*\ge
 \left(\Gamma-O\!\left(\frac1{\log m}\right)\right)\varphi(m)h,
 \qquad
 \Gamma=1-\frac{1}{12(1-\sqrt{13}/4)}
       =0.15493874717\ldots .
 \tag{1}
\]
In particular, for an absolute effective threshold on \(m\), each pair has a simple primitive prime \(p>c\varphi(m)^2h\) for any fixed \(0<c<\Gamma/8\). The theorem gives an effective absolute quadratic bound for the largest prime factor when using \(P(1)=1\); it does not assert an actual prime at every small index (for example \(S=1,Q=2\) gives \(\Phi_3(\alpha,\beta)=-1\)). None of this implies the squarefreeness of a cyclotomic value or resolves either remaining fixed-shift case of Erdős #1102.

This argument adapts Theorem 3.5 and the proofs of Lemmas 15.8–15.12 of the December 14 [Erdős–Mollin–Walsh spectral-height preprint](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/The-Erdos-Mollin-Walsh-conjecture-and-gaps-in-powerful-progressions-December-14-2026/paper.pdf), and the cyclic-cover method in [Goel, Proposition 3.2](https://hexagonmath.org/pdf/2612.02373v1). The application has been independently audited; the cited spectral theorem is used as stated, not re-proved here. No priority claim is made.

## 1. Normalization and size

Simultaneous multiplication by \(i\) preserves the ratio and changes \(\Phi_m\) by a unit, so normalize to conjugate complex entries, with \(Q>0\) and \(0<S<4Q\). The ratio field \(L=\mathbb Q(\gamma)\) is imaginary quadratic, with conjugate \(\gamma^{-1}\) and reduced trace denominator \(Q\) from \(\gamma+\gamma^{-1}=(S-2Q)/Q\). Its height is \(h(\gamma)=\frac12\log Q=h\), by the Mahler measure of its primitive quadratic. For every \(\delta\in L^\times\) of modulus one that is not torsion, the same trace calculation gives \(h(\delta)\ge\frac12\log2\): an integral such point is a unit and torsion. Also \(\log|\Delta_L|=O(h(\delta))\) since the discriminant of its primitive quadratic is of size \(O(\exp(4h(\delta)))\).

Factor \(\gamma=\omega\delta^u\) with \(\omega\in\mu(L)\) and \(u\) maximal. This is possible since \(h(\gamma)=u h(\delta)\) and the lower bound just given bounds \(u\). Then \(\delta\) is not a proper power modulo torsion. Write \(t=\operatorname{ord}(\omega)\le6\). From [Baker–Wüstholz's linear-forms bound](https://geodesic.mathdoc.fr/item/JRAM_1993__442_153550/), applied to \(j\log\gamma-2v\log(-1)\) with \(v\) the nearest winding integer,
\[
 \log|1-\gamma^j|\ge -C h\log(2j)
\]
for an absolute effective \(C\); the field degree is two and \(h\) is bounded below. The upper bound is \(\log2\). The cyclotomic Möbius formula therefore gives
\[
 \log |B_m|=\varphi(m)h+O\big(\tau(m)h\log(2m)\big).
 \tag{2}
\]

## 2. Spectral estimate for one collapsed twist

Fix \(d\ge1\), a primitive \(d\)-th root \(\xi\), and an exponent \(n\) of one of these types: a power of a single prime, a single sufficiently large prime, or the product of two distinct sufficiently large primes. In the last case both primes will exceed 5. Use \(k=30\) unless \(n\) is a power of 5, when use \(k=24\). Put \(\zeta=\zeta_k\), \(F=\mathbb Q(\zeta)^+\) (degree four), \(K=L(\zeta_{kd})\), and
\[
 z^k=\xi^{-1}\delta^{-n},\qquad E=K(z).
\]
The field \(E\) is totally imaginary, Galois over \(\mathbb Q\), of degree \(O(d)\) because conjugation of the ratio in \(L\) inverts it, and changes of \(\xi\) are absorbed by \(\mu_{kd}\). A fixed \(\xi\) suffices for the estimate below; a common larger field for accounting later is distinct from this spectral ambient field.

**Nontrivial rotations.** If \(k=30\), then \(5\nmid n\). A fifth root of \(\delta^{-n}\) has degree five over \(L\) by binomial irreducibility, since \(\delta\) is primitive modulo torsion, and is not normal: normality would put \(\mu_5\) inside that degree-five field, whereas \([L(\mu_5):L]\) is 2 or 4. Thus this subroot cannot lie in the abelian field \(K\). If \(k=24\), \(n\) is a power of 5. Use the analogous cubic subroot when \(L\ne\mathbb Q(\zeta_3)\). For \(L=\mathbb Q(\zeta_3)\) use a fourth root \(x\) of \(\delta^{-n}\). The quartic is irreducible: the square and exceptional negative-fourth-power cases of the quartic binomial criterion would both make \(\delta^{-n}\) a square modulo torsion. Normality would put \(i\) in \(L(x)\). The quadratic fields \(L(i)\) and \(L(x^2)\) cannot coincide, since that would make \(\delta^{-n}\) a negative square in \(L\). If distinct they give a biquadratic extension equal to \(L(x)\). Its nonidentity involution fixing \(i\) would send \(x\) to \(i^j x\) with \(j\) even, and also fix \(x^2\), a contradiction. Thus the quartic field is nonnormal and is not contained in \(K\). In each case the relevant subroot belongs to \(E\), so the rotation subgroup of \(E/K\) is nontrivial.

**Flags and frame in degree four.** Use the split matrix \(P_0\) with rows \((1,\zeta)\), \((1,\zeta^{-1})\) and row notation \(L_0(w)=(w,1)P_0\). Its determinant is a global unit, as \(\zeta^2\) has order 12 or 15 and \(\Phi_{12}(1)=\Phi_{15}(1)=1\). Moreover \(u_0=1+\zeta\) is a unit and \(\overline{u_0}/u_0=\zeta^{-1}\). Thus \(u_0^{-j}L_0(\zeta^j)\) is a real integral primitive row for each flag: primitivity over \(\mathcal O_F\) follows from primitivity over \(\mathcal O_{\mathbb Q(\zeta)}\) and the latter being integral over \(\mathcal O_F\). Complete the row by Bézout. Its split height is \(\ell=\frac12\log2\), since the extra factor is a unit. At every complex embedding the split coordinates of the \(F\)-conjugates have ratios of modulus one; the nontrivial rotations over \(K\) annihilate the off-diagonal sums in each fiber. Thus the Hermitian frame is exactly the identity and rank is two.

For clarity, the extension of the two frame lemmas to this \(F,P_0\) uses their proofs, not the statement limited to their original quadratic example. In the wedge proof the determinant adds zero to the sum over embeddings (it is a global unit), and it has absolute value one at finite places. The wedge is nonzero because the rotation subgroup ensures the projective point is not \(F\)-rational. Thus concentration on one flag is at most \(h_{\rm sp}+\ell\). In the frame proof choose integral representatives with split norms approaching the same arbitrarily large value, by lattice approximation as in the cited proof. The normalized Hermitian matrix tends exactly to the identity; the average \(\log|\det P_0|\) entering \(j_\lambda\) is zero. Therefore the normalized flag length tends to \(\ell\) and the spectral charge is \([F:\mathbb Q]\ell=2\log2\); the constant involving the frequency width is \(2B_{\rm prof}/[F:\mathbb Q]\). The split height is \(h_{\rm sp}= (n/k)h(\delta)+\frac12\log2\): at finite places the split matrix is unimodular and \(h(z)= (n/k)h(\delta)\), while the ratios at infinity have modulus one.

**Local data.** At places over \(p\ge7\), \(p\nmid d\Delta_L\), where \(\xi\delta^n\) is a unit and \(1-\xi\delta^n\) has positive contact \(j=V(1-\xi\delta^n)\ge2\), the branch near 1 of the \(k\)-th root lies in an unramified extension and has contact \(j\). Thus take \(c_v=w_v=j\log p,\ d_v=c_v/2\), since the jet is at least \((j-1)\log p\). All other weights are zero. Outside the support of \(kd\Delta_L\) and the trace denominator of \(\delta\), inactive jets are integral by unramified root lifting.

At a bad place the uniform bound can be seen directly. For accounting at all embeddings the estimates below use normalized valuations and the invariant local field degrees. For \(a=\delta\) or \(\delta^{-1}\) integral with \(V(a)>0\), its trace has valuation \(-V(a)\); the small root \(a\) belongs to \(\mathbb Q_p\) by simple-root lifting of the quadratic divided by its trace. If \(a\) is a unit, \(s=2a-\operatorname{Tr}(\delta)\) is integral and \(s^2=\operatorname{Tr}(\delta)^2-4\) is rational integral. The first-jet comparison of the cited Lemma 15.12 and the binomial expansion give a defect at most \(g_0+2v_p(2)\) for \(a\), with \(g_0\le1\) the normalized uniformizer valuation of the completion of \(F\). Indeed differentiate \(s^2\) relative to compatible brackets and then use the integral lift \(2[a^\flat]-\operatorname{Tr}(\delta)\) for \(s\). In either case the logarithmic jet of \(a\) has valuation at least \(-O(1)\). Take \(z\) or its inverse integral; its \(kd\)-th power is \(a^{nd}\). Compatible brackets for the power give a first-order bound \(V(z^{\pm1})-O(1)-v_p(kd)\); changing an integral bracket of the same Gauss valuation costs at most \(g_0\) in the logarithmic coefficient. A unit coordinate denominator in the fixed split chart preserves the defect bound. The total inactive loss is consequently \(O(h(\delta)+\log(2d))\), since \(k\) is fixed.

**Profile.** Use \(a=1-\sqrt{13}/4,\ b=2-a,\ R=1/a-1/b\) as frequency bounds and integral mass. At an active place the gain after the flag charge is
\[
 c_v\left(\int_a^b\min(1,1/(2u),2/u-1)\frac{du}{u}-2\log2\right)/R
 =a c_v.
\]
Here \(u\) is the integration variable, the breakpoints are \(1/2,3/2\), and \(ab=3/16\). Put \(W_\xi=\sum n_v w_v,\ H=n h(\delta)\). If \(W_\xi<H/2\), then \(a W_\xi<2H/k\). Otherwise stability follows from \(W_\xi/2-h_{\rm sp}-\ell\ge(1/4-1/k)H-O(1)\); small \(H\) is absorbed by the absolute error since \(W_\xi\le h(1-\xi\delta^n)\le H+\log2\). Therefore the spectral inequality gives
\[
 W_\xi \le \lambda\,n h(\delta)+O\!\left(h(\delta)+\log(2d)\right),
 \qquad
 \lambda=\frac{2}{24(1-\sqrt{13}/4)}<1.
 \tag{3}
\]

## 3. Collapse all twists without losing a torsion coset

There is an exact product
\[
 \Phi_m(\gamma)=\prod_{\eta\in\mathcal T}(1-\eta\delta),
 \qquad
 \mathcal T=\{\eta\in\mu_\infty:\operatorname{ord}(\eta^u/\omega)=m\}.
\]
Indeed factor each \(1-\xi\omega\delta^u\) over the \(u\) distinct roots of \(\xi\omega\); the product over primitive \(\xi\) is \(\Phi_m(\gamma)\) for \(m>2\). Thus \(|\mathcal T|=u\varphi(m)\), all its orders \(r\) divide \(umt\), and \(r\ge m/t\).

For each occupied order \(r\), choose \(r=dn\) as in the [integer-pair decomposition](integer-cyclotomic-simple-primitive-primes.md#2-from-powered-bases-to-every-sufficiently-large-order), leaving \(\gcd(r,t)\mid d\). This adjustment costs at most a fixed factor in the large-prime-power branch (leave the required small prime powers in \(d\)); the large-prime and two-prime branches use primes exceeding 5. Thus uniformly \(n\gg(\log r)^2\) and \(\varphi(d)n/\varphi(r)=1+O(1/\log r)\). These are the exponent types of §2.

Write a primitive element of order \(r\) as \(\zeta_r^j\). Its membership of \(\mathcal T_r\) depends only on \(j\bmod\gcd(r,t)\): the order of its \(u\)-th power is \(s=r/(r,u)\). At every prime where the primary orders of that power and \(\omega\) differ, their quotient has the maximum primary order, independent of \(j\). At primes where the primary orders agree, their common power divides \(\gcd(r,t)\), and the cancellation is determined by \(j\) modulo that power. Therefore projection \(\eta\mapsto\eta^n\) onto primitive \(d\)-th roots selects whole primitive fibers. If \(\mathcal U_r\) is the image of the selected roots, the fibers have size \(\varphi(r)/\varphi(d)\); consequently
\[
 n|\mathcal U_r|=(1+O(1/\log r))|\mathcal T_r|.
 \tag{4}
\]
Apply (3) to each member of \(\mathcal U_r\). There is no missing factor of \(\varphi(d)\): the bounds are per twist, and summing (4) gives the desired total.

## 4. Transfer the repeated mass to the rational value

We spell out the transfer because different twists use different Galois extensions. For this bookkeeping alone work in a common larger compositum and extend normalized local weights; pushing those weights down to each spectral field leaves its own sum unchanged. This larger field is **not** used in (3).

At \(p\ge7\) where \(\delta\) is a unit, in each local embedding let \(f=\operatorname{ord}(\bar\delta)\). A root \(\eta\) in a positive contact has order \(r=f p^j\), since its reduced order is \(f\). For \(j\ge1\) the total depth in the *entire* cyclotomic layer \(\Phi_{fp^j}(\delta)\) is one by LTE: already \(V(\delta^f-1)\ge1/2>1/(p-1)\) in the quadratic ratio field. A selected subset of the roots can contribute no more. Hence the imprimitive layers in the product cost at most \(v_p(umt)\log p\) in that embedding. For \(j=0\) at most one root contributes. If its depth is at least two and \(p\) is unramified in \(L\), it is counted with exactly that depth in a projected active twist: \(p\nmid r,n\), and \(V(1-(\eta\delta)^n)=V(1-\eta\delta)\). If its depth is one but the full rational factor is repeated, an imprimitive layer must occur, so charge that additional one only at \(p\mid umt\). At a ramified \(p\ge7\), norm one gives \(f\le2\); the primitive layer \(r=f\) is absent for large \(m\) because \(r\ge m/t\). All imprimitive and extra-one charges sum to \(O(\log(umt))\).

The primes \(2,3,5\) are harmless after a separate bound. At a unit place a fixed power \(\gamma^{(p^2-1)p^2}\) is sufficiently close to 1 for LTE, so the depth of the actual rational value at \(p\) is \(O(h+\log m)\) in logarithmic units, by the same fixed-exponent argument as in the [real proof](real-lehmer-simple-primitive-primes.md). Primes of nonunit ratio cannot divide the homogeneous value, since \(\alpha,\beta\) are algebraic integers and cannot both be nonunits above a prime by \((S,Q)=1\). At a unit place \(\beta^{\varphi(m)}\) has zero valuation, so the weighted depth of \(\Phi_m(\gamma)\) is exactly the rational valuation of \(B_m\).

Equations (3)–(4), with \(r\ge m/t\) and \(|\mathcal T|=u\varphi(m)\), now give
\[
 \log U_2(|B_m|)
 \le \left(\lambda+O(1/\log m)\right)u\varphi(m)h(\delta)
          +O\!\left(\log(umt)+h+\log m\right).
\]
The last error is uniformly negligible relative to \(\varphi(m)h\), since \(h=u h(\delta)\) and \(h(\delta)\ge\frac12\log2\). The simple but imprimitive primes cost at most \(\log m+O(1)\), by the same imprimitive LTE calculation applied directly to \(\gamma\). Dropping also the finitely designated small primes or ramified primes costs \(O(h+\log m)\). Subtract from (2), use \(u h(\delta)=h\), and obtain (1).

Finally every good primitive prime is \(1\) or \(-1\bmod m\), as Frobenius in the imaginary quadratic field fixes or inverts the ratio. Brun–Titchmarsh bounds the logarithmic mass of those classes below \(T=\theta\varphi(m)^2h\) by \((8\theta+o(1))\varphi(m)h\), uniformly. This proves the asserted large simple prime. All ingredients and uniform asymptotic estimates are effective. Stewart’s original conjecture on p. 430 of [his 1977 paper](https://uwaterloo.ca/pure-mathematics/sites/default/files/uploads/documents/proc-lond-math-soc-1977.pdf#page=6) explicitly concerns real pairs. The complex theorem is a separate extension. For a corresponding all-index inequality in the complex case, lower the constant to handle bounded indices with the stated unit convention.
