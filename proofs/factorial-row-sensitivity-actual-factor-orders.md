# Row sensitivity and simultaneous actual factorial factor-ratio orders

This strengthens the previous contact-support counting by a finite-dimensional weighted \(\ell^1\) argument. It applies to all actual small-height subproducts and ratios of prime factors in a row, without a distinguished factor, and to relative-height ratios retaining a substantial depth at an actual prime-power owner. None of the results asserts that an arbitrary singleton square owner must violate the order bound.

Fix \(c\ge1\) integral, \(s=\pm1\), \(F=n!/c\), \(S=F+s>0\). Once \(n\) is large enough all primes at most \(n\) divide \(F\), hence all prime factors of \(S\) exceed \(n\). We use the established ordinary contact bound: each fixed prime \(p>X\) divides \(S\) at \(O(X^{2/3})\) rows \(X\le n\le2X\) with \(n<p\). This follows by splitting consecutive contacts at gap \(D=\lceil X^{1/3}\rceil\); larger gaps contribute \(O(X/D)\), and for a gap \(j\le D\) the earlier row is one of at most \(j\) roots of \(\prod_{i=1}^j(T+i)-1\bmod p\).

## 1. Dimension controls total coordinate sensitivity

For a finite set of prime-indexed rational valuation vectors, let \(W\) denote their real span, of dimension \(d\). Equip \(W\) with the weighted norm
\[
 \|v\|_1=\sum_q |v_q|\log q.
\]
The union of the supports is finite. Define its coordinate sensitivity
\[
 \sigma_q=\sup_{v\in W,\ \|v\|_1\le1}|v_q|\log q,
\]
and put \(\sigma_q=0\) off that finite support. Then
\[
 \sum_q\sigma_q\le d.                                    \tag{1}
\]
Here is a direct proof, including the norm scaling. For \(d=0\) the result is immediate. Otherwise fix any reference coordinates on \(W\), and select \(d\) vectors of norm \(\le1\) maximizing the absolute determinant of their coordinate columns. Existence follows from compactness of the product of the closed unit balls, and the maximum is positive because there is a basis, which can be scaled. Call these maximizing columns \(u_1,\ldots,u_d\). If \(v=\sum_i a_i u_i\) has norm \(\le1\), replacing column \(u_i\) by \(v\) multiplies the determinant by \(a_i\); maximality proves \(|a_i|\le1\). Hence
\[
 |v_q|\log q\le\sum_i|u_{i,q}|\log q.
\]
Take the supremum and sum over coordinates. The result is bounded by \(\sum_i\|u_i\|_1\le d\), proving (1). In particular the number of coordinates with sensitivity at least any \(\tau>0\) is at most \(d/\tau\).

## 2. Dimension bound for local bad ratios

For a large dyadic interval \([X,2X]\), let \(P\) be a finite height cap and \(Y\le X\) an odd-prime bank cutoff. Fix an integer \(m\ge1\), and put \(H=\log P\), \(k_\ell=\lceil2mH/\log\ell\rceil\) for odd primes \(\ell\le Y\). Call a reduced positive rational \(R=A/B\ne1\) bad at \(\ell\) if \(A,B\le P\), all prime factors of \(AB\) exceed \(X\), and
\[
 R^{\ell-1}\equiv1\bmod\ell^{k_\ell}.
\]
These ratios are local units, since \(\ell\le X\); their residue group in this condition is the Teichmuller subgroup of size \(\ell-1\) in \((\mathbb Z/\ell^{k_\ell}\mathbb Z)^\times\).

Let \(W_\ell\) be the real span of their valuation vectors, of dimension \(d_\ell\). Choose a maximal linearly independent subset. The rank over \(\mathbb R\) equals the rank over \(\mathbb Q\) because the vectors are integral. Products of \(m\) distinct selected ratios are distinct as rationals by independence. Their numerators and denominators before cancellation are at most \(P^m\). If two distinct such products gave the same residue modulo \(\ell^{k_\ell}\), the nonzero integer cross-product difference would be divisible by \(\ell^{k_\ell}\) and have absolute size \(<P^{2m}\le\ell^{k_\ell}\), impossible. Thus \(\binom{d_\ell}{m}\le\ell-1\), proving
\[
 d_\ell\le m\ell^{1/m}                                    \tag{2}
\]
also when \(d_\ell<m\). Let \(\sigma_{q,\ell}\) be the coordinate sensitivities of this span. No bound on the number of rational ratios or on their support cardinalities is needed.

## 3. Actual row sensitivity: all ratios supported in the row

