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

## Moving prime-power coordinates and negative-norm neighboring kernels

The index argument can be made uniform in the exponent of the prime power, not only for a prime coordinate. The following extends the prime-power coordinate calculation used with \(p>j\) in the [factorial neighboring Pell-kernel note](factorial-prime-coordinate-pell-neighbors.md); the unrestricted moving-exponent transfer here will use the ordinary dyadic period.

Suppose \(x_k=(\epsilon_D^k+\epsilon_D^{-k})/2=p^j\) for a prime \(p\) and **any** integer \(j\ge1\). If an odd prime \(r\) divides \(k\), put \(m=k/r\), \(x=x_m\ge2\). As above, \(x\mid T_r(x)=p^j\), so \(x=p^a\), \(a\ge1\), and \(T_r(x)/x\) is a prime power with base \(p\) unless it is one. The polynomial \(T_r(t)/t\) is even integral and has constant term
\[
             T_r'(0)=r\sin(r\pi/2)=\pm r .
\]
(The derivative identity also follows from \(T_r(\cos t)=\cos(rt)\).) In particular \(T_r(x)/x\equiv\pm r\bmod x^2\). On writing \(x=\cosh t\), \(t>0\), expanding \(\cosh(rt)\) as the even part of \((\cosh t+\sinh t)^r\) gives \(T_r(x)>x^r\). Thus \(T_r(x)/x>x^{r-1}\ge2^{r-1}>r\), and in particular the quotient exceeds one. If \(p\ne r\), its residue modulo \(p\) is nonzero, impossible for a positive power of \(p\). If \(p=r\), its residue modulo \(p^2\) is \(\pm p\), so its \(p\)-valuation is exactly one and the quotient would have to equal \(p\), again impossible. This proves
\[
           x_k=p^j\quad\Longrightarrow\quad k=2^s
           \quad\text{for every }j\ge1.                      \tag{2}
\]

Let \(J=J(X)\ge1\) be an arbitrary positive integer, allowing it to increase with \(X\), and let \(\mathcal D_X\) be any finite menu of \(H_X\) squarefree integers greater than one. Count primes \(X<p\le P\) for which **some** \(1\le j\le J\) satisfies \(\operatorname{sf}(p^{2j}-1)\in\mathcal D_X\). For the chosen \(D\), formula (2) gives
\[
 \log X< 2^s\log\epsilon_D
 =\log\big(p^j+\sqrt{p^{2j}-1}\big)\le J\log(2P).
\]
There are \(O(1+\log(J\log(2P)/\log X))\) powers of two in this single interval, uniformly in \(D\); each coordinate \(x_{2^s}\) that is a prime power determines a unique pair \((p,j)\). Thus the bound (1) becomes
\[
           O\big(H_X(1+\log(J\log(2P)/\log X))\big).          \tag{3}
\]
In particular there is no factor \(J\) for allowing different exponents \(j\) at different primes. The ordinary one-owner transfer to \(X<n\le2X\) gives at polynomial height \(P=X^C\) at most \(O_C(H_X\log(2J))\) lost rows, and without a prime-height cutoff at most \(O(H_X\log(2XJ))\) lost rows, since \(P\le2^{X+1}\) contains all actual square primes for the fixed shift. These are negligible relative to the integer sample if the indicated bound is \(o(X)\), and to the prime sample if it is \(o(X/\log X)\).

For negative norm write \(D=\operatorname{sf}(p^{2j}+1)>1\). If \(x^2-Dy^2=-1\) has an integral solution, its positive solutions have the form \(\eta_D^k=x_k+y_k\sqrt D\) with \(k\) odd and \(\eta_D\) the least positive integral unit of negative norm greater than one. If \(r\ge3\) is an odd prime dividing \(k=rm\), expand \((x_m+y_m\sqrt D)^r\). The rational coordinate is \(x_k=x_m R_r(x_m^2)\), where \(R_r\) is integral with constant term \(r\), because \(D y_m^2=x_m^2+1\). With \(x_m>1\), the same proof applies: the quotient exceeds \(x_m^{r-1}>r\) (expand \(\sinh(r t)\) with \(x_m=\sinh t\)), and is congruent to \(r\bmod x_m^2\). Thus \(x_k=p^j\) is impossible if \(x_m>1\). If \(D\ne2\), its least negative-norm coordinate \(x_1>1\) (indeed \(x_1=1\) forces \(Dy_1^2=2\), hence \(D=2\)); consequently only \(k=1\) can occur. Each field \(D\ne2\) supplies at most one prime power coordinate globally, for **all** \(j\). When \(D=2\), \(x_1=1\) and \(\eta_2=1+\sqrt2\). If odd \(k\) is composite we may choose \(r\) prime and \(m>1\), so \(x_m>1\) and the argument again rules it out. Thus in this exceptional field the index for a prime-power coordinate must itself be an odd prime, for all \(j\).

