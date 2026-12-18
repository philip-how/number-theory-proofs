# An effective two-scale gcd bound for fixed shifted powers and S-units

*AI-assisted proof note. This uses the independently checked effective Subspace Theorem and real logarithmic forms. It bounds shared divisors, not isolated square divisors of one shifted value.*

Fix a finite set \(S\) of primes and fixed nonzero integer shifts \(c,d\). For positive \(S\)-smooth integers \(A,B\), with \(A+c\) and \(B+d\) nonzero, put \(n=1+\log A\), \(m=1+\log B\), and \(N=\max(n,m)\). Assume the positive rational numbers \((A/c)^2\) and \((B/d)^2\) are multiplicatively independent. Then effectively, as \(N\) grows,
\[
 \log\gcd(|A+c|,|B+d|)
 \ll_{S,c,d} \sqrt{\frac{nm\log_3 N}{\log_2 N}} .
\]
Iterated logarithms may be truncated at a fixed minimum. In particular for multiplicatively independent fixed integer bases \(a,b>1\) this applies to \(A=a^r,B=b^s\) for large \(r,s\). If one exponent is bounded the gcd is bounded; otherwise independence follows by taking a nonzero two-coordinate minor of the prime-valuation vectors of \(a,b\): the minor for the shifted rational inputs is \(rs\) times this fixed nonzero determinant plus \(O(r+s+1)\). At comparable exponents the bound gives a quantitatively subexponential version of the qualitative [Bugeaud–Corvaja–Zannier gcd theorem](https://www.rnta.eu/9MSRNTA/Corvaja.pdf) in the classical case \(c=d=-1\).

## Remove the fixed support and obtain a low-degree relation

Let \(S'\) include \(S\) and the primes of \(2cd\). The part of the gcd at \(S'\) has logarithm \(O_{S,c,d}(\log N)\). For instance, at a fixed \(\ell\in S'\) we have \(v_\ell(A+c)=v_\ell(c)+v_\ell(A/(-c)-1)\); the last valuation is \(O_{S,c}(\log N)\) by [Yu's bound](https://www.degruyterbrill.com/document/doi/10.1515/FORUM.2007.009/html), with the finite list of rational bases fixed and the exponents \(O_S(N)\). The ratio is not 1 by the nonzero shifted-value assumption.

Write \(G\) for the gcd away from \(S'\), \(g=\log G\), \(u=(A/c)^2,\ v=(B/d)^2\). Suppose \(g\) exceeds a sufficiently large fixed multiple of \(\sqrt{nm\log_3N/\log_2N}\). Since \(g\le O(\min(n,m))\), both \(n\) and \(m\) then exceed \(N/(\log_2N)^{O(1)}\). In particular \(u,v>1\) and their absolute logarithmic heights and real logarithms are comparable to \(n,m\) respectively. Both are \(1\bmod G\) as rational units.

Take a rectangular grid with \(I=\lceil C_0h(v)/g\rceil\), \(J=\lceil C_0h(u)/g\rceil\), for a sufficiently large fixed \(C_0\), and coordinates \(u^i v^j-1\) for \(0\le i\le I,0\le j\le J\), other than \((0,0)\). Here \(h\) denotes the absolute logarithmic height and \(R=(I+1)(J+1)-1\) is the dimension. Exactly as in the [structured-neighbor grid](structured-neighbor-prime-factor-height.md), at each selected place in \(S'\cup\{\infty\}\) single out a monomial of smallest norm and subtract its coordinate from all the others. The available list has \(O(R^2)\) rational forms with coefficients \(0,\pm1\). Products of monomial norms cancel by the product formula; the total anchor penalty is bounded by \(\exp(Ih(u)+Jh(v))\). Outside the selected places all the coordinates are integral, and the common modulus makes their max norms contribute a saving of at least \(G\) in the product of selected max norms. Therefore the normalized product of forms is at most
\[
        H(\mathbf x)^{-R}\exp(Ih(u)+Jh(v)-Rg).
\]
Here \(\log H(\mathbf x)\le Ih(u)+Jh(v)+O(1)\), and the coordinate ratios \(x_{20}/x_{10}=u+1,\ x_{02}/x_{01}=v+1\) give \(\log H(\mathbf x)\gg N\). As \(Ih(u)+Jh(v)\le(2/C_0)Rg\), the displayed bound is at most \(H(\mathbf x)^{-R-1/2}\).

Our assumption gives \(R\ll nm/g^2\) and makes \(R\log(R+1)\) at most a sufficiently small fixed multiple of \(\log_2N\). The [checked EffectiveSubspace statement](https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/logs/EffectiveSubspace.lean) has the height threshold here \(\exp(\exp(O(R\log(R+1))))(1+\sum_{\ell\in S'}\log\ell)\). It is \(o(N)\) with that choice. The resulting rational relation of coefficient height at most \(\exp(O(R))\), after collecting constant terms and clearing rational denominators, gives a nonzero integer polynomial \(F(u,v)=0\) of bidegree at most \((I,J)\), with coefficient log heights at most \(T=\exp(O(R))=N^{o(1)}\).

## A varying-degree Newton face and the contradiction

Two monomials of \(F\) have weighted real magnitudes within \(R+1\) of one another near the maximum, since their signed sum cancels. Thus their unweighted log magnitudes differ by \(O(T+\log(R+1))\). Since \(\log u,\log v\gg N/(\log_2 N)^{O(1)}\), both exponent differences are nonzero and have opposite signs. There exist integers \(1\le A_0\le J,1\le B_0\le I\) with
\[
      |B_0\log u-A_0\log v|\ll T+\log(R+1).
\]
Set \(W=u/v^{A_0/B_0}>0\). Take the maximal rational weight \(j+iA_0/B_0\) of the present monomials. Dividing by the corresponding power of \(v\) leaves a nonzero integer face polynomial \(P(W)\) of degree at most \(I\); the rest of the terms have size at most \(\exp(N^{o(1)}-\log v/B_0)\). As \(\log v/B_0\gg g\), this gives \(|P(W)|\le\exp(-c_0g)\) for large \(N\). A constant nonzero top face is impossible. Some root \(\beta\) has \(|W-\beta|\le\exp(-c_1g/I)\), which is at most \(\exp(-N^{1-o(1)})\). Its degree is at most \(I\) and its logarithmic height is \(N^{o(1)}\). The elementary root separation bound for the integer squarefree part of \(P\), using its discriminant and the Mahler-measure bound, separates distinct roots by at least \(\exp(-N^{o(1)})\). Thus the near root is real (otherwise its conjugate would be near too), and positive since \(W\ge\exp(-N^{o(1)})\).

Normalize and raise to \(B_0\), obtaining
\[
 |u^{B_0}v^{-A_0}\beta^{-B_0}-1|\le\exp(-N^{1-o(1)}).
\]
If this deviation is zero, the nonidentity rational \(u^{B_0}/v^{A_0}\equiv1\bmod G\) has height at least \(g\), contradicting its equality with \(\beta^{B_0}\) of height \(N^{o(1)}\). Otherwise use [Matveev's real bound](https://doi.org/10.1070/IM2000v064n06ABEH000314). The list consists of the fixed prime generators in \(S'\) and \(\beta\), the degree of \(\mathbb Q(\beta)\) is \(N^{o(1)}\), its variable height is \(N^{o(1)}\), and the exponent bound is \(N^{O(1)}\). For this bounded length of list, the explicit dependence on field degree is polynomial. Thus Matveev permits at most \(N^{o(1)}\) for the negative logarithm of the deviation, a contradiction. This proves the asserted common-divisor bound.

A large square prime factor occurring in only one term is not constrained by this theorem. The input of bounded prime support is essential to this particular logarithmic-form argument.
