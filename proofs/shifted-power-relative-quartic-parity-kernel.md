# A relative quartic parity-kernel bound for actual squares of shifted powers

*AI-assisted proof note.* For every \(Q^2\mid 2^n+3\), write \(J=(2^n+3)/Q^2\), and let \(r\ge0\) be the smallest integer for which \(4^rJ\ge Q^2\). Then
\[
 \operatorname{sf}\bigl((4^rJ-Q^2)^2+12\cdot4^r\bigr)
 \gg \frac{n^2}{\log^2(2n)}
\]
for all sufficiently large \(n\), uniformly in \(Q\). Here \(\operatorname{sf}\) is the product of primes of odd valuation. If \(Q^4\le2^n+3\), no rescaling is needed: \(r=0\). This includes every polynomial-size square-divisor owner for large \(n\). Independently, with no rescaling at any owner height, \(\operatorname{sf}((J-Q^2)^2+12)\gg n^2/\log^4(2n)\). These bounds concern auxiliary cofactors and do not exclude generic square divisors.

## The quartic and its two quadratic bases

Put \(B=4^rJ-Q^2\), \(C=3\cdot4^r\), and
\[
 f(T)=T^4+BT^2-C,\qquad f(Q)=2^{n+2r}.
\]
Let \(\alpha>0>\alpha'\) be the roots of \(T^2+BT-C\), \(L=\mathbb Q(\alpha)\), \(u^2=\alpha\), \(v^2=\alpha'\), and \(K=\mathbb Q(u)\).

