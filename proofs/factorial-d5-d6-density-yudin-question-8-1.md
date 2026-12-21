# Density limits for the five- and six-factorial classes

**Result.** All the density limits asked for in Question 8.1 of Fedir Yudin, [*Square products of factorials and a conjecture of Erdős and Graham*](https://arxiv.org/abs/2610.01899), version 1, 1 October 2026, exist. The [four-factorial limit](factorial-d4-density-yudin-question-8-1.md) was proved separately; here we prove the two remaining limits by an explicit convergent series.

For \(c\ge2\) let \(d_c=s(c!)\), the squarefree component of \(c!\). Let \((I_p)_p\) be independent Bernoulli random variables indexed by the primes with
\[
 \mathbb P(I_p=1)=\frac1{p+1}.
\]
Then
\[
 \begin{split}
 \lim_{X\to\infty}\frac{D_5(X)}X&=\frac6{\pi^2}\mathbb P\left(\exists c\ge2:\ \prod_{p\mid d_c,\ I_p=1} p>\sqrt{d_c}\right),\\
 \lim_{X\to\infty}\frac{D_6(X)}X&=\frac6{\pi^2}-\lim_{X\to\infty}\frac{D_5(X)}X .
 \end{split}
 \tag{1}
\]
Each finite truncation is an explicit rational probability times \(6/\pi^2\), and the omitted tail is exponentially summable in the cutoff \(c\), as shown below. Together with \(D_4(X)/X\to1-6/\pi^2\), this resolves Question 8.1, including the requested convergent-series expressions.

**Verification and scope.** The short-block input is the [separate pointwise answer to Question 8.2](factorial-short-blocks-yudin-question-8-2.md), relying on the published reciprocal-phase estimates. The remaining lower-block tightness argument, localized residue-counting inequality, fixed-length cases and density passage below were independently audited by separate AI mathematical reasoning passes. No human peer review, Lean certification or priority claim is made. This is an adjacent factorial Diophantine result; it is not a solution of the original fixed-shift Erdős #1102 cases.

## 1. Preliminaries and upper-block tightness

Use \(P_h(t)=\prod_{j=0}^{h-1}(t-j)\), and \(A=s(A)z(A)^2\) with \(s(A)\) squarefree. A five-factor representation is equivalent to
\[
 P_k(n)P_\ell(m)c!=\square,\qquad n>n-k>m>m-\ell>c\ge1 .
 \tag{2}
\]
The pointwise short-block theorem gives \(k,\ell,c\le X^{o(1)}\) uniformly for \(X\le n\le2X\), since the two blocks and \([1,c]\) are pairwise disjoint and their entire combined exponent-profile support has length \(X^{o(1)}\). Let \(L_X=X^{o(1)}\) denote a common maximum.

The upper-length tightness proof in [§2 of the four-factorial note](factorial-d4-density-yudin-question-8-1.md#2-the-upper-length-is-tight) carries over: for every \(\epsilon>0\), there is a fixed \(K\) such that the upper limiting proportion of endpoints that admit (2) with \(k>K\) is below \(\epsilon\). Here is why the additional factorial causes no change. In a hypothetical upper block of length at least any \(h(X)\to\infty\), the uniform short-interval theorem of [Matomäki–Radziwiłł](https://annals.math.princeton.edu/wp-content/uploads/annals-v183-n3-p06-p.pdf) applied to the smooth-number indicator gives, outside a vanishing density of endpoints, \(\gg\alpha h\) labels \(u\) having a prime \(p>X^{1-\alpha}\). All but \(O(\alpha X)+o_\alpha(X)\) endpoints have one such \(u\) whose neighbor \(w=u-1\) lies in the block and has \(q\mid s(w)\), \(q>X^{3\alpha}\), by the small-prime second-moment/Markov argument in the cited note. The two primes exceed both block lengths **and** \(c\), so neither can divide \(c!\). They must therefore both occur in the lower block. Writing \(u=ap\), the lower multiple \(v=tp\) has \(0<t<a\); for a lower multiple \(v'\) of \(q\) one has \(q\mid a(v'-v)+t\ne0\), with absolute value \(<X^{3\alpha}\), impossible. Letting fixed \(\alpha\downarrow0\) gives upper tightness exactly as in the four-factorial proof.

Also recall the elementary square-part estimate
\[
 \log z(P_h(t))\le\sum_{j<h}\log z(t-j)+O(h\log(2h)).
 \tag{3}
\]
For a fixed upper-length bound \(K\) and any fixed \(\varepsilon_u>0\), outside a power-saving exceptional set of upper endpoints all upper square parts \(z(P_k(n))\) with \(k\le K\) are \(\le X^{\varepsilon_u}\). For any fixed lower label \(m,\ell,c\), the required upper squarefree component is \(D=s(P_\ell(m)c!)\). For each \(k\le K\) and upper square part \(x\le X^{\varepsilon_u}\), \(P_k(n)=D x^2\) has at most one \(n\) by monotonicity. Thus each possible lower label \((m,\ell,c)\) gives at most \(K X^{\varepsilon_u}\) typical upper endpoints, a fact used throughout.

## 2. Lower-block tightness, including the \(c!\) cancellation

We show that with \(k\le K\) fixed, there is a constant \(L_0(K)\) such that endpoints admitting (2) with \(\ell\ge L_0\) number \(o(X)\). The fact that \(c!\) can cancel the small prime factors of the lower block is the main new difficulty compared to the four-factor case.

First, every prime in \((c/2,c]\) occurs to exponent one in \(c!\), so divides the upper or the lower product. Taking log weights and using the prime number theorem gives
\[
 c\ll (K+\ell)\log X,\qquad\text{in particular }c\ll\ell\log X\text{ if }\ell\ge K.
 \tag{4}
\]
Choose a fixed small \(a_0>0\), say \(a_0=1/16\). Then take a sufficiently small fixed \(\delta>0\) depending on \(a_0\), and \(L_0\) sufficiently large depending on \(K,\delta\). Split at \(c=\delta\ell\log X\).

### Small \(c\): two labels with small squarefree parts

For the lower labels \(w_j=m-j\), \(0\le j<\ell\), write \(w_j=d_j y_j^2\), \(d_j=s(w_j)\). Contributions of primes \(q\le\ell\) to \(\sum_j\log d_j\) are bounded by
\[
 \sum_{q\le\ell}(\ell/q+1)\log q=O(\ell\log(2\ell)).
\]
A prime \(q>\ell\) occurs in at most one lower label. If its valuation there is odd, it must divide the upper product or \(c!\), by (2). Therefore
\[
 \sum_{j<\ell}\log d_j
 \le O(\ell\log(2\ell))+K\log(2X)+\vartheta(c).
 \tag{5}
\]
If \(c\le\delta\ell\log X\), the right side is at most \((a_0/4)\ell\log X\) for sufficiently small fixed \(\delta\), sufficiently large \(L_0\), and all sufficiently large \(X\): \(\log\ell=o(\log X)\) uniformly. Thus at least \(3\ell/4\) labels have \(d_j\le X^{a_0}\). Pick two distinct ones. Their difference gives
\[
 d_1y_1^2+h=d_2y_2^2,\qquad 1\le |h|\le\ell ,
\]
with positive variables of polynomial height. By T. Tao, [*Products of consecutive integers with unusual anatomy*](https://arxiv.org/abs/2603.27990), v3, Lemma 2.10, there are \(X^{o(1)}\) solutions to each such equation, uniformly for polynomial-height coefficients and nonzero \(h\). This is the uniform Pell/linear-squares bound; it follows by factoring a norm in a real quadratic field (or a difference of squares in the split case) and the ordinary divisor bound. Summing over \(d_1,d_2\le X^{a_0}\), offsets, \(\ell,c\le L_X\), and recovering \(m\) from one label and offset, gives at most \(X^{2a_0+o(1)}\) possible lower labels. Each has at most \(KX^{\varepsilon_u}\) typical upper endpoints. Choose \(2a_0+\varepsilon_u<1\). This is \(o(X)\).

### Large \(c\): localized counting of residue collisions

Suppose \(c>\delta\ell\log X\). Write
\[
 W=\sum_{c/2<q\le c,\ q\ {\rm prime}}\log q\sim c/2 .
\]
Every such prime not dividing the upper product must divide the lower block. The log mass of possible exceptions is at most \(K\log(2X)\). Since \(\ell\ge L_0\) and \(c>\delta\ell\log X\), choose \(L_0\) so large that this exception mass is at most \(W/10\). Also \(q>\ell\) throughout the prime interval for large \(X\).

Fix \(c,\ell\) and a box of length \(Y=X^\gamma\) for \(m\), with \(0<\gamma<\delta/10\). Let \(\mathcal S\) be the set of possible \(m\) in that box for which there exists a representation with \(k\le K\); put \(N=|\mathcal S|\). For each prime \(q\in(c/2,c]\), let \(N_q\) count those \(m\) whose lower block contains a multiple of \(q\). Each \(m\) may have different exceptional primes, but the uniform log-mass bound gives
\[
 \sum_q N_q\log q\ge N(W-K\log(2X)).
\]
The good \(N_q\) integers occupy at most \(\ell\) residue classes modulo \(q\), so by Cauchy--Schwarz they have at least \(N_q^2/\ell-N_q\) ordered distinct pairs congruent modulo \(q\). Each ordered pair of distinct \(m,m'\) in the box has \(\sum_{q\mid m-m'}\log q\le\log Y\). Summing collisions and using weighted Cauchy--Schwarz again yields
\[
 \frac{N^2(W-K\log(2X))^2}{\ell W}-NW
 \le N(N-1)\log Y.
 \tag{6}
\]
For \(N>0\), the coefficient \((W-K\log(2X))^2/(\ell W)-\log Y\) is at least a positive constant times \(\delta\log X\), by the chosen bounds. Consequently \(N\ll_\delta c/\log X\ll_\delta\ell\), where the last step uses (4). Thus, for each fixed \(c,\ell\), there are at most \(X^{1-\gamma+o(1)}\) possible lower endpoints, using \(O(X/Y+1)\) boxes. The numbers of length and \(c\) labels are \(X^{o(1)}\). Multiplying by the upper multiplicity \(KX^{\varepsilon_u}\) with \(\varepsilon_u<\gamma/2\) still gives \(o(X)\).

This proves the asserted lower tightness for every fixed \(K\), even when \(k=1\). In combination with upper tightness, (2) has jointly tight lengths: for every \(\epsilon>0\) one may restrict to finitely many fixed length pairs after discarding a fraction less than \(\epsilon\) and an \(o(1)\) exceptional fraction.

## 3. All fixed length pairs except \(k=\ell=1\) give zero density

For fixed \(k,\ell\), (4) in its general form gives \(c=O_{k,\ell}(\log X)\). Let \(Y=C_{k,\ell}\log X\) be a bound for \(c\). In addition to the square-part bound from (3), on all but a power-saving exceptional set of labels \(u\le2X\), the part of \(u\) supported on primes at most \(Y\) is at most \(X^\delta\), for each fixed \(\delta>0\). To see this, if that part exceeds \(X^\delta\), \(u\) has a \(Y\)-smooth divisor above this threshold. The number of such \(u\) is at most
\[
 2X\sum_{\substack{d>X^\delta\\P^+(d)\le Y}}\frac1d
 \le2X^{1-\delta/2}\prod_{q\le Y}(1-q^{-1/2})^{-1}
 =X^{1-\delta/2+o(1)} .
\]
Apply this to the fixed number of labels in each block. Consequently, on typical upper and lower endpoints the parts of their squarefree components supported on primes \(>Y\) have logarithmic sizes respectively
\[
 k\log n+O_k(\delta_u\log X),\qquad
 \ell\log m+O_\ell(\delta_m\log X)
\]
with arbitrarily small fixed \(\delta_u,\delta_m>0\), where small endpoints can be treated separately. These rough components are **equal** by (2), since \(c!\) involves no prime above \(Y\).

If \(k>\ell\), equality is impossible on typical upper endpoints, even using the full height of the lower block. If \(k<\ell\), typical lower endpoints obey \(m\ll X^{k/\ell+O_{k,\ell}(\delta_m)}\), a power-saving range for small \(\delta_m\). Atypical lower endpoints also number \(X^{1-\delta'}\) for some \(\delta'>0\), by the divisor estimates just given. In both cases multiply by \(O(\log X)\) possibilities for \(c\), and use the upper multiplicity \(X^{\varepsilon_u}\), choosing the latter sufficiently small relative to the fixed savings. Thus unequal fixed lengths give zero density.

Let \(k=\ell=h\ge2\). Once more the atypical lower square parts can be discarded by a power-saving exceptional count and small upper multiplicity. Also \(m<X^{\delta_0}\) can be discarded for a fixed \(0<\delta_0<1/2\), using the at most \(O(\log X)\) choices of \(c\) and small upper multiplicity. So take \(m\ge X^{\delta_0}\). Put \(S=s(c!)\), \(D_n=s(P_h(n))\), \(D_m=s(P_h(m))\). Equation (2) gives \(D_m=D_n S/g^2\) with \(g=\gcd(D_n,S)\). Since \(c=O(\log X)\), the number of possible divisors \(g\mid S\) is at most \(2^{\pi(c)}=X^{o(1)}\). For typical upper and lower square parts \(x,y\) we then have
\[
 \frac{P_h(m)}{P_h(n)}=\frac{y^2 S}{x^2g^2}.
\]
Use the centered polynomial \(F_h(Z)\) from [§4 of the four-factorial proof](factorial-d4-density-yudin-question-8-1.md#4-any-fixed-nontrivial-lengths-give-zero-density-on-squarefree-upper-endpoints), with \(U=n-(h-1)/2\), \(V=m-(h-1)/2\). For fixed \(x,y,c,g\),
\[
 \left|V/U-(y^2S/(x^2g^2))^{1/h}\right|\ll_h\frac1{UV}
 \ll X^{-1-\delta_0}.
\]
The candidate rational ratios \(V/U\) with denominators at most \(4X\) are separated by at least \(1/(16X^2)\), so there are \(O(X^{1-\delta_0})\) possibilities. For each ratio \(\lambda=V/U<1\), the polynomial
\[
 x^2g^2F_h(\lambda U)-y^2 S F_h(U)
\]
is nonzero and has at most \(h\) roots: its leading and next nonzero coefficients could both vanish identically only if \(\lambda^2=1\). Taking typical \(x,y\) exponents each sufficiently small compared to \(\delta_0\) and the fixed exceptional-set savings, and summing over \(c,g\) (only \(X^{o(1)}\) choices), gives \(o(X)\) endpoints for equal fixed length at least two.

Joint tightness now implies that outside an \(o(X)\) set of endpoints, every five-factor representation that exists has both lengths equal to one. Indeed restrict first to a finite set of length pairs after deleting an arbitrarily small limiting fraction and then use the zero-density fixed-pair results; finally let that fraction tend to zero.

## 4. The exact limiting criterion and convergent series

Up to a density-zero exception, a squarefree \(n\) cannot have a representation by fewer than five factorials, by the known estimates for \(D_2,D_3\) and our four-factor result. A one-one representation has
\[
 n m c!=\square,\qquad n-1>m>m-1>c .
\]
Let \(d_c=s(c!)\). Since \(n\) is squarefree, its necessary condition is
\[
 s(n c!)=\frac{n d_c}{\gcd(n,d_c)^2}<n
 \quad\Longleftrightarrow\quad \gcd(n,d_c)^2>d_c .
 \tag{7}
\]
Indeed \(m=s(n c!)v^2<n\). Conversely, for **each fixed** \(c\ge2\), whenever (7) holds, choose \(m=s(n c!)\). The ratio \(m/n\) is one of finitely many positive rational numbers strictly below 1 for that fixed \(c\), and \(m\ge n/d_c\), so for sufficiently large \(n\) all the factorial arguments are distinct and the displayed inequalities hold. This produces a five-factor representation. The possible \(c=1\) gives \(d_1=1\) and no strict inequality.

The consecutive-pair construction and the use of the squarefree part of a factorial already appear in [Erdős–Graham, *On products of factorials* (1976), pp. 353–354](https://www.renyi.hu/~p_erdos/1976-25.pdf) and in Yudin, §§7–8. The new conclusion here is that this construction characterizes the five-factorial class outside a density-zero set and yields the full limit.

For every fixed \(C\), let \(E_C\) be the set of squarefree positive integers satisfying (7) for at least one \(2\le c\le C\). Its natural density is
\[
 d(E_C)=\frac6{\pi^2}\,
 \mathbb P\left(\exists\, 2\le c\le C:\,
 \prod_{p\mid d_c,\ I_p=1}p>\sqrt{d_c}\right).
 \tag{8}
\]
This follows from the classical squarefree density and elementary finite CRT counting: conditional on squarefreeness, the prime-inclusion probabilities for a fixed finite prime set are independent, with \(\mathbb P(p\mid n)=1/(p+1)\). Thus each finite probability is explicitly rational by inclusion-exclusion over the primes at most \(C\).

Crucially the infinite tail is uniformly negligible, even when \(c\) can vary with \(n\) without any size cutoff. Indeed (7) forces \(n\) to be a multiple of some divisor \(e\mid d_c\) with \(e>\sqrt{d_c}\). Hence for all \(X\),
\[
 \frac1X\#\{1\le n\le X:\exists c>C,\ \gcd(n,d_c)^2>d_c\}
 \le\sum_{c>C}\sum_{\substack{e\mid d_c\\e>\sqrt{d_c}}}\frac1e
 \le\sum_{c>C}\frac{\tau(d_c)}{\sqrt{d_c}} .
 \tag{9}
\]
There is no additive rounding loss because \(\lfloor X/e\rfloor\le X/e\). The last series converges exponentially: \(d_c\) is squarefree and contains the product of all primes in \((c/2,c]\), so \(\log d_c\gg c\) by the prime number theorem, while \(\tau(d_c)=2^{\omega(d_c)}\le2^{\pi(c)}=\exp(o(c))\). Therefore the limiting squarefree union density described by (8) exists, with error bounded by (9), and an explicitly convergent series is obtained by summing the probabilities of \(E_c\setminus\bigcup_{j<c}E_j\) in the finite independent-prime model. Here \(E_c\) in this last expression denotes the individual event for the index \(c\).

By §3 and the known smaller-class estimates, the five-factorial class and this squarefree union differ by a density-zero set. The lower comparison uses the fixed-\(C\) sufficient condition, followed by \(C\to\infty\); the upper comparison uses the necessity of (7) at density-one and the uniform tail (9). This proves the first limit in (1).

Finally, every nonsquarefree nonsquare integer has a four-factor representation and squares have a two-factor representation, as in the previous note. A squarefree composite \(n=ab\) with \(a,b>1\) has
\[
 n!(n-1)!a!(a-1)!b!(b-1)!
 =n ab\,((n-1)!(a-1)!(b-1)!)^2=\square .
\]
Any repeated factorial factors cancel in pairs, and \(1!\) may be omitted; the largest factorial \(n!\) remains. Thus \(F(n)\le6\). Prime \(n\) have no representation, since \(n\) occurs in \(n!\) once and in no smaller factorial. Primes have density zero, as do the squarefree integers in the first three finite-factor classes (including the four-factor class by the separate proof). It follows that \(D_6(X)/X\) tends to the remaining squarefree density in (1).


## 6. Certified numerical values

The independent-prime model gives the rigorous intervals
\[
\begin{split}
0.407624270496&\le \lim D_5(X)/X\le 0.407624270771,\\
0.200302831083&\le \lim D_6(X)/X\le 0.200302831358 .
\end{split}
\]
The full [integer-arithmetic certificate](../checks/factorial-d5-d6-density.js) can be reproduced with Node.js (no packages), and the finite computations were separately reproduced by another enumeration. Here is the analytic and arithmetic specification.

The indices \(c=2,3,6,7,11\) show that any selected prime in \(\{2,3,5,7,11\}\) already satisfies at least one event (7): the corresponding squarefree components are \(2,6,5,35,77\). Thus for survival we first condition these five primes to be absent, with probability \(2310/6912\). At \(C=100\) twenty primes remain, from 13 to 97. Enumerate all their subset masks. For each \(c=2,\ldots,100\), mark every qualifying subset of the remaining prime factors of \(d_c\) (product squared greater than \(d_c\)), and mark all supersets by subset zeta closure. There are exactly 66,808 surviving masks. The weight of a mask in the remaining independent model is the product of its absent primes divided by the product of all \((p+1)\) in that model. This yields the exact unconditional-in-the-squarefree-model survival probability through \(c=100\),
\[
 q_{100}=\frac{3356086572215662855995376424033}
 {10185856932689370390693150720000}.
\]

For the tail after \(C=100\), still conditional on the five small primes absent, write \(G_c=\prod_{p\mid d_c,\ I_p=1}p\). Since \(E G_c=\prod_{p\mid d_c,\ p>11}2p/(p+1)\), Markov's inequality bounds the individual additional event probability by
\[
 \frac{\prod_{p\mid d_c,\ p>11}2p/(p+1)}{\lfloor\sqrt{d_c}\rfloor}.
\]
Summing these rational upper bounds for \(101\le c\le999\) with each term rounded upward at scale \(10^{40}\) gives total upper numerator \(13475582289846797828184720632266\) at that scale. For \(c\ge1000\), use Rosser--Schoenfeld, [*Approximate formulas for some functions of prime numbers*](https://denisevellachemla.eu/Rosser-Schoenfeld-1962.pdf), Theorem 4 (3.14), Theorem 9 (3.32), and the explicit upper bound for \(\pi(c)\) in (3.6):
\[
 \log d_c\ge\vartheta(c)-\vartheta(c/2)>
 \bigl(1-1/(2\log c)-0.50812\bigr)c>0.419c,
 \qquad \log\tau(d_c)<0.127c.
\]
Thus even the unconditional divisor-tail estimate \(\tau(d_c)/\sqrt{d_c}\), applicable also to the conditional prime model on absent small primes, is \(<e^{-0.08c}\), and its sum over \(c\ge1000\) is \(<10^{-32}\).

Multiply the full additional conditional tail by \(2310/6912\). It bounds the decrease of \(q_{100}\), whose remaining factor \(6/\pi^2\) gives the \(D_6\) density; the \(D_5\) density increases correspondingly. The linked program performs this arithmetic entirely in integers, rounds outwards at scale \(10^{12}\), and bounds \(\pi\) outwards by forty alternating terms of each arctangent in Machin's formula. It asserts the exact numerators and the displayed endpoints.

In particular \(D_5\) has limiting density about \(40.762427\%\), \(D_6\) about \(20.030283\%\), and \(D_4\) about \(39.207290\%\). The first five primes listed above also show directly that sufficiently large squarefree integers divisible by any of \(2,3,5,7,11\) have a representation by five factorials, so all sufficiently large members of \(D_6\) are coprime to \(2310\).


## 7. Quantitative convergence

In fact there is a fixed \(a>0\) such that, for \(k=4,5,6\) and the limiting constants \(d_k\) above and in the four-factorial note,
\[
 D_k(X)=d_kX+O\!\left(X\exp(-a\sqrt{\log\log X})\right).
 \tag{10}
\]
This slow but explicit rate follows by choosing the parameters in the preceding arguments uniformly. The uniform argument and the error comparisons below were independently audited. We include the details because upper-block tightness alone, without these choices, gives only an unspecified \(o(X)\).

On a dyad \([X,2X]\), put \(L=\log X\), \(K=h=\lfloor L^{1/10}\rfloor\), and \(\alpha=(\log L)^{-1/2}\). The strengthened [bounded-bank support-scale theorem](factorial-short-blocks-yudin-question-8-2.md#7-stronger-support-scale-theorem-subexponential-bound-with-exponent-23) gives all block lengths and \(c\) at most \(\exp(L^{2/3+o(1)})\), hence much less than \(X^\alpha\). The upper-length argument applies to four and five factors (in the four-factor case omit \(c!\)).

In the Matomäki–Radziwiłł Theorem 1 error estimate, take the tolerance to be a sufficiently small constant multiple of \(\alpha\). Its additional term \(O(\log\log h/\log h)\) is \(o(\alpha)\); the exceptional proportion is
\[
 O\!\left(\frac{(\log h)^{1/3}}{\alpha^2 h^{a_1\alpha}}+
           \frac1{\alpha^2(\log X)^{1/50}}\right)
 \ll \exp(-a_2\sqrt{\log\log X})
\]
for fixed positive constants \(a_1,a_2\). The theorem permits \(h,\alpha,f_X\) to vary uniformly. The long average of nonsmooth labels is \(\gg\alpha\) also at this varying \(\alpha\): sum the prime counts of \([X/a,2X/a]\) for \(1\le a\le X^\alpha/2\); these primes exceed \(X^{1-\alpha}>\sqrt{2X}\) and are unique, and the prime number theorem gives the bound from the harmonic sum.

For the varying-alpha bad-neighbor estimate, use a fractional moment instead of the fixed-alpha second moment. Let \(Y=X^{3\alpha}\), \(\sigma=1/\log Y\), and \(U_Y(w)=\prod_{q\le Y}q^{v_q(w)}\). The positive divisor expansion of \(U_Y(w)^\sigma\) gives
\[
 \sum_{w\le2X} U_Y(w)^\sigma
 \le2X\prod_{q\le Y}\left(1+\frac{q^\sigma-1}{q(1-q^{\sigma-1})}\right)\ll X,
\]
because \(q^\sigma\le e\), \(q^\sigma-1\ll \sigma\log q\), and \(\sum_{q\le Y}\log q/q\ll\log Y\). The labels with square part above \(X^{1/4}\) number \(O(X^{3/4})\). For the other bad neighbors in the dyad, \(U_Y(w)\ge X^{1/2}/O(1)\); the moment bound gives \(O(Xe^{-1/(7\alpha)})\) such neighbors for large \(X\). Markov on the last \(h\) positions loses a factor \(O(1/\alpha)\), harmless at this scale. The determinant argument in §1 therefore bounds the proportion admitting upper length \(>K\) by \(\exp(-a_3\sqrt{\log\log X})\). All the inequalities used there remain valid with varying \(\alpha\) because the block bound is much smaller than \(X^\alpha\).

Next work with upper length \(k\le K\). Discard upper labels whose individual square parts exceed \(\exp(L/(2K^5))\) anywhere in the first \(K\) positions. The divisor count gives an exceptional count \(\ll KX\exp(-L/(2K^5))=X\exp(-\Omega(L^{1/2}))\). By (3), the upper square part \(x\le X^{K^{-4}}\) after adjusting constants for sufficiently large \(X\), since \(K\log K\ll L/K^4\). Thus the multiplicity of upper endpoints per lower label is \(KX^{K^{-4}}\).

The lower-length split of §2 is uniform when its constant threshold \(L_0\) is replaced by \(C K\) for a sufficiently large fixed \(C\). In the small-\(c\) case take the same fixed \(a_0,\delta\); in (5), \(K/\ell\le1/C\) and \(\log\ell=o(L)\). In the large-\(c\) case \(K\log(2X)\le W/10\) as before. The two counts, multiplied by \(KX^{K^{-4}}\), retain fixed power savings, since the length, offset and \(c\)-label counts are \(\exp(O(L^{2/3+o(1)}))=X^{o(1)}\). This allows both lengths to be bounded by \(R=C K\) outside the claimed exceptional set.

For these lengths, \(c\le O(KL)\). In §3 use the roughness cutoff \(Y=C'KL\) for an appropriate fixed \(C'\). In each of the at most \(R\) labels of either block discard a smooth part above \(X^{1/(100R^2)}\). The Rankin bound there is
\[
 O\!\left(X\exp(-L/(200R^2)+O(\sqrt{KL}))\right),
\]
which is \(X\exp(-\Omega(L^{4/5}))\); multiply by \(R\) for all offsets. Additionally require each individual lower square part below \(X^{1/(200R^3)}\), for a total lower square part \(y\le X^{1/(100R^2)}\) by (3). The exception is \(X\exp(-\Omega(L^{7/10}))\). Both lower exceptional savings dominate the upper multiplicity \(KX^{K^{-4}}=\exp(O(L^{3/5}))\) and polylogarithmically many remaining \(k,\ell,c\) labels. Upper exceptions are discarded directly.

The rough log-kernel losses are \(O(L/R)\), much smaller than a full degree gap. Unequal lengths still give either impossibility or a lower endpoint \(m\le X\exp(-\Omega(L/R))\), so their count times the upper multiplicity is negligible. For equal lengths at least two, take \(m\ge X^{1/2}\), smaller \(m\) contributing negligibly. The centered-root expansion used in §3 is now uniform: \(F_h(U)=U^h\exp(O(h^3/U^2))\) follows by expanding the logarithms of the centered factors (their shifts sum to zero), so the ratio error is \(O(R^2/(UV))\). The candidate interval holds \(O(R^2X^{1/2})\) rational ratios. For \(g\) in that argument, count directly \(g\le X^{1/(100R)}\), because \(g\) divides the total \(Y\)-smooth part of the upper block, rather than bounding \(\tau(s(c!))\) for a growing \(c\). The counts of \(x,y,g,c,k,\ell\) are \(X^{o(1)}\), and each ratio supplies at most \(R\) roots as before. This yields \(X^{1/2+o(1)}\) endpoints, negligible here. The same estimates with \(c=1\) and \(s(c!)=1\) apply to four factors.

For the five-factor density truncate the criterion in (7) at \(c\le K\), incurring an exponentially small \(O(X e^{-a_4K})\) error from (9). The converse construction is uniform in this range: \(d_c\le\exp(O(K))\), so \(m=n d_c/g^2\ge n/d_c\gg K\) and, when the inequality is strict, \(n-m\ge n/d_c^2\gg1\). Put \(Q=(\prod_{p\le K}p)^2=\exp(O(K))\). The finite event is periodic modulo \(Q\); select the allowed residue classes that also avoid the small prime squares. Counting squarefree numbers in those classes by Möbius inversion over the primes above \(K\) has uniform error \(O(Q\sqrt X)=X^{1/2+o(1)}\), since the additional square divisor is coprime to \(Q\). This yields the finite-model density uniformly on the dyad. As \(D_2,D_3=O(\sqrt X)\) and primes have count \(O(X/\log X)\), combining the preceding estimates gives error \(O(X\exp(-a\sqrt{\log\log X}))\) on each dyad. Sum over dyads of scale at least \(\sqrt X\), where the logarithmic factor is comparable to the one at \(X\), and bound the smaller indices trivially. This proves (10).
