# A uniform growing-complexity geometric sieve for actual dyadic owners

*AI-assisted partial result, unconditional. The previously fixed geometric slab sieve can be made simultaneous for all polynomials of slowly growing degree and coefficient bit length, in its regular off-diagonal component class over a prescribed fixed number field. This does not assert a moving-field or unrestricted polynomial graph theorem, and is not an unrestricted square-owner exclusion.*

Fix a number field \(k\) and let \(R\) grow. For \(P(T,X,Y)\in\mathbb Z[T,X,Y]\), write \(D\ge2\) for a total-degree bound, \(h\ge1\) for a bound on \(\log\max(2,|\operatorname{coeff}P|)\), and \(d=\deg_Y P\). Consider the class of such polynomials with \(d\ge2\) and the following properties uniformly for each \(P\), but with no prescribed list of them:

1. \(P\) is irreducible over \(\overline{\mathbb Q(X)}(T)\) as a polynomial in \(Y\).
2. The associated finite étale \(Y\)-cover of the open \(T\)-line over \(\mathbb Q(X)\), obtained by inverting its leading coefficient and discriminant, has an off-diagonal ordered-pair cover with at least one geometrically integral component defined over \(k(X)\).

In particular, geometric double transitivity suffices for property 2 with \(k=\mathbb Q\). The field \(k\) is fixed once and for all, whereas \(P\) itself may be selected arbitrarily anew for every rank.

**Theorem.** There is some \(\epsilon_k>0\) such that, on each dyad \((R,2R]\), the number of prime ranks admitting an integer \(y\) and **any** polynomial in this class with
\[
              D,h\le(\log R)^{\epsilon_k},
              \qquad P(r,2^r,y)=0,
\]
is at most
\[
      O_k\left(\frac R{\log R}
                   \exp[-(\log R)^{\epsilon_k}]\right).
 \tag{1}
\]
In particular, the union of these rank exceptions over dyads has convergent reciprocal sum and relative density zero. For actual primitive square owners \(p^2\mid 2^{2^s r}+1\), with \(\operatorname{ord}_p(2)=2^{s+1}r\) and fixed \(s\), the theorem applies directly with \(y=p\), independent of the height or depth of \(p\). Thus outside a summable exceptional rank family, there is no regular-component polynomial graph of both degree and coefficient logarithmic height at most \((\log R)^{\epsilon_k}\) describing even one actual owner. Neither an effective bound for arbitrary geometric component fields growing with \(P\), nor a complexity bound for all algebraic graphs regardless of their geometry, is claimed.

The proof establishes the uniformity that was not part of the [fixed geometric slab sieve](fermat-geometric-slab-graph-sieve.md). We give explicit polynomial-type degree and height estimates; absolute exponents are deliberately very generous and need not be optimized.

## 1. A uniformly bounded plane model of the root and pair covers

Let \(a(T,X)\ne0\) be the leading \(Y\)-coefficient of \(P\). Replace \(aY\) by \(Z\) and put
\[
           Q(T,X,Z)=a(T,X)^{d-1}P(T,X,Z/a(T,X)).
\]
This is a monic polynomial in \(Z\) of degree \(d\) with coefficients in \(\mathbb Z[T,X]\), irreducible over \(\overline{\mathbb Q(X)}(T)\). Monicity and Gauss's lemma imply that the bivariate polynomial \(Q(T,X,Z)\) in \((T,Z)\) over \(\overline{\mathbb Q(X)}\) is absolutely irreducible over that algebraically closed coefficient field. Over fibers where \(a\ne0\), these two root covers agree under \(Z=aY\). Total degree in \((T,X,Z)\) is \(O(D^2)\), and logarithm of its coefficient sum norm \(\|Q\|_1\) is \(O(D(h+\log(2D)))\). This follows directly by coefficient products of at most \(d\) factors of \(P\)'s coefficient polynomials; their individual coefficient sum norms are at most \(O(D^3)e^h\).

