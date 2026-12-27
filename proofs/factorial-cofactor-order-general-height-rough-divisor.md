# General height caps and rough-divisor order extensions

Supplement to [Almost-full multiplicative order for actual polynomial-height factorial square cofactors](factorial-square-cofactor-near-full-order.md). All notation and the elementary \(O(X^{2/3})\) single-prime factorial contact estimate are as in that note. In particular \(c\) is fixed integral, \(s=\pm1\), \(F=n!/c\), \(S=F+s>0\). For sufficiently large \(n\), every prime \(\ell\le n\) divides \(F\): those not dividing \(c\) are immediate, while the finitely many dividing \(c\) have \(v_\ell(n!)\to\infty\). Thus every prime factor of \(S\) exceeds \(n\). All logarithms are natural.

## 1. Growing prime-height cap

Let \(X\) be large and \(m\ge4\) a fixed integer. Let a cap \(P=P_X\) satisfy \(\log X\le\log P\le X^{1-\delta}\) with fixed \(\delta>0\). Set
\[
 Y=\min\left(X,\frac{X\log X}{\log P}\right).
\]
Then \(X^\delta\le Y\le X\) for sufficiently large \(X\). For each odd prime \(\ell\le Y\), choose \(k_\ell=\lceil m\log P/\log\ell\rceil\). The prime-product subgroup bound of the preceding note, with primes \(X<p\le P\), gives at most \(m\ell^{1/m}\le mY^{1/m}\) primes satisfying \(v_\ell(p^{2(\ell-1)}-1)\ge k_\ell\). Every such prime exceeds \(\ell\). The total bad-base mass
\[
 W(p)=\sum_{\substack{3\le\ell\le Y\\p^{2(\ell-1)}\equiv1\bmod\ell^{k_\ell}}}
           \frac{\log\ell}{\ell-1}
\]
summed over primes \(X<p\le P\) is \(O_m(Y^{1/m}\log X)\). Thus at most that many primes have \(W(p)>1\). The single-prime contact bound discards at most
\[
 O_m(X^{2/3}Y^{1/m}\log X)                               \tag{1}
\]
rows \(n\in[X,2X]\) at which any such prime is an actual owner \(p^2\mid S\), \(n<p\le P\).

On every remaining row, and simultaneously for every actual owner in this cap, let \(Q=S/p^2\). Applying the local order formula as in the preceding note over good bases \(\ell\le Y\), the omitted bad-base valuation mass is \(\le nW(p)\le n\), and the good-base loss is bounded by
\[
 \sum_{\ell\le Y}k_\ell\log\ell
 \le m\log P\,\pi(Y)+\vartheta(Y)
 \ll_m \frac{\log P\,Y}{\log Y}+Y
 \ll_{m,\delta} X.
\]
Here \(\log P\,Y\le X\log X\) by definition of \(Y\), and \(\log Y\ge\delta\log X\). The full odd-bank valuation mass by Legendre and Mertens is \(n\log Y+O_c(n)\): the accumulated rounding error is \(O_c(\pi(Y)\log n+\vartheta(Y))=O_c(n)\), and removing \(2\) costs \(O(n)\). Therefore
\[
 \log\operatorname{ord}_F(Q)\ge n\log Y-O_{c,m,\delta}(n). \tag{2}
\]
This gives a uniform statement for arbitrary caps within the specified range, with error constants independent of the cap. As \(Y\le X\) and \(m>3\), (1) is a power-saving exceptional-row bound.

For example, for any fixed \(0<\beta<1\), take \(P=\exp((2X)^\beta)\), \(\delta=(1-\beta)/2\). Then every actual owner \(n<p\le\exp(n^\beta)\) is included, and \(Y=2^{-\beta}X^{1-\beta}\log X\) eventually. Equations (1)--(2) give
\[
 \operatorname{ord}_F(Q)\ge F^{1-\beta}(\log n)^n
                         \exp(-O_{c,m,\beta}(n))
\]
simultaneously for all such owners outside
\(O_{m,\beta}(X^{2/3+(1-\beta)/m}(\log X)^{1+1/m})\) rows. The \((\log n)^n\) factor uses \(\log F=n\log X+O_c(n)\) and \(\log\log n=\log\log X+O(1/\log X)\) across this interval.