### An all-height negative-kernel screen for the actual shift \(+3\)

Specialize now to ordinary \(p>X\) with \(p^2\mid2^n+3\) on \(X<n\le2X\), and first take \(j=1\), so the kernel is \(D=\operatorname{sf}(p^2+1)\). For a menu \(\mathcal D_X\) of size \(H_X\), the preceding negative-norm argument excludes all but \(O(H_X)\) rows with \(D\ne2\), at all owner heights, using the ordinary period. If the menu includes \(D=2\), each exceptional prime has form
\[
            p=x_k=\frac{(1+\sqrt2)^k-(1+\sqrt2)^{-k}}2
\]
with an odd prime \(k\). Because \(p^2+1=2y^2\) with \(p,y\) odd, reducing modulo \(16\) gives \(p^2\equiv1\bmod16\), so \(p\equiv\pm1\bmod8\) and \((2/p)=1\). The actual tame square-owner condition then gives \((-3/p)=(2/p)^n=1\). For \(p\ge5\), quadratic reciprocity yields \(p\equiv1\bmod3\).

Reduce the negative Pell unit \(\eta_2\) modulo \(3\) in \(\mathbb F_9=\mathbb F_3[\sqrt2]\). Since \(\eta_2^2=3+2\sqrt2\), one has \(\eta_2^4=-1,\ \eta_2^8=1\), and its rational coordinates at odd indices \(1,3,5,7\bmod8\) are respectively \(1,1,-1,-1\bmod3\). Thus the actual target condition restricts the Pell index prime to \(k\equiv1,3\bmod8\). All squared prime divisors on these rows satisfy \(p\le\sqrt{2^{2X}+3}\le2^{X+1}\) for large \(X\); consequently
\[
 k\log(1+\sqrt2)=\log(p+\sqrt{p^2+1})
                         \le X\log2+O(1).
\]
The prime number theorem in these two residue classes bounds the exceptional candidate primes by
\[
 \left(\frac{\log2}{2\log(1+\sqrt2)}+o(1)\right)\frac{X}{\log X}.
\]
Finally each ordinary \(p>X\) owns at most one row, because its exact square period is \(p\operatorname{ord}_p(2)>X\). This proves that, with \(H_X=o(X)\), a density-one set of all integer exponent rows avoids every actual ordinary \(p>X\) whose negative neighboring kernel lies in the given menu, even when \(2\) belongs to the menu. For prime exponent rows with \(H_X=o(X/\log X)\) and \(2\) in the menu, the lower relative proportion free of all these owners is at least
\[
                1-\frac{\log2}{2\log(1+\sqrt2)}>0.60 .
\]
If \(2\) is absent it is relative density one. No claim is made that an arbitrary high ordinary square owner has its positive or negative neighboring kernels in a small menu. The estimate for the exceptional kernel uses the actual \(+3\) tame relation and the actual ordinary square period, but no assumption about the varying-prime first-lift distribution.

### Unconditional density-one improvement for the exceptional negative kernel

The preceding explicit lower proportion did not use a Diophantine approximation theorem. The exceptional field \(D=2\) can in fact be cleared on a relative-density-one set of prime exponent rows using the unconditional common-divisor theorem of Corvaja and Zannier. The argument also permits any fixed finite menu of prime-power exponents in the negative neighboring kernel and any fixed nonzero shift \(c\).