Over an algebraic closure of \(\overline{\mathbb Q(X)}(T)\), let \(z_1,\ldots,z_d\) be the distinct roots of \(Q\). There is an integer \(1\le b\le d^4+1\) such that all ordered distinct root sums \(z_i+b z_j\), \(i\ne j\), are pairwise distinct: equality for two different ordered pairs either is impossible (if their second coordinates coincide), or determines exactly one candidate \(b\). There are fewer than \(d^4\) pairwise constraints. Define
\[
 H(T,X,U)=\prod_{i\ne j}(U-z_i-bz_j).
\]
This monic polynomial belongs to \(\mathbb Z[T,X,U]\), since it is symmetric in the roots of a monic integer polynomial and hence integral over \(\mathbb Z[T,X]\); its coefficients are rational functions of the original coefficients and in fact integer polynomials by the fundamental theorem of symmetric polynomials. We will use the following sharper size justification. The numerator
\[
   J(T,X,U)=\operatorname{Res}_Z
             \big(Q(T,X,Z),\,b^d Q(T,X,(U-Z)/b)\big)
        =\prod_{i,j}(U-z_i-bz_j)
\]
is an integral polynomial, monic in \(U\). Its Sylvester determinant has order at most \(2d\). Since \(b=O(D^4)\), entry degrees are \(O(D^2)\) and logarithm of their coefficient sum norms is \(O(D(h+\log(2D)))\). It follows immediately by determinant expansion that
\[
       \deg J=O(D^3),\qquad
       \log\|J\|_1=O(D^2(h+\log(2D))).
 \tag{2}
\]
The diagonal factor \(J_0=\prod_i(U-(1+b)z_i)\) is monic integral, and \(J=J_0H\). The choice of \(b\) makes \(H\) separable over \(\overline{\mathbb Q(X)}(T)\).

By hypothesis 2, a nonempty subset of the ordered distinct pairs is an arithmetic orbit defined over \(k(X)\) and is one geometric orbit over \(\overline{\mathbb Q(X)}\). The distinct root-sum map is injective on the entire set. Therefore its product polynomial \(H_0\) is a monic factor of \(H\) in \(k(X,T)[U]\), irreducible over \(\overline{\mathbb Q(X)}(T)\). Its coefficients lie in \(\mathcal O_k[T,X]\): each coefficient is integral over that ring (since it is a symmetric expression in a subset of roots of monic \(H\)), belongs to its fraction field \(k(T,X)\), and the polynomial ring over the normal domain \(\mathcal O_k\) is integrally closed. Similarly \(H/H_0\) belongs to this ring. Monicity ensures that \(H_0\) is absolutely irreducible in \((T,U)\) over \(\overline{\mathbb Q(X)}\). Its total degree is at most \(\deg J=O(D^3)\) by additivity of total degree for products in an integral domain.

We also need bounds on the heights of \(H,H_0\) and their conjugates. These follow uniformly from their monic factor status in \(J\). For clarity, let \(M=1+\deg J\) and use the substitution
\[
                  T=V,\quad X=V^M,\quad U=V^{M^2}
\]
which is injective on all coefficient positions of the factors and of the product (all coordinate degrees are less than \(M\)). After applying any complex embedding of \(k\), the specialized product is an ordinary univariate polynomial in \(V\) of degree \(O(M^3)\). Every factor here is monic in \(U\) initially. After the substitution, its leading coefficient in \(V\) is one: because the \(U\)-leading term is \(U^{\deg_U}\) and no lower \(U\)-degree term can contribute an exponent larger than this when every other coordinate degree is less than \(M\). Thus each substituted factor is monic. The classical elementary Mahler-measure factor bound for a monic univariate polynomial \(G\) of degree \(n\) states that any monic factor has coefficient sum norm at most \(2^n M(G)\le2^n\|G\|_1\); this follows by bounding each coefficient by products of \(\max(1,|\alpha_i|)\) and using the binomial coefficient sum, and the second inequality is Jensen's formula. Apply this under each embedding to the substituted \(J\) and its monic factors. Since the substitution preserves all factor coefficient values, (2) shows
\[
 \deg H,\deg H_0=O(D^3),\qquad
 \log\|H\|_1,\ \max_{\sigma:k\hookrightarrow\mathbb C}
            \log\|H_0^\sigma\|_1
     =O_k(D^{10}(h+1)).
 \tag{3}
\]
All the monicity assertions are with respect to \(U\); the Kronecker argument is specifically used to avoid any ineffective general factor-height step.

