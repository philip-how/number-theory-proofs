# Simultaneous factorial residue tests in polynomial-width rational windows

*AI-assisted partial proof, 19 December 2026. This controls a character test for one prime at a time, not the unrestricted squarefreeness of fixed shifted factorials.*

Fix \(0<\alpha<1\), an odd prime \(\ell\), and a nonzero polynomial \(C\in\mathbb Z[T]\). Set \(H=\lfloor X^\alpha\rfloor\), \(R=\lfloor(\log X)^{1/1024}\rfloor\), and \(E=\lfloor\exp(R)\rfloor\). Then, for all but \(o(X/\log X)\) primes \(p\in[X,2X]\) with \(p\equiv1\bmod\ell\), the following holds simultaneously. At each reduced anchor \(\lfloor ap/e\rfloor\), \(0<a/e<1,\ e\le E\), and at the initial and terminal endpoints, take its radius-\(H\) window in \([0,p-1]\). In every subinterval \(I\) of length at least \(H/(\log X)^{1/8}\), the values
\[
                  \chi\bigl(n!/C(n)\bigr)
\]
are asymptotically uniform on the \(\ell\)th roots of unity, for every order-\(\ell\) character on the prime. Values with \(C(n)\equiv0\bmod p\) can be omitted. In particular \(1-1/\ell-o(1)\) of offsets in all these subintervals fail the character test for both signs \(p\mid n!\pm C(n)\).

As a corollary, for each fixed \(\epsilon>0\), all but at most \((\epsilon+o(1))X/\log X\) primes in the dyad admit a single character of odd prime order above \(1/\epsilon\) on which the same conclusion holds at **every** such rational window, with rejection at least \(1-\epsilon-o(1)\). Indeed choose a finite set of primes \(\ell>1/\epsilon\) so that \(\prod_\ell (1-1/(\ell-1))<\epsilon\), and apply the fixed-order conclusion for all of them. The prime number theorem on the corresponding fixed moduli counts the complement. A qualitative diagonal version then gives a growing order and near-total rejection on a relative density-one set of primes. No effective growth rate of the order in this polynomial-width corollary is claimed.

The advance over the [fixed-anchor result](factorial-character-distribution-over-primes.md) is a simultaneous explicit growing range of denominators and moving subintervals at polynomial widths. The [subpolynomial proof with a quantitative growing order](factorial-generic-growing-order-rational-windows.md) is separate.

## 1. Sparse nonseparator steps and classes of moment ratios

Let \(K=\mathbb Q(\zeta_\ell)\). For each anchor of denominator \(e\), condition on a compatible rational residue class modulo \(\ell e\). This fixes \(r=ap\bmod e\), and its step numerator at offset \(i\) is \(ei-r\). At the endpoints use \((e,r)=(1,0)\) and \((1,1)\), respectively, with one-sided offsets of valid factorials. All step numerators used are nonzero. On the whole window \(n=m+i<p\) uniformly, since \(H=X^\alpha\ll X/E\) at the interior anchors.

