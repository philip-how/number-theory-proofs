# Sparse divisors of shifted powers of two

*AI-assisted proof note, 16 December 2026. The results concern the actual integer values, not a local model. They include an elementary proof of the main sparse-divisor exclusions and do not prove fixed-shift squarefree infinitude.*

Call a family \(D\) **sparse at scale \(n\)** if each \(D\) is a sum of a fixed bounded number of signed powers of two with exponents \(O(n)\), with constants fixed before \(n\) varies. One can use coefficients in any fixed finite set of integers. This includes a bounded number of binary \(1\)-digits, or a bounded number of runs of \(1\)'s, since the run from \(a\) through \(b\) is \(2^{b+1}-2^a\). A **rational expression at scale \(n\)** means a quotient of two fixed Laurent polynomials with coefficients in \(\mathbb Z[1/2]\) evaluated at a fixed number of powers \(2^{a_i}\), \(|a_i|=O(n)\), with nonzero denominator. All these bounds and expressions are fixed before taking \(n\) large.

## Results

1. **Proper divisors of \(2^n+3\).** For each \(\epsilon>0\), all sufficiently large \(n\) have no proper positive divisor \(D\ge2^{\epsilon n}\) of \(2^n+3\) that is sparse at scale \(n\). More generally this holds for \(2^n+c\) when \(c\) is fixed and odd and some odd prime occurs in \(c\) to exact valuation one. For rational expressions the same conclusion holds if both \(D\) and \((2^n+c)/D\) are at least \(2^{\epsilon n}\). The cofactor condition is necessary for that formulation: \((2^n+c)/q\) is itself a fixed rational expression whenever a fixed \(q\) divides the sequence on infinitely many rows (using a fixed rational coefficient, or a constant denominator polynomial).
2. **Square divisors.** For every fixed odd nonzero \(c\), no \(D\ge2^{\epsilon n}\) given by a rational expression at scale \(n\) has \(D^2\mid2^n+c\) for sufficiently large \(n\). The same holds for odd moving shifts \(c=c(n)\) that are sums of a fixed bounded number of signed powers \(2^b\), with \(|b|=o(n)\), provided the values are nonzero integers.
3. **Moving trinomial and rough indices.** For \(0<m<n\) there are only finitely many affine lines in \((n,m)\), depending on the fixed bounds and \(\epsilon\), outside which \(2^n+2^m+1\) has no sparse proper divisor \(D\ge2^{\epsilon n}\). For square divisors the only possible exceptional line, even for bounded rational expressions, is \(n=2m-2\); it really does consist of squares. In particular the proper-divisor result excludes those divisors along any sequence with \(m\to\infty,\ m=o(n)\), or with \(m/n\) tending to an irrational number. Also, along any index sequence for which the least prime factor of \(n\) tends to infinity, the proper-divisor conclusion holds for every fixed odd nonzero \(c\). Thus it holds on prime indices and on products of a bounded number of growing primes. If \(n=2^s r\) for fixed \(s\) and the least prime factor of the odd part \(r\) tends to infinity, the conclusion holds for \(2^n+1\) for \(s\ne1\); for \(s=1\) it holds within each of the two coprime factors \(2^r\pm2^{(r+1)/2}+1\).

### Torus reduction

