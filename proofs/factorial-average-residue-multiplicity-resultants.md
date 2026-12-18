# A prime-averaged bound on factorial residue multiplicity

*AI-assisted proof note. The estimates concern physical rows \(0\le n<p\), including square-modulus hits. They do not bound isolated hits sharply enough to settle fixed-shift squarefreeness.*

For primes \(p\in[Y,2Y]\), let \(m_p\) be the largest number of physical rows in any interval of length at most \(N\) with \(n!\in\{u,-u\}\bmod p^e\), where \(u\) is an arbitrary unit, allowed to vary with \(p\). For \(N\le 2Y\) and any subset \(\mathcal P\) of \(M\) such primes,
\[
                     \sum_{p\in\mathcal P}m_p\ll M+(MN)^{4/5}.                \tag{1}
\]
The estimate is uniform in \(e\ge1\). In particular at \(N=2Y\) the full sum is \(O(Y^{8/5}/(\log Y)^{4/5})\). This improves the estimate \(O(Y^{5/3}/\log Y)\) obtained from the pointwise factorial multiplicity bound of [Garaev, Luca and Shparlinski, Theorem 12](https://arxiv.org/abs/math/0403422), also for a target selected separately at every prime. On a density-one set of primes the same maximum is \(O_\varepsilon(p^{3/5+\varepsilon})\).

## A resultant charging actual triples

For \(a\ge1\) put \(P_a(T)=\prod_{i=0}^{a-1}(T+i)\). If three physical rows \(n<n+a<n+a+b\) have factorials in one class up to sign modulo \(p^e\), then
\[
                     P_a(n+1)=\eta,\qquad P_b(n+1+a)=\xi\pmod{p^e},
                     \qquad\eta,\xi\in\{1,-1\}.
\]
The two polynomials in this pair are coprime over \(\mathbb Q\). If \(a,b\ge3\), the roots of \(P_a(T)-\eta\) lie strictly to the right of the vertical line \(\Re T=-a+1/2\), and the roots of \(P_b(T+a)-\xi\) lie strictly to its left. On the corresponding exterior half-plane the absolute value of the relevant product is at least \(\prod_{j=0}^{h-1}(j+1/2)>1\) when \(h\ge3\). If \(a=1\), the candidate root is \(T=\eta\), and the second product starts at 0 or 2, never giving \(\pm1\). If \(b=1\), \(T=\xi-a\) makes the first product contain zero or consist entirely of factors of magnitude at least two. If \(a=2<b\), the first quadratic is irreducible, with at least one root of real part greater than \(-a+1/2\); that root cannot satisfy the second equation, so neither can its conjugate. For \(b=2<a\) use the conjugate root of the shifted second quadratic on the left of the separating line. For \(a=b=2\) the two irreducible monic quadratics are distinct.

Write \(R_{a,b,\eta,\xi}\ne0\) for the integral resultant. Every root of \(P_a(T)-\eta\) has modulus at most \(a+1\), by the same exterior product argument. Therefore
\[
                      \log |R_{a,b,\eta,\xi}|\ll ab\log(2+a+b).
\]
In fact each distinct physical start for the pair at \(p^e\) costs at least \(e\) units of \(p\)-valuation in the resultant. If there are \(k\) such starts, their residues modulo \(p\) are distinct. Evaluation at them gives a surjective map from the degree-\(<a+b\) polynomials over \(\mathbb Z_p\) to \((\mathbb Z/p^e\mathbb Z)^k\) by the unit Vandermonde matrix. It annihilates the Sylvester image since both polynomials vanish at every start. The Sylvester cokernel consequently has order divisible by \(p^{ek}\), and its order is \(p^{v_p(R_{a,b,\eta,\xi})}\). This does not require simple roots.

Summing over \(a+b\le H\) and the two signs for each gap proves the bound for all such triple incidences together:
\[
       \sum_{Y\le p\le2Y}\#\{\text{physical triples of span at most }H
                      \text{ with one unit class up to sign mod }p^e\}
                     \ll \frac{H^4\log(2H)}{e\log Y}, \qquad 1\le H<Y.      \tag{2}
\]
Each triple has a unique start and gap pattern and determines its own unit class up to sign, so there is no extra sum over targets. This also records an actual lift-sensitive factor \(1/e\), even though the unweighted conclusions hold at \(e=1\).

