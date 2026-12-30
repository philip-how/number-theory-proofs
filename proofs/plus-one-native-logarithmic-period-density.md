# Arbitrary-period lower bounds for moderately sized native Fermat square owners

AI-assisted research note, 30 December 2026. No fixed-shift squarefree-infinitude claim. This is a density-one restriction on the entire compatible Pell period, not a bound for one fixed period. It counts a necessary arithmetic profile of genuine actual square owners and allows arbitrary odd periods.

Fix a dyadic color \(s_0\ge1\), let \(U=2^{2^{s_0-1}}\), and let \(r\) range over odd prime ranks. Put \(X=U^r\). Consider an actual odd prime owner \(p\) satisfying
\[
p^2\mid X^2+1,\qquad \operatorname{ord}_p(2)=2^{s_0+1}r.
\]
Let \(R=(X^2+1)/p^2\). It is nonsquare, since a square \(R\) would make \(X^2+1\) an integer square. The least positive negative-Pell solution for R is \((X,p)\): if it is a positive odd power of a smaller norm-minus-one integral-order unit, the real coordinate factors as the smaller real coordinate times an odd integer greater than one, impossible for a power of two. This is the exact least-phase argument in [the companion period proofs](plus-one-compatible-short-period-effective-bounds.md). Thus the regular continued fraction of \(\sqrt R\) has an odd least period \(\ell=2t+1\), and the least negative-Pell convergent comes after the palindrome
\[
(a_1,\ldots,a_t,a_t,\ldots,a_1)
\]
preceding the terminal digit \(2\lfloor\sqrt R\rfloor\). The case \(t=0\) would give p=1, excluded.

For every fixed \(B\in(1,2)\), there is a constant \(c_B>0\) such that, on a single relative density-one set of odd prime ranks, every actual native owner with \(p\le r^B\) has
\[
 \ell> c_B\log p .
\]
More precisely, for any \(a>1,\ \tau\ge0\) with
\[
 B\bigl(a/2+\tau\log\zeta(a)\bigr)<1, \tag{1}
\]
one obtains the uniform simultaneous bound \(t>\tau\log p\) outside a relative density-zero set of prime ranks. Here the exceptional set depends on the fixed parameters \(B,a,\tau,s_0\), not on the chosen owner; because each actual owner has a unique rank, the same proof handles any fixed finite palette of colors.

## 1. The Gaussian half-word height

For a positive integer digit d, put \(V(d)=\begin{pmatrix}d&1\\1&0\end{pmatrix}\). Write the product of the half-period matrices as
\[
 M=V(a_1)\cdots V(a_t)=\begin{pmatrix}u&v\\w&z\end{pmatrix}.
\]
All entries are nonnegative integers, with \(u\ge\prod_{i=1}^t a_i\) by the positive continuant recurrence. In particular the palindrome and negative-Pell convergent give \(p=u^2+v^2\), as in the companion arbitrary odd period bound. Thus every owner with \(p\le Y\) has
\[
 \prod_{i=1}^t a_i\le\sqrt Y. \tag{2}
\]
The norm p depends only on the half-word, not the giant initial digit \(\lfloor\sqrt R\rfloor\), and so each word determines at most one candidate p. This is an upper count, allowing all positive words, whether or not they yield primes, actual rows or true continued fractions.

## 2. Uniform large-deviation count

For a length j, the number of positive words \((d_1,\ldots,d_j)\) satisfying (2) is at most
\[
 Y^{a/2}\sum_{d_1,\ldots,d_j\ge1}(d_1\cdots d_j)^{-a}
   =Y^{a/2}\zeta(a)^j.
\]
This uses \(1\le Y^{a/2}(d_1\cdots d_j)^{-a}\) for each allowed product, and convergence for \(a>1\). Summing all word lengths \(1\le j\le\tau\log Y\), the fixed geometric ratio \(\zeta(a)>1\) gives \(O_a(Y^{a/2+\tau\log\zeta(a)})\) words (if no j qualifies, the count is zero). Therefore the total number of possible owner primes \(p\le Y\) with half-period \(t\le\tau\log p\) is at most this quantity. Each actual native owner supplies at most one rank r, since its order modulo p uniquely determines r in the fixed color.

