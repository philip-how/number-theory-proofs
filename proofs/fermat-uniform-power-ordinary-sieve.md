# A uniform ordinary-square sieve for every power of a Fermat exponent

*AI-assisted proof note, December 2026. This sieve leaves the Wieferich obstruction open.*

Choose any family \(\mathcal S\) of indices \(s\ge0\) for which \(F_s=2^{2^s}+1\) is squarefree, and consider, for odd \(j\), all numbers \(2^{2^s j^k}+1\) with \(s\in\mathcal S\) and \(k\ge1\). The set of odd \(j\) for which **all** these numbers avoid ordinary prime squares has positive relative natural density. The approximation error from discarding primes \(p>P\) is at most
\[
 P^{-1/2}\exp\!\left((2+o(1))\sqrt{\log P/\log\log P}\right),
\]
uniformly over the seed families. Call a prime ordinary if \(p^2\nmid2^{p-1}-1\).

The set of odd \(j\) giving squarefree values simultaneously has positive relative logarithmic density (equivalently positive relative **upper** natural density) if and only if the Wieferich-only survivor set defined below has positive relative logarithmic density. The ordinary squares can reduce that density by at most a fixed multiplicative factor. No claim about the full natural density is made without a further condition on Wieferich moduli.

## Exact forbidden moduli

A prime with \(\operatorname{ord}_p(2)=2^{s+1}d_p\), \(d_p\) odd, can affect only the indicated seed color \(s\). It divides the term at exponent \(2^s j^k\) exactly when \(d_p\mid j^k\). In that case lifting the exponent gives valuation \(v_p(2^{p-1}-1)+k v_p(j)\), since \(d_p\mid p-1\). Consequently it square-divides **some** term from that color precisely when \(p\operatorname{rad}(d_p)\mid j\) for an ordinary prime, or \(\operatorname{rad}(d_p)\mid j\) for a Wieferich prime. No eligible Wieferich modulus is \(1\): this would already square-divide \(F_s\). For fixed \(k\) rather than all \(k\), replace \(\operatorname{rad}(d_p)\) by \(\prod_{\ell\mid d_p}\ell^{\lceil v_\ell(d_p)/k\rceil}\).

## Uniform unconditional reciprocal tail

Put
\[
 A(\sigma)=\sum_{u\ge1}\frac{1}{u^\sigma\operatorname{rad}(\operatorname{oddpart}u)}
 =\frac1{1-2^{-\sigma}}\prod_{\ell>2\ {\rm prime}}
             \left(1+\frac1{\ell(\ell^\sigma-1)}\right).
\]
The product converges for every \(\sigma>0\). In fact \(\log A(\sigma)\sim1/(\sigma\log(1/\sigma))\) as \(\sigma\downarrow0\). Write \(L=\log(1/\sigma)\). Primes up to \(1/(\sigma L^2)\) contribute \(O(1/(\sigma L^2))\), since each logarithmic factor is \(O(L)\) and the prime count up to \(y\) is \(O(y/\log y)\). For larger primes use \(\ell^\sigma-1\ge\sigma\log\ell\) and \(\sum_{\ell>y}1/(\ell\log\ell)\sim1/\log y\). A matching lower estimate follows by restricting to \(1/\sigma<\ell\le\exp(L^2)\), where \(\ell^\sigma-1\sim\sigma\log\ell\) uniformly and each summand inside the logarithm is \(O(1/L)\). The factor at 2 is negligible.

In \(X<p\le2X\), primes of exact full order \(u\le\sqrt X\) number \(O(u/\log X)\) for each \(u\), by the log size of \(2^u-1\). For \(u>\sqrt X\) count at most \(O(X/u)\) numbers \(p\equiv1\bmod u\). Hence for \(0<\sigma\le1/2\),
\[
 \sum_{X<p\le2X}
   \frac1{p\,\operatorname{rad}(\operatorname{oddpart}\operatorname{ord}_p(2))}
 \ll A(\sigma)X^{-(1-\sigma)/2}.
\]
For the first range use \(u^{1+\sigma}\le X^{(1+\sigma)/2}\); for the second use \(u^{\sigma-1}\le X^{-(1-\sigma)/2}\). Choose \(\sigma=2/\sqrt{\log X\log\log X}\) and sum over dyadic blocks, giving the stated tail even without restricting to ordinary primes or eligible colors. The count of multiples of an odd modulus \(b\) through \(X\) is at most \(X/b\); thus the tail error transfers to natural density without endpoint losses. In particular, for fixed \(\theta\in(0,1)\), on \(X<j\le2X\) with all prime factors of \(j\) exceeding \(X^\theta\), at most \(O_\epsilon(X^{1-\theta/2+\epsilon})\) rows encounter any eligible ordinary square at any power or color.

## The Wieferich remainder

The finite residue model has independent prime-adic valuation coordinates, and exclusion of divisibility by a modulus is decreasing in those coordinates. Harris's inequality bounds simultaneous ordinary and Wieferich survival below by the Wieferich-only survival probability times the ordinary product \(\prod_p(1-1/(p\operatorname{rad}(d_p)))>0\), with a uniform bound by the reciprocal tail. Thus the ordinary natural density is positive.

The [Davenport–Erdős theorem on sets of multiples](https://www.renyi.hu/~p_erdos/1936-04.pdf) identifies the logarithmic density of either survivor set with the limit of its finite model densities and with its upper natural density (the bad multiples have **lower** natural density equal to their logarithmic density). The relative statement on odd \(j\) follows by adding modulus 2 to the deleted set and doubling complement densities. The same inequality applied across colors gives positivity for any finite family of seeds exactly when the Wieferich-core survivor density is positive for each seed. Nothing here proves that latter condition for any one seed.