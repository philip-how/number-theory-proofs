# Shared prime-square divisors of nearby factorial shifts

A large prime square shared by two nearby factorial values imposes a polynomial condition. Combining two such conditions gives a power-saving exceptional set for any fixed list of lags, and an effective sparse exceptional set for a growing list. This does not bound a square divisor that occurs at just one row.

For an integer \(n\) and a positive lag \(h\), consider the condition
\[
 \exists\,p>n+h\text{ prime},\ c\in\mathbb Z\text{ with }p\nmid c:
 \qquad p^2\mid n!+c,\qquad p^2\mid(n+h)!+c.
\]
Count distinct triples \((n,h,p)\), allowing the shift to vary between pairs. In particular, for either fixed shift \(c=\pm1\), a shared prime automatically satisfies all these prime restrictions.

* **Fixed lags.** For every fixed \(H\ge1\), the number of \(X\le n\le2X\) meeting the condition at some \(h\le H\) is \(O_H(X^{1-\kappa_H})\) for a \(\kappa_H>0\), using the Moving Binary Forms theorem in the December 11 abc preprint as stated. This deduction does not give an effective \(\kappa_H\).
* **Growing lags.** Write \(\log_j X\) for the \(j\)-fold iterate of \(\log_2\), and let
\[
 H=\lfloor(\log_6 X)^{1/3}\rfloor,\qquad L=\lfloor 2^{\sqrt{\log_5 X}}\rfloor.
\]
Every interval of length \(L\) inside \([X,2X]\) contains at most one such triple with \(h\le H\), so there are \(O(X/L+1)\) triples, from the independently kernel-checked rational effective abc theorem. The prime satisfies \(p\le n^{1+o(1)}\) uniformly in the range, and cannot divide both shifted factorials to exponent 3. This is an asymptotic result with a very large threshold.

## Two conditions at different starts

Put \(f_h(T)=\prod_{i=1}^h(T+i)-1\). Subtracting the two shifted factorials shows \(p^2\mid f_h(n)\), since \(p\nmid n!\). The polynomial \(f_h\) is irreducible over \(\mathbb Q\): if \(f_h=AB\) with monic nonconstant integer factors, then at \(-1,\ldots,-h\) the values of \(A,B\) are opposite signs in \(\{-1,1\}\). Thus \(A+B\) would be a nonzero polynomial of degree less than \(h\) with \(h\) roots. Also every root \(z\) of \(f_h\) has \(|z|\le h+1\), since some factor \(|z+i|\) is at most 1.

Suppose we have two triples at starts \(n,n+d\) with \(d\ge0\), with lags \(h,k\le H\) and witnesses \(p,q>X\). If the start–lag pairs differ, the polynomial \(F(T)=f_h(T)f_k(T+d)\) is squarefree. The factors are monic and irreducible and can share a root only if they are equal. Different lags give different degrees; at equal lags, positive \(d\) changes the second-leading coefficient by \(hd\). For both starts in \([X,2X]\), with \(H\le X\), the prime squares imply
\[
 \log\operatorname{rad}(F(n))
 \le \log|f_h(n)|+\log|f_k(n+d)|-\log(pq)
 \le(h+k-2)\log X+O(H).
\]
This applies even if \(p=q\), by multiplying the separate radical bounds. Logs without a subscript in the proof are natural logs.

## Fixed lags