For rank primes \(r\in[T,2T]\), take \(Y=(2T)^B\). Then every affected rank with any owner \(p\le r^B\) and \(t\le\tau\log p\) is charged to a candidate word as above. The total number is
\[
 O_{a,B,\tau}(T^{B(a/2+\tau\log\zeta(a))}).
\]
By (1) this is \(O(T^{1-\delta})=o(T/\log T)\) for a constant \(\delta>0\). Summing dyads proves a relative density-zero exceptional set among all prime ranks. Since \(B<2\), one can choose \(1<a<2/B\), and then a sufficiently small fixed \(\tau>0\) fulfills (1). This proves the logarithmic lower bound. Also \(p>r\) by the native order, so it implies \(\ell\gg_B\log r\).

## Scope and barrier

The estimate covers every odd least period at once, including growing periods, and does not use a prescribed digit profile. The owner height is genuinely restricted: for \(B\ge2\), (1) has no positive solution because \(a>1\). Extending the tradeoff requires using actual order/rank constraints in the count, not merely counting Gaussian norm words. No bound on high-height or arbitrary-length actual square ownership is implied. In particular this theorem does not prove infinitely many squarefree fixed-shift rows.


## Adaptive near-critical height tradeoff for the arbitrary-period count

AI-assisted refinement of the preceding arbitrary-word theorem, 30 December 2026. The same actual native prime-rank setting and Gaussian half-word identity \(p=u^2+v^2\), with \(\prod a_i\le\sqrt p\), are used. No generic squarefree conclusion.

For all real \(Y\ge e^2\) and integers \(1\le L\le(\log Y)/2\), the number of admissible positive words of length \(1\le t\le L\) with continuant at most \(\sqrt Y\) is bounded by
\[
 C\sqrt Y\,\left[e\left(1+\frac{\log Y}{2L}\right)\right]^L. \tag{A}
\]
Indeed take \(a=1+2L/\log Y\in(1,2]\) in the companion product-digit count. Summing the geometric series of \(\zeta(a)^t\) costs a uniformly bounded multiple of its final term, since \(\zeta(a)\ge\zeta(2)>1\). Elementary integral comparison gives \(\zeta(1+b)\le1+1/b\) for \(b>0\). Thus \(Y^{a/2}=\sqrt Y\,e^L\) and (A) follows.

Fix any function \(h(r)\) with \(h(r)/\log\log r\to\infty\) and \(0<h(r)\le(\log r)/2\) for large r. On each rank dyad \([T,2T]\), put
\[
 H_T=\inf_{T\le v\le2T}h(v),\qquad
 D_T=\log\left(e\,\frac{\log(2T)}{H_T}\right).
\]
The infimum means this statement does not assume monotonicity or regular variation. Then outside a relative-density-zero set of prime ranks, every actual native owner with
\[
 p\le r^2e^{-2h(r)}
\]
has half-period
\[
 t>\left\lfloor\frac{H_T}{16D_T}\right\rfloor\gg H_T/D_T,\qquad T\le r\le2T,
\]
where T ranges over powers of two.

To prove this, on the dyad use \(Y=(2T)^2 e^{-2H_T}\) and \(L=\lfloor H_T/(16D_T)\rfloor\). These are legitimate for large T: \(H_T/\log\log T\to\infty\), \(D_T=O(\log\log T)\), so \(L\ge1\); and \(H_T\le\log(2T)/2\) gives \(L\le(\log Y)/2\). Write \(A_0=\log(2T)\), \(H=H_T,D=D_T\). The function \(z\mapsto z\log(e(1+A_0/z))\) is increasing on positive z (its derivative is \(\log(e(1+A_0/z))-A_0/(z+A_0)>0\)). Therefore
\[
\begin{aligned}
L\log\left[e\left(1+\frac{\log Y}{2L}\right)\right]
&\le \frac{H}{16D}\log\left[e\left(1+\frac{16DA_0}{H}\right)\right]\\
&\le H/4.
\end{aligned}
\]
For the last inequality, \(A_0/H\ge1,D=1+\log(A_0/H)\ge1\), so the logarithm is at most \(D+\log(17D)\le4D\). Thus (A) gives \(O(T e^{-3H_T/4})=o(T/\log T)\) possible words. Each word determines at most one candidate p, which can supply at most one native rank in the fixed color. Summing over dyads proves the assertion simultaneously for all actual owners under the cap.