Let
\[
     A(T,X)=a(T,X)\operatorname{disc}_Z(Q)
                       \operatorname{disc}_U(H)\ne0 .
\]
The discriminants are nonzero by generic separability and the distinct pair-sum choice. Their resultant determinant formulas, together with (2)–(3), show their degrees and logarithmic coefficient norms are bounded by \(D^{O(1)}(h+1)\) (degree alone by \(D^{O(1)}\)). This also follows directly by using determinant sizes \(O(D^2)\) and entry degrees \(O(D^3)\), so no unspecified dependence on \(P\) enters.

## 2. Effective absolute irreducibility witnesses in \(X\)

We use effective Noether forms, in the characteristic-zero form together with good characteristic reduction. Precisely, Busé–Chèze–Najib, [*Noether forms for the study of non-composite rational functions and their spectrum*, Theorem 1](https://arxiv.org/abs/0906.2925), record the Ruppert–Gao forms: for polynomials of degree at most \(m\ge2\) in two variables there are integral forms in their coefficients, of degree at most \(m^2-1\) and coefficient sum norm at most
\[
             m^{3m^2-3}\left({m+2\choose2}2^m\right)^{m^2-1}.
\]
In characteristic zero, simultaneous vanishing of these forms is equivalent to absolute reducibility or degree less than \(m\); the same holds modulo any characteristic exceeding \(m(m-1)\). In particular their logarithmic norm is \(O(m^3+m^2\log m)\).

Apply one nonzero witness to the coefficient polynomials in \(X\) of \(Q(T,X,Z)\) in \((T,Z)\), taking \(m\) to be its actual degree in those variables over \(\mathbb Q(X)\). Its absolute irreducibility over \(\overline{\mathbb Q(X)}\) ensures the witness is a nonzero polynomial \(B_Q(X)\in\mathbb Z[X]\). Apply likewise to \(H_0(T,X,U)\) in \((T,U)\) over \(k(X)\), obtaining a nonzero polynomial \(B_H(X)\in\mathcal O_k[X]\). If its degree in these variables is one, no Noether form is needed: the monic positive \(U\)-degree polynomial is linear and absolutely irreducible on all fibers of unchanged degree, so use \(B_H=1\). Just the same trivial convention covers a degree-one root polynomial, though \(d\ge2\) in the theorem.

Choose one nonzero coefficient of \(A(T,X)\) as a polynomial in \(T\), call it \(B_A(X)\in\mathbb Z[X]\). Set
\[
         B(X)=B_A(X)B_Q(X)\operatorname{Norm}_{k/\mathbb Q}(B_H(X))
                         \in\mathbb Z[X]\setminus\{0\},
\]
where the norm polynomial is the product over all embeddings of \(k\). The degree and logarithmic coefficient sum norm bounds in (2)–(3), the discriminant determinant estimate, and the degree and norm bounds of the Noether forms imply the existence of an absolute exponent \(C\) (and field-dependent fixed constants) such that
\[
        \deg B\ll_k D^C,\qquad
        \log\max(2,\|B\|_1)\ll_k D^C(h+1),\qquad
        \deg A\ll D^C .
 \tag{4}
\]
Here and below one can enlarge \(C\) a finite number of times; all estimates used are fixed polynomials in \(D\), so there is one finite absolute choice.

For every rational prime \(\ell\) split completely in \(k\), exceeding all the indicated Noether characteristic thresholds, with \(B\) not identically zero modulo \(\ell\), every \(x\in\mathbb F_\ell\) satisfying \(B(x)\ne0\) now has:
- \(Q(T,x,Z)\) and \(H_0(T,x,U)\) absolutely irreducible over \(\mathbb F_\ell\) (for \(H_0\), reduce at any chosen prime above \(\ell\));
- \(A(T,x)\) a nonzero polynomial in \(T\);
- at every \(t\) with \(A(t,x)\ne0\), the \(Y\)- and \(Z\)-root counts coincide and all ordered distinct pair sums remain distinct.

Indeed, nonvanishing of the norm factor modulo a completely split prime means nonvanishing of each conjugate witness. The reduction of the polynomial factorization \(J=J_0H\) and \(H=H_0(H/H_0)\) is exact because the monic polynomials have integral coefficients. The discriminant guarantees pair-sum separation after reduction, and the identity of the product defining the pair polynomial remains valid there by symmetric polynomials or the determinant identity and monic division. These facts hold regardless of which original root order is used.

The primes for which \(B\equiv0\bmod\ell\) in a slab \((L,2L]\) number at most \(O_k(D^C(h+1)/\log L)\): choose one nonzero integer coefficient of \(B\), whose logarithmic absolute value has (4), and each such prime divides it. This controls the exceptional primes uniformly in the polynomial rather than discarding a possibly unbounded finite set.

## 3. Uniform finite-field rejection

For each good \(x\), let \(S_x\) be the set of \(t\in\mathbb F_\ell\) where \(A(t,x)\ne0\), and \(k_t\) the number of roots of \(Q(t,x,Z)\) in \(\mathbb F_\ell\). Then
\[
 \sum_{t\in S_x} k_t=\ell+O_k(D^C\sqrt\ell),\qquad
 \sum_{t\in S_x} k_t(k_t-1)\ge\ell-O_k(D^C\sqrt\ell).
 \tag{5}
\]
For the first formula, the absolute irreducibility of the plane affine curve \(Q(T,x,Z)=0\) gives the standard plane-curve Weil estimate with polynomial dependence on its degree. One may use the Weil bound for the smooth normalization together with the degree/genus bound and at most a polynomial number of singular-branch and infinity points, or the explicit affine Lang–Weil estimate of Ghorpade–Lachaud [Remark 11.3 (affine version of Theorem 11.1)](https://arxiv.org/abs/0808.2169): for an affine plane hypersurface of degree \(m\), the error is at most \((m-1)(m-2)\sqrt\ell+12(m+3)^3\). Removing the at most \(\deg_T A\) bad \(t\)-values costs at most \(d\deg_T A\) points because \(Q\) is monic in \(Z\), which is absorbed by the polynomial error bound. The same argument applies to the absolutely irreducible plane curve \(H_0\), of total degree at most \(O(D^3)\) and \(U\)-degree at most \(d(d-1)\). For each good \(t\), any \(\mathbb F_\ell\)-root of \(H_0(t,x,U)\) corresponds to a pair sum from \(H\). Since all those sums are distinct, a Frobenius-fixed sum comes from a Frobenius-fixed ordered pair, hence two distinct \(\mathbb F_\ell\)-roots of \(Q\). Thus the points of \(H_0\) over good \(t\) are among the ordered distinct root pairs, giving the second formula.

With \(Z_x=\#\{t\in S_x:k_t=0\}\), use \(0\le k_t\le d\) and \(|S_x|\ge\ell-\deg A\) to obtain
\[
 Z_x=|S_x|-\sum k_t+\sum_{k_t\ge2}(k_t-1)
       \ge\ell/d-O_k(D^C\sqrt\ell).
\]
This is the same first/pair moment inequality as in the fixed sieve. Hence whenever \(D^{C+1}=o_k(\sqrt L)\), uniformly for all the good \(x,\ell\in(L,2L]\), a fraction at least \(1/(3d)\) of the reduced rank residues \(t\bmod\ell\) has no root at all in \(Y\), after discarding \(t=0\). This gives the quantitative local rejection needed for a moving polynomial.

## 4. Private-large-order slab with uniform parameters

We recall the elementary slab selection in the [fixed geometric sieve](fermat-geometric-slab-graph-sieve.md) with its constants now made uniform in the moving graph. Let \(L=c\log R\) with fixed sufficiently small \(c>0\). Take primes \(\ell\in(L,2L]\) split completely in the fixed \(k\) and with \(h_\ell=\operatorname{ord}_\ell(2)>L^{2/5}\). The latter condition discards \(O(L^{4/5}/\log L)\) primes by the product \(\prod_{j\le L^{2/5}}(2^j-1)\). Chebotarev for the fixed field \(k\) gives a positive fixed density, hence \(\gg_k L/\log L\) candidates. Remove the Noether characteristic threshold primes and the primes where \(B\equiv0\). If \(D,h\le(\log R)^\epsilon\) and \(\epsilon>0\) is sufficiently small depending only on \(k\) and the fixed \(C\), (4) makes these additional losses \(o(L/\log L)\), uniformly in the choice of \(P\). Thus the resulting set still has size \(\gg_k L/\log L\).

There is a fixed \(\gamma_k>0\) such that a positive fraction of this set has a prime \(q_\ell>L^{\gamma_k}\) dividing \(h_\ell\). For completeness, this uses only a weighted prime-predecessor estimate. For \(y=L^\gamma\) and the \(y\)-smooth part \(S_y(m)\), sum \(\log S_y(\ell-1)\) over **all** primes in the slab:
\[
 \sum_{L<\ell\le2L}\log S_y(\ell-1)
 =\sum_{q\le y}\sum_{q^a\le2L}\log q\,\#\{\ell\in(L,2L]:
                                                     \ell\equiv1\bmod q^a\}.
\]
Here \(q,\ell\) are prime. For \(q^a\le L^{1/2}\), Brun–Titchmarsh bounds the count by \(O(L/(\varphi(q^a)\log L))\), yielding \(O((L/\log L)(\log y+1))\) after summing \(\log q\cdot q/(q-1)^2\). For \(q^a>L^{1/2}\) the trivial count is \(O(\sqrt L)\), and there are \(O(y\log L)\) powers, giving \(O(L^{1/2+\gamma}(\log L)^2)=o(L)\) when \(\gamma<1/4\). Thus the whole sum is \(O(\gamma L)+o(L)\). If \(h_\ell>L^{2/5}\) contains no prime larger than \(y\), the smooth part exceeds \(L^{2/5}\). Taking \(\gamma>0\) sufficiently small compared to the fixed split density and applying this logarithmic mass bound discards only a fixed fraction, leaving \(\gg_k L/\log L\) candidates with such a \(q_\ell>y\).

Greedily select primes whose collections of prime factors exceeding \(y\) of \(\ell-1\) are pairwise disjoint. Each predecessor has \(O_{\gamma_k}(1)\) such factors and each factor blocks \(O(L/y)\) other integers in the slab. The resulting subfamily \(\mathcal L\) therefore has
\[
                      N_L=|\mathcal L|\gg_k L^{\gamma_k}/\log L.
\]
For each selected prime retain one private factor \(q_\ell>y\) of \(h_\ell\); it divides no other selected predecessor. Put \(M=\operatorname{lcm}(\ell-1:\ell\in\mathcal L)\) and \(J=\prod_{\ell\in\mathcal L}\ell\). These are coprime by the slab parity argument: an odd prime in the slab cannot divide another prime minus one in the same slab. Chebyshev bounds give \(\log M+\log J=O(L)\), so \(MJ\le R^{1/2}\) by the fixed choice of \(c\).

Each reduced rank anchor \(r\bmod M\) freezes \(x_\ell=2^r\bmod\ell\). Write \(M=M_0\prod q_\ell^{w_\ell}\) with the full private powers removed from \(M_0\). Conditional on any reduced anchor mod \(M_0\), the private prime-power coordinates are independent uniform units. For a selected \(\ell\), the residue of the anchor modulo the nonprivate part of \(h_\ell\) is fixed, and the induced residue modulo the private \(q_\ell^{v_{q_\ell}(h_\ell)}\)-part of \(h_\ell\) is uniform (by reduction of the full private coordinate). This projected residue determines \(x_\ell\) injectively with the nonprivate part fixed; the latter part is nontrivial. Therefore the conditional probability that \(B(x_\ell)=0\) is at most
\[
                    \deg B/(y-1)\ll_k D^C/L^{\gamma_k},
\]
independently across the selected primes given the anchor mod \(M_0\). If \(D,h\le(\log R)^\epsilon\) and \(C\epsilon\) is small enough compared to \(\gamma_k\), this is at most \(L^{-\gamma_k/2}\) for all large \(R\). The probability at least half the chosen primes are exceptional is at most
\[
                    2^{N_L}L^{-\gamma_k N_L/4},
\]
uniformly under the conditioning and hence also after averaging. Every other reduced anchor has at least \(N_L/2\) good primes, at each of which (5) forbids fraction \(1/(3d)\) of the reduced rank residues. Exact CRT with \((M,J)=1\) bounds the surviving fraction of reduced classes modulo \(MJ\), averaged over anchors, by
\[
                  \ll_k \exp[-c_k N_L/D]
               \ll_k \exp[-c'_k L^{\gamma_k}/(D\log L)].
\]
This uses no independence assumptions about the original unfrozen input values. A prime rank \(r\in(R,2R]\) is coprime to \(MJ\), and Brun–Titchmarsh on each surviving class gives \(O(R/(\varphi(MJ)\log R))\) such primes. Thus for each qualifying polynomial uniformly at \(D,h\le(\log R)^\epsilon\),
\[
 \#\{r\in(R,2R]\text{ prime with integer root}\}
       \ll_k\frac R{\log R}
             \exp[-c''_k(\log R)^{\gamma_k-\epsilon}/\log\log R].
 \tag{6}
\]
All constants depend only on the fixed \(k\) and the universal polynomial bounds; the total-degree logarithmic-height bounds are in the inequality rather than in its implicit constant.

## 5. Simultaneous union over all polynomials

Including even the polynomials failing the geometric hypotheses in a count of possible coefficient vectors, there are at most
\[
     (2\lfloor e^h\rfloor+1)^{{D+3\choose3}}
                  \le\exp[O((h+1)D^3)]
\]
integer polynomials of total degree at most \(D\) with the given coefficient bound. Take \(D,h\le(\log R)^\epsilon\), so this number is at most \(\exp[O((\log R)^{4\epsilon})]\). Choose the fixed \(\epsilon=\epsilon_k>0\) small enough to satisfy all earlier strict inequalities, in particular \(5\epsilon<\gamma_k\), and small enough that the surviving exponent in (6), after the menu union, dominates \((\log R)^{\epsilon_k}\). This proves (1). Its dyadic reciprocal sum converges since the count divided by \(R\) decays faster than \(1/(\log R)^2\); prime relative density zero follows as well.

The conclusion is a quantitative lower bound on the complexity of any graph in this regular component class at an actual primitive owner: for most prime ranks in the summable sense, even permitting the polynomial to depend on the rank cannot keep both its degree and logarithmic height at these growing scales. It does not claim that an arbitrary integer owner has an algebraic description in this class with such a small degree and height, and no fixed-shift case of Erdős #1102 is solved by it.
