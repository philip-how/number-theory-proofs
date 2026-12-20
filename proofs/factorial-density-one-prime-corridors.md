# Factorial residue corridors on a density-one set of primes

*AI-assisted partial proof. This excludes genuine prime divisors at nearby factorial indices for almost every prime; it does not exclude prime divisors outside the listed corridors.*

Fix a finite family \(\mathcal P\) of nonzero polynomials in \(\mathbb Z[T]\). Put \(L=\log X\), \(z=\log L\), and set
\[
 E=\lfloor\exp(z^{1/3})\rfloor,\qquad
 U=\exp(z^{2/3}),\qquad
 Y=\lfloor L/(UEz^3)\rfloor,\qquad
 H=\lfloor Y/(3E)\rfloor.
\]
All but \(o(X/\log X)\) primes \(p\in[X,2X]\) have the following simultaneous property. At each center \(\lfloor ap/e\rfloor\) for a reduced fraction \(0<a/e<1\), \(e\le E\), and also at \(0,p-1\), take the radius-\(H\) window clipped to \([0,p-1]\). For every integer subinterval \(I\) in a window with \(|I|\ge H/z\), for **every** nonzero constant residue \(c\bmod p\), and for each \(P\in\mathcal P\), both counts
\[
 \#\{n\in I:p\mid n!+c\ \text{or}\ p\mid n!-c\},
 \qquad
 \#\{n\in I:p\mid n!+P(n)\ \text{or}\ p\mid n!-P(n)\}
\]
are at most \(O_{\mathcal P}(z\exp(-2z^{1/3}))|I|\). In particular the excluded fraction tends to one uniformly, with window radius \(H=(\log X)^{1-o(1)}\). The same conclusion holds for prime-square divisibility simply by containment.

Sections 4–5 give wider windows by counting individual collisions; §6 proves a nearly uniform color histogram for arbitrary subpolynomial radii on a density-one set of all primes, rather than on a prescribed split class. Section 7 uses quantitative coverage by split orders to exclude all prime owners in the stated superlogarithmic corridors on a density-one set of physical factorial rows. The density-one assertion differs from the [exact-radix construction](factorial-exact-radix-residue-corridors.md), which has a sharper pointwise discrepancy on specially selected primes and also treats a much larger individual moving denominator. Here no particular character phase is prescribed.

## 1. Finite menus of local ratio vectors

For any center write \(r=ap-e\lfloor ap/e\rfloor\), so the step at offset \(i\) is \((ei-r)/e\bmod p\). For interior centers \(1\le r<e\) and \((r,e)=1\). Split each window at its center into two halves, so the step numerators between any two rows in a single half have the same sign. Their absolute values, in forward or reverse order, are terms of a positive arithmetic progression of common difference \(e\), each coprime to \(e\). At lower endpoint use ordinary steps \(i\), and at the upper endpoint use \(\chi((p-1-i)!)=\chi(i!)^{-1}\) for any odd-order character, by Wilson. An endpoint polynomial target is correspondingly \(P(i)\) or \(P(-1-i)\).

Take a rational prime set \(\mathcal S\) containing the primes up to \(Y\) and the prime factors of all nonzero cleared polynomial numerators
\[
                e^{\deg P}P(i-r/e)
\]
for \(e\le E\), reduced residues \(r\) as above, \(|i|\le H\) and fixed \(P\) in the list. Include the endpoint polynomial values just described. All step factors belong to \(\mathcal S\), since \(|ei-r|\le E(H+1)\le Y\). The total logarithmic norm of this menu satisfies
\[
              \sum_{q\in\mathcal S}\log q
              =O_{\mathcal P}(Y+E^2H\log(2Y)).
 \tag{1}
\]
Each numerator has size \(O_{\mathcal P}(Y^{\deg P})\), hence is a unit modulo \(p\) unless it is zero as an integer. That case cannot give a hit and can be discarded. There are only \(O_{\mathcal P}(E^2)\) tests, one per sign-side, reduced \((e,r)\) and target polynomial, including the test without a polynomial for all constant targets.