Apply [Moving Binary Forms](https://github.com/openai/math/blob/main/preprints/The-abc-conjecture-December-11-2026/build/main.tex) with degree bound 1 on the number field and \(\eta=1/2\), to the homogenization of \(F\) multiplied by the infinity factor \(U\) at \((n:1)\). The degree is \(h+k+1\); the form is primitive because it has a coefficient 1. Consequently the truncated count is exactly \(\log\operatorname{rad}(F(n))\) and the coefficient height is \(O_H(\log(2+d))\). The theorem yields
\[
 (h+k-3/2)\log X
 \le (h+k-2)\log X+O_H(\log(2+d)).
\]
For sufficiently small fixed \(\kappa_H>0\) this is impossible for \(0\le d\le X^{\kappa_H}\) and \(X\) large. Thus every interval of that length contains at most one start–lag pair. Moreover, the same moving-form bound for \(f_h\) alone, with its infinity factor, rules out two primes at the same start and lag by the identical radical saving. This application has degree at least 3: lag 1 cannot produce a witness since \(f_1(n)=n\).

## Tracking the degree for growing lags

Here use [Murty–Pasten, §§3–4](https://people.math.harvard.edu/~hpasten/preprints/SqfErrIJNT.pdf) with the rational [Lean logarithmic radical bound](https://github.com/openai/math/blob/d8a83e95f278/lean/OAI/NumberTheory/ABC/Effective/Main.lean#L18-L26) ([independent verification and precise constants](https://math.mit.edu/~drew/abc/)). We record the dependence to avoid applying a fixed-degree error bound with growing degree.

Let \(r=h+k\le2H\), and let \(B\) be the coefficient height of \(F\) (maximum absolute coefficient). Put \(E=\exp(O(H^2\log(2H)))(1+\log(2+d))\), taking absolute implied constants sufficiently large throughout. The roots have logarithmic Weil height \(O(H\log(2+H+d))\), by the monic coefficient bound or the root disks.

In Step I of the Belyi construction, take the monic minimal polynomial of one orbit of maximal degree \(s\). It replaces that orbit of \(s\) points by 0 and introduces at most \(s-1\) derivative critical values, each of degree at most \(s-1\). Other points do not increase in degree. Thus the set never exceeds \(r\) points and the process takes at most \(r^2\) operations. Minimal-polynomial coefficient, derivative-root, and evaluation height bounds multiply the maximum logarithmic height plus 1 by at most a fixed power of \(2H\) per operation. The degree of the composite polynomial is at most \(r^{r^2}\), and an integer numerator and denominator for its coefficients have logarithmic heights at most \(E\), by polynomial composition and denominator clearing. The final rational set, enlarged by 0, has at most \(r+1\) points of logarithmic height at most \(E\).

In Step II the rational map is a product of powers \(\prod_i(T-q_i)^{k_i}\) over the nonzero rational points. The integers \(k_i\) can be taken from the signed maximal minors of the rank \(t-1\) coefficient matrix for the \(t\) exponents, after clearing denominators. The logarithms of their absolute values are bounded by a fixed polynomial in \(r\) times the maximal logarithmic height plus 1, hence by \(E\) after increasing its constant. The normalization at 0, multiplication of factors, and composition with the Step I polynomial show that the resulting Belyi map of degree \(D\) and coefficient height \(H_B\) satisfies
\[
 \log D,\ \log\log(2+H_B)\ \le E .
\]

Now use the degree-explicit inequalities in Murty–Pasten §4, before their final substitution of fixed-degree constants. For \(0<\eta=1/(8D)<1/2\), the Lean result gives
\[
 (1-\eta)\log c \le \log\operatorname{rad}(abc)+\operatorname{heightThreshold}(\eta)
\]
for every primitive positive \(abc\) triple: above the height threshold it is stronger, and below it the additive term suffices. The printed definition of that threshold in the verified statement is bounded by \(\operatorname{tow}_3(O(D))\), where \(\operatorname{tow}_0(t)=t\) and \(\operatorname{tow}_{j+1}(t)=2^{\operatorname{tow}_j(t)}\). In §4 this bounds the log of the abc multiplier. The remaining logarithmic loss is \(O(D^2\log(2+H_B)+D\log(2D)+\log(2B))\): the common value divisor is bounded by the resultant; the distinct affine preimages of \(0,1,\infty\) number \(D+1\); and removing \(F\) from their radical leaves a polynomial of degree \(D+1-r\). This yields
\[
 \log\operatorname{rad}(F(n))
 \ge(r-1-1/8)\log n-\operatorname{tow}_4(O(E)).
\]
In fact \(n\) is beyond all affine roots of the three chart polynomials in the range used here, since their coefficient heights are \(o(n)\).

Let \(t=\log_6 X\). For \(H\) and \(L\) in the claim and \(d\le L\), the exponent in the estimate for \(E\) is \(O(H^2\log(2H))=o(t)\), while \(\log(2+d)=O(2^{t/2})\). Therefore \(E=2^{(1/2+o(1))t}=o(\log_5 X)\), and \(\operatorname{tow}_4(O(E))=o(\log X)\). The lower radical estimate contradicts the upper estimate for every two different start–lag pairs at distance at most \(L\), including distance 0. For two distinct primes at the same start and lag, use the identical uniform lower bound with \(F=f_h\), \(r=h\), and the upper bound \(\operatorname{rad}(f_h(n))\le f_h(n)/(pq)\). Hence each length-\(L\) block contains at most one triple.

For \(F=f_h\), the argument also permits \(\eta=1/(D\log_6 X)\): the extra term in \(\log(1/\eta)\) fits within \(O(E)\), so the exponent loss \(D\eta\) is \(o(1)\) and the additive log error is still \(o(\log X)\). Comparing \(\log\operatorname{rad}(f_h(n))\ge(h-1-o(1))\log n\) with \(\log f_h(n)-\log p\) gives \(p\le n^{1+o(1)}\). A common cube divisor would give \(p^3\mid f_h(n)\), yielding an upper radical bound of \(f_h(n)/p^2\) and the same contradiction as two primes.


## Both signs, and the exceptional lag four

For two shifts \(c,e\in\{-1,1\}\), cancellation from \(p^2\mid n!+c\) and \(p^2\mid(n+h)!+e\) gives \(p^2\mid P_h(n)-e/c\), where \(P_h(T)=\prod_{i=1}^h(T+i)\). The same spacing, prime bound and common-cube exclusion therefore apply jointly to both signs, except for opposite signs at lag four. The count here identifies triples \((n,h,p)\): either sign at the first row may realize a triple.

Indeed \(P_h+1\), if reducible, factors into monic nonconstant \(A,B\) with \(A(-i)=B(-i)\in\{-1,1\}\) for every \(i\). Thus \(A-B\) is identically zero, so \(P_h+1\) is a square. For \(h\ge5\) all \(h-1\) critical points of \(P_h\) are real, one between each pair of adjacent roots. The absolute value at the critical point is at least its value in absolute value at the midpoint. For the interval with midpoint \(-j-\tfrac12\) this is
\[
 \prod_{\ell=0}^{j-1}(\ell+\tfrac12)\prod_{\ell=0}^{h-j-1}(\ell+\tfrac12).
\]
The product is minimized at a central split (move one factor from the longer to the shorter product); and the central minimum is increasing with \(h\), with value \(45/32>1\) at \(h=5\). Thus \(P_h+1\) is squarefree. The cases \(h=1,2,3\) follow by degree parity and the quadratic discriminant for \(h=2\). Translates with different lags or different starts are distinct as before, and the two sign choices for \(e/c\) differ by 2 at equal lag and start. The same radical packing now applies with either irreducible transfer polynomial.

At lag four, \(P_4(T)+1=(T^2+5T+5)^2\). An opposite-sign shared pair at a prime \(p>n+4\) occurs exactly when \(p\mid Y_n=n^2+5n+5\) and one of \(n!+1,n!-1\) already has the prime square. The exception is real: \(5!+1=11^2\) and \(9!-1=2999\cdot11^2\). There is at most one candidate prime at each start since two factors above \(n+4\) have product at least \((n+5)^2>Y_n\). A fixed prime has at most two candidate starts in \(1\le n<p-4\), and if there are two, their sum is \(p-5\), by the sum of the two quadratic roots. Also writing \(p=n+a\) shows that \(p\mid a^2-5a+5>0\) for \(a\ge5\), so \(a>\sqrt p+5/2\).

**Positive-density exclusion of the exception.** For every fixed \(\epsilon>0\), a positive lower density of \(n\) satisfy \(P^+(Y_n)\le n^{153/178+\epsilon}\), where \(P^+\) denotes the largest prime factor. In particular a positive lower density of starting rows have no common prime square to any lag in the growing range of this note, for any pair of signs, including the previously exceptional choice. This also gives \(\gg X\) starting rows in every \([X,2X]\) for which the ten values \((n+j)!\pm1,\ 0\le j\le4\), share no prime square between any distinct pair: all nonexceptional bad pairs in these five rows form a union of five sets of size \(o(X)\), and the only exceptional pair must start at \(n\).

Here is the density calculation. Put \(\beta=25/178\), and choose \(0<\tau<\min(\beta/8,\epsilon/20)\). Take split primes \(p_1,p_2,q\) for \(\mathbb Q(\sqrt5)\) in the respective exponent intervals
\[
 (1/2-4\tau,1/2-3\tau),\quad
 (1/2-2\tau,1/2-\tau),\quad
 (\beta-4\tau,\beta-3\tau)
\]
relative to \(X\). Set \(m=4p_1p_2\). Apply [de la Bretèche–Drappeau, Theorem 5.2](https://drappeau.perso.math.cnrs.fr/documents/friable-consec-jems-prefinal-fix1.pdf) with discriminant parameter \(5\), first modulus variable \(m\), second modulus variable \(q\), and a nonnegative nonzero smooth weight \(V(k/X)\) supported in \(2.2<k/X<3.8\). The coefficient of each modulus \(m\) is 0 or 1 because the prime windows are disjoint. Both moduli are coprime to one another. In their dyadic-size variables \(M,N\), one has \(M\ll X^{1-4\tau}\), \(M\gg X^{1-6\tau}\), \(N\ll X^{\beta-3\tau}\). The first error \(X^{1/2+\eta}M^{1/2}\) saves a power of \(X\); the second \(X^{1+\eta}N^{3/2-\theta}M^{-1/4+\theta/2}\) does also, because
\[
 \min_{0\le\theta\le7/64}\frac{1/4-\theta/2}{3/2-\theta}=\beta
 \quad\text{and}\quad \beta-3\tau<\beta(1-6\tau).
\]
Here \(\eta>0\) is taken sufficiently small. There are only \(O((\log X)^2)\) boxes. Thus the weighted number of triples of such primes and integers \(k\) with \(4p_1p_2q\mid k^2-5\) is, up to \(o(X)\),
\[
 X\widehat V(0)\sum_{p_1,p_2,q}\frac{16}{4p_1p_2q}\ \gg_\epsilon X.
\]
The root count 16 uses two roots at 4 and two at each of the three split primes. The three reciprocal-prime sums have positive limits by the prime number theorem in progressions modulo 5. The divisibility at 4 forces \(k\) odd, so \(n=(k-5)/2\in[X,2X]\) and \(p_1p_2q\mid Y_n\). The other cofactor is \(O(X^{1-\beta+10\tau})\), because \(Y_n=O(X^2)\) and \(p_1p_2q\ge X^{1+\beta-10\tau}\). Every selected prime is smaller than \(X^{1/2}\); consequently \(P^+(Y_n)\le n^{1-\beta+\epsilon}\) for large \(X\). A single \(n\) contributes boundedly many prime triples since each selected prime exceeds \(X^{\beta-4\tau}\) and \(Y_n=O(X^2)\). This proves the positive-density claim. It is not a squarefreeness result for any one factorial shift.


## A short first-contact corridor on the same rows

The positive-density set can additionally avoid even *prime* divisors in a small square-root corridor above its starting row, for both signs. Fix \(C>0\). If \(p\mid n!\pm1\) and \(n<p\le n+1+C\sqrt n\), write \(k=p-1-n\le C\sqrt n\). Wilson reflection gives \(k!\equiv \pm(-1)^k\pmod p\), so for \(k\ge2\) the prime divides \((k!)^2-1\). Also \(p\ge(k/C)^2\). For each growing \(k\), the number of distinct such primes is at most
\[
 \frac{\log((k!)^2-1)}{2\log(k/C)}=(1+o(1))k.
\]
The finitely many small \(k\ge2\) contribute a bounded count, and \(k=0,1\) contribute \(O(X/\log X)\) starts up to \(X\), since \(n\) is then at distance 1 or 2 from a prime. Summing \(k\le C\sqrt X\) bounds the number of exceptional starts up to \(X\) by \((C^2/2+o(1))X\) for both signs, or \((C^2/4+o(1))X\) for either sign separately (for fixed sign only one of \(k!\pm1\) is relevant). Choose \(C>0\) small enough relative to the positive proportion proved above on \([X,2X]\). A positive proportion then simultaneously has no such nearby prime divisor and no shared prime square with any lag in the stated growing range. Isolated prime squares at primes further above \(n\) remain uncontrolled.
