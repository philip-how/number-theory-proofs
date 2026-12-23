# Fixed algebraic graphs at exponential inputs: finiteness of actual square owners

*AI-assisted unconditional partial result, via the classical \(p\)-adic Subspace theorem. The finiteness is ineffective and applies to fixed algebraic graphs, not to arbitrary growing relations or unrestricted primitive Wieferich owners.*

**Theorem.** Fix an integer \(B\ge2\), a fixed nonzero squarefree polynomial \(F\in\mathbb Z[X]\) with \(F(0)\ne0\), and a nonzero polynomial \(P\in\mathbb Q[X,Y]\) of positive \(Y\)-degree. The primes \(p\) satisfying
\[
               p^2\mid F(B^r),\qquad P(B^r,p)=0
\tag{1}
\]
as \(r\) ranges over positive integers with \(F(B^r)\ne0\) form a bounded (hence finite) set. Equivalently there is no sequence of solutions with \(p\to\infty\). This does not assert that an individual fixed prime occurs at only finitely many parameters. If \(F\) has a factor \(X\), it may first be removed for primes not dividing \(B\); unbounded primes are unaffected.

For the fixed dyadic plus shift let \(s\ge0\), \(F=X^{2^s}+1\), \(B=2\), and restrict \(r\) to odd prime ranks with \(p\) an actual primitive factor of \(F(2^r)\), i.e. \(\operatorname{ord}_p(2)=2^{s+1}r\). Then \(p>r\); hence only finitely many such prime ranks can have a genuine square owner satisfying any fixed nonzero algebraic graph \(P(2^r,p)=0\). In particular this also eliminates the fixed depth-compatible exponential graphs left open by the [depth-compatibility theorem](fermat-exponential-input-depth-compatibility.md), when their coefficients do not depend on the rank parameter separately.

There are also two extensions using genuine actual cofactors and residual indices:

1. For fixed \(E\ge2\), an unbounded actual prime owner with \(p^E\mid F(B^r)\) and cofactor \(q=F(B^r)/p^E\) cannot satisfy infinitely many instances of any fixed nonzero polynomial relation \(P(B^r,q)=0\) of positive \(Y\)-degree. This again means the set of actual primes is bounded, hence in the primitive dyadic case the ranks are finite.
2. In the fixed dyadic color put \(C=2^{s+1}\), \(k=(p-1)/(Cr)\) for actual primitive factors. If \(P\in\mathbb Q[X,Y]\) is irreducible with positive degrees in **both** variables, then only finitely many odd prime ranks have any actual primitive prime factor satisfying \(P(2^r,k)=0\). In this index statement no square-divisibility assumption is needed.

The proof is ineffective because of the Subspace theorem. There is no claim of a computable numerical cutoff for (1).

## 1. A power-input integer specialization lemma

We use the following elementary Puiseux application of the \(p\)-adic Subspace theorem of Schmidt–Schlickewei, in its usual integer-vector form: for a finite set \(\mathcal S\) of rational primes, linearly independent real algebraic-coefficient forms \(L_{i,\infty}\), and independent rational forms \(L_{i,\ell}\) at \(\ell\in\mathcal S\), integer vectors \(\mathbf v\) satisfying
\[
   \prod_i |L_{i,\infty}(\mathbf v)|
           \prod_{\ell\in\mathcal S}\prod_i |L_{i,\ell}(\mathbf v)|_\ell
             \le \|\mathbf v\|_\infty^{-\epsilon}
\]
lie in finitely many proper rational linear subspaces, for every fixed \(\epsilon>0\). The finite-prime absolute values have normalization \(|\ell|_\ell=\ell^{-1}\). See Schlickewei's primary work, *On linear forms with algebraic coefficients and diophantine equations*, [DOI:10.1016/0022-314X(77)90073-7](https://doi.org/10.1016/0022-314X(77)90073-7), and the related Puiseux and power-sum application in Corvaja–Zannier, [*Some new applications of the Subspace Theorem*](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/2F6BB76838F610EB90B204764335ABCA/S0010437X02000258a.pdf/some-new-applications-of-the-subspace-theorem.pdf). The following specialization lemma is included explicitly to identify the actual integer values on an infinite subsequence, not merely an unrelated power-sum solution.

**Lemma.** Fix \(B\ge2\) and \(P\in\mathbb Q[X,Y]\) of positive \(Y\)-degree. Suppose there is an infinite sequence of pairs \((r,y_r)\) with distinct nonnegative integers \(r\) and integers \(y_r\), satisfying \(P(B^r,y_r)=0\). Then there are fixed integers \(e\ge1\), \(0\le t<e\), a fixed \(S(Z)\in\mathbb Q[Z]\), and an infinite subsequence on which
\[
                       r=e n+t,\qquad y_r=S(B^n).
\tag{2}
\]

