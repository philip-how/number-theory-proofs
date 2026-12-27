# Native ordinary companion mass on prime-rank dyadic rows

AI-assisted partial proof, 27 December 2026. This note concerns actual primitive prime divisors and actual multiplicities in the fixed \(+1\) sequence. It gives an unconditional quadratic-height ordinary companion theorem, an unconditional relative-density-one mass bound for residual indices without an intermediate divisor, and a stronger all-native mass bound assuming the explicitly stated Dedekind GRH. No cofactor representation or signed-digit hypothesis is used. No unrestricted singleton square-owner exclusion is claimed.

All logarithms below are natural. Fix a dyadic integer \(P=2^s\ge1\), put \(C=2P\), \(F=2^P+1\), and let \(r>F\) be odd prime. Define the actual primitive row
\[
 M_r=\frac{2^{Pr}+1}{2^P+1}.
\]
Every prime factor \(q\) of \(M_r\) has exact order \(\operatorname{ord}_q(2)=Cr\), and \(q=1+Cr t\) for some positive integer \(t\). This follows because the order divides \(2Pr\) but not \(Pr\), and hence is either \(2P\) or \(2Pr\); primes of order \(2P\) occur entirely in the fixed seed \(F\) with unchanged multiplicities by LTE because \(r\nmid F\). No seed prime remains in \(M_r\). In particular every native prime \(q\) determines its rank \(r\) uniquely for the fixed \(P\).

## 1. An unconditional pointwise quadratic-height companion

Define the effective congruence factor
\[
 \rho_P=\begin{cases}
 2 & P=1,2,\\
 2P & P\ge4.
 \end{cases}
\]
If the actual native factorization has just one repeated prime \(p\),
\[
 M_r=p^e Q,\qquad e\ge2,\quad Q\text{ squarefree},\quad (p,Q)=1,
\]
and the actual ordinary residual mass satisfies \(\log Q\ge\eta r\) for fixed \(\eta>0\), then some actual exact-once native factor \(q\mid Q\) satisfies
\[
 \boxed{\ q\ge(5\eta\rho_P/16-o(1))\,r^2.\ }                    \tag{1}
\]
With the standard elementary Brun–Titchmarsh theorem alone the constant is \(\eta\rho_P/4-o(1)\). The slightly stronger displayed form uses the classical unconditional fixed-progression improvement at moduli of size approximately the square root of the prime height.

Here are the precise native residue classes. Since \(q-1=Crt\), Euler's criterion gives
\[
 (2/q)=2^{(q-1)/2}\equiv (-1)^t\pmod q.
\]
For \(P\ge4\), \(q\equiv1\pmod8\), hence \((2/q)=+1\), so \(t\) is even and \(q\equiv1\pmod{4Pr}\). This one reduced residue class has modulus totient \(2P(r-1)\). For \(P=2\), simply use \(q\equiv1\pmod{4r}\), with modulus totient \(2(r-1)\). For \(P=1\), \(q=1+2rt\). If \(t\) is even, \((2/q)=+1\) and \(q\equiv1\pmod4\) imply \(q\equiv1\pmod8\), so \(4\mid t\), equivalently \(q\equiv1\pmod{8r}\). If \(t\) is odd, \((2/q)=-1\) and \(q\equiv3\pmod4\) imply \(q\equiv3\pmod8\). Together with \(q\equiv1\pmod r\), this gives one other reduced residue class modulo \(8r\). Thus in this case use two classes and modulus totient \(4(r-1)\). In all cases the modulus totient divided by the number of classes is \(\rho_P(r-1)\).

For a fixed \(\kappa>0\), take \(y=\kappa r^2\). The modulus above is a fixed integer times \(r\), so its logarithm divided by \(\log y\) tends to \(1/2\). As recorded in J. Maynard, *On the Brun–Titchmarsh theorem*, Acta Arithmetica 157 (2013), p. 250, equations (1.5)–(1.6), https://www.impan.pl/shop/publication/transaction/download/product/83060, the classical uniform fixed-progression bound in this range is
\[
 \pi(y;m,a)\le (8/(6-7\theta)+o(1))\frac{y}{\varphi(m)\log y},
 \qquad \theta=\frac{\log m}{\log y}\in[9/20,2/3].
\]
It applies to the indicated fixed reduced classes and tends to constant \(16/5\). Hence the sum of \(\log q\) over all possible native primes at most \(y\), certainly including the actual exact-once primes there, is at most
\[
 \frac{(16/5+o(1))\,y}{\rho_P(r-1)}
 =\left(\frac{16\kappa}{5\rho_P}+o(1)\right)r .
\]
For fixed \(\kappa<5\eta\rho_P/16\) this is smaller than \(\log Q\), which is the sum of \(\log q\) over its distinct prime factors. Thus at least one actual exact-once prime exceeds \(y\), proving (1). The standard Montgomery–Vaughan bound (Theorem 1.1 in the same source) has constant \(2/(1-\theta)\), tending to 4, and proves the weaker claim stated above.

