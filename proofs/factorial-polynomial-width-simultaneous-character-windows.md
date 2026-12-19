# Simultaneous factorial residue tests in polynomial-width rational windows

*AI-assisted partial proof, 19 December 2026. This controls a character test for one prime at a time, not the unrestricted squarefreeness of fixed shifted factorials.*

Fix \(0<\alpha<1\), \(0<A<1/3\), an odd prime \(\ell\), and a nonzero polynomial \(C\in\mathbb Z[T]\). Set \(H=\lfloor X^\alpha\rfloor\) and \(E=\lfloor(\log X)^A\rfloor\). There is \(c_A>0\) such that, for all but \(o(X/\log X)\) primes \(p\in[X,2X]\) with \(p\equiv1\bmod\ell\), the following holds simultaneously. At each reduced anchor \(\lfloor ap/e\rfloor\), \(0<a/e<1,\ e\le E\), and at the initial and terminal endpoints, take its radius-\(H\) window in \([0,p-1]\). In every subinterval \(I\) of length at least \(H/(\log X)^{c_A}\), the values
\[
                  \chi\bigl(n!/C(n)\bigr)
\]
are asymptotically uniform on the \(\ell\)th roots of unity, for every order-\(\ell\) character on the prime. Values with \(C(n)\equiv0\bmod p\) can be omitted. In particular \(1-1/\ell-o(1)\) of offsets in all these subintervals fail the character test for both signs \(p\mid n!\pm C(n)\).

As a corollary, for each fixed \(\epsilon>0\), all but at most \((\epsilon+o(1))X/\log X\) primes in the dyad admit a single character of odd prime order above \(1/\epsilon\) on which the same conclusion holds at **every** such rational window, with rejection at least \(1-\epsilon-o(1)\). Indeed choose a finite set of primes \(\ell>1/\epsilon\) so that \(\prod_\ell (1-1/(\ell-1))<\epsilon\), and apply the fixed-order conclusion for all of them. The prime number theorem on the corresponding fixed moduli counts the complement. A qualitative diagonal version then gives a growing order and near-total rejection on a relative density-one set of primes. No effective growth rate of the order in this polynomial-width corollary is claimed.

The advance over the [fixed-anchor result](factorial-character-distribution-over-primes.md) is a simultaneous explicit growing range of denominators and moving subintervals at polynomial widths. The [subpolynomial proof with a quantitative growing order](factorial-generic-growing-order-rational-windows.md) is separate.

## 1. Sparse nonseparator steps and sparse classes of ratios

Let \(K=\mathbb Q(\zeta_\ell)\), \(M=\operatorname{lcm}(1,\ldots,E)\). Condition on a compatible rational residue class modulo \(\ell M\). For a given anchor this fixes \(r=ap\bmod e\), and the step numerator at offset \(i\) is \(ei-r\). The endpoint steps use the same formula with the relevant one-sided offsets. For two offsets \(i<i+h\) in a block, use the rational ratio
\[
 U_h(i)=\prod_{i<t\le i+h}(t-r/e)
                       \frac{C(i-r/e)}{C(i+h-r/e)}.
 \tag{1}
\]
It is the ratio of the two factorial character inputs modulo \(p\). Remove literal zero polynomial values, at most a fixed number per anchor; any other numerator or denominator polynomial evaluation is nonzero modulo \(p\) for large \(X\) unless an ordinary prime factor of size \(p\) occurs. The latter is possible for polynomial values of degree exceeding \(1/\alpha\). This causes at most \(\deg C\) removed offsets for each \(p\), and is handled in the averaging below by putting every imprimitive or ramified character value equal to zero. A more precise way to express the same calculation is to take the product of the character value at \(i+h\) with the conjugate of the value at \(i\), where a zero polynomial value is assigned zero. Away from primes dividing the rational numerator or denominator of (1) this is its character. For each fixed pair there are \(O_C(h+1)\) rational prime divisors of size \(X\) in these factors, by log height, so this replacement changes conditional correlations negligibly. The same statement applies to the finitely many conductors used below.

Choose fixed numbers \(b,\sigma>0\) with \(2A<b<1-A-\sigma\), and put
\[
 W=\lfloor(\log X)^b\rfloor,\qquad
 Y_0=\exp\big((\log X)^{1-\sigma}\big).
\]
Split each anchor's offsets into length-\(W\) blocks. As in the [subpolynomial unconditioned proof](factorial-generic-growing-order-rational-windows.md#1-rare-steps-without-a-large-prime-of-nonzero-exponent), a separator is a step with a prime \(q>Y_0\) at exponent nonzero modulo \(\ell\). Here again the number of nonseparators is \(O_B(HW^{-B})\) for every fixed \(B>0\), by Rankin's bound with \(s=1-1/(2\log Y_0)\): the factor \(\exp(-c(\log X)^\sigma)\) beats the polynomial-log scale of \(E\) and \(W\). Each such large prime can divide at most one numerator in a block. At most \(2\deg C\) separators in a pair of offsets can have their witnessing prime divide the endpoint polynomial values: modulo such a prime this means the integer \(C(i-t)\) or \(C(i+h-t)\) vanishes, and its absolute size is \(O_C(W^{\deg C})<Y_0\), so it must be a literal zero. Pairs crossing more than \(2\deg C\) separators consequently have a prime above \(Y_0\) at exponent nonzero modulo \(\ell\) in the rational number (1).

For each fixed gap \(h\le W\), every rational \(\ell\)-power class with such a prime can occur for at most
\[
                            O_C(W(H/Y_0+1))
 \tag{2}
\]
offsets \(i\) in the entire window. Indeed choose one prime \(q>Y_0\) at exponent nonzero modulo \(\ell\) in a representative of the class. At any other occurrence it must divide the numerator or denominator of (1). The polynomial numerator and denominator in the single variable \(i\), after clearing the fixed denominators, have together \(O_C(W)\) roots modulo \(q\) by their degrees, with neither polynomial identically zero modulo this large prime. Count the offset interval in each such class modulo \(q\). This avoids applying the larger sieve with a growing degree.

