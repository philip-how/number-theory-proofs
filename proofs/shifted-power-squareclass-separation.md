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
