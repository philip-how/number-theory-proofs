# Base-3 non-Wieferich primes: a truncated determinant gives lower density above 2.6754%

*AI-assisted proof note. This sharpens the separate [asymmetric determinant theorem](non-wieferich-base-three-density.md). It does not resolve Erdős #1102.*

We use the same rational \(K\) and the same two endpoints \(1/2,3/4\) as in that proof. Keep class \(0\bmod3\) through \(n\) in both rows and columns, and keep class \(1\bmod3\) in rows and class \(2\bmod3\) in columns only through \(\alpha n\), with \(\alpha=9/10\). Complete index groups up to bounded endpoint changes. The dimension is \(mn+O(1)\), \(m=(1+\alpha)/3=19/30\). The real determinant remains nonzero: the same Schur argument applies when the zero-class block and the common nonzero-class block have different lengths. In particular \(H_{-1}=-H_1^{\mathsf T}\) still holds for the nonzero-class square block, and the rectangular \(H_1,H_{-2}\) at the zero-class interface have the same transpose and difference estimates used there. The uniform bounds and coercivity do not depend on the two lengths. The logarithmic real height remains \(O(n\log n)\).

## Medium and high primes

For \(p>n\) write \(u=p/n\). After transposition and unit diagonal similarity when necessary, write the selected classes as rows \(0,r\), columns \(0,-r\), \(r=p\bmod3\). Define the following normalized counts (errors \(O(1/n)\) are omitted):
\[
\begin{aligned}
R_h&=(\alpha-u/2)_+/3,&
R_{ha}&=(\alpha-\max(u/2,u-1))_+/3,\\
C_h&=(1-u/2)_+/3,&
C_{ha}&=(1-\max(u/2,u-\alpha))_+/3,&
C_2&=(1-\max(3u/4,u-\alpha))_+/3 .
\end{aligned}
\]
Here \(R_h,C_h\) are high indices above \(p/2\) in row class \(r\) and class zero, respectively. A subscript \(a\) retains only those whose low complement is present in the opposite class for a projected alias \(a+b=p\). \(C_2\) counts the aliased high-zero indices above \(3p/4\), with safe low partner.

Apply the [same two alias pivot types and low-pole replacements](non-wieferich-base-three-density.md) to retained indices. A high row of class \(r\) costs one \(p\)-scale without alias and two with alias, and costs at most one in rank. The high-zero part costs \(2C_h+C_2\) in scalers, in addition to all low pole rows in class \(r\). For an aliased high-zero index the rank penalty is two for safe partner and one for low pole partner. An unaliased low pole row is still modeled by an original support node. Total scaling cost is thus
\[
 R_h+R_{ha}+2C_h+C_2+\tfrac13(\min(\alpha,u/2)-u/4)_+ .
\]

**An unaliased high zero now costs no net rank.** Such an index \(a\) only occurs for \(2\alpha<u<2\), so \(p/2<a<3p/4\) and \(a\equiv0\bmod3\) is itself an original support node. Scale its row and column once. Their diagonal pivot is \(p^2J_2(a)=-4\bmod p\), while the remaining coefficients on unscaled indices are \(-2O_b(-a)\) and \(-2E_b(-a)\), since \(pJ_1(a)=-2\). The pivot has no couplings to other scaled indices (without an alias the double scaling kills off-diagonal simple poles). The Schur update on the unscaled Gram part is \(+E(-a)O(-a)=-E(a)O(a)\), deleting that original support node. No retained replacement row uses the deleted node: the only low pole row that could use it is \(p-a\), absent by definition. Distinct such pivots delete distinct nodes. Each pivot therefore replaces rather than adds one rank.

On base-3 Wieferich primes the total excess rank over the support-node count is consequently at most \(R_h+C_{ha}+C_2\). Subtract from dimension and simplify to the deficiency profile
\[
 w_\alpha(u)=
 \begin{cases}
 u/2-1/3 & 1<u<4/3,\\
 u/4 & 4/3\le u<1+\alpha,\\
 m-u/12 & 1+\alpha\le u<12m,\\
 0 & \text{otherwise}.
 \end{cases}
\]
Its integral is \(1.666111111\ldots\), and the scaling integral is \(0.515555555\ldots\), with exact rational arithmetic in the certificate. All costs and ranks refer to the same rational determinant.

