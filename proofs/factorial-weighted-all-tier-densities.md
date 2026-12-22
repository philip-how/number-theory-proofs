# Density limits for every weighted factorial-power class, for arbitrary exponents

22 December 2026.

Fix an integer \(r\ge2\), and let \(q\) be its least prime divisor. Use the weighted factorial classes of [Bérczes, Dujella, Hajdu, Saradha and Tijdeman, *Products of factorials which are powers*, Acta Arithmetica 190 (2019), §3](https://math.unideb.hu/sites/default/files/inline-files/bdhst_revised2.pdf) (extending their notation to composite \(r\)). A representation of \(n\) is
\[
 \prod_{j=1}^k (a_j!)^{e_j}=\square_r,\qquad
 n=a_1>a_2>\cdots>a_k\ge2,\quad 1\le e_j<r.
\]
Here \(\square_r\) denotes a positive integer \(r\)-th power. The weight is \(\sum e_j\), and \(D^{(r)}_j\) denotes the integers whose minimum permitted weight is \(j\), in the usual convention at 1.

We prove **unconditionally** that all the density limits of these classes exist, for every fixed \(r\). The constants below are explicit limits of rational probabilities, with exponentially small truncation tails.

Let \((T_p)_p\) be independent random variables indexed by primes, taking values \(0,\dots,q-1\), with
\[
       \mathbb P(T_p=i)=\frac{(1-1/p)p^{-i}}{1-p^{-q}}.        \tag{1}
\]
For an integer \(s\) with \(1\le s<r\), take every lower factorial pattern \(\mathcal L\) of total weight \(1\) through \(s\) (distinct arguments at least 2, positive integer weights), and form \(L=\prod_{a_j\in\mathcal L}(a_j!)^{e_j}\). For each \(b=1,\dots,r-1\) put
\[
 g=\gcd(b,r),\qquad d=r/g.
\]
Retain this pattern only if \(L=L_0^g\) for an integer \(L_0\). Put \(h\equiv (b/g)^{-1}\bmod d\), \(1\le h<d\), and
\[
  K=\operatorname{sf}_d(L_0^h)=\prod_{p\mid K}p^{f_p},\quad
             1\le f_p<d.
\]
As usual \(\operatorname{sf}_d(v)\) means the multiplicative \(d\)-power-free kernel, namely \(\prod_p p^{v_p(v)\bmod d}\). Define the event
\[
 \mathcal E(L,b)=
       \left\{\left(\prod_{p\mid K,\ T_p\ge d-f_p}p\right)^{d}>K\right\}.
                                                               \tag{2}
\]
Let \(C_s\) be the probability of the union of (2) over those patterns of weight at most \(s\), and \(C_0=0\).

**Theorem.** Writing \(\Delta_j^{(r)}\) for the natural density of \(D_j^{(r)}\), we have
\[
 \begin{aligned}
 \Delta_j^{(r)}&=0 &&(j<2r),\\
 \Delta_{2r}^{(r)}&=1-\frac{1}{\zeta(q)},\\
 \Delta_{2r+s}^{(r)}&=\frac{C_s-C_{s-1}}{\zeta(q)}
                                      &&(1\le s<r),\\
 \Delta_{3r}^{(r)}&=\frac{1-C_{r-1}}{\zeta(q)},\\
 \Delta_j^{(r)}&=0 &&(j>3r).
 \end{aligned}                                                 \tag{3}
\]
In particular \(C_1>0\) and \(C_{r-1}<1\), so the first class above \(2r\) and the terminal class \(3r\) have positive density. We make no general claim of strict positivity of every intermediate difference \(C_s-C_{s-1}\).

For \(r=2\), (2) specializes exactly to \(\gcd(n,\operatorname{sf}_2(a!))^2>\operatorname{sf}_2(a!)\) in the squarefree prime-inclusion model, and (3) recovers the earlier [D4](factorial-d4-density-yudin-question-8-1.md) and [D5/D6](factorial-d5-d6-density-yudin-question-8-1.md) answers to Fedir Yudin's [Question 8.1](https://arxiv.org/html/2610.01899v1#S8). Erdős and Graham explicitly suggested extending their factorial-product questions to cubes and higher powers in [their 1976 paper, p. 354](https://www.renyi.hu/~p_erdos/1976-25.pdf#page=18). For general \(r\), the class at \(2r\) was established in [the preceding weighted density note](factorial-weighted-2r-density.md). The additional contribution is the complete sequence of all higher density limits, including composite exponents and the explicit modular carry criteria.

**Dependencies and status.** The analytic inputs are the unconditional [pointwise short nonzero-profile theorem](factorial-short-blocks-yudin-question-8-2.md), the [Matomäki–Radziwiłł theorem on multiplicative short averages](https://annals.math.princeton.edu/wp-content/uploads/annals-v183-n3-p06-p.pdf), and the uniform Pell counting bound in [Tao, *Products of consecutive integers with unusual anatomy*, v3, Lemma 2.10](https://arxiv.org/html/2603.27990v3). This proof follows and extends the two-block arguments in the preceding weighted density and square D5/D6 notes; it needs no abc. Independent AI mathematical proof checks passed. It is not externally peer reviewed or formally verified, and no priority claim is made. These are separate factorial-product results, not a solution of the fixed-shift squarefree-infinitude cases of Erdős #1102.

## 1. Reduction to two weighted blocks and a small prefix

Work with \(n\in[X,2X]\) in a dyadic range. For any representation of weight at most \(3r\), the integer-label profile \(w(t)=\sum_{a_j\ge t}e_j\) has nonzero residue modulo \(r\) on only \(X^{o(1)}\) labels, by the cited short-profile theorem. Let \(L_X=X^{o(1)}\) be a common upper bound on the support size, valid uniformly over all representations: there are at most \(3r\) arguments.

For a weight exactly \(2r+t\) with \(1\le t<r\), consider the descending cumulative sums of the factorial weights. If one or both of \(r,2r\) is missed, the nonzero profile has at most one internal zero plateau. There is then at most one short upper block ending in \(n\) and one short prefix starting at 1. If there is no zero plateau at all, its support \([1,n]\) contradicts the short-profile theorem for large \(n\). Otherwise an exact-once prime divisor \(p>X^\eta\) of \(n\) (for any fixed \(\eta>0\)) cannot divide another upper label nor any prefix label, once the support bounds are \(o(X^\eta)\). Its nonzero upper weight cannot be canceled. As in §1 of the preceding weighted density theorem, the number of endpoints lacking such a prime is \(O(\eta^2X)+o_\eta(X)\): count large repeated primes by summing \(2X/p^2\), and bound the \(X^\eta\)-smooth integers by the small-prime log-mass second moment. Let \(\eta\downarrow0\). This excludes the missing-plateau cases outside a density-zero set.

When both cumulative weights are attained, split the factorial arguments into three groups of weights \(r,r,t\). The first two groups have at least two indices each, so after canceling the \(r\)-th powers of their smallest factorials the equation becomes
\[
       U(n)V(m)L=\square_r,\qquad
       n>n-k>m>m-H>a\ge2,                                 \tag{4}
\]
where
\[
 U(n)=\prod_{j=0}^{k-1}(n-j)^{u_j},\qquad
 V(m)=\prod_{j=0}^{H-1}(m-j)^{v_j},\qquad
                         1\le u_j,v_j<r
\]
are two weighted consecutive products, and \(L\) is the remaining lower product of factorials with maximum argument \(a\) and total weight \(t\). The prefix \([1,a]\) and the two consecutive blocks are disjoint, and all their profile values are nonzero modulo \(r\). Thus \(a,k,H\le L_X\) by the support theorem. For fixed length \(H\), the cumulative weight profiles have at most \(O_r((H+1)^r)\) possibilities; the number of lower patterns with fixed maximum \(a\) is \(O_r((a+1)^r)\).

Each prime in \((a/2,a]\) has exponent in \(L\) between 1 and \(t<r\); it therefore divides the upper or lower block. Summing \(\log p\) over those primes gives
\[
                 a\ll_r (k+H)\log X.                         \tag{5}
\]
This holds uniformly (for the finitely many small \(a\), increase the constant).

## 2. Upper-length tightness and kernel multiplicity

The proof of upper-length tightness in the preceding weighted density theorem applies unchanged: for every target exceptional upper density, a fixed \(k\le K_0\) suffices outside that proportion of endpoints. Indeed let \(h(X)\to\infty\) with \(h\le\log X\), and fix small \(\alpha>0\). By the Matomäki–Radziwiłł short-averages theorem and the small-prime log-mass and large-square-divisor estimates there, all but \(O(\alpha X)+o_\alpha(X)\) endpoints have adjacent labels \(w=u-1,u\) in their last \(h\) positions, with an exact-once prime \(p>X^{1-\alpha}\) of \(u\) and an exact-once prime \(p'>X^{3\alpha}\) of \(w\). They both exceed \(a,k,H\) and do not divide \(L\). If \(k\ge h\), their nonzero upper weighted residues require lower multiples \(v=tp,v'\) of \(p,p'\), respectively. Write \(u=bp\), so \(1\le t<b\le2X^\alpha\). Then \(p'\mid b(v'-v)+t\ne0\), but its absolute value is \(<X^{3\alpha}\) by \(H=X^{o(1)}\). This contradiction and \(\alpha\downarrow0\) give upper tightness, by the same diagonal threshold argument.

Also, writing \(Z_e(N)=(N/\operatorname{sf}_e(N))^{1/e}\), the elementary inequality (5) of the preceding weighted density note holds for any weighted block \(B(t)\) of length \(J\):
\[
        \log Z_r(B(t))\le2\sum_{j<J}\log Z_2(t-j)
                                   +O(J\log(2J)).             \tag{6}
\]
For a prime with one owner this follows from \(\lfloor w e/r\rfloor\le e-1\le2\lfloor e/2\rfloor\) for \(1\le w<r, e\ge1\); the excess from combining floors at small primes sums to \(O(J\log(2J))\). Consequently for each fixed upper length bound \(K_0\) and small \(\epsilon_u>0\), outside a power-saving exceptional set of labels \(n\), every upper weighted block of length at most \(K_0\) has \(x=Z_r(U)\le X^{\epsilon_u}\). This uses the elementary estimate \(O(X/T)\) for labels with square-root of square part exceeding \(T\).

For any fixed lower label \(m,H\), lower profile, and lower factorial pattern \(L\), (4) specifies the required upper kernel \(D=\operatorname{sf}_r((V(m)L)^{r-1})\). For each of finitely many allowed upper profiles with \(k\le K_0\), and each \(x\le X^{\epsilon_u}\), \(U(n)=D x^r\) has at most one \(n\), since the polynomial is strictly increasing where all labels are positive. Hence for every fixed lower parameter choice there are at most \(O_{r,K_0}(X^{\epsilon_u})\) typical upper endpoints. This bound will turn sparse lower-label counts into sparse upper-label counts.

## 3. Lower-length tightness, including composite exponents

Fix \(k\le K_0\). We prove that a sufficiently large fixed \(H_0(K_0,r)\) bounds \(H\) outside \(o(X)\) endpoints. The estimate (5) gives \(a\ll_r H\log X\) whenever \(H\ge K_0\).

Choose a small fixed \(a_0>0\), for instance \(a_0=1/16\), then a sufficiently small fixed \(\delta>0\) depending on \(r,a_0\), and \(H_0\) sufficiently large depending on \(K_0,r,\delta\). Separate \(a\le\delta H\log X\) and \(a>\delta H\log X\).

### Small \(a\)

For each lower label \(m-j\), choose a prime \(q_j\mid r/\gcd(r,v_j)\) (this quotient is larger than 1). Put \(D_j=\operatorname{sf}_{q_j}(m-j)\). For a prime \(p>H\), which has at most one lower owner, if \(p\mid D_j\), then \(q_j\nmid v_p(m-j)\). Therefore \(r/\gcd(r,v_j)\nmid v_p(m-j)\), and its lower weighted residue modulo \(r\) is nonzero. Equation (4) forces \(p\) to divide the upper block or \(L\). The contribution of \(p\) to \(\sum_j\log D_j\) is at most \((r-1)\log p\). For primes \(p\le H\), the contribution is at most \((r-1)(H/p+1)\log p\). Summing gives
\[
 \sum_{j<H}\log D_j
   \le (r-1)\bigl(K_0\log(2X)+\vartheta(a)+O(H\log(2H))\bigr).
                                                               \tag{7}
\]
If \(a\le\delta H\log X\), the right side is \(\le (a_0/4)H\log X\) by choice of \(\delta,H_0\), and \(\log H=o(\log X)\). Thus at least \(3H/4\) of the labels have \(D_j\le X^{a_0}\). For \(H_0\) large enough, two such distinct labels have the same prime \(q_j=\ell\), since there are at most \(\omega(r)\) possible primes. With fixed kernels \(A_1,A_2\le X^{a_0}\), positive variables and offset \(0<|h|\le H\), they satisfy
\[
                        A_1 x^\ell-A_2 y^\ell=h .             \tag{8}
\]
There are \(X^{o(1)}\) solutions to each equation, uniformly for these parameters. For \(\ell=2\) this is Tao's [uniform Pell equation bound, Lemma 2.10](https://arxiv.org/html/2603.27990v3). For \(\ell\ge3\), let \(\alpha=(A_2/A_1)^{1/\ell}\). The difference of powers implies \(|x/y-\alpha|\le |h|/y^\ell\), as in the elementary argument in [§4 of the first weighted-tier note](factorial-weighted-first-power-tiers.md). All solutions lie on the same side of \(\alpha\), and distinct solutions have distinct ratios and distinct denominators. For \(y_2>y_1\), Farey separation then gives \(y_2\ge y_1^{\ell-1}/|h|\). There are at most \(O(1+|h|^{1/(\ell-2)})=X^{o(1)}\) denominators before this inequality guarantees a factor of two increase; beyond that there are \(O(\log X)\) since \(y\le(2X)^{1/\ell}\). This proves the uniform count.

Summing (8) over the at most \(X^{2a_0}\) pairs of kernels and \(X^{o(1)}\) choices of offsets and positions, recovers at most \(X^{2a_0+o(1)}\) lower labels \(m\). There are \(X^{o(1)}\) further choices of the lower weight pattern, lengths and \(L\), by the fixed-weight support bounds. The upper multiplicity from §2 gives \(o(X)\) endpoints on taking \(2a_0+\epsilon_u<1\).

### Large \(a\)

Suppose \(a>\delta H\log X\). Let \(W=\sum_{a/2<p\le a}\log p\sim a/2\). Every such prime not dividing the upper block must divide a lower term by (4) and its nonzero residue in \(L\). The omitted log mass is at most \(K_0\log(2X)\), which is at most \(W/10\) for \(H\ge H_0\) sufficiently large. These primes exceed \(H\).

Fix \(a,H\) and an interval of diameter \(Y=X^\gamma\) for the lower endpoints \(m\), with sufficiently small \(0<\gamma<\delta/10\). Let \(\mathcal S\) consist of qualifying lower endpoints in that interval, with \(M=|\mathcal S|\), and \(M_p\) those whose block contains a multiple of \(p\). Each such endpoint can have a different set of omitted primes, but uniformly
\[
  \sum_{a/2<p\le a} M_p\log p\ge M(W-K_0\log(2X)).
\]
Those \(M_p\) integers occupy at most \(H\) residues modulo \(p\), so have at least \(M_p^2/H-M_p\) ordered distinct congruent pairs. For each ordered pair of distinct \(m,m'\), the sum of \(\log p\) of primes dividing its difference is at most \(\log Y\). Summing, then applying weighted Cauchy–Schwarz, gives exactly the localized larger-sieve inequality
\[
   \frac{M^2(W-K_0\log(2X))^2}{H W}-M W
                               \le M(M-1)\log Y.              \tag{9}
\]
For large \(X\), \(W\sim a/2\), and \(W-K_0\log(2X)\ge0.9W\), so the difference \((W-K_0\log(2X))^2/(H W)-\log Y\) is \(\gg\delta\log X\). For \(M>0\), this gives \(M\ll_\delta a/\log X\ll_{r,\delta}H\) by (5). Covering \([1,2X]\) by \(O(X/Y+1)\) intervals, and counting all \(a,H\) and other lower parameters (\(X^{o(1)}\) possibilities), yields \(X^{1-\gamma+o(1)}\) lower labels. Take \(\epsilon_u<\gamma/2\) in the multiplicity bound of §2. This is \(o(X)\) upper endpoints.

Both cases prove tight lower lengths once the upper length is bounded. Together with upper tightness, the two lengths can be reduced to finitely many fixed pairs after discarding any desired small upper-density proportion.

## 4. Fixed profiles other than matching single terms are negligible

Fix a pair of lengths \(k,H\) and allowed upper/lower weight profiles. Then (5) gives \(a=O_{r,k,H}(\log X)\), and the number of lower factorial patterns is only \((\log X)^{O_r(1)}\). Set \(Y=C\log X\) large enough that \(a\le Y\). Define the complemented lower polynomial
\[
              V'(m)=\prod_{j<H}(m-j)^{r-v_j}.
\]
Equation (4) is equivalently \(\operatorname{sf}_r(V')=\operatorname{sf}_r(U L)\). In particular the parts of the \(r\)-free kernels of \(U\) and \(V'\) supported on primes \(p>Y\) are equal. Let \(A,B\) be the positive degrees of these two weighted polynomials.

For fixed small \(\xi>0\), outside a power-saving exceptional set in \([1,2X]\) the part of an individual label supported on primes \(\le Y\) is \(\le X^\xi\). Indeed a violation implies a \(Y\)-smooth divisor \(d>X^\xi\), and
\[
 \sum_{d>X^\xi,\ P^+(d)\le Y}\frac{2X}{d}
 \le 2X^{1-\xi/2}\prod_{p\le Y}(1-p^{-1/2})^{-1}
                       =X^{1-\xi/2+o(1)}.
\]
This follows from Rankin's bound and \(\sum_{p\le Y}p^{-1/2}=O(\sqrt Y)\). Apply it to each of the finitely many labels in the fixed weighted profiles, making \(\xi\) small enough relative to their degrees. Together with (6), on typical upper and lower labels the log sizes of their rough \(r\)-free kernels differ from \(A\log n\) and \(B\log m\), respectively, by at most arbitrarily small fixed multiples of \(\log X\) (plus bounded constants). The exceptional counts are power saving. The upper multiplicity from §2 lets us omit atypical lower labels, after choosing \(\epsilon_u\) sufficiently small relative to their power saving and counting all possible lower patterns.

If \(A>B\), rough-kernel equality is impossible for typical upper endpoints, simply by the upper bound on \(V'(m)\le(2X)^B\). If \(A<B\), typical lower starts must satisfy \(m\ll X^{A/B+\xi'}\) with arbitrarily small fixed \(\xi'\). This is a power-saving count of lower starts; apply §2 with sufficiently small \(\epsilon_u\). We have proved these unequal-degree classes have density zero.

Suppose \(A=B\). We may omit lower starts \(m<X^{\delta_0}\) for some fixed \(0<\delta_0<1/2\), again using §2. Write \(U=D_u x^r,\ V'=D_v y^r\), with \(D_u,D_v\) the respective \(r\)-free kernels. Their quotient \(D_v/D_u\) is supported on primes \(\le Y\) with valuation exponents in \([-(r-1),r-1]\), and therefore has at most \((2r-1)^{\pi(Y)}=X^{o(1)}\) possibilities. By (6) we may take \(x,y\le X^\epsilon\) on typical upper/lower labels, for arbitrary sufficiently small fixed \(\epsilon>0\).

Center the two polynomials by their weighted root means, as in §4 of the preceding weighted density note:
\[
 U(n)=F(U_0),\quad V'(m)=G(V_0),\qquad
 U_0=n-\frac{\sum j u_j}{A},\quad
 V_0=m-\frac{\sum j(r-v_j)}{A}.
\]
Both \(F,G\) are monic degree \(A\) polynomials with vanishing degree \(A-1\) coefficient; their distinct roots each form a consecutive equally spaced sequence of step 1. Since all upper terms exceed all lower terms, \(0<V_0<U_0\) and \(V'(m)<U(n)\) for equal degrees. For fixed \(x,y,D_v/D_u=C_*\), the relation \(G(V_0)/F(U_0)=C_*(y/x)^r\), using the centered expansion, yields
\[
 \left|V_0/U_0-\bigl(C_*(y/x)^r\bigr)^{1/A}\right|
                      \ll\frac1{U_0V_0}\ll X^{-1-\delta_0}.   \tag{10}
\]
Here all constants may depend on the fixed profiles. The ratio \(V_0/U_0\) has rational denominator at most \(2AX\), so the interval (10) has \(O(1+X^{1-\delta_0})\) possible rational ratios. For a fixed ratio \(0<\lambda<1\), the polynomial \(G(\lambda Z)-C_*(y/x)^r F(Z)\) is not identically zero if at least one block has length \(\ge2\): differing numbers of distinct roots exclude identity when lengths differ, and the respective spacings \(1/\lambda\) and 1 exclude it for equal lengths at least two. Thus it has at most \(A\) roots. Multiplying by the \(X^{o(1)}\) choices of \(C_*\), at most \(X^{2\epsilon}\) choices of \(x,y\), and the subpolynomial lower pattern count, gives \(o(X)\) upon choosing \(2\epsilon<\delta_0/2\) and accounting for omitted atypical lower labels with the preceding multiplicity argument.

Hence all fixed profile pairs have density zero except \(k=H=1\) and \(A=B\). By tightness in §§2–3, restrict to finitely many fixed profiles outside any arbitrarily small limiting density, then let that density tend to zero. We conclude that outside a single \(o(X)\) set, any representation of weight \(2r+t<3r\) that exists has two consecutive upper pairs with matching complementary weights \(b,r-b\). There are only finitely many \(t=1,\dots,r-1\), so this statement can hold simultaneously for all of them.

## 5. The criterion for \(q\)-free largest arguments

For these exceptional single-term profiles (4) reads
\[
                    n^b m^{r-b} L=\square_r .
\]
For every prime \(p\) the valuation relation is \(b(v_p(n)-v_p(m))+v_p(L)\equiv0\bmod r\). With \(g=\gcd(b,r)\), it is solvable only if \(g\mid v_p(L)\) for every \(p\), that is, \(L=L_0^g\). Dividing the congruence by \(g\), with \(d=r/g\) and \(h\equiv(b/g)^{-1}\bmod d\), gives the equivalent condition
\[
              v_p(m)\equiv v_p(n)+h v_p(L_0)\pmod d.
\]
Now let \(n\) be \(q\)-free. Since \(d\mid r\) is larger than 1 and every prime divisor of \(r\) is at least \(q\), \(n\) is \(d\)-free. The smallest possible lower integer \(m\) is
\[
  m_0=\operatorname{sf}_d(n K)
       =\frac{n K}{G_n^d},\quad
  K=\operatorname{sf}_d(L_0^h),\qquad
  G_n=\prod_{p\mid K,\ v_p(n)\ge d-f_p}p .
\]
Every other lower integer is \(m_0 u^d\) for \(u\ge1\). Since \(m<n-1\) is required, the necessary criterion is
\[
                            G_n^d>K.                           \tag{11}
\]
Conversely, for any fixed eligible \(L,b\), whenever (11) holds, \(m_0/n=K/G_n^d<1\) belongs to a finite set of ratios bounded away from 0 and 1 (for the fixed kernel). Hence for sufficiently large \(q\)-free \(n\), the choice \(m=m_0\) satisfies \(n-1>m>m-1>a\). It gives a valid factorial representation by taking weights \(b,r-b\) at \(n,n-1\), weights \(r-b,b\) at \(m,m-1\), and the fixed lower pattern \(L\). Thus (11) is sufficient for all sufficiently large such endpoints, for each fixed pattern.

## 6. Uniform convergence of the prime model

The maximum lower index \(a\) controls the tail uniformly over all \(n\). For each prime \(p\in(a/2,a]\) we have \(1\le v_p(L)\le s<r\). For an eligible pattern this positive exponent is divisible by \(g\); therefore
\[
             1\le v_p(L_0)<r/g=d,\qquad
             v_p(K)\ne0
\]
because \(h\) is a unit modulo \(d\). Thus all these primes divide \(K\), and the prime number theorem gives \(K\ge\exp(c a)\) for some absolute \(c>0\) and all sufficiently large \(a\). All prime factors of \(K\) are \(\le a\). If (11) holds, then \(n\) is divisible by \(G_n\), since every carry prime has \(d-f_p\ge1\), and \(G_n>K^{1/d}\ge K^{1/r}\). Consequently for each fixed eligible \(L,b\) the proportion of integers up to \(X\) satisfying (11) is at most
\[
             \sum_{\substack{G\mid\operatorname{rad}(K)\\G>K^{1/r}}}
                    \frac1G
                \le 2^{\pi(a)} K^{-1/r}.
\]
There is no rounding term because \(\lfloor X/G\rfloor\le X/G\). There are only \(O_r((a+1)^r)\) possible lower weight patterns with maximum index \(a\), and \(r-1\) values of \(b\). Hence the total proportion (even without the \(q\)-free condition) arising from any pattern with \(a>A\) is bounded uniformly in \(X\) by
\[
            O_r\left(\sum_{a>A}(a+1)^r 2^{\pi(a)}e^{-c a/r}\right)
                   =O_r(e^{-c_r A})                           \tag{12}
\]
for some \(c_r>0\). This is the uniform exponentially convergent tail needed to avoid interchanging limits without control.

For each fixed cutoff \(A\), the union of conditions (11) involves only primes \(\le A\). Conditional on \(q\)-freeness, their valuation exponents are independently distributed as in (1), by elementary finite CRT counting and the classical density \(1/\zeta(q)\) of \(q\)-free integers. The finite union has rational conditional probability; (12) proves that these finite-cutoff probabilities converge with exponentially small tails. It also bounds the tail in the independent model, by finite CRT and then increasing finite unions. Thus the limits \(C_s\) defined by (2) are explicit convergent real constants which can be evaluated to arbitrary prescribed precision using finite rational arithmetic and explicit prime number estimates. Equivalently one may write them as absolutely converging series of probabilities of a newly added pattern's event minus preceding events, enumerated in increasing maximum argument.

By §§1–5, for \(q\)-free endpoints the union of all weight-\(\le 2r+s\) representations agrees in density with the union of (11) for lower patterns of total weight at most \(s\). The already proved weight-\(2r\) theorem shows the smaller classes exhaust almost all non-\(q\)-free integers and only \(o(X)\) \(q\)-free integers. The lower density comparison follows from fixed eligible patterns with \(a\le A\) and the sufficiency in §5; the upper comparison from (11) and (12). Then let \(A\to\infty\). This proves
\[
 \lim_{X\to\infty}\frac{\#(F^{(r)}_{2r+s}\cap[1,X])}{X}
                     =1-\frac{1-C_s}{\zeta(q)}.                \tag{13}
\]
Subtract successive tiers to obtain all the stated intermediate limits.

## 7. Terminal tier and positivity

Every composite \(n=ab\), \(a,b>1\), has a representation of total weight at most \(3r\). Before simplification, the six factorials have weights
\[
 (n!)^1((n-1)!)^{r-1}
 (a!)^{r-1}((a-1)!)^1
 (b!)^{r-1}((b-1)!)^1 .
\]
After extracting factorial \(r\)-th powers the remaining product is
\(n a^{r-1} b^{r-1}=n^r\). Combine repeated arguments, reduce exponents modulo \(r\) while removing whole \(r\)-th powers, and omit \(1!\) if needed. The positive weight of \(n!\) survives (all other arguments are smaller), and the remaining total weight is \(\le3r\). Primes never have a representation, since their valuation is precisely the positive exponent of \(n!\), less than \(r\). This proves that the density of \(F^{(r)}_{3r}\) is 1 and there are no classes beyond it. The terminal density follows from (13).

For strict positivity at \(2r+1\), take \(L=2!\), \(b=r-1\). Here \(g=1,d=r,h=r-1\), \(K=2^{r-1}\). The carry event (11) holds whenever \(v_2(n)\ge1\). Its probability on the \(q\)-free model is positive.

For strict positivity at \(3r\), consider the event that \(T_p=0\) for every prime \(p\le A\). All conditions (2) with maximum argument at most \(A\) fail since \(K>1\) (by Bertrand's postulate and the top-prime valuation argument in §6). The probability of this event under (1) is
\[
             \prod_{p\le A}\frac{1-1/p}{1-p^{-q}}\gg\frac1{\log A},
\]
by Mertens' theorem. The probability of any remaining event with \(a>A\) is exponentially small by (12), even after adjusting by the positive \(q\)-free density. For sufficiently large \(A\), these bounds leave positive unconditional probability of no event. Thus \(C_{r-1}<1\).

For \(r=2\), the only intermediate event has \(d=2,b=1,L=a!\); (11) is \(\gcd(n,\operatorname{sf}_2(a!))^2>\operatorname{sf}_2(a!)\). This is precisely the earlier D5/D6 model. The arguments here show that weighted composite and higher-prime powers have an analogous complete density classification, with carries of truncated prime valuations replacing Boolean inclusion. This is distinct from the still-open fixed-shift squarefree cases in Erdős #1102.


### Example: all three positive-density tiers above the initial cube tier

For \(r=3\), one can additionally prove \(C_2>C_1\), so all four tiers \(6,7,8,9\) have strictly positive density. Consider a cube-free integer \(n\) with valuation \(v_5(n)=1\) and no other prime divisor at primes up to a large cutoff \(A\). The lower pattern \(L=5!4!\) and \(h=2\) give \(K=\operatorname{sf}_3(L^2)=75\); the carry product \(G_n=5\) satisfies \(5^3>75\). This event is in \(C_2\).

A single-factorial pattern \(L=a!\) with \(a\le A\) could only trigger on these specified valuations if \(v_5(\operatorname{sf}_3((a!)^h))=2\) and \(\operatorname{sf}_3((a!)^h)<125\), for \(h=1,2\). For \(a\ge250\), Bertrand's postulate supplies a prime \(p>a/2\ge125\) in that kernel, excluding this case. Exact enumeration of the remaining \(a<250\) gives no candidate. One short reproducible integer-arithmetic check is:

~~~js
const P=[];
for (let p=2;p<=250;p++) if(P.every(q=>p%q)) P.push(p);
for(let a=2;a<250;a++) for(let h=1;h<=2;h++){
  let K=1n,e5=0;
  for(const p of P){
    let t=a,e=0;
    while((t=Math.floor(t/p))>0) e+=t;
    const f=(e*h)%3;
    K*=BigInt(p)**BigInt(f);
    if(p===5) e5=f;
  }
  if(e5===2&&K<125n) throw Error("unexpected candidate");
}
~~~

The specified small-prime valuation event has probability \(\gg1/\log A\) by (1) and Mertens, whereas the remaining single-factorial tail after \(A\) is \(O(e^{-c_3 A})\) by (12). Consequently its intersection with the complement of \(C_1\) has positive probability for large \(A\). This proves the asserted strict difference.

A finite exact enumeration through maximum lower index 60 gives conditional *survival* probabilities (complements of the finite unions), with common denominator \(22990339320829980041543372106413735216051037\):
\[
 \begin{array}{c|c|c}
 s & \text{numerator} & \text{decimal approximation}\\ \hline
 1&8310069791482779615552601467223840150528740&0.361459205778385\\
 2&5640974597464708270682226232117641713470200&0.245362824738903.
 \end{array}
\]
These are finite truncations, not claimed final decimal enclosures. To reproduce the enumeration, for each \(p\le60\) enumerate \(T_p=0,1,2\) with integer weights \(p^2,p,1\) and denominator \(p^2+p+1\). Compute the vectors \(h v_p(a!)\bmod3\) for \(h=1,2\); for weight two add \(h(v_p(a!)+v_p(b!))\bmod3\) for \(2\le b<a\le60\) (using a single factor with weight two gives no new vector). For each vector mark those valuation states in which its carried-prime product cubed exceeds its kernel; sum the weights of the unmarked states. Vectors and states may be deduplicated or pruned by singleton events without changing the sum. Formula (12) permits certified approximation to the final densities by increasing the cutoff.


### Certified numerical cube densities

The finite-state arithmetic above has been independently reproduced, and the tails can be bounded explicitly. The complete [integer-arithmetic certificate](../checks/factorial-weighted-cube-density.js) yields the rigorous decimal intervals
\[
\begin{array}{c|cc}
 j&\text{lower bound for }\Delta_j^{(3)}&\text{upper bound}\\\hline
 6&0.16809262&0.16809263\\
 7&0.53120679&0.53120703\\
 8&0.09658120&0.09660332\\
 9&0.20409726&0.20411915
\end{array}
\]
(the lower/upper bounds are rounded outward).

Here is the finite-tail specification. Write \(Q_s=1-C_s\) and \(Q_{s,60}\) for survival against events with maximum lower argument at most 60. A necessary condition for survival through 60 is that each local state be below the maximum allowed by all singleton carry events. For \(s=1\) these caps are \(T_2=T_3=0,\ T_5,T_7\le1\), with all other valuations \(\le2\). For \(s=2\) they are \(T_2=T_3=T_5=T_7=T_{11}=0,\ T_{13}\le1\), others \(\le2\). The certificate derives the caps directly from the kernels. There are respectively 198,719 surviving states of 6,377,292 states after the first caps, and 8,102 of 354,294 after the second. This verifies the finite rational probabilities displayed above.

Conditioning on the caps, the local variables remain independent but are truncated to their capped values. For a kernel \(K=\prod p^{f_p}\), let \(G=\prod_{p\mid K,T_p\ge3-f_p}p\). By Markov's inequality,
\[
 \mathbb P(G^3>K\mid\text{caps})\le
       \prod_{p\mid K}\beta_p(f_p),\qquad
 \beta_p(e)=\frac{1+(p-1)\mathbb P(T_p\ge3-e\mid\text{cap at }p)}
                  {p^{e/3}}.
\]
The caps never increase these local factors. The certificate rounds each \(\beta_p(e)\) upward at scale \(10^{35}\) using an exact integer cuberoot comparison, multiplies the upper factors with upward rounding, sums over every lower pattern with \(61\le a\le220\), and for \(221\le a<1000\) uses the product of \(\max(\beta_p(1),\beta_p(2))\) over the primes in \((a/2,a]\). The unused factors are at most one (verified exactly for \(p\le1000\); for larger \(p\) the displayed Markov factors have this property immediately). There are at most \(2(a-1)\) patterns including the two choices of \(h\), and at most two for \(s=1\). The probability of the caps is an explicit rational factor, which is multiplied back into the union bound.

For \(a\ge1000\) use Rosser–Schoenfeld, [*Approximate formulas for some functions of prime numbers*](https://denisevellachemla.eu/Rosser-Schoenfeld-1962.pdf), Theorem 4 (3.14) and Theorem 9 (3.32). These give
\[
       \vartheta(a)-\vartheta(a/2)>0.419 a .
\]
For these top-half primes, the unconditioned weights satisfy
\(\beta_p(1)\le p^{-1/3}(1+1/p)\) and
\(\beta_p(2)\le2p^{-2/3}\le p^{-1/3}(1+1/p)\).
Also \(\sum_{a/2<p\le a}1/p\le1\). Thus the product of all top-half factors is at most \(\exp(-0.419a/3+1)<\exp(-0.13a)\). The union bound after \(a=1000\) is at most \(\sum_{a\ge1000}2a(22/25)^a<10^{-50}\) (the last inequality is checked by integer arithmetic). Combining the finite and infinite ranges, the certificate obtains
\[
   0\le Q_{1,60}-Q_1 <2.791560\cdot10^{-7},\qquad
   0\le Q_{2,60}-Q_2 <2.630217\cdot10^{-5}.
\]
The final density intervals follow from
\[
 \Delta_6^{(3)}=1-\zeta(3)^{-1},\quad
 \Delta_7^{(3)}=(1-Q_1)/\zeta(3),\quad
 \Delta_8^{(3)}=(Q_1-Q_2)/\zeta(3),\quad
 \Delta_9^{(3)}=Q_2/\zeta(3).
\]
The certificate encloses \(\zeta(3)\) by summing 100,000 terms with outward rounding and applying the elementary integral bounds \(1/(2(N+1)^2)\le\sum_{n>N}n^{-3}\le1/(2N^2)\). Thus no floating-point comparisons are used for the reported intervals.


### Fifth-power intermediate positivity and a finite fourth-power equality

All intermediate increments \(C_s-C_{s-1}\) for \(r=5\) are strictly positive. For \(r=4\) the first two intermediate increments are positive; the last remains undecided. The following are exact singleton-support witnesses. In the table the list \(\mathcal L\) includes repeated indices to denote their positive weights, and \(p^e\) means the specified local valuation of \(n\), with all other primes up to a later cutoff absent.
\[
\begin{array}{c|c|c|c|c|c|r}
r&s&p^e&\mathcal L&b&d&K\\\hline
4&1&2&[2]&3&4&8\\
4&2&5&[6,6]&2&2&5\\
5&1&2&[2]&4&5&16\\
5&2&3&[2,4]&4&5&162\\
5&3&5&[4,4,6]&4&5&1875\\
5&4&13^2&[2,5,11,13]&2&5&338338
\end{array}
\]
For each row, the target event follows by \(e+v_p(K)\ge d\) and \(p^d>K\). With singleton support, any event of an earlier tier would require its low-maximum argument \(a\) to satisfy
\(\prod_{a/2<\ell\le a,\ \ell\text{ prime}}\ell<p^r\), by the top-half kernel bound. The explicit Rosser–Schoenfeld estimates used in the preceding cube calculation exclude \(a\ge1000\); exact integer enumeration for \(2\le a<1000\) gives the maximum candidate \(a\)'s respectively \(10,16,10,16,18,30\) for the six rows. Enumerate all lower multisets of total weight strictly less than the target \(s\) with arguments up to the corresponding maximum (and all \(b\)). None meets the carry criterion on the singleton support. The checks and all witness kernels are reproduced in the [exact certificate](../checks/factorial-weighted-tier-positivity-r4-r5.js). For a sufficiently large cutoff \(B\), the \(q\)-free cylinder with only \(v_p(n)=e\) at primes up to \(B\) has positive probability of order \(1/\log B\), and no earlier event with \(a\le B\). The exponentially small remaining earlier-event tail (12) cannot cover that cylinder. This proves strict positivity of the claimed differences.

For \(r=4,s=3\), the same certificate establishes the exact **finite** equality \(C_3(80)=C_2(80)\), where \(C_j(A)\) truncates low maxima to \(A\). Here \(q=2\), so a support is Boolean and a prime carries iff its kernel exponent equals \(d-1\). Deduplicating the event-capable patterns through index 80 gives 1,520 earlier event patterns and 23,738 additional third-tier candidate patterns. For each latter pattern, begin with its entire carry support. If this support (or a descendant support) also satisfies an earlier event, choose a subset of the earlier carry intersection still satisfying that event; any support avoiding it must omit at least one prime of that subset. Branch on every such removal, dropping masks that no longer satisfy the target. Exact integer comparisons and memoization exhaust 332,217 search nodes with no uncovered support. This proves the finite containment for all possible prime supports, not just sampled integers. It does **not** imply \(C_3=C_2\) for the infinite union, and strict positivity of this last fourth-power increment is left open.


## 8. A quantitative convergence rate for every weighted tier

The preceding density limits in fact have the following common rate. For each fixed \(r\ge2\) there is \(c_r>0\) such that for every weighted tier \(j\),
\[
 \#(D^{(r)}_j\cap[1,X])
       =\Delta_j^{(r)}X+
                   O_r\!\left(X\exp(-c_r\sqrt{\log\log X})\right).
                                                               \tag{14}
\]
This is an unconditional extension of the rate in §7 of the square D5/D6 note. We specify the uniform choices because fixed-length tightness by itself would not justify (14).

Write \(L=\log X,\ J=\lfloor L^{1/10}\rfloor\), and \(\alpha=(\log L)^{-1/2}\) on a dyad \([X,2X]\). The strengthened [support-scale theorem, (10)](factorial-short-blocks-yudin-question-8-2.md#7-stronger-support-scale-theorem-subexponential-bound-with-exponent-23) gives the support bound \(L_X\le\exp(L^{2/3+o(1)})\), uniformly in all bounded-weight representations. This is \(o(X^\alpha)\).

For bad-neighbor estimates use the positive fractional moment rather than the second moment. For \(Y=X^{3\alpha}\) and \(\sigma=1/\log Y\), the \(Y\)-smooth part \(U_Y(w)=\prod_{p\le Y}p^{v_p(w)}\) satisfies
\[
 \sum_{w\le2X} U_Y(w)^\sigma
 \le2X\prod_{p\le Y}
       \left(1+\frac{p^\sigma-1}{p(1-p^{\sigma-1})}\right)
 \ll X .
\]
The positive divisor expansion gives the inequality; \(p^\sigma-1\ll\sigma\log p\), and the prime-weighted sum \(\sum_{p\le Y}(\log p)/p\ll\log Y\) bounds the product. Hence labels in the dyad with no exact-once prime \(>Y\) have count \(O(X\exp(-c/\alpha))\): either they are \(Y\)-smooth (use the moment and \(w\gg X\)), or one large prime occurs at least twice (use \(O(X^{1-3\alpha})\)). The same bound with \(Y=X^\alpha\) proves the quantitative negligible count for the missing-plateau cases in §1 and for all weights below \(2r\). The long-average complement of the indicator of \(X^{1-\alpha}\)-smoothness is \(\gg\alpha\) by the prime number theorem, summing over cofactors up to \(X^\alpha/2\); the large primes are unique. In the Matomäki–Radziwiłł Theorem 1 take \(h=J\) and tolerance \(\delta\) a sufficiently small constant times \(\alpha\). The additive term \(O(\log\log J/\log J)\) is \(o(\alpha)\). The exceptional proportion
\[
 O\!\left(\frac{(\log J)^{1/3}}{\delta^2 J^{\delta/25}}+
                   \frac1{\delta^2(\log X)^{1/50}}\right)
       \ll\exp(-c\sqrt{\log L})
\]
has the required rate. Averaging bad neighbors costs \(O(1/\alpha)\), harmless, and the determinant contradiction of §2 then forces upper length at most \(J\) outside \(O(X\exp(-c\sqrt{\log L}))\) endpoints.

For upper length at most \(J\), discard any upper endpoint with an individual term's \(Z_2\) exceeding \(\exp(L/(4J^5))\). The square-divisor bound and at most \(J\) offsets give \(O(J X\exp(-L/(4J^5)))=X\exp(-\Omega(L^{1/2}))\) exceptions. Formula (6) gives typical \(x=Z_r(U)\le X^{J^{-4}}\), since its overlap error \(O(J\log J)\) is negligible. The number of upper profiles is \(J^{O_r(1)}\), so the upper multiplicity per fixed lower choice is at most \(J^{O_r(1)}X^{J^{-4}}\).

For lower tightness when the upper length is at most \(J\), the two cases in §3 are uniform if \(H_0\) is replaced by \(C_r J\) with sufficiently large fixed \(C_r\). In the small-\(a\) case use the same fixed \(a_0,\delta\), and \(J/H\le1/C_r,\ \log H=o(L)\). The pigeonhole step for the primes \(q_i\) and the mixed offset (8) remain valid; its uniform count is \(X^{o(1)}\) (all offsets are \(\le L_X\)). In the large-\(a\) case the inequality \(J\log(2X)\le W/10\) and the choice of \(\gamma\) are likewise permanent. Both estimates retain fixed power savings after multiplication by \(J^{O_r(1)}X^{J^{-4}}\) and by the subpolynomial counts of all remaining parameters. For the case of no low pattern (weight \(2r\)) the small-\(a\) proof just takes \(a=0\), no low-prime contribution in (7). Thus, for all tiers, the two lengths may be taken at most \(R=C_r J\) outside the claimed exceptional set.

With these bounds (5) gives \(a=O_r(RL)\). Use a common roughness cutoff \(Y=C'_r RL\). There are only \((\log X)^{O_r(1)}\) upper profile, lower profile and low pattern labels. For each position in the at most \(R\) terms discard smooth parts exceeding \(\exp(L/(100r R^2))\). The Rankin estimate in §4 gives an exceptional count per offset at most
\[
       X\exp\!\left(-\frac{L}{200r R^2}+O_r(\sqrt{RL})\right)
                   =X\exp(-\Omega_r(L^{4/5})),
\]
and the full smooth part of each weighted product is then \(\le\exp(L/(100R))\). For lower labels also discard individual \(Z_2\) exceeding \(\exp(L/(400r R^3))\), giving exception \(X\exp(-\Omega_r(L^{7/10}))\); by (6), typical \(y=Z_r(V')\le \exp(L/(100r R^2))\) for large \(X\). All lower exceptions multiplied by the upper multiplicity and the polynomial-in-\(\log X\) profile counts remain negligible, because the upper multiplicity exponent is \(L/J^4=O_r(L^{3/5})\). Upper exceptions are discarded directly. We may discard \(m<X^{1/2}\) using the same multiplicity.

The rough-kernel log losses are now \(O_r(L/R)\), from the total smooth part and the \(r\)-root quotients. In the unequal-degree cases \(A,B\le(r-1)R\) of §4, these losses are much smaller than a unit degree gap times \(L\): if \(A>B\), equality is impossible, and if \(A<B\), the lower label satisfies \(m\le X\exp(-\Omega_r(L/R))\). Multiplication by the upper multiplicity still gives a negligible count. All log size approximations are uniform here: expanding the weighted factors for \(m\ge X^{1/2}\) gives an error \(O_r(R^2/m)\).

For equal degrees \(A=B\), the centered weighted polynomial expansion is uniform, since the centered shifts are bounded by \(R\), their weighted sum vanishes, and the sum of their weighted squares is \(O_r(R^3)\). It gives the ratio approximation (10) with right side \(O_r(R^3/(U_0 V_0))\). The denominators of the rational centered ratios are at most \(2AX=O_r(RX)\), and \(V_0\gg X^{1/2}\), so each candidate interval contains \(O_r(1+R^5\sqrt X)\) rational ratios. Each supplies at most \(A=O_r(R)\) roots, except the matching single terms. The smooth kernel quotient \(C_*=D_v/D_u\) should be counted by the actual smooth parts, not by all exponent vectors up to \(Y\): its numerator and denominator are each at most \(\exp(L/(100R))\). Consequently there are only \(X^{O(1/R)}\) such quotients, and the counts of \(x,y\) and all profile labels are \(X^{o(1)}\). This yields \(X^{1/2+o(1)}\) exceptions in the equal-degree nonsingleton cases. The weight-\(2r\) proof is identical with low prefix absent (for \(q\)-free endpoints the equal-degree matching single terms cannot represent, as already proved). This completes the uniform reduction to the local criteria outside the asserted error.

Truncate the local criteria at maximum low index \(a\le J\). By (12) the omitted endpoint proportion and model probability are \(O_r(e^{-c_r'J})\). The converse construction in §5 is uniform at this cutoff: \(K=\operatorname{sf}_d(L_0^h)\le\exp(O_r(J))\), hence any strict ratio \(m/n=K/G_n^d<1\) is at least \(\exp(-O_r(J))\) with gap from 1 at least \(\exp(-O_r(J))\). Thus all the required factorial arguments are distinct and ordered for \(n\in[X,2X]\) large. The finite local condition on \(q\)-free valuations is periodic modulo \(\mathcal Q=(\prod_{p\le J}p)^q=\exp(O_r(J))\); select precisely the accepted residue classes modulo this period with no small \(q\)-th prime-power divisor. Counting \(q\)-free integers in these classes by Möbius inversion over the remaining \(q\)-th power divisors, coprime to \(\mathcal Q\), gives the corresponding finite-model density with error \(O(\mathcal Q X^{1/q})=X^{1/q+o(1)}\). Indeed each allowed class has \(O(1)\) rounding per divisor \(d\le(2X)^{1/q}\), and the remaining main-series tail is \(O(X^{1/q})\). The elementary count of primes \(O(X/\log X)\) and excluded pure \(q\)-power-kernel cases \(d=1,2\) in the construction of weight \(2r\) are also negligible at the target rate.

These estimates prove (14) on a dyad. Sum over dyadic ranges with scale at least \(\sqrt X\) (where the logarithmic rate is comparable to that at \(X\)) and bound smaller endpoints trivially. The argument uses only the unconditional inputs of the density theorem; the separately proved subpolynomial first-tier asymptotics using certified abc and field counting are not needed for this rate.


## 9. A power-of-log rate via coprime large-prime labels

A stronger upper-block argument gives a power-of-log error for all the density limits, and in fact applies to representations of **any fixed bounded total weight**. In (14) one may replace the error by
\[
                    O_r\!\left(X(\log X)^{-\eta_r}\right)
                    \qquad\text{for some }\eta_r>0.            \tag{19}
\]
This improvement uses the same unconditional analytic inputs and no new conjectures. The following proof was independently audited in the AI research process.

Fix \(r\) and a total weight bound \(W\). By the short nonzero-profile theorem, the support of the profile modulo \(r\) has size at most \(L_X=\exp((\log X)^{2/3+o(1)})\) on \([X,2X]\). It is a union of at most \(W\) contiguous components; each may contain several different nonzero weights. The upper component ends at \(n\) since its top weight is nonzero. Put \(H=\lfloor(\log X)^{1/10}\rfloor\) and fix \(0<\alpha<1/10\).

Choose a large fixed cutoff \(B\), to be specified below, and put \(P_B=\prod_{p\le B}p\), \(\rho_B=\prod_{p\le B}(1-1/p)\). In the long interval \([X,2X]\), a positive proportion \(\gg\alpha\rho_B\) of the labels \(u\) satisfy
\[
                  (u,P_B)=1,\qquad
                 \exists p>X^{1-\alpha}:\ p\mid u.             \tag{20}
\]
Indeed, sum over cofactors \(1\le a\le X^\alpha/2\), \((a,P_B)=1\), and primes \(X/a\le p\le2X/a\). They exceed the threshold in (20), and are unique large prime divisors since their squares exceed \(2X\). For fixed \(B\) the harmonic sum over those cofactors is \(\rho_B\alpha\log X+O_B(1)\); the prime number theorem on \([X/a,2X/a]\) gives at least a fixed constant times \(X/(a\log X)\) primes, uniformly in this range. This proves the stated long proportion, with an absolute lower constant.

The indicator of (20) is the difference of two multiplicative functions into \([0,1]\), namely
\[
    1_{(u,P_B)=1}
       -1_{(u,P_B)=1,\ P^+(u)\le X^{1-\alpha}} .
\]
Apply Matomäki–Radziwiłł Theorem 1 separately to each with \(h=H\) and a **fixed** tolerance small compared to \(\alpha\rho_B\). Its additive \(O(\log\log H/\log H)\) tends to zero. The exceptional proportion is \(O_{B,\alpha}((\log X)^{-\eta})\) for some \(\eta>0\) (the two terms are \((\log H)^{1/3}/(\delta^2H^{\delta/25})\) and \(1/(\delta^2(\log X)^{1/50})\)). Thus, outside that exceptional set and negligible boundary losses, the last \(H\) labels of each endpoint contain at least \(c_0\alpha\rho_B H\) labels satisfying (20), with \(c_0>0\) absolute.

Suppose the upper nonzero component spans at least \(H\) labels. For each of those labels \(u=ap\) with (20), the prime \(p\) divides it exactly once and does not divide any other label of the upper component, since \(p>L_X\). Its upper weight is nonzero modulo \(r\), so the power condition forces at least one label \(v\) in a lower nonzero component to be divisible by \(p\) with nonzero weighted residue. Choose one such lower label per upper label. Write \(v=tp\), where \(1\le t<a\le 2X^\alpha\), using \(v<u\). Its ratio \(v/u=t/a\) has denominator at most \(2X^\alpha\).

If two upper labels \(u,u'\) are assigned to the **same** lower component, then \(|v-v'|\le L_X\), \(|u-u'|\le H\), and
\[
                   |v/u-v'/u'|=O(L_X/X)=o(X^{-2\alpha}).
\]
Distinct rational numbers with positive denominators at most \(2X^\alpha\) are at least \(1/(4X^{2\alpha})\) apart. Thus all such ratios in a given lower component must be the *same* rational number \(t/a\), in lowest terms with denominator \(D\ge2\). This denominator divides each assigned upper label, since the corresponding lower label is integral. Their coprimality with \(P_B\) forces \(D>B\). Each used lower component therefore accounts for at most \(H/B+1\) of the upper labels in the \(H\)-interval. The same bound also covers a component receiving just one assigned label.

There are at most \(W\) lower components, so the total number of assigned labels is at most \(W(H/B+1)\). By Mertens' theorem \(\rho_B\asymp1/\log B\); choose a fixed \(B=B(W,\alpha)\) so large that \(W/B<c_0\alpha\rho_B/2\). For large \(X\) this contradicts the \(c_0\alpha\rho_B H\) labels supplied by (20). Consequently the endpoints admitting **any** representation of weight \(\le W\) with upper nonzero-component length at least \(H\) form a set of size \(O_{r,W}(X(\log X)^{-\eta_{r,W}})\). Unlike the adjacent-pair determinant argument, this does not require just one lower long-index block; it allows all bounded numbers of lower components.

To deduce (19), take \(W=3r\). This replaces the varying-\(\alpha\) upper-tightness estimate of §8 by a power-of-log saving, with the same \(H=J\). The weight-below-\(2r\) and missing-plateau exceptional counts can also be strengthened: use the large-prime threshold \(Y=\exp((\log X)^{3/4})\), which exceeds \(L_X\) by the support-scale theorem. Lack of an exact-once prime \(>Y\) implies either a prime square above \(Y\) or smoothness to \(Y\). The first count is \(O(X/Y)\); for the second, the fractional moment with \(\sigma=1/\log Y\) in §8 gives \(O(X\exp(-c(\log X)^{1/4}))\). Both are much smaller than the power-of-log error. All remaining steps of §8 (lower tightness once the upper length is at most \(J\), bounded-degree profiles, local model truncation and CRT counting) retain the same stronger savings displayed there, so (19) follows. Only the Matomäki–Radziwiłł exceptional proportion in this argument imposes the final slow power-of-log rate.


### Corollary for strictly distinct factorials

For every fixed integer \(r\ge3\), almost no integers \(n\) admit a representation by fewer than \(3r\) strictly distinct factorials that is a perfect \(r\)-th power. More precisely,
\[
 \#\{n\le X:\exists\,1\le a_1<\cdots<a_k=n,\ k<3r,\
                   \prod_{j=1}^k a_j!=\square_r\}
                  =O_r\!\left(X(\log X)^{-\eta_r}\right).       \tag{20}
\]
Allowing \(1!\) makes no difference to this upper bound (omit it). Below weight \(2r\) this follows from the small-weight bound above. For \(2r\le k<3r\), the block analysis, **before restricting to \(q\)-free endpoints**, shows that outside the exceptional set of (19) any such representation must have two upper blocks of length one with matching degrees. Their cumulative groups each have total weight \(r\) on exactly two factorial arguments. If the factorials are all distinct, those two weights are both one, hence total weight 2, impossible for \(r\ge3\). This proves (20). It is a density-zero bound for the distinct-factorial version of the higher-power problem rather than an assertion that no individual such representation exists.