## 2. Remove the few Kummer classes with bad zeros

The Kummer character of an eligible \(U_h(i)\) on \(K\) is nontrivial, and its conductor has log norm \(O_{\ell,C}(W\log X)\). The same bound applies after a Dirichlet norm twist modulo \(\ell M\): \(\log M=O(E)\), and a fixed degree norm twist costs only \(O_\ell(E)\) in log conductor. Apply [Chen An's log-free zero-density theorem](https://arxiv.org/abs/2004.14410), Theorem 1.1, to all finite-order Hecke characters of this fixed field with the stated conductor bound. These are degree-one characters with the required archimedean parameter bound. With height \(T=X^{10}\), choose
\[
               \Delta=c_{\ell,C}\frac{\log Y_0}{W\log X}
\]
with \(c_{\ell,C}\) sufficiently small. The number of primitive characters in this family having a zero with real part greater than \(1-\Delta\) and height at most \(T\) is \(O_{\ell,C}(Y_0^{1/4})\). Including their possible imprimitive forms is unnecessary, since good and bad are decided by the primitive part.

Each bad primitive character, even allowing all the Dirichlet norm twists, arises from at most one rational Kummer class. If two rational Kummer characters differ by a norm twist, that quotient is invariant under the Galois group of \(K/\mathbb Q\); conjugation also raises it to each unit power modulo \(\ell\). Since \(\ell\) is odd, invariance forces it to be trivial. Rational Kummer classes inject into those of \(K\), by \(\gcd(\ell,[K:\mathbb Q])=1\). This reasoning also shows a nontrivial rational class cannot become principal after a norm twist. Combining the bad-character count with (2), summing over \(h\le W\), discards only
\[
                  O_{\ell,C}(W^2 (H/Y_0+1)Y_0^{1/4})
                        =O_B(HW^{-B})
\]
pairs for any fixed \(B\). All other ratios crossing more than \(2\deg C\) separators have good prime correlations for *every* twist.

Here are the analytic details of that correlation. Use a fixed nonnegative smooth weight on prime norms, supported in \([X/2,3X]\) and majorizing one on \([X,2X]\), with the von Mangoldt weight. A good nonprincipal twisted character gives weighted prime sum
\[
              \ll_{\ell,C} X^{1-\Delta}(\log X)^{O_{\ell,C}(1)} .
 \tag{3}
\]
This follows from the smoothed explicit formula: below height \(T\) all zeros have real part at most \(1-\Delta\), and the smooth Mellin transform decays faster than any power; the elementary zero count per unit height is logarithmic in conductor and height at fixed degree. Higher-degree prime ideals and proper prime powers are negligible, \(O_\ell(X^{1/2}(\log X)^2)\). Projection onto a rational residue class averages Dirichlet norm twists, with no extra factor for the numerator. The weighted prime mass of that class on \([X,2X]\) is at least \(X\exp(-O_\ell(E+\log\log X))\), by [Thorner–Zaman](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-p.pdf) for the cyclotomic field and the effective real exceptional zero bound in a quadratic subfield, as in the [subpolynomial proof](factorial-subpolynomial-growing-order-residue-tests.md#1-uniform-conditional-frobenius-estimates). Its smooth mass on \([X/2,3X]\) is at most a fixed multiple of the sharp dyadic mass: compare the dyadic increments of \(\operatorname{Li}(x)\) and, in the suppressing case, \(\operatorname{Li}(x)-\operatorname{Li}(x^\beta)\). The exceptional sign is fixed for the given class. All these statements are uniform since \(\log M=O(E)=o(\log X)\). Now \(\Delta\log X\gg(\log X)^{1-\sigma-b}\gg E\), so (3) is smaller than any fixed inverse power of \(W\) relative to the class mass.

## 3. Sum energies over blocks, then anchors

Inside each block cut the offsets at separator steps. Pairs crossing at most \(2\deg C\) separators contribute at most a constant times the sum of squared segment lengths, by \(uv\le(u^2+v^2)/2\) for the finitely many adjoining segment gaps. Summed across the window this is \(O_C(H)\), since there are \(O_B(HW^{-B})\) nonseparator steps and each block has size at most \(W\). The bad ratios just disposed of likewise cost \(o(H)\); all good pairs use (3). Removing the primes dividing a numerator or denominator for any one pair of steps costs only \(O_C(W)\) primes, negligible after dividing by the conditional mass, even after summing the \(O(HW)\) pairs relative to the target energy \(O(H)\).

Passing from prime ideals of degree one to split rational primes averages over all their order-\(\ell\) characters. The total mean energy over blocks and all those characters at one anchor is consequently \(O_{\ell,C}(H)\). Positivity lets the smooth prime majorant control the sharp dyadic interval, and uniformity lets us sum over the compatible residue classes. Take \(\theta>0\) with \(2A<b(1-\theta)\) and use Markov with threshold \(HW^{1-\theta}\). Union over \(O(E^2)\) anchors gives an exceptional relative proportion \(O_{\ell,C}(E^2 W^{\theta-1})=o(1)\). For every other prime, every mode, and every \(I\) of length at least \(H W^{-\theta/2}\), Cauchy–Schwarz on complete blocks (and the two partial blocks) gives normalized character sum \(O(W^{-\theta/4}+W/|I|)=o(1)\). Fourier inversion at the fixed order proves the claim with \(c_A=b\theta/2\). This does not control prime-square lifts at the remaining offsets.