In particular, if the repeated part is \(p^e\) with \(e\log p=o(r)\), then \(\log Q=(P\log2+o(1))r\). For \(P\ge4\), (1) consequently gives \(q\ge(5\log2/8-o(1))n^2\) in terms of \(n=Pr\). For \(P=1\) the same constant results; for \(P=2\) it is \(5\log2/16\) instead. There is no upper bound on \(e\) or the number of simple prime factors, except for the stated residual mass; the assumption of a singleton may be replaced by any collection of repeated prime factors whose removal leaves the indicated logarithmic mass in exact-once primes. It is their actual multiplicity one that lets us identify \(\log Q\) with the sum of first-copy logarithms.

## 2. Relative-density-one mass bound: statement

Fix any \(\varepsilon>0\) and put
\[
 f(x)=\frac{\log x}{(\log\log x)^{1+\varepsilon}}\quad (x\text{ sufficiently large}),
\]
or more generally take a slowly varying increasing \(f\ge1\) with \(f(X)\log\log X=o(\log X)\) and bounded dyadic ratio. Fix \(A\ge4\).

We prove unconditionally that, on a relative-density-one set of prime ranks \(r\),
\[
 \sum_{\substack{q\mid M_r,\ q\le r^2 f(r)\\
 t=(q-1)/(Cr)\ \text{has no divisor in }[(\log r)^A,r^{1/4}]}}
       \log q=o(r).                                             \tag{2}
\]
The sum is over distinct actual primes, regardless of multiplicities. Thus if the actual ordinary residual of a singleton has linear logarithmic mass, either some exact-once prime exceeds \(r^2f(r)\), or its first-copy mass below this cutoff is, up to \(o(r)\), carried by primes having an intermediate divisor of their residual index (therefore splitting completely in one of the associated actual Kummer fields described below). This arithmetic alternative imposes no profile assumption on cofactor digits or number of factors.

Assume in addition the Riemann hypothesis for the Dedekind zeta functions of the fields
\[
 K_d=\mathbb Q(\zeta_d,\,2^{1/d})\qquad(d=1,2,\ldots).
\]
Under this specific GRH input the stronger bound holds, on a relative-density-one set of prime ranks:
\[
 \boxed{\quad \sum_{\substack{q\mid M_r\\q\le r^2 f(r)}}\log q=o(r).\quad}       \tag{3}
\]
Consequently on those ranks, whenever the actual repeated-prime part leaves an ordinary residual logarithmic mass \(\ge\eta r\), the row contains at least one genuine exact-once native prime
\[
 \boxed{\quad q>r^2\,\frac{\log r}{(\log\log r)^{1+\varepsilon}}.\quad}        \tag{4}
\]
In particular this applies to every actual singleton of depth \(e\ge2\) with \(\log(M_r/p^e)\ge\eta r\). The result is not a claim that most rows have a singleton, or that all square owners leave linear ordinary residual mass. It leaves both a near-maximal repeated part and unrestricted owners possible.

## 3. No-intermediate-divisor branch: entirely unconditional

Work with prime ranks \(r\in[X,2X]\). Put
\[
 Y=4X^2 f(2X),\quad T=\lceil Y/(CX)\rceil,\quad
 W=(\log(2X))^A,\quad D=X^{1/4}.
\]
For large \(X\), \(T\asymp_P X f(X)\), \(W^2<D\), and the interval \([W,D]\) is contained in every \([(\log r)^A,r^{1/4}]\) in the dyad. A native \(q\le r^2 f(r)\) obeys \(q\le Y\) and \(t=(q-1)/(Cr)\le T\). If its \(t\) has no divisor in the larger rank-dependent interval in (2), then it has none in the common interval \([W,D]\) either. We use this latter, weaker exclusion for an upper bound.

Let \(\mathcal T\) be the integers \(t\le T\) without any divisor in \([W,D]\). They have the exact necessary decomposition \(t=mu\), where \(m<W\) and all prime divisors of \(u\) exceed \(D\). Indeed each prime factor of \(t\) must be either \(<W\) or \(>D\); multiply its prime factors \(<W\) with multiplicity. If their product reached \(W\), the first partial product reaching \(W\) would be smaller than \(W^2<D\), an excluded divisor. Take \(m\) to be their full product and \(u=t/m\). Such a rough \(u\le T\) has at most five prime factors counted with multiplicity for large \(X\), since \(D=X^{1/4}\) and \(T\ll X\log X\). In particular \(u/\varphi(u)=O(1)\) uniformly, with the usual value 1 for \(u=1\).

