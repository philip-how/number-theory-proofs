# Large power-free prime support of shifted factorials

For a positive integer $U$ and an integer $\ell\ge3$, put
$$
 R_\ell(U)=\prod_{\ell\nmid v_p(U)}p.
$$
This is the product of the primes with valuation nonzero modulo $\ell$, with each prime counted once.

Fix an integer $\ell\ge3$, $r>0$, and $0<\epsilon<1$. Write $d=\varphi(\ell)$. For a density-one set of integers $n$, **simultaneously** for all integer shifts $0<|c|\le n^r$,
$$
 R_\ell(n!+c)>
 \exp\!\left\{\frac{\log^2 n}{2d\log\log n}
 \left(1+\frac{1-\epsilon}{\log\log n}\right)\right\}. \tag{1}
$$
More precisely, the exceptions in $[X,2X]$ number at most
$X\exp(-(\epsilon+o(1))\log X/\log\log X)$.

In particular if $a^e\mid n!+c$ and $\ell\mid e$, then $R_\ell(n!+c)\mid(n!+c)/a^e$. Thus (1) excludes divisors $a^e$ too close to the whole value. For cubes this gives a factor of
$\exp((1+o(1))\log^2 n/(12\log\log n))$ between the trivial ceiling $(n!+c)^{1/3}$ and the allowed $a$. Intermediate cube divisors, and the squarefree problem itself, are not controlled.

## Local classes and conductors

Write $1+n!/c=D z^\ell$ with $D$ a signed integer whose absolute value is $\ell$-free, and with $z>0$ rational. The support of $D$ satisfies
$$
 \operatorname{rad}(D)\le |c|R_\ell(n!+c).
$$
For $n\in[X,2X]$, choose $y=\gamma_r X$ with a sufficiently small fixed $\gamma_r>0$. Then $v_p(n!)>v_p(c)$ for every $p\le y$. For example, use $v_p(n!)\log p\ge\lfloor X/p\rfloor\log p$, first for $p\le\sqrt X$ and then for $p>\sqrt X$, choosing $\gamma_r$ so that the latter bound exceeds $r\log(2X)$. Thus $1+n!/c$ is a unit congruent to one modulo each such $p$. For $p\nmid\ell$ it is an $\ell$-th power in $\mathbb Q_p$ by Hensel's lemma, and hence $D$ is too.

In $K=\mathbb Q(\zeta_\ell)$, the Kummer class of $D$ gives a finite-order character $\chi_D$ via the action on an $\ell$-th root of $D$, using a fixed $\zeta_\ell$. Its conductor norm is at most $C_\ell\operatorname{rad}(D)^d$. Outside primes dividing $\ell$ only primes dividing $D$ can ramify, and any such ramification is tame with conductor exponent at most one. The exponent at the primes above divisors of $\ell$ is bounded in the fixed local fields, since sufficiently deep principal units are local $\ell$-th powers. The local conditions above give $\chi_D(\mathfrak p)=1$ for every prime ideal over $p\le y$, except possibly those over divisors of $\ell$. The number of different $D$ giving the same character is bounded in terms of $\ell$. For a ratio of two with the same sign, a positive real $\ell$-th root of $D_1/D_2$ would lie in $K$. Its field is a real subfield of the abelian field $K$, hence normal, and all its conjugates are among the at most two real roots. If the field is quadratic, the two roots are opposite, so the root is a rational multiple of $\sqrt s$ for one of the finitely many real quadratic subfields of $K$. Thus modulo rational $\ell$-th powers the ratio lies in a fixed finite set. Splitting into the two possible signs gives the same bounded multiplicity overall.

## Counting the classes with a large sieve