There is also a fixed-fraction smaller exceptional bound: for fixed \(\epsilon>0\) and \(0<\beta<1\), the lower bound \(F^{1-\beta-\epsilon}\) for these owners holds outside \(O_{c,\beta,\epsilon}(X^{2/3})\) rows. Indeed, when \(1-\beta-\epsilon>0\), choose \(0<\eta<1-\beta\) close to \(1-\beta\) and small \(\alpha,\gamma>0\) with \(\eta(1-\alpha)-\gamma>1-\beta-\epsilon\). On the bank \(\ell\le X^\eta\), take \(k_\ell=\lceil\alpha X/\ell\rceil\) and \(R_\ell=\lfloor k_\ell\log\ell/\log P\rfloor\). As in Section 4 of the preceding note,
\[
 R_\ell\gg_{\alpha,\eta,\beta} X^{1-\eta-\beta}\log X
\]
uniformly. A fixed integer \(J\) with \(J(1-\eta-\beta)>\eta\) makes \(\binom{J+R_\ell}{J}>\ell-1\) for large \(X\), so at most \(J-1\) bad primes exist per base by the repeated-product subgroup bound. Hence at most \(O(1)\) primes have bad-base mass \(>\gamma\log X\), and their contacts discard \(O(X^{2/3})\) rows. The valuation mass and good-loss calculation from that section gives \((\eta(1-\alpha)-\gamma)n\log X-O(n)\) for the log-order; the strict margin proves the claim. When \(1-\beta-\epsilon\le0\) the claim is automatic.

## 2. Rough composite divisors, simultaneously

Fix \(C>1\), put \(P=(2X)^C\), and consider any divisor \(1<B\le n^C\) of \(S\), with cofactor \(Q_B=S/B\). It may be composite or contain an arbitrary collection of square factors. Every prime dividing \(B\) exceeds \(n\ge X\); also \(Q_B\equiv sB^{-1}\bmod F\). Write \(t_\ell(B)=v_\ell(B^{\ell-1}-1)\) for odd \(\ell\le n\). The same lifting-the-exponent calculation gives
\[
 v_\ell(\operatorname{ord}_{\ell^{e_\ell}}(Q_B))
          =\max(0,e_\ell-t_\ell(B)).
\]

To count bad bases, allow all integers \(1<B\le P\) whose prime factors exceed both \(X\) and \(\ell\); this contains every actual divisor relevant at \(\ell\le n\). For \(X\ge2\), these integers have at most \(2C\) prime factors counted with multiplicity, since \(\log P/\log X\le2C\). Let \(M\) count such integers with \(B^{\ell-1}\equiv1\bmod\ell^k\), where \(k=\lceil m\log P/\log\ell\rceil\), for a fixed integer \(m\ge4\). They lie in the Teichmuller subgroup of order \(\ell-1\). Products of \(m\) distinct such integers are positive integers \(\le P^m\le\ell^k\), none equal to \(\ell^k\). Although distinct lists can produce the same integer, the multiplicity is at most \(m^{\lceil2Cm\rceil}\): the product has at most \(2Cm\) prime occurrences, and every ordered factorization into \(m\) bins can be obtained by assigning those labeled occurrences to the bins. This bounds also the number of unordered subsets giving that product. Consequently
\[
 \binom Mm\le m^{\lceil2Cm\rceil}(\ell-1),\qquad
 M\ll_{C,m}\ell^{1/m}.
\]
The weighted mass argument over all odd \(\ell\le2X\) now gives \(O_{C,m}(X^{1/m}\log X)\) exceptional composite divisors \(B\) with bad-base mass \(>1\). Every such \(B\) has a fixed prime factor \(q>X\), and on any row where \(B\mid S\), \(q\mid S\) is an ordinary factorial contact. Thus their rows number at most \(O_{c,C,m}(X^{2/3+1/m}\log X)\). On the remaining rows, the same good-bank and bad-bank mass estimates prove
\[
 \operatorname{ord}_F(Q_B)\ge F\exp(-O_{c,C,m}(n))
\]
simultaneously for every actual rough divisor in the polynomial cap, not just prime-power divisors. In particular this applies after removing the entire squarefull portion if that portion is polynomially bounded.

