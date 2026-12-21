# Actual square owners with prescribed low cofactor residues

*AI-assisted proof note, 21 December 2026; independently audited within the AI research process. This excludes particular classes of isolated square owners, not arbitrary owners. The core screens are unconditional; the all-height and effective-radical refinements explicitly identify their checked inputs.*

Fix a nonzero signed integer \(c\), write \(N=n!\), and consider an actual prime-square owner \(p>n,\ p^2\mid N+c\), with cofactor \(Q=(N+c)/p^2\). We count physical rows \(X\le n\le2X\). All menus are fixed across each such dyad, but can vary with \(X\). The main exclusions are:

* For \(p\le Cn^A\), \(A\ge1\), a menu of at most \(X^\eta\) prescribed normalized low binary residue words modulo \(2^{\lfloor\beta\log_2 X\rfloor}\) is avoided by every actual owner on density-one rows when \(\eta<1/3\) and \(\beta\ge A-1/3+\eta\). The critical endpoint is included.
* For affine expressions for \(Q\) with arbitrary summands divisible by the same \(2^{\lfloor\beta\log_2 X\rfloor}\), and residual numerator \(|b|\) and denominator \(d\) at most \(X^K\), the analogous threshold is \(\beta\ge A-1/3+2K\), \(K<1/6\). There is no bound on the individual summands or their prime support.
* Fixed low rational-polynomial profiles have critical threshold \(\beta\ge m(A-1/3)\), with \(m\) the largest geometric root multiplicity of the residual polynomial (in particular \(m=1\) for a separable polynomial of **any** fixed degree). There is a discriminant-weighted menu extension and a pointwise fixed-prime-support threshold \(\beta>A m\).
* Arbitrary low-residue intervals, rather than just exact residues, are covered by square-denominator Farey cluster bounds. A height-adaptive estimate also extends the size of allowed menus at exponential prime heights.

These results constrain the actual cofactor of a square owner. A generic cofactor need not satisfy any of the prescribed low profiles.

## 1. Candidate primes and the depth-specific fibre bound

