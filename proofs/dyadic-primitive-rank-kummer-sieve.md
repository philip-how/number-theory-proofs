# Polynomial gaps for all primitive prime divisors on prime dyadic ranks

*AI-assisted proof note. The Chebotarev input uses the independently Lean-checked Dedekind ERH theorem. The argument excludes real primitive divisors, including real square divisors, below a polynomial threshold, not at all heights.*

Fix a dyadic color \(s\ge0\) and put \(a=2^{s+1}\). For prime \(r\in[R,2R]\), let a row be bad if an odd prime \(p\le r^{1+\delta}\) divides \(2^{2^s r}+1\) with \(\operatorname{ord}_p(2)=ar\). If \(0<\delta<1/3\), the upper limit of the bad fraction of prime rows is at most
\[
 \min\left(1,C_s\log\frac{1+\delta}{1-3\delta}\right),\qquad
 C_0=1,\quad C_1=2,\quad C_s=1\ (s\ge2).
\]
The same bound with constant 1 holds for \(2^r-1\) with exact rank \(r\). Thus, for example, at \(\delta=0.10\) the lower proportion of rows with **no** such prime below \(r^{1.1}\) exceeds \(54\%\) in every fixed color except \(s=1\), and exceeds \(9\%\) in that color. The corresponding positive-density exponent increments are any strictly below \(0.18769096\) and \(0.10909912\).

For any \(K=R^{o(1)}\), all but \(o(R/\log R)\) prime rows have no such prime up to \(arK\), for any fixed color. Other refinements below allow larger cutoffs for structured residual indices. For large prime \(r\), all nonseed primes in the plus row have exact rank \(ar\); the seed factors of \(2^{2^s}+1\) are not part of this result.