The quadratic is nonsplit for sufficiently large \(n\). For \(r=0\), since \(n\ge3\) and \(Q\) is odd, \(B\equiv2\bmod8\). If \(B^2+12\) is a square, factoring the difference of two squares gives \(|B|=2\), and hence \(B=2\). But then \((Q^2-1)(Q^2+3)=2^n\) would force \(Q^2+3=4\) by its 2-adic valuation, which is impossible. For \(r\ge1\), \(B\) is odd. In the putative split case the two integral roots have opposite parity, and both \(Q^2-\alpha\) and \(Q^2-\alpha'\) are positive powers of 2. Thus the even root must be \(Q^2-1\). Its product with the odd root is \(-3\cdot4^r\), so it is \(4^r d\) with \(d=1\) or \(3\). The other factor \(Q^2+3/d=4^r d+1+3/d\) would have to be \(2^{n+2r}\), again impossible for large \(n\). Thus \(L\) is real quadratic. Since \(\operatorname N_{L/\mathbb Q}\alpha=-C<0\), \(\alpha\) is not a square in \(L\), so \(K/L\) is quadratic, and \(K\) has signature \((2,1)\).

For even \(n\), \(B\equiv0\bmod3\) so the quartic is 3-Eisenstein. If \(K/\mathbb Q\) were Galois, the totally ramified tame degree-four extension over \(\mathbb Q_3\) would require \(4\mid3-1\). For odd \(n\), \(B\equiv1\bmod3\), so 3 splits in \(L\), where one root above 3 has valuation one and the other valuation zero. The quadratic \(K/L\) ramifies at exactly one of the two primes above 3, again ruling out \(K/\mathbb Q\) Galois. Both arguments show that \(K/L\) is ramified at 3. Since the splitting-field group acts transitively by signed permutations of the two root-pairs \(\{\pm u\},\{\pm v\}\), it is \(D_4\).

Write \(D=\operatorname{sf}(B^2+4C)\); then \(|D_L|\asymp D\). Away from 2 and 3, \(\alpha\) is a unit, so adjoining its square root is unramified. Fixed local degrees bound the finitely many remaining relative discriminant exponents, uniformly in \(r\). Hence \(|D_K|/|D_L|\asymp D\). Crucially, there is a second quadratic base:
\[
 \omega=uv,\quad F=\mathbb Q(\omega)=\mathbb Q(\sqrt{-3}),\quad
 M=\mathbb Q(u+v),\quad (u+v)^2=-B+2\omega .
\]
Here \(M/F\) is quadratic, since \(D_4\) acts transitively on the four distinct sums \(\pm u\pm v\). The differences of the permutation representations for \(K,L\) and for \(M,F\) are both the unique irreducible two-dimensional representation of \(D_4\): on each four-element orbit one takes the complement of functions constant on the two opposite pairs. Equivalently the stabilizers of \(u\) and of \(u+v\) are reflections, each with a one-dimensional invariant space in that representation. Artin factorization therefore gives
\[
 \frac{\zeta_K(s)}{\zeta_L(s)}=\frac{\zeta_M(s)}{\zeta_F(s)}=L_F(s,\chi)
\]
with \(\chi\) the nontrivial quadratic Hecke character of \(M/F\). The conductor in the analytic functional equation is \(A=|D_M|/|D_F|=|D_K|/|D_L|\asymp D\) by the conductor–discriminant formula.

Over the **fixed** field \(F\), \(L_F(1,\chi)\ll\log(2A)\) effectively. One proof is to smooth the ideal sum \(\sum_{\mathfrak a}\chi(\mathfrak a)e^{-\mathrm N\mathfrak a/X}/\mathrm N\mathfrak a\). Its absolute value is \(O_F(\log(2X))\) because the number of ideals of norm at most \(t\) in this fixed field is \(O_F(t)\). In its Mellin integral move to \(\Re z=-1/2\); the only crossed pole is at zero, with residue \(L_F(1,\chi)\). The functional equation, Euler bound on the right, and convexity give a polynomial bound in \(A\) and \(1+|\Im z|\) for the Hecke function on the new line. Rapid gamma decay and \(X=(2A)^K\) for a sufficiently large fixed \(K\) make the new integral \(O(1)\). The analytic class-number formula consequently yields
\[
 \frac{h_K R_K}{h_LR_L}\ll \sqrt D\,\log(2D).
\]

## A rank-two relative unit argument

Choose the positive square root \(u>0\). The element
\[
 \gamma=\frac{Q-u}{Q+u}
\]
is a relative norm-one unit supported only at the primes over 2: both numerator and denominator are algebraic integers whose norms to \(\mathbb Q\) equal \(f(Q)\). It is positive and nonidentity. It approaches 1 exponentially uniformly in \(Q\). To see this, normalize by \(U=Q/C^{1/4}\), \(V=B/C^{1/2}\), so \(U^4+VU^2=(2^n+3)/3\). The positive root of \(Z^2+VZ-1\) is at most 1 and is \(O(1/V)\) when \(V\) is large. If \(U\le\eta 2^{n/4}\) for sufficiently small fixed \(\eta>0\), then \(V\gg2^n/U^2\), giving \(u/Q\ll2^{-n/2}\). Otherwise \(u/Q\ll2^{-n/4}\). Also \(r=O(n)\) by the choice of \(r\), so \(h(\gamma)=O(n)\).

The ordinary relative unit rank is one. Only one place of \(L\) over 2 can contribute a relative finite coordinate for \(\gamma\). This is immediate if only one such place exists. For \(r\ge1\), the quadratic polynomial splits at 2 into an odd root and an even root. At the even-root place \(Q^2-\alpha\) is a unit, so both \(Q-u\) and \(Q+u\) are units there. For \(r=0\) and split 2, the roots differ by \(4\) times a 2-adic unit since \(B\equiv2\bmod8\). Thus the two valuations of \(Q^2-\alpha\) sum to \(n\) and have minimum 2 for \(n>4\). At the smaller-valuation place, if \(K/L\) splits then \(Q-u\) and \(Q+u\) are both even and their valuations sum to 2, so the ratio has valuation zero. If \(K/L\) does not split, relative norm one already forces valuation zero there.

Take \(S_L\) to contain only the possible active dyadic place and \(S_K\) the places above it; use empty finite sets if no place is active. The relative norm-one \(S\)-unit logarithmic lattice has rank at most two and covolume \(W\ll h_KR_K/(h_LR_L)\). Here are the index details. The log norm map has image containing twice the \(S_L\)-unit lattice, since the norm of a unit from the base is its square. Hence the kernel covolume is, up to bounded local coordinate factors, at most the ratio of \(S_K\)- to \(S_L\)-regulators. The actual norm-one lattice differs from the log kernel by bounded torsion index. The ideal-class norm is surjective because \(K/L\) is quadratic and ramified at 3: it is disjoint from the ordinary Hilbert class field, so Chebotarev gives a prime in each ideal class splitting in \(K\). Surjectivity descends to the \(S\)-class groups. The regulator identity \(h_{H,S}R_{H,S}\asymp h_HR_H\) for these dyadic sets (the \(\log \mathrm N\mathfrak p\) weights are bounded) therefore bounds the regulator ratio by \(O(h_KR_K/(h_LR_L))\), as claimed.

Choose a reduced basis with heights \(H_i\) (at least a fixed positive constant), product \(O(W)\), and exponents \(O(n/H_i)\) for \(\gamma\); this follows from fixed-rank lattice reduction, height comparability and \(h(\gamma)=O(n)\). After squaring to remove signs, in rank two this is a form in two real logarithms of positive multiplicatively independent algebraic numbers. [Laurent's normalized two-logarithm bound, Corollary 2](https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/133/4/82485/linear-forms-in-two-logarithms-and-interpolation-determinants-ii) uses the cross-normalized coefficients, here of size \(O(n/(H_1H_2))\). Together with the exponential upper estimate, this gives
\[
 n\ll H_1H_2\bigl(1+\log^+(n/(H_1H_2))\bigr)^2,
 \qquad\text{so}\qquad n\ll H_1H_2\ll W.
\]
A single nonzero exponent or contributions of the same sign use the elementary height lower bound for a nonzero \(\eta-1\) in degree at most four, with the same conclusion. Now \(n\ll \sqrt D\log(2D)\) proves the bound.

Finally, taking \(r=0\) even for \(Q^4>2^n+3\) keeps the same \(D_4\) and conductor argument. Use a square root of the smaller-modulus quadratic root instead; for \(B<0\) the normalized \(U\) is already exponentially large, so the ratio is still exponentially close to one. Without the real rank-two argument one can use ordinary bounded-degree linear forms in complex logarithms on the relative \(S\)-unit lattice with all dyadic places, obtaining \(n\ll W\log(2n)\). This gives the unrescaled \(n^2/\log^4(2n)\) bound stated at the beginning.

## Every positive odd shift, and multiple fields from one owner

The adaptive bound holds for **every fixed positive odd \(c\)**. Given \(2^n+c=Q^2J\), take the least \(r\ge1\) with \(4^rJ\ge Q^2\), and set \(C=c\,4^r\), \(B=4^rJ-Q^2\). Then
\[
 \operatorname{sf}(B^2+4C)\gg_c n^2/\log^2(2n).
\]
In fact the mixed signature makes the field argument simpler. To rule out split \(L\), note again that \(B\) is odd, so the even integer root would equal \(Q^2-1\) by the positive power-of-two factors. It would have to be \(4^r d\) with \(d\) a positive divisor of \(c\), as the other root is odd. The second factor would give \(4^r(2^n-d)=1+c/d\), impossible for large \(n\). The positive and negative conjugates of \(\alpha\) give signature \((2,1)\) for \(K\), so \(K/\mathbb Q\) is not Galois and the group is again \(D_4\). The relative extension is ramified at a real place, which is enough for disjointness from the ordinary Hilbert class field and the same class norm argument. The fixed alternate quadratic base is now \(\mathbb Q(\sqrt{-c})\), and the relative discriminant is supported only at primes dividing \(2c\), with bounded local exponents. The dyadic rank, archimedean estimates and real two-logarithm proof are unchanged. For \(c=3\) the earlier \(r=0\) statement remains available below the fourth root.

For fixed \(A>0\), suppose additionally \(Q\le n^A\). This **one** actual square owner forces many distinct quadratic fields satisfying related bounds. Fix \(0<\tau<1\), let \(\ell\asymp \exp(n^\tau)\) run over odd primes not dividing \(cQ\), and take \(a=(2\ell)^2\), \(B_a=aJ-Q^2\). Then all the fields
\[
 L_a=\mathbb Q\bigl(\sqrt{B_a^2+4ca}\bigr)
\]
are distinct for sufficiently large \(n\), and their parity kernels satisfy \(\operatorname{sf}(B_a^2+4ca)\gg_{c,A,\tau}n^{2-2\tau}/\log^4(2n)\). In particular their number is \(\gg \exp(n^\tau)/n^\tau\), when the prime interval is \([\exp(n^\tau),2\exp(n^\tau)]\).

Here \(B_a\ge aJ/2\), so the positive quadratic root is less than \(2c/J<1\); the monic quadratic cannot split rationally. At \(\ell\), the roots reduce to \(0,Q^2\), and their valuations at the two respective places are 2 and 0. The relative square-root extension is unramified there (odd residue characteristic and even valuation). The norm of \(Q\pm u\) is now \(a2^n\), and again only one base place at each of \(2,\ell\) can contribute to the ratio's relative finite valuations: at the place with the even or \(\ell\)-divisible root, \(Q^2-\alpha\) is a unit. The fixed-base conductor argument thus gives the same class-number–regulator ratio as before. In the relative \(S\)-unit covolume one incurs at most one factor \(\log(2\ell)\): the norm-place weights over \(\ell\) occur at most twice in the numerator and once in the denominator, and their residue degrees are bounded. Apply ordinary fixed-degree logarithmic forms, of bounded rank, using \(h(\gamma)=O(n)\). This gives \(n\ll\sqrt{D_a}\log(2D_a)\log(2\ell)\log(2n)\) for \(D_a=\operatorname{sf}(B_a^2+4ca)\), implying the claimed lower bound.

If \(D_a=D_{a'}=D\) for distinct \(a,a'\), write \(B_i^2+4ci=D U_i^2\) for \(i=a,a'\). Since \(\sqrt{B_i^2+4ci}-B_i=O_c(1/J)\), one has
\[
 \sqrt D(a'U_a-aU_{a'})=(a-a')Q^2+O_c(\max(a,a')/J).
\]
The norm of \((a-a')Q^2+\sqrt D(a'U_a-aU_{a'})\) is a nonzero integer, because \(D\) is nonsquare and \(a\ne a'\). Yet the last estimate makes its absolute value \(O_c(\max(a,a')^2 Q^4/(2^n+c))=o(1)\). This contradiction proves distinctness. It does not imply independence of the fields, or exclude the original square owner.

### Two refinements

For fixed positive \(c\equiv1,3,5\bmod8\), the real rank-two result also holds **without rescaling** whenever \(Q^4\le2^n+c\). The nonsplit check in this range is simple: \(B=J-Q^2\ge0\), so if the quadratic split integrally its positive root would be an integer between 1 and \(\sqrt c\), and the other root would have modulus at most \(c\). The two positive powers of 2 given by subtracting these roots from \(Q^2\) would differ by a nonzero bounded integer; their product could not grow without bound. The mixed-signature argument then applies. At split 2 the two roots differ by \(2\sqrt{(B/2)^2+c}\). Since \(B\equiv c-1\bmod 8\), their difference has valuation one for \(c\equiv1,5\bmod8\), and valuation two for \(c\equiv3\bmod8\). The two valuations of \(Q^2-\alpha\) sum to \(n\); at the lower-valuation place they thus equal one or two. If the relative extension splits there, both \(Q\pm u\) are even, making the value one impossible and the value two give equal valuations. If it does not split, norm one suffices. Thus there is still at most one active 2-adic place. For \(c\equiv7\bmod8\) use adaptive rescaling instead.

**Conditional refinement.** Under GRH for the two Dedekind zeta functions of \(M,F\), the fixed-base quotient satisfies \(L_F(1,\chi)\ll_c\log\log(9A)\). Subtract their GRH prime ideal estimates, use the Euler logarithm at \(s>1\), and partially sum past \(y=(\log(9A))^4\), as in the [general shifted-power discriminator note](shifted-power-cofactor-discriminant.md#optional-conditional-logarithmic-improvement). The tail at \(s=1\) is bounded. For the short Euler sum, use the prime ideals of the **fixed** base \(F\) directly: the first powers contribute at most \(\sum_{\mathrm N\mathfrak p\le y}1/\mathrm N\mathfrak p=\log\log y+O_c(1)\) by fixed-field Mertens, and the higher powers contribute \(O_c(1)\). Hence \(L_F(1,\chi)\ll_c\log\log(9A)\). The adaptive rank-two estimate consequently improves conditionally to \(D\gg_c n^2/(\log\log(9n))^2\). The unconditional bound above does not assume GRH.

## Exact dyadic class orders for the shift \(+3\)

Keep \(c=3\), and take any \(r\ge1\), \(r=O(n)\), with \(4^rJ\ge Q^2\). Put \(M_0=n+2r\). Since \(B\) is odd, 2 splits in \(L\); let \(\mathfrak P\) be the place where \(\alpha\) is a unit. The exact ideal relations are
\[
 (Q^2-\alpha)=\mathfrak P^{M_0},\qquad
 (\alpha)=\bar{\mathfrak P}^{2r}\mathfrak r ,
\]
where \(\mathfrak r\) has degree one above 3. The first relation follows from the norm and the even root at the other dyadic place; the second follows from \(\operatorname N\alpha=-3\cdot4^r\). Accordingly \(t=\operatorname{ord}[\mathfrak P]\) divides \(M_0\), and \([\mathfrak r]=[\mathfrak P]^{2r}\). For even \(n\), \(\mathfrak r\) is ramified, so \(t\mid4r\) as well.

In \(K/L\), the active place splits because \(\alpha\equiv Q^2\bmod 2^{M_0}\) there and \(Q\) is odd. Write its primes as \(\mathfrak U,\tau\mathfrak U\). The two local valuations of \(Q-u,Q+u\) at the active dyadic place sum to \(M_0\) and have minimum one, because their difference is \(2u\). Thus the divisor of \(\gamma=(Q-u)/(Q+u)\) is \((\mathfrak U/\tau\mathfrak U)^{\pm(M_0-2)}\). The class order \(w=\operatorname{ord}[\mathfrak U/\tau\mathfrak U]\) divides \(M_0-2\); in particular \(\gcd(t,w)\le2\).

This order also gives the more tailored estimate
\[
 n\ll w\,R_K/R_L.
\]
Indeed if \(\theta\) generates \((\mathfrak U/\tau\mathfrak U)^w\), its norm to \(L\) is an ordinary unit, and \(\theta^2/\operatorname N_{K/L}\theta\) has norm one and finite exponent \(2w\). The restricted relative unit lattice therefore has covolume \(O(wR_K/R_L)\), and the same real two-logarithm proof applies. If \(M_0-2\) is a prime or twice an odd prime, either \(R_K/R_L\gg n\) or the large prime divides \(h_K/h_L\), since this class is in the kernel of the surjective ideal-class norm.

For even \(n\) and polynomial-size \(Q\), choose \(r=1\) for \(n\equiv0\bmod4\) and \(r=2\) for \(n\equiv2\bmod4\). Then \(t\le2\), so both \(\mathfrak P^2\) and \(\mathfrak r\) are principal. They have generators of norms \(+4\) and \(-3\), respectively. The first sign follows by reducing the unit norm at the ramified prime above 3. For the second, the discriminant kernel satisfies \(v_3(D)=1\) and \(D/3\equiv1\bmod3\), by reducing \((B^2+12\cdot4^r)/3\) and removing a square. Writing a generator of \(\mathfrak r\) as \((x+y\sqrt D)/2\), one has \(3\mid x\) and \(3\nmid y\). Dividing the norm equation by 3 and reducing modulo 3 forces the negative sign. These are necessary class and norm restrictions on the auxiliary fields, not an exclusion of square owners.

## A genus-theoretic factor in the adaptive bound

For every fixed positive odd \(c\) and the adaptive choice \(r\ge1\) above, the bound strengthens to
\[
 n\,2^{\omega(D)}\ll_c \sqrt D\,\log(2D),
 \qquad D=\operatorname{sf}\bigl((4^rJ-Q^2)^2+4c\cdot4^r\bigr).
\]
Under the separately stated GRH hypothesis one may replace \(\log(2D)\) by \(\log\log(9D)\). This restriction is on the auxiliary kernel of a genuine square owner.

Let \(T\) be the \(D_4\) splitting field. Write \(\sigma\) for the involution fixing \(u\) and negating \(v\), \(\tau\) for the one negating \(u\) and fixing \(v\), and \(\rho\) for the swap. Thus \(K=T^{\langle\sigma\rangle}\), \(M=T^{\langle\rho\rangle}\), and \(\sigma\rho=\rho\tau\). The fixed base \(F\) of \(M/F\) is imaginary quadratic. The relative regulators satisfy \(R_K/R_L\asymp_c R_M\). Explicitly, a norm-one ordinary unit \(\theta\) of \(K/L\) maps to \(\theta\rho(\theta)\) in \(M\), with relative norm one to \(F\). At the chosen embedding \(u\) is real and \(v\) imaginary, so complex conjugation is \(\sigma\) and the equality \(\sigma\rho\theta=\rho\tau\theta=(\rho\theta)^{-1}\) gives \(|\rho\theta|=1\). Conversely a norm-one unit \(\psi\) of \(M/F\) maps to \(\psi\sigma(\psi)\) in \(K\), of norm one to \(L\), since \(\sigma\tau\) is the nontrivial involution of \(M/F\). Its log is twice \(\log|\psi|\) at the chosen embedding. These two maps compare the rank-one log lattices by bounded factors; the unit norm from \(K/L\) contains squares of base units, and the base \(F\) has finite unit group.

Let \(A=[\mathfrak U/\tau\mathfrak U]\) in \(\operatorname{Cl}(K)\), of order \(w\). Here \(2\) splits in \(L\), and its active prime splits in \(K\) as in the preceding section; those local statements use only that \(c\) is odd. The bound \(n\ll wR_K/R_L\) likewise holds unchanged. Extend the class \(A\) to \(T\), and set
\[
 f=N_{T/M}j_{T/K},\qquad g=N_{T/K}j_{T/M},
\]
where \(j\) denotes extension of ideals. In additive class notation the extension of \(gf(A)\) is \((1+\sigma)(1+\rho)j(A)=2j(A)\), since \(\sigma j(A)=j(A)\) and \(\tau j(A)=-j(A)\). The extension kernel from \(K\) to \(T\) is killed by 2, so \(2gf(A)=4A\), and \(w\le4\operatorname{ord}f(A)\).

If \(t_F\) is the number of primes of \(F\) ramified in \(M/F\), [Chevalley's ambiguous class number formula](https://arxiv.org/abs/1309.1071) gives at least a constant times \(2^{t_F}\) ambiguous classes, since \(F\) is fixed with finite units. The square of each such class lies in the image of \(\operatorname{Cl}(F)\), by extension of its norm. Hence \(|\operatorname{Cl}(M)[2]|\gg_c2^{t_F}\). The common conductor \(|D_M|/|D_F|=|D_K|/|D_L|\) has every prime dividing \(D\) outside the fixed support of \(2c\), so \(t_F\ge \omega(D)-O_c(1)\). Any cyclic subgroup meets this 2-torsion in at most two elements; consequently \(w\ll_c h_M/2^{\omega(D)}\). Finally \(h_MR_M\ll_c\sqrt D\log(2D)\) by the fixed-base Hecke bound, giving the result.

For an **odd prime exponent \(n\)** and polynomial-size \(Q\), take \(r=1\). Then the relative class order \(w\) divides \(n\), because \(M_0-2=n\) in the dyadic ideal formula (which continues to hold for the active place for any fixed positive odd \(c\)). Either \(w=1\) and \(R_M\gg_c n\), or \(w=n\) and \(\sqrt D\gg_c n\,2^{\omega(D)}\). To see the latter without a logarithmic loss, \(M\) has only one quadratic subfield, \(F\), by the \(D_4\) reflection stabilizer. That imaginary quadratic field has only torsion units. Thus a fundamental non-torsion unit of \(M\) generates \(M\); the discriminant-height bound for its minimal polynomial implies \(R_M\gg_c\log(2D)\). The class-number formula and the fixed-field \(L(1)\) bound then give \(h_M\ll_c\sqrt D\), and the cyclic class-order estimate proves the dichotomy. Neither branch excludes a generic square owner.