We use the norm-scale form of the [number-field large sieve](https://doi.org/10.1112/S0025579300002540). In the form needed here, for coefficients $b_{\mathfrak a}$ on principal ideals of norm at most $M$,
$$
 \sum_{N\mathfrak f\le Q}\ \sum_{\chi\bmod\mathfrak f}^{*}
 \left|\sum_{\mathfrak a}b_{\mathfrak a}\chi(\mathfrak a)\right|^2
 \ll_K (M+Q^2)\sum_{\mathfrak a}|b_{\mathfrak a}|^2, \tag{2}
$$
where the star indicates primitive finite-order ray class characters. For clarity, one derivation is as follows. Choose a balanced generator for each principal ideal, using the unit log lattice; its coordinates in a fixed integral basis are $O_K(M^{1/d})$. On these generators a primitive Hecke character of conductor $\mathfrak f$ is a primitive residue character, up to at most $h_K$ extensions of any single residue character. This follows from the ray class exact sequence: the restriction to principal classes records the local unit conductors, and its kernel consists of ordinary class characters. Gauss sums and residue-character orthogonality bound the sum at $\mathfrak f$ by the additive sum over its primitive frequencies, with factor at most $\varphi(\mathfrak f)/N\mathfrak f\le1$. Those frequencies have exact denominator ideal $\mathfrak f$ in the trace-dual lattice. A nonzero difference between frequencies of norms at most $Q$, modulo the trace-dual lattice, has field-norm absolute value at least $c_K Q^{-2}$ and hence some embedding of size at least $c'_K Q^{-2/d}$. The multidimensional additive large sieve on the integral-basis box then gives $(M^{1/d}+Q^{2/d})^d\ll_K M+Q^2$.

Take $b_{\mathfrak a}=1$ on the principal ideals of norm at most $M$ having only prime ideal factors of norm at most $y$, and omit primes above divisors of $\ell$. Write $T$ for their count. Every $\chi_D$ in the target set is one on these ideals, so (2) bounds the number of such $D$ by $O_K((M+Q^2)/T)$. The full smooth ideal count is $\asymp_K M\rho(u)$, $u=\log M/\log y$, in our range by [Scourfield's smooth-ideal theorem](https://www.numdam.org/articles/10.5802/jtnb.468/). The same lower bound up to a factor polynomial in $\log M$ suffices for $T$: removing the finitely many primes over $\ell$ costs at most such a factor, by counting preimages when stripping them. To make ideals principal, multiply an ideal of each class by a fixed integral ideal in the inverse class, chosen prime to $\ell$. These fixed ideals are smooth for large $X$ and have bounded norms. Apply the count with a constant-factor smaller length before multiplying, and lose at most the fixed number of ideal classes to collisions.

Take $Y$ equal to the right side of (1) evaluated at $2X$, and $Q\asymp_\ell (Y(2X)^r)^d$, $M\asymp Q^2$. With $L=\log X$, $L_2=\log\log X$ this gives
$$
 u=\frac{L}{L_2}\left(1+\frac{1-\epsilon}{L_2}+o(1/L_2)\right).
$$
The classical [Dickman–de Bruijn estimate](https://tenenb.perso.math.cnrs.fr/PPP/Diff-diff_eqns.pdf) gives $\log(1/\rho(u))=u(\log u+\log\log u-1+o(1))$, which here is $L-(\epsilon+o(1))L/L_2$. Thus, using bounded multiplicity, the number of possible $D$ is at most $X\exp(-(\epsilon+o(1))L/L_2)$; the polynomial factor in $\log M$ is negligible.

## Bounding the rows per class

Split $[X,2X]$ into a bounded number of intervals $[X_0,(1+\delta_0)X_0]$, with $\delta_0>0$ fixed and small. Fix one $D$ and choose one representative of each distinct rational root $z$ it supplies in such an interval. Write $J$ for the number of representatives. For odd $p\le y$ not dividing $\ell$, all these roots satisfy
$$
 D z^\ell\equiv1\bmod p^{e_p},\qquad
 e_p=\max\!\left(0,\lfloor X_0/p\rfloor-
                     \left\lfloor r\log(2X)/\log p\right\rfloor\right).
$$
If $e_p>0$ they are $p$-adic units, and there are at most $g_p=\gcd(\ell,p-1)$ possibilities modulo $p^{e_p}$ because the unit group is cyclic. In the $J$ representatives, the number of ordered pairs of distinct roots agreeing in this coordinate is at least $J^2/g_p-J$.

Set
$$
 W=\sum_{p\le y,\ p\nmid2\ell}e_p\log p,\qquad
 V=\sum_{p\le y,\ p\nmid2\ell}\frac{e_p\log p}{g_p}.
$$
By the weighted prime sum in arithmetic progressions,
$$
 W\le (1+o(1))X_0\log X_0,\quad
 V=(\kappa_\ell+o(1))X_0\log X_0,\quad
 \kappa_\ell=\frac1{\varphi(\ell)}
 \sum_{a\in(\mathbb Z/\ell)^\times}\frac{1}{\gcd(\ell,a-1)}
 >\frac1\ell.
$$
For these estimates the floors and subtraction in $e_p$ cost $O_{r,\ell}(X_0)$ after summing with weight $\log p$. The strict inequality follows because all terms are at least $1/\ell$, and the term at $a=-1$ is strictly greater for $\ell\ge3$.

For each pair of distinct roots, the logarithm of the product of the powers $p^{e_p}$ at its agreements is at most the logarithm of the absolute nonzero difference after clearing denominators with $c_1c_2$. The denominators divide $|c_i|$, and the logarithm of that cleared difference is at most
$$
 ((1+\delta_0)/\ell+o(1))X_0\log X_0 .
$$
Hence the total agreement weight $J^2 V-J W$ is at most
$$
 J(J-1)((1+\delta_0)/\ell+o(1))X_0\log X_0.
$$
Choosing $\delta_0$ so that $(1+\delta_0)/\ell<\kappa_\ell$ bounds $J$ by a constant depending on $\ell$. A repeated rational root has $n_1!/c_1=n_2!/c_2$, which forces $|n_1-n_2|\le r+O(1)$ by the size constraint on the shifts. Thus each $D$ contributes only $O_{r,\ell}(1)$ rows. Combining with the sieve proves (1).
