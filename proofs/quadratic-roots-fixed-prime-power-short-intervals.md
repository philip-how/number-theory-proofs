# Short-interval exclusion for quadratic roots at every fixed prime-power depth

*AI-assisted proof note. The estimate is unconditional and uniform over the position of the short interval; it does not assert full equidistribution.*

**Theorem.** Fix an irreducible integral quadratic \(f\), an integer \(e\ge2\), and \(\epsilon>0\). Uniformly for intervals \(I\subset[0,1]\) of length at most \(Y^{-\epsilon}\),
\[
 \#\{Y<p\le2Y:\ p\text{ prime},\ \exists\,0\le x<p^e,\quad x/p^e\in I,\quad
                                  p^e\mid f(x)\}
 \ll_{f,e,\epsilon} \frac{Y\log\log(3Y)}{(\log Y)^2}.
\]
For each fixed \(e\), the analogous bound \(O_{f,e}(Y(\log\log Y)^2/(\log Y)^{19/10})\) holds uniformly for intervals of length \(\exp(-5000 e^2\log Y/\log\log Y)\).

In particular, the least nonzero absolute root of \(x^2+D\) modulo \(p^e\), for fixed nonzero \(D\) with \(-D\) not a square, is at least \(p^{e-\epsilon}\) except at a set of primes with convergent reciprocal sum. For a fixed nonzero dyadic shift \(c\), outside such an exceptional prime set, \(p^e\mid 2^n+c\) implies \(p\ll_{c,e,\epsilon}2^{(1/(2e)+\epsilon)n}\) at nonzero rows. These are restrictions on the prime modulus, not a theorem about squarefree exponent rows.

## 1. Geometry and sieving, as at depth two

We prove the theorem for \(f(x)=x^2+D\); the substitution \(2A x+B\) for \(f(x)=Ax^2+Bx+C\) then gives the general assertion using \(D=4AC-B^2\), with at most a fixed multiplier in interval length and an enlargement by \(O_f(Y^{-e})\) for the translation \(B/p^e\). For fixed \(\epsilon\), use the theorem with \(\min(\epsilon,e)/2\) to absorb both. We use Sections 1–2 of the [prime-square short-interval proof](quadratic-roots-prime-square-short-intervals.md). Here is the setup.

Write \(H=\sqrt Y\), choose \(0<\eta<1\), put \(Q=H^\eta,\ W_0=H/Q\). Split primes have finitely many fixed class norms \(A_0^2+DB_0^2=C_0p\) with \(A_0,B_0\ll_D H\). Dirichlet rotation by a primitive pair \((u,v)\) of height \(h\ll Q\) yields \(a^2+Db^2=C_1p\) with \(C_1=C C_0\), \(C=u^2+Dv^2\asymp h^2,\ a\asymp Hh,\ w\le |b|\ll W_0\), and \(a=\lambda b+Ct\) for \(|t|\ll T=H/h\), \(T\gg W_0\). We discard \(b\) below \(w=W_0/(\log H)^4\) and sum the \(t,b\) box areas over directions, obtaining \(O(H^2)\). As proved there, \(\gcd(b,C)\mid C_0\).

Take \(E=(\log H)^B\) for sufficiently large fixed \(B\), \(0<\kappa\ll1-\eta\). The upper-bound sieve in the same boxes deletes directions and pairs where \(b\) lacks a prime \(r\in[E,H^\kappa]\), at a total prime cost \(O(Y\log\log Y/(\log Y)^2)\). It applies to the same discriminant \(-4D\) form \((a^2+Db^2)/C\), and is unchanged by omitting any fixed extra set of primes. At cost \(O(H^2/(\log H)^4)\) discard \(b\) with squarefull part \(>E^{.01}\), or \(K_1^{\omega(b)}>E^{.01}\) for a fixed \(K_1\) chosen later. Choose \(r\) deterministically; it divides \(b\) exactly once. Let \(b_*\) be \(|b|\) with the primes dividing a fixed integer \(J_0\) removed. We will take \(J_0\) divisible by \(2DC_0\) and the nonzero fixed constants from the polynomial identity below. Then \(\gcd(C,b_*)=1\), \(r\mid b_*\), and \(|b|/b_*\ll E^{.01}\).

