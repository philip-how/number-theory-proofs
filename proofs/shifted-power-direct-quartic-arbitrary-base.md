# A one-dimensional valuation argument for actual squares in shifted powers

*AI-assisted proof note.* Fix integers \(q\ge2,\ c>0\) with \((q,c)=1\). Let \(Q^2\mid q^n+c\), write \(J=(q^n+c)/Q^2\), and choose the least \(r\ge1\) for which \(a=q^{2r}\) satisfies \(aJ\ge2Q^2\). Set
\[
 B=aJ-Q^2,\qquad C=ca,\qquad D=\operatorname{sf}(B^2+4C).
\]
For all sufficiently large \(n\), uniformly in the actual square divisor \(Q^2\),
\[
 n\,2^{\omega(D)}\ll_{q,c}
 \begin{cases}
 \sqrt D\,\log(2D),&q\text{ odd or a power of }2,\\
 \sqrt D\,\log(2D)\log(2n),&q\text{ even and divisible by an odd prime}.
 \end{cases}
\]
This extends the [binary genus bound](shifted-power-relative-quartic-parity-kernel.md) to other bases. It is a restriction on an auxiliary parity kernel, not a bound on the number of square divisors.

## The auxiliary field

Let \(\alpha>0>\alpha'\) be the roots of \(T^2+BT-C\), and \(L=\mathbb Q(\alpha)\). The quadratic does not split for large \(n\). If \(\alpha\) were an integer, \(\alpha\le C/B\le 2c/J\) would make \(\alpha,J\) bounded. Its equation gives
\[
 \alpha q^n=h(aJ+\alpha),\qquad h=J\alpha-c>0.
\]
In this bounded-\(J\) case \(r\) tends to infinity. At any \(\ell\mid q\), the valuation of \(aJ+\alpha\) would eventually equal that of \(\alpha\), forcing \(n v_\ell(q)=v_\ell(h)\), contrary to bounded \(h\).

Take \(u^2=\alpha,\ v^2=\alpha'\), with \(u>0\), \(v\) imaginary. The quartic \(\mathbb Q(u)\) has signature \((2,1)\), so it is non-Galois and the splitting field \(T=\mathbb Q(u,v)\) has group \(D_4\) acting by signed swaps of the two roots. Set
\[
 \omega=uv=q^r\sqrt{-c},\quad F=\mathbb Q(\omega),\quad
 M=\mathbb Q(u+v).
\]
Here \(F\) is a fixed imaginary quadratic field and \(M/F\) is quadratic, since \((u+v)^2=-B+2\omega\) and the four sign choices for \(u+v\) are distinct. If \(\sigma\) negates \(v\), \(\tau\) negates \(u\), and \(\rho\) swaps \(u,v\), then \(\operatorname{Gal}(T/M)=\langle\rho\rangle\); the nontrivial involution of \(M/F\), denoted by \(\iota\), is induced by \(\sigma\tau\).

The two induced-character differences for \(\mathbb Q(u)/L\) and \(M/F\) are the unique two-dimensional irreducible representation of \(D_4\), by taking the complement of functions constant on opposite pairs in each four-element permutation representation. Thus their zeta quotients and conductors agree. The relative extension \(\mathbb Q(u)/L\) is unramified at odd places away from \(cq\), since \(\alpha\) is a unit there and the residue characteristic is not two. The conductor of \(M/F\) therefore has rational norm \(\asymp_{q,c}D\), with the same support as \(D\) outside the fixed primes dividing \(2cq\). Here we use \(|D_L|\asymp D\) and the bounded local discriminant exponents in fixed degree. If \(t_F\) is the number of primes of \(F\) ramified in \(M\), then \(t_F\ge\omega(D)-O_{q,c}(1)\). As in the [binary proof](shifted-power-relative-quartic-parity-kernel.md), fixed-base Hecke smoothing at \(s=1\) gives \(h_MR_M\ll_c\sqrt D\log(2D)\), and the [ambiguous class number formula](https://arxiv.org/abs/1309.1071) gives \(|\operatorname{Cl}(M)[2]|\gg_c2^{t_F}\): ambiguous classes square into the image of the fixed class group of \(F\).

## The relative unit and its valuation line

The element
\[
 Z=(Q-u)(Q-v)=Q^2+\omega-Q(u+v)\in M
\]
has norm \(a q^n\) over \(F\). Put \(\eta=Z/Z^\iota\), a relative norm-one unit supported only above \(q\). In the chosen complex embedding,
\[
 |\eta|=\frac{Q-u}{Q+u},\qquad
 0<\frac uQ\ll_c(q^n+c)^{-1/2}.
\]
Indeed \(\alpha\le 2c/J\), and \(JQ^2=q^n+c\). In particular the nonzero real logarithm of \(|\eta|\) is exponentially small. We have \(r=O(n)\) by the choice of \(a\), so \(h(\eta)=O_{q,c}(n)\).

For any \(\ell\mid q\), \(Q,J\) are units and the \(\alpha\)-polynomial has distinct reductions \(0,Q^2\), so \(L\) splits there. At each fixed prime of \(F\) above \(\ell\), choose an extension to \(T\) on the branch where \(u\) is a unit (the swap fixes \(F\)). The element \(v\) then has positive valuation \(r v_\ell(q)\), so \(Q\pm v\) are units there. Write \(s=n+2r\). The valuations of \(Q-u,Q+u\) sum to \(s v_\ell(q)\) at the active place. At odd \(\ell\) their minimum is zero because their difference is \(2u\). At \(2\) their minimum is one for large \(n\), since \(u\) is an odd local unit, their product has large valuation, and their difference has valuation one. Thus \(Z\) and \(Z^\iota\) have unequal valuations; the prime of \(F\) must split in \(M/F\).

In each such pair of primes of \(M\) the valuation vector of \(\eta\) has opposite coefficients. On the odd primes the coefficients are \(\pm s e_{\ell} v_\ell(q)\), and on dyadic primes they are \(\pm e_2(s v_2(q)-2)\), in integer normalization, where the ramification scaling factors are bounded. The signs can be chosen separately for the pairs. There are only finitely many patterns in bounded coordinate length. Hence the vector lies on one integer line when \(q\) is odd, or when \(q\) is a pure power of two (then all factors share the coefficient \(s v_2(q)-2\)). For mixed even and odd support it lies in a lattice spanned by two fixed-pattern directions. Take the indicated line or plane, denoted by \(\mathcal V\), for each pattern.

## The unit bound

Restrict the norm-one units to those whose valuation vector belongs to \(\mathcal V\). The archimedean kernel has rank one with regulator comparable to \(R_M\), since \(F\) has finite units. The image of \(\mathcal V\) in \(\operatorname{Cl}(M)\) is a group on at most two generators. Its intersection with 2-torsion has order at most four, so its order is at most \(4h_M/|\operatorname{Cl}(M)[2]|\). This bounds the index of the principal directions in \(\mathcal V\). For any such principal direction, a generator has norm a unit of \(F\); raising to the bounded torsion order of \(F\) makes the norm one. Thus the logarithmic covolume of the restricted lattice is
\[
 W\ll_{q,c} h_M R_M/|\operatorname{Cl}(M)[2]|.
\]

The absolute-log embedding needed for real logarithmic forms is injective modulo torsion on this relative group. Indeed if \(\theta\in M\) has relative norm one and \(|\theta|=1\) in the chosen embedding, complex conjugation \(\sigma\) gives \(\sigma\theta=\theta^{-1}\), while the relative norm gives \(\sigma\tau\theta=\theta^{-1}\). Thus \(\tau\theta=\theta\); also \(\rho\theta=\theta\). These two elements generate \(D_4\), so \(\theta=\pm1\). In particular positive algebraic numbers \(\theta\sigma(\theta)\) from a lattice basis are multiplicatively independent. Their degrees are bounded and their heights are at most twice those of the corresponding units.

For a reduced basis of logarithmic heights \(H_i\), the product of heights is \(O_{q,c}(W)\) and the coordinates of \(\eta\) are \(O_{q,c}(n/H_i)\). For rank at most two, use [Laurent's normalized real two-logarithm bound](https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/133/4/82485/linear-forms-in-two-logarithms-and-interpolation-determinants-ii), applied to the positive algebraic absolute squares, with normalized coefficient size \(O(n/(H_1H_2))\). Rank one or a sum of like signs uses the elementary height bound. The exponential closeness forces \(n\ll W\). For rank three the ordinary bounded-degree logarithm estimate gives \(n\ll W\log(2n)\). The class-number and genus bounds above now give the assertion.


## Why rational coefficient tuning is a genus-one problem

One cannot remove the varying parity kernel by a nonconstant rational parametrization at fixed \(n,Q,J\). Indeed if the square multiplier can be any \(a=t^2\), prescribing squareclass \(D_0\ne0\) asks for a point on
\[
 D_0 z^2=(Jt^2-Q^2)^2+4ct^2 .
\]
This is a genus-one curve: over \(\mathbb Q(\sqrt{D_0})\) replace \(z\) by \(z\sqrt{D_0}\), so it suffices to consider \(D_0=1\). Write \(N=q^n+c=JQ^2\) and
\[
 X=J(z-Jt^2+Q^2)/2,\qquad Z=Jt .
\]
The quartic equation becomes \((X-c)Z^2=X(N-X)\). Setting \(U=c-X,\ Y=(X-c)Z\) gives a birational map to
\[
 Y^2=U(U-c)(U+q^n).
\]
The three roots are distinct. In particular a nonconstant rational parametrization would give a nonconstant map from the projective line to a smooth genus-one curve, impossible by Riemann–Hurwitz. This reformulation is independent of the choice of the actual square owner \(Q\). It does **not** rule out isolated rational coefficients or provide a count of prime-square witnesses.
