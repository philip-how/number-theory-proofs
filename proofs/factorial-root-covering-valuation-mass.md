# Weighted factorial valuation loss from polynomial root-covering obstructions

*AI-assisted proof note, 23 December 2026. Uses the named independently verified all-number-field Dedekind ERH in the preceding [root-covering and multifactor profile theorem](factorial-root-covering-and-multifactor-profiles.md). The deductions and algebra here are not themselves Lean-formalized. These are global gcd and exact cofactor-congruence restrictions; they do not exclude arbitrary singleton square owners.*

## 1. Statement

Fix \(c\ne0\), write \(F=n!/|c|\), \(s=\operatorname{sgn}c\), \(S=F+s\) and \(L=\log F\), for sufficiently large \(n\) so that \(F\) is integral. Let \(P\in\mathbb Z[T]\) be an irreducible polynomial over \(\mathbb Q\), of degree \(d\ge2\). Let \(\mathcal M(P)\) be its Mahler measure, put
\[
 U=\log(2d\mathcal M(P)),\qquad Z=d^2U,
\]
and let \(b\ge1\) be the number of Galois orbits on ordered pairs of distinct complex roots of \(P\). There are at most \(d-1\) such orbits, by transitivity and the action of a point stabilizer on the other roots.

**Theorem.** Under the named checked Dedekind ERH, there is an absolute constant \(C\) such that whenever \(n\ge4 Z^2\), for **every** integer \(Y\),
\[
 \boxed{\displaystyle
 \log\frac{F}{\gcd(F,P(Y))}
   \ \ge\ \frac{bn}{d}\left(\log\frac{n}{d^4U^2}-C\right)
                 -\log|c| .}                     \tag{1}
\]
The gcd is the positive gcd, with the convention \(\gcd(F,0)=F\). This is a statement about the total lost factorial valuation mass, not only a count of primes near the endpoint. The right side may of course be replaced by its positive part.

For example, if the coefficient heights are polynomial in \(n\) and \(d\le n^\alpha\), fixed \(\alpha<1/4\), then
\[
 \log\frac{F}{\gcd(F,P(Y))}
       \ \ge\ \frac{b}{d}(1-4\alpha-o(1))L
 \tag{2}
\]
uniformly. The leading constant \(b/d\) is retained at fixed degree and polynomial height.

