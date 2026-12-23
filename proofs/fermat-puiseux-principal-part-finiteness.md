# Finiteness from fixed-number-field Puiseux principal parts, including repeated leading faces

*AI-assisted partial result, unconditional. This extends the simple rational leading-face finiteness theorem to repeated Newton leading faces, permitting the negative archimedean tail to lie in algebraic function fields genuinely depending on rank. It is a statement about fixed graph descriptions, not arbitrary Wieferich square owners.*

Fix \(s\ge0\), \(d_s=2^s\), \(C=2d_s\), \(F(X)=X^{d_s}+1\). Let \(r\) range over large odd prime ranks and let \(p\) be an actual primitive square owner with \(p^2\mid F(2^r)\) and \(\operatorname{ord}_p(2)=Cr\). Let \(P(T,X,Y)\in\mathbb Z[T,X,Y]\) be a fixed primitive irreducible polynomial with positive \(X,Y\) degrees. Consider
\[
                           P(r,2^r,p)=0. \tag{1}
\]

Put \(E=\mathbb Q(T)\), \(D=\deg_Y P\). By the Newton–Puiseux theorem over the algebraic closure \(\overline E\), for some fixed positive integer \(e\), all \(D\) roots of \(P(T,V^{-e},Y)=0\) lie in \(\overline E((V))\). Denote them by
\[
 \lambda_i(T,V)=\sum_{j\ge -m_i} a_{ij}(T)V^j .
\]
A pole branch is one with a nonzero coefficient at a negative power of \(V\); for it, choose \(m_i>0\) minimal so that \(a_{i,-m_i}\ne0\). Suppose the coefficients \(a_{ij}(T)\) of its principal part, by which we mean **all terms with \(j\le0\)**, belong to \(K_i(T)\) for some fixed number field \(K_i\). This assumption is made for every pole branch but no assumption on any coefficient with \(j>0\). No hypothesis at all is required on nonpole branches.

**Theorem.** Under this principal-part hypothesis, (1) holds for at most finitely many actual primitive square-owner ranks. More locally, even if some pole branches fail the hypothesis, the actual roots lying within \(r^{O(1)}2^{-r/e}\) of the principal part of a pole branch satisfying it occur at only finitely many ranks (for any fixed implied constants and any fixed branch and embedding). The hypotheses permit repeated Newton leading roots, ramification, and arbitrary algebraic functions of \(T\) in the decaying tail.