For each row \(n\in[X,2X]\) define
\[
 T_\ell(n)=\sum_{q\mid S,\ q\ {\rm prime}}\sigma_{q,\ell},
 \qquad
 T(n)=\sum_{3\le\ell\le Y,\ \ell\ {\rm prime}}
                 \frac{\log\ell}{\ell-1}T_\ell(n).
\]
Each prime with nonzero sensitivity exceeds \(X\), and at any row where \(q\mid S\) it exceeds \(n\), so the single-prime ordinary contact count applies. Consequently (1) gives
\[
 \sum_{X\le n\le2X} T_\ell(n)
 \ll_c X^{2/3}\sum_q\sigma_{q,\ell}
 \le O_c(X^{2/3}d_\ell).
\]
Using (2) and Mertens, summing over the bank yields
\[
 \sum_{X\le n\le2X}T(n)\ll_{c,m}X^{2/3}Y^{1/m}\log(2Y).  \tag{3}
\]
This counts weighted actual prime-factor row mass, rather than possible ratios or possible support primes.

If **any** admitted ratio \(R\ne1\) has all prime factors of its reduced numerator and denominator dividing the actual \(S\) and is bad at \(\ell\), its valuation vector belongs to \(W_\ell\). Normalize it to weighted norm one (it is nonzero). Every normalized coordinate is bounded by the corresponding sensitivity, so \(T_\ell(n)\ge1\). Thus the bad-base mass of every such actual ratio is at most \(T(n)\). This is simultaneous across all ratios on the row, irrespective of how many actual prime factors they involve.

Now let \(H=H(X)\) satisfy \(\log X\le H=o(X)\). Choose
\[
 P=e^H,\qquad Y=\min\left(X,(X/H)\log(2X/H)\right).
\]
Uniformly \(Y\to\infty\), and \(HY/\log Y=O(X)\). With fixed \(m\ge4\), discard the rows where \(T(n)>1\). By (3) there are at most \(O_{c,m}(X^{2/3}Y^{1/m}\log(2Y))=o(X)\) such rows. For every actual ratio as in Section 2 supported entirely in this row, the omitted bad valuation mass is at most \(nT(n)\le n\), since \(v_\ell(F)\le n/(\ell-1)\). The local primary order identity for odd \(\ell\le n\), with \(e_\ell=v_\ell(F)\), is
\[
 v_\ell(\operatorname{ord}_{\ell^{e_\ell}}(R))
       =\max(0,e_\ell-v_\ell(R^{\ell-1}-1)).
\]
The valuation is finite because \(R>0,R\ne1\). Thus at good bases the loss from \(e_\ell\) is at most \(k_\ell\), and the total good loss is
\[
 \sum_{\ell\le Y}k_\ell\log\ell
 \le2mH\,\pi(Y)+\vartheta(Y)=O_m(X).
\]
Legendre and Mertens give the bank valuation mass \(n\log Y+O_c(n)\) uniformly for \(Y\le X\): the total rounding error is \(O_c(\pi(Y)\log n+\vartheta(Y))=O_c(n)\), and removing \(2\) costs \(O(n)\). Combining distinct primary powers in the lcm of local orders,
\[
 \boxed{\quad
 \log\operatorname{ord}_F(R)\ge n\log Y-O_{c,m}(n)
 \quad}                                                  \tag{4}
\]
simultaneously over **all** actual factor-supported ratios of height at most \(e^H\), on every remaining row.

In particular, for every actual divisor \(1<D\le e^H\) of \(S\), the actual cofactor \(Q_D=S/D\equiv sD^{-1}\bmod F\) has the same odd primary order as \(D\), so satisfies (4) as well (the factor \(-1\), if present, cannot affect odd primary orders). This includes the entire maximal square divisor provided it obeys the cap, arbitrary collections of owner powers, and any actual \(p^h\mid S\) with \(h\log p\le H\). It is no longer necessary to have a single prime or bounded prime support, or to bound the log-height relative to an individual prime.

For example \(H=(2X)^\beta\), \(0<\beta<1\), gives
\[
 \operatorname{ord}_F(Q_D)\ge
   F^{1-\beta}(\log n)^n \exp(-O_{c,m,\beta}(n))
\]
simultaneously for all actual divisors \(D\le\exp(n^\beta)\), outside \(O_{c,m,\beta}(X^{2/3+(1-\beta)/m}(\log X)^{1+1/m})\) rows. The same lower bound applies to all qualifying rough ratios supported in the row, even when their powers do not themselves divide \(S\). Here \(\log Y=(1-\beta)\log X+\log\log X+O_\beta(1)\). With \(H\asymp (\log X)^a\), \(a\ge1\), this gives the corresponding growing-polylogarithmic order scale; with \(H\asymp X/(\log X)^a\), \(a>0\), it gives \((\log n)^{a n}(\log\log n)^n\exp(-O(n))\). Constants in (4) do not depend on a chosen \(H(X)\) envelope, though the lower threshold on \(X\) may.