## 3. Rough rational ratios and fixed-fraction exceptional bounds

A related statement holds for reduced positive rational numbers \(R=A/B\ne1\) with \(1\le A,B\le P=(2X)^C\), all their prime factors exceeding both \(X\) and the local base \(\ell\). On each row \(n\), we will use such ratios whose factors all exceed \(n\), and at least one prime factor of either numerator or denominator is an ordinary divisor of \(S\). This includes, for example, ratios of an actual exterior square owner and another small rough product, provided the owner remains in the reduced ratio.

The valuation vector of a ratio, indexed by primes, is an integer vector with finite support and \(\ell^1\) norm at most \(M_0=\lceil4C\rceil\). For a local threshold \(k\), let the bad ratios be those with \(R^{\ell-1}\equiv1\bmod\ell^k\); the congruence makes sense for their invertible denominators. They lie in the Teichmuller subgroup. Select a maximal linearly independent set of their valuation vectors over \(\mathbb Q\), of rank \(d\). Every vector in this finite set lies in the span, hence is supported in the union of supports of these \(d\) vectors (at most \(M_0d\) primes). The number of possible bounded \(\ell^1\)-norm integer vectors in such support is \(O_C((d+1)^{M_0})\): choose at most \(M_0\) support positions, then exponents in \([-M_0,M_0]\).

With \(k=\lceil2m\log P/\log\ell\rceil\), products of \(m\) distinct selected ratios are distinct as rational numbers by linear independence. Each product has numerator and denominator \(\le P^m\) even before cancellation. If two different such products had identical residues modulo \(\ell^k\), the nonzero cross-product difference would be divisible by \(\ell^k\), but its absolute size is \(<P^{2m}\le\ell^k\), impossible. (The strict inequality holds as the cross products are positive.) Thus \(\binom dm\le\ell-1\), and \(d\le m\ell^{1/m}\). The number of bad ratios is accordingly \(O_{C,m}(\ell^{M_0/m})\).

The weighted mass bound and the contact transfer now work as before, except for the exponent \(M_0/m\). Any exceptional ratio has at most \(M_0\) prime factors; discard its rows where at least one of those primes is an ordinary divisor of \(S\), at cost \(O_C(X^{2/3})\) per ratio. Therefore outside \(O_{c,C,m}(X^{2/3+M_0/m}\log X)\) rows, every ratio under discussion has bad-base mass \(\le1\). For its residue modulo \(F\) the local order formula uses \(t_\ell(R)=v_\ell(R^{\ell-1}-1)\), finite because \(R>0\), \(R\ne1\). The same good-bank loss \(O_{C,m}(n)\) and bad-bank loss \(\le n\) give
\[
 \operatorname{ord}_F(R)\ge F\exp(-O_{c,C,m}(n)).
\]
Choose \(m>3M_0\) to obtain a density-one row statement. More generally the exponent \(2/3+M_0/m\) can be made arbitrarily close to \(2/3\).

