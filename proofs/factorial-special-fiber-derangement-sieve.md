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
