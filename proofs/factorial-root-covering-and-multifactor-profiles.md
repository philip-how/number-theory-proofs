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


## 5. Better logarithmic degree ranges by signed subset characters, including even degrees at square depth

The tame-inertia argument of Section 3 guarantees a derangement but the least-prime bound there uses a splitting-field discriminant. In the square-depth case \(e=2\) it can be strengthened, for even degrees, by a much smaller collection of auxiliary fields. This section uses the **same independently verified all-number-field Dedekind ERH**, not Artin holomorphy. The argument applies to the exact cofactor in (13).

**Even-degree square corollary.** Suppose \(e=2\), \(d=2r\ge4\), and \(p>d\), in the notation of Section 3. There is no representation (13) if
\[
                   2^d d^4\log(2dH_1)=o(\sqrt n).  \tag{19}
\]
In particular, for polynomially bounded \(p,J,\|A\|_1\) (with fixed exponents), this excludes every even \(4\le d\le(1/2-\epsilon)\log_2 n\) for each fixed \(\epsilon>0\). The sharper power-scale theorem for odd degrees is unchanged.

First note that (15) gives valuation \(-1/r\) at every root, so every irreducible factor has degree a multiple of \(r\). If \(P=p^2 A-cJ\) is irreducible, the root-moment theorem already proves the claim, without coprimality once irreducibility is known. Otherwise \(P\), up to its integer content and a sign, is either a product of two distinct irreducible primitive polynomials \(P_1,P_2\) of degree \(r\), or the square of one such factor. The square case is impossible here: in \(P(Y)=Jn!\) an odd-valuation prime \(q\in(n/2,n]\) exists outside the prime support of the content and \(J\), since their total prime logarithmic mass is \(O(\log H_1)=o(n)\) from (19). The equality would give even valuation instead of one at that prime. Thus we may assume two distinct factors.

Let \(\Omega_i\) be the corresponding disjoint root sets and \(G\) the Galois group of their joint splitting field. Embed \(G\) faithfully in \(S_r\times S_r\), since the two sets are preserved. At a place above \(p\), the inertia group is cyclic by tameness (\(p>d\)). For an inertia orbit of a root, the product of the roots in that orbit is fixed by inertia and belongs to an unramified extension of \(\mathbb Q_p\). Its valuation, minus the orbit size divided by \(r\), must be integral. Every nonempty orbit in either \(\Omega_i\) therefore has size divisible by \(r\), and hence size exactly \(r\). A generator of inertia acts by a full cycle on each root set.

The subset of group elements acting by full \(r\)-cycles on both \(\Omega_i\) thus contains a conjugacy class of proportion at least \(1/r^2\): the centralizer of a full cycle in \(S_r\) has order \(r\), and the centralizer in \(G\subseteq S_r\times S_r\) of this particular element has size at most \(r^2\).

### 5.1. A finite degree and discriminant budget for signed subset characters

For a finite permutation action on a set \(\Omega\) with \(m\) elements, let \(V=\mathbb C^\Omega\) be its permutation representation, and \(\chi_{\wedge^j V}\) the character on its \(j\)-th exterior power. It is a signed permutation character on the \(j\)-element subsets of \(\Omega\): after ordering the underlying set, the natural wedge basis is permuted up to sign, and the stabilizer of a subset acts by the sign of the induced permutation. This is a one-dimensional character of order at most two. Tensoring such exterior powers for several sets gives the signed action on tuples of subsets, with the product of their signs.

