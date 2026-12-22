# Density of the weighted factorial class of weight \(2r\), for every exponent

22 December 2026.

Fix any integer \(r\ge2\), and let \(q\) be its least prime divisor. Use the natural weighted factorial classes of [Bérczes, Dujella, Hajdu, Saradha and Tijdeman, *Products of factorials which are powers* (2019), §3](https://math.unideb.hu/sites/default/files/inline-files/bdhst_revised2.pdf) (their notation is normally for prime \(r\), extended here to all \(r\)): a representation of \(n\) is
\[
 \prod_{j=1}^k(a_j!)^{e_j}=y^r,\qquad
 n=a_1>a_2>\cdots>a_k\ge2,\quad 1\le e_j<r.
\]
The weight is \(\sum e_j\); \(F^{(r)}_j\) denotes the largest arguments admitting weight at most \(j\), and \(D^{(r)}_j=F^{(r)}_j\setminus F^{(r)}_{j-1}\), with the harmless convention at 1. We prove **unconditionally**
\[
 \boxed{\displaystyle \lim_{X\to\infty}
    \frac{\#(D^{(r)}_{2r}\cap[1,X])}{X}=1-\frac1{\zeta(q)}.} \tag{1}
\]
More strongly, all but \(o(X)\) of the \(q\)-power-free integers up to \(X\) have no weighted representation of weight \(\le2r\). For prime \(r\), the constant is \(1-1/\zeta(r)\); for \(r=2\), (1) is the [four-factorial density theorem](factorial-d4-density-yudin-question-8-1.md), established earlier in response to Yudin's Question 8.1. The contribution here is the extension to arbitrary exponents and all permitted weights. This proof uses the unconditional [short nonzero-profile theorem](factorial-short-blocks-yudin-question-8-2.md), itself based on the prime equidistribution estimates in Matomäki–Radziwiłł–Shao–Tao–Teräväinen, and the [Matomäki–Radziwiłł short multiplicative averages theorem](https://annals.math.princeton.edu/wp-content/uploads/annals-v183-n3-p06-p.pdf). It does not use abc. Independent AI mathematical checking passed; not externally peer reviewed or formalized, and no priority claim. The fixed-shift squarefreeness cases of Erdős #1102 remain open.

## 1. Small weights and decomposition

Work in dyadic ranges \(n\in[X,2X]\). For the representation above, consider its integer-label exponent profile \(w(t)=\sum_{j:a_j\ge t}e_j\), so that the product of factorials is \(\prod_{t\le n}t^{w(t)}\). By Corollary 1 of the short nonzero-profile theorem, uniformly over all representations of weight at most \(2r\),
\[
             \#\{t:w(t)\not\equiv0\bmod r\}\le L_X=X^{o(1)}. \tag{2}
\]
We may take a common upper bound \(L_X\ge1\) since the number of factorial arguments is at most \(2r\). The nonzero residues form at most two blocks, because \(w(t)\) is a nonincreasing function of \(t\), with values between 1 and \(2r\) on \([1,n]\); the only possible internal zero modulo \(r\) occurs where \(w(t)=r\).

We recall a useful elementary estimate. For every fixed sufficiently small \(\eta>0\), the number of labels \(n\in[X,2X]\) having no prime \(p>X^\eta\) with \(v_p(n)=1\) is \(O(\eta^2 X)+o_\eta(X)\). Indeed, those with some large repeated prime are at most \(\sum_{m>X^\eta}2X/m^2=O(X^{1-\eta})\). The rest of the exceptional integers are \(X^\eta\)-smooth. For \(Y=X^\eta\), put \(L_Y(n)=\sum_{p\le Y}v_p(n)\log p\). The second-moment bound
\[
                    \sum_{n\le2X}L_Y(n)^2=O(X(\log Y)^2)       \tag{3}
\]
follows by expanding valuations as sums of prime-power divisibility indicators: distinct-prime cross terms are bounded by \(2X\) times the product of their reciprocal prime powers, summing to \(O(X(\log Y)^2)\); same-prime terms contribute \(O(X\sum_{p\le Y}(\log p)^2/p)\), by summing \(p^{-\max(j,k)}\). The usual elementary prime-weighted estimates bound these sums. For a smooth \(n\in[X,2X]\), \(L_Y(n)=\log n\ge\log X\), establishing the assertion.

If total weight is below \(2r\), the nonzero support modulo \(r\) consists of the upper block ending at \(n\), and possibly a prefix starting at 1. This follows directly from the monotone profile: a zero at \(r\) may separate that prefix from the upper block; when weight equals \(r\), the prefix is absent. By (2) each such block has length at most \(L_X\), so the prefix cannot contain a multiple of any prime \(p>X^\eta\), for large \(X\). If \(v_p(n)=1\) then no other label of the upper block is divisible by \(p\). The nonzero \(w(n)=e_1\bmod r\) contradicts the power condition. By (3) and letting \(\eta\downarrow0\), the union of all endpoint classes of weight \(<2r\) is \(o(X)\).

For weight exactly \(2r\), if the descending cumulative sum of the factorial weights never equals \(r\), there is just a single nonzero block ending at \(n\), again of length at most \(L_X\). Such representations have density zero by the same argument. Otherwise split the factorial arguments uniquely into the upper and lower groups of weight \(r\) each. Each comprises at least two distinct arguments since every weight is \(<r\). Removing the \(r\)-th powers of the smallest factorial in each group yields two disjoint consecutive blocks:
\[
 U(n)=\prod_{j=0}^{H_1-1}(n-j)^{u_j},\quad
 V(m)=\prod_{j=0}^{H_2-1}(m-j)^{v_j},\quad
 n>n-H_1>m>m-H_2\ge2,\quad 1\le u_j,v_j<r.
\]
Here \(U(n)V(m)\) is an \(r\)-th power, and both \(H_1,H_2\le L_X\) by (2). Weight profiles are cumulative sums, so for fixed \(H\) there are only \(O_r((H+1)^r)\) possible profiles. Set
\[
 V'(m)=\prod_{j=0}^{H_2-1}(m-j)^{r-v_j}.
\]
Since \(V'= (\prod_{j<H_2}(m-j))^r/V\), the power condition is equivalent to equality of \(r\)-free kernels:
\[
          U(n)=D x^r,\qquad V'(m)=D y^r.                     \tag{4}
\]

## 2. Tight upper lengths in density

The argument in §2 of the earlier D4 density theorem generalizes to all nonzero weights. For completeness fix \(0<\alpha<1/10\) and a function \(h=h(X)\to\infty\) with \(h\le\log X\). The Matomäki–Radziwiłł short-interval theorem applied to the completely multiplicative \(f_X(t)=1_{P^+(t)\le X^{1-\alpha}}\) says all but \(o_\alpha(X)\) endpoints have \(\gg\alpha h\) labels \(u\in[n-h+1,n]\) with a prime divisor \(p>X^{1-\alpha}\). The long mean complement is \(\gg\alpha\), by the prime number theorem summed over cofactors up to \(X^\alpha/2\); the theorem is uniform for bounded real multiplicative functions, as in the earlier D4 argument. All these primes have \(v_p(u)=1\).

By (3), the number of labels \(w\in[X-h,2X]\) without a prime \(p'>X^{3\alpha}\) of exact valuation one is \(O(\alpha^2X)+o_\alpha(X)\). Hence by averaging counts of their appearances as neighbors \(w=u-1\) in the last \(h\) labels, and Markov's inequality, all but \(O(\alpha X)+o_\alpha(X)\) endpoints have a pair of adjacent labels \(w=u-1,u\) inside that interval with such \(p',p\), respectively.

If a representation has \(H_1\ge h\), both labels occur in its upper block, with weights nonzero modulo \(r\). Since \(p,p'\) exceed \(L_X\), each divides only its designated upper term, and with valuation exactly one. Thus each must divide a lower label to cancel its nonzero residue. Write \(u=ap\), \(v=tp\) for the lower label carrying \(p\), with \(1\le t<a\le2X^\alpha\) (the blocks are disjoint and ordered), and \(v'\) for the lower label divisible by \(p'\). Then
\[
                  p'\mid a v'-t w=a(v'-v)+t .
\]
The integer on the right is nonzero because \(0<t<a\), with absolute value \(\le aL_X+t<X^{3\alpha}\). This contradiction shows the endpoints having upper length \(\ge h\) have upper density \(O(\alpha)\) for each \(\alpha\). Let \(\alpha\downarrow0\). It holds for every diverging \(h\le\log X\); therefore for any target exceptional proportion one can choose a fixed \(K\) so that upper length \(>K\) has smaller upper density. (Otherwise a diagonal sequence of diverging thresholds \(h\) contradicts this conclusion.)

## 3. Tight lower lengths once upper lengths are bounded

Let \(Z_s(A)=(A/\operatorname{sf}_s(A))^{1/s}\) for \(s\ge2\). For a weighted consecutive product \(B=\prod_{j<H}(t-j)^{b_j}\) with \(1\le b_j<r\),
\[
           \log Z_r(B)\le2\sum_{j<H}\log Z_2(t-j)
                          +O(H\log(2H)).                    \tag{5}
\]
For \(p>H\), only one term contributes: if its valuation is \(e\ge1\), then \(\lfloor b_j e/r\rfloor\le e-1\le2\lfloor e/2\rfloor\). For \(p\le H\), the excess from combining floors is bounded by the number of terms divisible by \(p\), at most \(H/p+1\), and the sum weighted by \(\log p\) is \(O(H\log(2H))\). These observations prove (5).

For fixed \(H\), all but \(O_{H,\delta}(X^{1-c})\) labels \(t\le2X\) have \(Z_r(B)\le X^\delta\) for some \(c>0\) depending on \(H,\delta\), uniformly over the allowed weights. Indeed the number with a square-root of square part exceeding \(X^\xi\) is \(O(X^{1-\xi})\) by summing multiples of \(d^2\) for \(d>X^\xi\). Apply this for each of the fixed \(H\) terms with \(\xi=\delta/(4H)\), then use (5). In particular, for fixed \(K\), outside \(o(X)\) endpoints all upper profiles of length \(\le K\) have \(x=Z_r(U)\le X^\delta\).

For each fixed lower profile with start \(m\), size \(H_2\) and weights, \(D=\operatorname{sf}_r(V')\) is fixed. For each of the finitely many upper profiles of length \(\le K\), and each \(x\le X^\delta\), \(U(n)=D x^r\) has at most one eligible \(n\) by strict monotonicity. Thus there are \(O_{r,K}(X^\delta)\) typical upper endpoints for any fixed lower profile and start.

Fix \(0<\delta_0<1/2\). If \(m<X^{\delta_0}\), there are at most \(X^{\delta_0+o(1)}\) lower starts and profiles (by (2) and the fixed weight-profile complexity). Their typical upper endpoints are \(o(X)\) if \(\delta\) is small. Otherwise every lower term is at least \(X^{\delta_0}/2\) for large \(X\), and \(\log V'\ge(\delta_0/2)H_2\log X\). Meanwhile \(\log D\le(r-1)K\log(2X)\). For \(H_2\) exceeding a sufficiently large fixed constant depending on \(K,r,\delta_0\), (4) implies \(\log Z_r(V')\ge(\delta_0/(4r))H_2\log X\). The overlap term in (5) is \(o(H_2\log X)\) by (2), so at least one lower label has \(Z_2(m-j)\ge X^{\delta_0/(16r)}\). There are \(O(X^{1-\delta_0/(16r)+o(1)})\) possible starts with such a label within \(L_X\) positions, again by the square-part divisor count. Multiplying by \(X^{o(1)}\) lower profiles and \(O_{r,K}(X^\delta)\) typical upper endpoints yields \(o(X)\) when \(\delta<\delta_0/(32r)\).

Combining with §2, for any fixed target exceptional proportion, both block lengths are bounded by a suitable fixed constant outside that proportion of endpoints.

## 4. Fixed weighted profiles have negligible \(q\)-free upper endpoints

It remains to consider finitely many fixed profiles. Write \(A=\sum_j u_j\) and \(B=\sum_j(r-v_j)\) for the degrees of \(U,V'\), respectively. Outside \(o(X)\) typical upper endpoints take \(x\le X^\delta\) for arbitrarily small fixed \(\delta>0\), using (5).

If \(A>B\), then \(D\gg X^{A-r\delta}\) exceeds \(V'(m)\le(2X)^B\) for sufficiently small \(\delta\), impossible. If \(A<B\), choose fixed \(\delta'>0\) with \(A+r\delta'<B\). Outside the power-saving exceptional set of lower starts with \(y>X^{\delta'}\), we have \(V'(m)\le(2X)^AX^{r\delta'}\), so \(m=O(X^{(A+r\delta')/B})\). Each \(m\) gives at most \(O(X^\delta)\) typical upper starts; apply the same bound separately for the power-saving exceptional set. Both contributions are \(o(X)\) if \(\delta\) is sufficiently small.

Suppose \(A=B\). If both lengths are one, then \(U=n^A,\ V'=m^A\) with \(1\le A<r\). By (4), \(n/m\) is a rational \(d\)-th power for \(d=r/\gcd(r,A)\ge q\). For \(q\)-power-free \(n\) this is impossible when \(m<n\): a reduced fraction \(c/e\) with \((c/e)^d=n/m>1\) has \(c>1\) and \(c^d\mid n\).

For all other fixed profiles of equal degree, center the monic polynomials by their weighted root means. Put
\[
 U_0=n-\frac{\sum_j j u_j}{A},\qquad
 V_0=m-\frac{\sum_j j(r-v_j)}{A},
\]
so \(U(n)=F(U_0), V'(m)=G(V_0)\), where \(F,G\) are monic of degree \(A\) and both have zero degree-\(A-1\) coefficient. Their distinct roots each form a consecutive, equally spaced sequence of step one, with the given positive integer multiplicities. The upper weighted mean is greater than the lower weighted mean since all upper terms exceed all lower terms, thus \(U_0>V_0>0\). As degrees match, \(U(n)>V'(m)\); hence \(y<x\le X^\delta\) by (4), and \(V_0\gg X^{1-r\delta/A}\) from \(V'=U(y/x)^r\). Expanding both fixed polynomials around infinity gives
\[
 \left|\frac{V_0}{U_0}-(y/x)^{r/A}\right|
       \ll_{F,G}\frac1{U_0 V_0}\ll X^{-2+r\delta/A}.
\]
Indeed \(F(Z)=Z^A(1+O(Z^{-2}))\) and likewise \(G\), so the error is \(O((V_0/U_0)(U_0^{-2}+V_0^{-2}))\). The ratio \(V_0/U_0\) is rational with denominator at most \(2AX\), hence distinct ratios are separated by \(\gg X^{-2}\). For each pair \(x,y\) there are \(O_{F,G}(1+X^{r\delta/A})\) such ratios. For a given ratio \(0<\lambda<1\), the equation
\[
                y^r F(U_0)-x^r G(\lambda U_0)=0
\]
is not identically zero: if the lengths differ, the polynomials have different numbers of distinct roots, and if the lengths coincide and are at least two, the root spacings of \(F(Z)\) and \(G(\lambda Z)\) are respectively 1 and \(1/\lambda\), which cannot coincide. (The case of both lengths one was handled already.) Therefore there are at most \(A\) possible \(U_0\) and hence upper starts. Summing over \(x,y\le X^\delta\) yields \(O_{F,G}(X^{2\delta+r\delta/A})=o(X)\) for sufficiently small fixed \(\delta\).

This proves that for each fixed pair of profiles all but \(o(X)\) of the \(q\)-power-free upper endpoints are excluded. The lengths are jointly tight by §§2–3, so letting the target exceptional proportion tend to zero proves the same for all representations of weight \(2r\). Section 1 accounted for the possible single support block and all smaller weights.

## 5. Lower density and conclusion

Almost every non-\(q\)-power-free integer \(n\le X\) can be written \(n=d t^q\) with \(d=\operatorname{sf}_q(n)\ge3\) and \(t\ge2\): the cases \(d=1,2\) alone number \(O(X^{1/q})\). Put \(b=r/q\), a positive integer \(<r\). Then
\[
 (n!)^b((n-1)!)^{r-b}(d!)^{r-b}((d-1)!)^b
    = ((n-1)!(d-1)!\,d t)^r.
\]
The four arguments are distinct and at least 2, since \(n-1>d\ge3\). Thus every such \(n\) has an allowed representation of weight \(2r\). Section 1 shows that endpoints of minimal weight below \(2r\) have density zero; §4 together with tightness gives density zero of \(q\)-free endpoints admitting weight \(2r\). Consequently the class of minimum weight \(2r\) differs from the non-\(q\)-power-free integers by a set of density zero, and the classical \(q\)-free density \(1/\zeta(q)\) proves (1).

This provides the entire weight-\(2r\) density for arbitrary fixed \(r\), including composite exponents. It does not assert a density classification of higher tiers \(2r+1,\ldots,3r\).