Indeed discard the finitely many zeros of the leading \(Y\)-coefficient and restrict to one algebraic branch at \(X=\infty\) attaining the given integer values infinitely often. The Newton–Puiseux theorem gives finitely many convergent Laurent–Puiseux series for these branches at infinity, each with algebraic coefficients and only finitely many positive powers of \(X^{1/e}\) for some fixed ramification denominator \(e\). Choose the positive real value of \(X^{1/e}\) and include all the finitely many choices of root of unity in the branch list. Restrict ranks to one residue \(t\bmod e\) with infinitely many occurrences. Writing \(r=en+t,\ z=B^n\), the chosen expansion takes the form
\[
             y_r=b_hz^h+\cdots+b_0+O(z^{-1}),
\tag{3}
\]
after including zero coefficients in the nonnegative powers. Here the \(b_i\) are algebraic, as the factor \(B^{t/e}\) absorbed in the coefficients is algebraic. If there is no positive leading power, the integer values remain bounded, hence a constant integer occurs on an infinite subsequence and gives (2). Otherwise \(h\ge1\). Since \(y_r\) is real, taking the real parts of the \(b_i\) (also algebraic) preserves the approximation (3) with the same error bound. We use those real coefficients in what follows.

Take the primitive integer vector
\[
                       \mathbf v_n=(y_r,1,z,z^2,\ldots,z^h),
\]
whose sup norm is at most a fixed constant times \(z^h\). At infinity choose the independent forms \(Y-\sum_{i=0}^h\Re(b_i) Z_i\) and the coordinate forms \(Z_i\), \(0\le i\le h\). At every prime \(\ell\mid B\) choose all coordinate forms, including \(Y\). Their product of absolute values on \(\mathbf v_n\) is
\[
 \left|y_r-\sum_{i=0}^h\Re(b_i) z^i\right|
 \cdot\prod_{i=0}^h \left(z^i\prod_{\ell\mid B}|z^i|_\ell\right)
 \cdot\prod_{\ell\mid B}|y_r|_\ell
 \ \ll z^{-1}.
\tag{4}
\]
Every power-product in parentheses equals 1, and the last factors are at most one because \(y_r\) is integral. In particular (4) is \(\le \|\mathbf v_n\|_\infty^{-1/(2h)}\) for sufficiently large \(n\). The Subspace theorem puts infinitely many of these vectors in a single proper rational linear subspace, giving a nonzero rational relation
\[
                        c\,y_r+\sum_{i=0}^h c_i z^i=0 .
\]
Here \(c\ne0\): otherwise a nonzero polynomial in the distinct integers \(z=B^n\) vanishes infinitely often. This gives the polynomial \(S(Z)=-\sum c_i Z^i/c\) and proves (2). In particular the conclusion concerns the actual integer outputs on this subsequence; no effectiveness or separate description of all branches is claimed.

## 2. A squarefree polynomial factor cannot support such unbounded prime outputs

Suppose for contradiction that (1) holds along a sequence \(p\to\infty\). Distinct parameters \(r\) can be selected on that sequence, since each individual nonzero fixed target value has finitely many prime divisors and the finitely many parameters where \(F(B^r)=0\) are irrelevant to unbounded *distinct-parameter* solutions. To avoid the degenerate equation \(p^2\mid0\) in (1), we assume throughout that the actual target value \(F(B^r)\) is nonzero; equivalently (1) is a statement about those parameters, excluding the finitely many zeros. This assumption is automatic for the dyadic plus row.

Apply the lemma with \(y_r=p\), giving (2) on an infinite subsequence. Write \(S(Z)=A(Z)/a\), with \(A\in\mathbb Z[Z]\) and a fixed nonzero integer \(a\). Put
\[
                         G(Z)=F(B^t Z^e).
\]
It is squarefree: a root \(z_0\) is nonzero because \(F(0)\ne0\), and \(G'(z_0)=e B^t z_0^{e-1}F'(B^t z_0^e)\ne0\) by squarefreeness of \(F\). Factor \(G\), up to its integer content, as a product of distinct primitive irreducible polynomials \(G_i(Z)\in\mathbb Z[Z]\). Exclude the finitely many primes dividing that content, the nonzero pairwise polynomial resultants, the integer \(a\), and any nonzero resultant of \(A\) with a \(G_i\) not dividing \(A\). Because \(p\to\infty\), all those exclusions hold on a tail.