## 2. An inverse polynomial and a genuine root identity

Let \(\theta^2=-D\), and define homogeneous integer polynomials \(U,W\) by
\[
       (a+b\theta)^e=U(a,b)+bW(a,b)\theta .
\]
Thus \(U\) has degree \(e\), \(W\) has degree \(e-1\), and both are even in \(b\). Write \(m=2e-2\). There are integral homogeneous polynomials \(P,S\), of degrees \(e-2,e-1\), and a nonzero integer \(K\), such that
\[
                    P U+S W=K b^m.                    \tag{1}
\]
To see this, dehomogenize with \(b=1\). The \(e-1\) roots \(\alpha_j\) of \(W(a,1)\) are distinct: they are defined by \((\alpha_j+\theta)/(\alpha_j-\theta)=\exp(2\pi i j/e)\), \(1\le j<e\). At each, \(U(\alpha_j,1)\ne0\). Invert \(U\) modulo \(W\) over \(\mathbb Q\), choose a representative of degree at most \(e-2\), homogenize, and clear the denominators of both Bézout coefficients. The representative has the parity of \(e\) in \(a\), by uniqueness and \(U(-a,1)=(-1)^eU(a,1)\), \(W(-a,1)=(-1)^{e-1}W(a,1)\). Thus \(P(a,b)\) is even in \(b\).