The standard upper-bound sieve for rough integers states that the number of positive \(D\)-rough integers at most \(V\) is \(O(V/\log D)\) whenever \(V\ge D\) (uniform absolute constant); it follows from Selberg's elementary sieve, or for example \(V\ge X^{1-o(1)}\), \(D=X^{1/4}\) here one may choose Selberg weights at level \(z=X^{1/32}\le D\), use normalizer \(\gg\log z\), and residue errors \(O(z^4)\ll V/\log X\). The possible \(m<W\) have \(T/m\gg X^{1-o(1)}\). Thus
\[
 \sum_{t\in\mathcal T}\frac{t}{\varphi(t)}
 \ll \sum_{m<W}\frac{m}{\varphi(m)}
                 \frac{T}{m\log D}
 \ll \frac{T\log(2W)}{\log X}.                       \tag{5}
\]
The last bound follows from \(\sum_{m<W}1/\varphi(m)\ll\log(2W)\); for completeness \(m/\varphi(m)=\sum_{d|m}\mu^2(d)/\varphi(d)\) gives \(\sum_{m\le z}m/\varphi(m)\ll z\) by the convergent series \(\sum_d\mu^2(d)/(d\varphi(d))\), and partial summation gives the stated bound.

For each fixed \(t\ge1\), count the primes \(r\in[X,2X]\) such that \(q=1+Crt\) is prime, regardless of its order. The standard uniform dimension-two upper sieve gives
\[
 \#\{r:\ r,\ 1+Crt\text{ both prime}\}
 \ll_P \frac{X}{(\log X)^2}\frac{t}{\varphi(t)}.       \tag{6}
\]
This is the same uniform two-linear-form sieve used in proofs/fermat-prime-rank-lowword-sieve.md, §1. To recall the details: at every odd auxiliary prime \(\ell\nmid t\) two distinct residue classes of \(r\) are forbidden; if \(\ell\mid t\) just one is forbidden, since \(C=2P\) is a power of two. Selberg normalizer with polynomial level \(z=X^\delta\) for a small fixed \(\delta>0\) is \(\gg (\log z)^2/(t/\varphi(t))\). Restricting the normalizer Euler product to auxiliary primes \(\le z^{1/8}\) and retaining a fixed fraction of divisors \(\le z\) by Markov on their logarithm proves this, since inclusion weights \(\nu(\ell)/\ell\le2/\ell\), and the local singular correction is
\(\prod_{\ell\mid t,\ell>2}(\ell-1)/(\ell-2)\ll t/\varphi(t)\).
The latter inequality follows from the convergence of the product of \((\ell-1)^2/(\ell(\ell-2))\). The standard Selberg weights at squarefree \(d\le z\) are bounded by \(d\); the residue errors for modulus \([d_1,d_2]\) are at most \(\nu([d_1,d_2])\le[d_1,d_2]\), giving total error \(O(z^6)\). Choosing \(\delta\) sufficiently small absorbs this into \(X/\log^2 X\). All counted prime values exceed \(z\), and the residue errors do not depend on the magnitude of \(t\). This proves (6) uniformly.

Each pair contributes at most \(\log Y\ll\log X\) of first-copy logarithmic mass. Combining (5) and (6),
\[
 \sum_{r\in[X,2X]\ {\rm prime}}
 \sum_{\substack{q\mid M_r,\ q\le r^2 f(r)\\
                 t\text{ has no divisor in the rank-dependent interval}}}
 \log q
 \ll_P \frac{XT\log(2W)}{(\log X)^2}
 \ll_{P,A}\frac{X^2 f(X)\log\log X}{(\log X)^2}
 =o(X^2/\log X).                                     \tag{7}
\]
The last equality is exactly the stipulated \(f(X)\log\log X=o(\log X)\). By Markov, one may omit an \(o(1)\) relative proportion of the \( \asymp X/\log X\) prime ranks in each dyad so that the individual sums in (2) are \(o(r)\); for instance use any positive threshold tending to zero more slowly than the ratio of the bound (7) to \(X^2/\log X\). Summation over dyads gives one relative-density-one set. No GRH has been used.

## 4. Intermediate-divisor branch: the precise Dedekind GRH input

Suppose a native prime \(q\le Y\) has \(d\mid t\) in \([W,D]\). Then \(d\mid q-1\) and \(2^{(q-1)/d}\equiv1\bmod q\): in the latter congruence \((q-1)/d=Cr(t/d)\) is a multiple of its exact order. In the cyclic group \(\mathbb F_q^\times\), this is equivalent to 2 being a \(d\)-th power. Since \(q>Cr\gg X>D\), it is unramified in the splitting field \(K_d=\mathbb Q(\zeta_d,2^{1/d})\); the polynomial \(X^d-2\) splits completely modulo \(q\), as does \(X^d-1\). Thus \(q\) splits completely in \(K_d\).