For example, \(h(r)=\log r\,\log_3 r/\log_2 r\), where \(\log_j\) denotes j-fold iterated natural logarithm, satisfies the assumptions and \(H_T\sim h(r)\), \(D_T\asymp\log_3 r\) uniformly on the dyad. Hence on relative density one, every actual owner with
\[
p\le r^{\,2-2\log_3 r/\log_2 r}
\]
has \(\ell=2t+1\gg\log r/\log_2 r\). The height exponent approaches the critical value 2.

A fixed-period near-critical corollary also follows without assuming \(h/\log\log r\to\infty\). If \(L\ge1\) is fixed and \(A>2L+2\), take \(Y=(2T)^2/(\log T)^A\) in (A). The count is \(O(T(\log T)^{L-A/2})=o(T/\log T)\). Thus outside a relative-density-zero set, no actual native owner with \(p\le r^2/(\log r)^A\) has half-period \(t\le L\). Both results apply to a fixed finite palette by the same unique rank/color charging.

The unrestricted critical cap \(p\le r^2\), and heights above it, do not follow from the product-word count alone. No actual singleton square-owner exclusion is claimed.


## Upper-period large deviations and all-height constant-digit exclusion

AI-assisted extension, 30 December 2026. Companion to the arbitrary-period lower bound above. This is an arbitrary-word upper-tail restriction, with a separate constant-digit result at all owner heights using the named EffectiveABC theorem. It does not eliminate unrestricted square owners.

Fix a dyadic color \(s_0\ge1,\ U=2^{2^{s_0-1}}\). For odd prime rank r put \(X=U^r\). Let p be an actual native prime square owner, \(p^2\mid X^2+1,\ \operatorname{ord}_p(2)=2^{s_0+1}r\). As in the companion Pell results, \(R=(X^2+1)/p^2\) is nonsquare and \((X,p)\) is its least positive negative-Pell solution. Write the least odd continued-fraction period as \(\ell=2t+1\) and the positive half-word as \(a_1,\ldots,a_t\). Its matrix product has first row \((u,v)\) with \(p=u^2+v^2\). Thus each fixed word determines one candidate p, and each actual native p determines at most one rank.

Let \(\phi=(1+\sqrt5)/2,\ \kappa_*=(2\log\phi)^{-1}\).

### 1. Continuant growth relative to the all-one word

For a positive word, the continuant \(K(a_1,\ldots,a_t)=u\) satisfies
\[
 K(a_1,\ldots,a_t)\ \ge\ F_{t+1}\prod_{j=1}^t\frac{a_j+2}{3}, \tag{1}
\]
where F is the Fibonacci sequence \(F_0=0,F_1=1\). To prove this, vary one digit from 1 to d≥1 with all other digits fixed. The continuant factors as \(K_L K_R(d+x+y)\), with \(K_L,K_R\) the continuants of its left/right words, and \(x,y\in[0,1]\) the adjacent reduced continuant ratios (empty contribution zero). This is the product-matrix continuant identity, or follows directly by induction from the recurrence. The ratio to its value at digit 1 is \((d+x+y)/(1+x+y)\ge(d+2)/3\), since this function of \(x+y\le2\) decreases when d≥1. Start with every digit equal to 1, whose continuant is \(F_{t+1}\); changing digits successively proves (1). Also \(F_{t+1}\ge\phi^{t-1}\) for t≥1 by induction on the Fibonacci recurrence. Hence \(t\le\kappa_*\log p+1\), the absolute extremal scale.

### 2. Upper period count; every fixed polynomial height and beyond

