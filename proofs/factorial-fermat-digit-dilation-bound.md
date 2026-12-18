# An upper bound for a single factorial Fermat-quotient digit

*AI-assisted proof note. This is a restriction on the actual square-modulus digit of \(n!\), independent of its residue modulo the prime. It does not improve the ordinary-residue upper bound for fixed-shift square owners.*

Let \(p\) be an odd prime. For \(p\nmid u\), let \(q(u)=(u^{p-1}-1)/p\bmod p\), and put \(F(n)=q(n!)\) for \(0\le n<p\). For every \(\tau\in\mathbb F_p\), uniformly,
\[
             \#\{0\le n<p:F(n)=\tau\}\le \frac p4+O(p^{7/8}).
\]
In particular, if \(p\nmid c\), then \(p^2\mid n!+c\) implies \(F(n)=q(c)\), because \(q(-1)=0\). The theorem isolates information in the square-modulus digit; the ordinary constraint \(n!\equiv-c\bmod p\) is separate and is not used.

## Adjacent and reflected hits

Write \(W=((p-1)!+1)/p\bmod p\), \(H_j=\sum_{i=1}^j1/i\bmod p\), and \(D=W-2\tau\). Additivity of \(q\) on products and \(q(u+tp)=q(u)-t/u\bmod p\) will be used throughout. Modulo \(p^2\), Wilson reflection gives
\[
 n!(p-1-n)!\equiv(-1)^{n+1}(1+p(H_n-W)),
 \qquad F(n)+F(p-1-n)=W-H_n .
\]
For the first identity, divide \((p-1)!\) by the factors \(p-i\), \(i=1,\dots,n\), and expand their product to first order in \(p\).

Color position \(n\) by \(X\) if \(F(n)=\tau\), and by \(Y\) if \(F(p-1-n)=\tau\), allowing both colors. Double colors require \(H_n=D\). On an interval of length \(L\) any fixed harmonic fiber has size \(O(L^{2/3})\): for a gap \(h\), equality of the endpoints gives the nonzero rational function \(\sum_{i=1}^h 1/(n+i)\) equal to zero, with at most \(h\) roots by its distinct poles. For consecutive gaps, the long gaps contribute \(O(L/J)\), the short gaps \(O(J^2)\); choose \(J\asymp L^{1/3}\).

Adjacent \(X,X\) positions require \(q(j)=0\) at the connecting edge \(j\); the same holds after reflection for \(Y,Y\). There are \(O(p^{1/2+o(1)})\) such units \(j\in[1,p-1]\). Products of any two of them are integers below \(p^2\) in the subgroup of \(p-1\) units with zero quotient modulo \(p^2\), and each product has \(p^{o(1)}\) divisor representations. Thus same-color edges are sparse. It remains to bound the cross-color edges
\[
 E=\{1\le j<p:(X\text{ at }j-1,\ Y\text{ at }j)
                  \text{ or }(Y\text{ at }j-1,\ X\text{ at }j)\}.
\]
Each edge of the first type satisfies \(q(j)=D-H_j\); each of the second type satisfies \(q(j)=H_{j-1}-D\). This follows by subtracting \(F(j-1)\) from \(F(j)\) using the reflection identity for the \(Y\)-colored endpoint.

## Dilations of the cross-color edge set

Let \(1\le a,b\le K=\lfloor p^{1/8}\rfloor\), \(a\ne b\). We claim
\[
                       |aE\cap bE|\ll p^{2/3}K^{2/3}
\]
in \(\mathbb F_p^\times\). Cancel \(\gcd(a,b)\), write the resulting pair as \(A,B\), and put \(V=\max(A,B)\). A common point gives physical edges \(j,j'\) with \(Aj-Bj'=tp\) for one of \(O(V)\) integer carries \(t\). On each carry line the physical solutions have \(j=j_0+Bv,\ j'=j_0'+Av\), for \(v\) in an interval of length at most \(p/V+1\). Also
\[
              q(j')-q(j)=q(A)-q(B)+\frac{t}{Aj}.
\]
Fix the types of the two edges. The edge identities prescribe the left side as a signed difference of two harmonic values at \(j,j'\), each with offset \(0\) or \(-1\), plus a constant. Compare this equation at two physical points a distance \(h\) apart in \(v\). The resulting rational function in \(j\) has poles from the \(Bh\) terms in the first harmonic difference, from the \(Ah\) terms of the second, and from \(0,-Bh\) in the carry term. Modulo \(p\) the second group can be written with poles of the form \(-B(\epsilon'+r)/A\), \(1\le r\le Ah\), and the first has integral poles \(-(\epsilon+s)\), \(1\le s\le Bh\), with offsets in \(\{0,-1\}\).