Fix an integer \(J\ge1\). Consider actual ordinary \(p>X\) with \(p^2\mid2^n+c\), \(X<n\le2X\), for which \(\operatorname{sf}(p^{2j}+1)=2\) for some \(1\le j\le J\). As proved above,
\[
 p^j=x_k=\frac{\eta^k-\eta^{-k}}2,\qquad
 \eta=1+\sqrt2,\qquad k\ \text{an odd prime}.
\]
In the fixed quadratic field \(K=\mathbf Q(\sqrt2)\) put
\[
                  u=-2^n/c,\qquad v=\eta^{2k}.
\]
Both belong to the fixed finitely generated multiplicative group generated by \(-1,2,c,\eta\) in \(K^\times\). They are multiplicatively independent for all sufficiently large \(n\): if \(u^a v^b=1\) for integers \(a,b\), taking the rational norm gives \(u^{2a}=1\) because \(N(v)=1\). As \(|u|>1\), this forces \(a=0\), and \(v>1\) then forces \(b=0\).

For each \(\varepsilon>0\), [Corvaja–Zannier, Corollary 1 and (1.3)](https://arxiv.org/pdf/math/0311030) gives, apart from finitely many multiplicatively independent pairs in the fixed group,
\[
 -\sum_{\mu\in M_K}\log^-\max\{|u-1|_\mu,|v-1|_\mu\}
             \le \varepsilon\max\{h(u),h(v)\},
\]
where \(\log^-(t)=\min(0,\log t)\) and absolute values and heights use the product-formula normalization. At all finite places above \(p>|c|\), the actual square divisor implies \(u-1=-(2^n+c)/c\) is divisible by \(p^2\); also
\[
                  v-1=2p^j\eta^k
\]
is divisible by \(p\) since \(\eta\) is an integral unit. These places jointly contribute at least \(\log p\) to the left-hand side (or the common fixed degree factor in an unscaled normalization). All other terms on that side are nonnegative. It follows that \(\log p\ll\varepsilon\max(n,k)\) with an absolute fixed-field constant. The finitely many exceptional pairs are irrelevant for \(n>X\) as \(X\to\infty\), since \(u\) determines \(n\).

Every actual square prime obeys \(p\le2^{X+1}\) for sufficiently large \(X\). The identity for the Pell coordinate gives
\[
 k\log\eta=\log\big(p^j+\sqrt{p^{2j}+1}\big)=j\log p+O(1),
\]
so \(k=O_J(X)\). Taking \(\varepsilon\) arbitrarily small in the common-divisor bound proves \(\log p=o(X)\), uniformly over all these actual owners for the fixed \(J,c\); hence \(k=o(X)\) uniformly as well. By the prime number theorem the possible prime indices \(k\) now number \(o(X/\log X)\). Each \(x_k\) is fixed and determines at most one pair \((p,j)\) if it is a prime power, and each ordinary \(p>X\) owns at most one sampled exponent row. Thus all exceptional kernel-\(2\) owners together lose only \(o(X/\log X)\) rows, even when a different \(j\le J\) is chosen at each prime.

Combining with the one-prime-per-field result for the other negative neighboring kernels, any menu \(\mathcal D_X\) with cardinality \(H_X=o(X/\log X)\) now admits **relative-density-one clearance on prime exponent rows** of all ordinary \(p>X\) at all heights with \(\operatorname{sf}(p^{2j}+1)\in\mathcal D_X\) for some \(1\le j\le J\), including \(2\). For all integer exponent rows \(H_X=o(X)\) suffices. The improvement is unconditional but uses the cited Subspace Theorem consequence, rather than only elementary Pell calculations and the prime number theorem. It remains limited to this thin negative-kernel branch: in particular it provides neither a small-kernel bound for general square owners nor a proof of fixed-shift squarefree infinitude.

### A fixed-algebraic-base screen beyond neighboring kernels

There is a separate actual-owner restriction that does not involve a neighboring squarefree kernel. Fix a number field \(K\), a non-torsion element \(\lambda\in K^\times\), a nonzero integer shift \(c\), a constant \(C>0\), and a set of positive integer indices \(\mathcal T\). Assume that, for all sufficiently large \(n\) and every \(k\ge1\), the two elements
\[
                           -2^n/c,\quad \lambda^k
\]
are multiplicatively independent. This holds for every \(\lambda\) with no nonzero rational power; it also holds whenever \(c\) is not of the form \(\pm2^a\) for an integer \(a\ge0\). To see the latter in the remaining case, choose a fixed \(t\ge1\) with \(r=\lambda^t\in\mathbf Q^\times\). Since \(\lambda\) is non-torsion, this rational \(r\) is not a root of unity. A putative dependence, raised to \(t\), then forces the rational valuation vector of \(-2^n/c\) to be proportional to the fixed nonzero vector of \(r\). The former has a fixed nonzero coordinate at some odd prime dividing \(c\) and has coordinate \(n-v_2(c)\) at \(2\); proportionality can hold for at most one \(n\).

Count actual ordinary square owners \(p>X\) on \(X<n\le2X\) such that for some \(k\in\mathcal T\),
\[
                    k\le C\log p,\qquad
            \lambda^k\equiv1\pmod{\mathfrak p}
             \quad\text{for a prime ideal }\mathfrak p\mid p.
\]
Here the congruence is required to make sense locally; the finitely many primes in a fixed denominator of \(\lambda\) can be ignored. Apply the same Corvaja–Zannier theorem to \(u=-2^n/c,\ v=\lambda^k\), in the fixed finitely generated multiplicative group containing both. At the indicated prime ideal above \(p\), \(u-1\) is divisible by \(p^2\) and \(v-1\) is divisible by \(\mathfrak p\). The local negative logarithm therefore contributes at least \((\log p)/[K:\mathbf Q]\) in the absolute normalization. This lower bound alone suffices, even if no other ideal above \(p\) divides \(v-1\). Independence and the cited theorem give \(\log p\ll_K\varepsilon\max(h(u),h(v))\ll_{\lambda,K,c}\varepsilon(n+k)\) apart from finitely many pairs, all excluded as \(n>X\to\infty\).

All such actual square primes satisfy \(p\le2^{X+1}\) for large \(X\), so \(k\le C\log p=O_C(X)\). Letting \(\varepsilon\) be arbitrarily small proves \(\log p=o(X)\) and \(k=o(X)\), uniformly among these actual owners.

There are at most \(O_{\lambda,C,K}(1)\) possible primes for each individual \(k\). Indeed write \(\lambda=\gamma/b\) with \(\gamma\) an algebraic integer and \(b\) a fixed positive integer, so the nonzero algebraic integer \(\gamma^k-b^k\) has nonzero rational norm of logarithmic absolute value \(O_{\lambda,K}(k)\) by bounding its fixed number of conjugates. Any prime in question outside the fixed denominator divides this norm, and it costs at least \(\log p\ge k/C\) in that logarithmic budget. Since \(k=o(X)\), there are only \(o(X)\) possible primes, regardless of \(\mathcal T\). If \(\#(\mathcal T\cap[1,Y])=O(Y/\log(2Y))\), there are only \(o(X/\log X)\) possible primes: for every fixed \(\delta>0\) all indices are eventually \(\le\delta X\), and the count is \(O(\delta X/\log(2\delta X))\). Actual ordinary primes \(p>X\) each own at most one exponent row because their lifted period exceeds \(X\). Thus this entire branch is absent on a density-one set of integer exponent rows, or relative density one of prime exponent rows under the displayed thin-index assumption, at unrestricted prime heights.

For example, this applies to actual ordinary owners that are Fibonacci primes for the shift \(+3\) (and for every fixed nonzero \(c\) with the same independence hypothesis). Put \(\alpha=(1+\sqrt5)/2,\ \beta=(1-\sqrt5)/2\) and \(\lambda=\alpha/\beta=-\alpha^2\). The power \(\lambda^k-1=\sqrt5 F_k/\beta^k\) is divisible at the primes above \(p=F_k\), and \(k=O(\log p)\). The index of a Fibonacci prime is prime except for \(k=4\) (apart from inadmissible coordinates \(F_1=F_2=1\)): \(F_d\mid F_k\) for \(d\mid k\), by the geometric series for \(\alpha^k-\beta^k\), and every composite \(k\ne4\) has a proper divisor \(d\ge3\). The same argument applies to Lucas primes \(p=L_k=\alpha^k+\beta^k\) with index \(2k\) for the congruence \(\lambda^{2k}=1\bmod\mathfrak p\): when an odd prime \(r\mid k\) and \(m=k/r>1\), the factorization of \(\alpha^k+\beta^k\) gives the proper divisor \(L_m>1\). Thus an index of a Lucas prime is either a power of two or a prime, aside from harmless bounded cases, so the doubled index menu is still thin. These fixed prime-recurrence families are examples of the exclusion, not an assertion that general square owners belong to such a family. No distribution of varying-prime wild lift phases is assumed or established.

