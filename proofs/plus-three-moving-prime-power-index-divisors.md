# Moving prime-power divisors of the index in actual (2^n+3) square hits

*AI-assisted proof note.* This is an actual fixed-shift sieve for \(2^n+3\), conditional on Dedekind GRH wherever so marked. It is not a generic high singleton exclusion. The new range concerns *moving prime bases that may be polynomially large*, and yields prime-row logarithmic endpoints for exact fixed powers. An unconditional weaker sieve is included.

## Setup and a smoothed split bound

On actual tame support let \(d=\operatorname{ord}_p2\), \(k=(p-1)/d\), and \(e=\operatorname{ord}_p(-3)\) for \(p\ge5\). Then \(-3\in\langle2\rangle\), \(e\mid d\), and every \(h\mid k\) forces \(2,-3\) both to be \(h\)-th powers modulo \(p\). Also \(p\equiv1\bmod h\) and \(p\nmid6h\). Equivalently these three latter conditions say \(p\) splits completely in \(K_h=\mathbb Q(\zeta_h,2^{1/h},(-3)^{1/h})\). On the actual tame support the equivalence is exact; splitting without that support is only used as an upper bound.

The [Kummer degree/root-discriminant argument](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/plus-three-mixed-index-period-summability.md) gives \([K_h:\mathbb Q]\ge h^2\varphi(h)/4\) and \(\log\operatorname{rd}(K_h)\ll\log(2h)\). In fact for every odd \(h\), the degree is exactly \(h^2\varphi(h)\). For \(h=2^j\) it is \(h^2\varphi(h)\) for \(j=1,2\), and \(h^2\varphi(h)/2\) for \(j\ge3\). To verify the exact cases, if \(2^u(-3)^v\) is an \(h\)-th power in \(\mathbb Q(\zeta_h)\), then its positive absolute radical \(R=2^{u/h}3^{v/h}\) lies in \(\mathbb Q(\zeta_{2h})\). The latter's real subfield is totally real, so \(R\) has degree at most two (at most one real root when \(h\) is odd), and \(R^2\in\mathbb Q\). Thus \(h\mid2u,2v\), giving no kernel for odd \(h\). For \(h=2^j\), \(v=h/2\bmod h\) would put \(\sqrt3\) or \(\sqrt6\) in a 2-power cyclotomic field, impossible by ramification at 3. The remaining possible nontrivial kernel element \(u=h/2,v=0\) is present precisely when \(\sqrt2\in\mathbb Q(\zeta_h)\), namely \(j\ge3\). This handles the small \(h=2,4\) cases exactly and involves no exceptional finite prime set beyond those already excluded by \(p\ge5,h\mid p-1\).