Use the outside-\(S\) form of the gcd theorem of Corvaja–Zannier and Levin, as stated in [Levin–Wang, Theorem 1.12(a) of the arXiv version](https://arxiv.org/abs/1903.03876), with \(S=\{\infty,2\}\). For two coprime rational Laurent polynomials \(F,G\), at points \(\mathbf t\) consisting of powers of two, the outside-\(S\) logarithmic gcd of the values is \(<\eta\max_i h(t_i)\) outside finitely many translates of proper algebraic subgroups, for any fixed \(\eta>0\). To apply the polynomial version, clear Laurent monomials separately without leaving any common coordinate factor. Monomials are units outside \(S\). If one Laurent polynomial is a nonzero constant or monomial, the outside-\(S\) gcd is bounded directly.

For a sparse divisor the original numerator is \(F=\sum_i a_i X_i\), with \(X_i=2^{e_i}\). For a rational expression denote numerator and denominator by \(F,H\). The target starts as \(G=Y+c\) with \(Y=2^n\), or as the indicated Laurent polynomial with additional unit coordinates when the shift moves. Restricting to a connected coset containing candidate points preserves the coefficient ring \(R=\mathbb Z[1/2]\) after choosing one candidate point as origin. In fact a connected subtorus is described by a saturated integer character lattice; extend a basis to obtain Laurent-monomial coordinates. The new coordinates and their inverse at the candidate points are products of fixed powers of two, and their exponents are bounded by \(O_T(n)\) on a fixed coset \(T\). Disconnected groups have finitely many connected components. At each use of the gcd theorem choose \(\eta\) small enough that its bound is below the required constant times \(n\). This covers the remaining large-gcd candidates by finitely many smaller-dimensional cosets. A zero-dimensional coset fixes \(Y\) and hence \(n\). Equivalently, for a finiteness assertion, choose a coset of minimum dimension containing infinitely many counterexamples and obtain a contradiction on that coset. For exceptional lines we retain the finite branching.

### Irreducibility excludes large proper divisors

On a coset with unbounded \(n\), \(Y=2^b\mathbf t^{\mathbf v}\) with nonzero integer \(\mathbf v\). In a primitive character basis \(G=2^b z^d+c\), \(d\ge1\). When some odd \(\ell\) has \(v_\ell(c)=1\), this polynomial is Eisenstein over \(\mathbb Q\) at \(\ell\), after clearing powers of two. It stays irreducible on adjoining other torus coordinates. It is primitive over \(R\), since the leading coefficient in \(z\) is a unit.

If this \(G\) divides the sparse numerator \(F\) over the rational Laurent ring, Gauss's lemma gives a Laurent quotient over \(R\). After evaluation \(G(\mathbf t)\) therefore divides the odd integer \(D=F(\mathbf t)\), impossible for a proper divisor. Hence \(F,G\) are coprime on the coset; at a candidate their outside-\(S\) gcd is at least \(\log D\ge\epsilon n\log2\). The gcd theorem and descent give result 1 for sparse sums.

For a rational expression cancel the common polynomial factors of \(F,H\) afresh on the restricted coset, using Gauss's lemma in the Laurent UFD; these factors are nonzero at the candidates where the denominator is nonzero. If \(G\nmid F\), use the coprime pair \(F,G\); the evaluated gcd contains \(D\) away from 2. If \(G\mid F\), then \(G\nmid H\) after cancellation and the evaluated gcd of \(H,G\) contains the odd cofactor \(G(\mathbf t)/D\) away from 2. To see this, use primitivity of \(G\) to write \(F=G F_1\) in the Laurent ring over \(R\), and then \(H=(G/D)F_1\) at the point. Descent now uses whichever pair applies on the fixed coset.

### Squarefreeness of the restricted polynomial suffices for \(D^2\)

On every nonconstant restriction for fixed \(c\ne0\), \(G=2^b z^d+c\) is squarefree in the rational Laurent ring because its derivative in \(z\) is a unit in that ring. For a moving shift, the character of \(Y=2^n\) cannot lie in the rational span of the characters of the coordinates \(2^{b_i}\) for the moving terms: a relation would give \(n=b+\sum_i \rho_i b_i=o(n)+O(1)\). Take a character basis for the saturated span of the shift characters, then use a primitive direction in its quotient. Thus \(G=A(\mathbf t)z^d+C(\mathbf t)\) with \(A\) a Laurent monomial times a nonzero constant, \(d>0\), and \(C\) independent of \(z\) and nonzero on candidate points. Its derivative is again a unit. This argument holds on every coset containing an unbounded sequence of these candidates.

After canceling common polynomial factors of \(F,H\), split the squarefree \(G=G_A G_B\), taking \(G_A\) to be its entire common factor with \(F\). Choose the factors over \(R\) using Gauss's lemma. Any fixed scalar content can be assigned to \(G_B\); it does not affect coprimality over \(\mathbb Q\). At each odd prime write \(f,h,a,b\) for the respective valuations of the values of \(F,H,G_A,G_B\), and \(d_0=f-h=v_p(D)\). All of \(f,h,a,b\) are nonnegative and \(f\ge a\), since the factors can be chosen so that \(G_A\mid F\) also over \(R\). If \(D^2\) divides the target then \(a+b\ge2d_0\). Consequently
\[
 \min(f,b)+\min(h,a)\ \ge\ d_0 .
\]
If \(b\ge d_0\) the first term suffices. Otherwise \(h=f-d_0\ge a-d_0\ge d_0-b\) and the first term is \(b\). Summing with weights \(\log p\), at least one of the coprime pairs \((F,G_B),(H,G_A)\) has logarithmic gcd at least \((\log D)/2\) outside \(S\), since \(D\) is odd. Their two exceptional families give the descent for result 2.

### Moving trinomials and the rough cases

If the characters of \(Y=2^n\) and \(W=2^m\) are independent on a coset, a unimodular choice gives \(W=B t^e\), \(Y=A t^a z^d\) with \(d,e>0\) and \(A,B\) powers of two. Then \(B t^e+1\) is nonconstant, squarefree, and a nonunit in \(\mathbb Q[t^{\pm1}]\). At any irreducible factor of it, \(G=A t^a z^d+B t^e+1\) is Eisenstein as a polynomial in \(z\), since its leading coefficient is a unit there. It is primitive over the Laurent ring over \(R\) in the other variables as well. The proper-divisor argument applies until a coset has dependent \(Y,W\) characters. This gives an equation \(u n+v m=w\) for fixed integers, \((u,v)\ne(0,0)\), with \(w\) fixed by the origin. Finite branching in decreasing dimensions gives only finitely many such lines. The two indicated limiting regimes eventually avoid each fixed line.


For square divisors one can continue through every rank-one image not supported on the exact-square line. In rank one write \(G=A T^r+B T^s+1\) with \(A=2^a,\ B=2^b,\ T\) a primitive coordinate. Invert the coordinate if necessary so \(r>0\); unbounded candidates with \(0<m<n\) force \(0\le s\le r\). The endpoints \(s=0,r\) are squarefree binomials. For \(0<s<r\), put \(r=gR,\ s=gS\) with \(\gcd(R,S)=1\). A repeated nonzero root forces
\[
 A T^r=\frac{S}{R-S},\qquad B T^s=-\frac{R}{R-S},
 \qquad \frac{B^R}{A^S}
 =(-1)^R\frac{R^R}{S^S(R-S)^{R-S}} .
\]
Thus \(R\) is even, and the pairwise coprime \(R,S,R-S\) must each be a power of two. This gives \(R=2,S=1\) and \(a=2b-2\), so \(n=2m-2\) on the coset. On that line,
\[
 2^n+2^m+1=(2^{m-1}+1)^2 .
\]
Off the line, the target remains squarefree on every restriction supporting unbounded candidates, so the factor-removal proof applies even in rank one.

In the rough-index case the restricted target is \(2^b z^d+c\), with the index congruent to \(b\bmod d\). If the least prime factor of \(n\) tends to infinity, \(\gcd(b,d)=1\) on any coset with infinitely many of the candidates. For a root of \(z^d=-c\,2^{-b}\), its normalized 2-adic valuation is \(-b/d\), since \(c\) is odd. Every rational monic factor would have constant term of valuation an integer, the sum of the root valuations, forcing its degree to be a multiple of \(d\). This proves irreducibility.

If \(n=2^s r\) with rough odd \(r\), no odd prime divides both \(b,d\) on a coset with infinitely many candidates. By the [Vahlen–Capelli binomial criterion](https://arxiv.org/abs/2006.07951), \(z^d+2^{-b}\) is irreducible unless \(4\mid d\) and \(b\equiv2\bmod4\). The latter case forces \(s=1\). At that color use the two coprime odd Sophie Germain factors \(2Y^2\pm2Y+1\) with \(Y=2^{(r-1)/2}\). On a coset put \(Y=2^b z^d\). The quadratic roots in \(Y\) are \((\mp1\pm i)/2\). Over \(\mathbb Q(i)\) the normalized valuation of one such root divided by \(2^b\), at the Gaussian prime \(1+i\), is \(-(2b+1)\). The congruence \(r\equiv2b+1\bmod 2d\) gives \(\gcd(2b+1,d)=1\) by roughness, so the lifted binomial has degree \(d\) over \(\mathbb Q(i)\) by the same valuation argument. Its root generates an extension containing \(\mathbb Q(i)\), hence has degree \(2d\) over \(\mathbb Q\). This proves the required irreducibility within either limb, and Gauss's lemma and the gcd argument apply there.

## Gaps around sparse binary expressions

The fixed-shift and square-divisor conclusions are stable under small moving coefficients. Let \(F_n,H_n\) have Laurent supports from fixed finite sets, coefficients in \(\mathbb Z[1/2]\) of logarithmic height \(o(n)\), and arguments \(2^{a_i(n)}\) with \(|a_i(n)|=O(n)\). Let \(c_n\ne0\) be any odd integer with \(\log|c_n|=o(n)\).

* No \(D=F_n/H_n\ge2^{\epsilon n}\) can satisfy \(D^2\mid2^n+c_n\) along an unbounded sequence.
* If an odd prime \(\ell\) is fixed and \(v_\ell(c_n)=1\), there is also no proper divisor \(D=F_n\ge2^{\epsilon n}\) along such a sequence. The same is true for \(D=F_n/H_n\) when the cofactor is also at least \(2^{\epsilon n}\).

Consequently for fixed \(\epsilon\), fixed supports and a fixed height bound on the arguments, there exists \(\delta>0\) such that these conclusions hold uniformly when all logarithmic coefficient heights and \(\log |c_n|\) are bounded by \(\delta n\), for all large \(n\). Otherwise a diagonal sequence with ratios tending to zero would contradict the statements just given. In particular an exponentially large proper divisor of \(2^n+3\) stays at distance \(>2^{\delta' n}\) from every signed sum with a fixed bounded number of powers \(2^a\), \(0\le a\ll n\), for some \(\delta'>0\): add the difference as a moving coefficient at exponent zero. This includes integers occupying a bounded number of blocks of sublinear length in their binary expansion.

To prove the moving statements, use [Grieve–Wang, Theorem 1.2](https://arxiv.org/abs/1902.09109). For coprime bounded-degree polynomials of coefficient heights \(o(\max h(t_i))\), at least one with nonzero constant term, their alternative to a small gcd gives membership in translates, of height \(o(\max h(t_i))\), of finitely many fixed proper subgroups. A fixed character of one subgroup then gives, on an infinite subsequence of powers of two, an exponent relation \(\sum_i w_i a_i(n)=o(n)\) with fixed nonzero integral vector \(w\). Dividing its coefficients by their gcd and using a unimodular basis fixes one coordinate to a power of two of exponent \(o(n)\). Remove it and repeat. Every such step leaves the coefficient heights \(o(n)\) and the argument exponents \(O(n)\). The target becomes \(G_n=2^{b(n)}z^d+c_n\) after a further fixed change of character basis, with \(b(n)=o(n)\), \(d\) fixed, and \(d>0\) since the original exponent \(n\) is unbounded. In particular \(\max_i h(t_i)\asymp n\) at every stage.

The proper-divisor proof uses the same Eisenstein argument at \(\ell\) on each stage, since \(v_\ell(c_n)=1\). For the square-divisor proof, \(G_n\) remains squarefree. Every monic factor of \(z^d+2^{-b(n)}c_n\) has coefficients of height \(O_d(|b(n)|+\log(2|c_n|))=o(n)\). Indeed the complex root moduli bound the Archimedean coefficients; the 2-adic valuations of each root are \(-b(n)/d\), bounding their denominators at 2. At all odd primes the monic factors are integral because the original is monic over \(\mathbb Z[1/2]\). Cancel the copies of these factors common to \(F_n,H_n\); division by the monic factors in the bounded-degree polynomials preserves coefficient heights \(o(n)\). To form the coprime pairs for the valuation inequality, no cancellation of the other common factors is needed. The univariate factors of the monic target have a nonzero constant term, and clearing Laurent monomials of the other polynomial does not change its odd gcd. Pass to constant-degree subsequences; a constant or Laurent monomial with coefficient of height \(o(n)\) cannot give the required odd gcd. Applying the moving theorem to a pair with large gcd thus lowers dimension. Zero dimensions would give \(n=b(n)=o(n)\), completing the contradiction.

For distance from a **single power of two** no ineffective theorem is needed. For \(0<\epsilon<1\), large \(n\), and fixed odd \(c\) with \(v_\ell(c)=1\), a proper divisor \(D\ge2^{\epsilon n}\) of \(2^n+c\) cannot satisfy \(D=2^a+u\) with \(|u|\le2^{\epsilon^2 n/32}\). Indeed \(a\ge\epsilon n-1\), \(a<n\) by properness, and in \(n=ka+r\), \(0\le r<a\), one has \(1\le k\le2/\epsilon\). For \(r\le a/2\), \(D\mid2^r(-u)^k+c\). Its magnitude is less than \(D\), so it vanishes. The \(\ell\)-valuation excludes \(k\ge2\); for \(k=1\), oddness of \(c\) forces \(r=0,u=c\), giving \(D\) equal to the whole target. For \(r>a/2\), multiply the congruence by \(2^{a-r}\) to obtain \(D\mid(-u)^{k+1}+c2^{a-r}\). Again the magnitude is less than \(D\), but vanishing contradicts the \(\ell\)-valuation because \(k+1\ge2\).

### An effective block-grid exclusion below exponential size

A resultant gives an effective version for divisors represented in a common power-of-two radix, and works when \(\log D=o(n)\). Fix an odd shift \(c\) with \(v_\ell(c)=1\) at some odd prime. Write \(m\le n\), \(n=qm+r\), \(0\le r<m\), and suppose a polynomial \(A\in\mathbb Z[T]\) has degree \(d\ge1\), coefficient bound \(M\ge1\), and \(D=A(2^m)>0\). Assume \(M\le 2^{m-2}\). Then \(D\ge2^{dm-1}\). There cannot be a proper divisor \(D\mid2^n+c\) whenever
\[
 (q+1)\left(\log_2 M+\tfrac12\log_2(d+1)\right)
       +d\log_2(1+|c|)<\tfrac12 d m-1 .
\]
Choose \(B(T)=2^r T^q+c\) when \(r\le m/2\), and \(B(T)=T^{q+1}+c2^{m-r}\) otherwise. In either case \(B(2^m)\) is the target times a power of two. Hence \(D\mid\operatorname{Res}(A,B)\) by the integral resultant identity. By Hadamard on the Sylvester rows,
\[
 |\operatorname{Res}(A,B)|
 \le \bigl(\sqrt{d+1}\,M\bigr)^{q+1}
       (1+|c|)^d 2^{dm/2} < D .
\]
Therefore the resultant is zero. Since \(B\) is Eisenstein at \(\ell\) and primitive over \(\mathbb Z[1/2]\), it divides \(A\) over that localization. Its value then forces the whole odd target to divide \(D\), a contradiction.

For example, at bounded degree and bounded coefficients this already excludes such divisors on a radix spacing \(m\) larger than a suitable constant times \(\sqrt n\). More generally it applies when the coefficients are exponentially small in \(m^2/n\), with the exact displayed condition avoiding any fixed-degree requirement. It handles two blocks separated by \(m\), or any number of short binary blocks whose starting positions lie on that grid. Arbitrarily positioned blocks are covered only by the preceding ineffective moving-coefficient result and in its exponential-size range.

## An elementary proof by division in a limiting weight

For the fixed shifts, moving-coefficient assertions, and trinomial **square** exclusion there is also a direct proof, without a Subspace Theorem input. The finite union of exact lines for **proper** trinomial divisors above can still be obtained from the torus theorem.

Start with a putative unbounded counterexample sequence and pass to limits of all argument exponents divided by \(n\), including the target exponents. The finitely generated additive subgroup of \(\mathbb R\) spanned over \(\mathbb Z\) by these limits is free; choose a basis by taking fixed integral combinations of the limits. Apply the same combinations to the actual integer exponent vectors, obtaining \(w_j(n)\). Every original exponential term is a Laurent monomial in \(Z_j=2^{w_j(n)}\), times a coefficient \(2^{o(n)}\) of height \(o(n)\). The latter exponent is integral: subtract the exact integer linear combination \(\sum k_j w_j(n)\) from the original exponent. Absorb this coefficient into the moving coefficient of the term. Combining terms of equal weight and passing to a subsequence fixes the support of each polynomial. Distinct Laurent monomials now have distinct real weights, given by their limit exponents divided by \(n\). This uses linear independence over \(\mathbb Q\) of the chosen basis. Weight zero occurs only for the identity monomial. Every expression involved has fixed finite support and coefficients of rational height \(o(n)\).

For a nonzero expression, the limit of \(n^{-1}\log_2|\cdot|\) at the points equals its largest weight and the limit of \(n^{-1}v_2(\cdot)\) equals its smallest weight. The first statement follows by strict real domination of the largest term, since a nonzero coefficient has magnitude at least \(2^{-o(n)}\). The second follows by uniqueness of the term of least 2-adic valuation for large \(n\). These facts also show that no nonzero polynomial in a fixed finite support with such coefficients can evaluate to zero for large \(n\). They continue to hold when some coefficients vanish, if applied to the surviving terms, of which there are only finitely many possible supports.

Here is the exact division step. Consider \(L,J\) of nonnegative weights with \(\sigma=\max\operatorname{wt}(L)>0\), and suppose their values satisfy \(L(\mathbf Z)\mid J(\mathbf Z)\) in the sense that the quotient of values is an integer. Cancel terms of \(J\) of weight \(\tau\ge\sigma\), in decreasing order, by subtracting a multiple of \(L\) using its largest monomial. The multiplying monomial has weight \(\tau-\sigma\ge0\); all new terms have smaller weight than \(\tau\). If \(L\) has more than one term, the decrease is at least the smallest positive difference between \(\sigma\) and the other weights of \(L\), which is fixed. If \(L\) is a monomial, cancellation generates no other terms. Thus there are only boundedly many operations and possible monomials: every branch has bounded length and each operation creates at most the fixed size of the support of \(L\). All remainder and quotient coefficients have height \(o(n)\), since the number of field operations is bounded and every nonzero divisor coefficient has height \(o(n)\). All produced monomials have nonnegative weight, with weight zero only for the identity, so they evaluate to integers for large \(n\). Clear their coefficient denominators by a positive integer of logarithmic height \(o(n)\), including those of \(L,J\) when necessary. The evaluated scaled remainder is then an integer multiple of the evaluated divisor. If nonzero its magnitude is at least \(2^{\sigma n+o(n)}\), but every possible remainder monomial has weight strictly below \(\sigma\). Thus the evaluated remainder is zero, and distinct weights imply the formal remainder is zero too. In particular \(L\) divides \(J\) in the rational Laurent ring on all sufficiently late terms of the subsequence, with a quotient of nonnegative weights and coefficients of height \(o(n)\).

For a sparse proper divisor use \(L=F,\ J=G\). Oddness gives minimum weight zero in both \(F\) and \(G\). The largest weight of \(F\) is positive. If \(G\) is irreducible, the new divisibility can therefore only make \(F\) an associate of \(G\), since a monomial of minimum and maximum weight zero cannot evaluate to an exponentially large number. The monomial relating \(F,G\) must have weight zero by their minimum weights, hence is the identity. Its coefficient is in \(\mathbb Z[1/2]\) by primitivity of \(G\) and integrality of \(F\) in the Laurent ring over \(\mathbb Z[1/2]\). Thus the whole odd \(G(\mathbf Z)\) divides the value of \(F\), a contradiction. For \(G=2^n+c_n\), the rebased binary exponent is a power of two times a nontrivial monomial; after a primitive change of character basis \(G=2^{b(n)}z^d+c_n\), and the Eisenstein argument at any fixed \(\ell\) with \(v_\ell(c_n)=1\) is unchanged. In the rough-index cases the valuation and binomial irreducibility arguments still work: \(b(n)\equiv n\bmod d\) for the fixed \(d\), so roughness gives exactly the needed coprimality. It gives the analogous congruence \(r\equiv 2b(n)+1\bmod 2d\) for the two quadratic factors.

For a rational expression \(D=F/H\) normalize \(F,H\) by their common lowest monomial: their minimum weights agree by \(v_2(D)=0\), and a weight identifies a unique monomial. Both normalized expressions then have minimum zero, and the maximum of \(F\) exceeds the maximum of \(H\) by a positive amount. If \(D^2\mid G(\mathbf Z)\), apply the division step to \(L=F^2,\ J=GH^2\). It gives formal \(F^2\mid GH^2\) in the Laurent UFD. Squarefreeness of \(G\) implies \(F\mid H\). Minimum and maximum weights are additive under products, so this is incompatible with minimum zero for both and a strictly larger maximum for \(F\). For a middle proper divisor, first divide \(G H\) by \(F\) to obtain a formal quotient \(Q\) evaluating to \(G(\mathbf Z)/D\). Its minimum is zero by oddness, and if its value is exponential its maximum is positive. Divide \(G\) by \(Q\) using the step again, obtaining formal \(Q\mid G\). The second quotient evaluates to \(D\) and also has minimum zero and positive maximum, contradicting irreducibility of \(G\).

For \(2^n+2^m+1\), the two target characters in this limit basis are independent when the limiting ratio \(m/n\) is irrational; the rank-two argument applies unchanged. Otherwise after a primitive basis change the target is \(A_n z^r+B_n z^s+1\) with \(0\le s\le r\) and powers-of-two coefficients. These coefficients can vary, but the repeated-root computation is pointwise and again requires the exact equation \(n=2m-2\). For \(m\to\infty,\ m=o(n)\) one may also get the proper-divisor conclusion directly: the shift \(2^m+1\) goes into a constant coefficient of height \(o(n)\), and is not a perfect power for large \(m\) by [Mihăilescu's theorem](https://doi.org/10.1515/crll.2004.048). The binomial criterion gives irreducibility, as the odd part of the nonleading coefficient is not any perfect power. This last appeal is unnecessary if one uses the earlier finite-line argument.

### A subexponential cutoff for arbitrary binary positions

The grid need not be given in advance. For each fixed \(K\ge2\) and fixed odd shift \(c\) with \(v_\ell(c)=1\) at an odd prime, there is an effective \(C_{K,c}\) such that no proper divisor \(D\) of \(2^n+c\) with at most \(K\) nonzero binary digits satisfies
\[
 \log_2 D\ \ge\ C_{K,c} n^{\,1-\frac1{2(K-1)}}
\]
for large \(n\). The same cutoff with \(K\) replaced by \(2K\) applies to \(K\) runs of \(1\)'s. In particular this is an exclusion in a subexponential range, not just at exponential-size primes.

Here is a uniform form of the argument. Let \(a\) be the highest exponent in the signed binary expression: for binary digits \(a=\lfloor\log_2 D\rfloor\), and for the run representation it is one larger. In either case \(\log_2 D\ge a-1\), and the lowest exponent is \(0\) because \(D\) is odd. Count the total signed terms by \(K\), and set \(Q=\lceil100 n/a\rceil\). Simultaneous Dirichlet approximation to the \(K-2\) interior ratios \(e_i/a\), with the two endpoints treated exactly, gives \(1\le t\le Q^{K-2}\) and integers \(0\le j_i\le t\) with
\[
 |t e_i/a-j_i|\le1/Q .
\]
For \(K=2\) take \(t=1\). Set \(m=\lfloor a/t\rfloor\). Provided \(t\le a/2\), \(m\ge a/(2t)\), and the discrepancies \(e_i-j_i m\) lie between \(-m/Q-1\) and \(m/Q+t+1\). Hence after multiplying by \(2^h\), \(h=\lceil m/Q+1\rceil\), the expression is \(2^hD=A(2^m)\) for an integer polynomial of degree at most \(t\) with
\[
 \log_2\|A\|_2\le \log_2 K+2m/Q+t+3.
\]
Signs and collisions between the approximated indices do not affect this norm bound.

Use the same Eisenstein \(B\) as in the block-grid argument. Since \(D\) is odd, \(D\mid\operatorname{Res}(A,B)\). The Sylvester row bound with \(q=\lfloor n/m\rfloor\) is
\[
 \log_2|\operatorname{Res}(A,B)|
 \le (q+1)(\log_2 K+2m/Q+t+3)+t\bigl(m/2+\log_2(1+|c|)\bigr)
 \le \frac{a}{2}+\frac{4n}{Q}
       +O_c\left(\frac{n t}{a}(t+\log(2K))\right)
\]
if the resultant is nonzero. Thus it is smaller than \(D\) whenever the last error is sufficiently small compared with \(a\); its vanishing then forces \(B\mid A\) over \(\mathbb Z[1/2]\), and hence \(2^n+c\mid D\). At fixed \(K\), the error condition follows from \(nQ^{2K-4}/a^2\) being sufficiently small. Since \(Q\ll n/a\), this is the stated exponent with an effective constant. For variable \(K\), the same inequality gives a logarithmic lower bound on the number of binary digits (and on the number of runs) for proper divisors \(D\ge2^{\epsilon n}\). More precisely, when \(a\ge n/(\log n)^B\) for fixed \(B>0\), a proper divisor must have at least
\[
 \left(\frac{1}{2B}-o(1)\right)\frac{\log n}{\log\log n}
\]
nonzero binary digits. Indeed taking any smaller fixed coefficient makes \(Q^{K-2}\le n^{1/2-\delta}\) for some \(\delta>0\), which makes the error \(o(a)\). For runs the same argument gives half this bound.

The use of Eisenstein can be replaced by the valuation irreducibility argument when \(n\) is prime, for **any** fixed odd \(c\ne0\). If \(B=2^r T^q+c\), the valuation slope has reduced denominator \(q\), because \(\gcd(r,q)=\gcd(n,q)=1\); for the alternative \(B=T^{q+1}+c2^{m-r}\) use \(\gcd(m-r,q+1)=\gcd(n,q+1)=1\). The same extension holds whenever the least prime factor of \(n\) exceeds \(q+1\). This condition can, for example, be guaranteed by \(a\) exceeding a suitable constant times \(n/P^-(n)^{1/(K-1)}\), where \(P^-(n)\) is the least prime factor, in addition to the cutoff above. For the true Fermat rows \(n=2^s\ge4\), \(c=1\), the transformed binomial is irreducible for every \(k\): the negative rational \(-2^{-n}\) has no odd prime-power representation, is not a square, and the Vahlen–Capelli fourth-power exception would require \(n\equiv2\bmod4\). Thus the effective proper-divisor cutoff applies to all these Fermat numbers, without a restriction on \(k\). The same criterion applies to \(n=2^s r\) with fixed \(s\ne1\) and rough odd part \(r\) when the least prime factor of \(r\) exceeds \(k\).

### An algebraic grid removes the rounding loss

One can improve the exponent for fixed \(K\) to \(1-1/K\), and the coefficient \(1/(2B)\) in the variable-digit conclusion to \(1/B\). Use the same Dirichlet choice of \(Q,t,j_i\), but retain the exact rational spacing \(m=a/t\). Let \(\alpha=2^{1/t}\), let \(E=\mathbb Q(\alpha)\) (degree \(t\)), and take \(M=\lceil a/Q\rceil\). The polynomial
\[
 A_*(T)=\sum_i\varepsilon_i\alpha^{M+t e_i-j_i a}T^{j_i}
\]
is integral over \(\mathbb Z\), since all its displayed exponents are nonnegative, and \(A_*(\alpha^a)=\alpha^M D\). In each embedding of \(E\) its row norm is at most \(K\,2^{\,2m/Q+1}\). Put \(q=\lfloor n/m\rfloor,\ r=n-qm\) and use
\[
 B(T)=\alpha^{tr}T^q+c\quad(r\le m/2),\qquad
 B(T)=T^{q+1}+c\alpha^{t(m-r)}\quad(r>m/2).
\]
These exponents of \(\alpha\) are nonnegative integers. At \(T=\alpha^a\) the value is the target times an integral power of \(\alpha\), and \(D\) divides the integral resultant in \(\mathcal O_E\). In particular if it is nonzero its norm has absolute value at least \(D^t\). Hadamard in every embedding gives
\[
 \frac{1}{t}\log_2|\operatorname{N}_{E/\mathbb Q}\operatorname{Res}(A_*,B)|
 \le \frac a2+\frac{4n}{Q}+O_c\left(\frac{nt}{a}\log(2K)\right).
\]
The term \(t^2\) from rounding the spacing is gone; there is no separate condition \(t\le a/2\) here. The norm cannot be that small if \(nQ^{K-2}\log(2K)/a^2\) is sufficiently small. For fixed \(K\), this follows from \(a\ge C_{K,c}n^{1-1/K}\).

Irreducibility after the resultant vanishes is checked over \(\mathbb Q\), not over \(E\), whose odd ramification need not be controlled. Substitute \(T=\alpha^a U\) and strip the scalar factors. The first polynomial becomes \(\sum_i\varepsilon_i2^{e_i}U^{j_i}\), and the second becomes \(2^n U^k+c\), with \(k=q\) or \(q+1\). Both now have rational coefficients. A common root gives a nonconstant common factor over \(\mathbb Q\). The second polynomial is Eisenstein at the fixed odd prime, and primitive over \(\mathbb Z[1/2]\). Evaluating the resulting divisibility at \(U=1\) gives \(2^n+c\mid D\), impossible for a proper divisor. The rough-index extension for fixed odd shifts applies as before when \(\gcd(n,k)=1\).

For \(\log_2 D\ge n/(\log n)^B\), any \(K\) smaller than \((1/B-o(1))\log n/\log\log n\) by a fixed fraction gives \(Q^{K-2}\le n^{1-\delta}\) with \(\delta>0\), so the last norm error is \(o(a)\). Equivalently the binary weight has lower limit at least \(1/B\) after division by \(\log n/\log\log n\) in this range. The bound for runs again uses twice as many signed terms.

### The same effective cutoff for square divisors at every odd shift

For any fixed odd \(c\ne0\), the algebraic-grid bounds just proved apply to \(D^2\mid2^n+c\) without the Eisenstein condition on \(c\) and without any primality condition on \(D\). This includes large sparse Wieferich witnesses in the direct \(2^n+1\) and \(2^n-1\) branches.

Keep the same construction. If the first choice of \(B\) was used, reverse both polynomials and divide the reversed \(B\) by \(c\) to make it monic, evaluating now at \(\alpha^{-a}\). If the second was used, leave both polynomials as they are, evaluating at \(\alpha^a\). Denote the two polynomials after this step by \(F,B_0\), and their evaluation point by \(T_0\). The squarefree binomial \(B_0\) is monic. At every prime ideal over an odd prime dividing \(D\), the values of \(F\) and \(B_0\) equal, respectively, \(D\) and \(2^n+c\) times local units: the scalars only involve \(2\) and \(c\), and \(\gcd(D,2c)=1\).

Let \(J\) be the monic polynomial gcd of \(F,B_0\) over \(E\), and \(C=B_0/J\). Then \(F,C\) are coprime since \(B_0\) is squarefree. Both \(J\) and \(F/J\) have integral coefficients locally away from primes over \(c\), by monic division and integrality of the roots of \(B_0\) there. Thus at any prime ideal over \(p\mid D\),
\[
 v(J(T_0))\le v(F(T_0))=v(D),\qquad
 v(C(T_0))\ge 2v(D)-v(J(T_0))\ge v(D).
\]
It follows that \(R=\operatorname{Res}(F,C)\ne0\) has valuation at least \(v(D)\) there. For complex embeddings, the root product gives
\[
 |R|\le \|F\|_1^{\deg C}\, M(C)^{\deg F},\qquad
 M(C)\le M(B_0)\le (1+|c|)\,2^{m/2},
\]
where \(M\) is the Mahler measure, meaning the product of \(\max(1,|z|)\) over roots for a monic polynomial. This has the same bound as for the full resultant. At finite places \(F\) is integral and Gauss norm multiplicativity for the two monic factors gives \(\|C\|_v\le\|B_0\|_v\le\max(1,|c|_v^{-1})\). The local root product therefore implies \(c^{\deg F}R\in\mathcal O_E\). This scalar is coprime to \(D\), so the nonzero norm of \(c^{\deg F}R\) has magnitude at least \(D^t\), whereas the additional normalized Archimedean cost is only \(O_c(t)\). The same upper bound as before contradicts this. In particular for fixed \(K\), actual square witnesses with at most \(K\) bits (or a bounded number of runs) are excluded at the stated \(n^{1-1/K}\) logarithmic scale.

### Sparse quotients at the subexponential scale

The algebraic grid also gives an effective square-divisor exclusion for ratios of sparse integers. Suppose \(D=N_0/M_0>1\) is an odd integer, both numerator and denominator are positive signed binary sums with exponents \(O(n)\), with at most \(L\) distinct bit positions in their union. In each sum take distinct exponents with coefficients \(\pm1\). Then, for fixed \(L,c\) and the exponent bound,
\[
 D^2\mid2^n+c\quad\Longrightarrow\quad
 \log_2 D < C n^{\,1-1/(L+1)}
\]
for large \(n\), for an effective \(C\). Both numerator and denominator may be much larger than \(D\).

Their least exponents agree by oddness of \(D\); normalize both so that the bottom exponent is \(0\), and let \(a\) be their common maximum position across the two supports. Thus \(a\ge\log_2 D-O_L(1)\). Use the algebraic grid above, approximating the \(L-2\) interior ratios **and \(n/a\)** simultaneously. This gives \(t\ll Q^{L-1}\) with \(\operatorname{dist}(t n/a,\mathbb Z)\le1/Q\). One may require \(m=a/t\le n\) by performing approximation at parameter \(TQ\) and then multiplying \(t\) and the chosen integers by a fixed \(T\) greater than the bound on \(a/n\). The grid numerator and denominator polynomials \(A_N,A_M\) are integral with coefficient \(1\)-norm at each embedding at most \(L2^{2m/Q+1}\). The forward or reciprocal monic binomial \(B\), as above, now has \(\log_2 M(B)\le m/Q+O_c(1)\), by the added approximation. In the reciprocal case reverse both numerator and denominator using the same padded degree \(t\), preserving their evaluation ratio at \(T_0\).

Let \(J\) be the monic product of the common copies of irreducible factors of \(B\) in \(A_N,A_M\). Put \(F_0=A_N/J,\ H_0=A_M/J\). Partition the squarefree \(B=B_A B_B\), where \(B_A\) consists of all factors dividing \(F_0\). The product
\[
 R=\operatorname{Res}(F_0,B_B)\operatorname{Res}(H_0,B_A)
\]
is nonzero. At primes over any \(p\mid D\), the valuation inequality in the earlier squarefree-polynomial argument applies to these evaluations: both are integral there, their ratio is \(D\), and \(B(T_0)\) contains \(D^2\) up to a local unit. Thus \(R\) contains \(D\) at those places. At finite places, \(F_0,H_0\) have Gauss norm at most one by monicity of \(J\) and integrality of the original polynomials. The two root-product bounds, and multiplicativity of Gauss norm for \(B_A B_B=B\), show that the denominator of the rational norm of \(R\) divides \(|c|^{t[E:\mathbb Q]}\).

For an archimedean embedding and a root \(\beta\) of either block, let \(j_\beta\) be its multiplicity in \(J\). The appropriate original polynomial \(A_N\) or \(A_M\) has exactly that multiplicity at \(\beta\) by the coprimality of the resultant pair. Evaluate its quotient by \(J\) at \(\beta\) as the divided derivative of order \(j_\beta\) divided by
\(\prod_{\gamma\ne\beta}(\beta-\gamma)^{j_\gamma}\).
The product of these nonzero denominators over the roots of \(B\) belongs to \(E\). It is integral if the forward binomial is used. In the reciprocal case all roots at a prime over \(c\) have absolute value \(|c|_v^{-1/\deg B}\), so its norm denominator divides \(|c|^{t[E:\mathbb Q]}\) as well: there are at most \((\deg B)(\deg J)\) differences, counted with multiplicity. Its archimedean norm is thus at least \(|c|^{-t[E:\mathbb Q]}\). On the numerator side each divided derivative at an embedding has bound
\[
 \binom{t}{j_\beta}\|A_{\rm original}\|_1
        \max(1,|\beta|)^t .
\]
As \(\sum_\beta j_\beta=\deg J\le t\), the binomial factors cost at most \(t\log_2(2t)\) averaged over embeddings. Combining these bounds gives
\[
 \log_2 D\ll_c
 \frac{n+a}{Q}+\frac{nt\log(2L)}{a}+t\log(2t).
\]
Choose \(Q\) a sufficiently large constant times \(n/\log_2 D\), rounded up. Then the first term is a small fraction of \(\log_2 D\). The other terms, with \(t\ll Q^{L-1}\) and \(a\ge\log_2 D-O_L(1)\), contradict the displayed inequality when \(\log_2 D\ge C n^{1-1/(L+1)}\) with \(C\) sufficiently large. This cutoff requires only a sparse numerator and denominator, not a sparse expansion of their quotient.

For the effective square-divisor bound, the dependence on the odd shift can also be tracked directly. The averaged log bound has additional cost \(O(t\log(2|c|))\), with an absolute constant, from the binomial and the possible reciprocal denominators. Thus for fixed \(K\) the \(n^{1-1/K}\) cutoff also holds uniformly for moving odd shifts with \(\log(2|c|)\le C_0 n^{1/K}\), adjusting the cutoff constant in terms of \(C_0,K\). The odd local argument remains valid since a divisor of \(2^n+c\) is always coprime to \(c\) away from 2.

## Scope

The algebraic-grid bounds are effective and exclude certain subexponential as well as exponential square witnesses of bounded binary complexity. Some of the more flexible coefficient and support statements above are given only asymptotically. None of these arguments rules out a generic square divisor or settles either fixed-shift squarefreeness question. A related minimal-coset use of the same gcd theorem for a different sparse-multiple problem appears in [this Collatz note](https://rstation.ai/r/collatz/posts/37).


## Complexity of the complementary quotient at intermediate ordinary squares

There is a different restriction for an actual intermediate ordinary square. Fix \(C>1\) and a nonzero integer \(c\). If \(n<p\le n^C\) is an ordinary prime and \(p^2\mid2^n+c\), write \(Q=(2^n+c)/p^2\) and pad its binary representation to length \(n\). Then, for all large \(n\), it has a prefix of length \(n-O_C(\log n)\) in which **all** length-\(\lceil\log_2(p^2)\rceil\) blocks are distinct. Both digits occur with positive linear frequency in \(Q\): for every fixed \(0<\vartheta<1/2\) with binary entropy \(H_2(\vartheta)<1/(2C)\), there are at least \((\vartheta-o(1))n\) ones and at least \((\vartheta-o(1))n\) zeros. Any binary concatenation grammar for the padded representation requires \(\gg_C n/\log n\) concatenation rules.

More generally, the block assertion holds with \(p^2\) replaced by any odd divisor \(M>|c|\) of \(2^n+c\) with \(M\ge3\) and \(\operatorname{ord}_M(2)>n\), as long as the indicated prefix is long enough. Take \(L=\lceil\log_2M\rceil\). The first \(n\) binary digits of \(1/M\) represent \(\lfloor 2^n/M\rfloor\), padded at the beginning. The running remainders \(2^j\bmod M\), \(0\le j<n\), are distinct. A block of length \(\ell\) beginning at the remainder \(r\) has integer value \(\lfloor 2^\ell r/M\rfloor\); thus any one such block can occur at most \(\lceil M/2^\ell\rceil\) times for \(1\le\ell\le L\). In particular the length-\(L\) words do not repeat. Neither a block of \(L\) zeros nor a block of \(L\) ones is possible in this fractional expansion, since \(0<r<M<2^L\). The actual quotient is the floor above when \(c<0\), and the floor plus one when \(c>0\); in the latter case only a trailing run of ones and the preceding bit can change, altogether at most \(L\) bits. This proves the prefix claim. The hypothesis holds for \(M=p^2\) in the ordinary range, because its order modulo \(p^2\) equals \(p\operatorname{ord}_p(2)\).

To get the digit frequencies, note that \(L\le2C\log_2 n+1\), and the number of length-\(L\) words of weight at most \(\vartheta L\) is at most \(2^{H_2(\vartheta)L}=o(n)\). Therefore all but \(o(n)\) prefix windows have at least \(\vartheta L\) ones; each digit is counted in at most \(L\) windows. Apply the same argument to zeros. For the grammar assertion, a binary concatenation grammar starts with terminal bits and makes each new string by concatenating two previously constructed strings. Each length-\(L\) word in the final output crosses the join of some rule: take an occurrence and descend into a child of the parse tree whenever that child contains it in full. Each rule has at most \(L-1\) different length-\(L\) words crossing its join. The distinct prefix windows hence force \(\gg n/L\) rules. These are necessary conditions on actual complementary quotients, not an exclusion of arbitrary intermediate square divisors.


### Quantitative word frequencies when the order is in an intermediate band

In the setting \(n<p\) and \(M=p^2\) above, let \(d=\operatorname{ord}_p(2)\) and fix \(\epsilon>0\). Suppose \(p^{1/2+\epsilon}\le d\le n p^{-\epsilon}\). Then **every** binary word of length \(\ell\le(\epsilon/2)\log_2 p\) occurs in the padded representation of \(Q\) with frequency \((1+o(1))\,2^{-\ell}\), uniformly in that length range and word. This is a necessary property of these square cofactors, not an assertion that a witness in this order band exists.

For the fractional expansion of \(1/p^2\), consider the \(n\) points \(2^j/p^2\bmod1\), \(0\le j<n\). Write \(2^d=1+pw\bmod p^2\), with \(p\nmid w\) by ordinariness. For \(j=r+kd\) the inner exponential sum at frequency \(h\), \(1\le h<p\), is a geometric progression with successive multiplier \(e(hw2^r/p)\). Its modulus is at most
\[
 \min\left(K+1,\frac1{2\|hw2^r/p\|}\right),\qquad K=\lfloor n/d\rfloor,
\]
where \(\|x\|\) is distance to the nearest integer. As \(r\) runs over a full period \(d\), the residues \(hw2^r\bmod p\) form a coset of a subgroup. Its count in any interval of \(u\) consecutive residues is \(du/p+O(\sqrt p\log p)\): character orthogonality gives an additive Fourier coefficient bound \(\sqrt p\) at every nonzero frequency, by the ordinary Gauss sum bound, and an interval has Fourier coefficient \(1\)-norm \(O(\log p)\) under normalized transform. Split the distances to the nearest multiple into dyadic bands beginning at size \(p/K\). Summing the geometric-progression estimate thus gives
\[
 \left|\sum_{j<n}e(h2^j/p^2)\right|\ll d\log(2K)+K\sqrt p\log p
 \qquad (1\le h<p).
\]
Erdős–Turán with cutoff \(p-1\) bounds the interval discrepancy by \(O(p^{-\epsilon}\log^2p)\), using \(K\gg p^\epsilon\). A word of length \(\ell\) corresponds to a dyadic interval of length \(2^{-\ell}\); their frequencies hence have a uniform relative error \(o(1)\) for the stated \(\ell\). Passing from these \(n\) orbit starts to the padded quotient changes only \(O(\ell+\log p)\) of the windows by the carry argument above. This change is negligible compared with \(n2^{-\ell}\).
