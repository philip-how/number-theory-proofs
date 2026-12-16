# Discriminants and the spacing of mirrored factorial square hits

*Proof note, 16 December 2026. AI-assisted derivation; no priority claim.*

Let \(p\) be an odd prime. Call a row \(n\) mirrored if both \(n!\) and \((p-1-n)!\) equal one of \(1,-1\) modulo \(p^2\). If two mirrored rows are separated by \(h\), then
\[
 h\ \ge\ (2-o(1))\sqrt{\log p/\log\log p},
\]
apart from the exceptional configuration \(h=4\) with opposite signs at the base rows. This holds anywhere in the nonzero factorial table, not just near rational anchors. A square hit without a mirrored partner is not constrained by the argument.

Write \(W_p=((p-1)!+1)/p\) and \(H_n=\sum_{j=1}^n1/j\). The exact factorization of the last \(n\) factors in \((p-1)!\) gives
\[
 n!(p-1-n)!\equiv(-1)^{n+1}[1+p(H_n-W_p)]\pmod{p^2}.
\]
Thus a mirrored row satisfies \(H_n\equiv W_p\bmod p\), and the two signs have product \((-1)^{n+1}\). More generally if the two factorials equal the negatives of fixed nonzero integer shifts modulo \(p^2\), the shifts must themselves be \(1\) or \(-1\) for large \(p\).

Suppose \(n,n+h\) are mirrored, and let \(\sigma=\pm1\) be the ratio of their factorial values modulo \(p^2\). Set \(P_h(x)=\prod_{j=1}^h(x+j)\). Then \(P_h(n)\equiv\sigma\bmod p^2\), and
\[
 0\equiv H_{n+h}-H_n=P_h'(n)/P_h(n)\pmod p.
\]
Consequently \(p^2\mid\operatorname{disc}(P_h-\sigma)\). Indeed translate \(x\) by \(n\), then set the constant coefficient to zero, which changes the discriminant only by a multiple of \(p^2\). The new polynomial is \(xG(x)\) with \(p\mid G(0)\), and its discriminant is \(G(0)^2\operatorname{disc}(G)\).

For \(h\ge5\) the absolute value of \(P_h\) at the midpoint of every gap between successive zeros is at least \(45/32>1\). The midpoint value at gap \(j\) in absolute value is \(\prod_{u=1}^j(u-1/2)\prod_{u=1}^{h-j}(u-1/2)\), minimized at the center by adjacent ratios. The lower bound follows already at \(h=5\) and grows with \(h\). Since the derivative has exactly one root in each gap, no derivative root has \(P_h=\pm1\). Directly for \(h=1,2,3,4\), the only repeated-root case is \(P_4+1=(x^2+5x+5)^2\). This is a true exception: if a mirrored pair is known at \(n\) and \(p\mid n^2+5n+5\), then \(P_4(n)\equiv-1\bmod p^2\) and \(P_4'(n)\equiv0\bmod p\), so the reflected test propagates to \(n+4\) whenever that row is in range.

Every complex root of \(P_h-\sigma\) lies within distance 1 of at least one of \(-1,\ldots,-h\), since otherwise the product of the distances would be greater than 1. Therefore a nonzero discriminant has absolute value at most \((h+1)^{h(h-1)}\). Comparing this with \(p^2\) yields the bound.

For example, over \(p\in[P,2P]\) with \(p>2N\), the total number of nondegenerate mirrored pairs with base rows in \([N,2N]\) and gaps at most \(H\le N\) is \(O(H^4\log(2H)/\log P)\). For each \(h,\sigma\), the discriminant has \(O(h^2\log(h+1)/\log P)\) possible prime divisors in the interval, and the nonzero derivative has at most \(h-1\) roots modulo each one. This is a count of overlapping witnesses, not isolated hits.
