# Polynomial spacing for distinct shared factorial square primes at fixed lags

*AI-assisted proof note. Uses independently checked truncated Vojta; the application below is not itself Lean-formalized. An isolated prime square, appearing in only one shifted factorial, is not constrained.*

Let \(U,V\in\mathbb Z[T]\) be fixed nonconstant separable polynomials. There exists \(\delta>0\) such that for all sufficiently large positive integers \(x\), there are no positive integers \(y\) and distinct primes \(p,q>x\) satisfying
\[
 0\le y-x\le x^\delta,\qquad p^2\mid U(x),\qquad q^2\mid V(y).
\tag{1}
\]
The exponent may depend on the two polynomials. If the same prime \(p>x\) divides both \(U(x),V(y)\) and its square divides at least one of them, then, in the same range, the only possible gaps \(k=y-x\) are the finitely many nonnegative integers for which \(U(T)\) and \(V(T+k)\) have a common complex root.

In particular, fix a finite set of nonzero shifts and an upper bound on the lag. Consider two actual shared-square events, each meaning that the same square divides two shifted factorials within the allowed lag, with its supporting prime above the starting row. Exclude events where the supporting irreducible factor of the transfer polynomial has multiplicity two, unless the shared exponent is at least three. For two such events with distinct supporting primes, their starting rows differ by more than \(x^\delta\), where \(x\) is the earlier start and \(\delta>0\) depends only on the fixed menu. For a single fixed shift there are no multiplicity exceptions, and *all* distinct qualifying pairs have polynomially separated starts, even if the supporting primes agree. Moreover the number of qualifying start rows in \([X,2X]\) is \(O_\varepsilon(X^\varepsilon)\) for every fixed \(\varepsilon>0\), also for a fixed finite shift menu with the stated multiplicity restriction.

## The geometric deficit inequality

Write \(d_1=\deg U,\ d_2=\deg V\). Choose an integer \(a\) such that no root \(\beta\) of \(V\) and root \(\alpha\) of \(U\) satisfy \(\beta-\alpha=a\). On \(S_0=\mathbb P^1\times\mathbb P^1\) mark the vertical divisors at the roots of \(U\) and at infinity, the horizontal divisors at the roots of \(V\) and at infinity, and the shifted diagonal \(\Delta_a\) given on the affine chart by \(y=x+a\). Let \(D_0\) be the reduced union. These components meet transversely, except that three meet together at \((\infty,\infty)\). In the reciprocal coordinates \(u=1/x,\ v=1/y\), the shifted diagonal is \(u-v-a uv=0\); its tangent and the two coordinate axes are distinct. Blow up this one point with map \(\pi:S\to S_0\) and exceptional divisor \(B\). Let \(D\) be the reduced total transform, including \(B\). It is a simple-normal-crossings divisor. The class computation is
\[
 K_{S_0}+D_0\sim (d_1,d_2),\qquad
 K_S+D=\pi^*(K_{S_0}+D_0)-B.
\]
Indeed the canonical divisor adds \(B\), the pullback of \(D_0\) has multiplicity three along \(B\), and \(D\) retains multiplicity one there. Use \(A=\pi^*\mathcal O(1,1)\) as a big divisor.

At a positive integer point with \(x\le y\le 2x\), the exceptional height is
\[
 h_B=\log\min(x,y)+O(1)=\log x+O(1).
\]
For instance the standard local Weil function for the center's ideal is the minimum of the two local infinity heights; it pulls back to a Weil function on \(B\). At the archimedean place this gives \(\log\min(x,y)\), and at finite places both coordinates are integers, so their local infinity heights are zero. Consequently \(h_{K_S+D}=d_1\log x+d_2\log y-\log x+O(1)\). Also \(h_A=\log x+\log y+O(1)\).

Off the divisor and over integral \(x,y\), the finite-place truncated counting function for \(D\) is at most
\[
 \log\operatorname{rad}|U(x)V(y)|+\log|y-x-a|+O(1).
\]
Indeed outside a fixed finite set of primes supporting bad models, the integral point reduces in the affine chart, not at infinity or on \(B\). Its reduction meets the divisor only if the prime divides \(U(x)V(y)(y-x-a)\). Each such prime is counted at most once. The fixed bad primes cost at most their total logarithmic norm. We take the archimedean place in the omitted set and use \(y-x\ne a\).

