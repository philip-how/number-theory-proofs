# A pointwise bound on the square part of shifted prime powers

*Research note, 16 December 2026. AI-assisted derivation; no priority claim. This is a bound on large square divisors, not a proof of squarefree infinitude.*

Let \(c\) be a fixed nonzero integer. Write \(2^n+c=D y^2\) with \(D\) positive squarefree, for sufficiently large \(n\). Then unconditionally
\[
 n\,2^{\omega(D)}\ll_c \sqrt D\log(2D).
 \tag{1}
\]
In particular \(D\gg_c n^2/(\log n)^2\), and every square divisor \(b^2\mid 2^n+c\) satisfies
\[
 b\ll_c 2^{n/2}\frac{\log n}{n}.
\]
We use \(D\) for the **parity kernel**, the product of primes of odd valuation, not the radical. The proof uses linear forms in logarithms and a quadratic field chosen from \(D\). The same kernel bound (1) holds for \(q^n+c\), uniformly over all primes \(q\), as explained below.

## The quadratic field and its small logarithm

Factor out \(2^{v_2(c)}\) first if \(c\) is even. Replacing \(n\) by \(n-v_2(c)\) and the shift by its odd part changes the resulting parity kernel by at most a factor of two and \(\omega(D)\) by at most one. Thus assume \(c=\sigma c_0w^2\), with \(\sigma=\pm1\), \(c_0>0\) odd squarefree, and \(w>0\) odd.

We have \((D,c_0)=1\); for \(n\ge3\), \(D\equiv \sigma c_0\pmod8\). Except for the finite exceptional case \(\sigma=c_0=D=1\), let
\[
 K=\mathbb Q(\sqrt{\sigma c_0D}),\qquad
 \gamma=(c_0w+y\sqrt{\sigma c_0D})/2.
\]
The exception gives \((y-w)(y+w)=2^n\): both factors are powers of two with fixed difference \(2w\), which bounds \(n\). The discriminant of \(K\) is \(\sigma c_0D\equiv1\pmod8\), so 2 splits as \(\mathfrak p\overline{\mathfrak p}\). The norm of \(\gamma\) is \(-\sigma c_0 2^{n-2}\), and its trace is odd. Thus only one of the dyadic prime ideals divides \(\gamma\); choose it to be \(\mathfrak p\). The primes dividing \(c_0\) are ramified and occur to the same valuation in \(\gamma\) and \(\bar\gamma\). Consequently
\[
 \eta=-\gamma/\bar\gamma,\qquad
 (\eta)=\mathfrak p^{\,n-2}\overline{\mathfrak p}^{-(n-2)},
 \qquad
 0<|\eta-1|\ll_c 2^{-n/2}.
 \tag{2}
\]
The smallness follows by subtracting 1 and using the fixed trace. The norm of \(\eta\) is one.

Put \(t=\mathrm{ord}_{\mathrm{Cl}(K)}[\mathfrak p]\). If \(\mathfrak p^t=(\beta)\), then \(\beta/\bar\beta\) is a norm-one \(S\)-unit at the two dyadic primes with \(v_{\mathfrak p}=t\). Its square is totally positive when \(K\) is real.

## Positive shifts: reduce the logarithm lattice

For real \(K\), the totally positive norm-one \(S\)-units at the two primes above 2 map by
\[
 \alpha\longmapsto(\log\alpha,\;v_{\mathfrak p}(\alpha)\log2)
\]
to a rank-two lattice. It contains the square of a unit of regulator \(R_K\) and \((\beta/\bar\beta)^2\), so its covolume \(\Delta\) is \(O(tR_K)\). The logarithmic height satisfies \(2h(\alpha)=|\log\alpha|+|v_{\mathfrak p}(\alpha)|\log2\), hence is comparable to the length of the vector. The heights of nonidentity lattice elements are bounded below absolutely by the valuation step or the least possible trace of a nontrivial totally positive quadratic unit.