For every prime \(p>n>|c|\), the number of physical hits \(n\in[X,2X]\), \(n<p\), to one fixed unit target modulo \(p\) is \(O(X^{2/3})\). This is the elementary spacing argument of [Garaev, Luca and Shparlinski, Theorem 12](https://arxiv.org/abs/math/0403422): if there are \(M\ge2\) hits, at least \((M-1)/2\) consecutive gaps \(h\) are \(\le 2X/(M-1)\). Each gap requires \(\prod_{j=1}^h(n+j)-1\equiv0\bmod p\), a monic polynomial of degree \(h\), hence at most \(h\) physical starts. Summing degrees and optimizing gives the bound.

For actual square-depth hits, the same nonzero integer product minus one is divisible by \(p^2\) and has absolute value at most \((2X)^h\). Thus if \(P<p\le2P\), the fibre is bounded by
\[
 F(X,P)\ll \min\{X^{2/3},1+X\log(2X)/\log P\}.                   \tag{1}
\]
This second bound uses actual depth rather than merely the ordinary contact. With a prescribed menu of at most \(R\) residues for \(Q\bmod p^D\), the hits in any one residue class are to the **same** target modulo \(p^{D+2}\); hence one can further replace (1) by
\[
 \min\{X^{2/3}, R(1+X\log(2X)/((D+2)\log P))\}
\]
up to absolute constants. The enhanced fibre applies only under this additional restriction.

## 2. Low binary menus and affine residues

Let \(L=2^{\lfloor\beta\log_2 X\rfloor}\), \(\nu=v_2(|c|)\), and \(Q_0=Q/2^\nu\). For large \(X\), \(v_2(N+c)=\nu\) and \(2^\nu L\mid N\), so \(Q_0\) is odd and
\[
                        p^2 Q_0\equiv c/2^\nu\pmod L.
\]
For a prescribed odd residue of \(Q_0\) there are at most four odd classes for \(p\bmod L\). For a menu of at most \(X^\eta\) residues and \(p\le CX^A\) up to a fixed change of \(C\), the Brun–Titchmarsh inequality bounds the number of candidate primes by
\[
 O(X^{\eta+A-\beta}/\log X)\quad(\beta<A).
\]
If \(\beta\ge A\), the physical integer bound \(O(X^\eta)\) suffices. Applying the first bound in (1) proves the asserted density-one exclusion, including equality at \(\beta=A-1/3+\eta\). For instance, any subpower-size menu of binary words of bounded run count, bounded Hamming weight, or period \(O(\log\log X)\) is excluded with any fixed strict slack in the threshold for \(\eta=0\).

More generally suppose
\[
                  Q=\frac{\sum_i a_i Z_i+b}{d},\qquad L\mid Z_i
\]
with integer coefficients and summands of arbitrary size and support, \(1\le d\le H=\lfloor X^K\rfloor,\ |b|\le H,\ K<1/6\). Then \(L\mid p^2 b-dc\). For \(\beta\ge A-1/3+2K\) we have \(L>H,|dc|\) eventually, so \(b=0\) is impossible. For \(b\ne0\), set \(j=v_2(|b|), g=2^j\). Solvability requires \(g\mid dc\), and reduces to at most four unit residue classes modulo \(L/g\). The numbers of choices for \(b,d\) at this scale are respectively \(O(H/2^j)\) and \(O_c(H/2^j)\); the latter bound uses \(g\le H\). If \(\beta<A\), sum the Brun–Titchmarsh bound \(O(X^A g/(L\log X))\) over pairs, giving
\[
 O_c(H^2 X^{A-\beta}/\log X)
\]
candidate primes, because \(\sum_j2^j/4^j<\infty\). If \(\beta\ge A\), sum the physical integer count \(O(1+X^{A-\beta}g)\) instead, giving \(O_c(H^2)\). Multiply by \(O(X^{2/3})\) to obtain \(o(X)\) rows at the stated critical threshold. Unlike an exact cofactor polynomial profile, this permits arbitrarily many summands with arbitrary prime supports, provided only that their common binary modulus is large.

There is a pointwise certificate without a dyadic prime cap: with \(G=\gcd(N,Z_1,Z_2,\ldots)\), the same calculation gives \(G\mid bp^2-dc\), hence \(G\le |b|p^2+|dc|\) unless \(bp^2=dc\). The latter equality cannot hold for fixed nonzero \(b,d\) and large \(p\). Sections 5–6 improve this quadratic size threshold.

## 3. Exponential-height menus and low-residue intervals

Choose a fixed common modulus \(L\mid N/d_0\) throughout the dyad, where \(d_0\) is the part of \(|c|\) supported on the primes dividing \(L\). For large rows \(Q_0=Q/d_0\) is integral and
\[
                   p^2 Q_0\equiv c/d_0\pmod L .
\]
Here both \(Q_0\) and \(c/d_0\) are units at \(L\). If \(L\ge 2P\) is supported on a fixed finite prime pool and \(P<p\le2P\), each residue gives a bounded number of candidate primes, by the prime-power square-root count and CRT. For a menu of \(S\) residues the row bound is \(O(S F(X,P))\). For \(\log P=O(X)\), this is \(o(X)\) if
\[
                  S=o\big(\max(X^{1/3},\log P/\log X)\big).
\]
The modulus is possible for any fixed \(P\le \exp(CX)\): choose a finite pool \(\mathcal S\) with \(\sum_{\ell\in\mathcal S}\log\ell/(\ell-1)>C\), using Legendre's valuation formula to allocate the available prime powers at \(\lfloor X\rfloor!\). The pool need not vary with \(X\). This is a per-band result.

An arbitrary-support modulus \(L>4P^2\) is also sufficient, now with at most **one** candidate prime for each normalized residue, because \(p^2<L\) is uniquely determined. In fact use \(L=(\lfloor X\rfloor)!/|c|\) and \(Q_0=Q/|c|\) (integral for late rows). Without additional inputs the result covers \(p^2<L\); the [checked effective abc radical-deficit bound](factorial-radical-deficit-checked-abc.md) gives \(\log p=o(\log n!)\) at every actual square owner, so \(p^2<L\) across the whole dyad eventually. In that case any menu of \(o(X^{1/3})\) exact low factorial residues excludes these owner rows **at all prime heights simultaneously**.

The menus can be substantially enlarged from discrete residues to contiguous intervals. For the last normalization write \(r_p\) for the least residue of \(Q_0\bmod L\). It depends on \(p\), not on the row, and for \(p^2<L\)
\[
                    r_p/L=k_p/p^2+\operatorname{sgn}(c)/(Lp^2),
       \qquad \gcd(k_p,p)=1.
\]
The coprimality follows by reducing \(p^2 r_p-\operatorname{sgn}(c)=k_p L\) modulo \(p\). Thus any interval of normalized residues of length \(O(P^{-\tau})\), \(3\le\tau\le4\), receives at most
\[
                 O_\epsilon(P^{(2/5)(4-\tau)+\epsilon})
\]
candidate primes in \(P<p\le2P\). Indeed the perturbation \(1/(Lp^2)\) is \(O(P^{-4})\) for \(L\ge P^2\), and [Baier, Corrigan, Lynch and Zhao, Proposition 7.1](https://arxiv.org/pdf/2611.38704) bounds the number of reduced square-denominator fractions in radius \(1/U\) by \(O_\epsilon(P^\epsilon(1+P^3/U+(P^4/U)^{2/5}))\) for \(P^2\le U\le P^4\). Constant enlargements of the interval can be covered by finitely many intervals of radius \(P^{-\tau}\).

In particular for \(P\asymp X^A\), \(S\le X^\eta\) intervals of normalized width \(O(P^{-\tau})\) affect \(o(X)\) rows whenever
\[
 0\le\eta<1/3,\qquad
 \tau>4-\frac{5}{2A}(1/3-\eta),\qquad 3\le\tau\le4 .
\]
This follows by the fibre bound (1) and a sufficiently small fixed \(\epsilon\). For \(A=1,\eta=0\) the threshold is \(\tau>19/6\), improving the trivial spacing bound \(>11/3\). The permitted absolute integer interval width \(L/P^\tau\) is enormous when \(L\) is the baseline factorial. The count does not require low-word intervals to contain only a few integer residues.

## 4. Fixed and moving polynomial residue profiles

Suppose
\[
                    B_0(p)Q\equiv A_0(p)\pmod G,\qquad G\mid N
\]
for integer polynomials \(A_0,B_0\). Multiplying by \(p^2\) shows
\[
                   G\mid F(p),\quad F(T)=T^2 A_0(T)-cB_0(T).      \tag{2}
\]
We omit identically zero \(F\), which gives no test. For a fixed nonzero \(F\) we omit its finitely many roots at integer primes.

Take \(G=L=2^k\asymp X^\beta\), and let \(m\) be the largest geometric root multiplicity of a fixed nonconstant \(F\). Factor \(F\) over the algebraic closure of \(\mathbb Q_2\). For integer \(p\) with \(2^k\mid F(p)\), a closest root \(\alpha\) satisfies
\[
                    |p-\alpha|_2\ll_F 2^{-k/m}.
\]
Indeed all other distinct root distances are bounded below by the fixed root separations when \(\alpha\) is closest. Consequently solutions assigned to each root lie in a single integer residue class modulo \(2^{\lfloor k/m-O_F(1)\rfloor}\), even if the root is not itself in \(\mathbb Q_2\). The counting argument of Section 2 yields density-one exclusion of this polynomial profile for
\[
                        \beta\ge m(A-1/3).
\]
The boundary includes the logarithmic Brun–Titchmarsh saving; a fixed finite menu is harmless.

There is a stronger uniform estimate for growing separable profiles. Let \(F\) have degree \(D\ge2\), integer coefficient height \(H\), and nonzero discriminant. Put \(t=v_2(\operatorname{content} F)\), let its roots be \(\alpha_1,\ldots,\alpha_D\), and write \(a\) for its leading coefficient. Multiplicativity of the nonarchimedean Gauss norm gives
\[
 2^{-t}=|a|_2\prod_i\max(1,|\alpha_i|_2).
\]
With \(\delta_{ij}=|\alpha_i-\alpha_j|_2/
(\max(1,|\alpha_i|_2)\max(1,|\alpha_j|_2))\le1\), the discriminant identity yields
\[
 \sum_{i<j}(-\log_2\delta_{ij})=\tfrac12 v_2(\operatorname{disc}F)-(D-1)t.
\]
For integer \(p\), nonintegral roots contribute unit distance after normalization, so
\[
 v_2(F(p))=t+\sum_{|\alpha_i|_2\le1} v_2(p-\alpha_i).
\]
If \(k>t\), choose the closest integral root \(\alpha_i\). Every other integral-root distance has valuation at most \(v_2(\alpha_i-\alpha_j)\). Thus
\[
 v_2(p-\alpha_i)\ge k-\tfrac12 v_2(\operatorname{disc}F)+(D-2)t
                \ge k-\tfrac12 v_2(\operatorname{disc}F).
\]
This implies at most \(D\) classes modulo \(2^{\max(0,\lfloor k-v_2(\operatorname{disc}F)/2\rfloor)}\). In degree one, the direct linear congruence gives the analogous loss \(v_2(a)\) with \(a\) its leading coefficient. Nonzero constant profiles with \(k>t\) have no solutions.

Accordingly define the weight of a separable \(F\) of degree at least two as \(w_F=2^{v_2(\operatorname{disc}F)/2}\), and for degree one \(w_F=2^{v_2(a)}\). Let \(S\) be the size of a bounded-degree menu and \(W=\sum_F w_F\). Suppose \(S=o(X^{1/3})\), \(W\ll X^{\beta-A+1/3}\), and \(k>t\) for each profile. Then the number of eligible primes is \(o(X^{1/3})\). To see the critical endpoint even for effective moduli near \(X^A\), let \(M_F\asymp L/w_F\) be the effective modulus (the weight bound guarantees the relevant moduli exceed one eventually), and split at \(R=(X^{1/3}/\max(1,S))^{1/2}\to\infty\). For \(CX^A/M_F<R\), physical counting costs \(O(S(R+1))=o(X^{1/3})\). Otherwise Brun–Titchmarsh costs \(O(X^A W/(L\log R))=o(X^{1/3})\). Apply (1). This weighted theorem uses the actual discriminant valuations, not just coefficient heights.

For example suppose the degrees of \(A_0,B_0\) are bounded, their total number of coefficient slots is \(J\), their coefficients are bounded in magnitude by \(X^K\), and the resulting nonconstant \(F\)'s are separable of degrees at most \(D\). Since \(|\operatorname{disc}F|\ll_{D,c} X^{(2D-2)K}\), the hypotheses above hold when
\[
 JK<1/3,\qquad \beta\ge A-1/3+(J+\max(D-1,1))K,\qquad\beta>K .
\]
This supplies density-one exclusion even for growing low polynomial profiles, with no reliance on checked \(abc\).

### Simultaneous profiles

If two fixed polynomial profiles \(B_i(p)Q\equiv A_i(p)\bmod G\) hold for the same \(G\mid N\), then \(G\) divides both residual polynomials \(F_i(p)=p^2A_i(p)-cB_i(p)\). If \(F_1,F_2\) are coprime over \(\mathbb Q[T]\), a polynomial Bézout identity with integer coefficients gives a fixed nonzero integer divisible by \(G\), so **any** unbounded common modulus is impossible, at every owner height. More generally, for a primitive integer representative \(H\) of their polynomial gcd, clearing the Bézout denominators gives \(G\mid a H(p)\) for a fixed nonzero integer \(a\); hence \(G/\gcd(G,a)\mid H(p)\). One may use the maximum root multiplicity of the gcd, rather than that of either residual polynomial, in the preceding screens and in the pointwise theorem below. The same applies to the common intersection of two different moduli.

## 5. A pointwise fixed-prime-support bound

In (2) take a fixed nonzero nonconstant \(F\) and suppose the modulus \(G\) is supported on a fixed finite set \(\mathcal S\) of primes. For each \(\ell\in\mathcal S\), choose a closest algebraic root \(\alpha_\ell\) in the local algebraic closure. The same root separation argument gives \(|p-\alpha_\ell|_\ell\ll_{F,\ell}|F(p)|_\ell^{1/m}\). Hence
\[
            \prod_{\ell\in\mathcal S}|p-\alpha_\ell|_\ell
                           \ll_{F,\mathcal S} G^{-1/m}.
\]
Apply the classical [Schlickewei p-adic Subspace Theorem](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf), Theorem 1.1 in Evertse's notes, to the primitive vector \((p,1)\): select the independent forms \(x,y\) at infinity, and \(x-\alpha_\ell y,y\) at each \(\ell\). Their product of absolute values at these places is \(O(p G^{-1/m})\). If \(G\ge p^{m+\epsilon}\), it is \(O(p^{-\epsilon/m})\), satisfying the two-dimensional theorem with a strictly positive saving. There are only finitely many assignments of roots to the fixed places; finitely many proper rational subspaces meet \(y=1\) in only finitely many integer points. Therefore for any \(\epsilon>0\), all sufficiently large primes with (2) satisfy
\[
                          \boxed{G<p^{m+\epsilon}} .
\]
For a separable polynomial, or fixed affine residual coefficients with \(bc d\ne0\), this gives a pointwise threshold \(p^{1+\epsilon}\), not the elementary quadratic size threshold. This result needs no checked abc theorem. It is ineffective for the threshold of sufficiently large \(p\), as is the classical Subspace Theorem.

## 6. Supplementary consequences of the checked radical inequalities

For the affine relation of Section 2 suppose \(p\nmid dc\), \(bdc\ne0\), and put \(g=\gcd(|b|,|dc|)\), \(b'=b/g,d'=dc/g\), \(J_0=b'p^2-d'\). Then \(G'=G/\gcd(G,g)\mid J_0\) and \(\gcd(b'p^2,d')=1\). The [independently checked effective rational abc inequality](https://math.mit.edu/~drew/abc/#effectiveabc), in its asymptotic form, gives
\[
 \log\operatorname{rad}(J_0)
 \ge \log H-\log p-\log\operatorname{rad}(b'd')-o(\log H),
 \qquad H=\max(|b'p^2|,|d'|,|J_0|).
\]
Since \(\log(G/\operatorname{rad} G)\le\log(J_0/\operatorname{rad} J_0)+\log g\), we obtain
\[
 \log(G/\operatorname{rad} G)
       \le\log p+\log |bdc|+o(\log H).
\]
For coefficients \(|b|,d\le n^K,\ K<1\), we have \(p\nmid dc\) eventually and \(\log H=O(\log p)\). Thus any common divisor with \(\log\operatorname{rad}G=o(\log p)\) must have \(\log G\le\log p+2K\log n+o(\log p)\). Fixed affine coefficients therefore have the same exponent-one threshold even when the smooth modulus uses a growing prime support.

More generally for fixed \(F\) in (2), write \(F=a\prod_i f_i^{m_i}\) with distinct primitive irreducible factors, and \(F_{\rm red}=\prod_i f_i\). The degree-sharp radical estimate for \(F_{\rm red}(p)\) follows from the [checked truncated Vojta theorem](https://math.mit.edu/~drew/abc/) on \(\mathbb P^1\) with reduced divisor consisting of its roots and infinity (degree \(1+\deg F_{\rm red}\), log canonical degree \(\deg F_{\rm red}-1\)). For integer \(p\) it gives
\[
 \log (|F_{\rm red}(p)|/\operatorname{rad}(F_{\rm red}(p)))
                             \le(1+o(1))\log p.
\]
The truncated radical count agrees with the polynomial radical outside finitely many fixed coefficient/discriminant primes, an \(O_F(1)\) difference in the logarithmic count. Since \(v_q(F(p))\le v_q(a)+m v_q(F_{\rm red}(p))\), summing over \(q\mid G\) gives
\[
                     \log G\le m\log\operatorname{rad}G
                                     +(m+o(1))\log p+O_F(1).
\]
This supplies the pointwise exponent \(m\) also for \(G\) with \(\operatorname{rad}G=p^{o(1)}\), for example a polynomial-size factorial divisor. These checked-input corollaries are separate from the unconditional fixed-support and density-one results.

Finally consider a factorization of the actual cofactor \(Q=R Z\) with positive integers \(R,Z\) and \(Z\ge (n!)^\delta\) for some fixed \(\delta>0\). The value \(Z\) cannot be a sum of two nonzero rational units supported entirely on the primes dividing \(pR\) together with a fixed finite prime set. Otherwise multiplication by \(p^2R\) gives a signed rational split of \(n!+c\) with union radical support at most \(\operatorname{rad}(pR)\) times a fixed constant. Its log weight is at most \(\log(n!+c)-\log Z+O(1)\). The [checked-higher-abc rational two-term rigidity theorem](factorial-algebraic-factor-spacing.md) forces the trivial split \(\{n!,c\}\) for large \(n\), which is impossible: a prime in \((n/2,n]\) outside the fixed set divides \(n!\) but none of \(pR\). This in particular forbids three factors with a large member expressible as a sum of two signed rational monomials in the other factors, or a large member of an arithmetic progression of cofactor factors. It does not cover unrestricted additive decompositions or a shrinking power deficit in \(Z\).

## Scope

All these conclusions apply to actual isolated square owners. They exclude increasingly general prescribed low modular and additive cofactor patterns; they do not establish that an unrestricted cofactor must belong to any such sparse menu. The fixed-shift squarefree-infinitude cases of Erdős #1102 remain open.

## 7. Common-modulus interval screens at arbitrary fixed depth

The short-interval argument also has an elementary extension to all fixed depths \(e\ge2\), with prime denominators. Suppose \(p^e\mid n!+c\), and use the normalized cofactor \(Q_0=(n!/|c|+\operatorname{sgn}c)/p^e\) and a common modulus \(L\mid(\lfloor X\rfloor)!/|c|\) with \(L\ge P^e\). For \(P<p\le2P\), its least residue satisfies \(r/L=k_p/p^e+\operatorname{sgn}(c)/(Lp^e)\), with \(p\nmid k_p\). The following bound for reduced fractions with **prime** denominators suffices:
\[
 \#\{a/p^e:P<p\le2P,\ p\nmid a,\ |a/p^e-\alpha|\le\Delta\}
 \ll_{e,\epsilon}P^\epsilon(1+\Delta P^{e+1}+P^e\sqrt\Delta)
       \qquad(P^{-2e}\le\Delta\le P^{-e}).
\]
Here is a proof. Choose a reduced Dirichlet approximant \(u/b\) to \(\alpha\), \(1\le b\le\Delta^{-1/2}\), and \(|z|=|\alpha-u/b|\le\sqrt\Delta/b\) (rounding the Dirichlet cutoff changes constants only). Discard primes dividing \(b\), of which there are \(O_e(1)\); each has at most \(O(1)\) possible numerators in the short interval. Write \(m=ba-up^e\). Then \(m\ne0\), \((m,b)=1\), and \(|m-bzp^e|\ll b\Delta P^e\). The congruence \(p^e\equiv-mu^{-1}\bmod b\) has at most \(b^{o(1)}\) unit roots for fixed \(e\), from the structure of prime-power unit groups.

If \(|z|\le2\Delta\), there are \(O(b\Delta P^e)\) nonzero possible integers \(m\); for each, the number of primes in its classes is at most \(P^\epsilon(1+P/b)\). This gives \(O_\epsilon(P^\epsilon(\Delta P^{e+1}+P^e\sqrt\Delta))\). If \(|z|>2\Delta\), the number of possible \(m\)'s is \(O(b|z|P^e)\), and for each fixed \(m\), the permitted \(p\)'s occupy an interval of length \(O(\Delta P/|z|)\), by the derivative of \(p^e\) on \([P,2P]\). Multiplying the corresponding root-class count gives the same bound using \(b|z|\ll\sqrt\Delta\). This proves the estimate. At depth two, the sharper square-denominator cluster theorem in Section 3 is preferable.

As in Section 3, for normalized residue intervals of width \(P^{-\tau}\), \(e+1\le\tau\le 2e\), the perturbation \(1/(Lp^e)\) is \(O(P^{-2e})\). Therefore \(X^\eta\) such intervals for \(P\asymp X^A\) exclude actual depth-\(e\) owner rows on a density-one set whenever
\[
                    \eta+A(e-\tau/2)<1/3.
\]
This follows by the ordinary fibre bound \(O(X^{2/3})\), and uses no higher abc. It does not generalize to arbitrary low-residue sets of larger measure.
