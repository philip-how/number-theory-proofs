# Actual ordinary square exclusions with smooth residual index

*AI-assisted proof note. The result uses the independently checked Dedekind ERH theorem, but no Artin pair-correlation assumption. It excludes genuine square owners only in the specified lifted-period and smooth-index ranges.*

Let \(s\in\{-3,3\}\). At an ordinary prime \(p\nmid6\), put \(d=\operatorname{ord}_p2\) and \(h=(p-1)/d\). Fix \(\beta<1/4\). On a lower relative proportion exceeding \(0.27\%\) of prime exponents \(n\), there is **no** actual square witness \(p^2\mid2^n+3\) with
\[
             pd\le4.6\,n^2,\qquad P^+(h)\le p^\beta .
\]
Here \(P^+(1)=1\). At the cutoff \(4n^2\), the lower proportions exceed \(5.6\%\) for \(2^n+3\) and \(5.1\%\) for \(2^n-3\), separately. Simultaneous avoidance of these branches for both signs at \(n^2/2\) has lower relative proportion above \(8\%\). These are restricted-index versions of the [unrestricted PCC argument](shifted-powers-pcc-lifted-orders.md). A prime with a large factor in its residual index may remain, as may an ordinary prime above the period cutoff or a common-Wieferich prime.

## Local loss and finite index

On actual ordinary support a prime has one square-progression class modulo \(pd\). If \(pd\le\sqrt X\), the relative loss among prime exponents \(n\le X\) is at most \(0.208+o(1)\) for the plus sign \(2^n+3\) or \(0.177+o(1)\) for the minus sign, by the [local union and summable-tail calculation](ordinary-square-sieve-prime-exponents.md) and its [minus-sign version](shifted-powers-pcc-lifted-orders.md). In the plus case use the certified \(5,7\) overlap; in the minus case, equal-order tests and omission of the nonunit \(p=11\) progression. For clarity, first use a finite period collection, with exact prime densities from arithmetic progressions, and then use Brun–Titchmarsh uniformly for the remaining \(pd\le\sqrt X\) with the convergent reciprocal-totient tail. One may take the bound after letting the finite period collection grow.

For \(pd>\sqrt X\), the \(O(1)\) term of the integer row count per prime is dominant. The multiplicity term sums to \(o(X/\log X)\): such primes have \(p>X^{1/4}\), and the two-base rank bound gives
\[
         \sum_{\substack{p\asymp P\\ s\ \mathrm{in}\ \langle2\bmod p\rangle}}
                   \frac1{pd}\ll\frac1{P^{2/3}\log P}.
\]
Indeed for \(d\le P^{2/3}\), dyadic ranks \(d\asymp D\) have \(O(D^{3/2}/\log P)\) primes, by the [two-base product bound](plus-three-high-residual-index-exclusions.md); for larger \(d\), use \(O(P/\log P)\) primes. This estimate does not assume phase equidistribution.

Discard \(n<\eta X\) initially and let \(\eta\downarrow0\) at the end. If \(n\mid d\) at an actual hit with \(pd\le CX^2\), then the order of \(s\) modulo \(p\) divides \(d/n\le\sqrt C/\eta\). This confines \(p\) to finitely many divisors of fixed \(s^i-1\), incompatible with \(n\mid d\) for large \(X\). Thus \(s\) and 2 have the same exact order in this range. For each fixed index \(h\), the candidate Chebotarev density is bounded by the finite inclusion–exclusion number \(\vartheta_h(s)\) from [the earlier exact index tests](shifted-powers-pcc-lifted-orders.md). The bound \(pd\le CX^2\) gives \(p\le\sqrt{Ch}\,X+O(1)\). Consequently the relative \(O(1)\)-term loss over \(h<H\) is at most
\[
                  \sqrt C\sum_{h<H}\sqrt h\,\vartheta_h(s)+o(1).
\]
The certified full sums are \(<0.368\) for \(s=-3\) and \(<0.386\) for \(s=3\). Only the \(h\ge H\) tail for smoothed support needs a new argument.

## Split primes and a divisor of the index

