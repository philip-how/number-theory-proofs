# Arithmetic-derangement sieve for the zero-factorial fibre of actual owner–cofactor graphs

*AI-assisted unconditional partial theorem. This is a restriction on fixed algebraic descriptions of actual owners and cofactors, not a bound on unrestricted square divisors of shifted factorials.*

Fix \(c\in\mathbb Z\setminus\{0\}\), \(h\ge2\), and a polynomial \(P(T,X,Y,Z)\in\mathbb Z[T,X,Y,Z]\). Consider genuine exterior contacts
\[
 p>n,\qquad p^h k=n!+c,\qquad k\in\mathbb Z,\qquad
 P(n,n!,p,k)=0. \tag{1}
\]
Substitute \(Z=(X+c)/Y^h\) into \(P\), and clear the powers of \(Y\) in the denominator. If the resulting polynomial is identically zero, the relation on this surface is tautological and we make no claim. Otherwise divide out its largest common power of \(X\), obtaining a nonzero \(A(T,X,Y)\in\mathbb Z[T,X,Y]\) with \(F(T,Y)=A(T,0,Y)\ne0\). Write
\[
 F(T,Y)=Y^j B(T,Y),\quad Y\nmid B(T,Y).
\]
Let \(f(T,Y)\in\mathbb Z[T,Y]\) be the squarefree product, over \(\mathbb Q(T)\), of the distinct positive-\(Y\)-degree irreducible factors of \(B\), with their coefficients cleared and their \(\mathbb Z[T]\)-content removed. If there are no such factors, \(B\) is a nonzero polynomial of \(T\) alone.

**Theorem.** If \(B\) depends only on \(T\), (1) occurs for at most finitely many rows. Otherwise let \(L/\mathbb Q(T)\) be the splitting field of \(f\), and \(G=\operatorname{Gal}(L/\mathbb Q(T))\) acting on its distinct roots. If some element of \(G\) fixes none of those roots, then for some \(\eta_P>0\) the number of \(n\in[N,2N]\) admitting (1) is at most
\[
             O_P\left(N\exp\left[-\eta_P\frac{\log N}{\log\log N}\right]\right). \tag{2}
\]
The same conclusion holds for a fixed finite menu of such relations, with a common positive smaller \(\eta\). In particular the exceptional rows have summable reciprocals, and natural density zero. There is no height restriction on either \(p\) or \(k\).

The criterion holds whenever \(f\) is irreducible of degree \(\ge2\) over \(\mathbb Q(T)\): transitivity gives average number of fixed roots equal to one, while the identity fixes every root, so a derangement exists. It also covers certain reducible polynomials, but not all of them: a reducible polynomial can have an intersective root-permutation action in which every element fixes some root. Nor does the theorem assert an obstruction when an actual rational-function root remains in \(f\). The Galois group here is the **arithmetic** group; we do not require the geometric group to act transitively or have a derangement.

## 1. Factorial specialization

At every actual relation (1), \(A(n,n!,p)=0\) since the canceled factors are nonzero. Subtract the constant-in-\(X\) coefficient, to obtain
\[
                         n!\mid F(n,p)=p^j B(n,p).
\]
Since \(p>n\), \(\gcd(p,n!)=1\), and therefore
\[
                           n!\mid B(n,p). \tag{3}
\]
In particular this is an exact consequence of the actual relation, including arbitrary repeated factors and arbitrary true cofactor \(k\); no modular graph has been substituted for actual factorization.

If \(B(T,Y)=b(T)\ne0\), then \(0<|b(n)|<n!\) for sufficiently large \(n\), contradicting (3). In the remaining case there is a nonzero fixed \(D(T)\in\mathbb Z[T]\) such that, over \(\mathbb Z[1/D(T),T,Y]\) with finitely many scalar denominators also inverted, \(B\) is a unit times a product of positive powers of the squarefree factors used for \(f\). For a rational auxiliary prime \(\ell\le n\) avoiding the finitely many scalar denominators and a residue \(t=n\bmod\ell\) at which \(D(t)\ne0\), (3) forces a root of \(f(t,Y)\) modulo \(\ell\). We may further enlarge \(D\) to include the \(Y\)-leading coefficient and discriminant of \(f\), without affecting that implication. We need only count residues at which \(D(t)\ne0\) and \(f(t,Y)\) has no root.

## 2. Rootless residue mass from one arithmetic derangement