For \(a>1\) put
\[
 Z_a=\sum_{d\ge1}\left(\frac{3}{d+2}\right)^a,\qquad
 \lambda_a=\log Z_a-a\log\phi.
\]
The series converges, and \(Z_a\to1\) as \(a\to\infty\). By (1), the number of length-t words with \(p\le Y\) is at most
\[
 Y^{a/2}F_{t+1}^{-a} Z_a^t
 \le \phi^a Y^{a/2} e^{t\lambda_a}. \tag{2}
\]
This is the product-digit upper bound applied to the ratios \((d+2)/3\), counting all positive words even when they do not give primes or actual rows.

Suppose \(\lambda_a<0\), and let \(0<\kappa<\kappa_*\). For \(p\in(Y/2,Y]\) with \(t\ge\kappa\log p\), sum (2) over integer \(t\ge\kappa\log(Y/2)\). This gives
\[
 O_a\!\left(Y^{E}\right),\qquad E=a/2+\kappa\lambda_a .
\]
Here \(E>0\), since \(E=a(1/2-\kappa\log\phi)+\kappa\log Z_a\). Accordingly summing over all p-dyads up to \(Y\) gives the same order bound with a constant depending on the displayed parameters.

For every fixed \(B>1\), choose a sufficiently large fixed a, and then \(\kappa<\kappa_*\) sufficiently close to \(\kappa_*\), so that \(\lambda_a<0\) and
\[
 B\bigl(a/2+\kappa\lambda_a\bigr)<1.
\]
This is possible because at \(\kappa=\kappa_*\) the quantity in parentheses is \(\kappa_*\log Z_a\to0\). On rank dyads \([T,2T]\), charge affected ranks to words for \(p\le(2T)^B\). The upper count is \(O(T^{BE})=o(T/\log T)\), uniformly in the choice of actual owner. Thus, on relative density one of prime ranks, every actual native owner \(p\le r^B\) has
\[
 t<\kappa(B)\log p,\qquad \kappa(B)<(2\log\phi)^{-1}.
\]
Unlike the companion logarithmic lower-period count, this restriction is valid for every fixed B, including \(B\ge2\).

#### Uniform quantitative gap for subpolynomially growing height exponents

The preceding estimate admits explicit dependence on B. For a≥2, integral comparison gives
\[
 Z_a-1\le(3/4)^a+\int_2^\infty(3/(x+2))^a\,dx
       =(3/4)^a(1+4/(a-1))\le5(3/4)^a.
\]
For \(B\ge1\) choose
\[
 a=\left\lceil\frac{\log(40B)}{\log(4/3)}\right\rceil,\quad
 \delta_B=\frac{1}{8Ba\log\phi},\quad \kappa_B=\kappa_*-\delta_B.
\]
Then \(\lambda_a<0\) (indeed \(\lambda_a\le-\tfrac12a\log\phi\)), and
\[
 \frac1{8B}\le E_B=\frac a2+\kappa_B\lambda_a
 =\frac1{8B}+\kappa_B\log Z_a
 <\frac1{3B}.
\]
The implicit constants in (2), its geometric sum over t and its p-dyadic sum are bounded by a fixed power of \(2B\): \(\phi^a\) and the factor from \(t\ge\kappa_B\log(Y/2)\) are \(\exp(O(a))\), the length-series denominator is bounded away from zero, and the p-dyadic geometric denominator is \(1-2^{-E_B}\gg1/B\). Thus one has a count \(O((2B)^c Y^{E_B})\) with an absolute c.

Let \(B(r)\ge1\) be any height exponent with \(B_T=\sup_{T\le v\le2T}B(v)=T^{o(1)}\) on rank dyads. Put \(S=2T\). To avoid using the largest B for smaller owners, partition p into height bands \(S^{b/2}<p\le S^b\) for dyadic \(b=1,2,4,\ldots\) up to \(2B_T\), including the first band (every native \(p>r\ge T>S^{1/2}\) for large T). For the band b, the count of words with \(t\ge\kappa_b\log p\) is
\[
 O((2b)^c S^{b E_b})\ll (2B_T)^c T^{1/3}.
\]
Summing the \(O(\log(2B_T))\) bands gives \(T^{1/3+o(1)}=o(T/\log T)\). As before, word-to-rank charging and dyadic summation show that on relative density one, for every owner \(p\le r^{B(r)}\),
\[
 \kappa_*\log p -t
 \ \gg\ \frac{\log r}{\log(2+\log p/\log r)} . \tag{3}
\]
In fact \(t<\kappa_b\log p\), hence the gap is at least \(\delta_b\log p\gg \log S/\log(2b)\); and \(b\le\max(1,2\log p/\log S)\) in the assigned band. This proves (3) with an absolute positive implied constant. Since \(\log B_T=o(\log T)\), the absolute gap in (3) tends to infinity uniformly across the cap. This is still a height-restricted upper-period theorem; it does not cover arbitrary exponential owner heights.

