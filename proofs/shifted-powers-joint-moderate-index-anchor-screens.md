# Joint moderate indices and positive-density anchor screens for actual square owners

*AI-assisted partial result. This uses the unconditional weighted Kummer method of [moderate-index actual phase cutoffs](shifted-powers-moderate-index-actual-phase-cutoffs.md), now with two separate divisors and the fixed exponent −1 anchor. The conclusion controls actual ordinary and common-Wieferich square owners in a joint moderate-index range; it is not a fixed-shift squarefree-infinitude theorem.*

Fix either \(c=3\) or \(c=-3\). For \(p>3\) let \(d=\operatorname{ord}_p2\), \(b=\operatorname{ord}_p(-2c)\), \(k=(p-1)/d\), \(\ell=(p-1)/b\). Consider those \(p\) with \(-c\in\langle2\rangle\), so \(b\mid d\) and \(k\mid\ell\). Fix \(B>1\) and one of the lower functions
\[
 W(p)=(\log p)^\nu,\quad0<\nu<1,\qquad
 W(p)=(\log\log p)^2(\log_3p)^{1+\epsilon},\quad\epsilon>0.
\]
Restrict to the joint index menu
\[
 W(p)\le k,\qquad \ell\le\log p/(\log\log p)^B .
 \tag{1}
\]
For this family the reciprocal totient tail of the anchor order satisfies
\[
 \sum_{\substack{p>P\\p\text{ in }(1)}}\frac1{\varphi(b)}
 \ll
 \begin{cases}
 (\log\log P)/(\log P)^\nu,\\
 (\log_3P)^{-\epsilon},
 \end{cases}
 \tag{2}
\]
respectively. The same conclusion bounds the reciprocal \(1/b\) tail.

There is a fixed positive integer \(M\) such that in the reduced progression \(n\equiv-1\bmod M\) a positive relative lower density of the prime exponent rows \(n\le X\) has **no** \(p^2\mid2^n+c\) for any sufficiently small prime (a fixed finite initial set, as large as desired) nor for any prime in (1) with
\[
 p\le P_X=o(XW(X)^2).
 \tag{3}
\]
The integer-row analogue allows \(P_X=o(X\log X\,W(X)^2)\). These assertions also hold simultaneously for both signs using the same progression and a union bound. The horizon \(P_X\) may be arbitrary and nonmonotone satisfying the little-o condition. No growing lower cutoff on the menu primes is required.

## 1. Joint Kummer counting

On \(P<p\le2P\), put \(t=\log P,\ L=\log t\). For fixed indices \(k\mid\ell\), let
\[
 K=\mathbb Q(\zeta_\ell),\qquad
 F=\mathbb Q(\zeta_\ell,2^{1/k},36^{1/\ell}).
\]
The positive square 36 removes the sign of \(-2c\). Every included \(p\) splits completely in \(F\). The cyclotomic condition is \(p\equiv1\bmod\ell\); 2 is a \(k\)-th power and \(-2c\) is an \(\ell\)-th power modulo \(p\), hence 36 is as well. These primes are outside the ramified support.

The Kummer degree is uniformly \([F:\mathbb Q]\gg k\ell\varphi(\ell)\). In fact view the Kummer generators over any cyclotomic field containing \(\mu_\ell\) as \(2^{\ell/k}\) and 36, in classes modulo \(\ell\)-th powers. For a relation with \(u\bmod k,\ v\bmod\ell\), the positive \(\ell\)-th root of \(2^{u\ell/k}36^v\) lies in that cyclotomic field. By the pure radical argument of section 1 of the [multibase Kummer note](shifted-powers-multibase-partial-kummer-rank-tails.md), its rational radical degree is at most two. The valuations at 2 and 3 of the radicand are \(u\ell/k+2v,\ 2v\). Hence \(\ell\mid4v\) and \(\ell\mid2u\ell/k\), so there are at most eight kernel vectors for \(u,v\). This proves the degree bound, including when the cyclotomic field is enlarged to \(\mathbb Q(\zeta_{\ell s})\), at cost replacing \(\varphi(\ell)\) by \(\varphi(\ell s)\).