At each remaining solution \(p^2\mid G(z)\) with \(z=B^n\), the prime can divide at most one factor value \(G_i(z)\), by their nonzero pairwise resultant identities, so \(p^2\mid G_i(z)\) for that factor. Also \(p\mid A(z)\) because \(p=A(z)/a\). If \(G_i\nmid A\) over \(\mathbb Q[Z]\), then \(p\mid\operatorname{Res}(G_i,A)\), already excluded. Otherwise \(G_i\mid A\) integrally by Gauss's lemma for the primitive \(G_i\), whence \(p^2\mid A(z)=ap\), contradicting \(p\nmid a\). This proves (1) cannot hold for unbounded \(p\).

Since any finite set of primitive dyadic primes has at most finitely many actual prime ranks (each exact order fixes the rank), the primitive statements follow.

## 3. Exact cofactors

Fix \(E\ge2\) and suppose unbounded primes \(p\) satisfying \(p^E\mid F(B^r)\) have integer cofactors \(q=F(B^r)/p^E\) satisfying \(P(B^r,q)=0\). All actual target values are nonzero. Apply the same lemma with \(y_r=q\); either the cofactor is constant on an infinite subsequence or more generally (2) holds for a rational polynomial \(S(Z)\). We have
\[
               S(B^n)p^E=F(B^t(B^n)^e)=G(B^n)
\]
on that subsequence, and \(S\ne0\) since the cofactor never vanishes. Thus \(p\) satisfies a fixed nonzero polynomial relation in \(B^n,p\) (clear the fixed coefficient denominators in \(S(Z)Y^E-G(Z)\)). Meanwhile \(p^2\mid G(B^n)\), and \(G\) is squarefree with nonzero constant as above. Apply the proved theorem to this fixed graph and target, contradicting unbounded \(p\). This works for each fixed \(E\), or a bounded finite set of depths by passing to a subsequence, not arbitrary varying \(E\).

## 4. Fixed algebraic exponential graphs for the genuine primitive index

Here \(B=2\), \(F=X^{2^s}+1\), \(C=2^{s+1}\), \(r\) is an odd prime rank and \(p\) a primitive factor of \(F(2^r)\), without requiring it to be repeated. Suppose infinitely many such ranks have positive integer index \(k=(p-1)/(Cr)\) with \(P(2^r,k)=0\), for irreducible fixed \(P\) of positive degrees in both variables.

By the lemma, on an infinite subsequence \(r=e n+t\) and \(k=A(z)/a\), \(z=2^n\), \(A\in\mathbb Z[Z]\), \(a\ne0\). The rational polynomial \(A/a\) is nonconstant: otherwise \(k=k_0\) is a fixed positive integer on infinitely many ranks, so \(P(X,k_0)\) vanishes at infinitely many distinct \(X\), hence identically, forcing \(Y-k_0\mid P\) and contradicting irreducibility and positive \(X\)-degree.

Put \(G(Z)=F(2^t Z^e)\), squarefree as before, and write
\[
                       a p = U(n,z),\qquad
              U(T,Z)=a+C(eT+t) A(Z).
\]
Then \(p\mid U(n,z)\) and \(p\mid G(z)\). Factor \(G\) into fixed primitive irreducibles \(G_i(Z)\), excluding its fixed content primes. No \(G_i\) divides \(U(T,Z)\) over \(\mathbb Q(T)[Z]\): reducing modulo \(G_i\) gives a polynomial linear in \(T\) over the number field \(\mathbb Q[Z]/(G_i)\), whose coefficient of \(T\) is \(CeA\). If identically zero, \(G_i\mid A\), so its constant term \(a+CtA=a\) in that field cannot also vanish. Thus every \(\operatorname{Res}_Z(G_i,U)(T)\) is a nonzero integer polynomial. For sufficiently large \(n\) it evaluates to a nonzero integer, of magnitude at most a fixed polynomial in \(n\). At least one \(G_i(z)\) is divisible by the actual prime \(p\); the resultant identity forces \(p\) to divide that particular integer. Hence \(p=O(n^D)\) for some fixed \(D\), uniformly over the finite factor list. But \(k=A(2^n)/a\) is a positive integer along the subsequence and nonconstant, so \(p=1+C(e n+t)k\) grows exponentially in \(n\). Contradiction.

This last argument needs only the actual ordinary primitive order relation, not square depth. If the prescribed relation has a rational constant-\(k\) factor, this argument does not remove that branch (the previous rank-index sieves apply instead).

All conclusions are about fixed algebraic graphs in the exponential input alone; varying rank-dependent coefficients are not controlled by this ineffective Subspace theorem argument. General genuine high-index primitive square owners may have no such fixed relation, so squarefree infinitude for a fixed shift is still unresolved.