## Consequences for prime-averaged and local multiplicity

For a maximizing window and target at each prime, partition the window into \(O(1+N/H)\) blocks of span at most \(H\). A block with \(k\) hits satisfies \(k\le2+\binom{k}{3}\). Thus (2) bounds the total by
\[
                     O\!\left(M(1+N/H)+\frac{H^4\log(2H)}{e\log Y}\right).
\]
Taking \(H\) of order \(\min(N,(MN)^{1/5})\), with integer endpoints and direct handling of bounded \(Y,N\), gives (1). One can also count the exceptional primes at any threshold \(u\ge10\): take \(H\asymp N/u\) with a sufficiently large absolute multiplicative constant, capped below \(Y\) if necessary. A window with at least \(u\) hits contributes \(\gg u\) triples of span at most \(H\): the two-per-block terms use at most half the hits. It follows that
\[
          \#\{p\in[Y,2Y]:m_p\ge u\}
                  \ll \frac{N^4\log(2+N/u)}{e\,u^5\log Y}
\]
in the nontrivial range \(u\le N\), with \(u\) above a sufficiently large absolute constant so that \(H<Y\). For \(N\asymp Y\) this gives the density-one assertion above, with a power saving in the exceptional count. The interval and the unit target need not agree across primes.

In particular, except at \(O(H^4\log(2H)/\log Y)\) primes, **every** physical interval of span at most \(H\) has at most two hits to **every** unit class up to sign, even modulo \(p\). This includes polynomial width \(H=Y^{1/4-\varepsilon}\) for density-one primes. More quantitatively if \(M_p(H)\) is the maximum occupancy on this local scale, (2) directly bounds \(\sum_{p\sim Y}\binom{M_p(H)}3\). Thus for fixed \(\varepsilon>0\), outside a relative \(O(Y^{-\varepsilon})\) of primes,
\[
                M_p(H)\ll 1+H^{4/3}Y^{-1/3+\varepsilon/3},
\]
improving the spacing-derived local bound on every scale \(H\le Y^{1/2-\delta}\) with \(\varepsilon<2\delta\). Choosing one maximizing interval per prime avoids any union bound over positions or units.

## An exact even-gap saving at square depth