For the weighted estimate, expand \(b/\varphi(b)=\sum_{s\mid b}\mu^2(s)/\varphi(s)\). With \(1<B'<B\), take \(S=\exp(L^{B'})\). For \(s\le S\), the condition \(s\mid b\) implies \(p\equiv1\bmod\ell s\), and the larger field \(F(\zeta_{\ell s})\) is abelian over \(K\), of degree \(\gg k\ell\varphi(\ell s)\) over \(\mathbb Q\). The local conductor bound gives \(\log(D_K Q n_K^{n_K})\ll \ell\log(2\ell^2s)=o(t)\): the local reciprocity exponents of the radical components divide \(\ell\), and the cyclotomic conductor modulus is \(\ell s\), as in the cited multibase proof. Thus [Thorner–Zaman Theorem 1.4](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-s.pdf#page=5) bounds the prime count by
\[
 \ll P/(t k\ell\varphi(\ell s)).
\]
Sum with \(\mu^2(s)/\varphi(s)\) over \(s\le S\) and use \(\varphi(\ell s)\ge\varphi(\ell)\varphi(s)\). The omitted divisor weight is uniformly \(o(1)\), by the Rankin proof in section 1 of the moderate-index note (here \(b\le2P\)). Including it with the unweighted bound gives
\[
 \sum_{\substack{P<p\le2P\\\text{fixed }k,\ell}}\frac{b}{\varphi(b)}
 \ll P/(t k\ell\varphi(\ell)).
\]
Since \(b=(p-1)/\ell\gg P/\ell\), division by \(b\) gives the per-index bound \(O(1/(t k\varphi(\ell)))\) for the reciprocal totient mass.

Sum \(\ell=kj\) over admissible multiples and enlarge the ranges of \(j\le O(t)\), \(k\gg W(P)\); \(\varphi(kj)\ge\varphi(k)\varphi(j)\). The elementary average sum of \(m/\varphi(m)\) is \(O(y)\) up to \(y\), so partial summation gives
\[
 \sum_{j\le O(t)}1/\varphi(j)\ll L,\quad
 \sum_{k\gg W(P)}1/(k\varphi(k))\ll 1/W(P).
\]
The block mass is thus \(O(L/(t W(P)))\). Sum over \(P=2^mP_0\); integrating in \(t\) gives exactly the two tails (2). For the second choice the integral is \(\int dt/[t\log t(\log\log t)^{1+\epsilon}]\).

## 2. Uniform anchor, including common Wieferich squares

Fix a sufficiently large \(P_0\), and take \(M\) divisible by \(p(p-1)\) for every odd prime \(p\le P_0\). In \(n\equiv-1\bmod M\), all those primes are screened at square depth, since \(2^n+c\equiv (1+2c)/2\bmod p^2\) and \(1+2c=7,-5\), respectively. The prime 2 is irrelevant since the shifts are odd. The progression is reduced and has positive relative density \(1/\varphi(M)\) among primes, \(1/M\) among integers.

For a larger actual square-contact prime \(p\) in the joint menu, there is at most one residue modulo \(d\) compatible with the shifted equation. If this residue lies in the anchor progression, then for an exponent \(n\) in their intersection,
\[
       -2c\equiv2^{n+1}\pmod p,\qquad M\mid n+1 ,
\]
and therefore \(b=d/\gcd(d,n+1)\mid d/\gcd(d,M)\). Let \(m=d/\gcd(d,M)\), so the combined period of the two tame congruences is \(Mm\). The conditional proportion per integer row in the progression is at most \(1/m\le1/b\), with one extra endpoint row per prime. For prime rows the combined residue, if reduced, has asymptotic conditional proportion at most \(\varphi(M)/\varphi(Mm)\le1/\varphi(m)\le1/\varphi(b)\). This bound is uniform up to a fixed absolute factor by Brun–Titchmarsh when \(d\le\sqrt X\), since \(Mm\le M\sqrt X\), and \(M\) is fixed. If nonreduced, there is at most one prime row. Importantly this argument uses the tame congruence only and therefore applies unchanged to actual common-Wieferich square contacts; no extra factor \(p\) in the lifted period is needed.

For the finite-horizon error terms, the joint menu (1) is contained, up to fixed constants in the cutoffs, in the moderate menu of the cited actual-phase theorem, with lower index \(W(d)\). Indeed \(k\le\ell\ll\log p\), hence \(d=(p-1)/k\ge p/O(\log p)\); \(\log d\sim\log p\), and the cutoff functions have ratio tending to one. For the second choice of \(W\), section 3's proof applies verbatim: it needs only local comparison, summability and \((\log\log X)/W(X)\to0\), all true here. Multiplicative absolute constants in the upper/lower index cutoffs do not change that proof. The prime-height version of the support count gives \(N(P)\ll P/(\log P\,W(P)^2)\). Consequently at (3), \(N(P_X)=o(X/\log X)\), or \(o(X)\) in the integer version. Also all \(d\ge\sqrt X\) satisfy \(d\ll P_X/W(X)\) since \(k\ge W(p)\ge W(\sqrt X)\gg W(X)\); this is within the unanchored actual-phase horizon \(o(X W(X))\) for primes or \(o(X\log X W(X))\) for integers. Thus on prime rows the larger ranks \(d\ge\sqrt X\) contribute \(o(X/\log X)\) by that theorem, independently of the anchor. For small ranks use the combined-modulus Brun–Titchmarsh bound just proved, whose total relative contribution in the anchor progression is at most an absolute constant times the tail (2), plus the negligible nonreduced endpoint count. For integers the \(X/(Mm)+1\) bound directly handles all menu ranks.

Choose \(P_0\) large enough that the two tails (2) summed over both signs, multiplied by the absolute constants, are below (say) \(1/2\). Then choose \(M\) and let \(X\to\infty\) with \(M\) fixed. The remaining relative lower proportion of integer or prime rows in the progression is positive, as claimed. The small-prime screen can be enlarged at will before fixing \(M\).

This is a joint moderate-index result, so it does not eliminate bounded \(k\), unrestricted large anchor residual index \(\ell\), or owners beyond (3). In particular it does not establish any fixed-shift squarefree-infinitude theorem.

For a smaller joint menu one obtains the original near-logarithmic threshold. Fix \(A\ge0\) and require additionally
\[
 \log(\ell/k)\le C(\log_3 p)^A,\qquad
 k\ge(\log\log p)(\log_3 p)^{A+1+\epsilon}
\]
(with fixed \(C>0\)). The sum over \(j=\ell/k\) in the proof is now \(O(1+(\log L)^A)\) rather than \(O(L)\); replace \(W\) by this new lower threshold. The tail is again \(O((\log_3P)^{-\epsilon})\). All anchor and actual height conclusions remain valid. In particular bounded \(\ell/k\) costs no extra iterated logarithm compared to the single-order lower cutoff. This includes exact bounded-index ratios of the two orders but does not permit bounded \(k\).

The same proof works for a fixed integer base \(a\ge2\) and a nonzero integer shift \(c\) with \((a,c)=1\), \(a,|c|\) multiplicatively independent, and the nonzero integer \(1+ac\) squarefree in absolute value. Set \(d=\operatorname{ord}_p(a)\), \(b=\operatorname{ord}_p(-ac)\); replace the positive Kummer generators 2 and 36 by \(a\) and \((ac)^2\), whose fixed valuation matrix has rank two. The kernel bound follows from its nonzero minor exactly as in the multibase note, with a fixed constant depending on the bases. Primes dividing the base or shift cannot contact, and the small-prime square screen follows from \(a^n+c\equiv(1+ac)/a\bmod p^2\) in the same reduced anchor. Thus any finite collection of such shifts can be handled simultaneously by a union bound and a sufficiently large fixed anchor modulus. The same menu restrictions and actual horizons apply to each shift; this is not an unrestricted finite-shift squarefree theorem.



## 3. Partial-divisor joint menus, including stretched residual indices

The exact orders in (1) can be replaced by a larger, abstract pair menu. Keep the definitions of \(a,c,d,b,k,\ell\) and the squarefree anchor numerator above. Use disjoint dyadic rank blocks \(Z<d\le2Z\), and put \(t=\log Z,\ L=\log t\). For each pair \(k\mid\ell\) in a prescribed menu choose divisors \(u\mid k,\ v\mid\ell\), and put \(j=\operatorname{lcm}(u,v)\mid\ell\). Suppose uniformly
\[
 \log(2k)=o(t),\qquad
 j\log(2\ell j)=o(t),\qquad j\ll t/L^B,\quad B>1 .
\]
(The first condition merely ensures \(\log p\asymp\log d\) at \(p=kd+1\).) For a positive function \(G(t)\) assume
\[
 \sum_{(k,\ell)\text{ in menu}}\frac{\ell/\varphi(\ell)}{uv}\ll G(t),
\]
with \(G(t)\asymp G(t')\) uniformly when \(t/2\le t'\le2t\), \(\max(G(t),1/G(t))=t^{O(1)}\), \(\int^\infty G(t)dt/t<\infty\), and \((\log t)G(t)\to0\). Then the squarefree anchor argument gives a positive relative lower density of rows in a fixed reduced progression avoiding all small prime squares and all actual menu square owners through rank horizons
\[
 d\le o(X/G(\log X))\quad\text{on prime rows},\qquad
 d\le o(X\log X/G(\log X))\quad\text{on integer rows}.
 \tag{4}
\]
This includes common-Wieferich owners. All statements are restricted to the specified joint menu.

To prove the claim, for \(s\mid b\) use
\[
 F_s=\mathbb Q(\zeta_{\ell s}, a^{1/u}, (ac)^{2/v}),\quad K=\mathbb Q(\zeta_j).
\]
All considered primes split completely in \(F_s\); the cyclotomic congruence is \(p\equiv1\bmod\ell s\), and the two power conditions follow from the two residual indices. The degree is at least a fixed positive constant times \(\varphi(\ell s)uv\). To see this, regard the Kummer relations modulo \(j\) as vectors \(((j/u)x,(j/v)y)\) for \(x\bmod u,\ y\bmod v\). By the pure radical argument, each valuation of the radicand doubled is divisible by \(j\). Multiplying by the adjugate of a fixed nonzero valuation minor of the positive independent bases \(a,(ac)^2\) gives \(u\mid2D_Vx,\ v\mid2D_Vy\), so there are boundedly many kernel vectors. The abelian conductor parameter over \(K\) has log \(O(j\log(2\ell js))=o(t)\) for \(s\le S=\exp(L^{B'})\), \(1<B'<B\), by the same local conductor argument.

The splitting-prime count at \(2kZ+1\) is thus \(O(kZ/[t\varphi(\ell s)uv])\). Sum the weight \(\mu^2(s)/\varphi(s)\) as before for \(s\le S\). For \(s>S\) the same Rankin bound applies with \(b\le p\le2kZ+1\) (the number of prime factors above \(t\) is still \(O(t/L)\)). This gives
\[
 \sum_{\substack{Z<d\le2Z\\\text{fixed }k,\ell}}\frac{b}{\varphi(b)}
 \ll\frac{kZ}{t\varphi(\ell)uv},\qquad
 \sum_{\substack{Z<d\le2Z\\\text{fixed }k,\ell}}\frac1{\varphi(b)}
 \ll\frac{\ell/\varphi(\ell)}{tuv},
\]
since \(b=(p-1)/\ell=kd/\ell\). Sum the pairs. The block reciprocal anchor mass is \(O(G(t)/t)\), its whole tail converges, and \(b\le d\) gives block prime count \(O(Z G(t)/t)\). Summing dyads gives \(N(Y)\ll YG(\log Y)/\log Y\), by the comparison and polynomial bounds on \(G\), splitting first \(d\le\sqrt Y\). In particular the endpoint count at (4) is negligible, respectively \(o(X/\log X)\) or \(o(X)\).

Choose the fixed progression modulus \(M\) after making the reciprocal anchor tail beyond the small-prime cutoff as small as desired. As before \(m=d/\gcd(d,M)\) is divisible by \(b\); any compatible combined residue has period \(Mm\). For integer rows sum the bound \(X/(Mm)+1\), using the convergent tail and the negligible endpoint count. For prime rows the nonreduced combined classes contribute at most the endpoint count. Reduced classes with \(d\le\sqrt X\) are bounded by Brun–Titchmarsh and the convergent anchor tail conditionally in the fixed progression, using \(\varphi(Mm)/\varphi(M)\ge\varphi(b)\). The larger reduced classes with \(\sqrt X<d\le X/(2M)\) have \(Mm\le Md\), so the conditional Brun–Titchmarsh denominator is at least \(\log(X/(Md))\). On dyads \(X/(M2^{i+1})<d\le X/(M2^i)\) for \(i\ge1\) this contributes at most \(O(XG(\log X)/(\varphi(M)\log X\, i))\) to the unnormalized prime-row count, by the weighted block estimate and comparability. Sum \(i=O(\log X)\): the relative error is \(O(G(\log X)\log\log X)=o(1)\). Finally \(d>X/(2M)\) permits at most \(2M+1\) rows per prime and the endpoint bound applies. The fixed-progression lower fraction is positive as in section 2.

For a concrete stretched example in rank two, fix an integer \(r\ge1\) and \(\eta,\beta>0\) such that
\[
       (r+2)\eta+(2r+2)\beta<2.
\]
Choose \(\gamma\) with
\[
 \eta+\tfrac r2(\eta+2\beta)<\gamma<1-\beta,
 \qquad \Delta=2(\gamma-\eta)-r(\eta+2\beta)>0.
\]
The joint menu is
\[
 k\ge(\log d)^\gamma,\quad k\mid\ell,\quad
 \ell\le\exp((\log d)^\beta),\quad
 P^+(\ell)\le(\log d)^\eta,\quad\omega(\ell)\le r.
\]
Choose a common divisor \(u=v=j\mid k\) by multiplying prime factors with multiplicity until just before crossing \(t^\gamma\). Then \(j\gg t^{\gamma-\eta}\), \(j\le t^\gamma\), \(j\log(2\ell j)=o(t)\), uniformly also for the dyadic upper endpoints. There are \(O(t^{r(\eta+\beta)})\) possible \(\ell\), each with at most \(O(t^{r\beta})\) divisors \(k\). Consequently the pair sum is \(O(t^{-\Delta+o(1)})\), since \(\ell/\varphi(\ell)=O(1+\log t)\). Take \(G(t)=t^{-\Delta'}\) for any fixed \(0<\Delta'<\Delta\). Formula (4) yields genuine fixed-anchor positive-density screens through \(d=o(X(\log X)^{\Delta'})\) prime rows, or \(d=o(X(\log X)^{1+\Delta'})\) integer rows. This gives another concrete menu reaching beyond the exponent horizon, without ruling out unrestricted shifted square owners.



A useful entropy-boundary case covers even bounded \(k\), rather than requiring a growing base residual index. Let \(\alpha>0\), fix \(D>1+1/\alpha+2\), put \(J_0=t/L^D\), and take the joint menu
\[
 1\le k\le J_0\le\ell,\quad k\mid\ell,\quad
 P^+(\ell)\le\alpha L,\qquad
 \log\ell\le\lambda L^{1+1/\alpha},\quad
 0<\lambda<(\alpha/e)^{1+1/\alpha}.
\]
The [single-index entropy proof](shifted-powers-multibase-partial-kummer-rank-tails.md#6-exact-second-order-smooth-entropy-boundary-in-arbitrary-fixed-rank) with entropy coefficient one bounds the number of possible \(\ell\) by \(\exp(L-\kappa L/\log L)\) for some \(\kappa>0\). Explicitly the weighted simplex has dimension \(\pi(\alpha L)\), and its log count is
\[
 L+\bigl(\alpha\log\lambda+(\alpha+1)(1-\log\alpha)+o(1)\bigr)L/\log L;
\]
the bracket is negative by hypothesis.

For each pair choose \(u=k\) and a multiple \(v\) of \(k\) dividing \(\ell\) within a factor \(O(L)\) below \(J_0\), by multiplying prime factors of \(\ell/k\) until just before crossing \(J_0\). Then \(j=\operatorname{lcm}(u,v)=v\le J_0\), \(v\gg J_0/L\), and the conductor tests hold as \(j\log(2\ell j)\ll t L^{1+1/\alpha-D}=o(t)\). For each fixed \(\ell\) sum the inverse degree weight:
\[
 \sum_{\substack{k\mid\ell\\k\le J_0}}\frac{\ell/\varphi(\ell)}{uv}
 \ll \frac{L}{J_0}\frac{\ell}{\varphi(\ell)}
               \sum_{k\mid\ell}\frac1k
 \le \frac{L}{J_0}\left(\frac{\ell}{\varphi(\ell)}\right)^2 .
\]
Since \(\ell/\varphi(\ell)\ll1+\log\log(3\ell)=L^{o(1)}\), summing the \(\ell\)-menu yields \(G(t)\ll\exp(-\kappa' L/\log L)\) for sufficiently small fixed \(\kappa'>0\). The function on the right satisfies all the abstract hypotheses. Formula (4) gives a genuine fixed-anchor positive-density prime-row screen through
\[
 d\le o\!\left(X\exp\!\left(\kappa'\frac{\log\log X}{\log_3 X}\right)\right),
\]
with the integer-row analogue gaining a factor \(\log X\). This permits small or bounded \(k\) when the anchor index \(\ell\) is in the indicated large sparse-smooth range, including common-Wieferich owners there. It does not handle bounded \(k,\ell\) simultaneously.
