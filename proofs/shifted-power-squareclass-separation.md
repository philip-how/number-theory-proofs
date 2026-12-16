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
