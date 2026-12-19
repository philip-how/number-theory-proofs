# A radical bound for every nontrivial two-term split of a shifted factorial

*AI-assisted proof note, using the [independently checked SharpHigherABC theorem](https://math.mit.edu/~drew/abc/) of OpenAI's abc/Vojta work. The argument below is not itself formalized.*

Fix a nonzero integer \(c\). For every \(\delta>0\), all sufficiently large \(n\) have the following property: if \(u,v\) are nonzero integers satisfying
\[
 u+v=n!+c,\qquad \operatorname{rad}(uv)\le (n!)^{1-\delta},
 \tag{1}
\]
then \(\{u,v\}=\{n!,c\}\). The radical denotes the product of distinct positive primes of a nonzero signed integer. There is no sign or size restriction on the summands. The exception is necessary, since \(\operatorname{rad}(n!c)=\exp(O_c(n))\).

A stronger consequence for two powers allows arbitrary signs and cancellations. Fix \(d,e\ge2\) with \(1/d+1/e<1\), and a finite set of rational primes \(\mathcal S\). For every fixed \(\eta>0\), there are no large solutions
\[
 n!+c=B(S_1+S_2),\qquad S_1,S_2\in\mathbb Z\setminus\{0\},\quad
 1\le B\le H^{1-\eta},\qquad H=\max(n!,|BS_1|,|BS_2|),
 \tag{2}
\]
where each \(p\notin\mathcal S\) dividing \(S_1\) has valuation at least \(d\), and each \(p\notin\mathcal S\) dividing \(S_2\) has valuation at least \(e\). In particular this excludes \(S_1=aX^d,S_2=bY^e\) with fixed nonzero integer coefficients and nonzero arguments, even without bounds on the separate magnitudes. Any fixed power saving of \(B\) below \(n!+c\) suffices, and without a cap on \(B\), any such decomposition has \(B=(n!+c)^{1-o(1)}\) and \(H=(n!+c)^{1+o(1)}\). This includes the exclusion for every powerful multiplier \(B\) without an imposed cap, by the [checked abc size reduction](factorial-all-size-cofactor-classification-abc.md#1-a-radical-reduction-for-powerful-multipliers). The result is about additive decompositions, not arbitrary square divisors.

## 1. Higher abc forces a fixed algebraic curve

Fix \(\delta\) and apply SharpHigherABC with four terms, both fields \(\mathbb Q\), and a sufficiently small fixed \(\epsilon>0\), to
\[
  (n!,c,-u,-v).
\]
The projective height is at least \(\log(n!)-\log|c|\), since the integer coordinate gcd divides \(c\). The logarithmic radical is at most
\[
 \log\operatorname{rad}(n!)+\log\operatorname{rad}(|c|)+\log\operatorname{rad}(uv)
 \le (1-\delta)\log(n!)+O_c(n).
\]
The relative ramification charge is zero and the base-field cost is constant. Thus (1), for large \(n\), forces \(P(n!,c,-u)=0\) for the fixed nonzero homogeneous exceptional polynomial \(P\) supplied by the theorem. It is important that the theorem only applies **outside** that exceptional set. Homogeneity and \(c\ne0\) ensure the polynomial \(P(x,c,-y)\) in \(x,y\) is not identically zero: for each pair of powers of \(x,y\) the power of the middle variable is uniquely determined by the total degree. We next control its integral points with factorial first coordinate.

## 2. Factorial points on a fixed plane curve

Using fixed-number-field abc, the integer points \((n!,u)\) on a fixed nonzero polynomial equation in two variables eventually lie on finitely many graphs \(u=Q(n!)\) with \(Q\in\mathbb Q[T]\). Here and below, a finite list of exceptional row indices may be discarded.

Work with one geometrically irreducible component over \(\mathbb Q\); geometric components not defined over \(\mathbb Q\) contribute rational points only in the finite intersections of distinct conjugates. Discard singular points and components with constant first coordinate. Let \(C\) be the smooth projective normalization and \(D\) its set of geometric poles of either coordinate \(x,y\). The smooth rational points in question lift to the normalization of the affine curve. This normalization is finite over the affine coordinate ring, so after clearing fixed denominators the lifts are integral on a fixed model outside a finite set of primes. If \(C\) has positive genus, its integral points are finite by Siegel's theorem (see [Müller's integral-specialization formulation](https://archive.numdam.org/articles/10.5802/aif.1907/)). Otherwise the rational points give \(C\simeq\mathbb P^1_\mathbb Q\).

In genus zero let \(Z\) be the set of geometric zeros of \(x\). If \(D\cup Z\) has at least three distinct points, choose three and send them to \(0,1,\infty\) by a fractional linear parameter \(t\) over a fixed number field \(K\). All of \(t,t^{-1},1-t,(1-t)^{-1}\) are regular on the complement of \(D\cup Z\). This open curve is the affine normalization with \(x\) inverted; the four functions are integral over \(K[x,x^{-1},y]\). At an evaluation \(x=n!,y\in\mathbb Z\), they are thus integral at all prime ideals outside a fixed finite set and the primes over rational \(p\le n\): use a monic integral relation and omit the fixed coefficient denominators. Consequently \(t\) and \(1-t\) are units there, and the logarithmic radical of \((t,1-t,-1)\) is \(O(n)\). The three coordinates are nonzero since the evaluation avoids \(D\cup Z\). Apply the three-term case of SharpHigherABC over \(K\), with the same base and extension field, to obtain \(h(t)=O(n)\). Indeed the tuple height is at least \(h(t)\), and the relative charge is zero. Yet \(x\) is a fixed rational function of \(t\), so \(\log(n!)=h(x)\le \deg(x)h(t)+O(1)\), a contradiction.

If \(D\cup Z\) has at most two points, there is exactly one zero and one pole of the nonconstant \(x\). Both are rational by uniqueness, so \(x=\lambda t^m\) with \(\lambda\in\mathbb Q^\times\), \(m\ge1\) and \(t\) a rational parameter. A prime in \((n/2,n]\) not dividing the numerator or denominator of \(\lambda\) forces \(m=1\) by taking valuations at \(x=n!\). Thus \(x\) itself is a coordinate, and \(y\) is a rational Laurent polynomial in \(x\) since its poles belong to \(\{0,\infty\}\). The negative-power part, if nonzero, cannot occur for arbitrarily large integer pairs: after clearing fixed coefficient denominators, it is the difference of two integers but nonzero and tends to zero. Hence \(y=Q(x)\) is a polynomial. Such a graph gives infinitely many integer-coordinate factorial points exactly when \(Q(0)\in\mathbb Z\); all nonconstant rational-coefficient terms are integral at \(x=n!\) for large \(n\).

## 3. A nonmonomial on a graph has a large radical

If a nonzero fixed rational polynomial \(Q(T)\) has a nonzero root \(\alpha\), then for \(x=n!\) with \(Q(x)\ne0\) an integer,
\[
 \log\operatorname{rad}(Q(x))\ \ge\ (1-o(1))\log x.                           \tag{3}
\]
Use the three-term case of SharpHigherABC over the fixed field \(K=\mathbb Q(\alpha)\), with base and extension field both \(K\); in this case the exceptional polynomial is \(1\) and the relative charge is zero. Apply it to \((x,-\alpha,\alpha-x)\). Its absolute logarithmic projective height is at least \(h(x/\alpha)\ge\log x-O_\alpha(1)\). At primes outside a fixed finite set, unequal coordinate orders can occur only over rational primes dividing \(x\) or \(Q(x)\): indeed \(Q(T)=(T-\alpha)Q_1(T)\) in \(K[T]\), and the coefficients are integral there. The total normalized contribution over a rational prime is at most \(\log p\). Consequently the logarithmic radical of the triple is at most \(\log\operatorname{rad}(x)+\log\operatorname{rad}(Q(x))+O_K(1)\), and \(\log\operatorname{rad}(x)=O(n)\). Letting the exponent allowance tend to zero in the resulting uniform estimates proves (2).

Back in (1), along any graph the summands are \(u=Q(x)\) and \(v=x+c-Q(x)\). If either polynomial has a nonzero root, (3) contradicts the radical budget for all large \(n\). A nonzero polynomial over \(\mathbb Q\) having no nonzero root is a monomial (constants included). If both these polynomials are monomials and their sum is \(x+c\) with \(c\ne0\), they must be \(x,c\) in either order. This proves the theorem.


## 4. The signed full-summand consequence

For (2), take \(u=B S_1\), \(v=B S_2\) and let \(H=\max(n!,|u|,|v|)\). With \(\theta=1/d+1/e<1\) the fullness hypotheses give
\[
 \operatorname{rad}(uv)\ll_{\mathcal S} B\,|S_1|^{1/d}|S_2|^{1/e}
 \le C_{\mathcal S}B^{1-\theta}H^\theta
 \ll_{\mathcal S,c} H^{1-\eta(1-\theta)}.
\]
The tuple height is \(\log H+O_c(1)\). Thus even when \(|u|,|v|\) are far larger than \(n!\), the same four-term argument forces the fixed curve and then a graph \(u=Q(x)\), \(v=R(x)=x+c-Q(x)\) for \(x=n!\).

Consider a nonzero root \(\alpha\) of \(Q\) other than \(-c\). Take a fixed splitting field of \(QR\). The proof of (3), before bounding by the radical of \(Q(x)\), gives normalized log weight \((1-o(1))\log x\) for the primes dividing \(x-\alpha\) outside a fixed set. The total positive normalized log valuation mass is at most \(\log x+O(1)\): take the norm of \(x-\alpha\), whose negative valuations are uniformly bounded on a fixed denominator set. Therefore all but \(o(\log x)\) of the prime-ideal weight is at places of valuation exactly one. Enlarge the fixed set to omit ramification, coefficient primes, \(\mathcal S\), primes where distinct roots coincide, and primes dividing the fixed nonzero \(\alpha+c\). If \(\alpha\) has multiplicity \(j\), then each remaining valuation-one prime ideal gives \(v_p(u)=j\) at its rational prime \(p\). Since \(x+c\not\equiv0\) there, \(p\nmid B\). The fullness of \(S_1\) forces \(j\ge d\). At a zero root, use a prime in \((n/2,n]\) outside the fixed set and the nonzero constant term of \(Q(T)/T^j\), where \(j\) is the multiplicity at zero. It cannot divide \(c\) or \(B\), and it gives the same conclusion. Likewise all roots of \(R\) other than \(-c\) have multiplicity at least \(e\).

If \(Q,R\) are coprime, neither vanishes at \(-c\), and polynomial abc gives a contradiction. In fact for \(m=\max(\deg Q,\deg R,1)\),
\[
 m\le\#\{\text{distinct roots of }QR(x+c)\}-1
   \le \deg Q/d+\deg R/e\le\theta m<m.
\]
For this application the Mason–Stothers inequality follows from the nonzero polynomial \(Q'R-QR'=Q'(x+c)-Q=R-R'(x+c)\): at each root of \(QR(x+c)\) of multiplicity \(k\) it vanishes to order at least \(k-1\). Its degree bounds give the inequality.

Any common root is \(-c\). In that case write \(Q=(x+c)F\), \(R=(x+c)G\), where \(F+G=1\). If \(F,G\) are nonconstant, they have equal degree \(r\); at most one can vanish at \(-c\). If one has a root there of multiplicity \(j\ge1\), polynomial abc gives \(r\le(r-j)/d+r/e<r\) if the root belongs to \(F\), or the symmetric bound if it belongs to \(G\). If neither vanishes there, the even stronger bound \(r\le r/d+r/e-1\) applies. Thus \(F,G\) are nonzero constants. On this proportional graph \(H\asymp x\), and \(S_1=F(n!+c)/B\). With \(D_0=(n!+c)/B\), the fullness of a fixed nonzero rational multiple of \(D_0\) gives \(\operatorname{rad}(D_0)\ll D_0^{1/d}\) by omitting finitely many coefficient primes. Ordinary abc on \(n!+c\) gives \(\operatorname{rad}(n!+c)\ge(n!+c)^{1-o(1)}\), whereas
\[
 \operatorname{rad}(n!+c)\le B\,\operatorname{rad}(D_0)
 \ll (n!+c)D_0^{-1+1/d}.
\]
This forces \(D_0=(n!+c)^{o(1)}\), contrary to \(B\le H^{1-\eta}\). This completes the signed corollary. No claim is made about unrestricted sums of squares, where \(\theta=1\).

## 5. Arbitrary sub-full multipliers for a fixed leading coefficient

The same radical theorem holds for \(u+v=K(n!+c)\) with a fixed nonzero integer \(K\), with trivial split \(\{K n!,Kc\}\). Simply use the four terms \((K n!,Kc,-u,-v)\). The curve is still in \(x=n!,u\), since \(P(Kx,Kc,-u)\) is nonzero by homogeneity; the final graph polynomials sum to \(K(x+c)\). All radical and height bounds change by fixed constants.

Consequently, for fixed \(d\ge2\), fixed nonzero leading coefficient \(a\), fixed nonzero \(c\), and fixed \(0<\eta<1\), there are no large solutions
\[
 n!+c=Bf(Y),\qquad 1\le B\le(n!+c)^{1-\eta},
 \qquad \deg f=d,\quad {\rm lc}(f)=a,\quad
 \|f\|_\infty\le(n!+c)^{\eta/(100d^2)}.
\]
There is no assumption on \(\operatorname{rad}(B)\). To see this, put \(N=n!+c\), \(W=N/B\), \(K=d^d a^{d-1}\), \(L(T)=daT+[T^{d-1}]f\), and \(R=K f-L^d\) as in the [depressed-power normalization](factorial-all-size-cofactor-classification-abc.md#2-excluding-a-nonzero-residual). For even \(d\), the leading coefficient must be positive for large \(Y\). Since \(W\ge N^\eta\), the leading term dominates, \(|Y|\asymp W^{1/d}\), and \(|L(Y)|\asymp W^{1/d}\). Write
\[
 K N=u+v,\qquad u=B L(Y)^d,\quad v=B R(Y),
 \qquad \deg R\le d-2.
\]
For \(v\ne0\),
\[
 \operatorname{rad}(uv)\le B\,|L(Y) R(Y)|
       \ll_{d,a} B\,\|f\|_\infty^d W^{1-1/d}
       \le N^{\,1-\eta/d+\eta/(100d)}
\]
up to a fixed factor. By the scaled radical theorem this split must be trivial. Since \(|u|\asymp N\), it would force \(B L(Y)^d=K n!\). A prime in \((n/2,n]\) avoiding \(Kc\) cannot divide \(B\mid N\), and its valuation one in \(n!\) makes the equality impossible. If \(v=0\), then \(K N=B L(Y)^d\), giving \(\operatorname{rad}(N)\ll_{K}B|L(Y)|\ll N/W^{1-1/d}\); ordinary abc on \(n!+c\) contradicts this power deficit. The same statement holds with \(a\) in a fixed finite menu.