For any orbit of such a signed action, with stabilizer \(H_0\subseteq G\), its module is induced from the stabilizer's sign character. If the sign is trivial, it is the permutation representation of \(G/H_0\). If the sign is nontrivial, let \(H_1\subset H_0\) be its kernel of index two. Then the induced character is exactly
\[
                 \chi_{G/H_1}-\chi_{G/H_0}.
\]
This follows from the decomposition of the permutation action of \(H_0\) on its two kernel cosets into the trivial and the sign characters, and transitivity of induction. Consequently for an unramified prime \(q\) its Frobenius trace is the degree-one prime-ideal count of the fixed field of \(H_0\), or the difference of the counts of the fixed fields of \(H_1,H_0\). Thus the smoothed estimate (6) applies to the needed character sums, using only Dedekind zeta functions. The total degree of the fields introduced is at most three times the dimension of the signed subset representation: for a nontrivial sign orbit of size \(D\), the two fields have degrees \(2D,D\).

We need a discriminant bound in terms of these degrees, not the degree of the splitting field. For a number field \(E\) of degree \(D\) unramified outside a finite set of primes \(\mathcal S\),
\[
 \log|d_E|\le D\sum_{q\in\mathcal S}(\log q+\log D).
 \tag{20}
\]
Here is a local proof of the bound. For each completion over \(q\), first take its maximal unramified subfield, then its totally ramified extension of ramification degree \(a\). A uniformizer in the latter has an Eisenstein minimal polynomial of degree \(a\), generates its integer ring over the unramified subfield, and the local different is generated by the derivative evaluated at that uniformizer. In the derivative, the nonzero terms have distinct valuations modulo \(a\), indexed by their distinct powers \(0,\ldots,a-1\): valuations of the coefficient integers from the unramified field are multiples of \(a\). Hence there is no cancellation of terms of minimal valuation, and the different exponent is at most that of the leading derivative term, namely \(a-1+a\,v_q(a)\). Multiplying by the residue degree and summing over all completions gives an exponent of the rational discriminant at most \(D(1+\log D/\log q)\), which proves (20).