The composite and rational results also admit the fixed fractional \(O(X^{2/3})\) exceptional bound. To see this for both together, fix \(0<\eta<1\), use odd bank \(\ell\le X^\eta\), threshold \(k=\lceil\alpha X/\ell\rceil\), and put \(R_0=\lfloor k\log\ell/(2\log P)\rfloor\gg_{\alpha,\eta,C}X^{1-\eta}\). If the independent rank \(d\) were at least a fixed integer \(J\) with \(J(1-\eta)>\eta\), the products of at most \(R_0\) of those \(J\) independent ratios with repetitions would give \(\binom{J+R_0}{J}>\ell-1\) distinct rational numbers, each of height at most \(P^{R_0}\), hence distinct residues by the same cross-product argument. Contradiction. Thus \(d<J\), so the number of bad ratios per base is \(O_{C,J}(1)\). The composite integers are a subset of these ratios (take denominator \(1\)); if such an integer is a divisor of \(S\) then every prime factor is an ordinary contact, as required. Now repeat the fixed-fraction mass argument: at most \(O(1)\) ratios have bad-base mass \(>\gamma\log X\), and discarding their relevant row contacts costs \(O(X^{2/3})\). Given fixed \(\epsilon>0\), select \(\eta,\alpha,\gamma\) so \(\eta(1-\alpha)-\gamma>1-\epsilon\). This gives order at least \(F^{1-\epsilon}\) simultaneously for the relevant rational ratios and composite cofactors, off the stated exceptional rows. The extra sign \(s\) and inversion in \(Q_B\equiv sB^{-1}\bmod F\) do not affect the odd prime primary order calculation.

## Scope

The general-height result applies to actual prime-square cofactors throughout stretched-exponential owner-height ranges. The composite version constrains cofactors after removing any bounded rough divisor, and the ratio version rules out low-order factorial-conductor relations among bounded-height rough quantities tied to actual ordinary or square contacts. None supplies grounds that the actual owner or its cofactor must violate the order constraint. In particular no fixed-shift squarefreeness closure is claimed.

---

## Supplement: support-prime refinement for rough ratios

This is a refinement of the preceding general-height and rough-divisor supplement, especially its Section 3. The same fixed \(c,s,F,S\) and \(O(X^{2/3})\) single-prime contact count apply. A contact prime here means an ordinary exterior prime \(p>n\) with \(p\mid S\); actual square owners are included. For rational ratios all congruences are in the unit groups, since all prime factors of their reduced numerator and denominator exceed \(n\).

## 1. Count support primes instead of rational ratios

Fix an interval \([X,2X]\), height cap \(P\), and base bank of odd primes \(\ell\le Y\le X\). At each base form the finite set of reduced positive rational numbers \(R=A/B\ne1\) with \(1\le A,B\le P\), prime factors exceeding both \(X\) and \(\ell\), and \(R^{\ell-1}\equiv1\bmod\ell^{k_\ell}\), where
\[
 k_\ell=\left\lceil\frac{2m\log P}{\log\ell}\right\rceil
\]
and \(m\ge4\) is a fixed integer. These are the bad ratios. Select maximal linearly independent valuation vectors from this set, with rank \(d_\ell\); let \(\mathcal U_\ell\) be the union of their prime supports. Every bad ratio is supported in \(\mathcal U_\ell\), since its vector is in their \(\mathbb Q\)-span. Products of \(m\) distinct selected independent ratios are distinct rational numbers with numerator and denominator at most \(P^m\). If two such products had the same residue modulo \(\ell^{k_\ell}\), the nonzero integer cross-product difference would be divisible by \(\ell^{k_\ell}\) but have absolute value \(<P^{2m}\le\ell^{k_\ell}\), impossible. Thus \(\binom{d_\ell}m\le\ell-1\), because the Teichmuller subgroup has order \(\ell-1\). This proves
\[
 d_\ell\le m\ell^{1/m}.                                  \tag{1}
\]

Instead of counting all ratios supported on these primes, we only count potential contact primes. For any prime \(p>X\) put
\[
 W(p)=\sum_{\ell\le Y,\ \ell\ {\rm odd\ prime},\
                          p\in\mathcal U_\ell}\frac{\log\ell}{\ell-1}.
\]
If a ratio \(R\) contains \(p\) in its reduced numerator or denominator, every base in this bank where \(R\) is bad contributes to \(W(p)\). This remains true if the ratio varies with the row or the owner. Hence after excluding the primes with \(W(p)>1\), every ratio containing a remaining contact prime has bad-bank mass at most one. The elementary single-prime contact count transfers these prime exceptions to rows. No enumeration of all ratios or their multiplicities is needed.