We use the same verified theorem OAI.NumberTheory.ERH.extended_riemann_hypothesis for every number field, [verification report (Sutherland, MIT), pinned OpenAI math commit 0a7d702ba75d](https://math.mit.edu/~drew/erh/). All constants below are uniform in the polynomial and actual exterior owner; only fixed exponents or the selected fixed Chebyshev-type weight affect the constants.

## 2. Proof: dyadic reciprocal weights and the exact factorial valuation loss

The root-moment argument in Sections 1.1--1.3 of the linked theorem works with any fixed smooth nonnegative weight \(w\) of compact support in \((0,\infty)\). In particular, the sum of logarithmic discriminants of the off-diagonal root-pair fields is at most \(2d\log|\operatorname{disc}(P)|\). The bound
\[
 \log|\operatorname{disc}(P)|\le d\log d+(2d-2)\log\mathcal M(P)
\]
and the leading coefficient bound \(|a_0|\le\mathcal M(P)\) show that \(U=\log(2d\mathcal M(P))\) can be used throughout that proof instead of the coefficient-norm bound. This saves any separate large bound for the coefficient heights of an irreducible factor of a polynomial.

Let \(\mathcal D\) be the set of primes not dividing \(a_0\operatorname{disc}(P)\) at which \(P\) has no root. Retaining the off-diagonal main coefficient \(b\) in the first/second root moment inequality gives, for \(X\ge1\),
\[
 \sum_{q\in\mathcal D}w(q/X)\log q
 \ge \frac{bW X}{d}
           -C_w(\sqrt X\,dU+d^2U),\qquad
 W=\int_0^\infty w(t)\,dt .                      \tag{3}
\]
Briefly, the good-prime moments of \(1,\rho(q),\rho(q)(\rho(q)-1)\) have main terms \(WX,WX,bWX\) respectively. The degree-one smoothed prime ideal estimate under ERH has error \(O_w(\sqrt X(\log|d_E|+[E:\mathbb Q]))\), and removing the bad primes costs their log-product times the relevant moment bound. The inequality \(\rho(\rho-1)\le d(\rho-1+\mathbf 1_{\rho=0})\) gives (3). No splitting-field discriminant of factorial-in-degree size is needed.

Choose a fixed smooth decreasing function \(\phi(t)\) on \((0,\infty)\), with values in \([0,1]\), equal to one for \(t\le1\) and zero for \(t\ge2\), and put
\[
 \psi(t)=\phi(t)-\phi(2t),\qquad w(t)=\psi(t)/t.
\]
The function \(\psi\) is nonnegative, supported in \((1/2,2)\). Telescoping gives \(\sum_{j\in\mathbb Z}\psi(t/2^j)=1\) for every \(t>0\). Its reciprocal integral is
\[
 \int_0^\infty\psi(t)\frac{dt}{t}=\log2;
\]
one sees this by integrating the difference of the two translates between endpoints \(a<1/2\) and \(b>2\) and changing variables in its second term. Use this \(w\) in (3) and divide by \(X\):
\[
 \sum_{q\in\mathcal D}\psi(q/X)\frac{\log q}{q}
 \ \ge\ \frac{b\log2}{d}
             -C_w\left(\frac{dU}{\sqrt X}+\frac{d^2U}{X}\right).
 \tag{4}
\]

Take \(X_0=Z^2\), \(X_j=2^j X_0\), \(0\le j\le J_0\), where \(J_0\) is the largest integer with \(X_{J_0}\le n/4\). The assumption guarantees \(J_0\ge0\). On the support of \(\psi(q/X_j)\) we have \(q\le2X_j\le n/2\), so
\[
 v_q(n!)\ge\left\lfloor n/q\right\rfloor
            \ge (n-q)/q\ge(n-2X_j)/q.
\]
Every \(q\in\mathcal D\) is absent from \(P(Y)\) for every integer \(Y\). The truncated partition weights sum to at most one. Therefore
\[
\begin{split}
 \log(F/\gcd(F,P(Y)))
 &\ge\sum_{\substack{q\in\mathcal D\\q\le n}}
                        v_q(F)\log q\\
 &\ge \sum_{j=0}^{J_0}(n-2X_j)
          \sum_{q\in\mathcal D}\psi(q/X_j)\frac{\log q}{q}
       -\log|c|.
\end{split}                                                     \tag{5}
\]
The fixed normalization cost \(\log|c|\) is subtracted only once, since all the weights are nonnegative and sum to at most one.

The two total errors from (4), after multiplying by the nonnegative weights \(n-2X_j\), are bounded by
\[
 C_w n\sum_{j\ge0}\left(\frac{dU}{2^{j/2}Z}
                             +\frac{d^2U}{2^j Z^2}\right)
       =O_w(n/d),
\]
since \(Z=d^2U\), \(U\ge1\). The total floor loss in the main term is at most \((b\log2/d)\sum_j2X_j=O(bn/d)\). Finally
\((J_0+1)\log2\ge\log(n/(4Z^2))\). Substituting (4) in (5) gives (1), because \(b\ge1\) absorbs the error \(O(n/d)\). This proof does not require a threshold depending further on \(\log n\): the geometric sum absorbs the first few lowest dyads even if the pointwise lower bound (4) there is negative.

For the asymptotic example (2), \(\log U=O(\log\log n)\) for polynomial coefficient heights, \(d\le n^\alpha\), and \(L=n\log n-n+O_c(\log n)\); substituting in (1) proves the assertion.

## 3. The exact actual cofactor-residual identity and factorial prefix obstruction

Suppose \(p>n\) is an **actual** prime and \(p^e\mid S\), \(e\ge1\); the exponent may be smaller than the exact depth. Let \(Q=S/p^e\) be the integer quotient. Fix an integer polynomial \(A\) of degree \(d\ge2\) and \(J>0\) integral. At any integer \(Y\) define the exact residual and polynomial
\[
 E=JQ-A(Y),\qquad P(T)=p^e A(T)-sJ.
\]
The actual equality is
\[
 P(Y)=JF-p^e E,\qquad
              \gcd(F,P(Y))=\gcd(F,E),              \tag{6}
\]
where the gcd identity follows because \(p\nmid F\); it is valid whether or not \(J\) is coprime to \(F\), and for either sign or zero residual. Thus (1) directly bounds the gcd of the residual of the genuine quotient with the entire smooth factorial.

If \(p\nmid J a_d\), where \(a_d\) is the leading coefficient of \(A\), and \(\gcd(d,e)=1\), then \(P\) is irreducible even over \(\mathbb Q_p\). Indeed its constant coefficient is a \(p\)-unit, its nonconstant coefficients have valuations at least \(e\), and its leading coefficient has valuation exactly \(e\). A root \(\beta\) has \(v_p(\beta)<0\); among the nonconstant terms the leading term is then uniquely of smallest valuation, so cancellation with the constant term forces \(v_p(\beta)=-e/d\). Every factor degree must be divisible by \(d/\gcd(d,e)\), by taking the valuation of its nonzero product of roots in \(\mathbb Q_p\). In the coprime case this proves irreducibility.

Put \(H_1=p^e\|A\|_1+J\), so \(U=\log(2d\mathcal M(P))\le U_1=\log(2dH_1)\). A convenient uniform necessary bound on every such actual polynomial residual is
\[
 \log\frac{F}{\gcd(F,E)}
 \ \ge\ \frac{bn}{d}
         \left(\log\frac{n}{d^4 U_1^2}-C\right)-\log|c|,
                      \qquad n\ge4d^4U_1^2,       \tag{7}
\]
where \(b\) is the off-diagonal orbit count of \(P\), at least one. This includes the exact impossibility of \(E=0\) in its positive range.

For a particularly concrete application, suppose the genuine quotient satisfies a congruence to a polynomial value modulo a long factorial prefix:
\[
  \frac{(n-h)!}{|c|}\ \mid\ JQ-A(Y),\qquad
                       0\le h\le n,\quad |c|\mid(n-h)! .
\]
Then the lost mass on the left of (7) is at most
\[
 \log\frac{n!}{(n-h)!}=\sum_{j=n-h+1}^n\log j\le h\log n,
\]
so necessarily
\[
 h\ \ge\ \frac{bn}{d\log n}
                 \left(\log\frac{n}{d^4U_1^2}-C\right)
                   -\frac{\log|c|}{\log n}.        \tag{8}
\]
In particular for square depth \(e=2\), odd \(d\ge3\), fixed polynomial bounds on \(p,J,\|A\|_1\) and \(d\le n^\alpha,\alpha<1/4\), one must discard at least \((1-4\alpha-o(1))n/d\) factors of the factorial prefix even to obtain such a congruence. For fixed odd \(d\), the lower bound is \((1-o(1))bn/d\). These statements concern integer-numerator congruences, so they do not require \(J\) to be invertible modulo the prefix. They do not force the residual to be large in the real absolute value; the claimed obstruction is to its gcd with the factorial.

## 4. Weighted extension for reducible profiles with tame inertia

There is a weaker, still global valuation-mass bound that applies without the coprime-degree assumption. Fix \(e\) independently of \(n\), and retain \(p>d,\ p\nmid J a_d,\ d\nmid e\) for the polynomial in Section 3. In this case the signed-subset method of Section 5.4 of the [preceding root-covering theorem](factorial-root-covering-and-multifactor-profiles.md) supplies a uniform quantitative missing-prime weight. We record why it works even for bounded \(d\), which is useful for reciprocal summation.

Every distinct root of \(P\) has valuation \(-e/d\). At \(p\), the splitting field is tame since \(p>d\), and a generator of its cyclic inertia subgroup has cycles of length divisible by \(d/\gcd(d,e)\ge d/e>0\). Because \(d\nmid e\), those lengths exceed one. It has at most \(e\) cycles. Its conjugacy class in the faithful Galois action on at most \(d\) distinct roots has proportion at least \(1/(e!d^e)\), by the usual symmetric-group centralizer size \(\prod_l l^{m_l}m_l!\) for a permutation with \(m_l\) cycles of length \(l\).

For the determinant \(Z_{\rm perm}(g)=\det(1-(1-1/d)g)\) on that root permutation space, the product over cycles gives \(0\le Z_{\rm perm}\le1\), the bound \(d^{-\rho(g)}\) if there are \(\rho(g)\) fixed roots, and the lower bound \(c_e=(1-\exp(-1/e))^e>0\) on the inertia-generator class, since every cycle there has length at least \(d/e\). Choose once and for all an odd integer \(k_e\ge e\) so large that
\[
              (k_e+1)^{-(k_e+1-e)}\le c_e/(2e!).
\]
As in the linked proof, the class function
\[
 \Psi(g)= Z_{\rm perm}(g)\prod_{j=1}^{k_e}(1-\rho(g)/j)
\]
is nonpositive at all permutations with a fixed root and lies in \([0,1]\) at derangements. Its negative part is zero at \(1\le\rho\le k_e\); otherwise it has magnitude at most \(\binom{\rho-1}{k_e}d^{-\rho}\). If \(d\le k_e\) there is no negative part at all. If \(d>k_e\), the last expression is maximized at \(\rho=k_e+1\), since its successive ratio is at most \((k_e+1)/d\). Its value is therefore at most \(d^{-k_e-1}\le c_e/(2e!d^e)\). Together with the inertia class this proves a **uniform** group mean bound
\[
           \operatorname{mean}_G\Psi\ge\kappa_e/d^e,\qquad
           \kappa_e=c_e/(2e!)>0.
\]

The same signed subset/tensor ordered-tuple character decomposition from the previous proof has total dimension \(O_e(d^{k_e}2^d)\). Each stabilizer sign character is a trivial permutation character or the difference of two permutation characters for an index-two subgroup; smoothed degree-one prime ideal counts need only Dedekind ERH. The auxiliary field discriminant bound there follows from the local different estimate \(v_q(d_K)\le D(1+\log_q D)\) for degree \(D\), with ramified support inside the leading-coefficient/discriminant bad primes. Their total errors are at most
\[
 O_{w,e}\!\left(\sqrt X\,2^d d^{k_e+2}U_1\right),
\]
including the omitted bad primes. Since the indicator of a good derangement prime is pointwise at least \(\Psi\), the missing-prime weight for \(P\) (equivalently its squarefree part at good primes) is at least
\[
 \sum_{q\in\mathcal D}w(q/X)\log q
       \ge \frac{\kappa_e W X}{d^e}
                   -O_{w,e}\!\left(\sqrt X\,2^d d^{k_e+2}U_1\right).
 \tag{9}
\]
This bound is uniform also for bounded \(d\) because of the choice of \(k_e\).

Use the same reciprocal dyadic partition as Section 2, now with
\[
                    Z_e=2^d d^{k_e+e+2}U_1.
\]
Dividing (9) by \(X\) and summing for \(X_j=2^jZ_e^2\le n/4\) gives a total normalized error \(O_e(1/d^e)\). The floor loss calculation in (5) is unchanged. Thus there is a constant \(C_e\) depending only on fixed \(e\) such that
\[
 \boxed{\displaystyle
 \log\frac{F}{\gcd(F,E)}
   \ \ge\ \frac{\kappa_e n}{d^e}
                   \left(\log\frac{n}{Z_e^2}-C_e\right)-\log|c|,
                     \qquad n\ge4Z_e^2 .}          \tag{10}
\]
In this entire range no irreducibility or coprimality of \(e,d\) is assumed; the inertia condition \(d\nmid e\) is essential to guarantee a derangement. For polynomial heights, fixed \(e\) and \(d\le(1/2-\epsilon)\log_2 n\), \(\log(n/Z_e^2)\ge (2\epsilon-o(1))\log n\). The prefix congruence in Section 3 then requires \(h\gg_{e,\epsilon} n/d^e\), including even-degree profiles at square depth. For fixed \(d\nmid e\), the logarithmic fraction instead tends to one.

## 5. Capacity restriction on irreducible factors of a factorial polynomial profile

There is another useful consequence not requiring p-adic irreducibility of the entire polynomial. Suppose \(P\in\mathbb Z[T]\) of total degree \(d\) has exact value \(P(Y)=JF\) for \(J>0\), and \(G\in\mathbb Z[T]\) is a primitive irreducible factor of degree \(r\ge2\) whose multiplicity in \(P\) is at least \(m\ge1\). Put
\[
 U_G=\log(2r\mathcal M(G)),\quad
 b_G=\#\{\text{off-diagonal pair orbits for }G\}.
\]
Assume \(n\ge4r^4U_G^2\) and \(|Y|\ge2\mathcal M(P)\). Because all root magnitudes are at most the corresponding integer polynomial's Mahler measure, evaluation at this \(Y\) gives
\[
 \log|G(Y)^m|\ge \frac{mr}{d}L
      -\frac{mr}{d}\log\mathcal M(P)-O(mr).
\]
For example this follows by writing each value as its leading coefficient times the product of \(Y-\alpha_i\), noting that each factor has magnitude between \(|Y|/2\) and \(3|Y|/2\), and using \(J\ge1\) in \(P(Y)=JF\). Also \(G(Y)^m\mid JF\) in the integers, so
\[
 |G(Y)^m|\le J\gcd(F,G(Y)^m).
\]
The proof of (1) is unchanged with \(G(Y)^m\) in place of \(G(Y)\) in the gcd, since a no-root prime for \(G\) cannot divide its power. Combining the two inequalities with (1) gives the explicit capacity restriction
\[
 \frac{mr}{d}L+
  \frac{b_G n}{r}\biggl(\log\frac{n}{r^4U_G^2}-C\biggr)
 \ \le\ L+\log J+\frac{mr}{d}\log\mathcal M(P)
                                  +O(mr)+\log|c|.  \tag{11}
\]
Mahler multiplicativity, and Mahler measure at least one for nonzero integer factors, give \(\mathcal M(G)\le \mathcal M(P)\). Thus there is no separate exponential-in-degree loss from bounding the coefficient norm of the factor.

For fixed \(d\) and polynomial heights of \(P,J\), the condition on \(|Y|\) follows automatically from \(|P(Y)|=JF\): if \(|Y|\le2\mathcal M(P)\) then \(\log|P(Y)|\le\log\mathcal M(P)+d\log(3\mathcal M(P))=O(d\log n)\), which is too small even for any \(d\le n^{1-\epsilon}\). In particular (11) implies
\[
                       \frac{mr}{d}+\frac{b_G}{r}\le1+o(1)
\]
at fixed \(d\). An irreducible factor of degree \(d-1\) (for fixed \(d\ge3\)) is impossible, because even \(m=b_G=1\) violates this strict capacity.

For a more specific actual square-owner application, take \(P=p^2 A-sJ\) of even degree \(d=2r\ge4\), with polynomially bounded \(p,J,\|A\|_1\), \(p\nmid J a_d\). If reducible, its Newton slopes force two irreducible factors of degree \(r\), possibly repeated, as in the [signed-subset theorem](factorial-root-covering-and-multifactor-profiles.md). For the distinct-factor case (11) applied to either factor \(G\) with \(m=1\) excludes a family with pair-orbit proportion \(b_G/r\ge\lambda-o(1)\) for fixed \(\lambda>1/2\) and
\[
             r\le n^\alpha,\qquad
             0\le\alpha<\frac{1-1/(2\lambda)}4.
\]
Indeed the left side of (11) divided by \(L\) is then at least \(1/2+\lambda(1-4\alpha-o(1))>1\), while its right side is \(1+o(1)\). The case of repeated equal factors is already excluded by a prime in \((n/2,n]\) outside the small content and \(J\), as in the preceding note. In particular if a factor's root field is Galois over \(\mathbb Q\), its root permutation action is regular and \(b_G=r-1\). For such a factor with \(r\to\infty\), the power-scale range is \(r\le n^{1/8-\epsilon}\) for any fixed \(\epsilon>0\). The fixed-degree cases with large pair rank follow from the preceding fixed-degree inequality. If \(P\) is irreducible, the ordinary root-covering theorem already applies in these height ranges.

These are restrictions on the exact factorization profile of the polynomial representation; no general assertion about the Galois group of an arbitrary cofactor polynomial is made.

## Scope

Equations (7)--(10) attach a global arithmetic cost to actual quotient residuals, using the full factorial prime-exponent mass rather than just one endpoint interval. They show that even congruence representations modulo almost the entire factorial prefix are obstructed under the stated polynomial and degree conditions. Equation (11) is a capacity bound on individual irreducible factors of an exact factorial polynomial value. None supplies such a polynomial profile for an arbitrary actual exterior prime-square owner, and neither fixed-shift squarefree-infinitude case of Erdős #1102 follows.


## 6. Stronger loss from low-order distinct-root tuple moments

There is a power-scale improvement for cofactor polynomials whose joint root actions have enough permutation transitivity. In this section irreducibility is not required. Let \(P\) be any nonconstant integer polynomial, and let \(P^\flat\) be the product of its distinct primitive irreducible factors (so content and multiplicities are discarded), of degree \(D\ge2\). Put
\[
 U=\log(2D\mathcal M(P)),\qquad
 b_j=\#\{\text{Galois orbits on ordered distinct }j\text{-tuples
                       of roots of }P^\flat\},
 \qquad b_0=1.