The needed degrees and discriminants are uniform. Put \(E_d=\mathbb Q(\zeta_d)\), \(\theta=2^{1/d}\), and \(\delta_d=[K_d:E_d]\). Kummer theory gives \(\delta_d\mid d\) and \(\theta^{\delta_d}\in E_d\). If \(d/\delta_d>2\), the real pure field \(\mathbb Q(2^{1/(d/\delta_d)})\) would be a nonnormal subfield of an abelian extension: its polynomial is Eisenstein and it has nonreal conjugates. Impossible. Hence
\[
 n_d=[K_d:\mathbb Q]\ge d\varphi(d)/2.                          \tag{8}
\]
For the discriminant bound, the monic minimal polynomial of \(\theta\) over \(E_d\) divides \(X^d-2\) in \(\mathcal O_{E_d}[X]\), and its discriminant divides that of \(X^d-2\) by the product-discriminant identity. The relative field discriminant divides the polynomial discriminant. Thus, writing \(\Delta_d\) for absolute field discriminant,
\[
 \frac{\log\Delta_d}{n_d}
 \le \frac{\log|\operatorname{disc}E_d|}{[E_d:\mathbb Q]}
      +\frac{\log(d^d\,2^{d-1})}{\delta_d}
 \ll \log(2d).                                          \tag{9}
\]
Here the first summand is at most \(\log d\) by the cyclotomic discriminant formula, and \(\delta_d\ge d/2\) handles the second. The case \(d=1\) is harmless and not needed in the large-divisor sum.

Assume GRH for \(\zeta_{K_d}\). The uniform prime ideal theorem in L. Grenié and G. Molteni, *Explicit versions of the prime ideal theorem for Dedekind zeta functions under GRH*, primary https://arxiv.org/pdf/1312.4463 (v4, 17 Sep 2015), Corollary 1.2, equation (1.5), gives
\[
 |\psi_{K_d}(Y)-Y|
 \le \sqrt Y\big[(\log Y/(2\pi)+2)\log\Delta_d
                +((\log Y)^2/(8\pi)+2)n_d\big],\qquad Y\ge100 .
\]
Here \(\psi_{K_d}\) is the sum of \(\log N\mathfrak p\) over prime-ideal powers of norm at most \(Y\). Every unramified completely split \(q\le Y\) contributes \(n_d\log q\) to this nonnegative sum. Hence after dividing by \(n_d\) and using (8)–(9),
\[
 \sum_{\substack{q\le Y\\q\ {\rm splits\ completely\ in}\ K_d}}\log q
 \le \frac{2Y}{d\varphi(d)}+O\big(\sqrt Y(\log Y)^2\big)          \tag{10}
\]
with absolute uniform implied constants for \(W\le d\le D\le Y\). This avoids an uncontrolled dependence on the degree of a growing Kummer field.

Every native \(q\) determines its \(r\) uniquely for this fixed color. Consequently the sum of the first-copy logarithmic mass of actual intermediate-divisor native primes over all \(r\in[X,2X]\) is bounded by the sum of (10) over all possible \(d\). Multiple counting of a prime across several \(d\) only increases this upper bound. As in section 3, \(\sum_{j\le z}j/\varphi(j)\ll z\), so dyadic summation gives \(\sum_{d\ge W}1/(d\varphi(d))\ll 1/W\). Thus (10) yields
\[
 O\left(\frac{Y}{W}+D\sqrt Y(\log Y)^2\right).
\]
Now \(Y\asymp X^2 f(X)\), \(W=(\log(2X))^A\) with \(A\ge4\), and \(D=X^{1/4}\). Since \(f(X)\ll\log X\), both terms are \(o(X^2/\log X)\). Combining this bound with (7), and applying the same Markov/dyadic argument, proves (3).

Finally if actual exact-once primes carry log mass \(\ge\eta r\), (3) cannot accommodate all those primes below its cutoff, so at least one exceeds it. This proves (4). The GRH assumption is used only in (10), not in the pointwise companion theorem or the no-intermediate-divisor branch.

## 5. Limits and comparison

This is a direct mass theorem for actual prime support, not a statement about candidate binary representations. It is also distinct from a raw count of ordinary primes in arithmetic progressions: uniqueness of each native rank lets one union-bound the intermediate Kummer splitting primes globally, rather than requiring an ineffective or nonuniform Chebotarev theorem in progressions of growing modulus. Without the Dedekind GRH input, this splitting-supported branch is not removed by the argument; ordinary Brun–Titchmarsh alone sums a divergent harmonic divisor contribution and does not give the needed mass saving. Even under GRH, the theorem merely forces actual simple companions on singleton rows with large ordinary residual mass, not the absence of the singleton. It gives no conclusion if the repeated-prime part exhausts all but sublinear log mass.
