# Simultaneous native prime cutoffs across all dyadic colors

AI-assisted research, 27 December 2026. This extends the sieve in Murata–Pomerance (2004) from prime ranks to a joint family of all two-power multiples of a prime rank. The GRH input for the superlinear cutoff is explicit; §5 also gives an unconditional simultaneous near-\(r\log r\) cutoff. The conclusion applies to native prime divisors, hence to both ordinary and Wieferich native square owners. It does not prove infinitely many fully squarefree rows.

## 1. Statements

Let \(K(x)\ge1\) tend to infinity with \(\log K(x)=o(\sqrt{\log x})\), and suppose \(K\) is nondecreasing. Under the GRH hypothesis on the Kummer-cyclotomic fields \(\mathbb Q(2^{1/j},\zeta_m)\), \(j\mid m\), the set of odd prime integers \(r\) with the following simultaneous property has relative prime density one:
\[
 \text{for every integer }s\ge0,\quad
 \operatorname{ord}_p(2)=2^s r
 \quad\Longrightarrow\quad p>rK(r)
 \qquad(p\text{ prime}).                                         \tag{1}
\]
For example \(K(x)=\exp((\log x)^{0.49})\) is permitted. Thus the cutoff is genuinely superlinear, and grows faster than \(x(\log x)^A\) for every fixed \(A\). The condition covers **all** \(s\) simultaneously; no power-of-two color is fixed before selecting these prime exponents. In particular an unknown Wieferich prime with a native order \(2^s r\) cannot create any square obstruction below this cutoff on this density-one family.