\]
Here a tuple longer than the distinct root set contributes zero orbits. Suppose for a fixed odd positive integer \(K\) that
\[
             \beta=\sum_{j=0}^K\frac{(-1)^j b_j}{j!}>0. \tag{12}
\]
The constant \(\beta\) is at least \(1/K!\) (its denominator divides \(K!\)) and at most one. Under the same checked Dedekind ERH, there is a constant \(C_K\) depending only on \(K\) such that, for all integers \(Y\) and \(n\ge4(D^K U)^2\),
\[
 \boxed{\displaystyle
 \log\frac{F}{\gcd(F,P(Y))}
   \ \ge\ \beta n\left(\log\frac{n}{D^{2K}U^2}-C_K\right)
                         -\log|c| .}                \tag{13}
\]
Consequently, in the actual cofactor notation of (6), whenever this root-tuple condition holds for \(P=p^e A-sJ\) and \(E\) denotes the true residual, (13) bounds \(\log(F/\gcd(F,E))\). For a prefix congruence \((n-h)!/|c|\mid E\) as before, the same bound divided by \(\log n\) is a necessary lower bound on \(h\). This theorem does not require coprimality of the degree and the removed depth; the tuple condition is its separate sufficient hypothesis.

### 6.1. Proof

Use the squarefree root algebra \(\mathcal E=\mathbb Q[T]/P^\flat\), a finite étale product of fields. The full integral lattice from Section 1.1 of the [root-covering note](factorial-root-covering-and-multifactor-profiles.md) has trace discriminant \(\operatorname{disc}(P^\flat)\), including for reducible squarefree polynomials: the same two valuation expressions establish the algebraic integrality of each basis element in each field factor. The Mahler bound \(\mathcal M(P^\flat)\le\mathcal M(P)\) follows from multiplicativity and each nonzero integer factor having Mahler measure at least one. Thus \(\log|\operatorname{disc}(P^\flat)|=O(D U)\).