Fix an odd prime \(\ell\) with \(\exp(8z^{1/3})\le\ell\le U\). Encode a rational ratio by its prime-valuation vector in \(\mathbb F_\ell^{\mathcal S}\); a sign is irrelevant to an odd-order character. In each test form the row vectors by cumulatively adding the step vectors from a reference row, and subtracting the polynomial-target vector when one is present. At the reflected endpoint use the negative cumulative step vector. The reference row brings an unknown additive color constant which does not affect a largest color class.

Any pair of vectors at a gap \(h\ge z^2\) is distinct. Indeed the progression of the absolute step numerators has at least \(\pi(h)\) distinct prime divisors by [Shorey–Tijdeman's distinct-factor bound](https://pub.math.leidenuniv.nl/~tijdemanr/shoretij.pdf), §2.2, for primitive arithmetic progressions; when \(e=1\), every prime at most \(h\) occurs in the interval of \(h\) consecutive integers. Thus there are \(\gg h/\log h\) candidate prime divisors \(q>h/2\). None divides \(e\); each divides at most two numerator terms because the offsets run through only \(h\) positions modulo \(q\). The valuation is positive and at most \(2\log Y/\log 2<\ell\). At most \(O_{\mathcal P}(\log Y)=O_{\mathcal P}(z)\) primes divide the two polynomial numerators at the boundary rows, so one may choose a \(q\) unaffected by subtraction of the target vectors. Reversing the progression only reverses a sign in the vector difference. For the constant case there are no target numerators to discard.

## 2. Most character vectors give uniformly small color classes

For a uniform random \(w\in\mathbb F_\ell^{\mathcal S}\), the color of a vector \(v\) is \(w\cdot v\). Distinct vectors have the same color with probability exactly \(1/\ell\). If \(N_a\) counts the number of rows of color \(a\), then in any one test
\[
  \mathbb E_w\sum_{a\in\mathbb F_\ell}N_a^2
        \ll H^2/\ell+Hz^2.
\]
The second term covers all short-gap pairs and the diagonal. Since \(H\gg Uz^2\), Markov's inequality bounds the failure of \(\sum_aN_a^2\le H^2/\sqrt\ell\) by \(O(\ell^{-1/2})\). Across the whole finite menu the bad fraction is \(O_{\mathcal P}(E^2/\sqrt\ell)\). Its defining condition is unchanged by multiplying \(w\) by a nonzero scalar. On good vectors every color class has size at most \(H/\ell^{1/4}\). In any smaller subinterval the count is still bounded by this whole-side cap.

This calculation is over Kummer coordinates, not an assumption that physical factorial values are independent or uniformly distributed.

## 3. Transfer the character counts to primes

For a fixed \(\ell\) use \(K_\ell=\mathbb Q(\zeta_\ell)\) and \(M_\ell=K_\ell(q^{1/\ell}:q\in\mathcal S)\). The rational primes in \(\mathcal S\) are independent in the Kummer group by their valuations (the indices in \(K_\ell\) are prime to \(\ell\)). The relative Galois group is \(\mathbb F_\ell^{\mathcal S}\); rational conjugation acts by scalar multiplication. Therefore the bad vector set is a union of full rational conjugacy classes among elements fixing \(K_\ell\). At a prime that splits in \(K_\ell\), the Frobenius coordinates give such an odd-order residue character, with the predicted colors of all prescribed rationals.

The conductor proof is as in the [exact-radix note](factorial-exact-radix-residue-corridors.md). The log of the maximum relative conductor is \(O(\ell\sum_{q\in\mathcal S}\log q+\ell\log\ell)\) by tame support and the principal unit calculation at \(\ell\). In the present parameters, (1) gives \(O_{\mathcal P}(L/z^2)\) for the full log parameter in [Thorner–Zaman, Theorem 1.4](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-p.pdf). The base degree is at most \(U=L^{o(1)}\). Both displayed errors in that theorem tend uniformly to zero. The only possible real exceptional relative character is trivial (the Kummer group has odd order); the only nontrivial real Dirichlet factor of \(\zeta_{K_\ell}\) has conductor \(\ell\le L^{o(1)}\). Siegel's theorem with a fixed exponent ensures the real-zero term is uniformly negligible. Subtract the endpoint Chebotarev formulas. Since each is relative to the class fraction, summing over arbitrarily many classes in this finite extension does not multiply the relative error. The number of bad split primes at order \(\ell\) is thus
\[
 \ll_{\mathcal P}\frac X{\log X}\frac{E^2}{(\ell-1)\sqrt\ell}.
\]
All radicands are \(O_{\mathcal P}(Y^d)\) for fixed \(d\) (enlarge \(d\) to at least one), so no ramified prime in \([X,2X]\) has been overlooked. Summing over \(\ell\) bounds the number of primes with **any** bad split order by \(O_{\mathcal P}((X/\log X)\exp(-2z^{1/3}))\).

Finally almost every prime in the dyad has at least one split order \(\ell\) in the stated range. For a uniform prime \(p\) in the dyad count such orders with \(p\equiv1\bmod\ell\). Its mean is \(\mu+o(1)\), where
\[
 \mu=\sum_{\exp(8z^{1/3})\le\ell\le U\atop\ell\ \mathrm{prime}}
                       \frac1{\ell-1}\sim\tfrac13\log z\to\infty.
\]
The second moment, using the class 1 modulo \(\ell\ell'\) for distinct orders, gives variance \(O(\mu)\). The prime number theorem in progressions in the Siegel–Walfisz range applies uniformly: all those moduli, and the number of pairs of orders, are \(L^{o(1)}\), so its power-of-\(L\) errors sum to \(o(1)\) after normalization. Chebyshev makes the primes with no split order a fraction \(O(1/\mu)\). Off these exceptions and the bad split primes, take any available good order. A hit to \(\pm c\) forces the same character color, while a hit to \(\pm P(n)\) forces the corresponding quotient color. Use both half-window bounds and \(|I|\ge H/z\) to obtain the theorem.

The proof controls almost all primes, but only rows in the stated narrow windows for each prime. It leaves unrestricted singleton square witnesses to a fixed shifted factorial open.

## 4. A sharper radius by counting each collision separately

The preceding theorem also has a formulation that trades the number of rational centers against the radius. In particular, with \(w=\log z\), take
\[
 E=\lfloor\exp(w^{1/3})\rfloor,\quad
 V=\exp(8w^{1/3}),\quad U=\exp(w^{2/3}),\quad
 Y=\lfloor b_{\mathcal P}L/U\rfloor,\quad H=\lfloor Y/(3E)\rfloor.
\]
Then on a density-one set of primes, the same conclusions hold for this \(E,H\), for every subinterval of size \(|I|\ge H/w\), with hit fraction \(O_{\mathcal P}(w\exp(-2w^{1/3}))\). This gives \(H=\log X/(\log\log X)^{o(1)}\), also for the polynomial targets. These parameters give fewer simultaneous centers but a larger radius than in the first statement.

The proof needs no joint Frobenius approximation for all the polynomial values. In a same-side pair of rows at distance \(h\ge Y^{2/3}\), the product of the positive step numerators has \(\gg h/\log h\) distinct prime factors **exceeding** \(h\). For common difference at least two, use \(\omega(\Delta)\ge\pi(2h)-1\) outside the single small exception in [Laishram–Shorey, Corollary 1](https://www.isid.ac.in/~shanta/PAPERS/IndagNoAP.pdf), and subtract \(\pi(h)\). For consecutive integers with first term exceeding \(h\), use [Laishram–Shorey, Corollary 1](https://www.impan.pl/shop/publication/transaction/download/product/83314), which gives \(\omega(\Delta)\ge\min(\pi(h)+\lfloor3\pi(h)/4\rfloor-1,\pi(2h)-1)\) for large \(h\) in that range. Each prime exceeding \(h\) divides at most one term and, since its square exceeds \(Y\), has valuation exactly one. If the first consecutive term is at most \(h\) and the last is \(m\), use instead the primes in \((3m/4,m]\): they all belong to the interval, each divides just one term, and every square exceeds \(Y\) since \(m\ge h\ge Y^{2/3}\). The prime number theorem supplies \(\gg h/\log h\) of them. Choose one not dividing either cleared polynomial numerator at the two ends, which together have \(O_{\mathcal P}(\log Y)\) distinct prime divisors. As before it does not divide \(e\). Consequently the rational ratio \(A\) for the two row colors has valuation \(\pm1\) at that prime. This applies to the upper endpoint using Wilson's inversion; the polynomial endpoint factors can enter with either sign without changing the argument.

For each fixed pair, only use \(\mathbb Q(\zeta_\ell,A^{1/\ell})\), \(V\le\ell\le U\) prime. It has degree \(\ell(\ell-1)\) by this valuation. If the prime splits in \(\mathbb Q(\zeta_\ell)\), equality of the colors is exactly the condition that \(A\) is an \(\ell\)-th power modulo that prime, i.e. that it splits completely in the extension. All step and denominator prime factors of \(A\) are at most \(Y\); any other factors are from the two cleared polynomial values and have total log size \(O_{\mathcal P}(\log Y)\). The log conductor in Theorem 1.4 is at most \(O_{\mathcal P}(\ell Y+\ell\log\ell)\). With \(b_{\mathcal P}\) sufficiently small this gives the uniform bound
\[
  O_{\mathcal P}\left(\frac{X}{\ell(\ell-1)\log X}\right)
\]
for the pair's completely split primes in the dyad, using the upper bound at \(2X\). No exceptional-zero lower bound is needed for this upper count. It holds even when the tested \((e,r)\) is not the center realized by that prime; discarding such unused incidences can only help.

Use these bounds to sum the collisions over split primes for a fixed half-window test. Dividing by the number of split primes from the ordinary prime number theorem in progressions, the mean collision count is \(O_{\mathcal P}(H^2/\ell+HY^{2/3})\), since there are \(O(HY^{2/3})\) short pairs. Here \(H\gg U Y^{2/3}\), so Markov at \(H^2/\sqrt\ell\) gives the same failure fraction \(O_{\mathcal P}(1/\sqrt\ell)\) per test. Sum the \(O_{\mathcal P}(E^2)\) tests and then the orders as before; the number of bad split primes is \(o(X/\log X)\) since \(E^2/\sqrt V\to0\). The split-order coverage calculation now has mean \(\log\log U-\log\log V+o(1)\sim\tfrac13\log w\) and still uses only Siegel–Walfisz moduli. This proves the claimed scale.

## 5. Density-one exclusion in much wider windows

A block average of pairwise collisions permits a radius far larger than any fixed power of \(\log X\). Fix \(0<\sigma<\tau<1\) and choose
\[
 E=\lfloor\exp(z^\sigma)\rfloor,\quad
 W=\lfloor\exp(\exp(z^\sigma))\rfloor,\quad
 V=\exp(8z^\sigma),\quad U=\exp(z^\tau).
\]
For almost every prime in the dyad, at all the same rational centers with denominators at most \(E\), and at both endpoints, the radius can be taken to be \(W\). For every subinterval \(I\) of length at least \(W/z\), the constant- and polynomial-target hit counts are \(O_{\mathcal P}(z\exp(-2z^\sigma))|I|\). This is a large-subinterval statement: it does not assert the same relative bound on short intervals within this larger window.

To prove it, partition each half-window of length at most \(W+1\) into consecutive blocks of length
\[
 D=\left\lfloor\frac{b_{\mathcal P}L}{U\log(2EW)}\right\rfloor
]
with a possible shorter last block. Here \(\log D\sim z\). Fix \(V\le\ell\le U\) prime. In a pair within one block with gap \(h\ge\sqrt D\), apply the basic distinct-prime-factor estimate from §1 to the absolute step numerators. Among their \(\gg h/\log h\) prime factors greater than \(h/2\), pick one not dividing either boundary polynomial numerator; the latter exclude only \(O_{\mathcal P}(\log(2EW))\) primes, whereas \(h/\log h\gg\sqrt D/\log D\). The chosen prime occurs in at most two terms (and not in the denominator \(e\)), with positive total valuation
\[
 O\bigl(\log(2EW)/\log h\bigr)
             \ll \exp(z^\sigma)/z < \ell.
\]
Thus the rational color ratio is not an \(\ell\)-th power. Its support has total log size \(O_{\mathcal P}((h+1)\log(2EW))\) by multiplying the step numerators and denominators and the two boundary polynomial values, without assuming smoothness. The one-ratio field from §4 therefore has maximum log conductor \(O_{\mathcal P}(\ell(D+1)\log(2EW))\), and the upper Chebotarev bound applies uniformly with the same degree \(\ell(\ell-1)\). No radicand prime reaches \(X\), since the polynomial degrees are fixed and \(\log(EW)=L^{o(1)}\).

In a given half-window test let \(Z_j\) be the sum of squared color counts in block \(j\), and \(k\) the number of blocks. The expected value, over primes splitting at order \(\ell\) in the dyad, of \(\sum_j Z_j\) is
\[
 O_{\mathcal P}\bigl(k(D^2/\ell+D\sqrt D)\bigr)=O_{\mathcal P}(kD^2/\ell).
\]
This uses the preceding pair estimate for long gaps, and the elementary count of short pairs in each block. We do not require that every block separately meet an upper threshold. Outside a fraction \(O_{\mathcal P}(1/\sqrt\ell)\) of the split primes, Markov gives \(\sum_jZ_j\le kD^2/\sqrt\ell\), so any one color has at most
\[
     \sum_j\sqrt{Z_j}\le\sqrt{k\sum_j Z_j}\le kD/\ell^{1/4}
                   =O(W/\ell^{1/4})
\]
rows in the whole half-window. Relative color shifts between blocks are immaterial. There are again \(O_{\mathcal P}(E^2)\) half-window tests. Summing failures over all split orders costs \(O_{\mathcal P}(E^2/\sqrt V)=o(1)\) of all primes. The split-order coverage mean is \(\sim(\tau-\sigma)\log z\) with the same variance bound, because \(U^2=L^{o(1)}\). Thus almost every prime has a good split order, which gives the claim after combining the two halves and using \(|I|\ge W/z\). The proof still concerns narrow corridors relative to \(p\), not arbitrary factorial indices.

## 6. Nearly uniform colors for arbitrary subpolynomial radii on almost all primes

The [earlier split-prime result](factorial-generic-growing-order-rational-windows.md) already handled arbitrary subpolynomial radius on a density-one subset of primes split at a prescribed order. The following strengthens the prime quantifier to density one among **all rational primes**, keeping the nearly uniform histogram, rather than improving its width for a fixed split class.

Let \(R=R(X)\to\infty\) be any integer radius with \(\log R=o(\log X)\), and put
\[
 T=\left\lfloor\min\left(
        \exp((\log(2R))^{1/3}),\ (L/\log(2R))^{1/2},\ L^{1/10}
                      \right)\right\rfloor,qquad E=\lfloor T^{1/10}\rfloor .
\]
There is a density-one set of primes in the dyad such that each has an order \(\ell\) in
\([\exp(\sqrt{\log T}),T^{1/10}]\) with this simultaneous property. For every reduced rational center as before, \(e\le E\), and both endpoints, on every subinterval \(I\) of its radius-\(R\) window with \(|I|\ge RT^{-1/20}\), each order-\(\ell\) character has every color at relative frequency
\[
                         1/\ell+o(1/\ell)
\]
for \(\chi(n!)\), and for \(\chi(n!/P(n))\) for each \(P\in\mathcal P\). For the latter omit the at most \(\deg P\) zero values from the denominator of the frequency. The errors are uniform. Consequently the relative hit counts for every constant target and the fixed polynomial targets are at most \((1+o(1))/\ell\) on such subintervals.

Here are the changes to the block proof. Split into blocks of length \(T\), and use the separator argument from the earlier split-prime note. For completeness, let \(d\) be the maximum degree in the fixed family (including the constant 1), let \(Y_0=T^{d+2}\), and call a step a separator if its numerator has a prime factor \(q>Y_0\) with exponent nonzero modulo \(\ell\). If a positive numerator \(m\le N=O(E(R+1))\) has no such factor, write \(m=u v^\ell\) with \(u\) \(Y_0\)-smooth. For \(s=1-1/(2\log Y_0)\), Rankin's bound gives a count at most
\[
    N^s \zeta(\ell s)\prod_{q\le Y_0}(1-q^{-s})^{-1}
      \ll N^s(\log Y_0)^{O(1)}.
\]
Indeed \(q^{-s}\le e^{1/2}/q\) for these primes, and \(\zeta(\ell s)\) is bounded. Since \(\log N/\log Y_0\gg_{\mathcal P}(\log T)^2\), every half-window has only \(O_A(R T^{-A})\) nonseparator steps, for any fixed \(A\). Each magnitude occurs at most twice and the factor \(N/R=O(E)\) is absorbed by the power saving.

For pairs in one block, a separator prime divides just one step since \(q>Y_0>T\) and \(q\nmid e\). If the step at offset \(t\) has that prime, division by \(e\) modulo it shows that a polynomial numerator at either boundary can cancel the prime only when \(P(i-t)\) or \(P(j-t)\) is zero modulo \(q\) at the relevant boundary. These integers have absolute value \(O_{\mathcal P}(T^d)<Y_0\) and so must be literal zeros. There are at most \(2d\) such separator positions per pair. Hence every pair crossing more than \(2d\) separators has a rational ratio not an \(\ell\)-th power. At the upper endpoint use the reflected polynomial as in §1. Partition a block into segments at separators. Pairs crossing at most \(2d\) separators are bounded by \(O_{\mathcal P}(\sum_j m_j^2)\), where \(m_j\) are the segment lengths, by \(2uv\le u^2+v^2\) applied to neighboring segments. The segment squares sum to at most the block length plus \(T\) times its nonseparator steps. Summed across the window, these exceptional pairs and the diagonal cost only \(O_{\mathcal P}(R)\).

For every other pair use the one-ratio field as in §4. Its full log conductor parameter is \(O_{\mathcal P}(\ell T\log(2ER)+\ell\log\ell)\). Since \(T^2\log(2R)\le L\) and \(\ell\le T^{1/10}\), the two relative errors in Thorner–Zaman are smaller than any fixed inverse power of \(T\). Even with a real zero, the identity-class main term in the dyadic difference is at most the ordinary logarithmic-integral increment divided by the degree; the endpoint errors are bounded by the same scale times an arbitrarily small inverse power of \(T\). Dividing by the ordinary split-prime count, the pair collision probability is at most \(1/\ell+O_A(T^{-A})\) among split primes. As in §4 we count formal rational ratios for each fixed \((e,r)\) across **all** split primes without conditioning on the anchor remainder: the actual row colors for the realized remainder agree with these formal colors up to translation, and a union bound covers the finite menu of remainders.

In a complete or partial block, if \(m\) is the number of nonzero rows and \(N_a\) its color counts, the centered energy is \(\sum_a(N_a-m/\ell)^2=\sum_aN_a^2-m^2/\ell\). By the collision bound, the expected sum of centered energies in a half-window is \(O_{\mathcal P}(R)\) among split primes. Markov gives threshold \(RT^{1/3}\) at failure probability \(O_{\mathcal P}(T^{-1/3})\). There are \(O_{\mathcal P}(E^2)\) tests; summing their failures over all split orders, weighted by the split-prime fraction, costs at most \(O_{\mathcal P}(T^{-2/15}\log\log(2T))=o(1)\) of all primes. For an interval \(I\), Cauchy–Schwarz on its complete blocks bounds the deviation of each color frequency by
\[
 O_{\mathcal P}\left(\sqrt{R/|I|}\,T^{-1/3}+T/|I|\right)=o(1/\ell),
]
where the second term allows the boundary blocks. If the interval crosses the center, sum the two half-window energies before applying Cauchy–Schwarz; this only changes the absolute constants. This gives the stronger histogram for every admissible \(I\). The statistic is unchanged under replacing an order-\(\ell\) character by another.

The mean number of available orders for a prime is now \(\tfrac12\log\log T+O(1)\), and again the variance is of the same order by Siegel–Walfisz for pairs of orders. Hence almost every prime has an available good order. As before, this all-prime quantifier is limited to a subpolynomial radius around the listed rational centers. It does not establish eventual behavior at a fixed translate.

## 7. Transfer to physical factorial rows without a split-prime condition

Fix a finite family \(\mathcal P\) of nonzero integer polynomials, including any desired fixed nonzero constant shifts. Let \(L=\log X\), \(z=\log L\), and take \(E\ge2\) and \(R\) in the ranges \(E\le z^A\), \(L/z^A\le R\le Lz^A\) for any fixed \(A>0\). The number of rows \(X\le n\le2X\) with some prime \(p>n\) dividing \(n!\pm P(n)\) for one of these polynomials, and satisfying
\[
 |n-\lfloor ap/e\rfloor|\le R
 \quad\text{for some reduced }0<a/e<1,\quad e\le E,
 \tag{3}
\]
or within \(R\) of \(p-1\), is
\[
             O_{\mathcal P,A}\left(
                X\frac{R E^2\log(2E)}{Lz}
                              \right)+o(X).
 \tag{4}
\]
In particular for fixed \(\theta,\delta>0\) with \(\theta+2\delta<1\), on a density-one set of rows there is **no** such prime for radius \((\log n)(\log\log n)^\theta\) and denominators at most \((\log\log n)^\delta\). At radius \(R=bLz/(E^2\log(2E))\), sufficiently small fixed \(b>0\) gives a positive density of rows clear of every listed corridor, for any \(E\) of the stated polylogarithmic size (enlarge the fixed \(A\) for the lower bound on \(R\) if necessary). These are exclusions of actual unpaired prime contacts and therefore of prime-square owners. Unlike the [wider individual split-anchor bounds](factorial-rational-anchor-corridors.md), the statement imposes no splitting condition on the prime being excluded.

### A uniform histogram at every available small odd order

Use blocks of length \(D=\lfloor L^{4/5}\rfloor\) and all odd prime orders \(\ell\le U=L^{2/25}\). The same-side rational calculations of §§1–4 apply on every prime dyad at scale between \(X/2\) and \(O(EX)\), using the same \(L,z,R,E\) at this accuracy. For a pair at distance \(h\ge C\sqrt{ER+1}\) with sufficiently large fixed \(C\), the distinct-factor argument and the consecutive-product repair in §4 give \(\gg h/\log h\) exact-once primes in the product of step numerators. Their squares exceed the maximum step numerator \(E(R+2)\); in the consecutive case with low initial point use primes in the top quarter of the interval as in §4. At most \(O_{\mathcal P}(\log(2ER))\) primes divide the two nonzero boundary polynomial numerators; a remaining prime gives a valuation \(\pm1\) in the ratio. This is nonzero modulo **every** odd prime order, including small ones.

The log conductor parameter of its one-ratio field is \(O_{\mathcal P}(\ell D\log(2ER)+\ell\log\ell)\ll L^{9/10}\), so the uniform relative Chebotarev errors are smaller than any power of \(L^{-1}\). The exceptional term is suppressive for complete splitting as before; subtraction at the two endpoints still gives an upper bound with the ordinary main term and this error. The centered block energy for a given half-window test, summed over blocks, then has mean \(O_{\mathcal P}(R\sqrt{ER+1})\) over primes splitting at any fixed order. The short pairs cost at most this amount and all other pairs admit the \(1/\ell\) main term as in §6. At threshold \(R L^{11/20}\), Markov and the \(O_{\mathcal P}(E^2)\) tests show that the fraction of primes bad at any of their available orders is \(L^{-1/20+o(1)}\), after weighting by the split-prime fractions (whose sum over \(\ell\le U\) is \(O(1+\log z)\)). For a good prime, Cauchy–Schwarz gives a full-window color frequency error
\[
          O_{\mathcal P}\bigl(L^{-1/8}+D/R\bigr)=o(1/U).
\]
The complete blocks use the energy bound, and the boundary cost is at most \(O(D/R)\). Thus at every available odd order a good prime has \(O_{\mathcal P}(R/\ell)\) actual hits.

### The reciprocal of the largest available order

For a prime \(p\), let \(M_p\) be the largest odd prime \(\ell\le U\) with \(p\equiv1\bmod\ell\), or 1 if none exists. Uniformly over the dyads in question, among the primes of the dyad,
\[
     \Pr(M_p\le t)\ll \frac{\log(2t)}{\log U}
       \quad(1\le t\le U),\qquad
     \mathbb E(1/M_p)\ll1/z.
 \tag{5}
\]
Here is an upper sieve proof with no exceptional-conductor omission. Sieve the conditions \(p\equiv1\bmod\ell\) for odd primes \(t<\ell\le U\). For squarefree supported products set \(g(d)=1/\varphi(d)\), and let \(h\) be multiplicative on that support with \(h(\ell)=g(\ell)/(1-g(\ell))\). Choose fixed large \(B\) and support \(S=U^B\). The upper Selberg weights, supported on \(d\le S\) with \(\lambda_1=1\), majorize the sifted indicator by \((\sum_{d\mid p-1}\lambda_d)^2\). Their quadratic main term is minimized at \(1/G(S)\), \(G(S)=\sum_{d\le S}h(d)\) over the squarefree support. To see both this and the bound on the weights, put \(y_r=\sum_{r\mid d}\lambda_d g(d)\). The quadratic form is \(\sum_r y_r^2/h(r)\) by expanding \(1/g(\gcd(d,d'))\), and the constraint is \(\sum_r\mu(r)y_r=1\). Take \(y_r=\mu(r)h(r)/G(S)\). Inverting gives
\[
 \lambda_d=\frac{\mu(d)h(d)}{g(d)G(S)}\!
               \sum_{m\le S/d,\,(m,d)=1}h(m).
\]
For each such \(m\) all products \(m d'\), \(d'\mid d\), occur in \(G(S)\); their summed weight is \(h(m)h(d)/g(d)\). Thus \(|\lambda_d|\le1\). Moduli in the expanded square are at most \(S^2=L^{O(1)}\), so Siegel–Walfisz controls the combined errors.

The full product \(\prod_{t<\ell\le U}(1+h(\ell))\), with odd primes only, normalizes an independent random squarefree product whose inclusion probability at \(\ell\) is \(g(\ell)\). Its expected log is \(\sum g(\ell)\log\ell\ll\log U\). By Markov a fixed positive fraction of its weight is in \(G(S)\) if \(B\) is large. Therefore the sieve bound is \(O(\prod_{t<\ell\le U}(1-g(\ell)))\), giving the first inequality in (5) by prime Mertens. Integrating \(\Pr(M_p\le t)/t^2\) over \([1,\infty)\), using the trivial bound one past \(U\), gives the second.

### From primes back to rows

At a good prime choose its largest odd order if available, and use the trivial bound \(O(R)\) if \(M_p=1\). Including bad primes, the average number of contacts for any one center in the dyad is therefore \(O_{\mathcal P,A}(R/z)+O(R L^{-1/20+o(1)})\) by (5). For a fixed reduced \((a,e)\) with \(n\in[X,2X]\) and (3), the possible primes lie in a bounded number of dyads of scale \(Xe/a\), with \(O(Xe/(aL))\) primes altogether. These scales have \(\log(Xe/a)=L+O(\log E)\); all bounds used above are uniform there. Summing the resulting contact bound over centers uses
\[
           \sum_{e\le E}\sum_{1\le a<e}e/a
                                  =O(E^2\log(2E)).
\]
The upper endpoint corridor is handled separately with scale \(X\). The \(L^{-1/20+o(1)}\) error is negligible in the stated ranges and we obtain (4). Dyadic summation gives the natural-density consequence. This is still a statement about a specified range of possible prime-square witnesses, not an unrestricted fixed-shift case.