The Kummer/upper-sieve approach is due to [Murata and Pomerance, Theorem 3 and Lemma 5](https://math.dartmouth.edu/~carlp/PDF/murata4.pdf), who already obtained a qualitative prime-exponent Mersenne bound. The calculation here optimizes their sieve using the exact 2-adic split-minus-nonsplit test and evaluates the constants for all fixed dyadic colors.

## Exact splitting conditions

Write \(p=1+akr\). For a fixed \(k\), sieve dummy integers \(t\in[R,2R]\) with \(p=1+akt\) prime and with the specified Kummer condition. Set \(q=ak\); then for squarefree \(d\), \(d\mid t\) means \(p\equiv1\bmod qd\). Write
\[
                    E_j(m)=\mathbb Q(\zeta_m,2^{1/j}).
\]
The test \(2^{at}\equiv1\bmod p\) is complete splitting of \(p\) in \(E_k(qd)\). The condition \(2^{at/2}\not\equiv1\bmod p\) is exclusion of complete splitting in \(E_{2k}(qd)\). For prime \(t=r\), their conjunction gives exact order \(ar\) except for the bounded primes of order \(a\); those are irrelevant in the window. For the minus row \(a=1\) and use only the split test in \(E_k(kd)\); the only possible lower rank is 1, impossible for an odd prime dividing \(2^r-1\).

For \(j\mid m\) the relative degree of \(E_j(m)\) over \(\mathbb Q(\zeta_m)\) is \(j\), except when \(j\) is even and \(8\mid m\), in which case it is \(j/2\). In fact if the relative Kummer degree is \(D\mid j\), then \(2^{D/j}\) lies in the cyclotomic field. No positive pure radical \(2^{1/h}\), \(h\ge3\), lies there: its real field is irreducible by Eisenstein and nonnormal, whereas every subfield of an abelian extension is normal. The quadratic case \(\sqrt2\) belongs exactly when \(8\mid m\). The relative discriminant bound from \(X^D-2\) or \(X^D-\sqrt2\) gives \(\log \operatorname{rd}(E_j(m))\ll\log(jm)\). The split-prime form of [Grenié–Molteni, Corollary 1.2](https://sites.unimi.it/molteni/research/papers-pdf/44-molteni-An_explicit_Chebotarev_density_theorem_under_GRH.pdf) therefore counts complete splits up to \(Y\asymp kR\) by \(\operatorname{Li}(Y)/[E_j(m):\mathbb Q]+O(\sqrt Y\log^2(jmY))\). The Dedekind hypothesis in that result is supplied by the [independently checked ERH theorem](https://math.mit.edu/~drew/erh/). The same error bound holds after subtraction of the nested split conditions.

For the main term use nominal mass \(2R/(\varphi(k)\log(qR))\); more precisely take the corresponding logarithmic-integral difference before converting to this upper bound. The local densities of \(d\mid t\) are multiplicative, with \(g(\ell)=\varphi(q)/\varphi(q\ell)\), except when indicated. Primes \(t=r\) are odd for large \(R\).

- For \(s\ge2\), \(p\equiv1\bmod8\) forces \(k\) even at an exact hit. The relative degrees are \(k/2\) and \(k\), so halve the nominal mass.
- For \(s=0\), even \(k\) must be divisible by 4, since \(v_2(k)=1\) would give \(p\equiv5\bmod8\) when 2 must be a square. With odd \(k\), squarefree \(d\) still leaves \(8\nmid qd\). In both retained parity cases the subtraction halves the nominal mass.
- For \(s=1\), even \(k\) again halves the mass. Odd \(k\) halves it for odd \(d\), and gives zero for even \(d\): in the latter case the two fields coincide by the degree formula. Thus set \(g(2)=0\) for this case.
- For the minus row \(q=k\) and \(k\) is even. The square condition forbids \(v_2(k)=2\). At \(v_2(k)=1\), squarefree \(d\) keeps \(8\nmid kd\), giving one half of the nominal mass; at \(v_2(k)\ge3\) use the full nominal mass.

## Sieve and mean constant

The Selberg upper-bound sieve with \(z<R\) gives \(X_k/G_q(z)\) plus an error bounded by
\(\sum_{d<z^2}3^{\omega(d)}|r_d|\), where \(X_k\) is the true main mass and \(r_d\) the Chebotarev error. Indeed the optimal Selberg coefficients have absolute value at most one: in the denominator \(G_q(z)\) sum \(ne\) with \(n<z/d\), \((n,d)=1\), \(e\mid d\), to get the numerator bound in Selberg's formula. Grouping the pairs of coefficients by their least common multiple gives \(3^{\omega(d)}\). The total error over \(k\le R^\beta\) is \(O(z^2 R^{1/2+3\beta/2}\log^{O(1)}R)\).

In the ordinary local model
\[
 \begin{split}
 G_q(z)&=\sum_{d<z}\mu^2(d)\prod_{\ell\mid d}\frac{g(\ell)}{1-g(\ell)}
          =A(q)\log z+O(1),\\
 A(q)&=C_2^{-1}\prod_{\substack{\ell\mid q\\\ell>2}}
                 \left(1-\frac1{(\ell-1)^2}\right),\qquad
 C_2=\prod_{\ell>2}\left(1-\frac1{(\ell-1)^2}\right).
 \end{split}
\]
The error is uniform in \(q\): convolve the summand with the inverse of \(1/n\), obtaining prime coefficients \(g/(1-g)-1/\ell\), prime-square coefficients \(-g/(\ell(1-g))\), and zero higher coefficients. The absolute logarithmic norm of these coefficients is uniformly bounded. For \(g(2)=0\) the leading constant is \(A(q)/2\). This cancels the initial halving for odd \(k\) at \(s=1\). Notice \(A(ak)\) depends only on the odd prime divisors of \(k\).

The weight \(w(k)=1/(\varphi(k)A(ak))\) has harmonic mean coefficient \(b_0=1/2\) on \(v_2(k)=0\) and \(b_v=2^{-v}\) on \(v_2(k)=v\ge1\): explicitly for \(m\) odd,
\[
 w(2^vm)= C_2\,2^{\mathbf1_{v>0}-v}\,\frac1m
                 \prod_{\ell\mid m}\frac{\ell-1}{\ell-2}.
\]
Expand the product by squarefree divisors; the odd harmonic scale gives \(1/2\), and the mean Euler product \(\prod_{\ell>2}(1+1/(\ell(\ell-2)))\) cancels \(C_2\). Absolute convergence, including the logarithmic moment of this last divisor convolution, gives a bounded summed error over valuation classes. Applying the mass multipliers above gives total adjusted coefficient \(B_s=1/2\) for \(s=0\) or \(s\ge2\), \(B_1=1\), and \(B_{-}=1/2\) for the minus row. For example at \(s=0\) this is \((b_0+\sum_{v\ge2}b_v)/2\), and for minus it is \(b_1/2+\sum_{v\ge3}b_v\).

Divide \(k\le O(R^\delta)\) into finitely many exponent intervals \(R^\alpha<k\le R^\beta\), taking the first interval to include \(k=1\). On such an interval set \(z=R^{(1-3\beta)/4-\varepsilon}\), leaving an \(o(R/\log R)\) error. Partial summation gives adjusted weight sum divided by \(\log(qR)\) equal to \(B_s\int_\alpha^\beta dt/(1+t)+o(1)\). Divide the sieve count by \(R/\log R\), refine the finite partition and let \(\varepsilon\downarrow0\). The resulting bound is
\[
                 8B_s\int_0^\delta\frac{dt}{(1-3t)(1+t)}
                     =2B_s\log\frac{1+\delta}{1-3\delta}.
\]
Fixed factors in \(O(R^\delta)\) do not affect this limit. For \(k\le K=R^{o(1)}\), use a fixed exponent \(0<\log z/\log R<1/4\); the weight sum is \(O(1+\log K)=o(\log R)\), giving the density-one result.

## Structured residual indices and all colors

If \(T\) is a fixed set of residual indices with \(\#(T\cap[1,K])\ll K^\theta\), \(\theta<1\), then \(\sum_{k\in T}1/\varphi(k)<\infty\). For \(k\le R^\delta\) in \(T\), the error sum is \(O(z^2 R^{1/2+\delta(\theta+1/2)}\log^{O(1)}R)\). Thus a fixed small sieve exponent gives density-one exclusion throughout \(p\le r^{1+\delta}\) with residual \(k\in T\) whenever \(\delta<1/(1+2\theta)\). In particular square residuals are excluded up to \(r^{3/2-\varepsilon}\) on density-one prime rows. With no cardinality hypothesis beyond \(\sum_{k\in T,k\le R^\delta}1/\varphi(k)=o(\log R)\) the same density-one result holds for \(\delta<1/3\). Bounded numbers of prime factors of \(k\) are an example, by reciprocal-prime summation.

For simultaneous colors, write \(p=1+jr\) and \(j=2^u m\) with \(m\) odd. If the order is \(2^v r\) for any \(v\ge0\), \(2\) is an \(m\)-th power modulo \(p\). Count just complete splits in \(E_m(jd)\), whose relative degree is \(m\). Sieve as above for even \(j\), using nominal mass at most \(2R/(\varphi(m)\log(jR))\). The weight sum over \(j\le K\) is \(O((1+\log K)^2)\) by summing over \(u\) and odd \(m\). Taking \(\log K=o(\sqrt{\log R})\) yields density-one exclusion for every color simultaneously below \(rK\). None of these bounds reaches unrestricted primitive square witnesses at exponentially larger primes.