Put \(W=\lfloor(\log X)^{1/4}\rfloor\) and \(Y_0=\exp((\log X)^{3/4})\). The parameter \(R\) is the half-order of the moment. As in the [subpolynomial proof](factorial-generic-growing-order-rational-windows.md#1-rare-steps-without-a-large-prime-of-nonzero-exponent), call a step a separator if a prime \(q>Y_0\) occurs in \(ei-r\) with exponent nonzero modulo \(\ell\). The number of nonseparator steps in each window is \(O(H\exp(-c(\log X)^{1/4}))\) for an absolute \(c>0\). Indeed an exceptional absolute numerator has form \(u v^\ell\) with \(u\) \(Y_0\)-smooth. Rankin's bound with \(s=1-1/(2\log Y_0)\), summed over \(v\), bounds their number up to \(O(E(H+1))\) by
\[
 O(H E(\log Y_0)^{O(1)}\exp(-c(\log X)^\sigma)),
\]
and each magnitude occurs at most twice. Split the window into blocks of length at most \(W\). Call a block good if it has only separator steps and contains no literal zero of \(C(i-r/e)\); removing other blocks at the trivial moment cost is negligible, since their number is \(O(H\exp(-c(\log X)^{1/4})+\deg C)\) and \(W^{O(R)}=\exp(o((\log X)^{1/4}))\).

For the \(2R\)-th moment of a block sum, a tuple has \(R\) plus offsets and \(R\) minus offsets. Its rational ratio \(U\) is the signed product of the corresponding \(n!/C(n)\) expressions with the common factorial at the start of the block cancelled, all remaining steps replaced by \((ei-r)/e\), and each polynomial evaluated at \(i-r/e\). It has log height \(O_C(RW\log X)\). Each prime \(q>Y_0\) divides at most one step numerator in a block. Suppose no such prime occurs in \(U\) with exponent nonzero modulo \(\ell\). For each separator step choose one witnessing \(q>Y_0\). This \(q\) cannot be cancelled by an endpoint polynomial value unless it divides \(C(i-t)\), where \(t\) is the step and \(i\) one of the \(2R\) offsets. Because \(|i-t|\le W\), that integer value has absolute value below \(Y_0\); it must therefore be an exact zero. There are at most \(K_0=2R\deg C\) steps where this can happen. At every other step the difference of the numbers of plus and minus offsets on or after the step must vanish modulo \(\ell\).

Sort the distinct offsets into clusters, breaking at gaps larger than \(K_0+1\). Each gap between clusters contains an unspoiled step and the running difference is zero modulo \(\ell\) there. Therefore each cluster contains **at least two occurrences**, counting multiplicity: a single sign would give nonzero imbalance modulo \(\ell\). There are at most \(R\) clusters, each of diameter at most \((2R-1)(K_0+1)\). Choosing their minimum offsets and the patterns within them gives at most \(W^R\exp(O_C(R\log(R+2)))\le W^{9R/8}\) such tuples in a good block for sufficiently large \(X\). For instance assign each labelled occurrence a cluster index in \(\{1,\ldots,R\}\), and a relative position in an interval of length \(O_C(R^2)\). This argument requires no inequality between \(R\) and \(\ell\).

For tuples with a new prime of exponent nonzero modulo \(\ell\), fix the relative offset pattern (there are at most \((2W)^{2R}\) patterns independently of the absolute initial offset \(i\)). Each rational \(\ell\)-power class of \(U(i)\) which has such a witnessing prime can occur for at most
\[
                        O_C(RW(H/Y_0+1))
 \tag{4}
\]
values of \(i\) in the whole window. Choose a witnessing \(q>Y_0\) from one occurrence. Every occurrence of the class must have the same nonzero residue class of exponent at \(q\), so \(q\) divides a numerator or denominator factor in its rational formula. For the fixed relative pattern these are linear step polynomials or shifted copies of \(C\), with \(O_{C,R}(W)\) roots in total modulo \(q\), and none identically zero for large \(q\). Counting this many residue classes of \(i\) proves (4).
 
## 2. Remove the few Kummer classes with bad zeros

The Kummer character of an eligible \(U(i)\) on \(K\) is nontrivial, and its conductor has log norm \(O_{\ell,C}(RW\log X)\). The same bound applies after a Dirichlet norm twist modulo \(\ell e\): \(\log e\le R\), and a fixed degree norm twist costs only \(O_\ell(R)\) in log conductor. Apply [Chen An's log-free zero-density theorem](https://arxiv.org/abs/2004.14410), Theorem 1.1, to all finite-order Hecke characters of this fixed field with the stated conductor bound. These are degree-one characters with the required archimedean parameter bound. With height \(T=X^{10}\), choose
\[
               \Delta=c_{\ell,C}\frac{\log Y_0}{RW\log X}
\]
with \(c_{\ell,C}\) sufficiently small. The number of primitive characters in this family having a zero with real part greater than \(1-\Delta\) and height at most \(T\) is \(O_{\ell,C}(Y_0^{1/4})\). Including their possible imprimitive forms is unnecessary, since good and bad are decided by the primitive part.

Each bad primitive character, even allowing all the Dirichlet norm twists, arises from at most one rational Kummer class. If two rational Kummer characters differ by a norm twist, that quotient is invariant under the Galois group of \(K/\mathbb Q\); conjugation also raises it to each unit power modulo \(\ell\). Since \(\ell\) is odd, invariance forces it to be trivial. Rational Kummer classes inject into those of \(K\), by \(\gcd(\ell,[K:\mathbb Q])=1\). This reasoning also shows a nontrivial rational class cannot become principal after a norm twist. Combining the bad-character count with (4), summing over the relative patterns, discards only \(O_{\ell,C}(RW(2W)^{2R}(H/Y_0+1)Y_0^{1/4})=O(H\exp(-c'(\log X)^{3/4}))\) tuples. Every remaining tuple with a new prime of nonzero exponent has good prime correlations for *every* twist.

Here are the analytic details of that correlation. Use a fixed nonnegative smooth weight on prime norms, supported in \([X/2,3X]\) and majorizing one on \([X,2X]\), with the von Mangoldt weight. A good nonprincipal twisted character gives weighted prime sum
\[
              \ll_{\ell,C} X^{1-\Delta}(\log X)^{O_{\ell,C}(1)} .
 \tag{3}
\]
This follows from the smoothed explicit formula: below height \(T\) all zeros have real part at most \(1-\Delta\), and the smooth Mellin transform decays faster than any power; the elementary zero count per unit height is logarithmic in conductor and height at fixed degree. Higher-degree prime ideals and proper prime powers are negligible, \(O_\ell(X^{1/2}(\log X)^2)\). Projection onto a rational residue class averages Dirichlet norm twists, with no extra factor for the numerator. The weighted prime mass of that class on \([X,2X]\) is at least \(X\exp(-O_\ell(R+\log\log X))\), by [Thorner–Zaman](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-p.pdf) for the cyclotomic field and the effective real exceptional zero bound in a quadratic subfield, as in the [subpolynomial proof](factorial-subpolynomial-growing-order-residue-tests.md#1-uniform-conditional-frobenius-estimates). Its smooth mass on \([X/2,3X]\) is at most a fixed multiple of the sharp dyadic mass: compare the dyadic increments of \(\operatorname{Li}(x)\) and, in the suppressing case, \(\operatorname{Li}(x)-\operatorname{Li}(x^\beta)\). The exceptional sign is fixed for the given class. All these statements are uniform since \(\log e\le R=o(\log X)\). Now \(\Delta\log X\gg_{\ell,C}(\log X)^{1/2}/R\), which dominates \(R\log W\); the relative error in (3) is negligible even after summing the higher-moment tuples.

## 3. Sum moments over blocks, then anchors

When the factorial character inputs have zero polynomial denominators modulo \(p\), assign the character value zero. In expanding a block moment, the equality with the character of the rational tuple ratio holds away from prime divisors of the step and endpoint factors. Each fixed tuple has only \(O_C(RW)\) such rational prime divisors of size \(X\) by log height, so replacing by the corresponding unramified prime-ideal character changes its conditional average negligibly, even after summing the tuples. Actual omitted offsets number at most \(\deg C\) for each prime.

Over all good blocks, the tuples with no new prime of nonzero exponent contribute \(O(H W^{9R/8-1})\), by the cluster count. All the other tuples give negligible total contribution by (3) and the bad-class bound. The discarded blocks also give negligible cost even at the trivial \(W^{2R}\) bound. Thus the total mean \(2R\)-th block moment over the window, summed over the \(\ell-1\) characters, is \(O_{\ell,C}(H W^{9R/8-1})\). Positivity permits using the smooth majorant to bound the sharp prime interval, and uniformity permits summation over compatible residue classes.

By Markov the relative proportion of primes on which this total exceeds \(H W^{3R/2-1}\) is \(O_{\ell,C}(W^{-3R/8})\). Union over \(O(E^2)\) anchors gives \(o(1)\) because \(\log E\le R\). On every remaining prime and for each mode, Hölder over complete blocks in \(I\) gives
\[
 \frac{1}{|I|}\left|\sum_{n\in I}\chi(n!/C(n))\right|
    \ll \left(\frac{H}{|I|}\right)^{1/(2R)} W^{-1/4}
                       +\frac{W}{|I|}.
\]
This tends to zero uniformly when \(|I|\ge HW^{-1/2}\), which is the stated \((\log X)^{-1/8}\) fraction. Fourier inversion at the fixed order proves the claim. This still does not control prime-square lifts at the remaining offsets.
