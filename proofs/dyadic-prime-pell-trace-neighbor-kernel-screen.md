# A Pell-trace screen for high ordinary square owners with thin neighboring kernels

AI-assisted elementary partial result related to [Erdős #1102](https://www.erdosproblems.com/1102). No priority claim. Write \(\operatorname{sf}(m)\) for the positive squarefree kernel, uniquely determined by \(m=\operatorname{sf}(m)y^2\) with \(y\) a positive integer. This note excludes a specified branch of actual ordinary prime-square owners at all prime heights; not arbitrary ordinary or common-Wieferich owners.

## Prime Pell traces

For every squarefree integer \(D>1\), let \(\epsilon_D>1\) be the least positive solution \(x+y\sqrt D\) in integers \(x,y>0\) of \(x^2-Dy^2=1\). By the classical Pell equation description, every solution with \(x,y>0\) is \(\epsilon_D^k\) for an integer \(k\ge1\).

If \(p\) is a prime and \(\operatorname{sf}(p^2-1)=D\), then \(p^2-Dy^2=1\), so
\[
 p+y\sqrt D=\epsilon_D^k,\qquad
 p=\frac{\epsilon_D^k+\epsilon_D^{-k}}{2}.
\]
The integer \(D\) is always greater than one for \(p>1\), since \(p^2-1\) is strictly between consecutive squares.

**Claim.** The index \(k\) must be a power of two, including \(1\).

Indeed, if \(k=rm\) for odd \(r\ge3\) and \(m\ge1\), write \(z=\epsilon_D^m\), and let \(x_m=(z+z^{-1})/2\) be the integer first coordinate of that Pell solution. It is at least two. The polynomial \(T_r(t)\) defined by \(T_0=1,T_1=t,T_{j+1}=2tT_j-T_{j-1}\) has integer coefficients and is odd for odd \(r\). By the recurrence,
\[
 p=T_r(x_m),\qquad T_r(x_m)/x_m\in\mathbb Z.
\]
Because \(z>1\) and \(r>1\), the quantity \((z^r+z^{-r})/2\) is strictly larger than \((z+z^{-1})/2\). Thus \(1<x_m<p\) divides \(p\), a contradiction. This proves the claim.

For \(P>X\ge3\), put \(B(X,P)=1+\log(\log(2P)/\log X)\). In a fixed field \(D\), every prime \(X<p\le P\) of the indicated kernel has
\[
 \log X < 2^s\log\epsilon_D
  =\log\big(p+\sqrt{p^2-1}\big)\le\log(2P)
\]
for some integer \(s\ge0\). The number of powers of two in this interval after division by \(\log\epsilon_D\) is \(O(B(X,P))\) with an absolute constant, even when \(D\) varies. Therefore for any finite menu \(\mathcal D_X\) of squarefree integers \(D>1\), with \(H_X=|\mathcal D_X|\), the number of primes with \(\operatorname{sf}(p^2-1)\in\mathcal D_X\) in \((X,P]\) is at most
\[
                   O\big(H_X B(X,P)\big).                   \tag{1}
\]
Neither the size of the individual kernels nor the sizes of their least Pell units enter the constant. Moreover, if the successor kernel \(\operatorname{sf}(p+1)\ne2\), then the index is necessarily \(k=1\): for \(k=2^s\) with \(s\ge1\), the squaring identity gives \(p=2x_{2^{s-1}}^2-1\), hence \(p+1=2x_{2^{s-1}}^2\) and \(p-1=2D y_{2^{s-1}}^2\), with \(y_m\) the second coordinate of the earlier Pell solution. There is thus at most one such prime per \(D\) over all heights.

## Transfer to actual ordinary square divisors at arbitrary height

Fix any integer shift \(c\), and call \(p>2\) ordinary for base two if \(v_p(2^{p-1}-1)=1\). A genuine square divisor \(p^2\mid2^n+c\) with \(X<n\le2X\) and \(p>X\) ordinary forces \(n\) into at most one class modulo \(p\operatorname{ord}_p(2)\), by the exact ordinary order-lifting rule. Since this period is greater than \(X\), it contributes at most one row in this exponent interval. If no such residue class exists, it contributes none. Hence (1) bounds the total number of integer exponent rows with any such owner of the menu kernels through \(p\le P\).

In particular, for any fixed \(C>1\) and \(P=X^C\), \(B(X,P)=O_C(1)\). A density-one proportion of integer rows (respectively relative-density-one of prime exponent rows) has no such owner through this polynomial height whenever \(H_X=o(X)\) (respectively \(H_X=o(X/\log X)\)).

At unrestricted prime height, a genuine square divisor on these rows has \(p\le\sqrt{2^{2X}+|c|}\le2^{X+1}\) for large \(X\), with the fixed shift understood. Taking \(P=2^{X+1}\) gives \(B(X,P)=O(\log X)\). Thus all ordinary \(p>X\) in the menu branch are absent from a density-one proportion of integer rows if \(H_X=o(X/\log X)\), and from relative-density-one of prime exponent rows if \(H_X=o(X/\log^2 X)\), with no further prime-height restriction. If one further restricts the branch to \(\operatorname{sf}(p+1)\ne2\), the sharper all-height count \(H_X\) applies, so the respective conditions improve to \(H_X=o(X)\) and \(H_X=o(X/\log X)\).

For example the menu may contain every squarefree \(D\le Y(X)\), if \(Y(X)\) satisfies the same respective condition on \(H_X\). This also bounds the branch where \(\operatorname{sf}(p-1)\) and \(\operatorname{sf}(p+1)\) belong to fixed finite menus, since their product's squarefree kernel is \(\operatorname{sf}(p^2-1)\). The argument uses no overlap between the prime predecessor and exponent, no GRH or abc input, and no distribution assumption on the first wild lift. Conversely no small bound on \(\operatorname{sf}(p^2-1)\) is asserted for an arbitrary actual ordinary square owner, so it does not establish fixed-shift squarefree infinitude.
