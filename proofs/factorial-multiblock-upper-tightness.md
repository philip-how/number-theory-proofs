# Multiblock upper tightness and the sparse nine-factor consecutive cube family

AI-assisted proof note, 22 December 2026. These are unconditional results on factorial products, adjacent to Erdős–Graham's higher-power factorial classes, not solutions of the fixed-shift squarefree cases of Erdős #1102.

## 1. Upper-block tightness for any bounded factorial weight

Let \(r\ge2\) and \(K\ge1\) be fixed. Consider arbitrary representations
\[
            \prod_{j=1}^k(a_j!)^{e_j}=\square_r,\qquad
            n=a_1>\cdots>a_k\ge2,\quad
            1\le e_j<r,\quad \sum_j e_j\le K .
\]
For the integer-label profile \(w(t)=\sum_{a_j\ge t}e_j\), define the upper nonzero block to be the maximal consecutive support interval containing \(n\) on which \(w(t)\not\equiv0\bmod r\). Then its length is **tight in density**, uniformly over all these representations: for each diverging integer \(h(X)\le\log X\), all but \(o(X)\) endpoints \(n\in[X,2X]\) admit no representation whose upper nonzero block has length at least \(h(X)\). Equivalently for any \(\eta>0\), a fixed length bound \(H_0=H_0(r,K,\eta)\) suffices outside upper limiting proportion at most \(\eta\) of endpoints.

This generalizes the [two-block upper-length argument](factorial-weighted-2r-density.md#2-tight-upper-lengths-in-density) to any fixed number of lower blocks. The crucial observation is that a lower block can host at most one of many **pairwise coprime** large-prime anchors. The analytic inputs are the [pointwise bounded-bank support theorem](factorial-short-blocks-yudin-question-8-2.md) and the uniform [Matomäki–Radziwiłł short multiplicative averages theorem](https://annals.math.princeton.edu/wp-content/uploads/annals-v183-n3-p06-p.pdf).

The support theorem gives a common total nonzero-support length \(L_X=X^{o(1)}\) for every representation under consideration. In particular there are at most \(K\) such consecutive support intervals. Choose a fixed \(0<\alpha<1/2\) and a fixed large threshold \(B\); put \(W=\prod_{q\le B,\ q\text{ prime}}q\). Call a label \(u\in[X-h,2X]\) an anchor if
\[
                  (u,W)=1,\qquad P^+(u)>X^{1-\alpha}.
\]
Its largest prime is unique and occurs at exact valuation one for large \(X\). The long mean of the anchor indicator on \([X,2X]\) is \(\gg\alpha\varphi(W)/W\). For instance count \(u=ap\) over \(a\le X^\alpha/2,(a,W)=1\), and primes \(p\in[X/a,2X/a]\). The prime number theorem applies uniformly throughout, no value is double-counted, and \(\sum_{a\le X^\alpha/2,(a,W)=1}1/a\sim\alpha(\varphi(W)/W)\log X\). The indicator is the difference of the two bounded completely multiplicative functions \(1_{(u,W)=1}\) and \(1_{(u,W)=1,\ P^+(u)\le X^{1-\alpha}}\). Thus the short-averages theorem implies that for all but \(o_{\alpha,W}(X)\) endpoints the last \(h\) labels contain at least \(\rho h\) anchors, where \(\rho\gg\alpha\varphi(W)/W>0\).

Consider the graph on these anchors with an edge when their gcd exceeds 1. Every such edge has a common prime \(q>B\) dividing the difference of the two labels, hence \(q<h\). Averaging over the endpoints, the number of pairs of positions at difference divisible by \(q\) is at most \(h^2/q\), and for a specified such pair the proportion of endpoints where both labels are divisible by \(q\) is at most \(1/q+O(1/X)\). Thus the mean number of conflict edges, even counting pairs of nonanchors, is at most
\[
 h^2\sum_{q>B}q^{-2}+O\left(\frac{h^2}{X}\sum_{q\le h}\frac1q\right)
              \ll h^2/B+o(h^2).
\]
Markov's inequality shows that outside a proportion \(O_K(1/(B\rho^2))+o(1)\) of endpoints the number of edges is at most \(\rho^2 h^2/(4K)\). Since \(\varphi(W)/W\asymp1/\log B\), that exceptional proportion can be made arbitrarily small by increasing the fixed \(B\). The elementary independent-set inequality \(\alpha(G)\ge v(G)^2/(v(G)+2e(G))\) (or Turán's theorem) then gives at least \(K+1\) pairwise coprime anchors on the typical interval, for large \(X\).