The Newton–Puiseux theorem used here is the standard formal theorem in characteristic zero, for example [Wall, *Singular Points of Plane Curves*, Chapter 2](https://doi.org/10.1017/CBO9780511617560.003). We use no analytic convergence statement for Puiseux series with a changing rank parameter.

## 1. A finite-truncation specialization lemma

All roots are distinct because \(P\) is irreducible and the characteristic of \(E(X)\) is zero; the argument below would also work with multiplicities. Write the exact formal factorization
\[
       P(T,V^{-e},Y)=A(T,V)\prod_{i=1}^{D}(Y-\lambda_i(T,V)),
       \qquad A(T,V)\in E[V,V^{-1}],
\]
where \(A\) is the leading \(Y\)-coefficient. It is nonzero and in fact has coefficients in \(\mathbb Z[T]\). Let \(v_A\in\mathbb Z\) be its least exponent of \(V\) with nonzero coefficient. Choose \(M\ge0\) so every branch has order at least \(-M\), including a possible identically zero branch.

For any fixed integer \(K\ge0\), let \(\lambda_i^{[K]}\) be the Laurent polynomial truncation through \(V^K\). The difference between the two products satisfies
\[
 P(T,V^{-e},Y)-A(T,V)\prod_{i=1}^{D}(Y-\lambda_i^{[K]}(T,V))
     \in V^{v_A+K+1-(D-1)M}\overline E[V,V^{-1},Y]
 \tag{2}
\]
in the following precise sense: each Laurent coefficient of \(Y^j\) on the left is a finite Laurent polynomial in \(V\) whose exponents are at least \(v_A+K+1-(D-1)M\). Indeed replace one product factor at a time. A difference \(\lambda_i-\lambda_i^{[K]}\) has formal order at least \(K+1\), and each of the at most \(D-1\) further root factors has coefficients of order at least \(-M\), giving this bound on every coefficient of \(Y^j\) in the difference. Multiplication by \(A\) shifts the bound by \(v_A\). On the other hand the difference in (2) is a Laurent polynomial because both the original polynomial and the truncated product are finite Laurent polynomials. Thus the formal estimate is an exact finite assertion; no infinite series is evaluated at \(T=r\).

For a chosen \(K\), let \(E'/E\) be a finite extension containing all coefficients of the truncated branches and, for every pole branch satisfying the principal-part hypothesis, the corresponding fixed number field \(K_i\). We may take \(E'\) normal over \(E\). Choose a primitive element \(\theta\) and write its separable monic minimal polynomial as
\[
       H(T,Z)\in E[Z].
\]
Every coefficient needed in (2) and the truncations is expressible as a polynomial in \(\theta\) with coefficients in \(E\), by the field power basis. The same is true of each included constant-field generator, its inverse if nonzero, and all identities used in the proof. All these are finite collections of coefficients. Specialize \(T=r\) outside the finite set of zeros of all their rational-function denominators and the numerator of the discriminant of \(H\). For any chosen root \(\theta_r\in\mathbb C\) of the specialized \(H(r,Z)\), evaluate these polynomial expressions at \(\theta_r\). This is a homomorphism from the fixed localized coefficient algebra containing these finite data: all polynomial identities reduce modulo the monic \(H\), and all coefficients of those reductions can be specialized. It follows that (2) remains an identity with the same exponent lower bound under these simultaneous specializations. Every specialized coefficient is bounded by \(r^{O_{P,K}(1)}\), uniformly over the choice of root \(\theta_r\), because the coefficients of \(H(r,Z)\) have polynomial growth in \(r\), Cauchy's root bound gives \(|\theta_r|\le r^{O(1)}\), and the evaluated rational functions of \(r\) in the finite expressions have polynomial growth as well. We have included the fixed field constants as elements of this algebra, so their specialization restricts to a field embedding into \(\mathbb C\); the possible embeddings are finite. One could also bound all inverses of needed nonzero coefficients by the same method after including inverse expressions, although only upper bounds are needed here.

Put \(V=2^{-r/e}>0\). The leading coefficient satisfies
\[
     |A(r,V)|\ge r^{-B_0}V^{v_A}
\]
for all sufficiently large \(r\) and a fixed \(B_0\): its first nonzero Laurent coefficient is a fixed nonzero polynomial in \(r\), and its other terms are exponentially smaller in \(r\), up to polynomial factors. The original polynomial Cauchy bound, using this estimate and the fixed Laurent bounds on its other coefficients, gives
\[
                |p|\le r^{B_1}V^{-B_2}
\tag{3}
\]
for fixed nonnegative integers \(B_1,B_2\), uniform over actual roots. Evaluating (2) at \(T=r,V=2^{-r/e},Y=p\), using (1) and (3), and dividing by \(A(r,V)\), gives
\[
 \prod_i |p-\lambda_i^{[K]}(r,V)|
 \le r^{O_{P,K}(1)} V^{K+1-(D-1)M-D B_2}.
 \tag{4}
\]
Here and below the branch coefficients have all been specialized simultaneously through the chosen \(\theta_r\). Choose the fixed \(K\) so large that the exponent in (4) is at least \(2D\). Then some branch satisfies
\[
                  |p-\lambda_i^{[K]}(r,V)|
                       \le r^{O_P(1)} V^2.
 \tag{5}
\]
The finite decaying tail of that truncation has magnitude \(\le r^{O_P(1)}V\), so with its principal part \(\lambda_i^{[0]}\) we obtain
\[
                  |p-\lambda_i^{[0]}(r,V)|
                       \le r^{O_P(1)}V.
 \tag{6}
\]
This explicit finite-truncation lemma is the replacement for using a simple-root implicit-function analytic expansion. It remains valid at arbitrarily repeated Newton leading faces.

## 2. Elimination of nonpole branches and rationalization of the principal part

As in the previously established [rational leading-face graph theorem](fermat-rational-leading-face-finiteness.md), the cyclotomic Newton graph screen implies that along any infinite sequence of (1), \(\log_2 p/r\) is within \(O_P(\log r/r)\) of a member of a fixed finite set of **positive** rational slopes. This applies because \(P\) is irreducible and has positive \(X,Y\) degrees. Hence \(p\) grows exponentially in \(r\) on any infinite subsequence of genuine contacts. A nonpole branch in (6) has at most a constant-in-\(V\) term, bounded by a fixed power of \(r\), so it cannot supply (6) at sufficiently large ranks.

By the finite branch list, if there were infinitely many genuine contacts under the hypothesis, some pole branch with its fixed-number-field principal part would supply (6) infinitely often. Restrict to its fixed embedding of \(K_i\) (there are finitely many). On a further infinite subsequence write \(r=en+t\), \(0\le t<e\), \(z=2^n\). Then \(V=2^{-t/e}/z\), and (6) becomes
\[
            p=\sum_{j=0}^{m_i} b_j(r)z^j +O(r^{O_P(1)}/z),
            \qquad b_j(T)\in K_i(2^{1/e})(T).
 \tag{7}
\]
The field is fixed and may be enlarged to include the chosen real parts of its algebraic coefficients. This is precisely the fixed-field rationalization setup of §2 in the [simple leading-face theorem](fermat-rational-leading-face-finiteness.md); we repeat its short argument for clarity.

Choose a common nonzero rational polynomial denominator \(D_0(T)\in\mathbb Z[T]\) for the \(b_j\), for example by multiplying a common denominator over the fixed number field by all conjugates and clearing rational scalars. Then the coefficients of \(D_0(T)b_j(T)\) lie in that fixed number field. For sufficiently large ranks \(D_0(r)\ne0\), so (7) yields a fixed algebraic linear form approximating \(D_0(r)p\) by integer monomials \(r^a z^j\), with error \(O(r^{O(1)}/z)\). Take the primitive integer vector consisting of \(D_0(r)p\) and all those monomials in a fixed rectangle of exponent pairs \((a,j)\), including 1. Use the difference linear form and coordinate forms at the real place, taking real parts of the algebraic coefficients, and all coordinate forms at 2. The product of their absolute values is \(O(r^{O(1)}/z)\), because each power of \(z=2^n\) in the coordinate forms cancels between the two places, the remaining powers of \(r\) are bounded polynomially, and the 2-adic norm of \(D_0(r)p\) is at most 1. The vector height is at most \(r^{O(1)}z^{m_i}\) by (7), and \(m_i>0\), so the \(S\)-adic Subspace theorem applies with any sufficiently small fixed positive exponent. This gives a fixed nonzero rational linear relation among the coordinates on an infinite subsequence.

The coefficient of \(D_0(r)p\) in this relation is nonzero, as otherwise one obtains \(\sum_j f_j(r)z^j=0\) with fixed rational polynomials \(f_j\) not all zero. The largest nonzero \(j\) dominates exponentially (or the expression is simply a nonzero rank polynomial), a contradiction for large \(r\). Hence on an infinite subsequence
\[
                         D_1(r)p=A_1(r,z), \quad
     D_1(T)\in\mathbb Z[T]\setminus\{0\},\quad A_1(T,Z)\in\mathbb Z[T,Z],
 \tag{8}
\]
after clearing the fixed rational scalar denominators. The local assertion about a single qualifying branch follows from precisely the same argument starting at (7); an embedding is fixed, and the approximation condition directly supplies (7). If all \(b_j\) are rational, the Subspace theorem is not needed: clear denominators to turn the difference in (7) into an integer tending to zero.

## 3. Contradiction at the actual square owner

On the fixed rank progression, the target is the fixed squarefree polynomial \(G(Z)=F(2^t Z^e)\) evaluated at \(z\); its constant term is nonzero. Factor it into fixed distinct primitive irreducible integer polynomials \(G_j\), times content. Excluding the fixed finitely many primes dividing pairwise resultants or content, the genuine square depth implies \(p^2\mid G_j(z)\) for one \(j\). There are finitely many factors, so restrict to one on an infinite subsequence.

Equation (8) gives \(p\mid A_1(r,z)\). If \(G_j\nmid A_1(T,Z)\) in \(\mathbb Q(T)[Z]\), its resultant with \(A_1\) is a nonzero integer polynomial of \(T\) (or, with cleared scalar denominators, such a polynomial), and by the resultant identity is divisible by \(p\) at every rank of this subsequence. For all sufficiently large ranks its evaluation is nonzero with polynomial magnitude in \(r\), contradicting the genuine exponential growth of \(p\). If \(G_j\mid A_1(T,Z)\), primitive Gauss divisibility over \(\mathbb Z[T]\) implies \(p^2\mid A_1(r,z)=D_1(r)p\); hence \(p\mid D_1(r)\), giving the same contradiction. This concludes the proof.

## 4. Repeated-leading examples and scope

For instance, the irreducible polynomial \(X(Y-X)^2-T\) has the two Puiseux branches \(Y=X\pm\sqrt T\,X^{-1/2}\) after the ramification \(X=V^{-2}\). They have repeated leading face root \(Y/X=1\), and the decaying terms have a genuinely rank-dependent algebraic coefficient. Both principal parts are \(X\), so the theorem applies. More generally repeated leading terms and an arbitrarily long ramification in the decaying tail are harmless if the finitely many nondecaying coefficients are fixed-number-field rational functions of the rank. The finiteness theorem need not cover a principal term \(\sqrt T\,X\); the separate [geometric slab sieve](fermat-geometric-slab-graph-sieve.md) covers certain such graphs with a strong density-zero bound, not pointwise finiteness.

The assumption that every actual primitive square owner obeys one fixed graph, or that every algebraic-function principal coefficient comes from a fixed number field, is not established. The unrestricted Wieferich singleton obstruction and fixed shift dyadic case of Erdős #1102 remain open.