For \(1\le j\le K\), the étale tensor algebra \(\mathcal E^{\otimes j}\) contains among its field factors those from all the Galois orbits on ordered distinct \(j\)-tuples of roots. Their total degrees are at most \(D^j\). The tensor integral lattice has trace discriminant \(\operatorname{disc}(P^\flat)^{j D^{j-1}}\), by the Kronecker product determinant rule. Since the maximal product of integer rings contains it, the sum of log field discriminants from the distinct tuple orbits is \(O_K(D^j U)\).

A good prime \(q\) here is one not dividing the content of \(P\) or the leading coefficient or discriminant of \(P^\flat\). Frobenius has as many fixed ordered distinct \(j\)-tuples as \((\rho(q))_j=\rho(q)(\rho(q)-1)\cdots(\rho(q)-j+1)\), counted by degree-one prime ideals in the tuple orbit fields. The smoothed Dedekind ERH estimate of the linked note, summed over those fields, gives
\[
 \sum_{q\text{ good}}(\rho(q))_j w(q/X)\log q
     =b_j W X+O_{w,K}(\sqrt X\, D^j U+D^{j+1}U).
 \tag{14}
\]
The last term removes the excluded primes, whose log-product is \(O(DU)\); the zeroth moment uses the rational prime number theorem with the same ERH error and bad-prime removal.