For a single fixed unit target modulo \(p^2\), a gap \(h\) between two hits requires \(P_h(j)\equiv1\pmod{p^2}\) with \(1\le j\le p-h\). For even \(h\), there are at most \(h/2\) such physical starts, rather than \(h\). The ordinary roots are invariant under the reflection \(j\mapsto p-j-h+1\), preserving multiplicities. At both physical starts of a two-point reflection orbit to lift, the congruence
\[
   P_h(p-j-h+1)\equiv P_h(j)\left(1-p\sum_{i=0}^{h-1}(j+i)^{-1}\right)\pmod{p^2}
\]
forces \(P_h'(j)\equiv0\pmod p\). Thus a simple pair contributes at most one true lift, while a multiple pair costs at least four units of tame multiplicity. A fixed point of the involution is itself a multiple root by symmetry. Summing the multiplicities gives the assertion.

If \(g_h\) is the number of consecutive gaps of length \(h\) between actual hits in an \(N\)-row window, then \(\sum h g_h\le N-1\) and \(g_h\le w(h)\), where \(w(h)=h\) for odd \(h\) and \(h/2\) for even \(h\). For any \(T>0\),
\[
        m-1\le N/T+\sum_{h\le T}(1-h/T)w(h)=N/T+T^2/8+O(T+1).
\]
With \(T=(4N)^{1/3}\), the pointwise bound becomes
\[
                    m\le \frac{3}{2\cdot4^{1/3}}N^{2/3}+O(N^{1/3}+1).
\]
This is a genuine square-level saving in the spacing constant, but the exponent \(2/3\) here is unchanged.


## Endpoint charge for stationary Wilson reflection

For \(c\in\{-1,1\}\), \(p>n\), and \(s=p-1-n\), let \(\epsilon=c(-1)^s\), \(H_s=\sum_{j=1}^s1/j\bmod p\), and \(W_p=((p-1)!+1)/p\bmod p\). The exact condition for \(p^2\mid n!+c\) is
\[
\epsilon s!\equiv1\pmod p,\qquad
W_p\equiv H_s-(\epsilon s!-1)/p\pmod p.
\]
It follows by expanding the complementary factors \(p-j\) modulo \(p^2\). So a genuine owner with \(W_p=H_s\) also gives \(p^2\mid s!-\epsilon\), whereas a nonstationary owner gives exactly valuation one in the reflected factorial.

Fix the parity of \(n\) and a constant \(C>0\). Count owner incidences with \(n\le X\) and \(0<p-n\le C\sqrt n\). If \(S\) is the number of stationary incidences (\(W_p=H_s\)) and \(T\) the nonstationary ones, then \(T+2S\le(C^2/8+o(1))X\). The indices \(s=0,1\) contribute \(O(X/\log X)\). For \(2\le s\le X^{1/2-\eta}\), the total charge is \(O(X^{1-2\eta})\) by the logarithmic size of \(s!-\epsilon\) and \(p>s\). At larger \(s\), \(\log p\ge(1-2\eta)\log X-O_C(1)\). The sum of \(\log|s!-\epsilon|\) over \(s\le C\sqrt X\) in the fixed parity is \((C^2/8+o(1))X\log X\), by Stirling's estimate and summation. Divide by the lower bound for \(\log p\) and let \(\eta\) tend to zero. Thus for \(C<2\sqrt2\) a positive proportion of either parity is free of stationary owners in the interval. The same argument cannot charge a generic square owner twice, so this does not extend the corresponding cutoff for all owners.


## Two stationary contacts charge a discriminant

For any fixed nonzero shift \(c\), a stationary square contact at physical reflected index \(s<p\) has \(H_s=W_p\) and \(c(-1)^s s!\equiv1\pmod{p^2}\), by the same reflection calculation for primes not dividing \(c\). Consequently two stationary contacts at \(s,s+h\) for the same \(p,c\) give
\[
 F_h(s+1)\equiv0\pmod{p^2},\qquad F_h'(s+1)\equiv0\pmod p,\qquad
 F_h(T)=\prod_{i=0}^{h-1}(T+i)-(-1)^h.
\]
The derivative condition follows by subtracting the two harmonic sums and evaluating the logarithmic derivative of the product. The sign of \(F_h\) is independent of \(c\). This works even when the shift is chosen separately for each prime, provided it is fixed within that prime's window.

The monic polynomial \(F_h\) is irreducible: if it factored as monic \(f g\) over the integers, then at each of the \(h\) roots of the consecutive product, \(f\) and \(g\) have values in \(\{\pm1\}\). For even \(h\), those values are opposite, so \(f+g\) vanishes at all \(h\) points, impossible. For odd \(h\), they are equal, so \(f-g\) vanishes at all \(h\) points, forcing a square of even degree. In particular its discriminant is nonzero. By the monic root bound on the product (for \(|T|>h+1\) every factor has magnitude greater than one), it has \(\log|\operatorname{disc}F_h|\ll h^2\log(2h)\).

Each distinct physical start of a stationary pair costs **two** units of \(p\)-adic discriminant valuation. Factor \(F_h\) over \(\mathbb Z_p\) into Hensel blocks corresponding to coprime residual factors. The block \(F_i\) of a repeated residue \(a\) satisfies \(F_i(a)\equiv0\pmod{p^2}\) and \(F_i'(a)\equiv0\pmod p\). Subtracting \(F_i(a)\) leaves its discriminant unchanged modulo \(p^2\), and the new polynomial has a factor \(T-a\). The product-discriminant formula contains the square of its cofactor at \(a\), namely \(F_i'(a)^2\), so \(p^2\mid\operatorname{disc}(F_i)\). Cross-resultants of different blocks are units.

Thus over \(p\asymp Y\) all stationary pairs at gaps \(h\le H\) total \(O(H^3\log(2H)/\log Y)\). On density-one primes there cannot be two stationary contacts in any window of width \(H=o((Y/\log Y)^{1/3})\). Also, for any \(M\) primes in the range and any corresponding windows of length at most \(N\le Y\), the total number of stationary contacts is \(O(M+(MN)^{3/4})\). Indeed the adjacent gaps greater than \(H\) cost at most \(N/H\) per window, and shorter gaps cost the discriminant budget; optimize at \(H\asymp(MN)^{1/4}\), using \(H=N\) when this is larger than \(N\). These bounds concern stationary pairs and do not exclude a generic singleton square owner.


### Harmonic labels of nonstationary square contacts

At a genuine square contact the exact reflection is \(c(-1)^s s!\equiv1+p(H_s-W_p)\pmod{p^2}\). Hence the discriminant argument works for **any two contacts with the same harmonic label \(H_s\)**, even if neither is stationary. In particular for density-one primes, all harmonic labels of genuine square contacts in any of the short windows above are distinct, simultaneously for every shift. If one selects at most \(D\) labels per prime (the selections may vary with the prime), grouping by labels gives \(O(DM+(DMN)^{3/4})\) contacts by the same packing argument: the anchor and long-gap budget multiplies by \(D\), whereas every charged short pair still has a unique physical start and gap in the discriminant sum.

There is also separation by small nonzero label differences. Suppose \(2\le h\le H\), \(H_{s+h}-H_s\equiv d\pmod p\), \(0<|d|\le D\), at two genuine contacts for the same shift. Put \(\eta_h=(-1)^h\) and \(P_h(T)=\prod_{i=0}^{h-1}(T+i)\). Then \(s+1\) is a common root modulo \(p\) of \(F_h=P_h-\eta_h\) and \(P_h'-\eta_h d\). The resultant over the integers is nonzero by irreducibility and the different degrees. Its logarithmic size is \(O(h^2\log(2h)+h\log(2D))\) by evaluation at the roots of \(F_h\). Distinct physical roots charge distinct units of resultant valuation (equivalently, evaluation on the distinct residues maps the resultant cokernel onto a vector space of that dimension). Summing over \(d,h\) gives
\[
 O\!\left(\frac{D(H^3\log(2H)+H^2\log(2D))}{\log Y}\right)
\]
pairs over primes \(p\asymp Y\). Gap one is impossible for positive factorial indices below \(p\) and a unit shift, since equality of two consecutive factorials modulo \(p^2\) would require the larger index to be 1. Thus for density-one primes, provided \(D(H^3\log(2H)+H^2\log(2D))=o(Y)\), genuine contacts in every such short window have harmonic labels separated by more than \(D\) in cyclic distance. This is a restriction on close clusters of actual square contacts, not a bound for an isolated contact.


### Fixed menus of shifts and the full reflection depth

For a fixed finite menu of nonzero shifts, two reflected owners in rows \(s,s+h\) for shifts \(c_1,c_2\) satisfy the same ratio and derivative identities with \(\eta_h\) replaced by \(r=(-1)^h c_1/c_2\). At equal labels we may charge the discriminant of \(c_2P_h-(-1)^h c_1\) whenever it is nonzero. This fails for only finitely many gaps in any fixed menu. Indeed, the unique critical point in each gap between consecutive roots of \(P_h\) has absolute polynomial value at least the product at the midpoint, which tends uniformly to infinity with \(h\). Moreover no **odd** gap has a rational nonzero critical value. On either side of the center the critical magnitudes increase strictly outwards, by comparing \(P_h(x+1)/P_h(x)=(x+h)/x\) in successive gaps. For odd \(h\) reflection changes the signs, so the critical values are distinct. A rational critical value would then force a rational critical point \(a/b\) in lowest terms, with \(b\mid h\) and hence \(b\) odd. In the corresponding reciprocal sum \(\sum_{j=0}^{h-1}(a+bj)^{-1}\), the summand of least 2-adic valuation is unique: if two \(a+bj\)'s have maximal valuation \(u\), their indices differ by a multiple of \(2^{u+1}\), and the intervening index shifted by \(2^u\) has higher valuation. The sum cannot vanish. Exceptional even gaps do occur, for instance the central critical value \(9/16\) at \(h=4\).

For a growing label-distance menu \(|d|\le D\), the analogous resultant with \(P_h'-r d\) is nonzero for \(h\gg 1+\log(2D)/\log\log(3D)\) with the constant depending only on the shifts. For large \(h\) each root of \(P_h-r\) is within \(1/4\) of a distinct integer root of \(P_h\), by signs and absolute values at the endpoints. At such a root \(x\) near \(-j\), the derivative is \(\prod_{i\ne j}(x+i)+r\sum_{i\ne j}(x+i)^{-1}\). The product is at least \(\exp(\Omega(h\log h))\) in magnitude and the second term is \(O(\log h)\). The same resultant sum therefore bounds **all** mixed-shift pairs beyond that microscopic gap. In the density-one range of the preceding section, any one harmonic arc of diameter \(D\) in a span-\(H\) window holds only \(O(1+\log(2D)/\log\log(3D))\) physical contacts across the menu: larger separation would give an excluded pair. This still gives no control of the first contact.

The exact depth obstruction behind these statements can be seen directly from the \(p\)-adic logarithm. At a tame contact put \(A=-n!/c\), \(B=c(-1)^s s!\), both in \(1+p\mathbb Z_p\). Then \(AB=-(p-1)!\prod_{j=1}^s(1-p/j)^{-1}\). Consequently the minimum of the three valuations of \(\log A,\log B,\log(AB)\) occurs at least twice, and the last quantity is the valuation of the full Wilson–harmonic difference
\[
 \log(-(p-1)!)+\sum_{k\ge1}\frac{p^k}{k}\sum_{j=1}^s j^{-k}.
\]
For any actual owner of depth at least \(e\), if the displayed difference has depth below \(e\) then the reflected contact has exactly that lower depth. A nonstationary first digit forces the reflected valuation to be one, regardless of how deep the original hit is. Even two exact evaluation congruences at arguments separated by \(p\) do not by themselves imply a discriminant charge greater than two: the polynomial \(T(T-p)\) is a local countermodel.


#### Even-gap exceptions with nonunit shift ratios

For \(h=2m\), write \(P_{2m}(x)=4^{-m}G(z^2)\), \(z=2x+2m-1\), \(G(U)=\prod_{j=1}^m(U-(2j-1)^2)\). The central critical value is
\[
 (-1)^m\frac{(1\cdot3\cdots(2m-1))^2}{4^m},
\]
of 2-adic valuation \(-2m\). Every **noncentral rational** critical value instead has 2-adic valuation zero, and can occur only when \(m\) is even. In that case its residue modulo 4 is \((-1)^{\binom{m+1}{3}}\).

To prove this, the strict outward growth of critical magnitudes shows that the only other critical point with a given noncentral value is its reflection, so the corresponding squared coordinate \(u=z^2\) is rational if the value is rational. It is a root of \(G'\) and cannot be a root of \(G\). Put \(T_j=j(j-1)/2\), so \((2j-1)^2=1+8T_j\). If \(v_2(u-1)\ge3\), the largest valuation of \((u-1)/8-T_j\) among \(1\le j\le m\) occurs once. Indeed \(T_1,\ldots,T_{2^a}\) permute the residues modulo \(2^a\): the difference is \((i-j)(i+j-1)/2\), whose even factor has magnitude less than \(2^{a+1}\). If the largest valuation is \(a\), two exact-\(a\) terms would coincide at the unique nonlift residue modulo \(2^{a+1}\). They cannot both occur in that initial prefix, and any larger prefix contains the actual lift. Thus the reciprocal sum defining \(G'(u)/G(u)\) has a unique summand of least valuation, impossible.

If \(v_2(u-1)\le1\), expand
\[
 (u-1)\frac{G'(u)}{G(u)}
 =m+\sum_{\ell\ge1}\left(\frac8{u-1}\right)^\ell
       \sum_{j=1}^m T_j^\ell .
\]
For \(v=v_2(m)\ge1\), the inner sums are divisible by \(2^{v-1}\): a full triangular period of length \(2^v\) modulo \(2^{v-1}\) contains each residue twice, and the sum of powers over all residues modulo \(2^s\) is divisible by \(2^{s-1}\) by splitting in halves. The case \(v=1\) is immediate. Thus the series after \(m\) has valuation at least \(v+1\), so cancellation is impossible. If \(m\) is odd and \(v_2(u-1)\le2\), the equal valuations of all denominators also rule out a vanishing sum by parity. The only remaining possibility is even \(m\) and \(u=5+8v_0\) with \(v_0\in\mathbb Z_2\). Then \((u-(2j-1)^2)/4=1+2(v_0-T_j)\), so \(4^{-m}G(u)\) is a unit with the stated residue, using \(\sum T_j=\binom{m+1}{3}\). In particular, two shifts of different 2-adic valuations can have an exceptional gap only if their ordered ratio equals the displayed single central value. This classifies when the discriminant obstruction can fail in that case; it does not assert the existence of a square-owner pair there.


For a noncentral rational critical value \(r\), the unit test sharpens to
\[
 \begin{array}{ll}
 4\mid m: &v_2(r-1)=v_2(m)+1,\\
 m\equiv2\bmod4,\ m>2: &v_2(r+1)=v_2(m^2-4),\\
 m=2: &r=-1.
 \end{array}
\]
Here are details of the lift. Set \(a=(u-1)/4\) (odd), \(R_m(a)=\prod_{j=1}^m(a-j(j-1))\), and \(S_m(a)=\sum_{j=1}^m(a-j(j-1))^{-1}\). Then \(S_m(a)/m\) is integral and has odd derivative on the odd 2-adics by expanding in \(2T_j/a\) and using the power-sum valuation above. The first two normalized coefficients \(2\sum T_j/m=(m^2-1)/3\) and \(4\sum T_j^2/m=(m^2-1)(3m^2-2)/15\) give \(S_m(a)/m\equiv a+3\pmod4\). Thus its unique odd 2-adic root \(a_*\) is \(1\bmod4\) and \(r=R_m(a_*)\).

If \(v=v_2(m)\ge2\), a shift of an aligned block of length \(2^v\) changes its product by a factor \(1\) modulo \(2^{v+2}\): quadratic shift terms vanish, and the first-order correction sums \((2j-1)/(a-j(j-1))\), which cancels modulo 4 by reflection across the block center. For a block of length \(2^v\) itself, the same reflection modulo 8 compares its two halves for \(v\ge4\), so its product is the square of the half-block product modulo \(2^{v+2}\). The cases of length 4 and 8, checked over \(a\equiv1\bmod4\) modulo 16 and 32, give \(1+2^{v+1}\). Induction and the odd number of aligned blocks prove the first valuation. At \(a=1\) one can keep one more bit: for \(K=2^v t\) with \(t\) odd and \(v\ge3\), reflection modulo 8 for the blocks and modulo 16 for the half-block induction give \(R_K(1)\equiv1+2K\pmod{2^{v+3}}\). The initial products are \(R_8(1)\equiv17\bmod64\) and \(R_{16}(1)\equiv33\bmod128\).

For \(m\equiv2\bmod4,\ m>2\), choose \(K=m\pm2\) divisible by 8, with \(v=v_2(K)\). Since \(S_K(1)/K\equiv0\bmod4\), and the added or removed pair of reciprocal terms sums to zero modulo \(2^{v+2}\), we get \(S_m(1)/m\equiv0\bmod2^{v+1}\). For clarity, at \(K+1,K+2\) those reciprocals reduce to \(1+K,-1+3K\), and at \(K-1,K\) they reduce to \(-1-3K,1-K\). The simple-root lift therefore has \(a_*\equiv1\bmod2^{v+1}\), and Taylor expansion gives \(R_m(a_*)\equiv R_m(1)\bmod2^{v+3}\). The added pair product is \(-1-2K\) modulo \(2^{v+3}\); the removed pair product is \(-1+2K\), with the same inverse. Hence \(r+1\equiv-4K\bmod2^{v+3}\), giving \(v+2=v_2(m^2-4)\). The two-factor calculation at \(m=2\) is exact. These are constraints on rational critical values, not assertions that all 2-adic candidates are rational.
