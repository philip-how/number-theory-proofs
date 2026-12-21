# Block systems and positive-density symmetric Galois groups for shifted falling factorials

AI-assisted proof note, 21 December 2026.

For fixed integer \(c\ne0\), put \(f_{n,c}(T)=\prod_{i=1}^n(T-i)+(-1)^n c\). For all sufficiently large odd \(n\) its root action over \(\mathbb Q\) is primitive. For every sufficiently large even \(n\), its only proper nontrivial block system consists of the reflection pairs under \(T\mapsto n+1-T\); its action on the pairs is primitive. Moreover
\[
\liminf_{X\to\infty}\frac{\#\{n\le X:\operatorname{Gal}_{\mathbb Q}f_{n,c}=S_n\}}{X}
\ge \frac{\log2}{54}\prod_{q\ge5\ {\rm prime}}\left(1-\frac1{q(q-1)}\right)>0 .
\]
The same lower bound holds for simultaneous full symmetric groups for any fixed finite menu of nonzero shifts. This is a theorem about the splitting fields of auxiliary polynomials, not about squarefreeness of their constant terms \(n!+c\).

For related polynomial decomposition results, see [Hajdu and Papp, Theorem 2.3](https://doi.org/10.1007/s00605-020-01422-7), which studies the consecutive-product polynomial in the context of functional decompositions. The block arguments below concern the arithmetic action on the roots at a specified scalar shift, not just decomposition of the polynomial map.

## 1. Real roots and exact block moments

At either endpoint \(i\pm 1/4\) of the disjoint neighborhoods of \(i=1,\ldots,n\), the absolute value of the unshifted product is at least \(\frac14(3/4)^{n-1}(i-1)!(n-i)!\), with opposite signs at the two endpoints. For fixed \(c\) this tends to infinity uniformly in \(i\). Thus \(f_{n,c}\) has one real simple root \(\alpha_i\) in each neighborhood. At the root its other \(n-1\) factors give
\[
\eta=\max_i|\alpha_i-i|\le \exp(-n\log n+O_c(n)).
\]
If the monic integer polynomial factored, select a monic integer factor \(g\) of positive degree \(\le n/2\) and any one of its roots \(\alpha_i\). The nonzero integer \(g(i)\) would have absolute value at most \(\eta(n+1)^{n/2-1}<1\). Hence the Galois action is transitive.

Suppose it has a proper nontrivial system of \(m\ge2\) blocks of size \(b\ge2\), where \(n=mb\); identify roots with their indices. For \(j\ge1\) put \(s_B=\sum_{i\in B}\alpha_i^j\), \(t_B=\sum_{i\in B}i^j\). Their difference is at most \(\delta=bj(n+1)^{j-1}\eta\). The monic polynomial \(\prod_B(T-s_B)\) has integer coefficients because its coefficients are Galois-invariant algebraic integers. The coefficient \(\ell^1\) distance between it and \(\prod_B(T-t_B)\), by telescoping the factors, is at most
\[
m\delta(1+b(n+1)^j)^{m-1}.
\]
For \(1\le j\le\lfloor b/2\rfloor\) this tends to zero uniformly, since \(mj\le n/2\), \(m\log(1+b)=O(n)\), and the logarithm above is at most \((-n+mj)\log n+O_c(n)\). It also tends to zero for \(1\le j\le b-1\) whenever \(b\) is bounded, since \(mj\le n-n/b\). The two monic integer polynomials are equal. In particular their roots \(s_B\) are rational integers, and as the Galois group acts transitively on the blocks, all \(s_B\) are the same. Since \(|s_B-t_B|<1\), all \(t_B=s_B\). Taking \(j=0\) trivially also, every block has the same normalized moment as the full grid for these degrees.

## 2. Endpoint quadrature rules out all block sizes except two

Let \(B\) contain index \(1\), and write \(x_i=(i-1)/(n-1)\). For any nonnegative polynomial \(W\) on \([0,1]\) with \(W(0)=1\) and degree in the established moment range, the grid mean must equal the block mean and hence be at least \(1/b\).

For large \(b\), use \(M=\lfloor b/4\rfloor\) and
\[
W(x)=\left(\frac{\sin(M\theta/2)}{M\sin(\theta/2)}\right)^4,
\qquad x=(1-\cos\theta)/2.
\]
The value at zero is defined continuously. By the Fejér trigonometric polynomial identity, this is an ordinary polynomial in \(\cos\theta\), hence in \(x\), of degree at most \(2(M-1)\le\lfloor b/2\rfloor\): the squared ratio is the even trigonometric polynomial obtained from the squared absolute value of \(M^{-1}\sum_{h=0}^{M-1}e^{ih\theta}\). In particular \(0\le W(x)\le B_M(x):=\min(1,(M^2x)^{-2})\), with the envelope at zero set to 1. As \(B_M\) decreases, its grid mean is at most \(1/n+\int_0^1 B_M(x)\,dx\le1/n+2/M^2\). Since \(n\ge2b\), this is less than \(1/b\) for all sufficiently large \(b\), a contradiction.

For the remaining bounded \(b\ge3\), we have moments through \(b-1\). For \(b=3\), use \(W(x)=(1-\frac32x)^2\), of integral \(1/4\); for \(b=4\), use \(W(x)=(1-x)(1-2x)^2\), of integral \(1/6\). For \(b\ge5\), put \(h=\lfloor(b-1)/2\rfloor\) and \(W=Q^2\), where
\[
Q(x)=\frac{\sum_{j=0}^{h}(2j+1)L_j(0)L_j(x)}{(h+1)^2}
\]
and \(L_j\) is the shifted Legendre polynomial normalized by \(L_j(1)=1\). Orthogonality with squared norm \(1/(2j+1)\) and \(L_j(0)=(-1)^j\) gives \(W(0)=1\) and \(\int_0^1 W=(h+1)^{-2}<1/b\). In all these bounded cases the grid mean converges to that integral, contradiction for large \(n\).

Thus only \(b=2\) can occur. Odd \(n\) is therefore primitive. For even \(n\), the first moment forces every pair of labels to add to \(n+1\). Conversely the reflection \(T\mapsto n+1-T\) preserves the polynomial at even \(n\), pairs the root in the \(i\)-th neighborhood with the one in the \((n+1-i)\)-th neighborhood, and commutes with Galois. This is exactly the possible nontrivial block system. Any proper nontrivial system on the pairs would pull back to one with block size at least four, so the pair action is primitive.

## 3. A Frobenius power and its fixed points

Fix \(1/2<a<b<1\). Consider odd rows \(n=\ell k\le X\) with
\[
X^a\le \ell\le X^b,\quad
\ell \text{ prime with }\ell\equiv2\text{ or }5\pmod9,\quad
k=9t,\quad t\text{ odd},\quad (t,\ell-1)=1 .
\]
Then \((k,\ell-1)=1\), since \(3\nmid\ell-1\). For large \(X\), \(\ell\nmid c\) and \(k\le X^{1-a}=o(\ell)\). The reduction is \((T^\ell-T)^k-c\), separable since its derivative is \(-k(T^\ell-T)^{k-1}\), nonzero on its roots. The Frobenius permutation \(\sigma\) of the reduction therefore occurs in the characteristic-zero Galois group.

Write \(\beta=T^\ell-T\). There are \(k\) distinct roots \(\beta^k=c\), and over each such \(\beta\) there is a fiber of \(\ell\) roots, a coset of the additive group \(\mathbb F_\ell\). The map \(\sigma:T\mapsto T^\ell\) permutes these fibers via Frobenius on the \(\beta\)'s. Let \(E\) be the least common multiple of the orbit lengths on the \(k\) possible \(\beta\)'s. Each length is at most \(k<\ell\), so \(\ell\nmid E\). Then \(\sigma^E\) acts on each fiber by translation by \(\sum_{j=0}^{E-1}\beta^{\ell^j}\in\mathbb F_\ell\).

There is exactly one \(\beta_0\in\mathbb F_\ell^\times\) with \(\beta_0^k=c\) by \((k,\ell-1)=1\). Its translation is \(E\beta_0\ne0\), giving one \(\ell\)-cycle. For a primitive ninth root of unity \(\zeta\), the six elements \(\beta_0\zeta^{\ell^j}\), \(0\le j<6\), are one Frobenius orbit of roots of \(\beta^k=c\): each of the residues 2 and 5 generates \((\mathbb Z/9\mathbb Z)^\times\), and \(9\mid k\). Their sum is zero (the coefficient of degree five of \(T^6+T^3+1\) is zero). This yields zero translation and at least \(6\ell\) fixed points. Consequently \(\sigma^E\) has type \(1^{A}\ell^u\) with \(1\le u\le k=o(\ell)\) and \(A\ge6\ell\).

For clarity, the classical Jordan–Manning theorem asserts that a primitive group containing a permutation of type \(1^A p^u\), for prime \(p\), contains the alternating group if either \(p>u\), \(1\le u\le5\), \(A>u+1\), or \(5<u\le(p+1)/2\), \(A>4u-4\). See [Manning's original paper](https://www.jstor.org/stable/1988684) and Cheryl E. Praeger, [Finite simple groups and finite primitive permutation groups](https://doi.org/10.1017/S0004972700021080), §5, which gives the precise conditions and original attributions. Thus the Galois group contains \(A_n\) for all sufficiently large eligible rows.

## 4. Counting the eligible rows

The eligible prime \(\ell>X^{1/2}\) is unique, so all labels count distinct rows. For fixed \(Z\ge5\), first impose coprimality only for primes \(5\le q\le Z\): 2 is excluded by odd \(t\), and 3 does not divide \(\ell-1\). At a fixed \(\ell\), the count of positive odd \(t\le X/(9\ell)\) obeying those tests is
\[
\frac{X}{18\ell}\prod_{\substack{5\le q\le Z\\q\mid \ell-1}}\left(1-\frac1q\right)+O_Z(1).
\]
PNT in fixed residue classes, partial summation, and CRT give the asymptotic
\[
\frac{X}{54}\log(b/a)\prod_{5\le q\le Z}\left(1-\frac1{q(q-1)}\right).
\]
Indeed the two classes modulo 9 contribute \(1/3\) of all primes, the reciprocal-prime weight in \([X^a,X^b]\) tends to \(\log(b/a)\), and for each tested \(q\) the residue \(\ell\equiv1\pmod q\) has frequency \(1/(q-1)\), independently across the fixed coprime moduli. The sum of the \(O_Z(1)\) errors is \(o(X)\).

If a remaining test fails, there is a prime \(q>Z\) with \(q\mid t,\ q\mid\ell-1\), necessarily \(q\le X^{1-a}/9\). The contribution is bounded by
\[
\frac{X}{9}\sum_{Z<q\le X^{1-a}/9}\frac1q
\sum_{\substack{X^a\le\ell\le X^b\\
 \ell\equiv2,5\pmod9\\
 \ell\equiv1\pmod q}}\frac1\ell\ll_a X/Z ,
\]
where the inner sum is \(O_a(1/q)\): on each dyadic interval at height \(P\ge X^a/2\), Brun–Titchmarsh gives \(O(P/(q\log X))\) primes in the two combined classes modulo \(9q\), since \(P/(9q)\gg X^{2a-1}\); there are \(O(\log X)\) intervals. Thus sending \(X\to\infty\), then \(Z\to\infty\), gives the displayed asymptotic with the infinite product. The estimate counts \(n\le X\); \(n\ge9X^a\) automatically, so thresholds on \(n\) are harmless.

## 5. Nonsquare discriminants on a density-one subset

For any odd \(n=pk\) with \(p\) odd prime, \(p\nmid kc\), the same separable reduction gives discriminant squareclass \((-1)^{n(n-1)/2}(-k)^n\) modulo \(p\): the product of \(T^p-T\) over roots is in \(\mathbb F_p^\times\), and its exponent \(k-1\) in the derivative product is even. Thus the squareclass is \(-k\) at \(n\equiv1\pmod4\), and \(k\) at \(n\equiv3\pmod4\). In each fixed odd class modulo 4, an integer square discriminant requires avoidance of \((p-1)/2\) specified classes modulo \(p^2\). Applying only finitely many \(p\le Z\), \(p\nmid2c\), CRT bounds the upper density of exceptions in that class by
\[
\frac14\prod_{\substack{p\le Z\\p\nmid 2c}}\left(1-\frac{p-1}{2p^2}\right).
\]
The product tends to zero. (The [Selberg upper-bound proof](factorial-discriminant-sieve.md) gives \(O_c(X/\sqrt{\log X})\) exceptions, not needed here.) Since a separable polynomial has nonsquare discriminant exactly when its root action contains an odd permutation, at most \(o(X)\) eligible rows fail to give \(S_n\). For finitely many \(c\) the discarded sets still comprise \(o(X)\) rows, and the eligible rows do not depend on \(c\). Finally let \(a\downarrow1/2\), \(b\uparrow1\). This proves the lower natural density claimed.

## 6. Uniform block sizes for moving shifts
Fix \(\epsilon>0\). The first two sections of the block-system theorem hold uniformly for all integer shifts \(0<|c|\le(n!)^{1/4-\epsilon}\) at arbitrary \(n\), and for \(0<|c|\le(n!)^{1/3-\epsilon}\) at odd \(n\) (empty ranges are harmless). In particular the latter range gives primitive odd-row action. 

Indeed the real root neighborhoods and their simplicity still hold, since the bracket lower bound on the unshifted product is \(\exp(n\log n-O(n))\). If \(|c|\le(n!)^\kappa\), the root errors are uniformly at most \(\exp(-(1-\kappa)n\log n+O(n))\). Irreducibility holds uniformly whenever \(\kappa<1/2\) by the same root evaluation. For block size \(b\) and \(m=n/b\), the coefficient-distance estimate for each block moment of degree \(j\) is therefore \(\exp((-1+\kappa+j/b)n\log n+O(n))\). It yields exact moments uniformly whenever \(j/b\le r\) and \(\kappa+r<1\) with a fixed gap.

For all sufficiently large \(b\), the Fejér endpoint polynomial already has degree \(\le b/2\), and its nonnegative grid mean is less than \(1/b\). For the bounded remaining sizes \(b\ge3\), one can choose \(W(0)=1\), \(W\ge0\), and \(\int_0^1W<1/b\) with \(j=\deg W\le (3/4)b\) for all such \(b\), or \(j\le(2/3)b\) when \(b\) is odd. Specifically use the degree-two polynomial \((1-3x/2)^2\) at \(b=3\); use the degree-three \((1-x)(1-2x)^2\) at \(b=4,5\); and for \(b\ge6\) use the degree \(2\lfloor\sqrt b\rfloor\) square of the shifted-Legendre endpoint kernel, whose integral is \(1/(\lfloor\sqrt b\rfloor+1)^2<1/b\). For \(b=6,7,8\) its degree is four, and for \(b\ge9\) it is at most \(2\sqrt b\le(2/3)b\). The bounded grid means converge to the displayed integrals; the preceding exact moments give the contradiction. Block size two is still controlled by its first moment (degree ratio \(1/2\)) and by reflection, exactly as before.

## 7. One positive-density set of rows for very large menus of shifts

Fix \(1/2<a<b<4/5\) and \(\epsilon>0\). In fact a subset of the eligible rows above of asymptotic density
\[
\frac{\log(b/a)}{108}\prod_{q\ge5\ {\rm prime}}
 \left(1-\frac1{q(q-1)}\right)
\]
has the following uniform property. On such a row there is a prime \(\ell\ge n^a\) such that \(f_{n,c}\) has group \(S_n\) simultaneously for every
\[
0<|c|\le(n!)^{1/3-\epsilon},\qquad \ell\nmid c .
\]
Here the asymptotic is for the eligible construction among rows \(n\le X\), defined using \([X^a,X^b]\); in particular it bounds the lower natural density of rows having the stated property. It covers all \(c\) with \(0<|c|<n^a\) for sufficiently large \(n\) when \(0<\epsilon<1/3\).

Indeed on an eligible row, the Frobenius and Manning proof of containment of \(A_n\) works for every such \(c\), by the uniform block argument. Impose also that the discriminant is nonsquare modulo this very \(\ell\). Its squareclass, from §5, is \(\pm k=\pm9t\) with the sign fixed upon fixing \(\ell\) and \(t\bmod4\), independent of \(c\). The extra test is therefore a nonsquare quadratic-character condition on \(t\) with the sign fixed in each class modulo \(4\).

For any fixed initial coprimality cutoff \(Z\), condition on the allowed \(t\) residue classes mod \(4\prod_{5\le q\le Z}q\). At each eligible prime \(\ell\) that modulus is coprime to \(\ell\). In each fixed progression the nonprincipal quadratic character modulo \(\ell\) has sum \(O_Z((X/\ell)\ell^{-\eta})\) for some \(\eta>0\): an affine change reduces to a character over an interval, and \(X/\ell\ge\ell^{1/b-1}\) with \(1/b-1>1/4\), so apply [Burgess's character-sum bound](https://londmathsoc.onlinelibrary.wiley.com/doi/10.1112/plms/s3-13.1.524) with a sufficiently large fixed moment. There are no zero values, since \(0<t<\ell\). Thus the extra test halves the main term for each fixed \(Z\), with negligible summed error. The estimate \(O_a(X/Z)\) for the remaining coprimality tests from §4 still applies. Letting \(Z\to\infty\) proves the count. The same \(\ell\) provides the required odd permutation for every shift in the displayed range, not merely for separately fixed shifts.