For each integer \(\rho\ge0\), the truncated alternating binomial sum
\[
 R_K(\rho)=\sum_{j=0}^K(-1)^j\binom{\rho}{j}
\]
equals one at zero and is nonpositive at every positive \(\rho\). Indeed for \(\rho\ge1\) it equals \((-1)^K\binom{\rho-1}{K}\), with the convention of zero when the lower index exceeds the upper. Hence \(R_K(\rho)\le\mathbf 1_{\rho=0}\), and its group mean is (12), by the orbit-counting lemma. Combining (14) with coefficients \((-1)^j/j!\) gives
\[
 \sum_{\substack{q\text{ good}\\\rho(q)=0}} w(q/X)\log q
    \ge \beta W X
                    -O_{w,K}(\sqrt X\,D^KU+D^{K+1}U). \tag{15}
\]
Use the reciprocal dyadic weight \(w=\psi/t\) and the same partition of unity as Section 2, now starting at \(X_0=(D^KU)^2\). The total normalized error after division by \(X_j=2^jX_0\) and summation is \(O_K(1)\), since the first part is a geometric sum with initial value \(D^KU/\sqrt{X_0}=1\), and the second has initial value \(D^{K+1}U/X_0=D^{1-K}/U=O(1)\). The floor loss is \(O(\beta n)\) and the total main contribution at least \(\beta n\log(n/X_0)-O(\beta n)\), exactly as in (5). Since \(\beta\ge1/K!\), the remaining \(O_K(n)\) can be put into the constant \(C_K\) inside (13). All such good no-root primes are absent from \(P(Y)\), so the gcd conclusion follows.

