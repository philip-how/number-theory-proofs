# Cyclotomic compression of the exact-height relation budget

*AI-assisted proof note, 21 December 2026. Independently AI-audited. This gives a sharper leading constant for the classical small-multiplicative-subgroup bound and an actual ordinary square-owner exclusion with a specified large shortest-vector gcd. It does not improve the generic exponent or settle any fixed-shift squarefree-infinitude question.*

Let \(b_1,\ldots,b_m\) be multiplicatively independent nonzero rational numbers, \(m\ge2\), with signs allowed. For \(v=(v_i)\in\mathbb R^m\) use the true logarithmic numerator height \(h(v)\) on the finitely generated multiplicative group, extended homogeneously on its real span. For pairwise coprime integer bases \(c_i=\log|b_i|>0\) and
\[
              h(v)=\max\left(\sum_{v_i>0} c_i v_i,\
                              \sum_{v_i<0} c_i |v_i|\right).
\]
Its unit-ball volume is \(V=\binom{2m}m/(m!\prod_i c_i)\). More generally for rational bases take the usual polyhedral height from their prime valuations; if they are multiplicatively independent, the height is a norm and its ball is compact. The subsequent proof works for a fixed centrally symmetric convex polyhedron, with constants depending on the bases.

At a prime \(p\) outside their support, let \(d_p=|\langle b_1,\ldots,b_m\bmod p\rangle|\) and let \(\Lambda_p\subset\mathbb Z^m\) be its relation lattice, of index \(d_p\). Fix \(D\to\infty\) and put \(T=(2^m D/V)^{1/m}\). Minkowski gives a nonzero relation \(v\) with \(h(v)\le T\) at each \(d_p\le D\) (including equality by a limiting argument). Choose one minimizing \(h\), and write \(v=g u\), \(g\ge1\), \(u\) primitive integral. Let \(A/B=\prod_i b_i^{u_i}\) in reduced rational form, \(B>0\), \(A\ne0\). Then the order of \(A/B\bmod p\) is exactly \(g\): it divides \(g\), and a smaller positive order \(g'\) would give the relation \(g'u\) of strictly smaller positive height. Hence \(p\mid\Phi_g(A,B)\), the homogeneous cyclotomic value, since \(g\mid p-1\) and \(p\nmid AB\). The cyclotomic value is nonzero by multiplicative independence and the absence of nontrivial rational roots of unity except \(\pm1\). Also
\[
            \log|\Phi_g(A,B)|
                  \le\varphi(g)(h(u)+\log2).
\]
One of opposite primitive directions suffices, because their markers have the same prime divisors. We need only multiply markers for \(h(u)\le T/g\), with \(u\) primitive and \(g\ll T\) by fixed norm equivalence.

For clarity, the standard primitive lattice estimate used here follows by Möbius inversion. The full nonzero lattice-vector count in the ball of radius \(R\) is \(V R^m+O(1+R^{m-1})\) for a fixed polyhedron, by comparing unit cubes and the dilates between radii \(R\pm O(1)\). By radial integration,
\[
       \sum_{0<h(w)\le R} h(w)
             = \frac{mV}{m+1}R^{m+1}+O(1+R^m).
\]
For primitive \(u\), invert over common divisors \(j\ll R\), with \(h(jw)=j h(w)\). The main term includes \(\sum_{j\ge1}\mu(j)/j^m=1/\zeta(m)\), with tail cost \(O(R^2)\) (absorbed by \(O(R^m)\)); the errors cost at most \(O(R^m\log(2R))\) for \(m\ge2\), since \(\sum_{j\le CR}j^{1-m}\ll\log(2R)\). Dividing by two for opposite directions gives the primitive weighted sum
\[
       \sum_{\substack{u\ \mathrm{primitive}/\pm\\h(u)\le R}}h(u)
          =\frac{mV}{2(m+1)\zeta(m)}R^{m+1}
                         +O(1+R^m\log(2+R)).
\]
Now multiply by \(\varphi(g)\) at \(R=T/g\), summing \(g\ll T\). The main sum is
\[
             \sum_{g\ge1}\frac{\varphi(g)}{g^{m+1}}
                       =\frac{\zeta(m)}{\zeta(m+1)},
\]
by the classical totient Dirichlet series. Extending from \(g\ll T\) costs \(O(T^2)\). The accumulated error and the extra \(\log2\) term are \(O(T^m\log^2(2T))\), since \(\varphi(g)\le g\) and the number of primitive vectors at \(T/g\) is \(O((T/g)^m)\) on the nonempty range \(T/g\gg1\). Therefore
\[
 \boxed{\displaystyle
   \sum_{\substack{p\ \mathrm{outside\ support}\\d_p\le D}}\log p
       \le
       \frac{m}{2(m+1)\zeta(m+1)}
           (2^m)^{1+1/m}V^{-1/m}D^{1+1/m}
        +O(D(\log(2D))^2).}
\]
The leading coefficient replaces the previously published exact height coefficient by the factor \(1/\zeta(m+1)\), with no asymptotic conjecture for the primes in question. For \(m=2\), bases \(2,-3\), the height ball area is \(3/(\log2\log3)\) and the old numerical coefficient \(1.343517\ldots\) is reduced asymptotically to about \(1.1177\).

## Large shortest-vector gcd

There is also a uniform subcone bound: suppose \(d_p\le D\) and some minimal-height relation vector has coordinate gcd \(g\ge G\), \(G\ge1\). For each \(g\), the log mass of its cyclotomic markers is \(O(\varphi(g)(T/g)^{m+1})\) by the elementary lattice count and bounded-rank height estimate. Consequently their sum over \(g\ge G\) is
\[
                          O(D^{1+1/m}/G^{m-1}).
\]
The statement remains true if all minimal vectors are assumed to meet the gcd requirement, or if one chooses any minimizer and imposes the requirement on it. It is enough that a single minimizer meeting the condition exists. This saves even when the minimal-height vector itself is not unusually short.

For the actual equation \(p^2\mid2^n+3\), the rank of the subgroup generated by \(2,-3\bmod p\) is precisely \(d_p=\operatorname{ord}_p2\). Take \(X<n\le2X\) and \(p>X\) ordinary, so \(p\operatorname{ord}_p2>X\) is its square-hit period, giving at most one genuine owner row per prime. Among such rows, the number with a genuine owner satisfying \(d_p\le D\) and a minimal true-height relation of coordinate gcd at least \(G\) is thus
\[
                            O(D^{3/2}/(G\log X)).
\]
There is no upper restriction on \(p\). In particular the class is absent on a relative-density-one set of prime exponent rows if \(D^{3/2}=o(XG)\); the analogous integer-row criterion is \(D^{3/2}=o(XG\log X)\). This extends the skew-small-vector exclusion to shortest vectors that need not be unusually short but have a large common divisor. It does not force the generic primitive shortest vector to have such a divisor.

## Audit and limitations

For rational bases multiplicative independence as usual excludes even a signed root of unity: if a product were \(-1\), squaring its exponent vector would contradict independence. The cyclotomic exact-order test also excludes any characteristic equal to or dividing \(g\) automatically, since \(g\) is an order in \(\mathbb F_p^\times\). The primitive lattice error is handled uniformly for all nonempty \(T/g\gg1\); \(g\ll T\) and \(\sum \varphi(g)/g^m=O(\log T)\) when \(m=2\), bounded for larger \(m\). The leading factor is asymptotic, not a numerically certified finite-\(D\) inequality; it should not be substituted into a finite tail constant without controlling the error. The subcone transfer concerns only ordinary primes, using their actual lifted period; the same transfer to common-Wieferich primes is not justified.