One can also allow a fixed finite odd-prime bank when \(H=\theta X\) for constant \(\theta>0\), taking \(m=1\). Then (3) is \(O_c(X^{2/3})\), and discarding all rows with \(T(n)\ge\min_{\ell\in{\rm bank}}\log\ell/(\ell-1)\) removes every bad ratio at every base in that bank. For the bank \(\{3\}\), \(k_3\le2\theta X/\log3+1\), so for \(\theta<\log3/4\), every admitted actual factor-supported ratio obeys
\[
 \log\operatorname{ord}_F(R)\ge (\tfrac12\log3-2\theta)n-O_c(\log n).
\]
This includes the cofactor after removing a prime-power divisor of height \(\le e^{\theta X}\), with no restriction on its prime depth. The inequality is nontrivial in the indicated fixed exponential range.

## 4. Heavy coordinates for actual higher-depth owners with extraneous factors

Fix \(C>1,\eta>0\) and an envelope \(\log X\le H_*(X)=o(X)\). Consider actual prime-power contacts \(p^h\mid S\), \(h\ge1,p>n\), with \(h\log p\le H_*(X)\). Allow now positive reduced rough ratios \(R=A/B\ne1\) with
\[
 A,B\le(p^h)^C,\qquad
 |v_p(R)|\ge\eta h,\qquad
 \text{all prime factors of }AB\text{ exceed }n.
\]
The other factors need not occur in the actual row at all.

Split \(h\log p\) into dyadic bands \([H_0,2H_0)\), starting at \(H_0=\log X\); there are \(O(\log X)\) bands. In a band take \(H=2C H_0\), \(P=e^H\), \(Y=\min(X,(X/H)\log(2X/H))\), and the same bad-ratio span and sensitivities. Any admitted ratio bad at \(\ell\) has weighted norm at most \(2C h\log p\), with \(p\)-coordinate at least \(\eta h\log p\). Thus it forces \(\sigma_{p,\ell}\ge\eta/(2C)\). Define the bad mass of a prime by summing \(\log\ell/(\ell-1)\) over those \(\ell\) where this sensitivity threshold holds. By (1) there are at most \((2C/\eta)d_\ell\) primes above threshold in each base, independently of \(h\) or of the total ratio support. Summing over all primes, the bad mass is \(O_{C,\eta,m}(Y^{1/m}\log(2Y))\). Primes of mass \(>1\) discard at most \(O_{c,C,\eta,m}(X^{2/3}Y^{1/m}\log(2Y))\) rows by the ordinary contact bound, which applies even when \(h\) varies by row. On all other rows any such ratio retaining the heavy owner has bad-base mass at most one, and the same proof of (4) applies.

On the chosen height band \(H\asymp_C h\log p\), \(n\asymp X\), so, as in the preceding subexponential refinement, \(\log Y=\log((n/(h\log p))\log(2n/(h\log p)))+O_C(1)\). Summing the exceptional-row count over all bands, with \(Y\le X\), gives outside \(O_{c,C,\eta,m}(X^{2/3+1/m}(\log X)^2)\) rows
\[
 \boxed{\quad
 \log\operatorname{ord}_F(R)\ge
 n\log\left(\frac{n}{h\log p}\log\left(\frac{2n}{h\log p}\right)\right)
 -O_{c,C,\eta,m}(n).
 \quad}                                                  \tag{5}
\]
The congruence \(S\equiv s\bmod F\) itself gives no contradiction: the height of \(S\) is much larger than \((p^h)^C\) in the specified subexponential range. This is a necessary factor-balance constraint on actual higher-depth owners, not an assertion that a generic cofactor produces a forbidden low-order ratio.

### Sharper contact transfer at large actual depth

The exceptional-row bound for a fixed heavy-owner height band \(H_0\le h\log p<2H_0\) admits a further improvement because only actual contacts of that depth are relevant. Fix one prime \(p>X\), and put \(a=\lceil H_0/\log p\rceil\). All such row contacts have \(p^a\mid S\). If \(u<v\) are two such rows, let \(D=\prod_{j=u+1}^v j>1\). The exact factorial recurrence gives \(F_v=DF_u\). Because both \(F_u+s\) and \(F_v+s\) vanish modulo \(p^a\), and \(s=\pm1\), we obtain \(p^a\mid D-1\). Hence
\[
 H_0\le a\log p\le\log(D-1)<(v-u)\log(2X).
\]
Thus there are \(O(1+X\log(2X)/H_0)\) such row contacts for any fixed \(p\), in addition to the ordinary \(O(X^{2/3})\) bound. The number of exceptional primes in this band was \(O_{C,\eta,m}(Y^{1/m}\log(2Y))\); therefore its exceptional-row bound can be sharpened to
\[
 O_{c,C,\eta,m}\left(
 Y^{1/m}\log(2Y)\,
 \min\{X^{2/3},\,1+X\log(2X)/H_0\}
 \right).
\]
This improves the transfer when the actual prime-power height greatly exceeds \(X^{1/3}\log X\). For example at \(H_0\asymp X/(\log X)^a\) with fixed \(a>0\), it is only polylogarithmic in \(X\) for that band, since \(Y\asymp(\log X)^a\log\log X\). The lower order bound (5), and the more uniform sum-over-bands exceptional estimate, are unchanged.