We explain the constant-field point carefully. Let \(K\) be the algebraic closure of \(\mathbb Q\) in \(L\); it is a finite Galois extension of \(\mathbb Q\). Put \(H=\operatorname{Gal}(L/K(T))\), a normal subgroup of \(G\), so \(G/H=\operatorname{Gal}(K/\mathbb Q)\). Choose a fixed derangement \(g\in G\), and put \(\bar g=g|_K\). By the ordinary number-field Chebotarev density theorem, the primes \(\ell\) whose arithmetic Frobenius class in \(K/\mathbb Q\) is \([\bar g]\) have positive density.

Here is the standard good-reduction argument for the finite-field count. Over the open affine line with the leading coefficient and discriminant inverted, the splitting field gives a connected finite étale \(G\)-torsor. This follows by adjoining the roots of the monic form of \(f\) after inverting its leading coefficient; the discriminant ensures they remain distinct. Over \(K\) the torsor decomposes into \([K:\mathbb Q]\) disjoint components, each a geometrically connected \(H\)-cover, because \(L/K(T)\) has full constant field \(K\). Spread the finite presentation, finite étale morphism, torsor identity, decomposition idempotents, and action over \(\mathbb Z[1/m]\) and \(\mathcal O_K[1/m]\) for one sufficiently divisible fixed integer \(m\). These identities descend by clearing the finitely many coefficients and denominators; finiteness and the torsor isomorphism are preserved by base change. Preserve the root-label action and all root differences in the same finite presentation; the already inverted discriminant (and leading coefficient in passing to the monic form \(f/\operatorname{lc}_Y f\)) ensures distinctness on every good fibre. Each component remains geometrically connected outside finitely many primes by geometric irreducibility of the generic component and the open-fibre lemma [Stacks Project, Tag 0559](https://stacks.math.columbia.edu/tag/0559); smoothness of a finite étale cover of the open line makes the geometric components reduced. After excluding these primes, the geometric group on each component is exactly \(H\): its cover has degree \(|H|\), is connected over the algebraic closure, and its \(H\)-action remains a torsor action.

For a prime \(\ell\) in the selected Frobenius class, choose a prime above it in \(K\) with Frobenius \(\bar g\). The arithmetic subgroup acting on the corresponding connected reduced cover is the preimage in \(G\) of the cyclic group \(\langle\bar g\rangle\). Its geometric group is \(H\), and the degree-one arithmetic Frobenius coset is \(gH\). Equivalently, the Frobenius action on the components of the full reduced torsor is its action on the embeddings of \(K\) and so is specified by \(\bar g\). At degree-one base points the Frobenius permutations are therefore distributed in that coset. The nonregular finite-field Chebotarev theorem, in the form of Andrade, Bary-Soroker and Rudnick, [Theorem A.4, Appendix A](https://www.math.tau.ac.il/~rudnick/papers/andrade%20bary%20soroker%20rudnick.pdf), gives for the \(H\)-conjugacy class of \(g\) a fraction \(\#\{aga^{-1}:a\in H\}/|H|+O_f(\ell^{-1/2})\) of unramified rational points. The error is uniform for these reductions: the fixed polynomial and fixed localization have bounded degree and complexity, and the cover is finite of fixed degree. Excluding the finitely many zeros of \(D\) costs \(O_P(1)\). Each member of this conjugacy class is a derangement. At separable unramified specializations an \(\mathbb F_\ell\)-root is exactly a Frobenius-fixed root. Thus for all sufficiently large selected \(\ell\) there are at least
\[
                         \frac{\ell}{2|H|}
\tag{4}
\]
residues \(t\in\mathbb F_\ell\) for which \(D(t)\ne0\) and \(f(t,Y)\) has no root. This also covers the constant-only case \(H=\{1\}\): the selected Frobenius has no fixed roots, so every good residue is rootless. We have neither assumed that every prime has this property nor accidentally restricted to split primes when an arithmetic (not geometric) derangement is needed.

## 3. Exact row sieve

Let \(U=(\log N)/20\). Take the selected unramified good auxiliary primes \(\ell\in(U,2U]\). Their number \(J\gg_{P}U/\log U\) follows from the number-field Chebotarev prime number theorem for the fixed \(K\), with no GRH hypothesis. Put \(Q=\prod\ell\); the ordinary prime number theorem yields \(\log Q\le(2+o(1))U\), hence \(Q<N^{1/4}\) for large \(N\). All these primes are at most \(n\) on the row dyad.

By (3)–(4), on every actual row at most a \(1-\delta\) fraction of residue classes modulo each \(\ell\) is permitted, with \(\delta=1/(2|H|)>0\). The Chinese remainder theorem makes the restrictions independent as counts of integer residue classes. The number of permitted classes modulo \(Q\) is at most \(Q(1-\delta)^J\). Each appears at most \(N/Q+1\) times in the dyad, so
\[
       \#\{n\in[N,2N]\text{ admitting (1)}\}
       \le(N+Q)(1-\delta)^J.
\]
This implies (2). In particular the dyadic sum of reciprocal row counts is dominated by \(\sum_{a\ge1}\exp[-\eta a/\log(2+a)]<\infty\). A fixed finite union preserves convergence and the form of the bound.

## 4. Examples and precise limitations

For example suppose \(P(n,n!,p,k)\) is a genuine relation whose reduced zero-factorial fibre, after the specified substitution and removal of \(Y\) and parameter-only content, is \(Y^d-n\) for some fixed \(d\ge2\). This polynomial is irreducible over \(\mathbb Q(T)\) by Eisenstein at \(T\); (2) applies. More generally any fixed irreducible nonlinear residual fibre suffices, including degree-one-in-\(k\) descriptions whose actual specialization becomes nonlinear in the owner. A fibre \(Y^2-T\) makes the elementary obstruction particularly transparent: at every odd auxiliary prime exactly \((\ell-1)/2\) nonzero \(T\)-classes are nonsquares.

The same theorem applies to any actual exterior \(h\)-power divisor, not only to its largest such divisor, since the argument uses only \(p^h k=n!+c\). However all restrictions depend on a fixed prescribed polynomial relation; the identity \(Y^h Z-X-c=0\) gives no additional condition. Unrestricted owners need not obey any such graph. Thus the result proves no fixed-shift squarefree infinitude and leaves Erdős #1102's fixed factorial case open.

## 5. A special-anchor unit sieve even when the generic group has no derangement

A second, independent exclusion uses the fact that the actual owner is invertible modulo **every** auxiliary prime at most \(n\). It is useful even if the root-permutation action of the generic polynomial has fixed roots in every class.

Use the actual polynomial \(B(T,Y)\) of (3), before discarding any parameter-only factors. Choose any finite set \(\mathcal A\) of distinct fixed integers such that \(B(a,Y)\not\equiv0\) for each \(a\in\mathcal A\). Write
\[
 B(a,Y)=Y^{j_a}b_a(Y),\qquad b_a(0)\ne0 .
\]
Let \(\delta_a\) be the proportion of elements fixing no root in the arithmetic Galois group of the squarefree part of \(b_a\) over \(\mathbb Q\); a nonzero constant \(b_a\) is assigned \(\delta_a=1\). Put \(\kappa=\sum_{a\in\mathcal A}\delta_a\). Then the number of actual rows (1) in a dyad satisfies
\[
                      \#\{N<n\le2N\}\ll_{P,\mathcal A}
                                     N/(\log N)^\kappa . \tag{11}
\]
Here and in this display only rows satisfying (1) are counted. In particular \(\kappa>0\) gives density-zero exclusion and \(\kappa>1\) gives summable reciprocal exceptional rows. In contrast to the first theorem, the selected values of \(T\) are fixed integers, so all Galois fields used in this argument are fixed **number fields**. Neither geometric generic irreducibility nor an arithmetic derangement over \(\mathbb Q(T)\) is assumed.

To prove it, discard finitely many primes dividing the nonzero constants \(b_a(0)\), the leading coefficients, discriminants, or scalar factorization denominators of their squarefree parts, or any nonzero difference \(a-a'\). For every remaining auxiliary prime \(\ell\), forbid the distinct residue classes \(n\equiv a\bmod\ell\) whenever \(b_a(Y)\) has no root in \(\mathbb F_\ell\). Indeed in such a class (3) would imply \(B(a,p)=0\bmod\ell\), yet \(p\) is a unit modulo every \(\ell\le n\), and \(Y^{j_a}b_a(Y)\) has no nonzero root.

Write \(\omega(\ell)\) for the number of forbidden anchors for this prime, putting zero on the finitely many discarded primes and on all \(\ell\le2|\mathcal A|\). For the fixed splitting field of each squarefree \(b_a\), good primes having no root have Frobenius in the union of derangement classes. Consequently Chebotarev's prime number theorem in that fixed field and partial summation give
\[
 \sum_{\ell\le z}\frac{\omega(\ell)}{\ell}=\kappa\log\log z+O(1).
\]
This uses only fixed fields; the possible exceptional real zero contributes an integrable error. In particular
\[
 \prod_{\ell\le z}(1-\omega(\ell)/\ell)\ll_{P,\mathcal A}(\log z)^{-\kappa}.
\]
The dimension bound for the upper sieve can be taken to be \(|\mathcal A|\) (each inverse factor \((1-\omega(\ell)/\ell)^{-1}\le(1-|\mathcal A|/\ell)^{-1}\) after the small primes are omitted). Mertens' prime product theorem and the convergent squared-prime correction give the standard dimension condition uniformly for the intervals of primes. For each squarefree modulus \(d\), the number of integers of the dyad falling into forbidden classes at every prime dividing \(d\) is \(N\omega(d)/d+O(\omega(d))\), with \(\omega(d)=\prod_{\ell\mid d}\omega(\ell)\) by CRT. Apply the dimension-\(|\mathcal A|\) upper Rosser sieve ([Iwaniec, Rosser's sieve, Theorem 1](https://www.impan.pl/shop/publication/transaction/download/product/102606?download.pdf)) at level \(D=N^{1/4}\), with \(z=N^\epsilon\) and sufficiently small fixed \(\epsilon>0\). The main term is bounded by a fixed multiple of \(N\prod_{\ell\le z}(1-\omega(\ell)/\ell)\), and the total remainder is \(O(D(\log D)^{O(|\mathcal A|)})\) since \(\omega(d)\le|\mathcal A|^{\omega_{\rm pr}(d)}\), where \(\omega_{\rm pr}\) counts distinct prime factors. All forbidden primes are at most \(n\) as required. This proves (11).

A useful stronger elementary exception is a single \(a\ge0\) with \(b_a(Y)\) a nonzero constant. In that case \(B(a,Y)=b_aY^{j_a}\) has no unit root for any prime \(\ell\nmid b_a\). For every genuine row \(n>a\), all prime divisors \(\ell\mid n-a\) obey \(\ell\le n\), so all must divide \(b_a\). We conclude that \(n-a\) belongs to the multiplicative semigroup of a fixed finite prime set; the total number through \(N\) is \(O((\log(2N))^{\nu})\) for \(\nu\) its cardinality. In particular \(b_a=\pm1\) permits no row \(n>a+1\). This can exclude a graph with a rational linear generic root: \(B(T,Y)=TY-1\) has \(B(0,Y)=-1\), and \(B(T,Y)=(TY-1)(Y^2-T)\) has \(B(0,Y)=-Y^2\). In both examples every \(n\ge2\) is impossible. No irreducibility of \(B\), or any condition on the size of the owner prime, is needed.

The anchor method uses actual prime invertibility and can complement (2), but an arbitrary owner need not satisfy such a graph or any anchor constraint. It is not a complete fixed-shift squarefree exclusion.

## 6. A full factorial-logarithmic mass sieve with factor capacities

The preceding all-root derangement test can be strengthened even when \(B(T,Y)\) has permanent rational roots. Instead of requiring the complete fibre to be rootless, we measure the total factorial prime-power mass at which a specified subcollection of its factors is rootless. A weighted dual large sieve allows auxiliary primes nearly as large as the actual row, not just a logarithmic slab or primes below the square-root scale.

Factor \(B\) over \(\mathbb Q(T)\), clearing contents and denominators, as
\[
 B(T,Y)=a(T)\prod_{j=1}^t f_j(T,Y)^{m_j},
 \qquad m_j\ge1,\quad d_j=\deg_Y f_j\ge1,
\tag{12}
\]
with distinct nonconstant-in-\(Y\) irreducible factors \(f_j\in\mathbb Z[T,Y]\) primitive over \(\mathbb Q[T]\) and \(a(T)\in\mathbb Q(T)^\times\). Finitely many poles at integral \(n\) can be ignored; after clearing a fixed parameter denominator, all evaluations are integers. Let \(G\) be the arithmetic Galois group of the splitting field of \(\prod f_j\) over \(\mathbb Q(T)\). Each \(g\in G\) defines \(J(g)\subseteq\{1,\ldots,t\}\), the indices of factors on which it fixes at least one root. For any \(S\subseteq\{1,\ldots,t\}\) set
\[
 \delta_S=\frac{\#\{g\in G:J(g)\subseteq S\}}{|G|},\qquad
 D_S=\sum_{j\in S}m_jd_j .
\tag{13}
\]
Thus \(\delta_S\) is the *simultaneous* derangement fraction on all factors in the complement of \(S\), not the product of individual fractions. It may be positive even if \(G\) has no derangement on the entire root set.

**Factor-capacity theorem.** For any fixed \(\varepsilon>0\), outside an exceptional set of \(O_{P,\varepsilon}(N/(\log N)^2)\) rows \(n\in[N,2N]\), each true graph relation (1) with \(B(n,p)\ne0\) satisfies simultaneously for all \(S\)
\[
             D_S\log p\ \ge\ (\delta_S-\varepsilon)\log(n!). \tag{14}
\]
If \(S=\varnothing\) with \(\delta_S>0\), the inequality excludes these graph contacts. In general an actual depth-\(h\) owner satisfies \(h\log p\le\log|n!+c|\). In particular, if for some \(S\)
\[
                         h\delta_S>D_S, \tag{15}
\]
then the graph has only summable-reciprocal exceptional rows apart from the exact \(B(n,p)=0\) branch. If the polynomial \(A(T,X,Y)\) produced from the genuine owner–cofactor relation is irreducible over \(\mathbb Q\) and has genuinely positive \(X\)-degree, that exact branch contains only finitely many actual rows. The same reasoning may be applied separately to irreducible factors of the cleared relation, testing their own specialization \(B\) after removing powers of \(X,Y\).

### Full mass lemma

For clarity fix \(S\). Outside a finite set of auxiliary primes, and at residues \(t\in\mathbb F_\ell\) where all parameter denominators, scalar coefficients in (12), leading coefficients, and the discriminant of \(\prod f_j\) are nonzero, let \(I_\ell(t)\) be one if the product \(\prod_{j\notin S}f_j(t,Y)\) has no root in \(\mathbb F_\ell\). Set it to zero at all other residues and at discarded primes. For \(S\) the full set, the empty product always has no root. Write \(\theta_\ell=\ell^{-1}\sum_t I_\ell(t)\).

The same finite étale spread and arithmetic Frobenius coset argument as Section 2 gives, for every good \(\ell\), the fraction \(\theta_\ell\) equal to the proportion of the relevant coset consisting of the elements counted by (13), plus \(O_P(\ell^{-1/2})\). The splitting field of the generic polynomial and its constant field are fixed; the error is uniform in \(\ell\), and the finite omitted residue conditions cost \(O_P(1/\ell)\). By Chebotarev for that constant field, the rational prime density of each Frobenius class in \(G/H\) is its size divided by \(|G/H|\). The proportions of our \(G\)-stable condition in different cosets above conjugate elements of \(G/H\) agree. Their density-weighted average is therefore exactly
\[
 \sum_{\sigma\in G/H}\frac1{|G/H|}
       \frac{\#\{g\in G:\bar g=\sigma,\ J(g)\subseteq S\}}{|H|}
      =\delta_S.
\]
Partial summation of the fixed-field Chebotarev prime number theorem yields
\[
 \sum_{\ell\le z}\frac{\log\ell}{\ell}\theta_\ell
                     =(\delta_S+o(1))\log z. \tag{16}
\]
Indeed the \(O(\ell^{-1/2})\) local errors contribute a convergent weighted series, and each constant-field conjugacy class has the asserted prime-count density.

We need this mass at the individual integer row \(n\), not just the averaged finite-field density. Put \(z=N/(\log N)^4\), \(w_\ell=(\log\ell)/\ell\). There is an unconditional mean-square bound
\[
 \frac1N\sum_{N<n\le2N}
   \left|\sum_{\ell\le z}w_\ell(I_\ell(n)-\theta_\ell)\right|^2
                                   \ll 1. \tag{17}
\]
In fact for a prime dyad \(U<\ell\le2U\), expand \(I_\ell(n)-\theta_\ell\) in additive Fourier characters \(e(an/\ell)\), \(1\le a<\ell\). Parseval bounds the squared coefficient sum for each \(\ell\) by one. The distinct reduced fractions \(a/\ell\bmod1\) have spacing at least \(1/(4U^2)\). The *dual* of the analytic large sieve (Montgomery and Vaughan, [The large sieve, Theorem 1](https://doi.org/10.1112/S0025579300004708)) gives for that block the squared normalized \(\ell^2\)-norm at most
\[
 \ll (1+U^2/N)\sum_{U<\ell\le2U}w_\ell^2
 \ll \frac{\log(2U)}{U}+\frac{U\log(2U)}{N},
\]
using the Chebyshev prime bound; a last partial block obeys the same estimate. Sum the square roots over geometric dyads by the triangle inequality for the normalized \(\ell^2\)-norm. The first terms have convergent sum, while the second sum is \(O(\sqrt{z\log(2z)/N})=o(1)\) by geometric summation. Squaring proves (17).

Equations (16)–(17) imply that except for \(O_{P,\varepsilon}(N/(\log N)^2)\) actual integer rows, the weighted sum \(\sum_{\ell\le z}w_\ell I_\ell(n)\) is at least \((\delta_S-\varepsilon/2)\log N\) for large \(N\) (adjust the fixed tolerance slightly if needed). Hence Legendre's elementary bound \(v_\ell(n!)\ge n/\ell-1\) gives
\[
 \sum_{\ell\le z:I_\ell(n)=1}v_\ell(n!)\log\ell
 \ \ge\ n\sum_{\ell\le z}w_\ell I_\ell(n)-\sum_{\ell\le z}\log\ell
 \ \ge\ (\delta_S-\varepsilon)\log(n!),
\tag{18}
\]
uniformly on the dyad, because \(z=o(N)\), \(\log z\sim\log N\), and \(\log(n!)\sim n\log n\). This proves the near-full factorial mass assertion. It makes no independence assumption among the residues \(I_\ell(n)\).

### Actual allocation of this mass

At every prime in (18), the scalar \(a(n)\) and all factors \(f_j(n,p)\) for \(j\notin S\) are \(\ell\)-adic units by construction. As \(p>n\), (3) is an actual divisibility by \(n!\) with no owner-prime denominators. Thus that prime power's entire factorial valuation must be supplied by the remaining product:
\[
 v_\ell\left(\prod_{j\in S}f_j(n,p)^{m_j}\right)\ge v_\ell(n!).
\]
If \(B(n,p)\ne0\), the displayed product is a nonzero integer; by (18) its log-height is at least \((\delta_S-\varepsilon)\log(n!)\), while the fixed polynomial sizes give upper bound \(D_S\log p+O_P(\log n)\). Adjust the tolerance to absorb the latter error. There are finitely many subsets \(S\), so a finite union of the exceptional sets proves (14) simultaneously. A fixed strict gap in (15) now proves the stated exclusion by \(p^h\mid n!+c\).

Finally if \(B(n,p)=0\) infinitely often, then \(p\) is a positive integer root of some fixed \(f_j(n,Y)\) whose nonzero coefficients have polynomial height in \(n\); Cauchy's bound gives \(p\le n^{O_P(1)}\) for all large \(n\), outside finitely many roots of its leading coefficient. Hence if \(A(T,X,Y)\) is a fixed irreducible polynomial genuinely depending on \(X\), substitution \(T=n,Y=p\) gives \(X\)-coefficients of polynomial size. Leading-term domination at \(X=n!\) forces every such coefficient to vanish at \((n,p)\). They have no common nonconstant factor over \(\mathbb Q[T,Y]\) by irreducibility and positive \(X\)-degree. Their common zero locus is finite: any positive-dimensional component would be a curve in the affine plane and yield a common irreducible factor over \(\overline{\mathbb Q}\), whose conjugate product would be a nonconstant common factor over \(\mathbb Q\). Thus this branch contributes only finitely many integer pairs. This finishes the theorem.

### A square-depth example outside the all-root sieve

Consider a special fibre of the form
\[
 B(T,Y)=(Y-a(T))\, (Y^3-TY^2-(T+3)Y-1)
\]
for a fixed integer polynomial \(a(T)\), with both multiplicities one. The cubic is irreducible over \(\mathbb Q(T)\): solving for \(T=(Y^3-3Y-1)/(Y^2+Y)\) gives a rational map of degree three (numerator and denominator coprime), hence extension of degree three. Its discriminant is the nonzero square \((T^2+3T+9)^2\), so the Galois group is cyclic of order three. The two nonidentity elements are derangements on the cubic, but both fix the rational root \(a(T)\); no element deranges the whole fibre. For the subset consisting only of the linear factor, \(\delta_S=2/3,\ D_S=1\). Condition (15) is satisfied already at true square depth \(h=2\). The theorem excludes genuine square-owner graphs with this specialization except the explicitly separated exact-fibre branch, itself finite when the cleared graph is irreducible and genuinely factorial-dependent. This example is not reachable by the first all-root derangement test; it is an actual factorial mass obstruction to how the different factors could share \(n!\).

The theorem is a fixed-graph restriction. An unrestricted owner need not satisfy a nontrivial fixed polynomial graph or a fibre with (15).

## 7. Joint owner/cofactor capacity and the exact surface elimination

The mass obstruction also applies to the *actual cofactor* \(k=(n!+c)/p^h\), even though \(k\) is not assumed prime. At every prime \(\ell\le n\) not dividing \(c\), \(k\) is an \(\ell\)-adic unit: the identity \(p^h k=n!+c\) gives \(p^h k\equiv c\pmod\ell\). The finitely many primes dividing \(c\) may be discarded from every local sieve and weighted sum, at a cost \(O_c(n)\) in (18), negligible relative to \(\log(n!)\). Hence for any genuine polynomial relation of \(k\) with \(n,n!\), after stripping powers of the factorial input and cofactor variable, precisely the same zero-fibre and factor-capacity theorems hold with \(|k|\) in place of \(p\); \(k>0\) for all sufficiently large actual rows. In the genuinely factorial-dependent irreducible case the exact-fibre branch for \(k\) is finite by the same Cauchy-bound and leading-term argument.

Suppose there are two fixed prescribed cleared graphs
\[
 A_p(n,n!,p)=0,\qquad A_k(n,n!,k)=0
\]
where both polynomials are irreducible and genuinely depend on the factorial input \(X\), each has nonzero zero fibre after the specified removal of powers, and the two residual fibres have factor capacities \((\delta_{S_p},D_{S_p})\), \((\delta_{S_k},D_{S_k})\), as in (12)–(13). If either capacity excludes its graph already with a zero denominator \(D_S=0,\delta_S>0\), apply Section 6 directly. Otherwise, whenever \(D_{S_p},D_{S_k}>0\) and
\[
                 h\frac{\delta_{S_p}}{D_{S_p}}
                     +\frac{\delta_{S_k}}{D_{S_k}}>1, \tag{19}
\]
there are at most \(O(N/(\log N)^2)\) genuine exterior depth-\(h\) contacts in \(N<n\le2N\). Indeed the exact fibre branches are finite, and outside a finite union of the weighted exceptional sets (14) simultaneously lower bounds the logarithms of \(p,k\). But
\[
                  h\log p+\log k=\log(n!+c)
                               =\log(n!)+o(1),
\]
so a fixed strict gap in (19), followed by a sufficiently small fixed tolerance in (14), is impossible for large \(n\). This is a condition on two **actual connected coordinates**, rather than a joint probability assumption about their values. It can give an exclusion even when neither separate capacity exceeds its trivial individual height limit.

The required two cleared graphs can in fact be obtained by algebraic elimination whenever a single prescribed nontrivial owner–cofactor relation on the surface is given:

- The \(p\)-graph arises from substituting \(Z=(X+c)/Y^h\) in \(P(T,X,Y,Z)\), as at the start of this note.
- The \(k\)-graph arises from the resultant in \(Y\) of \(P(T,X,Y,Z)\) and \(Z Y^h-X-c\).

If the first substitution is not identically zero, the second resultant is nonzero. To see this, over \(\mathbb Q(T,X,Z)\), the polynomial \(Y^h-(X+c)/Z\) is irreducible by Eisenstein at \(X+c\) in the polynomial ring \(\mathbb Q(T,Z)[X]\). A zero resultant would therefore imply divisibility by \(Z Y^h-X-c\) over the fraction field. By primitivity of the latter in \(\mathbb Z[T,X,Z][Y]\) (its coefficients \(Z\) and \(-X-c\) are relatively prime), Gauss divisibility implies that \(P\) is divisible by the surface equation up to clearing a scalar, so substitution would be identically zero, contrary to the hypothesis.

Both cleared graph evaluations vanish at every true contact, by substitution and the resultant identity. Strip common powers of \(X,Y\) or \(X,Z\) respectively (all these actual quantities are nonzero for large \(n\)). Factor into finitely many fixed integer irreducible polynomials, and consider pairs of factors vanishing at the actual contact. A factor depending only on \(T\) is possible at only finitely many rows; a factor independent of the owner or cofactor variable itself can be tested by the earlier scalar zero-fibre argument. The remaining pairs can be checked against (19) using their own zero fibres. If a factor independent of the factorial input occurs, its exact-fibre branch must be handled separately; no irreducibility argument with positive \(X\)-degree is available there. Thus this elimination procedure provides explicit certificates for the joint graph-factor obstruction, not an unconditional assertion that every possible fixed surface polynomial passes (19).

As in the separate results, an unrestricted actual square owner need not satisfy any additional nontrivial prescribed polynomial on the surface. The identity \(p^h k=n!+c\) itself is tautological for this purpose, and does not yield a single fixed-shift squarefree-infinitude theorem.

## 8. Exact rational logarithmic slopes and an extra native-depth face test

Let \(A(T,X,Y)\) be a fixed irreducible integral graph of positive degree in \(X\) and \(Y\), with \(X=n!\) and \(Y=y\) a positive integer. Suppose it holds at an unbounded sequence of rows. Write
\[
 A(T,X,Y)=\sum_{(i,j)\in\mathcal I} a_{ij}(T)X^iY^j
\]
with the finitely many nonzero integer coefficient polynomials indexed by their distinct exponent pairs. For all sufficiently large \(n\) their evaluated magnitudes are in \([1,n^{C_A}]\). If one monomial magnitude exceeded every other by a factor bigger than \(|\mathcal I|\), then cancellation would be impossible. Thus two distinct monomials have log magnitudes within \(O_A(1)\) of the maximum. Writing \(L=\log(n!)\) and \(V=\log y\), we obtain for those two pairs
\[
 (i-i')L+(j-j')V=O_A(\log n).
\]
The two pairs cannot have \(j=j'\) at sufficiently large \(n\), since then \(|i-i'|L\) is too large. Consequently every actual row has
\[
   \log y=\lambda\log(n!)+O_A(\log n),
\qquad \lambda\in\left\{\frac{i'-i}{j-j'}:(i,j),(i',j')\in\mathcal I,\ j\ne j'\right\}.
\tag{20}
\]
Only nonnegative slopes whose maximizing faces in the upper envelope of \(i+j\lambda\) contain at least two pairs can occur for large \(n\). Indeed if a candidate slope has a unique maximal pair in that expression, its monomial has a fixed positive gap in units \(L\), dominating all polynomial coefficient ratios and the \(O(\log n)\) perturbation. Slope zero means \(y\le n^{O_A(1)}\); the positive-\(X\)-degree leading coefficient argument of Section 6 shows that this case admits only finitely many rows.

It follows that the actual depth-\(h\) owner graph in Section 6 can occur outside a summable set only on a face slope \(\lambda\in(0,1/h]\) obeying
\[
                       D_S\lambda\ge\delta_S
                 \quad\text{for every }S.                 \tag{21}
\]
This follows from (14) and (20) by fixed sufficiently small tolerance for each failed inequality; the list of slopes and subsets is finite. Similarly a genuine actual cofactor graph of positive factorial degree has a positive face slope \(\mu\) with \(D'_S\mu\ge\delta'_S\). If both graphs hold, the exact identity imposes
\[
                             h\lambda+\mu=1.               \tag{22}
\]
Any fixed pair not satisfying (22) has a constant positive mismatch in leading height, which cannot be compensated by \(O(\log n)\). Both slopes are positive, so in particular \(\lambda<1/h\). Thus joint face compatibility can exclude a pair of graphs even if their continuous capacity ranges would overlap.

There is an additional independent test for a genuine exterior owner of **exact** depth \(h\): write \(W=X+c\), and expand
\[
                 A(T,W-c,Y)=\sum_{i,j} b_{ij}(T)W^iY^j.
\]
Put \(w=\min\{hi+j:b_{ij}\ne0\}\), and define the lowest weighted face polynomial
\[
                 R(T,K)=\sum_{hi+j=w} b_{ij}(T)K^i\ne0 .
\]
By the genuine identity \(W=p^h k\), division of the exact relation by \(p^w\) gives
\[
                         R(n,k)\equiv0\pmod p.           \tag{23}
\]
Since the depth is exact, \(k\) is a \(p\)-adic unit. For every positive slope of the owner, \(p\) grows faster than any fixed polynomial in \(n\). If the lowest face polynomial is a single monomial in \(K\), (23) would force \(p\) to divide a fixed nonzero integer polynomial in \(n\); this is impossible for all sufficiently large \(n\). In particular a genuinely factorial-dependent irreducible graph of an exact-depth owner needs a multi-term lowest weighted face after shifting \(X\) by \(-c\), irrespective of its special fibre Galois group.

More generally remove the common power of \(K\) from \(R\), writing \(R=K^a R_0\) and \(d=\deg_K R_0\). If \(R_0(n,k)\ne0\), (23) and \(p\nmid k\) give
\[
                         \log p\le d\log k+O_A(\log n).
\]
Therefore any slope with \(\lambda>d/(hd+1)\) forces the **exact** algebraic cofactor relation \(R_0(n,k)=0\) for all sufficiently large actual rows on that slope, since the right side is strictly smaller than \(\log p\) at \(\log k=(1-h\lambda)L+O_A(\log n)\). If \(d=0\) the exact relation is impossible for large \(n\). If the cofactor graph is also irreducible of positive \(X\)-degree, Cauchy's bound for the fixed polynomial \(R_0\) gives polynomial height of \(k\); this contradicts its strictly positive face slope. Thus joint genuine graphs require the additional analytic inequality
\[
                            \lambda\le \frac{d}{hd+1}.   \tag{24}
\]
No independence of owner or cofactor values is used. These are restrictions on fixed non-tautological polynomial descriptions, not on an unrestricted owner.