Suppose its last \(h\) labels were all in the upper nonzero block of a permitted representation. For each of the pairwise coprime anchors \(u=bp\), its prime \(p>X^{1-\alpha}\) exceeds \(L_X\), so it divides no other label in this upper block, occurs exactly once at \(u\), and has a nonzero residue in the weighted exponent. Some lower nonzero support block must contain a multiple \(v=ap\) of \(p\), to cancel that residue. The lower label has \(0<a<b\le2X^\alpha\).

If two of these anchors \(u=bp,u'=b'p'\) were assigned to the same lower block, then for its multiples \(v=ap,v'=a'p'\) we would have \(|v-v'|\le L_X\), and \(|u-u'|\le h\). It follows that
\[
 \left|\frac ab-\frac{a'}{b'}\right|
 =\left|\frac vu-\frac{v'}{u'}\right|
 \ll\frac{L_X+h}{X}=X^{-1+o(1)}.
\]
Unequal such rationals are separated by at least \(1/(bb')\gg X^{-2\alpha}\), so the fractions coincide. Their common reduced denominator divides both \(u,u'\), hence equals one by coprimality. This is impossible because the common fraction lies strictly between zero and one. Thus distinct anchors require distinct lower nonzero blocks, but there are at most \(K\) of them. This contradiction proves the asserted density bound after letting fixed \(B\to\infty\). The fixed-threshold tightness assertion follows by the standard diagonal choice of \(h(X)\), increasing arbitrarily slowly if necessary.

This argument does not establish joint tightness of all lower blocks: those lower endpoints are selected by the representation, and could lie in exceptional sets with many lower-parameter choices. The distinction is important when three or more nonzero blocks remain.

## 2. Nine distinct factorials in three consecutive triples

Consider the most economical local pattern for a nine-factor cube, namely a product of three groups of consecutive factorial arguments:
\[
 (n-2)!(n-1)!n!\;
 (m-2)!(m-1)!m!\;
 (l-2)!(l-1)!l! = \square_3,
\]
where \(n-2>m>m-2>l\), \(l-2\ge2\). Then the set of possible top arguments \(n\le X\) has density zero. This holds for **all** relative sizes of \(m,l\), not only comparable-sized blocks. It does not yet exclude arbitrary nine-factor products with nonconsecutive arguments within a group. In the affine setting, the [fifteen-factor sharp theorem](factorial-affine-sharp-cubes.md) already excludes nine factors even with nonconsecutive bounded grid patterns; the present statement is instead about arbitrary individual integer triples and their endpoint density.

Cancel the obvious cubes. Each consecutive triple leaves \(n(n-1)^2\), and similarly for the other two groups. Put
\[
  A=nml,\quad B_0=(n-1)(m-1)(l-1).
\]
The cube condition is equivalent to \(A/B_0=(a/b)^3\), with coprime positive integers \(a>b\), so \(A=g a^3,\ B_0=g b^3\) for a positive integer \(g\). Write
\[
     R=\frac{n}{\operatorname{rad}(n)}
       \frac{n-1}{\operatorname{rad}(n-1)}.
\]
Outside a set of arbitrarily small upper density \(R\) is bounded by a fixed constant. Indeed \(n/\operatorname{rad}(n)\le Z_2(n)^2\), where \(Z_2(n)\) is the square-root of the square part of \(n\); integers with \(Z_2(n)>T\) have count \(O(X/T)\) up to \(X\) by summing multiples of \(u^2\), \(u>T\). We fix a bound on \(R\) and show the exceptional representation count within this bound is \(o(X)\).

Let \(D_1,D_2\) be the reduced denominators of \(a/n\) and \(b/(n-1)\), respectively. They divide \(n,n-1\), so are coprime. For a prime dividing \(n\), either it divides \(a\), in which case the part of its valuation remaining in \(D_1\) is at most \(v_p(n)-1\), or it does not, in which case the entire \(n\)-valuation divides \(g\) because \(n\mid ga^3\). The same reasoning at \(n-1\) gives
\[
                  D_1D_2\mid gR.
\]
On the other hand, \(D_1\ge n/a,\ D_2\ge(n-1)/b\). Since \(g=nml/a^3\), combining yields
\[
                    (n-1)a^2/b\le Rml .
\]
The ratio \(a/b=(A/B_0)^{1/3}\) is strictly below \(l/(l-1)\), because \(m,n>l\), and is strictly greater than one. Thus \(a>l\), \(a-b<a/l\), and the displayed inequality gives
\[
                l\le a\le Rl,\qquad m\ge (n-1)/R.
\]
In particular \(b\asymp_R l\), \(1\le a-b\le R\), and
\[
 g\le nm/l^2,\qquad D_1,D_2\asymp_R n/l.
\]
The latter follows from their individual lower bounds \(n/a,(n-1)/b\) and the upper bound \(D_1D_2\le gR\).

The two fractions \(a/n\) and \(b/(n-1)\) are different. Otherwise their common value would be the positive integer \(a-b\), giving \(ml=g(a-b)^3 n^2\ge n^2\), impossible because both lower indices are smaller than \(n\). Separation of reduced rationals gives
\[
 1\le gR\,\left|\frac an-\frac b{n-1}\right|
       \le gR\left(\frac{a-b}{n}+\frac{b}{n(n-1)}\right)
       \ll_R m/l^2 .
\]
Consequently \(l\ll_R\sqrt m\le C_R\sqrt n\).

Now put \(u=n/D_1=\gcd(a,n)\), \(v=(n-1)/D_2=\gcd(b,n-1)\). Both are comparable to \(l\) within constants depending only on the fixed bound on \(R\). We have
\[
 a=a_0u,\quad b=b_0v,\quad a_0u-b_0v=d,
 \qquad 1\le a_0,b_0,d\ll_R1.
\]
Here \(d=a-b\), not the fixed shift from Erdős #1102. In particular \(u\ll_R\sqrt X\) and \(v\asymp_R u\). The congruences \(n=0\bmod u,\ n=1\bmod v\) have coprime moduli. For each fixed \(a_0,b_0,d,u\), the value of \(v\) is determined. The number of \(n\le X\) obeying these congruences is at most \(X/(uv)+1\ll_R X/u^2+1\).

If \(l\ge H\), summing these counts over the bounded choices of \(a_0,b_0,d\) and \(H/C_R\le u\le C_R\sqrt X\) gives
\[
                         O_R(X/H+\sqrt X).
\]
If \(l<H\), the integers \(a,b,l\) range over finitely many values depending on \(R,H\); since \(m\ge(n-1)/R\), as \(n\to\infty\) the ratio \(A/B_0\) tends to \(l/(l-1)\), strictly from above. None of those fixed rational cubes can coincide with such a ratio arbitrarily far out, including if it equals the limit. There are consequently only finitely many such \(n\) for bounded \(R,H\).

Divide the endpoint count by \(X\), let \(X\to\infty\), then \(H\to\infty\), and finally let the permitted bound on \(R\) increase. The density is zero, as claimed. The proof uses only elementary divisor bounds, rational separation, and CRT; in particular it needs no abc or independence assumption on nearby large prime factors.

Both results were independently checked by AI mathematical reasoning; no human review, formalization, or priority claim is asserted.


## 3. Two consecutive lower triples, with any upper triple

The density-zero conclusion of §2 holds more generally when **only the two lower groups are consecutive triples**, and the three upper factorial arguments are arbitrary distinct integers (with total nine distinct factorials, grouped in their decreasing order). This uses the uniform upper-block tightness of §1 and Kevin Ford's divisor-in-an-interval theorem, [*The distribution of integers with a divisor in a given interval*, Annals of Mathematics 168 (2008), Theorem 1(v)](https://arxiv.org/pdf/math/0401223). There is no abc input.

Fix an arbitrarily small target exceptional density. By §1 we may suppose the upper triple has fixed finite offsets outside that proportion. After removing its smallest factorial cubed, write the residual cube equation as \(A/B_0=(a/b)^3\) in lowest terms, where
\[
     A=U(n)ml,\qquad B_0=V(n)(m-1)(l-1),
\]
and \(U,V\) are the respective products of upper labels of residue exponents 1 and 2. They are monic products of disjoint consecutive linear factors with fixed offsets, degrees \(s,t\ge1\). Put \(g=A/a^3=B_0/b^3\). Outside an arbitrarily small extra endpoint density the repeated prime parts of every upper label are bounded, by the square-part estimate in §2. Hence \(U/\operatorname{rad}(U)\) and \(V/\operatorname{rad}(V)\) are bounded too: overlaps between different fixed-offset labels are at primes dividing their bounded nonzero differences. Likewise \(\gcd(U,V)\) is bounded, by multiplying the pairwise gcd bounds for every disjoint pair of labels.

For the reduced denominators \(D_a,D_b\) of \(a/U,b/V\), the argument of §2 gives \(D_a\mid g\,U/\operatorname{rad}(U)\) and \(D_b\mid g\,V/\operatorname{rad}(V)\). As their gcd divides the bounded \(\gcd(U,V)\), we have \(D_aD_b\ll g\). On the other hand they are at least \(U/a,V/b\), respectively. Substituting the two formulas for \(g\) gives
\[
 \frac{a^2}{b}\ll\frac{ml}{n^t},\qquad
 \frac{b^2}{a}\ll\frac{ml}{n^s}.
\]
Therefore
\[
 a\ll ml/n^{(2t+s)/3},\qquad b\ll ml/n^{(t+2s)/3}.
\]
Since \(a,b\ge1\) and \(ml\le n^2\), for all sufficiently large \(n\) the only allowed degree pairs are \((s,t)=(1,1),(2,2),(2,1),(1,2)\). The first is exactly §2. In the second, both \(a,b\) are bounded and \(ml\gg n^2\), so both lower endpoints grow proportionally to \(n\). The ratio \(A/B_0\) tends strictly from above to one, impossible for a fixed finite menu of rational cubes other than one, and also impossible for one itself.

For the mixed cases, invert the ratio if necessary so that \(U\) is a quadratic product of two consecutive labels and \(V\) a single label. The lower ratios may then both be inverted, but the numerator and denominator lower factors are still \(\asymp ml\); all bounds just obtained remain valid. For \(n\in[X,2X]\), expanding the fixed linear and quadratic products and the lower ratios gives
\[
        (a/b)^3=n+O(n/l),\qquad a\asymp bX^{1/3},
        \qquad b\ll ml/n^{5/3}\ll l/n^{2/3}.
\]
In particular \(b\ll X^{1/3}\), \(l\gg bX^{2/3}\), and
\[
                         |n-(a/b)^3|\ll X^{1/3}/b.          \tag{13}
\]
Define \(u=\gcd(a,U)\), \(v=\gcd(b,V)\). Since \(D_aD_b\ll g\), we get \(uv\gg UV/g\gg a^3/n\gg b^3\). The inequalities \(u\le a\ll bX^{1/3}\), \(v\le b\) imply
\[
                v\gg b^2/X^{1/3},\qquad u\gg b^2 .
\]
Also \((u,v)=1\) since \((a,b)=1\).

Fix small \(\epsilon>0\). For \(b\le X^{1/3-\epsilon}\), enumerate \(b\) and the \(O(bX^{1/3})\) possible \(a\). Their divisor choices \(u\mid a,v\mid b\) number \(X^{o(1)}\). The congruences \(U(n)=0\bmod u,\ V(n)=0\bmod v\) occupy at most \(2^{\omega(u)}=X^{o(1)}\) residue classes modulo \(uv\): the two roots of \(U\) are consecutive and \(V\) is monic linear. Since \(uv\gg b^3\), the interval (13) gives at most
\[
                     X^{o(1)}(1+X^{1/3}/b^4)
\]
possible \(n\) per pair \(a,b\). Summing over these choices bounds the endpoint count by \(X^{1-2\epsilon+o(1)}+X^{2/3+o(1)}=o(X)\).

For \(b>X^{1/3-\epsilon}\), the divisor \(v\mid V(n)\) instead satisfies \(v\gg X^{1/3-2\epsilon}\) and \(v\ll X^{1/3}\). Since \(V(n)=n-j\) for a fixed integer \(j\), Ford's theorem on integers having a divisor in \((y,z]\) applies to this shifted integer, with \(y\asymp X^{1/3-2\epsilon}\), \(z\asymp X^{1/3}\); enlarge the interval by constant factors to include endpoints. For sufficiently small fixed \(\epsilon\), the theorem's range \(2y\le z\le y^2\) holds. Its parameter \(\log(z/y)/\log y\) is \(O(\epsilon)+o(1)\), and the theorem bounds the upper limiting density of such integers by \(O(\epsilon^{\delta_F})\) for its positive absolute exponent \(\delta_F=1-(1+\log\log2)/\log2\). Let \(\epsilon\downarrow0\).

This excludes the mixed fixed profiles, hence all profiles in the given bounded upper-length menu. Finally let the repeated-part and upper-tightness exceptional densities tend to zero. This proves the claimed stronger density-zero result.

The remaining nine-factor configurations have at least one nonconsecutive lower group; joint lower-block tightness and their full classification are not established here.


## 4. An explicit non-affine nine-factor family and sharp polynomial consecutive-triple count

The density-zero conclusions above are not finiteness assertions. Indeed there is an explicit polynomial family of nine distinct factorials giving integral cubes. For integer \(t\ge2\) set
\[
       z=t,\qquad y=3t(t+1),\qquad
       x=(3t+1)^3-1=9t(y+1).
\]
Then
\[
 \frac{x+1}{x}\frac{y+1}{y}\frac{z+1}{z}
 =\frac{(3t+1)^3}{9t(y+1)}
      \frac{y+1}{3t(t+1)}\frac{t+1}{t}
 =\left(\frac{3t+1}{3t}\right)^3 .
\]
For each of \(v=x,y,z\) take the three consecutive factorials \((v-1)!,v!,(v+1)!\). Their product is \(((v-1)!)^3 v^2(v+1)\). By the displayed identity, the product of all nine is a rational cube and is an integer, hence an integer cube. The nine arguments are at least two and distinct for all \(t\ge3\) (also for \(t=2\) if argument \(1\) is allowed; we use \(t\ge3\)). The largest argument is \((3t+1)^3\).

The resulting upper bound of nine factors is **strictly below** the [exact affine-template minimum of fifteen](factorial-affine-sharp-cubes.md), because the arguments here have degree one, two and three rather than being affine. For context, see Yudin's [general affine construction, Appendix A](https://arxiv.org/html/2610.01899v1#A1) and Bérczes–Dujella–Hajdu–Saradha–Tijdeman's [2019 factorial-power paper, Theorem 4.2](https://math.unideb.hu/sites/default/files/inline-files/bdhst_revised2.pdf). No priority claim is made for the displayed polynomial construction.

There is also a simple sharp lower bound for the restricted class of **polynomial templates built out of consecutive triples**. Six factorials in two such triples cannot give cubes for every sufficiently large integer parameter, provided the two triple centers are positive, nonconstant integer-valued polynomials and are distinct and ordered. A single triple plainly cannot give an integer cube at large arguments, since its two consecutive residual factors are coprime and would both have to be cubes. Consequently nine is the exact minimum in this restricted polynomial class.

For the two-triple obstruction let \(n(t)>m(t)\) be the top arguments of the two triples, nonconstant polynomials over \(\mathbb Q\), with degrees \(D\ge E\ge1\). The cube condition is
\[
           \frac{n m}{(n-1)(m-1)}=(a/b)^3 .
\]
Here one may take \(a,b\) coprime in \(\mathbb Q[t]\). To justify this from integral evaluations for all sufficiently large parameters, factor the rational function on the left. If an irreducible nonconstant polynomial factor had order not divisible by three, infinitely many rational primes divide its integer multiples at some integral arguments by Schur's theorem. Avoid the finitely many primes dividing its discriminant, denominators and resultants with the other factors; lifting a simple root modulo such a prime to a nonroot modulo its square gives arbitrarily large integer parameters at which the valuation of the rational function is not divisible by three. Contradiction. The remaining rational constant is a rational cube by evaluation at any large admissible parameter, so the stated rational-function identity follows.

Put \(nm=g a^3,(n-1)(m-1)=g b^3\), with \(g\in\mathbb Q[t]\). Since the ratio of the two original polynomials tends to 1 at infinity, \(\deg a=\deg b=k\) and their leading coefficients agree. They are not equal. Subtract the two product identities; the left side is \(n+m-1\) of degree \(D\), and the right side is \(g(a-b)(a^2+ab+b^2)\). Hence
\[
        D=\deg g+2k+\deg(a-b),\qquad
        D+E=\deg g+3k,\quad\text{so }k\ge E.
\]

As in §2, the reduced polynomial denominators of \(a/n,b/(n-1)\) are coprime and their product divides \(gR_0\), where
\[
   R_0=\frac{n(n-1)}{\operatorname{rad}(n(n-1))}
\]
with polynomial radical meaning the product of distinct monic irreducible factors. Their degree sum is at least \(2D-2k\). The repeated-factor part \(R_0\) divides \(n'\) up to a nonzero rational constant, since \(n,n-1\) are coprime and any repeated root of either polynomial occurs in \(n'\) with the required multiplicity. Thus \(\deg R_0\le D-1\). It follows that
\[
               2D-2k\le D+E-3k+D-1,\qquad k\le E-1,
\]
a contradiction.

This establishes sharpness only for consecutive-triple polynomial templates. Six factorials in two nonconsecutive triple groups or nonpolynomial integer sequences are not ruled out.

The explicit family is a specialization of a binomial telescoping identity: for fixed \(r\ge2\) choose \(K\) divisible by every \(\binom ri\), and set
\[
 P_i(t)=\frac{1}{\binom ri}\sum_{j=i}^r\binom rj(Kt)^{j-i},\qquad 0\le i\le r .
\]
These polynomials have integer coefficients and \(P_r=1\). Their differences satisfy
\(P_i-1=(\binom r{i+1}/\binom ri)KtP_{i+1}\), giving
\[
          \prod_{i<r}\frac{P_i}{P_i-1}
                          =\left(\frac{Kt+1}{Kt}\right)^r .
\]
For \(v_i=P_i-1\) this constructs products of weighted triples
\((v_i-1)!\,(v_i!)^{r-2}\,(v_i+1)!\), of total weight \(r^2\), that are \(r\)-th powers. Only \(r=3\) gives three distinct factorials per triple without repeated weights; the general identity is not a new upper bound for distinct-factor templates of higher exponent.


## 5. A power-saving radical obstruction to six consecutive-triple cubes

There is a stronger result for six **actual** factorials in two disjoint consecutive triples, not just polynomial templates. Unconditionally every such cube with largest argument \(n\) satisfies
\[
                        \operatorname{rad}(n(n-1))\ll n^{7/8}. \tag{14}
\]
Using the [externally certified classical abc inequality](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/further/statements/AbcConjecture.lean), with the [independent kernel verification report](https://math.mit.edu/~drew/alpoge-anon-claude/further/#abcconjecture), this proves **finiteness** of six-factor consecutive-triple cubes. Combined with §4, nine is then the exact minimum number of factorials in an infinite family built from distinct consecutive triples. Arbitrary nonconsecutive groups are not classified by this argument.

Write the top two triple arguments as \(n>m\), with disjoint triples and \(m\ge4\), and set
\[
 nm=g a^3,\quad (n-1)(m-1)=g b^3,\quad (a,b)=1,\ a>b.
\]
This follows from the same residual ratio. Define \(R_*=n(n-1)/(n\operatorname{rad}(n(n-1)))\). The denominator inequality of §2, now for \(a/n,b/(n-1)\), gives
\[
             a\ll R_* m,\qquad d=a-b\ll R_*.
\]
Indeed their denominator product divides \(g\) times \(n(n-1)/\operatorname{rad}(n(n-1))=nR_*\), and is at least \(n(n-1)/(ab)\). Moreover \(a/b< (m/(m-1))^{2/3}<m/(m-1)\), so \(a>m\), \(d<a/m\), and \(g=nm/a^3\ge1\) forces \(m^2<n\).

The positive integer
\[
                  P=(m-1)a^3-mb^3
\]
satisfies \(nP=(m-1)a^3\), \((n-1)P=mb^3\). In particular
\[
                 n\ll R_*^3m^4,\qquad P\gg m^4/n.          \tag{15}
\]
The ratio \(a/b\) is the cube root of \(nm/((n-1)(m-1))\). A Taylor expansion, using \(m^2<n\), gives uniformly
\[
          b/d=3m-2+O(1/m+m^2/n).
\]
For detail, the cube root of \(m/(m-1)\) is \(1+1/(3m)+2/(9m^2)+O(m^{-3})\); the factor from \(n/(n-1)\) alters this by \(O(1/n)\). Inverting the difference from one gives the stated bound. Also
\[
       (m-1)(3m-1)^3-m(3m-2)^3=1-2m<0,
\]
so \(a/b>((m/(m-1))^{1/3})>(3m-1)/(3m-2)\). Thus \(b/d<3m-2\). Define the positive integer \(e=d(3m-2)-b\). We obtain
\[
 e\ll d(1/m+m^2/n)\ll R_*(1/m+m^2/n).                    \tag{16}
\]

If \(m\ll R_*\) with a sufficiently large absolute constant, (15) gives \(n\ll R_*^7\), which is stronger than the needed \(R_*\gg n^{1/8}\). Otherwise (16), with \(e\ge1\), gives \(m^2/n\gg1/R_*\). Because \(a,b\) are coprime and \(m,m-1\) are coprime, the two divisibilities for \(P\) imply
\[
 P\le \gcd(a^3,m)\gcd(b^3,m-1).
\]
But \(a=d(3m-1)-e\equiv-d-e\bmod m\) and
\(b=d(3m-2)-e\equiv d-e\bmod(m-1)\). If \(e\ne d\), using \(e\ll d\) from (16) and \(m^2<n\) yields \(P\ll d^6\ll R_*^6\). The lower estimate in (15) gives \(P\gg m^4/n\gg n/R_*^2\), hence \(R_*\gg n^{1/8}\). The remaining exceptional possibility \(e=d\) is impossible: \((e,d)=(b,d)=1\) gives \(e=d=1\), so putting \(z=m-1\) gives \(b=3z,a=3z+1\) and \(P=z(9z+1)\). The same gcd bound gives \(P\le8z\), a contradiction.

Since \(\operatorname{rad}(n(n-1))=(n-1)/R_*\), this proves (14). The named classical abc inequality applied to \(1+(n-1)=n\) implies \(n\ll_\epsilon\operatorname{rad}(n(n-1))^{1+\epsilon}\); choose any fixed \(0<\epsilon<1/7\) to contradict (14) for sufficiently large \(n\). That proves the finiteness claim using this explicitly identified input, not a new proof of abc.


### Quantitative nine-consecutive-triple estimate

The argument in §2 gives an unconditional power saving:
\[
       \#\{n\le X:\text{a nine-factor consecutive-triple cube at }n\}
                           \ll_\epsilon X^{34/35+\epsilon}.
\]
To see this, keep the notation of §2 but allow the repeated-part bound \(R\le R_1=X^\eta\). The exceptional count is \(O(X^{1-\eta/4})\), since one of the two square-root square parts must exceed \(X^{\eta/4}\) if \(R>X^\eta\).

With \(u,v,a_0,b_0,d\) as in §2 we have \(a,b\ll R_1 l,\ d\ll R_1\). More sharply,
\[
  uv\ge n(n-1)/(gR_1)\gg a^3/(R_1 l),
     \qquad a_0b_0=ab/(uv)\ll R_1 l/a\ll R_1 .
\]
The nonzero fraction difference bound in §2, using \(a/g\) through \(ga=nml/a^2\), gives \(l^2\ll R_1 m\le R_1 X\). Thus \(a\ll R_1^{3/2}\sqrt X\).

For \(l\ge L\), enumerate the triples \((a_0,b_0,d)\) with \(a_0b_0\ll R_1,d\ll R_1\), and \(u\) between \(L/a_0\) and \(O(R_1^{3/2}\sqrt X/a_0)\). Then \(v=(a_0u-d)/b_0\asymp a_0u/b_0\). The CRT count for \(n\) is \(O(Xb_0/(a_0u^2)+1)\). Summing over \(u\), provided \(L\gg R_1\), gives \(O(Xb_0/L+R_1^{3/2}\sqrt X/a_0)\) for each triple. Summing over the triples gives
\[
                  O(R_1^3 X/L+R_1^{7/2}\sqrt X).
\]
For \(l\le L\), enumerate \(l,a,d\), with \(a\ll R_1l,d\ll R_1\), requiring \(O(R_1^2 L^2)\) choices. These determine the reduced rational ratio \(C/D=nm/((n-1)(m-1))>1\), so
\[
              ((C-D)n-C)((C-D)m-C)=CD .
\]
The ordinary divisor bound gives \(X^{o(1)}\) pairs per such choice, since \(C,D\) have polynomial height in \(X\). The total count is therefore
\[
 O(X^{1-\eta/4}+R_1^3X/L+R_1^{7/2}\sqrt X)
                   +(R_1^2L^2)X^{o(1)}.
\]
Taking \(\eta=4/35\), \(L=X^{13/35}\) yields the assertion.

### General higher powers of the two-ratio product

The obstruction in §5 has a particularly short counterpart for every integer \(r\ge4\). If
\[
          \frac n{n-1}\frac m{m-1}=(a/b)^r,\qquad n>m\ge2
\]
in lowest terms, then unconditionally
\[
                         \operatorname{rad}(n(n-1))\ll_r n^{4/(r+1)}.
\]
In fact write \(nm=g a^r,(n-1)(m-1)=g b^r\), \(R_*=(n-1)/\operatorname{rad}(n(n-1))\). Exactly the denominator product argument of §5 gives \(a^{r-2}\ll R_*m\), and \(a>m\) because \(a/b< m/(m-1)\). Thus \(m,a\ll R_*^{1/(r-3)}\). The positive integer \((m-1)a^r-mb^r=mb^r/(n-1)\) gives \(n\ll m b^r\ll R_*^{(r+1)/(r-3)}\), as claimed. The named checked abc input consequently gives finiteness for every \(r\ge4\) as well. This last statement is about two consecutive *ratio* blocks, realized by weighted factorial triples of total weight \(2r\) for \(r>3\); it is not a statement about general distinct factorial \(r\)-th power products.
