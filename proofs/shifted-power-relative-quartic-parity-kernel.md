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
