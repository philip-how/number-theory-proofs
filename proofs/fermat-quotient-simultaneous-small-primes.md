# Actual small prime bases at several Fermat quotients

*AI-assisted proof note. These are results on freely chosen actual prime inputs. They do not apply directly to the fixed factorization of a factorial.*

Fix distinct odd primes \(p_i\in[X,2X]\), \(1\le i\le r\), and write \(q_p(u)=(u^{p-1}-1)/p\bmod p\). Put \(\gamma=11/6\).

1. For any prescribed digits \(t_i\in\mathbb F_{p_i}\) and fixed \(r\), there is a single prime \(\ell\le C(\log X)^\gamma\) such that \(q_{p_i}(\ell)\ne t_i\) for every \(i\), for every fixed \(C>(\gamma r/e)^\gamma\) and all sufficiently large \(X\). In particular one such digit vector generates the whole additive product group if all the targets are zero.
2. If \(2r\) prime inputs are chosen independently in disjoint fixed proportional subintervals of \([X/4,3X/4]\), any given vector of product Fermat digits has probability \(O_r((\log X)^{2r}/X^r)\). Conditional on an attained full tame residue vector, no two of the corresponding products have the same wild vector. Every vector in the additive product group can be realized by a product of \(O_r((\log X)^{2r})\) actual primes below \(X\), allowing repetitions.

## A single prime avoiding all the targets

A fibre of \(q_p\) on the units modulo \(p^2\) is a multiplicative translate of the Teichmüller subgroup, of size \(p-1\). By [Shkredov, Theorem 16](https://arxiv.org/pdf/1311.5726), the nonzero Fourier coefficients at unit frequencies have absolute value \(O(p^{5/6}(\log p)^{1/6})\), also for translates; at nonzero frequencies divisible by \(p\) they have absolute value 1. Fourier completion of the interval \([1,X^\gamma]\), whose normalized Fourier \(\ell^1\)-norm is \(O(\log p)\), gives uniformly for each target and \(p\asymp X\)
\[
 \#\{1\le a\le X^\gamma:q_p(a)=t,\ p\nmid a\}
    \ll X^{\gamma-1}(\log X)^2 .
\]

Put \(L=\log X,\ Y=CL^\gamma,\ k=\lfloor\gamma L/\log Y\rfloor\). If \(m\) primes up to \(Y\) are in a prescribed fibre at \(p\), their unordered distinct \(k\)-fold products are distinct, at most \(X^\gamma\), and all have digit \(kt\). Thus
\[
 \binom{m}{k}\ll X^{\gamma-1}L^2 .
\]
This uses the product principle in the work of Granville and [Shparlinski](https://arxiv.org/abs/1104.3910). For fixed \(\theta>0\), if \(m\ge\theta\pi(Y)\), Stirling and the prime number theorem give
\[
 \log\binom{m}{k}\ \ge\
 (\gamma-1)L+
 \frac{L}{\log L}\left(1+\log(\theta/\gamma)
                  +\frac{\log C}{\gamma}+o(1)\right).
\]
To see the second term, \(k=L/(\log L+(\log C)/\gamma)+O(1)\) and \(m/k\ge(\theta C/\gamma+o(1))L^{\gamma-1}\). Use the Stirling lower bound first for \(\lfloor\theta\pi(Y)\rfloor\), with error \(O(k^2/m+\log k)=o(L/\log L)\), and then monotonicity. Comparing the bounds gives a bad-prime fraction at most \(\gamma/(e C^{1/\gamma})+o(1)\) uniformly in \(p,t\). The union bound proves the first assertion. More generally, \(Y=(\log X)^\beta\), \(\beta>\gamma\), gives bad fraction at most \(L^{1-\beta/\gamma+o(1)}\) by the same binomial lower bound. Thus up to \(L^\nu\) targets at distinct primes can be avoided by one prime for each fixed \(\nu<\beta/\gamma-1\).

## Injectivity at the product height

The product of the \(2r\) independently chosen primes is less than \(\prod p_i^2\), and uniquely determines the tuple by disjointness and unique factorization. At each prime, the pair consisting of residue \(a\bmod p\) and \(q_p(u)\) determines \(u\bmod p^2\), since \(q_p(a+ps)=q_p(a)-s/a\bmod p\). Thus each pair of full tame and wild vectors occurs at most once by CRT. There are \(\prod(p_i-1)\) possible tame vectors and \(\asymp_r(X/\log X)^{2r}\) tuples, giving the probability bound and a wild support \(B\) of size \(\gg_r |G|/(\log X)^{2r}\) in \(G=\prod_i\mathbb F_{p_i}\). A proper subgroup has size at most \(|G|/X\). By Kneser's theorem, if \(kB\ne G\), its proper stabilizer \(J\) satisfies \(|kB|\ge k|B+J|-(k-1)|J|\ge k|B|/2\) for large \(X\). Taking \(k\ge3|G|/|B|\) proves the stated covering.

## Limitation for factorials

If \(n<\min p_i\), multiplying the integer \(n!\) by \(\ell^{\operatorname{lcm}_i(p_i-1)}\) preserves every tame residue in the cohort. The exponent is a unit at each \(p_i\) (no \(p_i\) divides a distinct \(p_j-1\) in this dyad). The single-prime avoidance result allows this non-factorial perturbation to make every Fermat digit nonzero, even if some tame residues are \(1\) or \(-1\). But a physical \(n!\) already has a deterministic prime-factor packet and its deterministic remainder. Deleting a different packet changes the wild vector of the rest by the complementary amount. These dispersion results for the free choices cannot be applied to the physical factorial with its remainder held fixed.