For example, if \(P=(2X)^C\) with \(C>1\) fixed, each selected valuation vector has at most \(4C\) support primes, so \(|\mathcal U_\ell|\le4C d_\ell\). Taking \(Y=X\) and summing \(W(p)\) over primes \(p\) gives \(O_{C,m}(X^{1/m}\log X)\). All exceptional rows number \(O_{c,C,m}(X^{2/3+1/m}\log X)\), regardless of the support-size exponent in the preceding supplement's ratio count. On all other rows the same local order estimates give \(\log\operatorname{ord}_F(R)\ge\log F-O_{c,C,m}(n)\) for every ratio as above containing any contact prime, provided its prime factors all exceed \(n\). Here omitting primes between \(X\) and \(n\le2X\) costs \(O(n)\) valuation mass by Mertens. The ratio itself is never \(1\).

## 2. Relative-height bounds throughout the stretched-exponential range

Fix \(C>1\), \(0<\beta<1\), and \(m\ge4\). For every row \(n\in[X,2X]\) we consider all contact primes \(n<p\le\exp(n^\beta)\), and all reduced positive rational numbers \(R=A/B\ne1\) with
\[
 A,B\le p^C,\qquad
 \text{every prime factor of }AB\text{ exceeds }n,\qquad
 p\mid AB.
\]
The last requirement means \(p\) remains in the support of the reduced ratio. We prove simultaneously for every such contact and ratio, outside at most \(O_{c,C,m,\beta}(X^{2/3+1/m}(\log X)^2)\) rows, the bound
\[
 \boxed{\quad
 \log\operatorname{ord}_F(R)
  \ \ge\ n\log\left(\frac{n\log n}{\log p}\right)
                   -O_{c,C,m,\beta}(n).\quad}             \tag{2}
\]

To prove it, split \(\log p\) into dyadic intervals \([H_0,2H_0)\), starting with \(H_0=\log X\), then doubling and stopping when the intervals cover \(\log p\le(2X)^\beta\). There are \(O_\beta(\log X)\) such intervals. For a fixed interval use
\[
 \log P=2CH_0,\qquad
 Y=\min(X,X\log X/(2CH_0)).
\]
For sufficiently large \(X\), \(Y\ge X^{(1-\beta)/2}\), uniformly over these intervals.

Build the sets \(\mathcal U_\ell\) from Section 1 for this cap and bank. Each selected valuation vector has total weighted support \(\sum_{q\ {\rm in\ support}}\log q\le \log A+\log B\le2\log P=4CH_0\). Therefore at most \(4C\) of its support primes can have \(\log q\ge H_0\), regardless of the possibly much larger total support size. Consequently the number of primes \(p\) in the chosen height interval that lie in \(\mathcal U_\ell\) is at most \(4Cd_\ell\ll_{C,m}\ell^{1/m}\). Summing their weights \(W(p)\) over primes in this interval gives \(O_{C,m}(Y^{1/m}\log X)\). Hence at most that many primes in this interval have \(W(p)>1\). Their actual factorial contacts discard \(O_{c,C,m}(X^{2/3}Y^{1/m}\log X)\) rows.