### 3. Constant-digit profiles absent on density-one ranks at all heights (named EffectiveABC input)

Consider the actual owners whose half-word is \(t\) copies of one positive integer d. Let \(L_0=0,L_1=1,L_{n+1}=d L_n+L_{n-1}\) be the Lucas sequence of parameters \((d,-1)\). Then
\[
 V(d)^t=\begin{pmatrix}L_{t+1}&L_t\\ L_t&L_{t-1}\end{pmatrix},
 \qquad p=L_{t+1}^2+L_t^2=L_{2t+1}=L_\ell.
\]
The last equality follows by computing the top-left entry of \(V(d)^{2t}\) in two ways. Lucas divisibility \(L_m\mid L_n\) when \(m\mid n\) holds here: write \(L_n=(\alpha^n-\beta^n)/(\alpha-\beta)\) for roots of \(T^2-dT-1\); the quotient for \(n=mj\) is the symmetric algebraic integer \(\sum_{k=0}^{j-1}\alpha^{m(j-1-k)}\beta^{mk}\), hence an ordinary integer. Since d≥1, every \(L_m>1\) for m≥3 and the sequence increases strictly from m≥2. Thus primality of \(p=L_\ell\), for odd \(\ell\ge3\), forces \(\ell\) to be prime. This is a prime-index restriction special to constant-digit words, not generic repeated nonconstant blocks.

Use the independently checked [EffectiveABC owner ceiling in the companion note](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/fermat-effective-abc-wieferich-spectrum.md): for fixed color s0 an actual square owner satisfies
\(\log p\le(K_{s_0}+o(1))r/\log_3 r\), where \(\log_3\) is the threefold natural logarithm. This is the only extra input in this subsection. From \(L_n\ge d^{n-1}\) for d≥2 and \(L_n\ge F_n\) for all d≥1, we have \(\log L_\ell\gg(\ell-1)\log(d+1)\) absolutely. Therefore on rank dyads \([T,2T]\),
\[
 \ell\ll_{s_0} \frac{T}{\log_3 T\ \log(d+1)}.
\]
For any fixed d, the number of eligible prime indices ℓ is \(O_{s_0,d}(T/(\log T\log_3 T))=o(T/\log T)\). Each pair (d,ℓ) gives one candidate p and hence one native rank. Taking a finite union proves density-one absence of every constant-digit profile from a fixed finite palette, at all actual owner heights (not only the caps in §2). In particular the all-one extremal Fibonacci profile is excluded.

More generally permit \(d\le D_T\) on the dyad, where \(D_T/\log(2D_T)=o(\log_3 T)\). This entails \(D_T\le(\log_3 T)^2\) for all sufficiently large T and ensures that the displayed index cutoffs have logarithm asymptotic to \(\log T\), uniformly in d≤D_T. The prime number upper bound and \(\sum_{d\le D_T}1/\log(d+1)\ll D_T/\log(2D_T)\) give total rank count
\[
 O_{s_0}\!\left(\frac{T D_T}{(\log T)(\log_3 T)\log(2D_T)}\right)=o(T/\log T).
\]
For instance \(D_T=o(\log_3 T\log_4 T)\) suffices. This strengthens the constant-digit conclusion to a slowly growing palette. It does not treat nonconstant words, and makes no claim of a generic exclusion.

### Scope

The period restrictions are necessary profiles only; an actual prime with ordinary Gaussian continued-fraction complexity in the intermediate range remains possible. The all-height assertion explicitly invokes EffectiveABC only for its owner size ceiling, and does not infer squarefree infinitude from that input alone.
