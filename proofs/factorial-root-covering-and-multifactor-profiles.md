# Root-covering obstruction and near-balanced multi-factor profiles of actual factorial translates

*AI-assisted proof note, 23 December 2026. The small-degree unconditional result uses the classical effective least-prime Chebotarev theorem. The larger quantitative ranges explicitly use the independently checked all-number-field Dedekind ERH. Neither assertion excludes unrestricted isolated prime-square owners of a fixed factorial translate.*

## 1. A uniform root-covering obstruction without a Galois-closure degree loss

Let \(P\in\mathbb Z[X]\) be irreducible over \(\mathbb Q\), of degree \(d\ge2\), and put \(H=\|P\|_1\), the sum of absolute coefficient magnitudes. Both \(d,H\) may vary with a parameter \(X\to\infty\). Take a fixed nonnegative smooth function \(w\), not identically zero, supported in \((1/2,1)\), and let \(W=\int_0^\infty w(t)\,dt>0\). Let \(B_0\) be the product of distinct primes dividing the leading coefficient times \(\operatorname{disc}(P)\), and let \(\rho(q)\) be the number of roots of \(P\) modulo the rational prime \(q\nmid B_0\).

The external analytic input used here is the all-number-field Dedekind extended Riemann hypothesis at the pinned OpenAI math commit identified in the [independent verification report by Andrew Sutherland](https://math.mit.edu/~drew/erh/) (verified theorem OAI.NumberTheory.ERH.extended_riemann_hypothesis at commit 0a7d702ba75d). Our applications below are deductions from that named input; they are not independently Lean-formalized.

**Theorem.** Under this Dedekind ERH input, uniformly in \(P\),
\[
 \sum_{\substack{q\nmid B_0\\\rho(q)=0}}
       w(q/X)\log q
 \ \ge\ \frac{WX}{d}
       -O_w\left((\sqrt X\,d+d^2)\log(2dH)\right). \tag{1}
\]
In particular, along any family with
\[
                    d^2\log(2dH)=o(\sqrt X),       \tag{2}
\]
there is a prime \(q\in(X/2,X)\) at which \(P\) has no root. A fortiori no value \(P(Y)\) at an integer \(Y\) is divisible by every prime in that interval.

If \(F=n!/|c|\) for a fixed nonzero integer \(c\) and sufficiently large \(n\), the same theorem with \(X=n\) shows that \(F\) cannot be the absolute norm of an **algebraic integer** in the field defined by such a \(P\). Indeed at an unramified no-root prime \(q\in(n/2,n)\), all prime ideals have residue degree at least two, whereas \(v_q(F)=1\). The qualification algebraic integer matters: valuations of a fractional element may be negative, so absence of residue degree one need not exclude arbitrary rational norms in degree greater than two.

### 1.1. Integral discriminant lattices for nonmonic polynomials

Write \(P(T)=a_0T^d+a_1T^{d-1}+\cdots+a_d\), \(a_0\ne0\), and \(\alpha\) for a root. In \(K=\mathbb Q(\alpha)\) the elements
\[
 \zeta_0=1,\qquad
 \zeta_i=a_0\alpha^i+a_1\alpha^{i-1}+\cdots+a_{i-1}\alpha
                   \quad(1\le i<d)
\]
are algebraic integers even if \(P\) is not monic. At a finite place with \(v(\alpha)\ge0\), this is immediate. Otherwise, dividing \(P(\alpha)=0\) by \(\alpha^{d-i}\) expresses \(\zeta_i\) as \(-a_i-a_{i+1}\alpha^{-1}-\cdots-a_d\alpha^{i-d}\), an integral expression at that place. An irreducible polynomial of degree greater than one has no zero root. Thus the \(\zeta_i\) give a full integral lattice \(\mathcal L\) in \(K\). We only need a lattice, not a proof of closure under multiplication.

Its trace discriminant is exactly \(\operatorname{disc}(P)\): the triangular change from the powers basis has diagonal entries \(1,a_0,\ldots,a_0\), yielding the factor \(a_0^{2d-2}\) of the ordinary polynomial discriminant. In particular \(|d_K|\le|\operatorname{disc}(P)|\), for the field discriminant \(d_K\). Hadamard's inequality applied to the complex-root Vandermonde rows gives
\[
 |\operatorname{disc}(P)|
     \le d^d\,\mathcal M(P)^{2d-2}
     \le d^d H^{2d-2}, \tag{3}
\]
where \(\mathcal M(P)=|a_0|\prod_{\alpha'}\max(1,|\alpha'|)\) is the Mahler measure. The last inequality follows by the mean-value identity for \(\log|e^{it}-\alpha'|\) and \(|P(e^{it})|\le H\).

### 1.2. Pair fields and the exact tensor discriminant

The finite étale algebra \(K\otimes_{\mathbb Q}K\) is a product of number fields indexed by Galois orbits of ordered pairs of complex roots of \(P\). To see this, its embeddings into a splitting field are labelled by two independent embeddings of \(K\), and descent of the product of these copies of the splitting field takes one field factor per orbit. The diagonal pair orbit gives one copy of \(K\); the off-diagonal orbits give fields \(K_1,\ldots,K_b\), where \(b\ge1\) and
\[
 \sum_{j=1}^b [K_j:\mathbb Q]=d(d-1). \tag{4}
\]
The tensor products of the integral basis elements of \(\mathcal L\) give a full integral lattice of the product algebra: in each field factor their images are products of algebraic integers. Its trace Gram matrix is the Kronecker product of the two trace Gram matrices of \(\mathcal L\), so its absolute discriminant is \(|\operatorname{disc}(P)|^{2d}\). The discriminant of the maximal product of integer rings divides that of this lattice (the quotient is the square of the index). Therefore
\[
 \sum_{j=1}^b\log|d_{K_j}|\le2d\log|\operatorname{disc}(P)|. \tag{5}
\]
This is why a factor of the order of \(d!\) in the splitting-field degree is unnecessary for (1).

### 1.3. Smoothed first and second root moments

We use the standard smoothed prime-ideal explicit formula under the named Dedekind ERH, in the uniform form
\[
 \sum_{\mathfrak q\text{ prime in }E}w(N\mathfrak q/X)\log N\mathfrak q
      =WX+O_w\!\left(\sqrt X\,(\log|d_E|+[E:\mathbb Q])\right).
 \tag{6}
\]
Here \(E\) is any number field. For precision on uniformity: in the explicit formula for the sum over prime-ideal powers, the pole at one contributes \(WX\), and the rapidly decreasing Mellin transform of \(w\) weights the critical-line zeros by \(O_w(\sqrt X)\) times a rapidly decreasing function of their ordinates. The uniform zero count in unit-height bands is \(O(\log|d_E|+[E:\mathbb Q]\log(3+|t|))\), so the absolute sum of all zero terms has the indicated bound; the trivial-zero and archimedean terms are smaller. Prime powers can be removed at cost \(O_w([E:\mathbb Q]\sqrt X)\): over a rational prime the sum of residue degrees is at most the field degree, and \(\sum_{j\ge2}\vartheta(X^{1/j})=O(\sqrt X)\). The same argument allows only degree-one prime ideals to be retained, with this error. This is the smoothed prime-ideal estimate used in the earlier [factorial residue-density note](factorial-residues-density-one.md), now with the exact integral discriminant sum (5).

For \(q\nmid B_0\), Dedekind factorization identifies \(\rho(q)\) with the number of degree-one prime ideals of \(K\) above \(q\). For the off-diagonal pair fields their degree-one counts sum to \(\rho(q)(\rho(q)-1)\), by the fixed ordered-pair action of Frobenius. At those primes the roots of \(P\) reduce distinctly; excluding the leading coefficient primes also handles the nonmonic case. At the excluded primes the total degree-one count is at most the degree of the field or product algebra, and \(\sum_{q\mid B_0}\log q\le\log|a_0\operatorname{disc}(P)|\).

Set \(U=\log(2dH)\). Denote by \(S_0,S_1,S_2\) the sums over \(q\nmid B_0\) of \(w(q/X)\log q\), of \(\rho(q)\) times that weight, and of \(\rho(q)(\rho(q)-1)\) times that weight, respectively. Equations (3)--(6) (including \(E=\mathbb Q\) for \(S_0\)) give
\[
 \begin{split}
 S_0&=WX+O_w(\sqrt X+dU),\\
 S_1&=WX+O_w(\sqrt X\,dU+d^2U),\\
 S_2&=b WX+O_w(\sqrt X\,d^2U+d^3U).
 \end{split} \tag{7}
\]
The terms not multiplied by \(\sqrt X\) allow all bad primes in the relevant sum, and are independent of the sizes of the roots as real numbers.

For each integer \(0\le \rho\le d\),
\(\rho(\rho-1)\le d(\rho-1+\mathbf 1_{\rho=0})\).
Summing and rearranging gives the no-root weight at least \(S_2/d-(S_1-S_0)\). Since \(b\ge1\), (7) proves (1). Under (2), the error is \(o(X/d)\). This proves the claimed root and integral-norm obstruction.

## 2. Near-balanced factorizations of the actual normalized factorial translate

Fix \(c\ne0\), write \(F=n!/|c|\), \(s=\operatorname{sgn}(c)\), and \(S=F+s\). We always take \(n\) sufficiently large depending on \(c\), so \(F\) is integral and divisible by every rational prime at most \(n\). In addition \(F\) is not square, since any prime \(q\in(n/2,n]\) not dividing the fixed \(c\) has valuation one in \(F\). Suppose there is an exact positive integer factorization
\[
 S=\prod_{i=1}^r x_i,\qquad r\ge2.
 \tag{8}
\]
Let \(M=r-\#\{x_1,\ldots,x_r\}\) be the excess of multiplicities over distinct values, and \(H_0=\max_i x_i-\min_i x_i\) its span.

**Corollary.** Assume \(M<r/3\), or \(r=3,M=1\). There is no such factorization at sufficiently large \(n\) in the following ranges:
* Under the named checked Dedekind ERH,
\[
                     r^3\log(H_0+2)=o(\sqrt n).      \tag{9}
\]
In particular all distinct factors are covered, with fixed \(r\) and \(\log(H_0+2)=o(\sqrt n)\), or with polynomially bounded span and \(2\le r\le n^{1/6-\epsilon}\) for any fixed \(\epsilon>0\). Here \(r\) is allowed to grow.
* For fixed \(r\) there is an explicit unconditional moving-span result: for example \(H_0\le n^{\delta_r}\), where
\[
           \delta_r=\frac{1}{620(2r^r+r!)r(r-1)}.     \tag{10}
\]
In particular, every fixed bounded span is unconditionally excluded.

If an actual exterior prime power \(p^e\), \(e\ge2\), divides \(S\), these restrictions apply to every such factorization of its exact product with the cofactor. In particular \(p\) can be included \(e\) times as a repeated factor, together with other distinct factors from the cofactor, provided \(r>3(e-1)\) and no further repetitions. The special cubic profile \((p,p,Q)\), \(S=p^2Q\), is covered when \(p\ne Q\) and satisfies the displayed span restriction. This is an actual singleton restriction in a specified near-balanced profile, not an assertion that all owners admit such factorizations.

### 2.1. An elementary irreducibility criterion with duplicate factors

Set \(m=\min_i x_i\), \(a_i=x_i-m\in[0,H_0]\), \(\sigma=(-1)^r s\), and
\[
 B(T)=\prod_{i=1}^r(T-a_i),\qquad
 P(T)=B(T)-\sigma .
\]
The exact identity is
\[
                  P(-m)=(-1)^r F.                  \tag{11}
\]
We prove irreducibility in the claimed cases, apart from one cubic exception handled below.

If \(P\) were reducible, choose a nonconstant monic factor \(g\in\mathbb Z[T]\) of degree \(j\le r/2\). At each distinct \(a_i\), both factors of \(P\) have integer values multiplying to \(-\sigma=\pm1\), so \(g(a_i)=\pm1\). Write \(R(T)=\prod_{a\text{ distinct}}(T-a)\). Then \(R\mid g^2-1\); write \(g^2-1=RE\) and \(B=RD\) with \(D,E\) monic integral polynomials. Their degrees satisfy
\[
 \deg D=M,\qquad \deg E=2j-r+M\le M.
\]
The identity
\[
 E P=(g^2-1)D-\sigma E
\]
shows that \(g\mid D+\sigma E\). If \(j>M\), a polynomial of degree at most \(M\) divisible by \(g\) is either zero or impossible. Its vanishing, by monicity, forces \(D=E,\sigma=-1\); then \(P=B+1=g^2\). The degree \(r\) is even and (11) makes \(F\) a square, which it is not. Otherwise \(j\le M\), and \(\deg R\le2j\) yields \(r-M\le2M\), contradicting \(M<r/3\). This includes both signed choices of \(s\).

For \(r=3,M=1\), write \(B(T)=(T-a)^2(T-b)\), \(a\ne b\). A reducible monic cubic has an integral root \(t\), requiring \((t-a)^2(t-b)=\sigma\). Thus \(t-b=\sigma,\ t-a=\pm1\), and the distinctness of \(a,b\) forces \(t-a=-\sigma,\ b=a-2\sigma\). With \(Y=T-a\),
\[
 P(T)=(Y+\sigma)(Y^2+\sigma Y-1).
\]
At \(T=-m\), the repeated factor is \(x=m+a\), and (11) reads
\[
                    F=(x-\sigma)(x^2-\sigma x-1).  \tag{12}
\]
The quadratic has discriminant five. Every prime \(q\ne2,5\) with \((5/q)=-1\) must therefore contribute its entire valuation of \(F\) to \(x-\sigma\), because the quadratic factor has no root modulo \(q\). The prime number theorem in the two nonresidue classes modulo five, and Legendre's formula, give
\[
 \sum_{\substack{q\le n\\(5/q)=-1}}v_q(F)\log q
    =\left(\tfrac12+o(1)\right)n\log n.
\]
Indeed the term \(\lfloor n/q\rfloor\) contributes \(n\sum(\log q)/q+O(n)\) in the indicated classes, and the prime-power terms \(q^j,\ j\ge2\) contribute \(O(n)\), as does the fixed normalization trivially. On the other hand, (12) implies \(\log|x-\sigma|=(1/3+o(1))\log F\). This contradicts the required prime mass, unconditionally. The cubic is consequently irreducible at all sufficiently large actual rows.

### 2.2. Application of the root obstruction

The coefficient norm of \(P\) satisfies
\[
 \|P\|_1\le (H_0+1)^r+1,\qquad
 \log(2r\|P\|_1)=O(r\log(H_0+2)).
\]
Under (9) this meets (2) with \(d=r\), \(X=n\). But (11) supplies a root modulo every prime at most \(n\), a contradiction.

For completeness, the unconditional bound (10) follows from the least-prime Chebotarev argument in Section 4 below. The roots of \(P\) have modulus at most \(H_0+1\), since any root at distance greater than one from every integer \(a_i\) would make \(|B(T)|>1\). Hence \(|\operatorname{disc}(P)|\le(2H_0+2)^{r(r-1)}\). The splitting field and the auxiliary ramification field of Section 4 have logarithmic discriminant at most
\[
  (2r^r+r!)\,r(r-1)\log(2H_0+2)+O_r(1).
\]
An irreducible polynomial's transitive Galois action has a derangement: by the orbit counting lemma its average number of fixed points is one, whereas the identity has more than one, so some element has zero. Using the explicit unconditional exponent 310 of Kadiri and Wong, this gives a prime \(q\le n^{1/2+o(1)}<n\) with no root of \(P\) when (10) holds. This again contradicts (11). No assumption about effective or ineffective exceptional zeros in varying fields is needed in this fixed-\(r\) unconditional range.

## 3. Actual exterior prime-power cofactors on polynomial images

Let \(p>n\) be an actual prime with \(p^e\mid n!+c\), \(e\ge1\) (the exponent need not be exact). Suppose the true quotient has a polynomial representation
\[
              \frac{n!+c}{p^e}=\frac{A(Y)}{J},
 \tag{13}
\]
where \(Y\in\mathbb Z\), \(A(T)=a_dT^d+\cdots+a_0\in\mathbb Z[T]\), \(d\ge2\), \(J>0\) is integral, and \(p\nmid J a_d\). Fix \(c\ne0\); thus \(p\nmid c\) for large \(n\). Write \(H_1=p^e\|A\|_1+|c|J\).

**Power-scale coprime-degree exclusion.** Under the named Dedekind ERH, if
\[
 \gcd(d,e)=1,\qquad d^2\log(2dH_1)=o(\sqrt n),
 \tag{14}
\]
there is no representation (13). In particular for an actual square divisor \(p^2\), an odd degree \(d\le n^{1/4-\epsilon}\), polynomially bounded \(p,J\) and coefficient heights, and leading coefficient prime to \(p\), are excluded. This degree scale is much larger than fixed-degree and slowly growing-degree exclusions in the earlier [checked-abc polynomial profiles](factorial-polynomial-cofactor-exclusions.md); those earlier results cover additional heights and degrees without the coprimality condition.

To prove this, put \(P(T)=p^e A(T)-cJ\). Its constant term is a \(p\)-unit; its nonconstant coefficients are divisible by \(p^e\) and its leading coefficient has valuation exactly \(e\). For any root \(\alpha\) in a \(p\)-adic algebraic closure, \(v_p(\alpha)\ge0\) would make the constant term the unique term of smallest valuation, impossible. Thus \(v_p(\alpha)<0\); among the nonconstant terms the leading term is uniquely of smallest valuation. Cancellation with the constant term forces
\[
                          v_p(\alpha)=-e/d.       \tag{15}
\]
Any nonconstant factor over \(\mathbb Q_p\) has the product of its roots in \(\mathbb Q_p^\times\), so its degree must be a multiple of \(d/\gcd(d,e)\). If the latter equals \(d\), \(P\) is irreducible over \(\mathbb Q_p\), hence over \(\mathbb Q\). Now \(P(Y)=Jn!\) supplies a root modulo every \(q\le n\), whereas (14) permits the root moment theorem, contradiction.

**Further growing-degree range without coprimality.** Retain the same coefficient and leading-unit assumptions but suppose only \(d\nmid e\) and \(p>d\). Then the splitting field of the squarefree part of \(P\) has a Galois derangement on its roots, even if \(P\) is reducible. In fact the local splitting extension at \(p\) has degree dividing \(d!\), hence is tame since \(p>d\); its inertia group is cyclic. Every root has the nonintegral valuation (15) because \(d\nmid e\). It cannot belong to the inertia-fixed unramified local field, whose valuations are integral. Consequently a generator of the inertia group fixes no root. It lies in the global Galois group as a simultaneous derangement on all roots.

The least-prime bound in Section 4 below now excludes (13) under the named ERH whenever
\[
                       d^{d+1}\log(2dH_1)=o(\sqrt n).
 \tag{16}
\]
For an actual square divisor \(p^2\), fixed polynomial bounds on \(p,J,\|A\|_1\), and a leading coefficient prime to \(p\), this covers **all** degrees \(3\le d\le(1/2-\epsilon)\log n/\log\log n\), both even and odd. The sharper power-scale range (14) still applies to odd degrees. No assertion is made from the inertia argument when \(d\mid e\), as those root valuations are integral.

These exclusions use the true equality (13) with the actual factorial quotient. They do not show that its arbitrary integer value can be represented by such a polynomial of the indicated degree and low height.

## 4. Explicit least derangement prime for general squarefree root sets

Here is a self-contained discriminant reduction for the two applications of least-prime Chebotarev. Let \(P\) be any nonconstant integer polynomial of degree \(d\ge2\), with \(\|P\|_1=H\), whose distinct complex roots admit a derangement in its splitting-field Galois group. If necessary discard multiplicities and the content: let \(P^\flat\) be the product of the distinct primitive irreducible factors, with degree \(r\le d\) and nonzero discriminant. Multiplicativity of Mahler measure and the fact that a nonzero integer polynomial has Mahler measure at least one imply \(\mathcal M(P^\flat)\le\mathcal M(P)\le H\). The integral lattice of Section 1.1 works in the finite étale algebra \(\mathbb Q[T]/P^\flat\), even for reducible \(P^\flat\): for each integral basis candidate \(\zeta_i\) use the same two finite-valuation expressions at every root (if a root is zero only the first is needed). Its discriminant is \(\operatorname{disc}(P^\flat)\). Thus (3) gives \(\log|\operatorname{disc}(P^\flat)|=O(d\log(2dH))\).

Take the tensor of \(r\) copies of this lattice. The étale algebra of that tensor decomposes into fields indexed by Galois orbits of \(r\)-tuples of roots. The ordered tuple of all distinct roots has trivial stabilizer and gives the splitting field \(L_0\) as a field factor. The integral tensor lattice has discriminant \(\operatorname{disc}(P^\flat)^{r^r}\): for a rank-\(r\) trace matrix its \(r\)-fold Kronecker product has this determinant exponent. Therefore
\[
 |d_{L_0}|\le|\operatorname{disc}(P^\flat)|^{r^r},
 \qquad [L_0:\mathbb Q]\le r!. \tag{17}
\]

Some rational primes unramified in \(L_0\) could still be bad for reducing the original polynomial. Let \(B_1\) be the absolute product of the content of \(P\), the leading coefficient of \(P^\flat\), and \(\operatorname{disc}(P^\flat)\). Put \(D_{\rm bad}=2\prod_{q\mid B_1,\,q\ \rm odd}q\), so \(\mathbb Q(\sqrt{D_{\rm bad}})\) ramifies at every such bad prime (and at two). Enlarge to \(L=L_0\mathbb Q(\sqrt{D_{\rm bad}})\), still Galois, of degree at most \(2r!\). Its discriminant is bounded by the discriminant of the tensor of the two integer rings, even if the two fields intersect, since the compositum is a factor of the tensor algebra. As the quadratic discriminant is at most \(8 B_1\),
\[
 \log|d_L|\le 2r^r\log|\operatorname{disc}(P^\flat)|
                         +r!\log(8B_1)
             =O(d^{d+1}\log(2dH)).                 \tag{18}
\]
Every prime unramified in \(L\) avoids \(B_1\), so the root test at that prime is unaffected by index primes, leading coefficients, multiplicities or content. Choose any lift to \(\operatorname{Gal}(L/\mathbb Q)\) of the derangement in \(\operatorname{Gal}(L_0/\mathbb Q)\); restriction is surjective. Its conjugacy class projects to derangements.

The explicit unconditional [Kadiri--Wong least-prime theorem, Theorem 1](https://www.math.nsysu.edu.tw/~pjwong/stuff/leastprimeALL.pdf) supplies an unramified rational prime in this class at most \(|d_L|^{310}\). This proves the explicit fixed-degree exponent (10) as used in Section 2.2. Under the independently checked Dedekind ERH, the [Bach--Sorenson bound, Theorem 5.1](https://doi.org/10.1090/S0025-5718-96-00763-6) instead gives
\[
 q\le(4\log|d_L|+2.5[L:\mathbb Q]+5)^2.
\]
By (18) this is \(O((d^{d+1}\log(2dH))^2)\). For this unramified prime, no distinct root of \(P\) is fixed, so \(P\) has no root modulo \(q\). Under (16) it follows that \(q<n\), contradicting (13). This completes the proof of the wider, albeit slower-growing, noncoprime degree range.

## Scope

The transitive root-moment theorem is a general quantitative obstruction to a polynomial value being divisible by all small primes. Its use here depends on exact identities involving the normalized shifted factorial and, in Section 3, the actual removed prime power. Neither the near-balanced factorization nor low-height cofactor polynomial assumption is guaranteed for an arbitrary isolated exterior square owner. No solution or density assertion for unrestricted fixed-shift squarefreeness follows.


## Exact finite algebra checks

The [finite checker](../checks/factorial-root-covering-profiles.cjs) enumerates monic factor candidates by interpolating their necessary sign values at distinct integer roots, then verifies exact integer divisibility. Among 476 factor profiles in its stated finite offset/multiplicity range, it finds only four reducible cases: two square patterns and the two signed cubic exceptions. It also verifies six nonmonic integral-lattice trace discriminants and their exact tensor determinant identities by BigInt Bareiss elimination. The JS calculations passed in V8 with exact rational and BigInt arithmetic. These finite checks are separate from the analytic proof and its named ERH/Chebotarev inputs.