For the fixed finite menu variant, let \(D_1,\ldots,D_m\) be any fixed positive integers. For every sufficiently small fixed \(\epsilon>0\), outside \(O_{\{D_i\}}(\epsilon\pi(X))+o(\pi(X))\) primes \(r\le X\), every native prime of any rank \(D_i r\) exceeds \(r^{1+\epsilon}\). By choosing \(\epsilon>0\) sufficiently small this gives a positive lower relative density of prime exponents with a **polynomial** cutoff simultaneously across the fixed menu. The prime-rank case \(D=1\) is precisely the short-factor consequence of [Murata–Pomerance (2004), Theorem 3](https://math.dartmouth.edu/~carlp/PDF/murata4.pdf); we use their existing analytic sieve, and do not claim novelty for that case.

## 2. The native-rank sieve with an extra fixed or varying dyadic factor

Write \(D\ge1\) for a positive integer, \(j\ge1\), and for an auxiliary bound \(X\ge3\) count pairs of primes \(r,q\) satisfying
\[
      r\le X,\quad q=jDr+1,\quad 2^{Dr}\equiv1\bmod q.
\]
Every prime of native order \(Dr\) is included for the corresponding quotient \(j=(q-1)/(Dr)\); no assumption on exact index or ordinariness is made in this upper bound. Denote the number of pairs at fixed \(j,D\) by \(M_{j,D}(X)\).

As in Murata–Pomerance, Lemmas 4 and 5, let \(\mathcal A\) be the set of integers \(a=(q-1)/(jD)\), \(1\le a\le X\), arising from a prime \(q\le jDX+1\) with \(q\equiv1\bmod jD\) and \(2^{(q-1)/j}\equiv1\bmod q\). Each \(a\) corresponds to one \(q\). Using \(2X\) in place of \(X\) in the Chebotarev counting ranges below absorbs the harmless \(+1\), or equivalently use the exact upper endpoint \(jDX+1\). Sieve out divisibility by primes not dividing \(2jD\), up to \(z=X^{1/20}\). Every prime \(a>z\) survives, so
\[
                  M_{j,D}(X)\le S(\mathcal A,\mathcal P,z)+z,
\]
where \(\mathcal P\) is the set of primes not dividing \(2jD\), and \(S\) denotes the ordinary upper-bound sieve count.

For squarefree \(e\le z^2\) coprime to \(2jD\), the elements \(a\in\mathcal A\) divisible by \(e\) correspond exactly to primes \(q\le jDX+1\) splitting completely in
\[
                 L_{j,De}=\mathbb Q(2^{1/j},\zeta_{jDe}).
\]
Indeed \(q\equiv1\bmod jDe\) forces the cyclotomic splitting condition, and \(2^{(q-1)/j}\equiv1\bmod q\) is precisely the \(j\)-th power residue condition under this congruence. All these primes are unramified in the indicated field: a prime \(q\) in the congruence class is greater than \(jDe\) (apart from the impossible prime \(q=1\)), and is odd except possibly the single prime 2 when the modulus is 1, which may always be discarded. The ramified primes of these radical fields divide \(2jDe\).

For \(j\mid m\) the degree \(n_{j,m}=[\mathbb Q(2^{1/j},\zeta_m):\mathbb Q]\) is \(j\varphi(m)\), divided by 2 exactly when \(j\) is even and \(8\mid m\); the lower bound and this formula also follow from Moree–Stevenhagen (2000), §3, Eq. (3.1). As \(e\) is odd and coprime to \(jD\), the possible quadratic factor does not change, and
\[
                           n_{j,jDe}=\varphi(e)n_{j,jD}.
\]
Murata–Pomerance Lemma 4 under GRH, applied with parameters \(j,De,DX\) (or to the exact endpoint \(jDX+1\)), therefore gives
\[
 \#\mathcal A_e=
 \frac{\operatorname{li}(jDX+1)}{n_{j,jD}\varphi(e)}
 +O\left((jDX)^{1/2}\log(2jDX)+j^2De\log(2jDe)\right).
\]
The uniform form of the error is exactly that of their Lemma 4. The same estimate at \(e=1\) shows that the main term here is \(\#\mathcal A/\varphi(e)\) up to an error satisfying the same bound. Thus the local sieve density at a sieving prime \(\ell\nmid2jD\) is \(1/(\ell-1)\), just as in their Lemma 5.

First suppose \(D\) is a power of 2 and \(jD\le K(X)=X^{o(1)}\). Uniformly for all allowed \(e\le z^2=X^{1/10}\), the Chebotarev error is \(O(X^{1/2+o(1)})\), since \(j^2 D e\le (jD)^2 X^{1/10}\). Applying the same Selberg upper-bound sieve as Murata–Pomerance Lemma 5 (their cited Halberstam–Richert Theorem 5.2), with excluded primes dividing \(2jD\) rather than \(j\), gives
\[
 S(\mathcal A,\mathcal P,z)
 \ll \frac{2jD}{\varphi(2jD)}\frac{\#\mathcal A}{\log z}
      +\sum_{e\le z^2}\mu^2(e)3^{\omega(e)}O(X^{1/2+o(1)}).
\]
Here the change in the excluded-prime product is exactly the indicated \(2jD/\varphi(2jD)\), and the sieve dimension and the error weights are unchanged because all allowed local densities are \(1/(\ell-1)\) at odd primes. Using \(\sum_{e\le z^2}\mu^2(e)3^{\omega(e)}\ll z^2(1+\log z)^2\), as in their proof, bounds the last term by \(X^{3/5+o(1)}\). The count of prime \(a\le z\) is negligible as well.

The unsieved main term satisfies \(\#\mathcal A\ll DX/(\varphi(jD)\log X)+X^{1/2+o(1)}\). Since \(D\) is a power of 2, \(\varphi(jD)\ge(D/2)\varphi(j)\) and \(2jD/\varphi(2jD)\le2jD/\varphi(jD)\). We conclude uniformly
\[
 M_{j,D}(X)\ll\frac{X}{(\log X)^2}\frac{j}{\varphi(j)^2}
                    +X^{3/5+o(1)}       \quad(jD\le K(X)).      \tag{2}
\]
All constants in the main term are absolute, and the uniform \(o(1)\) in the error uses only the subpower bound on \(K(X)\).

For a fixed \(D\) not necessarily a power of 2, use exactly the same argument with \(j\le X^\epsilon\), \(0<\epsilon\le1/10\). The Chebotarev error is at most \(X^{11/20+o(1)}\) (the second error term is at most \(X^{3/10+o(1)}\)); after the sieve it is \(X^{13/20+o(1)}\) per pair. The main term is again at most a constant depending only on \(D\) times \(X j/(\varphi(j)^2(\log X)^2)\), using \(\varphi(jD)\ge\varphi(D)\varphi(j)\). Summing the error over \(j\le X^{1/10}\) gives \(X^{3/4+o(1)}=o(\pi(X))\). This proves the requisite fixed-\(D\) version of (2).

## 3. Summing all colors

The elementary mean bound
\[
                      \sum_{j\le J}\frac{j}{\varphi(j)^2}
                                      \ll1+\log J               \tag{3}
\]
follows by expanding \(j/\varphi(j)^2=j^{-1}\sum_{d\mid j}g(d)\), where \(g\) is supported on squarefree integers, multiplicative there, and \(g(p)=(1-1/p)^{-2}-1\ll1/p\). Summation by divisors bounds the left side by \((1+\log J)\sum_d g(d)/d\), and the last sum converges by its Euler product.

If a prime rank \(r\le X\) is bad in (1), there are some \(D=2^s\) and native prime \(q\le rK(r)\le rK(X)\) with \(q=jDr+1\). Necessarily \(jD<K(X)\), and this pair is counted by \(M_{j,D}(X)\). Summing (2) over \(D=2^s\le K(X)\), \(j\le K(X)/D\), costs only \(X^{o(1)}\) error terms, and (3) bounds the number of bad prime \(r\) by
\[
 \ll \frac{X}{(\log X)^2}
       \sum_{2^s\le K(X)}\!\left(1+\log\frac{K(X)}{2^s}\right)
       +X^{3/5+o(1)}
 \ll \frac{X(1+\log K(X))^2}{(\log X)^2}+X^{3/5+o(1)}.
\]
This is \(o(\pi(X))\) because \(\log K(X)=o(\sqrt{\log X})\), proving (1). Every larger \(D>K(X)\) is automatically irrelevant at this height since \(q\ge Dr+1\). The same estimate gives an \(O(\kappa^2)\) upper relative density of bad primes for \(K(X)=\exp(\kappa\sqrt{\log X})\) with any fixed \(\kappa>0\).

For the fixed finite menu \(D_i\), a bad rank has \(j\le X^\epsilon\). Apply the fixed-\(D_i\) variant of (2) and (3), giving \(O_{D_i}(\epsilon X/\log X)+o(\pi(X))\) bad prime \(r\) for each \(D_i\). A finite sum proves the stated fixed menu variant, with the \(o\)-term taken as \(X\to\infty\) for each fixed \(\epsilon\). The implied coefficient on \(\epsilon\) depends only on the fixed menu and is bounded in \(\epsilon\in(0,1/10]\). In particular for a sufficiently small positive fixed \(\epsilon\), both the ranks \(r\) and \(2r\) have all their native prime divisors above the polynomial cutoff on a positive lower relative density of prime \(r\).

## 4. Consequences for actual squarefree seeds and precise limitations

For an odd prime \(r\), every prime divisor of \(2^r-1\) has native order \(r\). Thus on the density-one prime rows of (1), \(2^r-1\) has **no** prime divisor (and hence no square divisor) below \(rK(r)\). The fixed-rank \(D=1\) polynomial statement follows as already noted from Murata–Pomerance Theorem 3.

For fixed \(s\ge0\), let \(F_s=2^{2^s}+1\). If \(r\) is odd and prime,
\[
 2^{2^s r}+1=F_s\,\Phi_{2^{s+1}r}(2).
\]
Any prime divisor of the cyclotomic factor outside the native order \(2^{s+1}r\) is the largest prime divisor of the index \(2^{s+1}r\), namely \(r\) (the elementary intrinsic cyclotomic divisor rule, or Murata–Pomerance Lemma 1). If \(r\nmid F_s\), that intrinsic factor cannot occur: its order \(2^{s+1}\) would imply \(2^{2^s}\equiv-1\bmod r\). For a fixed squarefree seed \(F_s\), omit the finitely many primes \(r\mid F_s\). All factors of the cyclotomic limb are then native, and its support is disjoint from the seed because the prime orders of the seed divide \(2^{s+1}\). Hence on the density-one prime rows (1), the actual integer \(2^{2^s r}+1\) is squarefree at every prime \(p\le rK(r)\). This conclusion holds simultaneously for any fixed finite collection of squarefree seeds. The fixed-menu version gives a polynomial cutoff \(r^{1+\epsilon}\) on a positive lower proportion for any such finite collection.

No hypothesis that a prime is ordinary was used in the native sieve, so potential *unknown* base-2 Wieferich owners below the cutoff are excluded as well. For arbitrary growing \(s\) the native-order conclusion always holds uniformly, but one may not infer that the full integer is squarefree below the cutoff unless the seed is squarefree and intrinsic overlaps have been checked. Neither a fixed-seed limb with no square owners above the cutoff, nor infinitely many fully squarefree terms of any fixed shifted sequence, is established here. For shifts \(c=2^v\) the odd-prime conclusions transfer by \(2^n\pm2^v=2^v(2^{n-v}\pm1)\), but if \(v\ge2\) the factor \(2^v\) already blocks squarefreeness.


## 5. An unconditional simultaneous near-\(r\log r\) cutoff

The same all-color native conclusion (1) holds **unconditionally** if \(K(X)\) is nondecreasing with \(K(X)=o(\log X)\). For example one may take \(K(X)=\log X/\log\log X\) for large \(X\). At \(K(X)=\kappa\log X\) the upper relative density of exceptions is \(O(\kappa)\) with an absolute implied constant, so a sufficiently small positive fixed \(\kappa\) gives positive lower density. This includes unknown Wieferich primes below this height on the actual prime-exponent native limbs, with no use of the Ogarko preprint or GRH.

Indeed the necessary condition \(q=jDr+1\) with \(r,q\) prime suffices here. Write \(m=jD\), \(z=X^{1/20}\), and count integers \(1\le r\le X\) with \(r,mr+1\) both prime. If \(m\) is odd then no odd prime \(r\) can work, because \(mr+1>2\) is even; discard \(r=2\). Assume \(m\) even. The integers \(r>z\) in the pair count have \(r(mr+1)\) free of prime factors at most \(z\). The omitted \(r\le z\) contribute at most \(z\) per \(m\). For each prime \(\ell\le z\) the number of forbidden classes modulo \(\ell\) is
\[
 \nu_m(\ell)=
 \begin{cases}
  1,&\ell\mid m,\\
  2,&\ell\nmid m.
 \end{cases}
\]
For squarefree \(d\) the CRT gives exactly \(\nu_m(d)=\prod_{\ell\mid d}\nu_m(\ell)\) classes, with count \(X\nu_m(d)/d+O(\nu_m(d))\) in the interval. This is a uniform estimate, independent of the size of \(m\).

Apply the [Selberg upper-bound sieve, Theorem 13.1 with (13.2.5) and the \(|\lambda^+(d)|\le3^{\omega(d)}\) bound](https://kskedlaya.org/ant/chap-selberg.html), with level \(z^2\), to these residue counts. Its main denominator is
\[
 H_m(z)=\sum_{d<z}\mu^2(d)\prod_{\ell\mid d}
                         \frac{\nu_m(\ell)}{\ell-\nu_m(\ell)} .
\]
All prime factors of \(d<z\) automatically belong to the sieve range. The error is
\(\ll\sum_{d\le z^2}\mu^2(d)3^{\omega(d)}2^{\omega(d)}
 \ll z^2(1+\log z)^5\), by comparison to the six-fold divisor function on squarefree integers. The latter elementary sum bound follows by summing the ordered six-tuples with product at most \(z^2\).

For a uniform lower bound on \(H_m(z)\), compare to the fixed baseline \(m=2\). Its multiplicative squarefree summands have local value \(h_2(2)=1,\ h_2(\ell)=2/(\ell-2)\) for odd \(\ell\); the standard dimension-two estimate \(H_2(z)\gg(\log z)^2\) follows, for example, from the fixed-local-density formula in [Kedlaya, §14.2](https://kskedlaya.org/ant/chap-selberg2.html), with \(g(2)=1/2,\ g(\ell)=2/\ell\) for odd \(\ell\). The hypotheses there follow from Mertens' theorem and \(\sum_\ell(\log\ell)/\ell^2<\infty\). For every even \(m\) the baseline local summand differs only at odd \(\ell\mid m\), where the new value is \(1/(\ell-1)\) and the difference is \(\Delta_\ell=\ell/[(\ell-2)(\ell-1)]\). Expanding the squarefree products as a divisor convolution with these nonnegative differences, and dropping the coprimality inside the convolution, gives
\[
 H_2(z)\le H_m(z)\prod_{\substack{\ell\mid m\\\ell>2}}(1+\Delta_\ell)
 \ll H_m(z)\prod_{\substack{\ell\mid m\\\ell>2}}
                         \frac{\ell-1}{\ell-2}.
\]
For the last inequality the ratio of the two local factors is \(1+1/(\ell-1)^2\), whose product over all odd primes converges. Thus the absolute uniform pair bound is
\[
 \#\{r\le X:r,mr+1\text{ both prime}\}
 \ll\frac{X}{(\log X)^2}
         \prod_{\substack{\ell\mid m\\\ell>2}}\frac{\ell-1}{\ell-2}
       +X^{1/10}(1+\log X)^5 .
\]
This comparison avoids any implied constant depending on the even integer \(m\).

For \(D\) a power of 2 the product here for \(m=jD\) depends only on \(j\). Its mean over \(j\le J\) is \(O(J)\): expand as \(\sum_{d\mid j}u(d)\), with \(u\) multiplicative on squarefree odd integers, \(u(\ell)=1/(\ell-2)\), and use \(\sum_d u(d)/d<\infty\). Therefore the sum of pair bounds over \(D=2^s\le K(X)\), \(j\le K(X)/D\) is
\[
 \ll \frac{K(X)X}{(\log X)^2}
       + K(X)X^{1/10}(1+\log X)^5,
\]
since \(\sum_{s\ge0}2^{-s}=2\) and the number of pairs \((j,D)\) in range is at most \(2K(X)\). For \(K(X)=O(\log X)\) the second term is negligible versus \(\pi(X)\). Every bad rank still entails such a pair, as in §3. This proves the unconditional density statements and the corresponding actual squarefree-seed limited-height consequences of §4.
