# A smooth–rough CRT projection for actual square factors of fixed \(2^n+3\)

*AI-assisted proof note, December 2026. The projection excludes a growing window of actual squares on one thin exponent family. It does not address the entire high square-divisor range.*

Fix \(K\ge2\) and put \(R_j=\lfloor j^K\rfloor\). Choose the least positive integer \(n_j\) satisfying
\[
 n_j\equiv0\bmod \ell^{\lfloor\log R_j/\log\ell\rfloor}\quad(\ell\le j),
 \qquad
 n_j\equiv1\bmod \ell^{\lfloor\log R_j/\log\ell\rfloor}\quad(j<\ell\le R_j)
\]
at prime \(\ell\). The constraints are compatible by CRT. The exponent tends to infinity since it is a multiple of \(\operatorname{lcm}(1,\ldots,j)\).

For \(p\ge5\) with \(p\le R_j\), split \(t=\operatorname{ord}_p(2)=ef\) into its \(j\)-smooth part \(e\) and its part \(f\) supported on primes greater than \(j\). If \(p\mid2^{n_j}+3\), then \(f>1\) and
\[
 \operatorname{ord}_p(-3)=f,\qquad \operatorname{ord}_p(-2/3)=e,\qquad
 p\mid 2^e-(-3)^e .
\tag{1}
\]
If \(p^2\mid2^{n_j}+3\), the last divisibility holds at square depth. In particular there is an absolute \(c>0\) such that for large \(j\) the actual term has no prime factor \(5\le p\le c j\log j\), and no prime-square factor \(p^2\) with \(5\le p\le c j\log j\,L_4(j)\), using the independently checked effective abc theorem for the second bound. More generally any square owner with \(\Omega(f)\ge k\) has
\[
 p\gg j^k \log p\,L_4(p)
\tag{2}
\]
within the controlled range \(p\le R_j\); here \(\Omega\) counts prime factors with multiplicity. Thus a higher power of \(j\) is excluded on classes with several large factors in the rough component.

The entire prime support still has relative density zero. With [checked Dedekind ERH](https://math.mit.edu/~drew/erh/) it has counting bound \(O(P/\log^2 P)\), and no fixed prime can recur on arbitrarily late rows.

## Actual first and second digits

Every prime-power divisor of \(\operatorname{ord}_{p^2}(2)\) is at most \(R_j\) in the claimed range: the order divides \(p(p-1)\), whose \(p\)-part is at most \(p\) and all other prime powers are at most \(p-1\). Thus the CRT constraints make \(2^{n_j}\) exactly the \(j\)-rough component of \(2\) modulo \(p\), and modulo \(p^2\) as well. In particular \(e\mid n_j\), \(f\mid n_j-1\); the two elements \(2^{n_j},2^{1-n_j}\) have exact orders \(f,e\) modulo \(p\). At a hit these are \(-3,-2/3\), respectively. The case \(f=1\) would force \(p\mid4\), proving (1) and \(p>j\).

At square depth, if \(p\) is ordinary, \(\operatorname{ord}_{p^2}(2)=p e f\); since \(p>j\) and \(n_j\equiv1\bmod p\), its smooth component is still the one of order \(e\), and its rough component has order \(p f\). At a Wieferich prime the two component orders remain \(e,f\). In both cases \((-2/3)^e\equiv1\bmod p^2\), giving the asserted square divisor of \(2^e-(-3)^e\).

By size, the nonzero marker gives \(\log p\ll e\). At square depth the [effective abc radical estimate](plus-three-early-hit-density-criterion.md#ordinary-and-common-wieferich-witnesses) for the primitive signed sum of fixed-base powers gives \(\log p\ll e/L_3(e)\). Combined with the elementary size bound, \(L_3(e)\gg L_4(p)\). Since \(p-1\ge ef\) and \(f>j^k\) when \(\Omega(f)\ge k\), this proves all the cutoffs and (2). This argument excludes the entire stated initial window, not only primes from a tame subsieve.

## Sparse support and finite recurrence

For any auxiliary odd prime \(q\), the exponent \(n_j\bmod q\) equals \(1\) for \(q^{1/K}\le j<q\), and equals \(0\) for \(j\ge q\). Hence the set \(S_q\) of its possible values has size \(O(q^{1/K}+1)\). The [independent Kummer support sieve](polynomial-exponents-sparse-prime-support.md) has local deletion mass \((q-|S_q|)/q^2\), with harmonic sum \(\log\log y+O(1)\). It gives the density and counting bounds above. Any fixed \(p\ge5\) is eventually at most \(j\), so its whole first-level order is in the smooth component and it cannot divide a later term. For \(p=2,3\) the nondivisibility is immediate. These properties do not exclude isolated high witnesses, nor do they give a squarefree value on every late row.

## A divisibility-chain subfamily

One may retain all these properties on a strict divisibility chain. Having selected \(j_i\), take the next \(j_{i+1}>n_{j_i}\). Every prime power dividing \(n_{j_i}\) is then a \(j_{i+1}\)-smooth prime power below \(R_{j_{i+1}}\), so the zero side of the next projection forces \(n_{j_i}\mid n_{j_{i+1}}\). The new exponent is strictly larger because it is a multiple of \(\operatorname{lcm}(1,\ldots,j_{i+1})\). The [valuation-one result for strict divisibility chains](lcm-exponent-prime-support.md#exact-once-factors-on-any-strict-divisibility-chain) then puts asymptotically all the log mass in newly appearing simple primes on every late row of this subfamily. As before, a simultaneous square divisor is not excluded.

The cutoff in this note is measured in the construction parameter \(j\); the CRT modulus can be very large. It is the exact order split (1)–(2), not a height-efficient replacement for a least-common-multiple progression, that is specific to this construction.