For the polynomial in Section 3, let \(P^\flat\) be its primitive squarefree part, and let \(B_1\) have the meaning of Section 4. All the fields associated to subset orbits above are unramified outside \(q\mid B_1\), since their common splitting field is (at every prime not dividing the squarefree polynomial's leading coefficient and discriminant) unramified by separable reduction. As before
\[
                \log B_1=O(d\log(2dH_1)).
\]
Writing \(V=\log(2dH_1)\), if the auxiliary character expansion involves total subset dimension \(D_*\), and each auxiliary field has degree at most \(D_{\max}\), equations (6) and (20) thus bound the total smoothed error by
\[
 O_w\left(\sqrt X\,D_*\,d V(1+\log(2D_{\max}))\right).
 \tag{21}
\]
This includes the cost of removing the primes dividing \(B_1\), since their total weighted log is \(O(dV)\) and each contribution has absolute value bounded by the relevant field degree. For an induced sign character the main term of its Frobenius trace is its group average: both are one for a trivial stabilizer sign, and both are zero for the nontrivial sign difference. We can therefore sum with real coefficients of absolute value at most one in any such expansion, with the total-dimension error bound (21).

### 5.2. The joint full-cycle detector

If the cycles of a permutation \(g\) on \(r\) points have lengths \(a_1,\ldots,a_j\), then
\[
 \det(1-t g\mid V)=\prod_{\ell=1}^j(1-t^{a_\ell}).
\]
The derivative at \(t=1\) is \(-r\) for a full cycle and zero for two or more cycles. Expanding the determinant via exterior powers therefore gives the exact indicator
\[
 \mathbf1_{\{g\text{ is a full }r\text{-cycle}\}}
 =\sum_{j=1}^r(-1)^{j+1}\frac{j}{r}\,
                       \chi_{\wedge^j V}(g).         \tag{22}
\]
Multiply (22) for the two root orbits \(\Omega_1,\Omega_2\). The resulting class function \(\Phi\) is the indicator of a full \(r\)-cycle on both sets. It has group average \(\mu\ge1/r^2\), as proved at the start of this section. Its expansion coefficients all have absolute value at most one, and its total subset dimension is at most
\[
 \sum_{j,l=1}^r \binom rj\binom rl
       =(2^r-1)^2\le2^d.
\]
Each field degree is at most \(2^{d+1}\), allowing both terms of any sign difference. Hence (21), with \(X=n\) and with the same \(w,W\) as Section 1, gives
\[
 \sum_{q\nmid B_1}w(q/n)\log q\,
                 \Phi(\operatorname{Frob}_q)
      =W n\mu+O_w\left(\sqrt n\,2^d d^2 V\right).   \tag{23}
\]
Under (19), this is positive since \(\mu\ge1/r^2\). At such a prime \(q<n\), neither root set has a fixed point (recall \(r\ge2\)), so \(P\) has no root modulo \(q\). This contradicts \(P(Y)=Jn!\). Thus (19) is proved without the factorial-in-degree splitting-field loss of Section 4.

### 5.3. A more general fixed-depth logarithmic range

The same signed-subset method also yields a variant for any fixed exponent \(e\ge2\) with \(d\nmid e,\ p>d\). It is weaker than (19) at square depth, but does not require every irreducible factor to have the minimum possible Newton degree.

Let \(D\le d\) be the number of distinct roots of \(P\); as in Section 4 all have fractional valuation \(-e/d\). Each orbit of cyclic inertia on this set has length divisible by \(r=d/\gcd(d,e)\ge d/e>1\), by the same unramified constant-term valuation argument. A generator \(g_0\) consequently has at most \(e\) cycles. Its centralizer in the full symmetric group on those \(D\) roots has size at most \(d^e e!\): for a permutation with \(c\le e\) cycles of lengths \(l\), the exact size is \(\prod_l l^{m_l}m_l!\), where \(m_l\) is the number of cycles of length \(l\); this is at most \(d^c c!\). The Galois action on the distinct roots is faithful, so the class of \(g_0\) has proportion at least \(1/(d^e e!)\).

Use the determinant on the permutation module \(V_\Omega=\mathbb C^\Omega\) of the **whole distinct root set**, at the real number \(\tau=1-1/d\). The nonnegative class function
\[
 Z(g)=\det(1-\tau g\mid V_\Omega)=
             \prod_{\text{cycles of }g}(1-\tau^{\text{length}})
\]
lies in \([0,1]\). If \(g\) fixes any root, then \(Z(g)\le1/d\). For \(g_0\), every cycle has length at least \(d/e\), and at most \(e\) cycles occur. Since \((1-1/d)^l\le\exp(-l/d)\), we have \(Z(g_0)\ge c_e=(1-\exp(-1/e))^e>0\), a constant depending only on \(e\). Therefore the group average of \(Z^{e+1}\) is at least \(c_e^{e+1}/(e!d^e)\).

Expand \(Z^{e+1}\) as a product of exterior-power character sums. Its coefficients have absolute value at most one (allowing repetitions as separate summands), and total dimension at most \((2^D)^{e+1}\le2^{(e+1)d}\). By the signed subset tuple argument and (21), its smoothed average over good primes near \(n\) has error \(O_{w,e}(\sqrt n\,2^{(e+1)d}d^2 V)\), with main term at least \(Wn c_e^{e+1}/(e!d^e)\). But if every good prime has a fixed root, the same weighted sum is at most \(n(W+o(1))d^{-e-1}\). For \(d\to\infty\) this is smaller than the main term by a factor tending to zero. Hence the actual polynomial quotient representation is impossible whenever
\[
                 2^{(e+1)d}d^{e+2}V=o(\sqrt n).
\]
For bounded \(d\) the least-prime argument in Section 4 instead applies directly under this condition. For fixed \(e\) and polynomially bounded \(p,J,\|A\|_1\), this yields all \(d\nmid e\) in the range \(d\le(1/[2(e+1)]-\epsilon)\log_2 n\). It does not assert an inertia derangement when \(d\mid e\), nor does any part of this section eliminate owners with arbitrary unstructured complementary quotients.


The expanded [exact checker](../checks/factorial-root-covering-profiles.cjs) verifies signed subset traces by enumerating invariant subsets and their restricted permutation signs. Across all permutations on up to eight points it passed 46,233 single-permutation character, full-cycle derivative and determinant identities, plus 616 joint full-cycle identities for two orbits of size up to four. The exact BigInt calculations were run in V8. These algebraic tests do not approximate the smoothed analytic estimates.


### 5.4. A sign filter improves the general fixed-depth range

For any fixed \(e\ge2\), the last determinant method can in fact use only one exterior-character expansion, giving the same logarithmic degree constant as (19), regardless of the factor degrees. Retain \(d\nmid e,\ p>d\), the squarefree root action and its inertia class as in Section 5.3, and the function \(Z\) there. Let \(\rho(g)\) be the number of fixed roots of \(g\), and choose any fixed odd integer \(k_0\ge e\). Consider the class function
\[
 \Psi(g)=Z(g)\prod_{j=1}^{k_0}(1-\rho(g)/j).
\]
For a derangement its value is \(Z(g)\ge0\); on the inertia-generator class it is at least \(c_e>0\). At a permutation with \(1\le\rho(g)\le k_0\) its value is zero. If \(\rho(g)>k_0\), its sign is negative because \(k_0\) is odd, and its absolute magnitude is at most
\[
 \binom{\rho(g)-1}{k_0} d^{-\rho(g)}.
\]
Here \(Z(g)\le d^{-\rho(g)}\) because every fixed point contributes the factor \(1-\tau=1/d\). Uniformly for fixed \(k_0\) and growing \(d\), the last display is at most \(O_{k_0}(d^{-k_0-1})\): the ratio of successive bounds, as the integer \(\rho\) increases from \(k_0+1\), is \(\rho/(d(\rho-k_0))\le(k_0+1)/d\). Consequently the group mean of \(\Psi\) is at least
\[
 \frac{c_e}{d^e e!}-O_{k_0}(d^{-k_0-1})
                \gg_e d^{-e}
\]
for large \(d\), whereas its value on **every** permutation with a fixed root is nonpositive.

Expand the fixed polynomial \(\prod_{j=1}^{k_0}(1-\rho/j)\) in powers of the permutation character \(\rho\). Its coefficients are bounded in terms of \(k_0\) alone; the \(j\)-th power is the permutation character on ordered \(j\)-tuples of roots, of dimension at most \(d^j\). Multiply these characters by the single exterior-character expansion of \(Z\) from Section 5.3. The tensor characters are signed permutation characters on tuples and subsets, exactly as in Section 5.1, with aggregate degree bound \(O_{k_0}(2^d d^{k_0})\) and maximum individual field degree at most \(2^{d+1}d^{k_0}\). Thus (21) bounds the smoothed prime-sum error by
\[
 O_{w,e,k_0}\left(\sqrt n\,2^d d^{k_0+2}\log(2dH_1)\right),
\]
where the factor \(\log(2D_{\max})=O_{k_0}(d)\) has been included. If
\[
                 2^d d^{k_0+e+2}\log(2dH_1)=o(\sqrt n), \tag{27}
\]
the sum over good primes near \(n\) is positive from the mean bound. But every such prime has a fixed root by (13), which would make the sum nonpositive. This contradiction handles growing \(d\); bounded \(d\) is again covered by Section 4 under (27).

For fixed \(e\) and polynomially bounded \(p,J,\|A\|_1\), condition (27) now covers all \(d\nmid e\) up to \((1/2-\epsilon)\log_2 n\), for any fixed \(\epsilon>0\). The improvement over Section 5.3 comes from killing a bounded number of small nonzero fixed-point counts by a character-polynomial sign filter, rather than raising the exterior determinant to a power. It remains an exclusion of the stated actual polynomial cofactor representations, not unrestricted square owners.