Crucially its leading coefficient \(P_0\) in \(a\) is nonzero. At each \(\alpha_j\), differentiation gives \(W'(\alpha_j,1)=-e U(\alpha_j,1)/(\alpha_j^2+D)\), and the norm identity gives \(U(\alpha_j,1)^2=(\alpha_j^2+D)^e\). Lagrange interpolation therefore gives
\[
       P_0=eK\sum_{j=1}^{e-1}\frac{1}{U(\alpha_j,1)W'(\alpha_j,1)}
           =-K\sum_{j=1}^{e-1}(\alpha_j^2+D)^{-(e-1)}\ne0.
\]
In fact \(\alpha_j^2+D=D\,\csc^2(\pi j/e)\), so all summands have the same real sign even for \(D<0\).

If \(p^e\mid x^2+D\), choose the sign of \(x\) so that \(a-bx\equiv0\bmod p\). Evaluating the polynomial identity for \((a-bx)^e\) modulo \(p^e\) gives \(Vx-U\equiv0\bmod p^e\), with \(V=bW\). Moreover \(p\nmid V\): the opposite evaluation is nonzero modulo \(p\), since \(p\nmid 2a\). Put \(J=(Vx-U)/p^e\). From \(U^2+D V^2=C_1^e p^e\) one obtains
\[
                 p^e(UJ+C_1^e)=V(Ux+DV).
\]
Thus \(W\mid UJ+C_1^e\), with no need to cancel a possibly nonunit \(U\) at primes of \(W\). Equation (1) now implies that
\[
                 k=\frac{K b^m J+C_1^eP}{W}
\]
is an integer.

Take \(J_0\) divisible by \(eK P_0\) as well as the earlier fixed factors, and put \(M=b_*^2\). For genuine prime pairs \(a,W,C_1\) are units modulo \(M\): \(\gcd(a,b)\mid C_0,\ \gcd(C,b)\mid C_0\), and \(W\equiv e a^{e-1}\bmod M\). Since \(P\equiv P_0 a^{e-2}\bmod M\), the integer \(k\) satisfies
\[
       k\equiv C_1^e(P_0/e)\overline a\bmod M .
\]
Here \(P_0/e\) means multiplication by the inverse of \(e\bmod M\). The key normalization is multiplication by \(\Lambda_b=K b^{m+1}/M\), an integer depending only on \(b\). The resulting identity is
\[
 \Lambda_b\,\frac{x}{p^e}
  =\frac{k}{M}-\frac{C_1^eP}{WM}+\frac{K b^m U}{WMp^e}.       \tag{2}
\]
It keeps the modular inverse at modulus \(b_*^2\), independent of the depth \(e\). The loss is only the magnification \(|\Lambda_b|\ll_{D,e} W_0^{2e-3}E^{.02}\), which a sufficiently fine original window absorbs.

## 3. Completion and the interval bound

For fixed \(b\) write \(b_*=r s v_2\) with \(s\) the squarefree product of primes occurring to exponent one in \(b_*/r\), and \(v_2\) squarefull. In sums over \(t\) extend by zero unless \(a\) is invertible modulo \(M\); all genuine prime pairs satisfy this. The left two terms on the right side of (2), taken modulo one, form an inverse phase modulo \(M=r^2v_2^2s^2\) plus a smooth real phase. The remaining term is
\[
 O_{D,e}\!\left(H^{-3-(2e-5)\eta}(\log H)^{O(1)}\right),
\]
since \(U/W\ll a\), \(b^m/M\ll W_0^{2e-4}E^{.02}\), and \(p^e\asymp H^{2e}\). It is negligible for all \(e\ge2\).

Use the repeated differencing and square-modulus completion from Section 3 of the depth-two proof, with shifts \(r^2v_2^2 h_i\) rather than \(r^3v_2^2 h_i\). The modulus \(r^2v_2^2\) cancels and the remaining rational part is precisely the same signed sum of inverses modulo \(s^2\). Therefore the stationary phase bounds and collision-tuple count apply verbatim; important units are \(C,C_1,e,P_0\) modulo \(s\). For the real part, \(C_1^e P/(WM)\) has amplitude \(O(H^{(2e+1)\eta-3}(\log H)^{O(1)})\) on the \(a\)-interval. In fact \(P/W\ll a^{-1}\), and \(j\) derivatives in \(t\) cost \(C_e^{j+1}j!/T^j\) by the product rule or Cauchy's estimate on a fixed proportional complex disk around \(a\); \(W\)'s roots are \(O_e(|b|)\), far from this disk. Taking the fixed differencing order \(j\) large in terms of \(e,\eta\) makes the finite difference have bounded variation, since \((2e+1)\eta-3-j(1-\eta-2\kappa)<0\). For \(\rho>0\) sufficiently small depending on \(j\), the same shift range \(1\le h_i\le E^\rho\) is admissible. We obtain \(O(T/(\log H)^3)\) points in each phase interval of length at most \(2(\log H)^{-4}\), uniformly over its position.

At a genuine root \(x/p^e\) in the specified interval, either sign in (2) maps it to a short circular interval at fixed \(b\), up to the negligible remainder. Choose \((2e-3)(1-\eta)<2\epsilon\), which makes the image length \(O(W_0^{2e-3}E^{.02}Y^{-\epsilon})=o((\log H)^{-4})\). Sum the same discrepancy counts over the boxes; the sieve loss dominates, proving the first assertion.

For the uniform subpower assertion take \(L=\log H\), \(j=\lfloor .001\log L\rfloor,\ \delta=4e/j,\ \eta=1-\delta,\ \kappa=.01\delta,\ E=\exp(L^{1/10}),\ K_1=2^{j+4}\), and \(R=\lfloor E^{1/(100\cdot4^j)}\rfloor\). The estimates of Section 5 of the depth-two proof are uniform with these parameters: the new real part has logarithmic variation at most
\[
 ((2e+1)\eta-3)L+j(2\kappa-\delta)L+
                O_{D,e}(jL^{1/10}+j\log j)\le -L .
\]
The stationary root degree, unit-mask factors, shift coincidences and discrepancy saving are unchanged. The sieve product is \(O_{D,e}(L^{-19/10}(\log L)^2)\). The logarithm of the magnification in (2) is at most \((2000e(2e-3)+o(1))\log Y/\log\log Y\), below the asserted \(5000e^2\) constant. The exceptional set has convergent reciprocal sum by summing dyadic estimates. For the ordinary quadratic substitution, the same margin in the magnification estimate absorbs any fixed interval-length multiplier.

For the dyadic application use \(x=2^{\lceil n/2\rceil}\), \(D=c\) or \(2c\). If \(-D\) is a square and \(p\nmid2D\), then the whole \(p^e\) divides one linear factor \(x\pm\sqrt{-D}\), which gives the same asserted cutoff pointwise on nonzero rows. The estimates do not convert a sparse set of modulus primes into a sparse set of exponent rows.


## 4. Uniformity in a reduced prime progression

For the fixed-power window \(|I|\le Y^{-\epsilon}\), one may additionally restrict \(p\equiv c\bmod q\), \((c,q)=1\), where \(q\) lies under any prescribed subpower envelope \(q\le Y^{o(1)}\) (fixed bad-prime powers are allowed). The upper bound becomes
\[
        O\!\left(\frac{Y\log(q\log Y)}{\varphi(q)(\log Y)^2}\right).
\]
This is an absolute bound, not an assertion of a uniform prime number theorem in these progressions. For moduli bounded by any fixed power of \(\log Y\), Siegel–Walfisz supplies the usual relative interpretation when needed.

Take \(E=(q\log H)^B\), with \(B\) sufficiently large and fixed. All factors \(q^{O(1)},E^{O(1)}\) are \(H^{o(1)}\). Prune \(|b|<W_0/E^{.01}\) at cost \(O(H^2/E^{.01}+HQ)\), along with the previous squarefull and high-\(\omega\) deletions. These costs can be made negligible even relative to \(Y/(q(\log Y)^A)\) for any desired fixed \(A\). Restrict the sieve to the residue cells \(F(t,b)\equiv C_0c\bmod q\), with side lengths \(T/q,W_0/q\); each progression cell has the same power-saving lattice remainder. If \(\ell^\alpha\Vert q\), the nonsingular nonzero fiber of this binary quadratic form has \(\ell-\chi_D(\ell)\) points modulo \(\ell\), each with \(\ell^{\alpha-1}\) lifts, where \(\chi_D(\ell)=(-D/\ell)\). Thus the cell count is \(q\prod_{\ell\mid q}(1-\chi_D(\ell)/\ell)\). At each omitted sieving prime dividing \(q\), the usual sieve survivor is exactly
\[
       1-g(\ell)=(1-1/\ell)(1-\chi_D(\ell)/\ell).
\]
Since \(E>q\), no prime omitted here lies in the extra medium-factor avoidance interval. This equality is for primes outside the fixed bad-prime set; fixed primes contribute a bounded factor, explained below. Combining the good-prime cell areas and the omitted sieve factors gives \(1/\varphi(q)\), with main factor \(\log E/\log^2 H\).

For a fixed bad prime \(\ell\), let \(v=v_\ell(C_0)\) and consider \(F=C_0c\bmod \ell^\alpha\) with \(\alpha>v\). Then \(\min(v_\ell(t),v_\ell(b))\le\lfloor v/2\rfloor\). The gradient matrix of \(F\) has determinant \(4D\), so at least one partial derivative has valuation at most \(v_\ell(4D)+\lfloor v/2\rfloor\). Fixing the other coordinate, the quadratic Taylor identity shows that within each class modulo one more power than this bound, all roots lie in a single class modulo \(\ell^{\alpha-v_\ell(4D)-\lfloor v/2\rfloor}\). There are therefore \(O_D(\ell^\alpha)\) cells, uniform in \(\alpha\) (small \(\alpha\) are immediate). The finitely many bad primes only change the implied constant.

For the phase write \(t=t_0+qv\) with interval length \(T/q\). Enlarge the cancelled factor \(r^2v_2^2\) by the prime-square factors of \(s^2\) supported on primes dividing \(q\), an additional factor at most \(q^2\). Shifts by this enlarged modulus in \(v\) cancel those factors. On the remaining squarefree component the affine slope \(Cq\) is a unit, the stationary bound is unchanged, and its ratio to the new interval length is at most \(O(q/r)\le E^{-1+1/B}\). The real differences still save by a fixed power of \(H\). The same repeated differencing now gives an \(E^{-\nu}\) discrepancy for a fixed \(\nu>0\), and taking \(B\) large makes the phase and pruning errors negligible relative to the stated estimate. Since the shorter original interval has polynomial width, its image still fits the required \(E^{-\nu}\)-scale phase windows after reducing \(\nu\) if necessary. This proves the progression claim.


## 5. Simultaneously growing prime-power depths

The subpower version is uniform for \(2\le e\le j/8\), where \(j=\lfloor .001\log\log\sqrt Y\rfloor\). For any choice of one prescribed interval at each depth in this range, the union of the exceptional sets has size
\[
                  O_f\!\left(\frac{Y(\log\log Y)^3}{(\log Y)^{19/10}}\right).
\]
In particular for \(f(x)=x^2+D\) and any fixed \(\epsilon>0\), simultaneously for \(2\le e\le\sqrt{\epsilon\log\log Y/6000}\), the least nonzero absolute root is larger than \(p^{e-\epsilon}\) off a joint set of primes with convergent reciprocal sum (take the endpoint windows, splitting at zero). The smaller scale in this last assertion ensures that \(Y^{-\epsilon}\) fits into the longer subpower window at every such depth.

Here are the additional uniformities. The coefficients of \(U,W\) are \(\exp(O_D(e))\); the Sylvester determinant and its cofactors give \(K,P,S\) with logarithmic size \(O_D(e^2+e\log e)\). Thus a common bad-prime product \(J_0\) for all \(e\le j/8\) has log size \(O_D(j^3)\), negligible compared with \(\log E=L^{1/10}\). All those bad primes are below \(E\), and \(|b|/b_*\le E^{.01+o(1)}\). The prime-value sieve still excludes just the original fixed norm primes; the larger \(J_0\) is only used in defining \(b_*\). The roots of \(W(a,b)\) have \(a\)-size \(O_D(e|b|)=o(a)\) in the active boxes. On a complex disk of radius \(a/4\) about a positive active \(a\), the bounds \(P/W=O(\exp(O_D(e^2))/a)\) and \(U/W=O(\exp(O_D(e^2))a)\) follow using those roots and the coefficient bounds. They justify the stated derivative estimate with an added factor \(\exp(O_D(e^2))\), harmless in the real variation bound. The stationary and differencing parameters in Section 3 are otherwise the same, and \(\delta=4e/j\le1/2\) keeps all box remainders uniform. Finally the logarithm of the magnification is at most \((4000+o(1))e^2\log Y/\log\log Y\), uniformly in the range. For a general quadratic under the substitution \(2Ax+B\), enlarge the fixed image interval by \(O_f(Y^{-e})\) to accommodate the \(p\)-dependent translation \(B/p^e\); the chosen window is larger than that, and the margin also absorbs the fixed multiplier \(2A\). Summing the resulting prime estimate over \(O(\log\log Y)\) depths gives the displayed union bound.


## 6. Arbitrarily large logarithmic savings

For every fixed \(A>0\), the exceptional counts in the two window results can be replaced by \(O(Y/(\log Y)^A)\), with a constant depending on \(A\) and the fixed parameters. This also applies to the joint union of the prescribed subpower windows at the growing depths in Section 5. The gain is obtained by offering a fixed menu of rotated directions rather than just one; no new exponential sum estimate is required.

Put \(L=\log H\). After choosing the larger original coordinate as denominator, let \(\tau\) be the original slope and consider the covolume-one lattice with points \((u/Q,Q(v-\tau u))\) for \((u,v)\in\mathbb Z^2\) (interchange coordinate names when using the other chart). Fix \(B_0>A+5\). If its first minimum is below \(L^{-B_0}\), there is a primitive rotated direction of height \(h\ll QL^{-B_0}\) with \(|b|\ll W_0L^{-B_0}\). Summing the elementary boxes over \(O(h)\) directions at height \(h\) bounds the number of original coordinate pairs in this case by
\[
 O\!\left(\sum_{h\ll QL^{-B_0}}h(H/h+1)(W_0L^{-B_0}+1)\right)
       \ll H^2L^{-2B_0}+HQ .
\]
Otherwise two-dimensional lattice reduction gives a unimodular basis \(\beta_1,\beta_2\) with heights \(O(QL^{B_0})\) and \(|b_1|,|b_2|=O(W_0L^{B_0})\): the second minimum is \(O(L^{B_0})\), and the two vectors in a Gauss-reduced basis are bounded by constant multiples of the successive minima. There are \(O(Q^2L^{2B_0})\) ordered unimodular bases of this height. Indeed after fixing the first primitive vector of height \(h\), the choices for the second lie in two arithmetic progressions with step the first, giving \(O(QL^{B_0}/h+1)\) choices. The summed area of the enlarged \((b_1,b_2)\) boxes is therefore \(O(H^2L^{4B_0})\).

For a fixed \(k\) use the \(k\) primitive directions \(\beta_2+i\beta_1\), \(1\le i\le k\), whose rotated second coordinates are \(b_2+i b_1\). The original quadratic form in variables \((b_1,b_2)\) has discriminant \(-4D\) because the transformation is unimodular. To count prime representations for which **all** \(k\) coordinates lack a medium prime, put the \(k\) lines \(b_2+i b_1=0\) into the extra sifting condition at primes in \([E,H^\kappa]\). These lines are distinct for primes greater than \(k\). A line coincides with a norm-zero line only at a prime dividing the norm of its corresponding direction, since the restriction of the original form to that line is that norm times a square. The reciprocal mass of such primes in the medium range is \(O_k(\log H/(E\log E))\), uniformly in the basis. Thus the upper sieve, using dimension bounded in terms of \(k\) and choosing \(\kappa\) sufficiently small, has product
\[
            O_{D,k}\!\left(\frac1{\log H^\kappa}
                               \left(\frac{\log E}{\log H^\kappa}\right)^k\right).
\]
The usual box remainders are power-small, exactly as for one direction. With \(E\) a sufficiently large fixed power of \(L\), choose \(k>4B_0+A+4\); the product times the summed area is \(O(H^2/L^{A+1})\). For the growing-depth window, keep \(E=\exp(L^{1/10})\), take \(\kappa=\delta/[100(k+2)]\), and instead choose \(0.9k+1>4B_0+A+4\). The additional factors of \(\log L\) from \(\kappa^{-1}\) are absorbed by the strict margin.

All other deletions and phase estimates can be counted over the union of **single** directions of height \(O(QL^{B_0})\) with \(|b|\ll W_0L^{B_0}\). For each fixed outer \(b\), the interval of \(t\) has length \(O(T)\), though its center can depend on \(b\); the completion estimates are translation-invariant. These boxes have summed area \(O(H^2L^{2B_0})\) and \(T\gg W_0/L^{B_0}\). Delete \(|b|<W_0/L^{B_1}\) for \(B_1>A+B_0+10\) by the same short-box count. Increase the lower log-power in \(E\) in the fixed-window proof to absorb all squarefull and large-\(\omega\) deletions. In completion the new ratio \(s/T\) is at worst \(O(L^{2B_0}/r)\); this is still small and the real-phase power savings still hold. Choose the logarithmic discrepancy target sufficiently large compared with \(A+2B_0\). Magnification in (2) increases only by logarithmic factors in the fixed-depth proof, or by \(\exp(O(e\log\log H))\) at growing depth, both within the existing margin of interval lengths. This proves the claimed savings. In particular each fixed-depth exceptional set has convergent \(\sum(\log p)^a/p\) for every fixed \(a\ge0\). This stronger prime sparsity still does not control which exponents have square divisors.


## 7. Stretched-exponential sparsity

The fixed-depth exceptional count is in fact
\[
              O_{f,e,\epsilon,\gamma}\!\left(Y\exp(-c_\gamma(\log Y)^\gamma)\right)
                         \quad\text{for every }0<\gamma<1/2
\]
in the same fixed-power windows. The same estimate with \(\gamma=.45\) holds for the subpower windows and joint growing depths of Section 5. This sharpening only concerns counts of primes, not exponent rows.

Use the multiple rotations of Section 6 with \(L=\log H\). Fix \(\gamma<\beta<\nu<1-\gamma\), use \(\lfloor L^\gamma\rfloor\) directions, and sieve for a factor in \([E,z]=[\exp(L^\beta),\exp(L^\nu)]\). For the growing-depth assertion use \(\gamma=.45,\beta=.50,\nu=.53\) and the same \(j=\lfloor .001\log L\rfloor\). Choose \(\gamma<b<b'<\beta\) for fixed \(j\), and for growing \(j\) take \(b=.46,\ b'=.47\). Discard lattices with first minimum below \(\exp(-L^b)\); the short-pair count of Section 6 is \(O(H^2\exp(-2L^b)+HQ)\).

For the other lattices group the Gauss-reduced bases dyadically by first minimum \(\tau\asymp\lambda_1\). Their first heights are \(O(Q\tau)\), second heights \(O(Q/\tau)\), and the absolute second coordinates have sizes \(O(W_0\tau)\), \(O(W_0/\tau)\), respectively. There are \(O(Q^2)\) bases per bucket by the same determinant count with these two asymmetric bounds. Each box has area \(O(W_0^2)\), so the summed area over the \(O(L^b)\) buckets is \(O(H^2 L^b)\).

For the failure of **all** medium-factor conditions one can now omit the norm primality sieve entirely. For each \(\ell\in[E,z]\), the \(k=\lfloor L^\gamma\rfloor\) distinct lines have union density \(g_\ell=(k\ell-k+1)/\ell^2\). Thus \(\mu=\sum g_\ell=(\nu-\beta+o(1))k\log L\). Use even-order Bonferroni truncation at order \(O(k\log L)\), with the constant sufficiently large. The absolute main-term tail is bounded by \(\sum_{t>r}\mu^t/t!\) after order \(r\), negligible compared with \(\prod(1-g_\ell)=\exp(-\mu+o(1))\). The divisors appearing have logarithm \(O(L^{\gamma+\nu}\log L)=o(L/\log L)\); the number of residue classes and moduli in the error bound is \(\exp(o(L/\log L))\). The shortest box side is at least \(W_0\exp(-L^b)\), so the summed relative lattice error is \(\exp(-\Omega(L/\log L))\), including the growing-depth choice of \(W_0\). This costs \(O(Y\exp(-c L^\gamma\log L))\) in total.

The single-direction box union in the rest of the proof grows by only \(\exp(2L^b+O(\log L))\). Delete \(|b|\le W_0\exp(-L^{b'})\), and use discrepancy and frequency cutoff of order \(\exp(-L^{b'})\) and \(\exp(2L^{b'})\), respectively. Squarefull and high-\(\omega\) deletions at threshold \(E^{.01}\) dominate the box enlargement. The upper factor limit has \(\log z=L^\nu\), so \(j\log z=o(L)\) even at growing depth; real-phase variation still has the same power margin. Completion still saves as before because the possible loss in \(s/T\) is \(\exp(2L^b+O(\log L))/r\). After differencing the saving is \(\exp(-cL^\beta)\) for fixed \(j\), and \(\exp(-L^{.50-.001\log 8+o(1)})\) for growing \(j\); both beat the new discrepancy and box scales. The magnification in (2) acquires only \(\exp(O(eL^b))\), within the pre-existing window margin. This completes the sharpening.