If \(m\mid h\), actual tame support forces complete splitting in
\[
                       K_m=\mathbb Q(\zeta_m,2^{1/m},s^{1/m}).
\]
The Kummer degree is \(\gg m^2\varphi(m)\) and \(\log\operatorname{rd}(K_m)\ll\log(2m)\), as in the [two-base index estimate](plus-three-mixed-index-period-summability.md). Here we require the log-efficient complete-split upper bound
\[
 \#\{p\in[P,2P]:p\text{ splits completely in }K_m\}
       \ll\frac{P}{m^2\varphi(m)\log P}+\sqrt P,
       \qquad m\le P^{O(1)}.                 \tag{1}
\]
To obtain it, take a fixed positive smooth majorant of the norm window and apply the smoothed prime-ideal explicit formula to the Dedekind zeta of \(K_m\). The weighted prime-power sum, before division by the field degree, has main term \(O(P)\) and error \(O(\sqrt P(\log D_{K_m}+[K_m:\mathbb Q]))\), by rapid Mellin decay and the standard zero count on the critical line. A completely split prime supplies \([K_m:\mathbb Q]\) distinct prime ideals of norm \(p\), each of weight \(\gg\log P\); all other terms in the upper bound are nonnegative. Divide by \([K_m:\mathbb Q]\log P\) and use the root-discriminant bound. The asserted zero line is precisely that in the [independently checked Dedekind ERH theorem](https://math.mit.edu/~drew/erh/). No angular or pair-correlation conjecture is used. We use
\(\sum_{m\ge Z}1/(m^2\varphi(m))\ll Z^{-2}\), and its version for prime \(m\ge Z\) with the extra factor \(1/\log(2Z)\).

Ignore first \(p<\epsilon X\), whose integer singleton loss is \(O(\epsilon X/\log X)\), and work on a dyad \(p\asymp P\). The period condition gives \(h\gg_C(P/X)^2\). If \(h\ge Z\) and \(P^+(h)\le O(P^\beta)\), there is a divisor \(m\ge Z\) of one of these forms: a prime at most \(O(P^\beta)\), or \(m=q u\) where \(q<Z\) is prime and \(u<Z\). This follows by taking a prime factor already at least \(Z\), if present, or multiplying prime factors until first passing \(Z\).

- **Low dyads \(\epsilon X\ll P\le X^{1.1}\).** Take \(Z=\max(H^{1/2},c_C(P/X)^{0.6})\) for a suitable fixed positive factor. Sum (1) over all such divisors. The main terms are \(O(P/(Z^2\log X))\), summing geometrically to \(O(X/(H^{1/6}\log X))\). The \(\sqrt P\) errors total at most \(O(\sqrt P (P^\beta+Z^2))\) per dyad, with a fixed power saving in \(X\).
- **Middle dyads \(X^{1.1}<P\le X^{4/3}/(\log X)^4\).** Use \(Z=\sqrt{P/X}\log X\), permitted by the lower bound on \(h\). The main terms through all these dyads cost \(O(X/(\log X)^2)\). For the errors, the prime-factor branch has a fixed power saving for \(\beta<1/4\); the other branch costs geometrically \(O(X/(\log X)^4)\) up to the highest dyad.
- **Boundary dyads \(X^{4/3}/(\log X)^4<P\le X^{4/3}(\log X)^{0.1}\).** Set \(L=\sqrt{P/X}(\log X)^{-0.4}\) and \(Z=\sqrt{P/X}(\log X)^{0.1}\). If there is a prime factor at least \(L\), choose it and sum (1) over primes at least \(L\) with the smooth upper cutoff. The main term is \(O(P/(L^2\log L\log P))=O(X/(\log X)^{1.2})\), and the error has a power saving. Otherwise choose the first divisor \(m=q u\ge Z\) by multiplying primes, now with \(q<L\) and \(u<Z\). There are only \(O(ZL/\log X)\) possibilities; this is the crucial logarithmic saving compared with counting all integers below \(ZL\). The main term is \(O(P/(Z^2\log P))=O(X/(\log X)^{1.2})\), and the error is \(O(\sqrt P ZL/\log X)=O(X/(\log X)^{1.15})\) even at the top. There are only \(O(\log_2 X)\) boundary dyads.
- **Higher dyads.** Now \(d\ll X^2/P\) and the two-base product bound gives \(O((X^2/P)^{3/2}/\log P)\) per dyad. Summing from the endpoint of the boundary region to infinity costs \(o(X/\log X)\).

Thus the large-index singleton loss divided by \(X/\log X\) tends to zero as \(H\to\infty\) and \(\epsilon\downarrow0\); the multiplicity correction was already negligible. Combining the finite-index and local losses yields the displayed proportions, for example \(\sqrt{4.6}\cdot0.368+0.208<0.99728\). The endpoint condition \(P^+(h)\le p^{1/4}/(\log p)^v\) for any fixed \(v>0\) is also covered: use \(\pi(O(P^{1/4}/(\log P)^v))\) for the prime-divisor error and a critical upper limit \(X^{4/3}(\log X)^b\) with \(0<b<\min(0.1,4v/3)\).

## Ordinary higher lifts

For fixed \(E\ge2\), the same method controls actual \(p^{E+1}\mid2^n-s\) on prime rows, with \(U=p^E d\le C n^{E+1}\), provided
\[
                         P^+(h)\le p^\beta,\qquad
             \beta<\frac{3E-1}{2(3E+1)}.
\]
The respective lower proportions are at least \(1-0.208-0.368C^{1/(E+1)}\) and \(1-0.177-0.386C^{1/(E+1)}\) when positive. The lifted-period class is unique modulo \(p^E d\) by ordinariness. The small-period loss is still upper bounded by the square loss; multiplicities at \(U>\sqrt X\) again sum to \(o(X/\log X)\), since \(p>X^{1/(2(E+1))}\) there. For a fixed index the prime upper limit is \((Ch)^{1/(E+1)}X+O(1)\), so the previous \(\sqrt h\)-weighted density sum is still an upper bound. The equal-order argument is unchanged, using \(d\le U^{1/(E+1)}\).

In the tail \(h\gg_C(P/X)^{E+1}\). Above \(P=X^{1+1/(3E)+\delta}\), for sufficiently small fixed \(\delta>0\), use the rank cutoff \(d\ll X^{E+1}/P^E\). Below it choose \(Z=\max(H^{1/2},c_C(P/X)^{0.6})\), and sum (1) with the same greedy maximum \(O(P^\beta+Z^2)\). The main term still sums to \(O(X/(H^{1/6}\log X))\). The prime-factor error has a power saving by the bound on \(\beta\); the other error has a power saving because \(P^{1/2}Z^2\) at \(\delta=0\) is at most \(O_H(X^{1/2+1.7/(3E)})\), which is \(o(X)\) by a power for \(E\ge2\). No boundary dyad argument is needed at these depths. This statement is only for ordinary primes, not for all depths at a common-Wieferich prime.

## Removing the index restriction at higher lift depth

For a prime \(p\nmid6\) now put \(\nu_p=v_p(2^d-1)\), including the case \(\nu_p>1\). For \(E\ge1\), the actual congruence
\[
                           p^{\nu_p+E}\mid2^n-s
\]
has an empty solution set or one class modulo \(U=p^E d\), by LTE. The tame tests and all upper bounds above on candidates and multiplicities apply unchanged. The low-period upper bounds from the ordinary square proof can still be used here. Indeed for \(p\le2^{21}\) the only base-2 Wieferich primes are \(1093,3511\), and neither has \(s^{p-1}\equiv1\bmod p^2\), by the [exact census](plus-three-early-square-census.md). Thus no nonordinary prime in that finite portion can hit the designated depth. Beyond the finite portion, the reciprocal-totient bounds use the class modulo \(p^E d\), not ordinariness. The reduced-class local loss for \(E\ge2\) is even smaller by a factor at most \(5^{1-E}\) if one uses the sum of the individual losses before correcting their overlap. For just positive proportions at \(E\ge3\), the crude summable bound \(\sum_{p\ge5}1/(p^{E-1}(p-1))<0.04\) already suffices.

For every fixed \(E\ge4\), the smooth-index assumption can now be removed altogether. The stated lower proportions for \(U\le Cn^{E+1}\) remain valid. For if \(h\) has a prime divisor exceeding \(p^\beta\), then on a dyad \(p\asymp P\),
\[
                       d\ll\min(CX^{E+1}/P^E,\ P^{1-\beta}).
\]
The elementary two-base count gives the \(3/2\) power of this minimum divided by \(\log P\). Its maximum in \(P\) has power of \(X\) equal to
\[
          \frac{3(E+1)(1-\beta)}{2(E+1-\beta)}.
\]
This is strictly below one whenever \(\beta>(E+1)/(3E+1)\). There is a choice of such \(\beta\) still below the smooth threshold \((3E-1)/(2(3E+1))\) precisely when \(E>3\). Thus the entire nonsmooth tail costs \(o(X/\log X)\) in the stated range, and the smooth proof covers the rest.

At \(E=3\) one can still remove the restriction for a sufficiently small fixed \(C>0\). Use the boundary \(\beta=2/5\), and put \(P_0=C^{1/4}X^{10/9}\). In the smooth branch up to \(P_0\), if a prime factor of \(h\) already reaches \(Z\), sum (1) over actual primes up to \(O(P^{2/5})\) rather than over all integers. The resulting error sums geometrically to \(O(P_0^{9/10}/\log X)=O(C^{9/40}X/\log X)\). If all factors are smaller than \(Z\), the greedy composite bound \(Z^2\) still gives a power saving. Above \(P_0\), the bound using \(CX^4/P^3\) gives total \(O(C^{3/8}X/\log X)\). In the nonsmooth branch balance \(P^{3/5}\) and \(CX^4/P^3\); the total is \(O(C^{1/4}X/\log X)\). All three constants tend to zero with \(C\). The fixed-index loss again costs \(O(C^{1/4})\), and the local loss is bounded strictly away from one, so a positive lower proportion of prime rows survives. This establishes an unrestricted-index result for ordinary fourth powers, and for the corresponding higher lift at a Wieferich prime; it makes no assertion about common-Wieferich squares below the intrinsic lift depth.

In the earlier smooth restriction for any \(E\ge2\), the endpoint \(\beta=(3E-1)/(2(3E+1))\) is allowed with \(P^+(h)\le p^\beta/(\log p)^v\) for any \(v>0\). Here take the terminal rank cutoff \(X^\alpha(\log X)^b\), \(\alpha=1+1/(3E)\), \(0<b<\alpha v\). The prime-divisor errors gain the extra prime-count / logarithm factor; their total is \(O(X(\log X)^{b/\alpha-1-v})=o(X/\log X)\), while the \(Z^2\) errors still save a power. This extension is relevant at depth three, where unrestricted indices remain untreated.

### Explicit higher-depth constants for \(2^n+3\)

For \(s=-3\) the small-period union bound can be taken as \(0.218021/5^{E-1}\) before correcting overlap: a reduced class of period \(p^E d\) has mass \(p^{1-E}/\varphi(pd)\), and no additional nonordinary primes occur in the finite local computation. Refine the fixed-index sum to
\[
                           A_E=\sum_{h\ge1}
                                  h^{1/(E+1)}\vartheta_h(-3).
\]
With the same integer certificate for \(\vartheta_h\) as in the PCC note, the upward-rounded partial sums through \(h=5000\), in units \(10^{-12}\), are:
 
| \(E\) | \(s=-3\) | \(s=3\) |
|---:|---:|---:|
| 1 | 366582840463 | 384763674891 |
| 2 | 338975201945 | 351122728018 |
| 3 | 327775476649 | 336848746628 |
| 4 | 321725458678 | 328956563128 |
| 5 | 317940942471 | 323948667748 |

For reproducibility, write \(\vartheta_h=z_h/(W h^2\varphi(h))\) using the integer numerator and common multiplier \(W\) from the linked formula. Let \(Q=10^{12}\) and \(R=\lceil(hQ^{E+1})^{1/(E+1)}\rceil\), computed by integer root and rounded up. Add \(\lceil z_hR/(W h^2\varphi(h))\rceil\) to the integer sum. For \(t=1/(E+1)\), the remainder is at most \(8\cdot5000^{t-7/4}/(7/4-t)\) from the elementary totient lower bound.

It follows that at depth \(p^{\nu_p+E}\) the plus-shift cutoffs \(U\le C n^{E+1}\) have the following relative survival bounds on prime exponents:
 
| \(E\) | \(C\) | Index range | Lower proportion |
|---:|---:|---|---:|
| 2 | 22 | \(\beta<5/14\) smooth | \(>0.64\%\) |
| 3 | 83 | \(\beta<2/5\) smooth | \(>0.18\%\) |
| 4 | 280 | all indices | \(>0.52\%\) |
| 5 | 960 | all indices | \(>0.10\%\) |

Use \(1-C^{1/(E+1)}A_E-0.218021/5^{E-1}\) in each row. Ordinary primes have \(\nu_p=1\), so these concern the actual depths \(3,4,5,6\), respectively, at ordinary primes. The cutoffs at higher intrinsic depths do not imply an ordinary or common-Wieferich squarefree-infinitude result.

### General fixed shifts at unrestricted higher lift depth

The qualitative unrestricted-index result holds for every fixed nonzero rational target \(s\) multiplicatively independent of \(2\). For every fixed \(E\ge3\) there is \(C_{s,E}>0\) such that a positive lower relative proportion of prime \(n\) have no prime \(p\nmid2s\) with
\[
                 p^{v_p(2^d-1)+E}\mid2^n-s,
                       \qquad p^E d\le C_{s,E}n^{E+1}.
\]
The congruence for rational \(s\) means the corresponding numerator congruence, with its fixed denominator a unit. This includes both ordinary and nonordinary primes at the stated depths. At an ordinary prime the assertion controls depth at least four.

Here are the needed changes. For fixed \(s\), write \(|s|=2^u t^v\) with rational \(t>0\) of odd numerator and denominator and primitive valuation vector, and \(v\ge1\). The Kummer fields \(\mathbb Q(\zeta_m,2^{1/m},s^{1/m})\) have degree \(\gg_s m^2\varphi(m)\). Indeed a dependency among the two radical generators over the cyclotomic field gives a pure radical of \(2^i s^j\) in an abelian field. Multiplication by its complex conjugate gives the positive rational radical \(|2^i s^j|^{2/m}\) in an abelian field. A positive pure rational radical with irreducible degree at least three generates a nonnormal real field: writing in lowest exponent denominator, irreducibility follows from the primitive valuation vector and the binomial criterion. Thus \(m\mid4(i+uj)\) and \(m\mid4vj\), leaving at most \(16v\) dependencies modulo \(m\). The root-discriminant bound \(\log\operatorname{rd}\ll_s\log(2m)\) follows by adjoining fixed-base radicals in a tower. This proves the same split count (1).

For a fixed index \(h\), simply bound its density by the complete-split density \(O_s(1/(h^2\varphi(h)))\). Its \(h^{1/(E+1)}\)-weighted sum converges. Thus the fixed-index loss tends to zero as the constant \(C_{s,E}\) tends to zero, without needing any of the explicit exact-index tests. Likewise the two-base product argument still applies to \(2,s\), since their multiplicative independence makes every nonzero relation marker nonzero. At small periods the crude sum of reduced-class densities is at most
\[
          \sum_{p\ge3}\frac1{p^{E-1}(p-1)}
         \ \le\ \sum_{j\ge3}\frac1{j(j-1)}=\frac12
         \qquad (E\ge2).
\]
The summable tail permits the same use of prime arithmetic progressions as before. Above the small-period range, the previous smooth and nonsmooth arguments are unchanged: they remove the full index restriction for \(E\ge4\) and give a loss tending to zero with \(C_{s,3}\) for \(E=3\). This proves the qualitative claim. For any fixed finite collection of such targets one can also impose these exclusions simultaneously by taking \(E\) sufficiently large that the sum of their small-period losses is below one, and then choosing \(C\) small.

## The unrestricted-index endpoint below quadratic and cubic order

At depths \(E=1,2\), there is an unrestricted-index complement to the smooth cutoff. Set
\[
                             \gamma_E=\frac{10E+6}{9}.
\]
For either fixed sign, and indeed for any fixed rational \(s\) multiplicatively independent of 2, at least a positive lower proportion of prime exponents \(n\) have no actual hit \(p^{\nu_p+E}\mid2^n-s\) of period \(U\le C n^{\gamma_E}\) for sufficiently small \(C>0\). With any growing lower period cutoff \(L(X)\), the avoidance proportion is \(1-o(1)\) through \(U=o(X^{\gamma_E})\) on prime rows through \(X\). On integer rows the latter upper cutoff can be enlarged to \(o(X^{\gamma_E}(\log X)^{\gamma_E})\). These claims concern the actual first or second nontrivial lift above \(\nu_p\), so at ordinary primes they cover squares and cubes, respectively. They sharpen the logarithmic losses of the [exact-index summation](shifted-powers-rank-two-lifted-order-cutoffs.md#refined-conditional-endpoint-and-the-remaining-index-shape); the polynomial exponents are unchanged.

For the prime-row bound put \(T=CX^{\gamma_E}\), and split the residual indices at \(P^+(h)=p^{2/5}\). At any \(p\asymp P\) in the nonsmooth branch,
\[
                            d\ll\min(T/P^E,\,P^{3/5}).
\]
The two-base rank count therefore sums geometrically, on either side of the balance, to \(O(T^{(9/10)/(E+3/5)}/\log X)=O(C^{1/\gamma_E}X/\log X)\) for \(p\ge\epsilon X\). Small \(\epsilon\) separately controls the singleton count below \(\epsilon X\).

In the smooth branch use the large-index cutoff \(h\ge H\) as before, and take \(P_0=C^{1/(2E)}X^{10/9}\). Above it use the rank bound \(d\ll T/P^E\), giving \(O(C^{3/4}X/\log X)\). Below it choose \(Z=\max(H^{1/2},c_C(P/X)^{0.6})\); this is allowed by \(h\gg P^{E+1}/T\) and \(\gamma_E\le E+1\). If a prime factor reaches \(Z\), sum (1) over primes at most \(O(P^{2/5})\), giving total error \(O(P_0^{9/10}/\log X)=O(C^{9/(20E)}X/\log X)\). Otherwise choose a divisor at most \(Z^2\), whose error saves a power because \(P_0^{1/2}(P_0/X)^{1.2}=O_C(X^{31/45})\). The main contributions are \(O_C(X/(H^{1/6}\log X))\), negligible as \(H\) grows. The multiplicity correction for \(U>\sqrt X\) is negligible as above. For finitely many \(h<H\), the relevant prime count is \(O_H(T^{1/(E+1)}/\log X)=o(X/\log X)\) when \(E=1,2\) (and \(O_H(C^{1/4}X/\log X)\) when \(E=3\)). Thus the large-period relative loss tends to zero with \(C\). The small-period loss is bounded away from one for \(s=\pm3\) as proved above. For general fixed \(s\), the following finite-coordinate argument supplies a positive survival proportion.

Here is that small-period argument: condition on avoiding the finite list of earlier odd primes in increasing order, and on the residue modulo the tame part \(d\) of the current period. None of the earlier periods involves the coordinate modulo the current \(p\), since all their prime factors are smaller than \(p\). The conditional loss of one class is at most \(1/(p^{E-1}(p-1))\). Thus the finite-prime survival product is bounded below by \(\gg_s 1/\log B\) for \(E=1\) through primes \(p\le B\), and by a fixed positive constant for \(E\ge2\). The reciprocal-totient tail over \(p>B\), using the two-base rank bound, is \(O_s(B^{-2/3}(\log B)^{O(1)})\), much smaller for large \(B\). Choose \(B\) first, then choose \(C,\epsilon\) sufficiently small compared to the resulting positive survival bound. If \(L(X)\to\infty\) the entire small-period loss is instead \(o(1)\), since \(U\ge L(X)\) implies \(p\ge L(X)^{1/(E+1)}\). Taking \(C\downarrow0\) proves the density-one prime-row assertion.

For integer rows with upper bound \(T=o(X^{\gamma_E}(\log X)^{\gamma_E})\), balance at \(P_0=T^{1/(E+3/5)}\) when this is at least \(\epsilon X\). Both the nonsmooth count and the smooth prime-divisor error are \(O(T^{1/\gamma_E}/\log X)=o(X)\). The \(Z^2\) error remains power-saving, the main terms are \(o(X)\), and \(T^{1/(E+1)}/\log X=o(X)\) for \(E\le3\). The same reciprocal tail handles small periods. This proves the stated integer-row bound.