## Low primes: exact local blocks and integration

For \(p\le n\), first one can uniformly scale all rows and columns by \(p\). For \(p>\sqrt{4n}\) the reduction then splits into \(\pm\)-residue blocks. Index multiples of \(p\) are handled separately with bounded cost per prime for \(p>n/32\). For a block representative \(0<x<p/2\) put \(y=x/p\), and use positions \(a=jp+\epsilon x\) with \(j\ge0,\epsilon\in\{+1,-1\}\) (the center has \(j=0,\epsilon=1\)). Normalize index classes by multiplying by \(r^{-1}\bmod3\). The exact pole coefficients \(L_k(a)=p^kJ_k(a)\bmod p\) are the rational template values
\[
 \sum_{\substack{\ell<4a/p,\ \ell>0\ {\rm odd}\\\ell\equiv a/r\ (3)}}(4/\ell)^k
 -
 \sum_{\substack{\ell<2a/p,\ \ell>0\ {\rm odd}\\\ell\not\equiv -a/r\ (3)}}(2/\ell)^k .
\]
All denominators are units for large \(p\) in the bounded templates. In a nonzero residue block the off-diagonal entry of the uniform reduction is
\[
 -\frac{L_1(a)-L_1(b)}{j-\epsilon\epsilon'j'}
\]
for \(b=j'p+\epsilon' x\), with diagonal \(L_2\). Rational rank is an upper bound for reduction rank. With normalized sum of ranks \(R(u)\) this gives effective clearing cost (original clearing minus automatic low-prime valuation) at most \(m+R(u)\).

Alternatively, allow row/column scale exponents \(0,1,2\). Require each index with nonzero \(L_1\) to be scaled at least once on its own side, clearing all nonaliases. For an alias require a sum of exponents at least two when its leading coefficient is nonzero and at least one otherwise. On a diagonal require two when \(L_2\ne0\) and zero otherwise: each individual squared endpoint pole is exactly \(c/p^2\) plus integral terms, so a rationally zero leading sum leaves no simple pole. These sufficient conditions yield a second total clearing bound, without counting further rank. The certificate uses this alternative on the small blocks where the search is cheap (uniform scaling elsewhere), and takes the better of the two complete costs at each \(u\).

For \([1/32,1]\), retention cuts in \(y\) are \(A/u-j\) or \(j-A/u\) with \(A=1,\alpha\); the only interior pole cut is \(1/4\). Split \(u\) where these lines change order or meet \(0,1/4,1/2\). Within each cell a single rational midpoint determines the exact template, kept classes, and cost. Counts are proportional to \(u\) times the relevant \(y\)-length, so both complete costs are affine in \(u\) within each such interval. Their minimum is integrated exactly. The resulting bound on this strip is \(1.0382216679448122\ldots\). Below \(1/32\), take just the uniform cost \(2m/32\) for the integral. Small primes needing higher exponents cost \(o(n^2)\), and bounded omissions contribute \(o(n^2)\) on the fixed template strip.

Thus the determinant budget gives
\[
 \sum_{p\ {\rm non\!-\!Wieferich\ to\ base\ }3} w_\alpha(p/n)\log p
 \ \ge\ (\Delta+o(1))n,\qquad
 \Delta>0.07275055.
\]

## Exact extraction

The [rational-arithmetic certificate](../checks/base_three_truncated_density.js), run with `node checks/base_three_truncated_density.js`, verifies every template rank bound and the rational strip integral, then uses eighteen scale denominators and weights. For \(G(u)=\sum_i a_i w_\alpha(d_i u)\) and \(U=12m=38/5\), the lower natural density is at least
\[
 \frac{\Delta\sum_i a_i/d_i-\int_0^U(G-1)_+\,du-\int_U^\infty G\,du}{U}.
\]
This follows by the same prime-number-theorem capacity bound as in the previous proof, taking a common integer multiple for the finitely many matrix sizes. It covers the small spill outside the target range and the small exceedance of the unit cap. The exact checked value is \(0.0267546385\ldots>0.026754\). The resulting bound is unconditional, and concerns base 3 rather than a fixed-shift squarefreeness statement.