Take a Gauss-reduced basis with elements \(\alpha_1,\alpha_2\) and heights \(h_1,h_2\). Its lengths have product \(\asymp\Delta\), and its angle is bounded away from \(0\) and \(\pi\). Writing \(\eta=\alpha_1^u\alpha_2^v\), equation (2) therefore gives
\[
 h_1h_2\asymp\Delta,\qquad |u|\ll n/h_1,\qquad |v|\ll n/h_2.
\]
The elements are multiplicatively independent. Replace either by its inverse to make its real logarithm positive, adjusting the coefficient signs. When both coefficients are nonzero with opposite signs, use [Laurent, Corollary 2, p. 328](https://www.impan.pl/shop/publication/transaction/download/product/82485). Its height-normalized parameter is
\[
 \frac{|u|}{2\log A_2}+\frac{|v|}{2\log A_1}\ll n/\Delta,\qquad
 \log A_i=\max(h_i,|\log\alpha_i|/2,1/2)\asymp h_i.
\]
Together with \(0<\log\eta\ll_c 2^{-n/2}\) this gives
\[
 n\ll_c \Delta(1+\log^+(n/\Delta))^2
\]
and hence \(n\ll_c\Delta\), since \(x/(1+\log x)^2\) tends to infinity. If only one coefficient is nonzero or the nonzero coefficients have the same sign, the absolute logarithm is at least one positive basis logarithm. Elementary degree-two height separation gives \(|\log\alpha_i|\ge \exp(-O(h_i+1))\), also sufficient for \(n\ll_c\Delta\) because \(h_i\ll\Delta\). Thus \(n\ll_c tR_K\).

## Negative shifts: a unit-circle logarithm

For imaginary \(K\), the norm-one \(S\)-units modulo roots of unity form a cyclic group. Write \(a\) for the positive generator of their \(v_{\mathfrak p}\)-values, so \(a\le t\), and choose a generator \(\theta\) modulo roots of unity with this valuation. Then \(h(\theta)=a\log 2/2\), because the two archimedean absolute values are 1. If \(w_K\le6\) is the number of roots of unity of \(K\), equation (2) gives
\[
 \eta^{w_K}=\theta^{\,w_K(n-2)/a}, \qquad
 0<|\eta^{w_K}-1|\ll_c 2^{-n/2}.
\]
The logarithm estimate for one algebraic number on the unit circle and \(2\pi i\) is the [Laurent–Mignotte–Nesterenko bound in Voutier, Lemma 2 and proof of Lemma 3(ii)](https://www.numdam.org/item/JTNB_1996__8_2_251_0.pdf#page=7): in fixed degree two it gives \(\log|\theta^k-1|\ge-O((h(\theta)+1)(1+\log(2+k))^2)\) for a nontorsion \(\theta\). Applying it here gives \(n\ll_c a(1+\log^+(n/a))^2\), hence \(n\ll_c a\le t\).

## From the ideal order to the kernel

Writing \(h_K\) for the class number, \(t\le 2h_K/|\mathrm{Cl}(K)/\mathrm{Cl}(K)^2|\), since the cyclic subgroup generated by the dyadic ideal has image of size at most two in this quotient. Quadratic genus theory gives \(|\mathrm{Cl}/\mathrm{Cl}^2|\gg_c 2^{\omega(D)}\); for a real quadratic field pass from the narrow to the ordinary group, which can lose a factor of at most two. The real and imaginary class number formulas now give, with the real regulator factor used only in the real case,
\[
 n\,2^{\omega(D)}\ll_c \sqrt D\,L(1,\chi_K)
                 \ll_c\sqrt D\log(2D).
\]
The last inequality follows by character periodicity and partial summation. Inverting \(\sqrt D/\log(2D)\gg_c n\) and using \(b^2\le y^2=(2^n+c)/D\) proves the stated bounds. These arguments do not exclude a square divisor well below the square-root scale.

## Uniformity in the prime base

The same proof works for \(q^n+c\) for any odd prime \(q\nmid c\), with constants in (1) independent of \(q\). Here \(c=\sigma c_0w^2\) need not be odd, and use \(\gamma=c_0w+y\sqrt{\sigma c_0D}\) without the denominator 2. Its norm is \(-\sigma c_0 q^n\). At a prime dividing \(c_0\), the radical term has lower valuation than \(c_0w\), so both conjugates have equal valuation there; these primes cancel in \(-\gamma/\bar\gamma\). Modulo \(q\) the relation \(\sigma c_0D y^2\equiv (c_0w)^2\) shows that \(q\) splits in \(K\); the trace is prime to \(q\), so only one split prime divides \(\gamma\). Thus (2) has dyadic primes replaced by primes above \(q\), exponent \(n\) in the ideal, and upper bound \(O_c(q^{-n/2})\) for \(|\eta-1|\). If \(\sigma=c_0=D=1\), the factors \(y-w,y+w\) are powers of \(q\) differing by \(2w\), and \(q\nmid2w\) forces one to be 1, allowing only bounded \(q^n\).

In the real case use the valuation coordinate \(v_{\mathfrak p}(\alpha)\log q\); now \(\Delta\ll tR_K\log q\) and the length of the \(\eta\) vector is \(O_c(n\log q)\). The argument gives \(n\log q\ll_c\Delta\), so the \(\log q\) factors cancel. In the imaginary case the generator has height \(a\log q/2\) and the estimate similarly gives \(n\log q\ll_c a\log q\). The discriminant is still \(\asymp_c D\), and the genus argument is unchanged. Finally, primes \(q\mid c\) are a fixed finite set: extract \(q^{v_q(c)}\), change the fixed shift and subtract \(v_q(c)\) from \(n\); the parity kernel changes by at most this fixed prime. This proves the uniform claim. In particular every square divisor \(b^2\mid q^n+c\) has \(b\ll_c q^{n/2}(\log n)/n\).

## Fixed composite bases

For every fixed integer \(b\ge2\) and fixed nonzero shift \(c\), the parity kernel \(D\) of \(b^n+c\) satisfies
\[
 n\,2^{\omega(D)}\ll_{b,c}\sqrt D\log(2D)\log(2n).
 \tag{3}
\]
In particular \(D\gg_{b,c} n^2/(\log n)^4\). If \(b\) is odd and coprime to \(c\), the factor \(\log(2n)\) in (3) is unnecessary and \(D\gg_{b,c}n^2/(\log n)^2\).

Strip the fixed part \(T=\prod_{q\mid b}q^{v_q(c)}\), and write \(A_n=b^n/T\), \(c'=c/T\). For large \(n\), \(A_n+c'\) is coprime to \(b\), and its parity kernel differs from that of \(b^n+c\) by the fixed parity kernel of \(T\). Now use the same quadratic construction for \(A_n+c'\): write \(c'=\sigma c_0w^2\), \(A_n+c'=D' y^2\), and work in \(\mathbb Q(\sqrt{\sigma c_0D'})\). Use \(\gamma=c_0w+y\sqrt{\sigma c_0D'}\) when \(b\) is odd and half that element when \(b\) is even. Each odd prime \(q\mid b\) is split as before, and at \(q=2\) the mod-eight argument gives splitting and the halved element has odd trace. Choose the prime above each \(q\) that divides \(\gamma\). For \(\eta=-\gamma/\bar\gamma\), the valuation vector at the chosen primes is then
\[
 \mathbf k_n=n\mathbf e+\mathbf f,\qquad
 e_q=v_q(b),\quad f_q=-v_q(T)-2\mathbf1_{q=2}.
\]
The values at the conjugate primes are the negatives of these. Primes over \(c_0\) cancel as before. Also \(0<|\eta-1|\ll_{b,c}b^{-n/2}\). In the real degenerate case \(c_0D'=1\), the two factors \(y-w,y+w\) are supported on the fixed primes of \(b\) and differ by \(2w\). The usual fixed \(S\)-unit equation finiteness (or the logarithm bound below applied over \(\mathbb Q\)) excludes large \(n\) in that case.

Let \(W=\mathbb Z^{\omega(b)}\cap\operatorname{span}_{\mathbb Q}\{\mathbf e,\mathbf f\}\). Its rank \(r\) is at most two. Restrict the norm-one \(S\)-units to valuation vectors in \(W\). The kernel of
\[
 W\longrightarrow\mathrm{Cl}(K),\qquad
 \mathbf k\longmapsto\left[\prod_{q\mid b}\mathfrak p_q^{k_q}\right]
\]
lies in the valuation image of this \(S\)-unit group: for a principal product take a generator divided by its conjugate, choosing its sign in the real case to make it totally positive. The image in the class group, generated by at most \(r\) elements, has order at most \(2^r h_K/|\mathrm{Cl}(K)/\mathrm{Cl}(K)^2|\). In valuation coordinates weighted by \(\log q\), and with one extra real logarithm coordinate in the real case, the resulting lattice thus has covolume
\[
 \Delta\ll_{b,c} h_KR_K\,2^{-\omega(D')}
\]
in its own real span. Set \(R_K=1\) in the imaginary case, in which we quotient out roots of unity. Here the covolume of the fixed weighted lattice \(W\) and the effect of the positivity sign are absorbed into the constant.

In fixed dimension choose a reduced lattice basis with product of lengths \(O(\Delta)\). Its algebraic heights are comparable to these lengths and are bounded below absolutely. The coordinates of \(\eta\) in that basis are \(O_{b,c}(n)\): the vector of \(\eta\) has length \(O_{b,c}(n)\), and Cramer's rule bounds each coefficient by a fixed constant times the vector length divided by the corresponding basis length. In the imaginary case raise to the bounded order of the roots of unity and include a suitable multiple of \(2\pi i\) to use the principal logarithm; the extra coefficient is also \(O_{b,c}(n)\). Thus the fixed-dimension [Baker–Wüstholz bound](https://geodesic.mathdoc.fr/item/JRAM_1993__442_153550/) gives
\[
 n\ll_{b,c}\Delta\log(2n).
\]
Indeed the nonzero logarithm is exponentially small in \(n\), the product of modified heights is \(O_{b,c}(\Delta)\), and the logarithm of the maximum coefficient is \(O_{b,c}(\log n)\). The class number formula and genus theory now give (3). For odd \(b\) coprime to \(c\), \(\mathbf f=0\). The valuation lattice is one-dimensional; in the real case the rank-two reduced-basis Laurent argument above applies verbatim, and in the imaginary case the unit-circle argument applies to its single generator modulo torsion. This removes the extra logarithm.

## Distinct kernels at large exponents

For every fixed nonzero \(c\) and prime \(q\), the parity kernels of \(q^n+c\) are pairwise distinct at sufficiently large exponents. The threshold can be taken uniform in \(q\) for a fixed shift. More generally, take any fixed finite set of shifts \(c_i=\sigma c_0 w_i^2\) of the same sign and squareclass, with \(q\nmid c_i\). Distinct pairs \((n,c_i)\) with sufficiently large \(n\) have distinct kernels, uniformly in \(q\).

Suppose two such pairs, with exponents \(m\le n\), have the same \(D\) and therefore the same quadratic field. Fix one of its primes above \(q\). The two elements in (2) have signed valuations \(k_j=\pm(j-\delta)\), where \(\delta=2\) for \(q=2\) and \(\delta=0\) otherwise. Their small real logarithms in the real field, or their small principal angles in the imaginary field, are denoted by \(\lambda_j\). In the real case, their lattice determinant is either zero or has absolute value at least its covolume \(\Delta\). On the other hand its absolute value is \(O(n\log q\,q^{-m/2})\), whereas the height argument gave \(n\log q\ll\Delta\). So it must be zero. In the imaginary case the valuation step \(a\) divides \(|k_m|\), and the logarithm bound gave \(n\ll a\), so \(n\ll m\). The element \(\eta_m^{k_n}\eta_n^{-k_m}\) has valuation zero at both split primes and is a root of unity. The angle expression \(k_n\lambda_m-k_m\lambda_n\) is \(O(nq^{-m/2})\), hence for large \(m\) it must be exactly zero. In the real case the determinant gives the same equation.

Choose the sign of the imaginary square root consistently for both rows. Then the two logarithms or angles have the same sign; hence zero requires equal signs for \(k_m,k_n\). For the shift \(c_i\), the absolute logarithm for the positive sign is \(2\operatorname{arsinh}(\sqrt{c_0}w_iq^{-j/2})\), and the absolute angle for the negative sign is \(2\arcsin(\sqrt{c_0}w_iq^{-j/2})\). Thus each is \(2\sqrt{c_0}w_i q^{-j/2}(1+O(q^{-j}))\). The equality of ratios to \(j-\delta\) implies \(n-m\) is bounded in terms of the finite menu, and if \(n>m\) then \(q\) is bounded too. Along any infinite sequence of collisions, fix \(h=n-m\), the two shifts, and (when \(h>0\)) \(q\); the ratio equality tends to \(w_n/w_m=q^{h/2}\). For \(h>0\) this contradicts \(q\nmid w_i\); for \(h=0\) it forces identical shifts. The case of one shift divisible by \(q\) is reduced as before by stripping its fixed \(q\)-power. There are only finitely many such primes for each shift.

## Growing square multipliers in the shift

If \(c=\sigma c_0 w^2\) with \(c_0\) fixed squarefree, \(q\nmid c_0w\), and \(1\le w\le q^{(1/2-\epsilon)n}\) for fixed \(\epsilon>0\), the same prime-base kernel bound (1) remains valid with constants depending on \(c_0,\epsilon\), not on \(w\) or \(q\). The norm and the valuations in the quadratic construction have the same form, and the small logarithm changes from \(O_c(q^{-n/2})\) to \(O_{c_0}(q^{-\epsilon n})\), which still suffices for the normalized logarithm argument. In the real degenerate case \(c_0D=1\), the factorization into \(y\pm w\) forces \(w\) comparable to \(q^n\) (also when \(q=2\), where the smaller factor is 2), contrary to the assumed scale. This is a moving-shift statement and does not settle any squarefree-infinitude question.

## Bounded kernel multiplicity for composite bases

For any fixed \(b,c\), each kernel occurs at most \(2^{\omega(b)+1}\) times among sufficiently large exponents of \(b^n+c\). For odd \(b\) coprime to \(c\), the bound can be \(2^{\omega(b)}\).

Fix a kernel and choose one split prime above each \(q\mid b\). Split the exponents by the signs of their valuations at these primes. In each fixed sign pattern the valuation vectors are \(\mathbf k_j=j\mathbf e+\mathbf f\), with the fixed sign changes absorbed into the vectors. The small real logarithm (or the absolute principal angle) is \(2\operatorname{arsinh}(C b^{-j/2})\) in the real case and \(2\arcsin(C b^{-j/2})\) in the imaginary case, for a fixed \(C>0\). Both functions are strictly convex at large \(j\), and positive and decreasing.

If the valuation span has rank one, the preceding same-field determinant or unit-circle ratio argument allows at most one large exponent in the pattern: the scalar valuation is a fixed nonzero multiple of \(j+\kappa\), and the ratio of the small logarithm or angle to \(j+\kappa\) is strictly decreasing eventually.

Suppose the valuation rank is two and there are three exponents \(j_1<j_2<j_3\). In the real case the three logarithm-lattice vectors have nonzero determinant by strict convexity, since their valuation projections are affine in \(j\). Its magnitude is \(O_{b,c}(j_3 b^{-j_1/2})\) by expansion along the logarithm coordinate (the affine increments make the two-by-two valuation minors \(O_{b,c}(j_3)\)). Therefore \(\Delta\ll_{b,c}j_3 b^{-j_1/2}\). But the logarithm estimate gave \(j_3\ll_{b,c}\Delta\log j_3\). Since the common kernel is at most \(b^{j_1}+|c|\), equation (3) also gives \(\log j_3\ll_{b,c} j_1\). Combining leads to a contradiction as \(j_1\to\infty\).

In the imaginary case, let \(T_0>0\) be the step of the valuation lattice in the \(\mathbf e\)-direction: its intersection with that line is \(\mathbb Z T_0\mathbf e\). The projection onto the \(\mathbf f\)-coordinate is a discrete subgroup of \(\mathbb Q\), with denominators bounded in terms of the fixed integer vectors, and contains 1 from every row. Thus the lattice covolume is \(\asymp_{b,c}T_0\), giving \(j_3/T_0\ll_{b,c}\log j_3\). The integers
\[
 (j_2-j_3)/T_0,\quad (j_3-j_1)/T_0,\quad (j_1-j_2)/T_0
\]
annihilate the three valuation vectors. The corresponding product of the norm-one elements is a root of unity. Its argument is congruent to the same weighted sum of their principal angles, which is nonzero by strict convexity and has absolute size \(O_{b,c}((\log j_3)b^{-j_1/2})\). As above \(\log j_3=O_{b,c}(j_1)\), making this strictly between zero and the first nonzero root-of-unity argument for large \(j_1\). This contradiction proves at most two exponents per pattern. For odd coprime bases the valuation rank is one, as asserted.

### Uniformity for odd bases coprime to the shift

The stronger bound (1) for odd \(b\) coprime to \(c\) is in fact uniform in \(b\). Write \(b=B^g\), with \(g\) the greatest common divisor of the exponents of its prime factors. The primitive valuation direction \((v_q B)_{q\mid B}\) has weighted length \(\sum_{q\mid B}v_q(B)\log q=\log B\); in that coordinate the actual valuation vector has scalar \(gn\). Use the norm-one \(S\)-unit group with valuations restricted to this single direction. A generator of a principal power of the corresponding split-ideal product, divided by its conjugate, again bounds the lattice step by the order of one ideal class. In the real case the log lattice has covolume \(O(tR_K\log B)\) and element length \(O_c(gn\log B)\); in the imaginary case the scalar step \(a\le t\) gives generator height \(a\log B/2\). The same normalized two-logarithm arguments give \(gn\ll_c tR_K\) or \(gn\ll_c t\), respectively, with no dependence on the number or sizes of primes in \(B\). This actually puts \(gn\) in place of \(n\) in (1). The degenerate positive kernel case is treated uniformly by \((y-w)(y+w)=b^n\): at most one of these factors can be divisible by any prime of \(b\), because \((b,c)=1\); if both are nontrivial they are coprime up to the fixed factor \(2w\), and their product is a perfect \(n\)-th power with coprime factors after removing that fixed part. Since \(b\) is odd and coprime to \(w\), the factors are odd and coprime, so each is an \(n\)-th power. The fixed difference \(2w\) then bounds \(n\).


## A double-logarithmic loss outside a power-small exceptional set

For fixed \(c\ne0\) and fixed prime \(q\) (also fixed odd \(b\) coprime to \(c\) in place of \(q\)), for every \(\epsilon>0\) all but \(O_{q,c,\epsilon}(X^\epsilon)\) exponents \(n\in[X,2X]\) satisfy
\[
 D_n\gg_{q,c,\epsilon}\frac{n^2}{(\log\log(3n))^2},
 \qquad D_n=\operatorname{sf}(q^n+c).
\]
For these exponents every square divisor \(d^2\mid q^n+c\) has \(d\ll_{q,c,\epsilon}q^{n/2}\log\log(3n)/n\). This is an unconditional near-root result.

Only \(D_n\le X^2\) need testing. The associated quadratic field discriminant then has absolute value at most a fixed multiple \(Q\) of \(X^2\). By [Granville and Soundararajan, Proposition 2.2](https://arxiv.org/pdf/math/0206031), for every fixed large \(A\) all but \(Q^{2/A+o(1)}\) primitive characters of conductor at most \(Q\) have \(L(1,\chi)\) given, up to bounded relative error, by their Euler product through \((\log Q)^A\). Mertens' product bounds the latter by \(O_A(\log\log Q)\). For a fixed base and shift each field can occur only a bounded number of times by the kernel multiplicity proved above: the fixed signed squarefree part of the shift and the normalized kernel determine one another given the field. If the base divides the shift, first perform the fixed prime-power stripping as above. Thus the exceptional field set covers only \(O_{q,c,\epsilon}(X^\epsilon)\) exponents when \(A\) is sufficiently large. On the others use \(n\,2^{\omega(D_n)}\ll_c\sqrt{D_n}L(1,\chi_K)\), established before the trivial class-number bound. The identical double-logarithmic bound follows pointwise under Dirichlet GRH by Littlewood's \(L(1,\chi)\) estimate, also recalled in the same source.

## Denser parity support on many actual rows

For \(c\in\{-1,1\}\), any fixed \(0<\rho<1\), and some \(b_\rho>0\), at least \(\gg_\rho X^{1-\rho}\) exponents \(n\in[X,2X]\) satisfy
\[
 \operatorname{sf}(2^n+c)\ge
   X^2\exp\!\left(b_\rho\frac{\log X}{\log\log X}\right).
\]
This is unconditional. For any fixed positive \(c\) the identical conclusion uses the independently checked Dedekind ERH input cited in [the exact-valuation result](shifted-powers-many-prescribed-valuation-primes.md).

Indeed impose valuation one at \(k\gg_\rho\log X/\log\log X\) distinct primes by the compatibility and progression construction in that note, with progression modulus at most \(X^\rho\). For \(c=-1\) every ordinary prime is eligible, since the target first residue is 1. For \(c=1\), eligible primes include the ordinary primes at which the order of 2 is even. The [base-2 ordinary lower density at least \(0.3346\)](non-wieferich-density-asymmetric.md) and the [even-order density \(17/24\)](https://arxiv.org/pdf/2003.00782#page=16) force positive lower density for their intersection (only a bound greater than \(7/24\) is needed; the established \(33.46\%\) is not required to be strict). Each prescribed prime belongs to \(D_n\), hence \(\omega(D_n)\ge k\). If \(D_n>X^3\), the stated bound already holds. Otherwise the pointwise genus-refined bound (1) gives \(D_n\gg_\rho X^2 4^k/(\log X)^2\), which suffices after decreasing \(b_\rho\). These bounds exclude a near-root band on actual rows, but do not exclude intermediate square divisors.