### 6.2. Concrete sufficient conditions and actual cofactor examples

If \(P^\flat\) has \(t\) irreducible root orbits of sizes at least \(K+2\), and its Galois action contains the product of the natural alternating groups on those orbits, then \(b_j=t^j\) for \(j\le K\). Indeed the sequence of orbit memberships of an ordered distinct tuple is invariant. For each such sequence the independent alternating group actions can carry any tuple to any other with those memberships: after finding a permutation that does so in one orbit, its parity can be adjusted by exchanging two unused points. Every membership sequence is possible because each orbit has at least \(K+2\) points. For fixed \(t\), choose a fixed odd \(K\) large enough that \(\sum_{j\le K}(-1)^j t^j/j!>0\) (the infinite series is \(\exp(-t)>0\)). This is one explicit sufficient condition for (12), not a requirement.

Two cases are particularly simple.

* **One highly transitive irreducible factor.** If \(P\) is irreducible and its action is 3-transitive, for example if its Galois group contains the natural alternating group on \(d\ge5\) roots, use \(t=1,K=3\). Then \(\beta=1/3\). For actual cofactor polynomials with this additional property, polynomial coefficient bounds and \(d\le n^\alpha,\ \alpha<1/6\), (13) strengthens the prefix-congruence restriction to
  \[
          h\ge \left((1-6\alpha)/3-o(1)\right)n .
  \]
  In particular at fixed degree it requires losing at least \((1/3-o(1))n\) terms of the factorial prefix, instead of only a fraction of order \(1/d\).

