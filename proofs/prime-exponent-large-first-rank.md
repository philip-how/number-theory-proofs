# Prime exponents with large first possible rank primes

For absolute constants \(c,\delta>0\) and every sufficiently large \(X\), there are \(\gg X^\delta\) primes \(r\le X\) such that the least prime in the **specified** progression \(1\bmod r\) exceeds
\[
 c\,r\frac{\log r\,\log_2 r\,\log_4 r}{\log_3 r}.
\]
Here \(\log_j\) denotes the \(j\)-fold natural logarithm. For these prime exponents the same lower bound applies to every prime divisor of \(2^r-1\), and to every prime divisor of \(2^{2^s r}+1\) not already dividing \(2^{2^s}+1\), simultaneously for every \(s\ge0\). This excludes prime divisors, not just square divisors, up to the bound. It does not establish squarefreeness.

## A covering whose boundary is uncovered

Let \(x\) be large. By [Ford–Green–Konyagin–Maynard–Tao, display (1.2)](https://arxiv.org/abs/1412.5029), there is one residue class \(a_\ell\bmod \ell\) for each prime \(\ell\le x\) such that their union covers \([1,Y]\cap\mathbb Z\), with
\[
 Y\gg x\frac{\log x\,\log_3 x}{\log_2 x}.
\]
The set of uncovered integers is periodic and nonempty: independently choose a different residue at each \(\ell\) and use the Chinese remainder theorem. Let \(z\le0\) be the largest uncovered integer at or below zero. Translate all classes by \(-z\). The translated class \(b_\ell=a_\ell-z\) is nonzero modulo \(\ell\), and the union still covers \([1,Y]\), since the original classes covered \([z+1,Y]\).

Let \(Q=\prod_{\ell\le x}\ell\). Impose
\[
 r\equiv-b_\ell^{-1}\pmod{\ell}\quad(\ell\le x).
\]
Any such \(r>x\) makes every \(kr+1\), \(1\le k\le Y\), composite: a class covering \(k\) provides a divisor \(\ell\le x<kr+1\).

## Many prime exponents

Choose a prime \(q_0\) between \(2e^x\) and \(4e^x\). For each integer \(u\in[e^x,2e^x)\), additionally impose \(r\equiv u\bmod q_0\). These are distinct reduced classes modulo \(Qq_0\). The prime number theorem gives \(\log Q=O(x)\); [Linnik's theorem](https://arxiv.org/abs/0906.2749) applied to each class gives a prime \(e^x\le r\le e^{C x}\) for a fixed \(C\). The lower bound follows because the representative \(u\) modulo \(q_0\) is at least \(e^x\). Distinct \(u\)'s give distinct primes. Taking \(x=(\log X)/C\) yields the asserted power-sized family, and \(\log r\asymp x\) gives the stated bound for \(p(r,1)\).

This deduction concerns a specified residue for many prime moduli, rather than a maximum over all reduced residues of each modulus. It uses the covering theorem for its covering, not merely the existence of large gaps between actual primes. This is in the fixed-residue line of Prachar and Schinzel, and of [Wagstaff for prime differences](https://doi.org/10.1515/CRLL.1978.301.114); see also the historical discussion in [Li–Pratt–Shakan, p. 2](https://jligit.github.io/paper/PrimesAps.pdf). The argument here takes the later FGKMT covering bound as input.

## Prime orders

For prime \(r\), every prime divisor of \(2^r-1\) has order \(r\), since order 1 is impossible. For prime \(p\mid 2^{2^s r}+1\), its order is either \(2^{s+1}\) or \(2^{s+1}r\): it divides \(2^{s+1}r\) but does not divide \(2^s r\). The first alternative is precisely a divisor of the Fermat seed \(2^{2^s}+1\); the second implies \(p\equiv1\bmod r\). This order argument also works for any integer base \(a\ge2\), with the factors of \(a-1\) excluded on the minus side and the factors of \(a^{2^s}+1\) excluded on the plus side.


## Positive density at the first logarithmic scale

A smaller bound holds on a much larger set. For every \(\epsilon>0\) there is \(c_\epsilon>0\) such that a relative lower density at least \(1-\epsilon\) of primes \(r\) have no prime \(p\equiv1\bmod r\) below \(c_\epsilon r\log r\). This is a direct upper-bound sieve, independent of the covering argument.

Indeed, for \(X\le r\le2X\), it suffices to exclude primes of the form \(kr+1\) for \(k\le c_\epsilon\log(2X)\). Odd \(k\) yield even numbers above 2; for even \(k\), the dimension-two Selberg upper-bound sieve for the two affine forms \(r\) and \(kr+1\) gives
\[
 \#\{X\le r\le2X:r,\ kr+1\ \text{prime}\}
 \ll \frac{k}{\varphi(k)}\frac{X}{(\log X)^2},
 \qquad k\le\log(2X).
\]
The usual bound is uniform here: sieve the variable \(r\) up to a fixed small power of \(X\); each odd prime forbids two residue classes unless it divides \(k\), in which case it forbids one. Counting any squarefree modulus has bounded error per forbidden residue, with at most \(2^{\omega(d)}\) residues modulo \(d\). The local product relative to the dimension-two model is bounded by a constant times \(\prod_{\ell\mid k}(1-1/\ell)^{-1}=k/\varphi(k)\). Using \(k/\varphi(k)=\sum_{d\mid k}\mu^2(d)/\varphi(d)\) and the convergence of \(\sum_d\mu^2(d)/(d\varphi(d))\), the sum over \(k\le K\) is \(O(K)\). Thus at most \(O(c_\epsilon X/\log X)\) prime exponents in the dyadic interval fail, and dyadic summation and the prime number theorem give the claim. The conclusions about dyadic ranks again hold simultaneously in every seed color.