For any remaining actual contact \(p\) in this interval, and any admitted ratio \(R\) containing \(p\), the bad-base valuation mass is at most \(nW(p)\le n\). As \(R>0\), \(R\ne1\), and \(\ell\) is odd, its local primary order is
\[
 v_\ell(\operatorname{ord}_{\ell^{e_\ell}}(R))
    =\max(0,e_\ell-v_\ell(R^{\ell-1}-1)).
\]
At good bases the depth is below \(k_\ell\). The total good-loss bound is
\[
 \sum_{\ell\le Y}k_\ell\log\ell
 \le2m\log P\,\pi(Y)+\vartheta(Y)
 =O_{C,m,\beta}(X),
\]
since \(\log P\,Y\le X\log X\) and \(\log Y\gg_\beta\log X\). By Legendre and Mertens the bank valuation mass is \(n\log Y+O_c(n)\). Therefore the lcm of distinct local primary powers gives \(\log\operatorname{ord}_F(R)\ge n\log Y-O_{c,C,m,\beta}(n)\). On the chosen interval \(\log p\asymp H_0\), \(n\asymp X\), so
\(\log Y=\log(n\log n/\log p)+O_C(1)\). This proves (2) for the interval. Summing its discarded-row bound over all \(O_\beta(\log X)\) intervals, using \(Y\le X\), proves the asserted uniform exceptional count. As \(m>3\), it is \(o(X)\).

In particular this extends the ratio result beyond polynomial heights to all relative-height ratios involving contacts in any fixed stretched-exponential range. It is a necessary arithmetic restriction, not a proof of any additional contact or of nonexistence of square owners. The actual low-order residue \(S\bmod F=s\) does not contradict (2): the height of \(S\) vastly exceeds \(p^C\) for such a contact in the given range.

---

## Relative-height order refinement throughout the subexponential contact range

This is a short refinement of the support-prime argument in [the preceding general-height and rough-divisor note](factorial-cofactor-order-general-height-rough-divisor.md). Fix \(c\ge1\) integral, \(s=\pm1\), \(F=n!/c\), \(S=F+s>0\), and \(C>1\). For large \(n\), every prime factor of \(S\) exceeds \(n\).

Let a height envelope \(h(X)\) satisfy \(\log X\le h(X)=o(X)\) as \(X\to\infty\). On rows \(X\le n\le2X\), allow every actual ordinary exterior contact \(n<p\le\exp(h(X))\), \(p\mid S\) (including square owners), and every reduced rational \(R=A/B>0\), \(R\ne1\), with \(A,B\le p^C\), all prime factors of \(AB\) exceeding \(n\), and \(p\mid AB\). Then for each fixed integer \(m\ge4\), outside
\[
 O_{c,C,m}\bigl(X^{2/3+1/m}(\log X)^2\bigr)
\]
rows, simultaneously over all these contacts and ratios,
\[
 \boxed{\quad
 \log\operatorname{ord}_F(R)\ge
 n\log\left(\frac{n}{\log p}\log\left(\frac{2n}{\log p}\right)\right)
 -O_{c,C,m}(n).\quad}                                      \tag{1}
\]
The implicit constants are independent of the height envelope; the lower threshold on \(X\) may depend on it.

Indeed, split \(\log p\) into dyadic bands \([H_0,2H_0)\) starting at \(H_0=\log X\), and ending after \(h(X)\). There are \(O(\log X)\) bands for large \(X\). On one band put \(H=2C H_0\) and \(P=\exp H\). Relative height ensures \(A,B\le P\). Choose
\[
 T=X/H,\qquad Y=\min(X,T\log(2T)).
\]
Uniformly over the bands, \(T\to\infty\) because \(h(X)=o(X)\). In particular \(Y\to\infty\), and for large \(X\)
\[
 \frac{HY}{\log Y}\ll X .
\]
To check this, if \(Y=T\log(2T)\), the ratio is \(X\log(2T)/\log(T\log(2T))\ll X\); if \(Y=X\), the condition \(X\le T\log(2T)\) gives \(H\le\log(2T)\ll\log X\), with the same result.

For each odd prime \(\ell\le Y\) put \(k_\ell=\lceil2mH/\log\ell\rceil\). Form the finite set of reduced bad ratios of height at most \(P\), prime factors \(>X\), whose residues satisfy \(R^{\ell-1}\equiv1\bmod\ell^{k_\ell}\). All are units since \(\ell\le X\). The Teichmuller subgroup has size \(\ell-1\). As in the previous support-prime proof, maximal independent valuation vectors of bad ratios have rank \(d_\ell\le m\ell^{1/m}\): products of \(m\) distinct selected independent ratios have height at most \(P^m\), and distinct such products have nonzero cross-product difference \(<P^{2m}\le\ell^{k_\ell}\), so their residues are distinct.

