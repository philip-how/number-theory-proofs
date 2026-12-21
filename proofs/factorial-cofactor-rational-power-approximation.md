# Rational power neighborhoods of shifted-factorial cofactors

AI-assisted proof note, 22 December 2026. This uses the machine-checked [effective abc theorem](https://math.mit.edu/~drew/abc/#effectiveabc) (Alpöge, Anonymous and collaborators; see the verification page for precisely the checked statements). The estimates restrict the cofactor of an actual repeated divisor; they do not exclude arbitrary isolated square divisors of a fixed \(n!+c\).

## Statement

Fix \(c\ne0\) integral. Put \(B=n!\), \(N=B+c>0\), \(F=\log B\), and let \(R\) be any powerful divisor of \(N\), meaning \(R=1\) or every prime dividing \(R\) occurs in \(R\) to exponent at least two. Write \(A=N/R\). Fix coprime positive integers \(s,d\) with \(s>d\), and let \(\beta=d/s\in(0,1)\). Then \(\log A\sim F\) uniformly in \(R\). Put \(Z=(B/R)^\beta\).

For every fixed \(\Lambda>0\), uniformly for positive integers \(q,u\) with \(u\le A^\Lambda\),
\[
\left|Z-\frac q u\right|
\gg_{c,s,d,\Lambda}
 \frac{Z}{\operatorname{rad}(uq)}
 \exp\!\left(-C_{c,s,d,\Lambda}\frac{F}{\log\log\log F}\right).
\]
In particular, for every fixed \(\varepsilon>0\),
\[
\left|Z-\frac q u\right|\gg_{c,s,d,\Lambda,\varepsilon} \frac{A^{-\varepsilon}}{u^2}.
\]
One does not need to reduce \(q/u\) before applying these bounds.

For the cofactor itself, if
\[
u^2\le R A^{1-\beta-\delta}
\]
with fixed \(\delta>0\), then for all sufficiently large \(n\),
\[
\left|A^\beta-\frac q u\right|\gg_{c,s,d,\delta,\varepsilon} A^{-\varepsilon}/u^2,\qquad
\left|A-\left(\frac q u\right)^{s/d}\right|
 \gg_{c,s,d,\delta,\varepsilon} A^{1-\beta-\varepsilon}/u^2 .
\]
Thus already with \(u=1\), \(A\) cannot lie in a power-thinner neighborhood of an integral \(s/d\)-th power than the scale \(A^{1-d/s-o(1)}\). For example, if \(p^2\mid n!+c\) and \(A=(n!+c)/p^2\), this excludes \(|A-q^{3/2}|\le A^{1/3-\varepsilon}\) for any fixed \(\varepsilon>0\), as well as the square neighborhood \(|A-q^2|\le A^{1/2-\varepsilon}\). The result also applies to the entire powerful part, when there is one.

## The height estimate and the powerful part

The verified theorem \(\texttt{log_radical_bound}\) states that for a coprime positive sum triple of largest term \(C\), its log radical exceeds \((1-\eta)\log C\) once \(\log C\) exceeds the explicitly specified height threshold for \(\eta\). See [the statement and definitions](https://math.mit.edu/~drew/abc/#effectiveabc). In particular, if \(\log C=O(F)\), then
\[
\log C-\log\operatorname{rad}(\text{triple})
 \ll \frac{F}{\log\log\log F}.
\]
Indeed, the third logarithm of the specified threshold is \(O(1/\eta)\). Take \(\eta=C_0/\log\log\log F\) for sufficiently large absolute \(C_0\), so that the threshold is at most \(F^{1/2}\) for large \(F\). Below threshold use the trivial deficit bound \(F^{1/2}\); above it use the theorem. Equivalently, for results allowing an error \(o(F)\), it suffices to hold \(\eta>0\) fixed and then send it to zero.

Apply this to \(B+c=N\), separating the sign of \(c\) and reducing by a gcd at most \(|c|\). The log radical is bounded by
\[
O_c(n)+\log A+\log\operatorname{rad}(R)
 \le F+O_c(n)-\tfrac12\log R ,
\]
where \(\log\operatorname{rad}(B)=O(n)\) by Chebyshev, and the last step uses powerfulness. It follows that
\[
\log R\ll_c F/\log\log\log F,\qquad
\log A=F+O_c\bigl(F/\log\log\log F\bigr).
\]

## The gcd cancellation

It is enough to consider \(w=q/u\) with \(Z/2<w<2Z\); otherwise the distance is already at least \(Z/2\). Compare the two positive integers
\[
X=B^d u^s,\qquad Y=R^d q^s,\qquad D=X-Y,\qquad g=\gcd(X,Y).
\]
Here \(D\ne0\) for large \(n\). By Bertrand's postulate there is a prime \(\ell\in(n/2,n]\); for fixed \(c\) it does not divide \(c\), so \(v_\ell(B)=1\) and \(v_\ell(R)=0\). Equality of \(X,Y\) would force \(s\mid d\) by comparing their valuations at \(\ell\).

We have \(\log\max(X,Y)=O_{c,s,d,\Lambda}(F)\). The primitive positive sum triple formed by \(X/g,Y/g,|D|/g\) has log radical at most
\[
\log\operatorname{rad}(B)+\log\operatorname{rad}(R)
+\log\operatorname{rad}(uq)+\log|D|-\log g .
\]
The \(-\log g\) cancels the identical term in the lower bound \(\log(X/g)\) for primitive height. By the log-deficit estimate and the powerful-part bound,
\[
\frac{|D|}{X}
 \gg_{c,s,d,\Lambda}
 \frac{1}{\operatorname{rad}(uq)}
 \exp\!\left(-C_{c,s,d,\Lambda}\frac F{\log\log\log F}\right).
\]
But \(|D|/X=|Z^s-w^s|/Z^s\ll_s |Z-w|/Z\), giving the first result. Also \(\operatorname{rad}(uq)\le uq\ll u^2Z\), proving the displayed approximation bound.

Finally
\[
|Z-A^\beta|\ll_{c,s,d}R^{-1}A^{\beta-1}.
\]
Under the prescribed limit on \(u^2\), this is \(O(u^{-2}A^{-\delta})\), negligible relative to the bound for \(Z\) if the power loss is chosen smaller than \(\delta\). The first inequality for \(A^\beta\) follows, and the mean value theorem gives the second whenever \(q/u\) is comparable to \(A^\beta\). Farther away the claimed power difference is automatic. This argument does not assume that the cofactor is itself a prime or squarefree.


## Fixed algebraic scaling

The fixed-field three-term case of the checked [sharp higher abc theorem](https://math.mit.edu/~drew/abc/#sharphigherabc) gives a corresponding real algebraic statement. Fix a positive real algebraic \(\lambda\), let \(K=\mathbb Q(\lambda^d)\), \(D_K=[K:\mathbb Q]\), and set \(Z_\lambda=(B/(\lambda R))^\beta\) at the chosen real embedding. For polynomially bounded \(u\), every fixed \(\varepsilon>0\) gives
\[
\left|Z_\lambda-\frac q u\right|
\gg_{\lambda,c,s,d,\Lambda,\varepsilon}
 A^{-\varepsilon}\frac{Z_\lambda}{\operatorname{rad}(uq)^{D_K}} .
\]
When \(D_K\beta<1\), this in particular excludes, for fixed \(\delta>0\) and \(u^{2D_K}\le R A^{1-D_K\beta-\delta}\), approximations closer than the following scale:
\[
\left|A-\lambda(q/u)^{s/d}\right|
\gg A^{1-D_K\beta-\varepsilon}/u^{2D_K}.
\]
If the numerator and denominator have smaller radicals, the same conclusion is available in the form \(A^{1-\varepsilon}/\operatorname{rad}(uq)^{D_K}\) under \(\operatorname{rad}(uq)^{D_K}\le R A^{1-\delta}\), whenever \(q/u\) is comparable to \(Z_\lambda\).

To prove this, multiply by one fixed integer \(b>0\) making \(\mu=b\lambda^d\) integral. Use
\(X=bB^d u^s\), \(Y=\mu R^d q^s\) in \(K\), and \(\Delta=X-Y\).
Equality is impossible if \(\lambda^d\) is irrational; when it is rational, use the same Bertrand prime beyond the fixed numerator and denominator of \(\lambda^d\). With \(w=q/u\) comparable to \(Z_\lambda\), all conjugates of \(\Delta\) are \(O_\lambda(X)\), while at the chosen embedding \(|\Delta|\ll_\lambda X|Z_\lambda-w|/Z_\lambda\). Thus
\[
\frac{\log|\operatorname{Norm}_{K/\mathbb Q}\Delta|}{D_K}
 \le \log X+\frac1{D_K}\log\frac{|Z_\lambda-w|}{Z_\lambda}+O_\lambda(1).
\]
The absolute projective height is at least \(\log X-\log N\mathfrak g/D_K\), where \(\mathfrak g=(X,Y)\). The radical is at most the left side of the norm bound minus \(\log N\mathfrak g/D_K\), plus \(\log\operatorname{rad}(BRuq)+O_\lambda(1)\): for rational primes, the sum of the normalized log norms of primes over them is at most their log. Take \(F=E=K\) in the three-term theorem so the relative charge is zero and the base-field term is fixed. Its arbitrary exponent slack, \(h=O(F)\), and \(\log\operatorname{rad}(BR)=o(F)\) prove the first inequality after the ideal gcd cancels. The real shift displacement is \(O_\lambda(R^{-1} A^{\beta-1})\). Comparing it with the lower bound and applying the mean value theorem gives the claimed transfers; far outside the comparable range the cofactor estimate is immediate. Only one archimedean embedding contributes the small difference, which explains \(D_K\) in the exponent.


## Stronger effective size bound for every repeated prime

The independently verified [Alpöge–Anonymous–Claude rational statement](https://math.mit.edu/~drew/alpoge-anon-claude/) gives the more favorable explicit bound with exponent increment \(1/(j+1)\) and multiplier \(T_3(12j+90)\), where \(T_0(t)=t,\ T_{i+1}(t)=2^{T_i(t)}\); see [the exact formal statement](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/statements/AbcInequalityRationals.lean). Choose \(j=(\log\log n)/(12\log2)+O(1)\), rounded downward so that \(\log T_3(12j+90)\le\sqrt n\); this is obtained by taking two base-two logarithms after the logarithm of the multiplier. Applied to the primitive coprime triple from \(n!+c=N\), this yields
\[
\log\frac{N}{\operatorname{rad}(N)}
 \le (12\log2+o(1))\,\frac{\log(n!)}{\log\log n}.
\]
Indeed the gcd is bounded in terms of \(c\) and the extra log radical from \(n!\) and \(c\) is \(O_c(n)\), negligible on the displayed scale. Thus every actual \(p^e\mid N\), \(e\ge2\), obeys the same bound on \((e-1)\log p\), and every powerful divisor \(R\) obeys twice this bound on \(\log R\). This excludes only the upper height range, not intermediate square divisors. For fixed power exponents and denominator cutoff \(\Lambda\), the same rational input replaces the loss \(O(F/\log\log\log F)\) in the rational comparison by \(O(F/\log\log n)\), since the unreduced comparison height remains \(O(F)\).