Use [Grenié–Molteni, Theorem 1.1](https://arxiv.org/pdf/1312.4465), under GRH for the Dedekind zeta functions of these fields. Every split rational prime in \([P,2P]\) contributes at least \(P[K_h:\mathbb Q]\log P\) to \(\psi_{K_h}^{(1)}(3P)\), and all terms are nonnegative. Their smoothed estimate is \(O(P^2+P^{3/2}(\log|\Delta_{K_h}|+[K_h:\mathbb Q])+P\log P[K_h:\mathbb Q])\). Thus for \(h\le P^B\), fixed \(B\), the count is uniformly
\[
\ll_B \frac{P}{h^2\varphi(h)\log P}+\sqrt P .
\tag{1}
\]
The same bound is used in the established [log-smooth index note](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/shifted-powers-smooth-residual-index-divisors.md). The improvement here is the menu in polynomially moving primes, and the resulting logarithmic endpoint, not a new prime-ideal theorem.

## Arbitrary sparse menu and actual early singleton transfer

Let \(\mathcal H\) be any set of positive integers with \(\#\{h\le T:h\in\mathcal H\}\ll_\epsilon T^{\theta+\epsilon}\) for all \(\epsilon>0\), \(0\le\theta\le1\). Fix \(0<a\le b<1\). Count supporting primes \(p\asymp P\) with some \(h\mid k,\ h\in\mathcal H,\ p^a\le h\le p^b\) (fixed multiplicative constants can be inserted into the band). Then by (1) and dyadic summation of \(h^{-3+o(1)}\), their number is
\[
\ll_\epsilon P^{\gamma+\epsilon},\qquad
\gamma=\max(1-(3-\theta)a,\;1/2+\theta b).
\tag{2}
\]
For ordinary \(p\), the exact square period is \(p d>X\) if \(p>X\), so each such prime supplies at most one actual \(n\le X\). Consequently if \(C\gamma<1\), this branch gives no actual ordinary square owner \(X<p\le X^C\) on all but \(o(X/\log X)\) integer rows; in particular the exclusion holds on a relative-density-one set of prime rows. For \(a,b\) near \(1/6\), the threshold is close to \(C<6/(3+\theta)\). The squarefull menu has \(\theta=1/2\) by the representation \(h=u^2v^3\) with \(v\) squarefree and \(\sum v^{-3/2}<\infty\). For \(h=q^j\) with \(q\) a moving prime and \(j\ge2\) fixed, \(\theta=1/j\). These give \(C<12/7\) and \(C<6j/(3j+1)\) respectively, versus \(C<3/2\) near the optimized unrestricted-index band.

The same support bound transfers to all first-level hits (hence the common-Wieferich branch too) if \(k\le p^\kappa\) with \(\kappa<1-\gamma\), since \(1/d=k/(p-1)\ll P^{\kappa-1}\) and \(\sum_{p>X}1/d\) on this class has a power-saving tail. Then the count \(1+X/d\) per prime handles both floors and periods, uniformly if the prime lower cutoff is \(X^\nu\), \(\nu>0\). One also gets summability of \(1/\varphi(d)\), or \(1/e\) under the corresponding moderate target-index bound \((p-1)/e\le p^\kappa\). On prime exponent rows the first-level transfer is already one row per prime in the nonunit tame branch: \(\gcd(a_p,d)=d/e>1\) divides any prime exponent, so it fixes that exponent. No cap on \(k\) is needed for that nonunit branch.

Unconditionally, for \(\theta<1\), just \(p\equiv1\bmod h\) and a union bound give \(O_\epsilon(P^{1-(1-\theta)a+\epsilon})\), using \(\sum_{h\in\mathcal H,h\ge P^a}1/h\ll P^{-(1-\theta)a+\epsilon}\). Brun–Titchmarsh supplies \(1/\log P\) with \(b<1\), using \(\varphi(h)\gg h/\log\log(3h)\). For \(h=q^j\) with fixed \(j\ge2\), \(\varphi(h)\asymp h\) and partial summation with the prime number theorem gives the extra \(1/\log P\); thus the bound is \(O(P^{1-(1-1/j)a}/(\log P)^2)\). This yields the endpoint \(C=[1-(1-1/j)a]^{-1}\) on prime rows as well as integer rows. For instance the prime-square menu at \(a=1/6\) gives unconditional \(X^{12/11}\) clearance in that actual ordinary square branch. This BT argument does not assume that \(k\) itself equals \(h\).

## Logarithmic endpoint for an exact power of a moving prime

Select fixed \(j\ge2\) and restrict to an index divisor \(h=q^j\asymp D\), for
\[
D=P^{1/6}(\log P)^{-1/3}.
\]
Equivalently specify the band \(h\asymp p^{1/6}(\log p)^{-1/3}\) in each dyadic prime block. The number of candidate \(h\) is \(O_j(D^{1/j}/\log P)\) by the prime number theorem; each has \(\varphi(h)\asymp h\). Summing (1) gives
\[
O_j\!\left(\frac{P\,D^{-3+1/j}}{(\log P)^2}+
              \frac{\sqrt P\,D^{1/j}}{\log P}\right)
 =O_j\!\left(\frac{P^{c_j}}{(\log P)^{1+1/(3j)}}\right),\qquad
 c_j=\tfrac12+\tfrac1{6j}.
\tag{3}
\]
The powers of the logarithm in the two terms match at the displayed shift. Summing by \(P\) gives actual ordinary square clearance (and nonunit first-level clearance on prime rows) on all but \(o(X/\log X)\) rows through
\[
Y=X^{6j/(3j+1)}(\log X)^\rho,
\qquad \rho<2/(3j+1).
\]
The cutoff includes the full power-law endpoint on prime rows. Under the moderate index cap with \(\kappa<1-c_j\), the common/first-level argument from the previous section also applies at this endpoint because the reciprocal-order tail remains power-saving.

For squarefull \(h\) use \(O(\sqrt D)\) choices and \(h/\varphi(h)\ll\log\log h\). The same \(D\) gives \(O(P^{7/12}(\log\log P)/(\log P)^{1/6})\) supporting primes. Thus on density-one **integer** rows this clears actual ordinary squares through \(Y=X^{12/7}(\log X)^\rho\) for \(\rho<2/7\). The count does not claim a relative-prime-density endpoint there, because the squarefull menu lacks the extra \(1/\log P\) from its moving prime base.

## Greedy menu of polynomially moving prime alphabets

If the index \(k\) has any full \(q\)-power at least \(p^a\) at some prime \(q\le p^\epsilon\), select, for each \(q\le(2P)^\epsilon\), the least \(q^j\ge P^a\). This supplies one element per possible \(q\) in the band \([P^a,(2P)^\epsilon P^a]\), no bound on the rest of \(k\). For fixed \(\epsilon>0\) there are \(O(P^\epsilon/\log P)\) possible primes \(q\), and \(\varphi(q^j)\asymp q^j\). On GRH, with \(a=1/6\), this gives \(O(P^{1/2+\epsilon}/\log P)\) supporting primes from (1). Hence the cutoff is every \(C<1/(1/2+\epsilon)\) on prime rows, and includes the endpoint on unrestricted integer rows. Unconditionally, for \(a+\epsilon<1\), Brun–Titchmarsh gives \(O(P^{1-a+\epsilon}/(\log P)^2)\), hence for positive \(a>\epsilon\) it includes \(C=1/(1-a+\epsilon)\) on prime rows. The same simple construction with a component supported on at most \(s\) moving primes each \(\le p^\epsilon\) gives \(P^{s\epsilon+o(1)}\) possible divisors: greedily multiply prime factors to cross \(P^a\), then count supports and their \(O((\log P)^s)\) exponent choices. Set \(a=1/6\) for GRH to get count exponent \(1/2+s\epsilon\), or \(1-a+s\epsilon\) unconditionally. This admits polynomially moving prime alphabets, not just the polylogarithmic alphabets of the older note.

## Comparison to affine smooth cofactors and limitations

The [affine smooth cofactor screen](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/plus-three-affine-smooth-cofactor-exclusion.md) instead assumes \(\gcd(p-1,u+vn)\) large and the complementary quotient \(e'=(p-1)/\gcd(p-1,u+vn)\) log-smooth (or in another sparse menu). Its marker \( (2^u(-3)^v)^{e'}-1\) is tied to the exponent row; it can go nearly quadratic *unconditionally* inside that different strong gate. Here the divisor \(h\) lies in the subgroup **index** \(k=(p-1)/d\) and may exceed all log-smooth alphabets, and there is no affine restriction \(\gcd(p-1,u+vn)\) on the row. The much weaker unconditional BT branch here only sees \(p\equiv1\bmod h\); the GRH improvement uses both independent Kummer conditions. Neither theorem generally subsumes the other.

Ordinary owners with generic small or smoothness-free indices, and high witnesses above these explicit ranges, remain uncontrolled. No ordinary early counting hypothesis for the full sequence is proved.