The union of the selected supports contains the support of every bad ratio. Each selected support has total log-prime weight at most \(2H=4CH_0\), so contains at most \(4C\) primes of log-height at least \(H_0\). Thus among primes with \(\log p\in[H_0,2H_0)\), at most \(4Cd_\ell\) occur in the union. Put \(W(p)=\sum_{\ell\le Y,\ \ell\text{ odd},\ p\text{ in union}}\log\ell/(\ell-1)\). Summing over primes in this height band gives \(O_{C,m}(Y^{1/m}\log X)\). At most that many primes have \(W(p)>1\).

Each such prime has \(O(X^{2/3})\) ordinary factorial contacts in \([X,2X]\) with \(n<p\), by the consecutive-gap polynomial argument proved in the preceding note. Excluding their contact rows, any admitted ratio containing a contact \(p\) in this band has bad-base mass at most \(W(p)\le1\). There are \(O_{C,m}(X^{2/3}Y^{1/m}\log X)\) excluded rows for this band, bounded by \(O_{C,m}(X^{2/3+1/m}\log X)\).

Write \(e_\ell=v_\ell(F)\). For each good odd base \(\ell\le Y\), the primary order of \(R\) mod \(\ell^{e_\ell}\) retains at least \(e_\ell-k_\ell\) in its \(\ell\)-valuation, since \(v_\ell(R^{\ell-1}-1)<k_\ell\) and LTE applies to the unit ratio (which is not 1). The omitted bad-base valuation mass is at most \(nW(p)\le n\). The good-base loss is
\[
 \sum_{\ell\le Y} k_\ell\log\ell
 \le 2mH\,\pi(Y)+\vartheta(Y) = O_m(X),
\]
by the preceding \(HY/\log Y\) bound and Chebyshev's estimates. Legendre plus Mertens, with rounding error \(O_c(\pi(Y)\log n+\vartheta(Y))=O_c(n)\) uniformly over \(Y\le X\), give the full odd-bank valuation mass \(n\log Y+O_c(n)\). Distinct primary powers divide the global order, yielding
\[
 \log\operatorname{ord}_F(R)\ge n\log Y-O_{c,m}(n).
\]

Finally \(n\asymp X\), \(\log p\asymp H_0\), and \(T=X/(2CH_0)\), so \(t=n/\log p\asymp_C T\) and \(t,T\to\infty\). Consequently \(\log(T\log(2T))=\log(t\log(2t))+O_C(1)\). The bank truncation at \(X\) does not change this comparison by more than \(O_C(1)\): since \(\log p\ge\log X\), \(t\log(2t)\ll X\). Hence \(\log Y=\log(t\log(2t))+O_C(1)\), proving (1) after summing the \(O(\log X)\) bands.

For example, for any fixed \(a>0\), take \(h(X)=2X/(\log X)^a\) (or a constant multiple large enough for the desired dyadic cap). Then every \(p\le\exp(n/(\log n)^a)\) is included for large \(n\), and (1) implies
\[
 \operatorname{ord}_F(R)\ge
      (\log n)^{a n}(\log\log n)^n\exp(-O_{c,C,m,a}(n)).
\]
For the actual prime square owner itself one may use \(R=p\), and the actual cofactor \(Q=(F+s)/p^2\equiv s p^{-2}\bmod F\) has order at least one quarter of the order of \(p\) (squaring can reduce order by at most two, and multiplication by a sign by at most two). If desired take \(C\ge2\) and use \(R=p^2\) directly.

This is an order restriction on the actual cofactor/contact and suitable relative-height ratios in the entire uniform subexponential range. The small-order residue \(S\bmod F=s\) has logarithmic height \(\sim n\log n\), and is not within the allowed relative height \(C\log p=o(n)\). Thus no contradiction with the actual relation, and no fixed-shift square-owner exclusion in full, is claimed.