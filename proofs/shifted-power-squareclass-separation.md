# Square-class separation across shifted powers and shift menus

*AI-assisted proof note, 16 December 2026. These are separation statements for the parity kernels of actual values. They neither identify a squarefree row nor settle either fixed-shift question.*

Let \(b=q^e\) be a prime power, \(c_0\ne0\) fixed and coprime to \(q\), and \(w,z\) positive integers coprime to \(q\). Suppose two different labelled terms \(b^m+c_0 w^2\), \(b^n+c_0 z^2\), \(n\ge m\), are positive and have the same parity kernel \(D\). Let \(W=\max(w,z)\), and assume \(W^2\le b^n\). Then
\[
 n\ \ge\ 2m+\log_b D-2\log_b W-O_{b,c_0}(1).       \tag{1}
\]
The estimate does not require that the exponents have the same parity. For a fixed finite menu of shifts in one rational square class it implies pairwise distinct kernels throughout every sufficiently late interval \(N\le n\le2N\). It also applies to moving exponentially large menus, as quantified below.

## Proof

Write \(b^m+c_0w^2=Dy^2\), \(b^n+c_0z^2=DY^2\). Multiplying the equations so that the shifts cancel gives
\[
 D(wY-zy)(wY+zy)=w^2 b^n-z^2 b^m.
\]
Since the original shifts are \(q\)-units, each of \(D,y,Y\) is a \(q\)-unit. If \(n>m\), the right side has \(q\)-valuation exactly \(em\). If \(n=m\), different labels mean \(w\ne z\), and the valuation is \(em+v_q(w^2-z^2)\ge em\). For odd \(q\) at most one of the factors on the left is divisible by \(q\), as their sum is the \(q\)-unit \(2wY\). For \(q=2\), exactly one has valuation one and the other holds the remaining powers of two, since \(wY\) and \(zy\) are odd. In both cases their maximum absolute value is at least \(b^m/q\).

On the other hand both factors are bounded by \(wY+zy\ll_{c_0} W b^{n/2}/\sqrt D\), since \(W^2\le b^n\). Comparing the two bounds gives (1). For fixed shifts the parity kernels tend to infinity by the [pointwise bound](shifted-powers-pointwise-square-kernel.md), uniformly over any fixed finite menu by taking the minimum of the finitely many bounds. Hence eventually \(\log_b D-2\log_b W-O_{b,c_0}(1)>0\), making any collision in \(N\le m,n\le2N\) impossible.

## Wider menus and both signs

Fix \(0<\eta<1/2\) and \(\epsilon>0\) with \(2\eta+\epsilon<1\). Take all \(q\)-coprime \(w\le b^{\eta N}\) and
\[
 N\le n\le (2-2\eta-\epsilon)N .
\]
For large \(N\) all values are positive and all labelled parity kernels are distinct: (1) would require \(n\ge(2-2\eta)N-O_{b,c_0}(1)\). Thus among this whole rectangle at most \(Y\) pairs have kernel \(\le Y\), with no need to estimate square residues for each \(w\) separately. Polynomial-size menus likewise give distinctness throughout \(N\le n\le(2-\epsilon)N\).

For dyadic powers with odd \(c_0,w\), the signs can both be included by separating them: for \(n\ge2\) the positive and negative signs have kernels congruent to \(c_0\) and \(-c_0\bmod4\), respectively, which are different. Likewise for \(q\equiv3\bmod4\) the signed families cannot share a kernel, since cancellation would require the sum of two \(q\)-unit squares to vanish modulo \(q\). This last statement is about the two signs of the square-related shifts, not a claim for arbitrary pairs of shifts.

The estimates only force large gaps between repeated kernels and limit the number of small kernels in structured menus. They do not require any of the kernels to equal the full term.

## Exponential separation for a fixed positive dyadic menu

For \(b=2\) and a fixed finite menu of positive square-related odd shifts there is a much stronger bound. Any late collision at \(m<n\) obeys
\[
 n\gg_{\rm menu} m\sqrt D,\qquad
 m\ll_{\rm menu}\log n,\qquad
 \omega(D)\ll_{\rm menu}1 .
 \tag{2}
\]
In particular, among all the labelled rows with exponent at most \(X\), all but \(O_{\rm menu}(\log X)\) contribute a parity kernel not seen on any earlier labelled row. The estimate rules out a near repetition, not a square divisor within a row.