* **Two alternating-type root orbits.** For an actual square-owner polynomial \(P=p^2 A-sJ\) of even degree \(d=2r\) with leading coefficient and denominator prime to \(p\), the Newton polygon from the linked theorem gives either irreducibility or factors of degree \(r\). Suppose it has two distinct irreducible factors and their joint action contains \(A_r\times A_r\), with \(r\ge7\). Take \(t=2,K=5\); here \(\beta=1-2+2-8/6+16/24-32/120=1/15\). Then polynomial coefficient bounds and \(d\le n^\alpha,\ \alpha<1/10\), imply
  \[
           h\ge \left((1-10\alpha)/15-o(1)\right)n .
  \]
  In particular the exact polynomial cofactor representation is impossible in this power-scale degree range. If instead the two natural actions have identical fixed-point counts for all elements of the joint Galois group, a prime has a root of the union exactly when it has one of either individual factor. The first case's 3-transitive bound therefore applies whenever one of those factors is 3-transitive, without the two-orbit product hypothesis.

In these estimates \(h\) is defined by the numerator congruence modulo \((n-h)!/|c|\) of Section 3, and the passage from (13) is again \(\log(F/\gcd(F,E))\le h\log n\). These are further direct arithmetic restrictions on specifically described polynomial profiles of genuine owners, under the same named ERH; we do not assume an arbitrary cofactor polynomial has either Galois action.