Apply the degree-one truncated Vojta inequality over \(\mathbb Q\) to this surface and divisor, with the archimedean place omitted. The discriminant term is zero. The input is the [published Lean statement](https://raw.githubusercontent.com/AndrewVSutherland/alpoge-anon-claude/main/statements/VojtaConjecture.lean), particularly the bounded-degree clause at lines 318–325, its [proof wrapper](https://raw.githubusercontent.com/AndrewVSutherland/alpoge-anon-claude/main/projects/06-vojta/src/Statements/VojtaConjectureProved.lean), and [Sutherland's verification, item 39](https://math.mit.edu/~drew/alpoge-anon-claude/). With fixed allowance \(1/10\), this gives a fixed proper closed exceptional set and, off it,
\[
 \log|U(x)V(y)|-\log\operatorname{rad}|U(x)V(y)|
 \le \tfrac65\log x+\log|y-x-a|+O(1).
\tag{2}
\]
Here \(\log |U(x)V(y)|=d_1\log x+d_2\log y+O(1)\). If \(k=y-x\le x^{1/4}\) and \(k\ne a\), the right-hand side is less than \(2\log x\) for large \(x\). But the two distinct squares in (1) cost at least \(\log p+\log q>2\log x\). If a single prime divides both values and its square divides one, its exponent in the product is at least three, which costs at least \(2\log p>2\log x\) as well.

## Controlling the exceptional curves

The proper closed exceptional set has a proper closed image under the blowup map (it has dimension at most one, and the map is proper). In the affine coordinates \((x,k)=(x,y-x)\), it lies in the zero locus of a fixed nonzero integer polynomial
\[
 R(X,K)=\sum_{j=0}^J r_j(K)X^j,\qquad r_J\ne0 .
\]
Set \(B_0=\max(1,\deg_K R)\). As soon as \(k\) exceeds all integer roots of \(r_J\), its leading \(X\)-coefficient \(r_J(k)\) is a nonzero integer. When \(0\le k\le x^{1/(2B_0)}\), the sum of all lower \(X\)-terms is \(O(x^{J-1/2})\), while the leading term has absolute value at least \(x^J\). This also handles \(J=0\), with no lower terms. Therefore, for large \(x\), the exceptional integral points with those sizes have \(k\) in a fixed bounded set. Take \(\delta=\min(1/4,1/(2B_0))\). The offset \(k=a\), if nonnegative, belongs to the bounded cases as well.

For a fixed bounded \(k\), take \(F(X)\) to be the product of the distinct primitive irreducible factors of \(U(X)V(X+k)\), each taken once. At sufficiently large \(p,q>x\), no leading coefficient or distinct-factor resultant is divisible by \(p\) or \(q\). Separability of \(U,V\) then ensures \(p^2,q^2\mid F(x)\), even if the two polynomials share a factor. The one-variable radical estimate of [Granville](https://dms.umontreal.ca/~andrew/PDF/polysq3.pdf), applied with rational abc (see the [independent check, item 2](https://math.mit.edu/~drew/alpoge-anon-claude/)), gives
\[
 \log|F(x)|-\log\operatorname{rad}|F(x)|\le (1+o(1))\log x .
\]
This is also the fixed-polynomial case of the [explicit projective-line specialization](factorial-growing-window-shared-prime-packing.md). It contradicts the two distinct square primes. In the single-prime case, if the two polynomials are coprime, their fixed nonzero resultant rules out even a common first-power root at \(p>x\). A finite set of \(k\)'s has a common threshold, completing both claims.

To see the factorial application, at a starting row \(x\) and lag \(h\), dividing the two factorial congruences gives the transfer \(c\prod_{i=1}^h(x+i)-b\) divisible to the shared depth, exactly as in the [transfer proof](factorial-transfer-separability-and-shared-powers.md). All primes in question are taken above the earlier starting index \(x\); fixed shift contents and discriminants are then harmless. Take each \(U,V\) to be the reduced part of the corresponding fixed transfer. At a prime not dividing the fixed bad integers, a transfer valuation above the characteristic-zero multiplicity of its supporting factor forces a square in this reduced part. Only finitely many polynomial pairs arise, so one may take the minimum of their positive exponents. When the shifts are squarefree, shared square primes at sufficiently large rows automatically exceed the row indices, because a smaller prime would have to divide the fixed shift and its square is already absorbed by the factorial.

For one fixed shift and bounded lag, any two different pairs with the same prime and a bounded start gap would provide at least three distinct physical rows with factorials equal to the same unit modulo \(p^2\) in bounded span. The [signed triple exclusion](factorial-triple-contact-clusters.md) forbids this for large \(p\), proving the pairwise spacing claim.

## Subpolynomial number of starts

Fix \(0<\varepsilon<1\). In the surface argument use Vojta allowance \(\varepsilon/4\) instead of \(1/10\). For \(0\le k\le x^{1-\varepsilon}\) with \(k\ne a\), the deficit bound is then at most
\[
 (1+\varepsilon/2)\log x+\log|k-a|+O(1)
 \le (2-\varepsilon/2)\log x+O(1).
\]
Thus two square marks, whether at distinct primes or the same prime above \(x\), force the new exceptional set or \(k=a\). There is no need to bound the gap on the exceptional set for this counting argument. For a fixed large \(x\), the corresponding nonzero polynomial \(R(x,K)\) in \(K\) cannot vanish identically, since at least one of its coefficient polynomials in \(x\) is nonzero and has only finitely many integer roots. Therefore there are at most \(\deg_K R+1\) such gaps for each fixed pair of marker polynomials (including the ignored diagonal). Partition \([X,2X]\) into \(O_\varepsilon(X^\varepsilon)\) intervals of length at most \(X^{1-\varepsilon}\); if an interval contains any marked row, take its smallest marked \(x\) and fix one marker at that row. All other starts in that interval lie in the bounded set just obtained, summed over the finite menu of second markers. This proves \(O_\varepsilon(X^\varepsilon)\) marked starts.