Use the notation above with \(X_0=zy\), \(Y_0=wY\), \(C=c_0w^2z^2\), and \(c'=c_0w^2\); all four quantities are odd. Then
\[
 DX_0^2=C(1+x),\quad DY_0^2=C+w^2 2^n,\qquad x=2^m/c'.
\]
Over \(\mathbb Q_2\) let \(u=\sqrt{1+x}\equiv1\bmod4\), and \(v=\sqrt{1+w^2 2^n/C}\equiv1\bmod4\). They exist for late rows; \(v_2(u-1)=m-1\) and \(v_2(v-1)=n-1\). Thus \(Y_0/X_0=\sigma v/u\) for some \(\sigma\in\{1,-1\}\).

For \(k=2L+1\), define the integer polynomials \(A_L,B_L\) by
\((1+u)^k=A_L(x)+uB_L(x)\), separating even and odd powers of \(u\) and putting \(u^2=1+x\). Both have degree \(L\), and
\[
 A_L-uB_L=(1-u)^k,\qquad A_L^2-(1+x)B_L^2=-x^k .
 \tag{3}
\]
In particular \(v_2(A_L(x))=2L\), since \(v_2(1+u)=1\) and \(v_2(1-u)=m-1>1\). The integer
\[
 I=(c')^L\big(Y_0 A_L(x)-\sigma X_0 B_L(x)\big)
\]
therefore has valuation at least
\[
 \min(n-1+2L,\ (2L+1)(m-1)).
 \tag{4}
\]
Indeed after division by the odd unit \((c')^L\sigma X_0/u\) it is the sum \((v-1)A_L+(A_L-uB_L)\).

On the real side put \(U=\sqrt{1+x}>1\). When \(k\le U\), the difference of \((U+1)^k\) and \((U-1)^k\) gives \(A_L\le k(U+1)^{k-1}\ll k x^L\), and their sum divided by \(2U\) gives \(B_L\ll x^L\). These estimates use \((1+1/U)^k\le e\) and \((1+1/x)^L\ll1\). Thus
\[
 |I|\ll_{\rm menu} k 2^{Lm+n/2}/\sqrt D .
\]
By (1) we have \(n\ge2m\) for late rows in the fixed menu. Choose \(L=\lfloor n/(2(m-2))\rfloor\ge1\). If \(r=n/2-L(m-2)\in[0,m-2)\), the two exponents in (4) exceed \(Lm+n/2\) by \(r-1\) and \(m-1-r\), respectively. Hence \(I=0\) if \(k\le\delta_{\rm menu}\sqrt D\) for a sufficiently small fixed positive constant. This condition also ensures \(k\le U\), since \(\sqrt D\le\sqrt{c'}U\).

But \(I=0\) is impossible. Squaring the equality and using (3) gives \(w^2 2^n A_L^2=Cx^k\). Its 2-adic valuation requires \(n+4L=km\), so \((c')^L|A_L(x)|=2^{2L}z/w\). All coefficients in the even binomial sum defining \(A_L\) are positive, and its last summand gives \((c')^L A_L(x)\ge k 2^{Lm}\), contradicting this equality for late \(m\). Thus \(k>\delta_{\rm menu}\sqrt D\), which is the first inequality of (2).

The [pointwise kernel estimate](shifted-powers-pointwise-square-kernel.md) for the later row gives \(n2^{\omega(D)}\ll_{\rm menu}\sqrt D\log(2D)\). Since \(D\ll_{\rm menu}2^m\), comparison with the first inequality in (2) bounds \(\omega(D)\). Also \(D\ll_{\rm menu}(n/m)^2\) by that first inequality, so \(\log(2D)\ll\log n\); comparing again gives \(m\ll_{\rm menu}\log n\). To count repetitions up to \(X\), pair each repeated labelled row with the immediately previous labelled row of its kernel. The predecessor indices are \(O_{\rm menu}(\log X)\), apart from bounded initial exceptions; each predecessor is used at most once. This proves the stated bound.

## Higher power classes

The elementary local argument extends from parity kernels to \(r\)-free kernels for every fixed \(r\ge2\) in dyadic bases. Write the kernel of a positive integer uniquely as \(D\) in \(D y^r\), with no prime \(r\)th power dividing \(D\). For square-related shifts replace \(w^2,z^2\) by \(w^r,z^r\), and assume \(W^r\le b^n\). The same subtraction now gives
\[
 D\big((wY)^r-(zy)^r\big)=w^r b^n-z^r b^m.
\]
For odd \(r\), the valuation at 2 of the difference of \(r\)th powers of odd arguments is the valuation of their difference. For even \(r\), lifting gives the sum of the valuations of their sum and difference plus \(v_2(r)-1\); exactly one of the first two valuations is one. Thus one signed linear factor has size at least \(b^m/2^{v_2(r)}\). Its upper bound is \(O_{c_0,r}(W b^{n/r}/D^{1/r})\). Consequently
\[
 n\ge r m+\log_b D-r\log_b W-O_{b,c_0,r}(1).
\]
For an odd prime-power base the argument also works if \(\gcd(r,q-1)=1\): either argument is a \(q\)-unit, equality of their \(r\)th powers modulo \(q\) forces equality modulo \(q\), and lifting loses at most \(v_q(r)\).

For fixed shifts the \(r\)-free kernels tend to infinity. To see this for bounded \(D\), fix \(D\) and reduce \(n\) modulo \(r\); the equation \(D y^r=b^a X^r+c\) for any fixed residue \(a\) factors over a fixed field containing the \(r\)-th roots of \(D,b^a\) and unity. Its nonzero linear factors are \(S\)-units since their product is \(c\), with \(S\) fixed. After scaling by the fixed denominator, \(X\) is an \(S\)-unit as well, since \(X=b^{(n-a)/r}\). Two distinct linear factors differ by a nonzero constant times \(X\), giving a two-term \(S\)-unit equation for their ratios to that difference. Finiteness of the ratios forces finitely many \(y/X\), each of which fixes \(X\) in the original equation. Thus a fixed finite menu of shifts in one rational \(r\)-power class has distinct \(r\)-free kernels throughout every sufficiently late block \([N,rN]\) in the bases just specified.

### Completing the fixed-menu Padé argument

The preceding Padé calculation gives an alternative proof of the [eventual fixed-menu distinctness theorem](shifted-powers-pointwise-square-kernel.md#distinct-kernels-at-large-exponents), not just a gap bound. The pointwise estimate and \(D\ll_{\rm menu}2^m\) give \(k\ll_{\rm menu}\sqrt D\), hence \(k/U\ll_{\rm menu}1\), for the choices \(k\asymp n/m\). The real estimates above remain valid with constants under this bounded ratio (the factor \((1+1/U)^k\) is still bounded). For odd \(k\), the ratio of the Archimedean bound to \(2^{Lm+n/2}\) is then bounded by a fixed constant. Choose a fixed \(R\) exceeding the logarithm of that constant by several units. If \(R\le r\le m-2-R\), the margins \(r-1,m-1-r\) force \(I=0\), the same contradiction as above.

At either boundary instead take \(k=2L'\) even, with \(L'=L\) near \(r=0\) and \(L'=L+1\) near \(r=m-2\). The same definitions give \(v_2(A)=2L'-1\), and the lower valuation margin over \(L'm+n/2\) is now \(\min(r'-2,-r')\), where \(r'=n/2-L'(m-2)\) and \(|r'|\le R\). It is bounded below. On the real side the half **sum** gives \(A\ll x^{L'}\), with no factor \(k\), and \(B\ll x^{L'}/U\); this follows directly from \(k/U\ll1\). The ratio of the Archimedean bound to \(2^{L'm+n/2}\) is therefore \(O(D^{-1/2})\), tending to zero. Again \(I=0\). But now \(A^2-(1+x)B^2=x^k>0\), so equality would imply \(w^2 2^n A^2=-C x^k<0\), impossible. This completes an independent Padé proof for the fixed positive dyadic menu.

## Unbounded exponent ranges with exponentially growing square menus

A stronger moving-menu result follows by combining the local separation with the norm-one lattice used in the [uniform moving-shift kernel bound](shifted-powers-pointwise-square-kernel.md#growing-square-multipliers-in-the-shift). Fix a prime-power base \(b=q^e\), a squarefree \(c_0>0\) coprime to \(q\), a sign, and \(0<\epsilon<1/2\). For sufficiently large \(M\), all labels
\[
 n\ge M,\qquad 1\le w\le b^{(1/2-\epsilon)M},\qquad q\nmid w
\]
give **distinct** parity kernels of \(b^n\pm c_0 w^2\), for the chosen sign. There is no upper bound on \(n\) here. The restriction on \(w\) is measured at the earliest allowed exponent \(M\), not the later exponent of a particular label.

Suppose two labels \((m,w),(n,z)\), \(M\le m\le n\), have the same kernel. Work in their common quadratic field. The construction in the cited note gives norm-one elements with signed split-prime valuation exponents proportional to \(\pm(j-\delta)\) for \(j=m,n\), where \(\delta=2/e\) at \(q=2\) and \(0\) otherwise. Their small real logarithms, or principal angles in the imaginary case, have the same sign under a consistent choice of the radical. Their absolute values are
\[
 2\operatorname{arsinh}(\sqrt{c_0}\,w_j b^{-j/2})
 \quad\text{or}\quad
 2\arcsin(\sqrt{c_0}\,w_j b^{-j/2}),
\]
respectively, where \(w_m=w,\ w_n=z\). Their size is \(O_{c_0}(b^{-\epsilon m})\). In the real case the lattice determinant of the two elements is \(O(n b^{-\epsilon m})\) in fixed base coordinates, whereas the same uniform moving-shift height estimate bounds \(n\) by a constant times the lattice covolume. It must therefore vanish. In the imaginary case the valuation step divides the earlier valuation, while the uniform height estimate bounds \(n\) by a constant times that step. Hence \(n\ll m\); the combination with valuation zero is a root of unity whose angle combination is \(O(m b^{-\epsilon m})\). It must have zero angle combination for late \(m\). These are the same determinant and root-of-unity arguments as in the fixed-menu result, with the uniform bound \(O(b^{-\epsilon m})\) replacing the fixed-shift archimedean estimate.

Thus the signed logarithm-to-valuation ratios are equal. If \(n=m\), strict monotonicity of the displayed functions gives \(z=w\). If \(n>m\), the signs must agree and strict monotonicity gives
\[
 z b^{-n/2}>w b^{-m/2}.
\]
In the local subtraction proving (1), the maximum size of the two linear factors is now \(O_{c_0}(z b^{m/2}/\sqrt D)\), since \(w b^{n/2}<z b^{m/2}\). But one factor has magnitude at least \(b^m/q\). Hence \(z\gg_{b,c_0} b^{m/2}\sqrt D\), contradicting \(z\le b^{(1/2-\epsilon)M}\) for large \(M\).

For fixed odd composite bases coprime to \(c_0\), the same argument gives multiplicity at most \(2^{\omega(b)-1}\) per kernel, grouping the orientations of the split primes up to simultaneous reversal. Indeed the valuation direction is one-dimensional for odd bases, as in the cited lattice bound. Its normalized logarithm estimate remains uniform when the multiplier varies here: the valuation direction is unchanged, and the only change in the height argument is the upper bound \(O_{b,c_0}(b^{-\epsilon n})\) for the small logarithm or angle. The degenerate positive case \(c_0D=1\) would give \((y-w)(y+w)=b^n\); the two factors are coprime since \(b\) is odd and coprime to \(w\), hence both are \(n\)-th powers of fixed divisors of \(b\). Their nonzero difference is at least a constant times \(b^{n/2}\), incompatible with the allowed \(w\). Exact proportionality therefore works within an orientation class. Equivalently orient a reference root of \(c_0/D\) (or \(-c_0/D\)) modulo each \(q\mid b\). Within one orientation class the units \(y/w\) and \(Y/z\) have the same relative sign at all those primes. Therefore the *same* one of \(wY\pm zy\) is divisible by all the powers \(q^{v_q(b)m}\), and the local lower bound improves to \(b^m\). No analogous claim about arbitrary orientation pairs or even composite bases is needed.

This is a wider distinctness result for actual parity kernels, not a squarefreeness theorem.