For \(2ABh+O(V)<p\), a pole unique to one harmonic group always survives. If \(A>B\), choose an \(r\) for which \(A\nmid(\epsilon'+r)\), using \(\gcd(A,B)=1\) to ensure it is not an integer pole; if \(B>A\), choose \(s\) with \(B\nmid(\epsilon+s)\) so its integer pole cannot be in the other group or the carry endpoints. The size condition ensures that equality modulo \(p\) between these small fractions and the other poles would already be equality over the rationals. The rational function is therefore nonzero and has at most \(O(Vh)\) roots. With gap cutoff \(J\asymp(p/V^2)^{1/3}\), the size condition holds for all \(h\le J\). On one carry interval and for one pair of edge types the short gaps contribute \(O(VJ^2)\), the long \(O((p/V)/J+1)\), totaling \(O(p^{2/3}V^{-1/3})\). Summing over the carry intervals and the four pairs of types proves the claim.

The first two terms of inclusion-exclusion for the dilates \(aE\), \(1\le a\le K\), give
\[
              p\ge K|E|-O(p^{2/3}K^{8/3}).
\]
With this \(K\), \(|E|=O(p^{7/8})\).

Finally, if the target hit count is \(m\), at least \(2m-O(p^{2/3})\) positions have at least one color. A path on \(p\) positions with \(R\) occupied positions has at least \(2R-p-1\) adjacent occupied pairs, by counting the maximal runs. Every such pair is either a same-color edge or a cross-color edge. The bounds above give \(4m-p\ll p^{7/8}\), as claimed.

The same proof gives a local consequence with no new arithmetic estimates. For any physical interval \(I\) of length \(L\), count occupied positions there; its two colors have total count \(\#\{F(n)=\tau:n\in I\}+\#\{F(n)=\tau:n\in p-1-I\}\). The double-color count is \(O(L^{2/3})\), and the global edge bounds still apply. For \(L\ge p^{7/8+\varepsilon}\), at least one of \(I,p-1-I\) therefore has target density at most \(1/4+o(1)\), uniformly in position and target.

## Simultaneous menus of target digits

Let \(T\subset\mathbb F_p\) be nonempty and use \(F(n)\in T\) instead of \(F(n)=\tau\). Put \(s=|T+T|\), \(d=|T-T|\). A reflected double color now gives one of \(s\) values of \(H_n\), for \(O(s p^{2/3})\) exceptions. A same-color adjacent edge gives one of \(d\) values of \(q(j)\), for \(O(d p^{1/2+o(1)})\) exceptions. The product-counting proof works for each fixed value of \(q\): the two products then lie in a single coset rather than in the zero subgroup.

Each cross edge gives \(q(j)=W-\sigma-H_j\) or \(q(j)=H_{j-1}-W+\sigma\) for some \(\sigma\in T+T\). Fix the two values of \(\sigma\) as well as the two signs in the intersection argument. This costs \(s^2\) in the bound for \(|aE\cap bE|\), and all gap estimates are otherwise unchanged. Choose \(K\asymp p^{1/8}s^{-3/4}\) when the expression is at least 2. The union bound now gives \(|E|\ll p^{7/8}s^{3/4}\). If this choice is unavailable, the same estimate is already trivial. Thus
\[
 \#\{n:F(n)\in T\}\le\frac p4+
 O\!\left(p^{7/8}s^{3/4}+s p^{2/3}+d p^{1/2+o(1)}\right).
\]
The error is \(o(p)\) for arbitrary menus with \(|T|\le p^{1/12-\varepsilon}\) or an additive interval of length at most \(p^{1/6-\varepsilon}\), for any fixed \(\varepsilon>0\). In particular the assertion applies at once to the square-divisor digits of every shift in a fixed finite list. It does not require those shifts to have distinct quotient digits.
