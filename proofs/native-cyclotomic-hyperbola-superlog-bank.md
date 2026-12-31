# Signed cyclotomic hyperbola: superlogarithmic actual native banks under eventual squarefreeness

31 December 2026. AI-assisted partial theorem for the separate eventual-squarefree question. The argument uses the exact conductor-two cyclotomic reciprocity identity and a simple actual rank-two collision bound, plus the explicitly named ordinary-prime density input for a quantitative coefficient. It is not a proof that the eventual-squarefree hypothesis is impossible without a native-count assumption, or a fixed-shift squarefree-infinitude result.

Fix an odd positive integer \(c>1\) and suppose \(2^n+c\) is squarefree for all sufficiently late positive \(n\) (all-good). Let
\[
 \mathcal W_c=\{q\text{ odd prime}:q\mid 2^n+c
                              \text{ for some positive }n\},
 \qquad A_c(Y)=\#\{q\in\mathcal W_c:q\le e^Y\}.
\]
Under the hypothesis all these primes are actual base-2 Wieferich primes of valuation exactly one at every primal contact; this follows from the periodic square-lifting argument. This is an actual contact bank, not the entire Wieferich population.

Let \(\delta_2\) denote the lower reciprocal-prime density of ordinary base-2 primes,
\[
 \delta_2=\liminf_{x\to\infty}
  \frac{\sum_{\ell\le x,\ \ell\ {\rm ordinary\ to\ }2}1/\ell}{\log\log x}.
\]
The named input Ogarko, *More than one third of primes are non-Wieferich*, [arXiv:2612.36233v2](https://arxiv.org/pdf/2612.36233v2), Theorem 1.2 and its Remark 1.3, gives \(\delta_2>.4745826489\). This is the same primary theorem previously used in this project, not a new proof of it.

**Theorem.** Under all-good,
\[
 \boxed{\quad
 \limsup_{Y\to\infty}\frac{A_c(Y)}{Y\log\log Y}
      \ \ge\ \frac{2\delta_2}{\log2}\ >1.3693 .
 \quad}                                                         \tag{1}
\]
Furthermore if \(A_c(Y)=O(Y^{2-\eta})\) for **any fixed \(\eta>0\)**, then the same inequality holds with liminf in place of limsup. In particular any global \(O(\log X)\) upper envelope on the actual contact bank, or on the larger full base-2 Wieferich population, is incompatible with all-good. In terms of \(X=e^Y\), the new scale in (1) is \(\log X\,\log\log\log X\), not \(\log X\).

There is also a pointwise signed-hyperbola inventory inequality below (8), requiring no upper envelope. It isolates the remaining recurrent-rank weight and low-height burden if a local scale has too few high private sources.

## 1. Exact cyclotomic sources for both signs of an exponent

Use the published unconditional [higher/composite cyclotomic reciprocity identity](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/cyclotomic-higher-composite-reciprocity.md), specializing to \(b=2,m=1,h=1,s=1\). The derivation and exact selected-prime argument were previously checked in the rational-function cyclotomic-symbol theorem. Fix any ordinary auxiliary prime \(\ell\ge5,\ \ell\nmid c\), and write \(\beta_\ell=(2^{\ell-1}-1)/\ell\ne0\) in \(\mathbb F_\ell\).

For each positive \(n\), the actual norm
\[
                 F_\ell^+(n)=\Phi_{2\ell}(2^n,c)
                             =\prod_{\zeta\text{ primitive }\ell}(2^n+c\zeta)
\]
has a nonzero selected symbol source by the exact sum
\[
 \sum_{q\mid F_\ell^+(n),\,q\ne\ell}v_q(F_\ell^+(n))k_q
   =\beta_\ell\, R \pmod\ell,
 \quad
 R=\begin{cases}2^n/(2^n+c),&2^n+c\not\equiv0\pmod\ell,\\1/2,&\text{otherwise}.\end{cases}
\]
Here \(z=-2^n/c\) has exact order \(\ell\) at each listed prime \(q\), and \(k_q\) is defined by \(2^{(q-1)/\ell}=z^{k_q}\pmod q\). The right side is nonzero, so at least one \(q\) has \(k_q\ne0\). Such a \(q\) has the full \(\ell\)-primary part of \(q-1\) in \(\operatorname{ord}_q(2)\); thus \(z\in\langle 2\bmod q\rangle\) and \(-c\in\langle2\bmod q\rangle\). It belongs to the actual native bank under all-good. In fact it has depth exactly one in this norm, as previously proved: otherwise the order-\(\ell\) root lift of \(z\) belongs to the Teichmüller-lifted base-2 subgroup modulo \(q^2\), giving a recurring square contact. Zero-symbol factors are irrelevant. The norm is positive and
\[
                  \log F_\ell^+(n)\le\ell(n\log2+\log(c+1)).     \tag{2}
\]

For the negative exponent \(-n\), use the reciprocal actual norm
\[
                  F_\ell^-(n)=\Phi_{2\ell}(c\,2^n,1).
\]
We justify explicitly the mild generalization of the cited conductor-two identity, rather than silently treating \(c2^n\) as a pure power of 2. In its proof for \(m=s=h=1,\ b=2\), the norm is that of \(x+v\xi\) in \(\mathbb Q(\zeta_\ell)\), \(\xi\) primitive of order \(\ell\), with \(x=2^n,v=c\). The local conductor-two calculation for the symbol \((2,\cdot)_\ell\) and its coefficient \(\beta_\ell\) does not depend on \(x,v\). The tame contribution over 2 is obtained by reducing \(x+v\xi\) to \(v\xi\); the rational scalar has combined symbol one by Galois invariance. All other contributions are the actual norm-divisor places and the unique \(\ell\)-adic place. For \(x=c2^n,v=1\) these steps are unchanged: \(x\) is still divisible by 2, so reduction over 2 gives \(\xi\) itself. At any odd prime dividing \(c\) but not \(2\ell\), both 2 and \(x+\xi\) are units, so there is no extra tame contribution. Every norm-divisor prime outside \(\ell\) is prime to \(2c\), as reduction at a prime of \(x\) makes \(x+\xi\) a unit. The \(\ell\)-adic expansion is still \(x+1+( \xi-1)\), with regular derivative factor \(x/(x+1)\) and singular factor \(1/2\); \(\ell\ge5\) avoids the only exceptional small-conductor correction. Thus the same exact global-symbol calculation gives
\[
 \sum_{q\mid F_\ell^-(n),\,q\ne\ell}v_q(F_\ell^-(n))k_q
 =\beta_\ell\begin{cases}x/(x+1),&x+1\not\equiv0\pmod\ell,\\
                              1/2,&x+1\equiv0\pmod\ell,\end{cases}
 \quad x=c2^n,
\]
where now \(z=-c2^n\) has exact order \(\ell\) at \(q\), and \(2^{(q-1)/\ell}=z^{k_q}\). Since \(\ell\nmid c\), the right side is nonzero. A selected \(k_q\ne0\) again implies \(z\in\langle2\rangle\) and \(-c=z2^{-n}\in\langle2\rangle\), so \(q\in\mathcal W_c\), and again depth one holds in this norm by the same Teichmüller argument.

For a signed exponent \(a\ne0\), define the rational \(z_a=-2^a/c\). At a selected \(q\) for \(a=n>0\) its residue has exact order \(\ell\) directly. For \(a=-n\), the selected reciprocal ratio \(-c2^n\) is precisely \(z_a^{-1}\), hence \(z_a\) also has exact order \(\ell\). Therefore for **each** signed exponent \(a=\pm n\) there is an actual selected prime in the bank with this exact ratio order. Both actual positive integer norms have the bound (2), since \(c2^n+1\le2^n(c+1)\). No external prime-generation or distribution assumption is made here; the nonzero exact reciprocity sum supplies each source.

## 2. Rank-two collision and actual pair multiplicities

For \(q\in\mathcal W_c\), put \(d_q=\operatorname{ord}_q(2)\) and let \(r_q\bmod d_q\) be its actual contact phase. Because \(c\) is odd and greater than 1, 2 and \(c\) are multiplicatively independent. Since \(-c\in\langle2\bmod q\rangle\), the subgroup generated by 2 and \(c\) modulo \(q\) has order at most \(2d_q\) (allowing the extra sign). Choose integers \(u,v\) in an \((M+1)\times(M+1)\) box \(0\le u,v\le M\) with \((M+1)^2>2d_q\) and \(M\ll\sqrt {d_q}\). A collision among \(2^u c^v\bmod q\) gives a nonzero integer difference of absolute value at most \((2c)^M\) divisible by \(q\), since multiplicative independence ensures different exponent pairs give different integers. Therefore
\[
                        \log q\ll_c\sqrt {d_q}.                 \tag{3}
\]
No abc or prime-height restriction is used.

If \(q\) is selected at a pair \((\ell,a)\), exact ratio order \(\ell\) means
\[
 d_q/\ell\mid a-r_q,\qquad \ell\mid d_q,
 \quad (a-r_q)/(d_q/\ell)\not\equiv0\pmod\ell.                   \tag{4}
\]
Hence for any signed exponent interval \(|a|\le N_\ell\), the number of selected pairs for a fixed \(q,\ell\) is at most \(2N_\ell\ell/d_q+1\); this also bounds occurrences if one merely requires exact ratio order and ignores the symbol condition.

For different auxiliary primes \(\ell_i,\ell_j\), a common \(q\) with selected signed seeds \(a_i,a_j\) must have \(a_i\ne a_j\) (the exact residue order of a fixed ratio at \(q\) is unique). Also
\[
 d_q\mid \ell_i\ell_j(a_i-a_j),                                  \tag{5}
\]
because \(z_{a_i}/z_{a_j}=2^{a_i-a_j}\) and its order divides \(\ell_i\ell_j\). This is an exact actual common-source marker.

## 3. Signed hyperbola and quantitative inventory inequality

Take a large real \(Y\) (the logarithmic prime-height limit), lower and upper auxiliary cutoffs \(5\le L_0<L_1=o(Y)\), and let \(\mathcal A\) be the ordinary auxiliary primes in \([L_0,L_1]\) not dividing \(c\). Set
\[
 N_\ell=\left\lfloor\frac{Y/\ell-\log(c+1)}{\log2}\right\rfloor .
\]
For all large enough \(Y\) these are positive. Consider the finite actual signed hyperbola of pairs
\[
                (\ell,a),\qquad\ell\in\mathcal A,\quad
                     1\le |a|\le N_\ell .
\]
By §1 every pair has at least one selected prime \(q\in\mathcal W_c\) with \(q\le e^Y\) by (2). Its total number of pairs is
\[
                P_Y=2\sum_{\ell\in\mathcal A}N_\ell .            \tag{6}
\]
Choose \(D_Y=4YL_1\). Any selected prime with \(d_q>D_Y\) is private to one pair throughout this signed hyperbola. Indeed for two seeds at the same auxiliary (4) would give \(d_q\mid \ell(a_i-a_j)\) with \(0<|\ell(a_i-a_j)|\le2Y/\log2<D_Y\). For two different auxiliaries (5) would give
\[
 0<|\ell_i\ell_j(a_i-a_j)|
  \le (Y/\log2)(\ell_i+\ell_j)\le2YL_1/\log2<D_Y .
\]
This privacy uses the actual exact ratio primes, not coprimality heuristics. It holds across both signs and all auxiliaries at once.

For \(d_q\le D_Y\), by (3) its logarithmic height is at most \(C_c\sqrt{D_Y}\). Define \(\omega_{\mathcal A}(d)=\#\{\ell\in\mathcal A:\ell\mid d\}\). Low-rank \(q\) can support at most
\[
                 \left(\frac{2Y}{d_q\log2}+1\right)
                       \omega_{\mathcal A}(d_q)                 \tag{7}
\]
pairs by (4). The sum of the additive \(+1\) burdens is at most \((\log D_Y/\log L_0) A_c(C_c\sqrt{D_Y})\), since \(d_q\le D_Y\) and the distinct auxiliary factors multiply to at least \(L_0^{\omega_\mathcal A(d_q)}\).

Choose for each pair a single actual selected prime. If this chosen prime is high rank, it is distinct from the chosen prime of every other pair. The number of pairs choosing low-rank primes is bounded by the summed true support counts (7), even if the same prime is chosen several times or other sources are available. Thus the following pointwise inequality holds unconditionally under the all-good hypothesis:
\[
 \boxed{\quad
 A_c(Y)\ge P_Y-\frac{2Y}{\log2}
   \sum_{\substack{q\in\mathcal W_c\\d_q\le D_Y}}
                 \frac{\omega_{\mathcal A}(d_q)}{d_q}
   -\frac{\log D_Y}{\log L_0} A_c(C_c\sqrt{D_Y}).
 \quad}                                                         \tag{8}
\]
This is the exact finite hyperbola crossing inequality. It does not require the upper logarithmic envelope used below, or any unproved distribution of the selected contacts.

## 4. Strong growth and its precise scope

Now suppose \(A_c(Y)=O(Y^{2-\eta})\) for a fixed \(\eta>0\). We may take \(0<\eta<1\) by weakening the premise if necessary. The reciprocal weighted rank sum
\[
                    \sum_{q\in\mathcal W_c}\frac{\log d_q}{d_q}
\]
converges. Indeed \(h=\log q\), and (3) gives \(d_q\gg_c h^2\). For sufficiently large \(h\), monotonicity of \((\log t)/t\) gives \((\log d_q)/d_q\ll_c (\log h)/h^2\). On dyadic shells \(2^j\le h<2^{j+1}\) the count hypothesis bounds the total by \(O_{c,\eta}(j2^{-\eta j})\), which is summable. Choose
\[
 L_0=(\log Y)^2,\qquad L_1=Y^\theta,\qquad
               0<\theta<\frac{\eta}{2-\eta}.
\]
As \(Y\to\infty\), \(\omega_{\mathcal A}(d)\to0\) for every fixed integer \(d\); also \(\omega_{\mathcal A}(d)\le\log d/\log2\). By convergence and dominated convergence on the countable actual bank, the sum in (8) is \(o(1)\), even without its rank truncation. Its \(Y\)-multiple costs \(o(Y)\). The additive burden is also \(o(Y)\), since
\[
 \frac{\log D_Y}{\log L_0}A_c(C_c\sqrt{D_Y})
       \ll Y^{(1+\theta)(2-\eta)/2}\log Y=o(Y).
\]
The strict inequality on \(\theta\) is the reason a fixed subquadratic margin suffices.

Finally (6) gives
\[
 P_Y=\frac{2Y}{\log2}\sum_{\ell\in\mathcal A}\frac1\ell
           +O_c(|\mathcal A|).
\]
The omission of finitely many primes does not affect \(\delta_2\). By its definition, the ordinary auxiliary reciprocal sum up to \(L_1\) is at least \((\delta_2-o(1))\log\log L_1\), and all primes up to \(L_0\) have reciprocal sum \(O(\log\log\log Y)=o(\log\log Y)\) by classical prime Mertens. Since \(\log\log L_1=\log\log Y+O_\theta(1)\) and \(|\mathcal A|\le Y^\theta=o(Y)\),
\[
             P_Y\ge(2\delta_2/\log2-o(1))Y\log\log Y.             \tag{9}
\]
Substitution in (8) proves the liminf claim under the stated subquadratic upper envelope.

The unconditional limsup assertion follows by a clean dichotomy: if it failed, then eventually \(A_c(Y)\le C Y\log\log Y\) for some finite \(C\), which implies the subquadratic hypothesis (e.g. \(\eta=1/2\)). The liminf conclusion just proved would contradict that failed limsup. In particular the all-good hypothesis cannot coexist with \(A_c(Y)=O(Y)\), or with an \(O(\log X)\) upper bound on all base-2 Wieferich primes. The lower coefficient in (1) is \(2\delta_2/\log2>1.3693\) by the indicated primary bound.

The unrestricted actual contact bank might grow much faster, and (8) leaves such a possibility. No unconditional global logarithmic upper envelope for Wieferich primes is known or proved here. This is a genuine stronger obstruction at the superlogarithmic scale, not a fixed-shift squarefree-infinitude result or a proof excluding all-good without further hypotheses.


# Superlogarithmic hyperbola obstruction in every fixed exponent progression, for finite ordinary support

31 December 2026. AI-assisted scope strengthening of the signed cyclotomic hyperbola superlogarithmic bank theorem. The earlier formulation assumed eventual squarefreeness; the argument does not actually need that assumption. It gives stronger recurring ordinary-square implications in arbitrary exponent progressions under an explicit Wieferich count envelope. It still does not establish fixed-shift squarefree infinitude.

## 1. Statement

Fix an integer base \(a\ge2\), a signed integer \(c\ne0\) with \(|c|>1,\ \gcd(a,c)=1\), and assume \(a,|c|\) are multiplicatively independent. Fix \(H\ge1\) and an arbitrary residue \(r\bmod H\), not necessarily reduced. Consider the actual sequence \(a^n+c\) at positive exponents \(n\equiv r\bmod H\), omitting any zero (none occurs under coprimality here). Let \(\mathcal B\) be its actual odd base-\(a\) Wieferich contact bank, excluding primes dividing \(a c H\); write
\[
 B(Y)=\#\{q\in\mathcal B:q\le e^Y\}.
\]
Call an odd prime \(\ell\nmid a\) ordinary to \(a\) when \(a^{\ell-1}\not\equiv1\bmod\ell^2\). Assume **finitely many ordinary primes ever divide values in the specified progression**. This premise is weaker than eventual squarefreeness there, and exact valuation one of the selected primes is not required.

If
\[
 \delta_a=\liminf_{x\to\infty}
 \frac{\sum_{\ell\le x,\ \ell\ {\rm ordinary\ to}\ a}1/\ell}{\log\log x}>0,
\]
then
\[
 \boxed{\quad
 \limsup_{Y\to\infty} B(Y)/(Y\log\log Y)\ge
                    \frac{2\delta_a}{H\log a}.\quad}             \tag{1}
\]
The same bound holds with liminf if \(B(Y)=O(Y^{2-\eta})\) for any fixed \(\eta>0\). No density assertion for general bases is made here. For \(a=2\), Ogarko [arXiv:2612.36233v2](https://arxiv.org/pdf/2612.36233v2), Thm. 1.2 and Remark 1.3, supplies \(\delta_2>.4745826489\), giving the coefficient \(>1.3693/H\) on the scale \(Y\log\log Y=\log X\log_3 X\). Thus a global \(O(\log X)\) envelope on the full base-two Wieferich population is incompatible with finite ordinary support in **any** fixed progression of any fixed odd signed shift \(|c|>1\). Equivalently under that envelope, each such shift/progression has infinitely many **distinct ordinary recurring square primes**, indeed each supplies infinitely many contacts at every exact prescribed valuation, as explained in §4.

If instead only divergence of the ordinary reciprocal-prime sum is assumed, then the same argument gives \(\limsup B(Y)/Y=\infty\), and \(B(Y)/Y\to\infty\) under the fixed subquadratic envelope. This extension requires no quantified rate of divergence.

## 2. Every signed progression label still admits an actual bank source

Use the earlier signed hyperbola proof of the exact conductor-two reciprocity identity (the [higher/composite cyclotomic reciprocity formula](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/cyclotomic-higher-composite-reciprocity.md), \(m=s=h=1\), now with base \(a\)). For an ordinary auxiliary \(\ell\ge5,\ \ell\nmid acH\), the local coefficient is \(\beta_\ell(a)=(a^{\ell-1}-1)/\ell\not\equiv0\bmod\ell\). The exact global sum at the actual norm \(\Phi_{2\ell}(a^n,c)\) has nonzero local factor \(a^n/(a^n+c)\) or \(1/2\) if singular. Thus some actual prime divisor \(q\ne\ell\) has nonzero selected symbol. This reasoning still works for negative \(c\): the complex conjugate factors yield a positive norm; coprimality is unchanged; rational scalar signs have combined odd-order symbol one.

At \(q\), \(z=-a^n/c\) has exact order \(\ell\), and the nonzero symbol means that \(d_q=\operatorname{ord}_q(a)\) has full \(\ell\)-primary part of \(q-1\). Thus \(-c\in\langle a\bmod q\rangle\) and there is a tame phase \(r_q\bmod d_q\) with \(a^{r_q}\equiv-c\pmod q\). For negative signed seed \(u=-n<0\), use the reciprocal actual norm \(\Phi_{2\ell}(c a^n,1)\) as in the signed hyperbola proof. The conductor-two derivation is unchanged for \(x=c a^n\): at rational primes dividing \(a\) the reduction of \(x+\xi\) is \(\xi\), and at other primes dividing \(c\) the tame arguments are units. Its nonzero local factor is \(c a^n/(c a^n+1)\) (or \(1/2\)), since \(\ell\nmid c\). The selected ratio is the inverse of \(-a^u/c\), so this latter has exact order \(\ell\) as well. All selected primes are coprime to \(ac\). Both actual norms satisfy \(\log F\le \ell(n\log a+\log(|c|+1))\).

Now restrict both signs to signed seeds \(u\equiv r\bmod H\). Exact ratio order \(\ell\) gives
\[
                   d_q/\ell\mid u-r_q .
\]
Since \(\ell\nmid H\), \(\gcd(d_q,H)\mid d_q/\ell\). Thus \(u\equiv r\bmod H\) implies \(r_q\equiv r\bmod\gcd(d_q,H)\), and CRT chooses a positive actual exponent \(n'\equiv r_q\bmod d_q,\ n'\equiv r\bmod H\). This proves an actual contact in the specified progression. In particular our finite ordinary-source premise excludes ordinary selected \(q\) once \(\ell\) exceeds the finite list: \(q\equiv1\bmod\ell\) so \(q>\ell\). Likewise fixed \(q\mid H\) are absent for such \(\ell\). Every selected prime is thus a true member of \(\mathcal B\). There is no need to force exact valuation one in the cyclotomic norm; the nonzero reciprocity sum always has a nonzero contributing selected symbol (and nonzero weighted term), whatever the other factors' valuations.

## 3. Counting the signed progression hyperbola

Use \(Y,L_0,L_1\) as in the earlier signed hyperbola argument, and \(N_\ell=\lfloor (Y/\ell-\log(|c|+1))/\log a\rfloor\). Count signed labels \(u\equiv r\bmod H,\ 1\le |u|\le N_\ell\). Their number for each auxiliary is \(2N_\ell/H+O(1)\), uniformly, as the two signed intervals each contain their residue class with error at most one. Thus the finite pair count satisfies
\[
 P_Y=\frac{2Y}{H\log a}\sum_{\ell\in\mathcal A}\frac1\ell
                             +O_{a,c,H}(|\mathcal A|).
\]
Every pair has an actual selected prime in \(\mathcal B\) of height at most \(e^Y\), by §2 and the true norm bound.

All rank and privacy arguments remain valid. For coprime independent \(a,|c|\), \(-c\in\langle a\rangle\) gives a subgroup generated by \(a,|c|\) of size at most \(2d_q\); the elementary rank-two collision bound is \(\log q\ll_{a,c}\sqrt{d_q}\). For different auxiliary primes a common source would imply \(d_q\mid\ell_i\ell_j(u_i-u_j)\), with distinct signed seeds because one fixed residue cannot have two exact different prime orders. For the same auxiliary, contact phases differ by a multiple of \(d_q/\ell\). Choose \(D_Y=4Y L_1/\min(1,\log a)\). Any higher-rank source is private among all signed labels. For rank below \(D_Y\), a source at a given auxiliary supports at most \(2Y/(d_q\log a)+1\) signed labels (we may ignore the progression restriction for this upper bound), hence summed low-rank incidence bounded by
\[
 \frac{2Y}{\log a}
  \sum_{\substack{q\in\mathcal B\\d_q\le D_Y}}\frac{\omega_\mathcal A(d_q)}{d_q}
  +\frac{\log D_Y}{\log L_0} B(C_{a,c}\sqrt{D_Y}),
\]
where \(\omega_\mathcal A(d)\) is the number of the chosen auxiliary primes dividing \(d\). All these counts concern actual eligible primes; the high-rank ones are counted at most once across all signs and auxiliaries.

If \(B(Y)=O(Y^{2-\eta})\), the actual series \(\sum_{q\in\mathcal B}(\log d_q)/d_q\) converges by the same rank-two bound and dyadic logarithmic-height summation. Choose \(L_0=(\log Y)^2,\ L_1=Y^\theta\), \(0<\theta<\eta/(2-\eta)\) (we may take \(0<\eta<1\)). The recurrence sum is \(o(1)\) by dominated convergence as \(L_0\to\infty\); the additive burden is \(o(Y)\) by the strict exponent inequality. Ordinary reciprocal density and prime Mertens give the pair lower coefficient in (1), hence the liminf. If the unconditional limsup assertion failed, \(B(Y)=O(Y\log\log Y)\) would imply the subquadratic premise, contradicting that liminf. This proves (1).

If instead ordinary reciprocal primes have a divergent sum, keep \(L_1=Y^\theta\) and choose \(L_0(Y)\to\infty\) slowly enough that \(\sum_{L_0(Y)\le\ell\le L_1,\ {\rm ordinary}}1/\ell\to\infty\); this is possible by divergence, for example by keeping the discarded initial reciprocal sum at most half the available sum. Ensure \(L_0\ge5\) and \(L_0\le L_1\) eventually. The recurrence tail still tends to zero by dominated convergence, the additive burden is still \(o(Y)\) (using merely \(\log L_0\ge\log5\)), and the pair count divided by \(Y\) tends to infinity. Thus \(B(Y)/Y\to\infty\) under the subquadratic premise; if its limsup were finite, the premise would hold automatically, contradiction.

## 4. Contrapositive actual recurring-square consequence

If the full base-\(a\) Wieferich-prime count is \(O(\log X)\) and the ordinary reciprocal sum diverges, the finite ordinary-source premise is impossible for every fixed progression and base/shift in scope. There are therefore infinitely many actual ordinary prime factors of values in that progression. Discard the finitely many dividing \(acH\). Each remaining ordinary \(q\) has a tame contact there. The order of \(a\bmod q^j\) is \(d_q q^{j-1}\). For each \(j\ge1\), ordinary LTE lifts give one contact phase modulo that order, and among the \(q\) lifts of a contact to the next level, exactly one is deeper; all others have exact valuation \(j\). These lifted phases are congruent to the original tame phase modulo \(d_q\). Since \(q\nmid H\), their compatibility with the prescribed progression modulo \(H\) is unchanged by the \(q\)-power part. Thus CRT supplies infinitely many positive exponents in that progression with each exact prescribed valuation \(j\). There is no count or density claim about squarefree rows; this is a stronger conditional existence of ordinary recurring square owners.

For \(a=2\) the needed reciprocal divergence is the named Ogarko density result above. The new consequence is not contingent on an assumed fixed logarithmic coefficient smaller than a shift-specific threshold: any finite logarithmic upper envelope on Wieferich counts suffices. The envelope is unproved, and no assertion excluding a general eventually squarefree or eventually nonsquarefree shift follows without it.
