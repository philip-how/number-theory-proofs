# Many late nonsquarefree factorial rows in actual primorial-divisor shifts

AI-assisted proof note, 21 December 2026. This is an integer multiplicative-cube theorem, not a Haar density calculation on additive translates. It does **not** settle all-good or eventual-all-good shifts in the unrestricted integers. For the factorial test sequences of Erdős #1102, the effective shift `c` corresponds to translating `n!+1` by `c−1` or `n!−1` by `c+1`.

## 1. Main statements

**Strongest quantitative versions.** Section 10 improves the elementary distinct-row failure exponent to any constant below `1/(8 log 2)` in `exp(−C log Y loglog Y)`. Section 11, using Lewko's 2026 incidence theorem, improves this further to `3/(22 log 2)`, with `3/(11 log 2)` for obtaining many witnessing primes. Section 12 obtains the larger coefficient `1/(6 log 2)` with an elementary cycle–forest moment estimate. Section 13 gives a different, stronger exceptional scale `exp(−Ω((log Y)^(6/5)/(loglog Y)^(17/5)))` at polylogarithmic row scales by hiding large prime products; Section 14 treats ordinary integer shifts with many medium prime factors. All concern classes of actual integer shifts, not a fixed all-good conclusion.

Put (P_5(Y)=\prod_{5\le p\le Y}p), where $p$ always ranges over primes. Let $c$ be uniform among its positive divisors, i.e. include each prime independently with probability $1/2$. There is a sufficiently large absolute constant $A_0$ such that, for large $Y$, put
\[
u=A_0\frac{\log\log Y}{\log\log\log Y},\qquad z=Y^{1/u}.
\]
All iterated logs here are natural. For every fixed $R>0$, outside (O_R(Y^{-R})) of the divisor probability, there are
\[
\gg z/\log z
\]
**distinct** row indices $n\in[z/2,2z]$ for which (n!+c) is nonsquarefree. All witnesses in this statement can be taken to be primes $p\mid c$, $p\in[z/2,z]$, with $p^2\mid n!+c$. There are also $\gg\sqrt z/\log z$ distinct witnessing primes outside the same exceptional proportion. The constants are absolute in the lower bounds, and may depend on $R$ in the exceptional count. One may instead use (z=\exp((\log Y)^\beta)) for any fixed $0<\beta<1$.

In particular the proportion of all-good shifts in this actual divisor cube is (O_R(Y^{-R})) for every fixed $R$; even the fraction that passes every row at or above (z/2) through (2z) obeys this bound. This does not preclude a divisor shift from being eventually all-good beyond this changing row window.

A completely elementary character-average variant (without smooth-modulus bounds) gives the corresponding distinct-row statement with exceptional proportion (O_\epsilon(Y^{-1/12+\epsilon})).

## 2. A uniform random-product mixing lemma

For every fixed $K>0$, let $d\le Y^K$ be squarefree, with prime factors in ([5,z]). The product $B$ of an independently selected half of the primes $z<q\le Y$, taken modulo $d$, has total variation distance from the uniform distribution on ((\mathbb Z/d\mathbb Z)^\times) at most
\[
\delta_Y = \exp(-c z/(\log z)^3)
\]
for all sufficiently large $Y$ (depending on (K)) and an absolute $c>0$. The same applies for $d\le Y^{1-\epsilon}$ using just complete character periods, no deep character bounds.

Here is the proof, including nonprimitive characters. Let \(\chi\) be nonprincipal modulo $d$; set $f$ completely multiplicative with (f(q)=\chi(q)) for primes $q\le z$, including zero when $q\mid d$, and (f(q)=1) for $q>z$. Let $g=f*\mu$, where $\mu$ is the Möbius function. Then $g$ is multiplicative, supported on (z)-smooth integers, and
\[
g(q^j)=f(q)^j-f(q)^{j-1},\quad |g(q^j)|\le 2\quad(j\ge1).
\]
In particular (g(q^j)=0) for $q>z$. The infinite series over this finite prime support is absolutely convergent at exponent 1, giving
\[
G_1:=\sum_{m\ge1}g(m)/m
=\prod_{q\le z}\frac{1-1/q}{1-\chi(q)/q}.
\]
Its complex modulus is bounded below by
\[
|G_1|\ge\prod_{q\le z}(1-1/q)/(1+1/q)\gg (\log z)^{-2}
\]
by Mertens; zero values of \(\chi(q)\) cause no problem.

For $0<\lambda<1/4$, Rankin's trick for the tail $m>Y$, and the floor errors for $m\le Y$, give
\[
\left|Y^{-1}\sum_{n\le Y} f(n)-G_1\right|
\ll Y^{-\lambda}\prod_{q\le z}\left(1+\frac{2 q^{-1+\lambda}}{1-q^{-1+\lambda}}\right).
\]
Indeed (f(n)=\sum_{m\mid n}g(m)); both errors are bounded by (Y^{-\lambda}\sum_m |g(m)|m^{-1+\lambda}). Put $w=\lambda\log z\$ and take $w=\log u$. The logarithm of this last product is
\[
 O(\sum_{q\le z}q^{-1+\lambda})=O(\log\log z+e^w/w)
\]
for large $w$. To verify the second bound, for (q\le\exp(1/\lambda)) use $q^\lambda\le e$ and Mertens. Above this threshold, partial summation using (\pi(v)\ll v/\log v) gives an endpoint term (O(e^w/\log z)) and
(O(\int_1^w e^t/t\,dt)=O(e^w/w)). The Euler factors are bounded uniformly away from a zero denominator since \(\lambda<1/4\). Consequently the error is
\[
\exp[-u\log u+O(\log\log z+u/\log u)].
\]
Here (Y^{-\lambda}=\exp(-u\log u)). Taking the specified sufficiently large $A_0$ makes this (O((\log Y)^{-10})=o((\log z)^{-2})), because (u\log u=(A_0+o(1))\log\log Y) and \(\log\log z\sim\log\log Y\). The same conclusion for (z=\exp((\log Y)^\beta)) follows directly, even with \(\lambda=1/\log z\).

We need a mean bound for \(\chi\) itself. If $d\le Y^{1-\epsilon}$, complete periods give (|Y^{-1}\sum_{n\le Y}\chi(n)|\le d/Y\le Y^{-\epsilon}) for every nonprincipal character. For arbitrary fixed $K$, the classical smooth-squarefree-modulus Graham–Ringrose theorem supplies a power saving for primitive characters on any interval of length $N\ge h^\Delta$, provided their conductor $h$ is squarefree and (h^{\xi(\Delta)})-smooth for fixed \(\Delta>0\). A primary reference checking this exact statement is Cochrane–Granville–Zheng, [arXiv:2601.10927](https://arxiv.org/pdf/2601.10927), Introduction, recalling Graham–Ringrose Theorem 5: the sum is (\ll N^{1-\eta(\Delta)}), for positive fixed \(\xi,\eta\). We use only this classical quoted form, not their stronger claims.

For an imprimitive \(\chi\), write conductor $h\mid d$ and primitive nonprincipal \(\chi_*\) modulo $h$, then inclusion-exclusion gives
\[
\sum_{n\le Y}\chi(n)=\sum_{b\mid d/h}\mu(b)\chi_*(b)\sum_{m\le Y/b}\chi_*(m).
\]
The divisor count (\tau(d)=Y^{o(1)}) uniformly for fixed $K$ (standard divisor bound). If $h\le Y^{1/4}$, complete primitive periods give a bound (h\tau(d)\le Y^{1/4+o(1)}). Otherwise $Y^{1/4}<h\le Y^K$. Since every prime divisor is \(\le z=Y^{o(1)}\), $h$ is (h^{\xi(\Delta)})-smooth for any fixed \(\Delta\). Choose \(\Delta=1/(2K)\), with $K\ge1\$. For $b\le\sqrt Y\$, $Y/b\ge\sqrt Y\ge h^\Delta$; Graham–Ringrose gives a saving at least $Y^{\eta/2}$ relative to (Y/b). For $b>\sqrt Y\$ use the trivial \(\sqrt Y\) bound. Summing the (Y^{o(1)}) terms yields (|Y^{-1}\sum_{n\le Y}\chi(n)|\ll_K Y^{-c_K}) for some $c_K>0$. Primitive characters are the special case $b=1$. If one prefers a version of Graham–Ringrose stated only for $N\le h$, remove complete periods and apply it to the last incomplete interval, or bound a shorter-than-(h^\Delta) remainder trivially after taking a smaller fixed \(\Delta\). This gives the same power saving.

The difference of the two means is therefore (\gg(\log z)^{-2}) in modulus. Telescoping the prime factors with multiplicity of each integer $n$ (all factors of modulus at most 1) shows
\[
 |\chi(n)-f(n)|\le\sum_{q>z}v_q(n)|1-\chi(q)|.
\]
Averaging, (Y^{-1}\sum_{n\le Y}v_q(n)\le1/(q-1)\le2/q). Hence
\[
\sum_{z<q\le Y}\frac{|1-\chi(q)|}{q}\gg(\log z)^{-2}.
\]
Cauchy–Schwarz and (\sum_{q>z}q^{-2}\ll1/(z\log z)) (partial summation using Chebyshev's prime count) imply
\[
\sum_{z<q\le Y}|1-\chi(q)|^2\gg z/(\log z)^3.
\]
These primes are all units modulo $d$, so (|(1+\chi(q))/2|^2=1-|1-\chi(q)|^2/4). The Fourier coefficient of $B\bmod d$ is their product, bounded in modulus by (exp(-c z/(\log z)^3)). Fourier inversion gives total variation at most (\tfrac12 (\varphi(d)-1)max_{\chi\ne1}|\widehat\mu(\chi)|). Since \(\varphi(d)\le Y^K\) and (z/(\log z)^3\gg\log Y), this proves the claimed mixing lemma after reducing $c$. Everything is uniform in $d$ and \(\chi\).

## 3. Actual factorial witness sets and their joint laws

Take $\mathcal P=\{p:z/2\le p\le z\}$, $N=|\mathcal P|\asymp z/\log z$. For each $p\in\mathcal P$, set $S_p=\varnothing\$ if $p\nmid c$, and otherwise let
\[
 S_p=\{p+r:0\le r<p,\ r!\equiv c/p\pmod p\}.
\]
Wilson and multiplication give ((p+r)!\equiv-p r!\bmod p^2), so all these are actual rows with $p^2\mid n!+c$. They belong to ([z/2,2z]).

The ideal model uses independent (p)-coordinates: the coordinate contains a Bernoulli $1/2$ indicator, and an independent uniform unit $v_p\bmod p$; if selected use the above row set with (c/p\) replaced by $v_p$, otherwise empty. For any $t$ specified distinct target primes with $z^t\le Y^K$, the actual joint law of the corresponding row-set coordinates differs in total variation by at most \(\delta_Y\) from this independent model. Indeed condition on all choices of primes at most $z$. For a selected $p$, (c/p\) modulo $p$ is the random product $B$ of the large primes times a fixed unit made of the remaining selected small primes. Apply the mixing lemma with $d$ the product of these target primes; CRT gives independent uniform unit coordinates. Average over the small-prime choices, which are actually iid. Coordinates not selected give empty sets, no unit needed for them. This verifies the claimed approximation as a statement about actual integers, not independent additive translates.

Let $W_p=|S_p|$. A deterministic bound is
\[
W_p\le B_0:= C z^{2/3}.
\]
To prove this, for any value $v\ne0\bmod p$, list its $b$ factorial occurrences $0\le r_1<\dots<r_b<p$. If $b\ge2$, at least ((b-1)/2) consecutive gaps are at most (2p/(b-1)). A gap $h$ starts at a root modulo $p$ of (\prod_{i=1}^h(T+i)-1), a nonzero degree (h\) polynomial, so occurs at most $h$ times. Summing (h\le2p/(b-1)) yields $b^3\ll p^2$ (adjust constants for small (b)). This is the only factorial multiplicity estimate needed.

In the ideal model, for any valid row $n\in[p,2p-1]$,
(Pr(n\in S_p)=1/(2(p-1))\ll1/z). Thus
\[
\mathbb E W_p=p/(2(p-1))\asymp1,\qquad \mathbb E W_p^2\ll B_0.
\]
In particular $T:=\sum_p W_p$ has ideal mean $\mu\sim N/2$.

We may also count distinct witnessing primes directly: the unit factorial set has cardinality at least $\sqrt{p-1}$, since its ratio set contains the (p-1) labels $1,\ldots,p-1$ by adjacent factorial ratios. Hence \(\mathbb E 1_{W_p>0}\gg z^{-1/2}\), and the sum of those indicators has ideal mean \(\gg\sqrt z/\log z\).

## 4. Concentration of total rows and overlapped rows

We give full moment details so no unproved independence is used. For independent centered variables $X_i$ bounded by $b$ in modulus and total variance $V$, the usual Bernstein moment bound is
\[
\|\sum X_i\|_j\ll\sqrt{jV}+jb \quad(j\ge2).
\]
For completeness, (\mathbb E e^{\lambda X_i}\le\exp(C\lambda^2\mathbb E X_i^2)) for real \(|\lambda|\le1/b\) by the elementary exponential remainder. Optimizing the exponential Markov bound gives (\Pr(|\sum X_i|\ge x)\le2\exp[-c\min(x^2/V,x/b)]); integrating this tail gives the displayed moment bound. Take (j\) even. From Section 3, in the ideal model,
\[
\frac{\|T-\mu\|_j}{N}\ll \sqrt{j B_0/N}+j B_0/N.
\]
For the actual model, expand the (j)-th moment as a sum over ordered (j)-tuples. Each term depends on at most $j$ distinct target primes; if $j\le t$, its expectation differs from the ideal one by at most (2(2B_0)^j\delta_Y\), since its absolute size is bounded. The total error in the normalized moment is thus (O((C B_0)^j\delta_Y)). In this and all following estimates, as long as (t=O_K(u)), the errors are exponentially tiny in (z/(\log z)^3) up to polynomial factors in $Y$.

It remains to count distinct row indices, not just incidences. Put $D=\sum_{p<q}|S_p\cap S_q|$, summing over target primes. For a row covered $x$ times, $1_{x>0}\ge x-\binom{x}{2}$. Thus the number of distinct witnessed rows is at least (T-D).

For each target pair put $h_{pq}=|S_p\cap S_q|$ and \(\mu_{pq}=\mathbb E_{\rm ideal}h_{pq}\). Since the ideal row probabilities are $\ll1/z$ and there are at most (2z) rows, $\mu_{pq}\ll 1/z$, so (\mathbb E_{\rm ideal}D\ll N^2/z=o(N)). Also, conditional on $S_p$ in this model,
\[
 \mathbb E_q h_{pq}\ll W_p/z.
\]
For just a quick variance check, identical-pair terms have second moment at most $B_0\mu_{pq}\ll B_0/z$; disjoint pairs have zero covariance; overlapping pairs (pq,pr) have expected product $\ll\mathbb E W_p^2/z^2\ll B_0/z^2$ by conditional independence given $S_p\$. Thus (\operatorname{Var}D\ll N^2B_0/z+N^3B_0/z^2\ll B_0 z/(\log z)^2). This already gives a power-saving in $z$.

To get arbitrary fixed polynomial savings in $Y$, use the Hoeffding decomposition of the pair sum with respect to the ideal marginal laws. Write
\[
\gamma_{pq}=h_{pq}-\mathbb E_q h_{pq}-\mathbb E_p h_{pq}+\mu_{pq},\quad
 A_p(S_p)=\sum_{q\ne p}(\mathbb E_q h_{pq}-\mu_{pq}).
\]
These are deterministic functions of their indicated coordinates, so the identity
\[
D-\sum_{p<q}\mu_{pq}=\sum_p A_p(S_p)+\sum_{p<q}\gamma_{pq}(S_p,S_q)
\]
holds in both models. In the ideal model the (A_p\)'s are independent and centered, with
\[
 |A_p|\ll(W_p+1)/\log z\ll B_0/\log z,\qquad \mathbb E A_p^2\ll B_0/(\log z)^2.
\]
Bernstein gives normalized moment bound
\[
 \|\sum_p A_p\|_j/N\ll\sqrt{j B_0/(z\log z)}+j B_0/z.
\]
Expansion over (j\)-tuples transfers the moment to the actual model with normalized error (O((C B_0)^j\delta_Y)\), as for T.

For the degenerate pair sum $G=\sum_{p<q}\gamma_{pq}\$, take an even integer $e\ge2$ with $2e\le t\$. In its ideal (e\)-th moment expansion, any ordered (e\)-edge multigraph with a degree-one vertex has zero expectation, by the exact conditional mean-zero property of $\gamma_{pq}\$. Every remaining graph has $v\le e$ vertices and $k\le e/2$ connected components, each with at least two vertices (no loops). Put
\[
 H_{pq}=h_{pq}+C(W_p+W_q+1)/z
\]
with $C$ absolute large enough; this bounds $|\gamma_{pq}|$, and
\[
H_{pq}\ll B_0,\quad \mathbb E H_{pq}\ll1/z,\quad \mathbb E_q(H_{pq}\mid S_p)\ll B_0/z.
\]
In each connected component select a spanning tree, dominate the non-tree occurrences by $C B_0\$, and integrate tree leaves successively using the last conditional expectation bound, leaving one final edge which is integrated with the unconditional (C/z) bound. Thus a graph with $e$ edge occurrences, $v$ vertices and $k$ components contributes at most
\[
 (C B_0)^{e-k} z^{-(v-k)}
\]
in absolute expectation. The number of ordered abstract graph patterns is at most ((2e)^{2e}) (label vertices by first occurrence), and a pattern with $v$ vertices has at most $N^v$ assignments to actual target primes. Consequently
\[
 \frac{\mathbb E_{\rm ideal}|G|^e}{(c_0N)^e}
 \ll (Ce)^{2e}\max_{v,k}\frac{N^v B_0^{e-k}}{N^e z^{v-k}}
 \ll (C e^2\log z\sqrt{B_0/z})^e
\]
for any fixed $c_0>0$. In the last step use $v\le e, e-k\ge e/2, N\asymp z/\log z, B_0/z\ll z^{-1/3}$. In the actual-model expansion no cancellation is presumed. Each term depends on at most $2e\le t$ coordinates, so the difference between actual and ideal normalized moments is (O((C N B_0)^e\delta_Y)).

Take $t=\lfloor Ku\rfloor$ (so (z^t\le Y^K)), $j$ the largest even integer at most (t\), $e$ the largest even integer at most (t/2\). As (log j,log e,\log\log z=o(\log z)), the above normalized moments, followed by Markov, give
\[
\Pr(T<N/4)=O(Y^{-K/6+o(1)}),\quad
\Pr(D>N/8)=O(Y^{-K/12+o(1)}).
\]
Here $\mu\sim N/2$ and (\sum\mu_{pq}=o(N)); use fixed threshold fractions for the two projection terms. Indeed (e\log z=(K/2+o(1))\log Y), and the factor $\sqrt{B_0/z}\$ supplies $-\tfrac16\log z$ per moment. The transfer errors are negligible since all factors preceding \(\delta_Y\) are (Y^{O(K)}). On the good event $T-D\ge N/8\$. Choose arbitrary fixed (K>12(R+1)), allowed by Graham–Ringrose mixing, to prove Section 1. With elementary complete-period mixing take $K<1$ arbitrarily close to 1, giving the stated $Y^{-1/12+\epsilon}$ exceptional fraction. The distinct-witnessing-prime bound follows from Bernstein moments applied to the ideal independent $1_{W_p>0}$, whose mean \(\gg\sqrt z/\log z\), and the identical (j)-coordinate transfer. This even gives (Y^{-K/4+o(1)}) exceptional fraction.

## 5. Actual integer sizes and scope

The theorem excludes primes 2 and 3 already, so it is not the trivial fact that random divisors containing them are bad. By PNT, for uniform divisors of (P_5(Y)),
\[
\mathbb E\log c=\tfrac12\sum_{5\le p\le Y}\log p\sim Y/2,\qquad
\operatorname{Var}\log c=\tfrac14\sum_{5\le p\le Y}(\log p)^2\ll Y\log Y.
\]
For each fixed $\epsilon>0$ the actual integer shell (e^{(1/2-\epsilon)Y}\le c\le e^{(1/2+\epsilon)Y}\) contains (1-o(1)) of this divisor cube by Chebyshev. The same arbitrary polynomial exceptional proportion holds conditionally on this shell, dividing by its probability (1-o(1)). Thus this is an abundance of genuinely late row obstructions for extremely smooth actual shifts of logarithmic size about (Y/2), with (z=\exp((\log Y)\log\log\log Y/(A_0\log\log Y))\). It yields a lower bound on any eventual-all-good threshold for typical shifts in these shells, but not impossibility of eventual goodness at larger row indices. Nothing here claims that arbitrary integers fall in these divisor cubes with positive natural density. Each fixed shift remains a separate problem.


## 6. Explicit smooth-character estimate gives a stretched-logarithmic exceptional bound

The fixed-\(K\) use of Graham–Ringrose above can be upgraded to a growing modulus range by the explicit version in Goldmakher, *Character Sums to Smooth Moduli are Small*, Canadian J. Math. 62 (2010), Theorem 3.1, [publisher PDF](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/65D8AFB7DE3386CEC8EF0ED4288C369B/S0008414X00005897a.pdf/character-sums-to-smooth-moduli-are-small.pdf), DOI 10.4153/CJM-2010-047-9. For primitive character modulo squarefree \(Q\) the parameter \(q'=1\), and the theorem implies
\[
\begin{split}
\log\left|\frac{1}{N}\sum_{M<n\le M+N}\chi_*(n)\right|
\le O(1)+\frac{1}{8\cdot2^k-2}\bigg(&-(k+3)\log N
+\frac{k^2+3k+4}{4}\log P^+(Q)+\log Q\\
&+\frac{3k^2+11k+8}{2}\log\tau(Q)+(k+3)\log\log Q\bigg),
\end{split}
\]
uniformly in the positive integer \(k\), with absolute implicit constant before taking logs. The inequality is interpreted trivially when the sum is zero.

Choose instead \(z=\exp((\log Y)^\beta)\) with a fixed \(0<\beta<1\), and choose fixed constants \(0<\kappa<\beta\) and \(0<\epsilon<1/4\). Write \(L=\log Y\), \(L_2=\log\log Y\), and
\[
 t=\left\lfloor\frac{(1-2\epsilon)\kappa}{\log 2}\frac{L L_2}{\log z}\right\rfloor,\qquad
 k=\lfloor \kappa \log_2\log Y\rfloor.
\]
Use moduli \(d\) that are products of at most \(t\) target primes in \([z/2,z]\), so \(\log d\le(1-2\epsilon)\kappa L L_2/\log 2\) and \(\log\tau(d)\le t\log2=O(L^{1-\beta}L_2)\). This prime-count restriction is important; a size bound on a modulus with arbitrarily many very small prime factors would not by itself be enough for the following estimate.

For every nonprincipal \(\chi\bmod d\), write primitive conductor \(Q\mid d\) and apply the imprimitive inclusion-exclusion decomposition of Section 2. The terms with divisor \(b>Y^\epsilon\) give at most \(Y^{1-\epsilon}\tau(d)\), negligible relative to \(Y\); if the conductor \(Q\le Y^{1/4}\), complete primitive periods also suffice. Otherwise apply Goldmakher to \(N=Y/b+O(1)\) with \(b\le Y^\epsilon\). Here
\[
\begin{gathered}
\log N\ge(1-\epsilon)L+o(1),\qquad
k=(\kappa/\log2)L_2+O(1),\qquad
2^k\asymp L^\kappa,\\
k^2\log P^+(Q)\ll L^\beta L_2^2=o(L L_2),\\
k^2\log\tau(Q)\ll L^{1-\beta}L_2^3=o(L L_2).
\end{gathered}
\]
The negative length term beats the positive \(\log Q\) term by at least \((\epsilon\kappa/\log2+o(1))L L_2\), and all remaining positive terms are \(o(L L_2)\). Thus the relative primitive sum is \(\ll\exp(-c_{\kappa,\epsilon} L^{1-\kappa}L_2)\). The factor \(\tau(d)=\exp(O(L^{1-\beta}L_2))\) from inclusion-exclusion is absorbed because \(\kappa<\beta\). Therefore every such nonprincipal character has mean \(o((\log z)^{-2})\), uniformly. This is exactly what the Rankin-product argument of Section 2 required. The elementary truncated-function error remains exponentially small in \(L^{1-\beta}\) up to log powers, and the total variation Fourier bound remains \(\exp(-c z/(\log z)^3)\), since \(\log d=O(L L_2)\).

Now the approximate independence in Section 3 holds for up to this larger \(t\) of target primes. For the row-count proof of Section 4 take \(j=t+O(1)\) even and \(e=t/2+O(1)\) even. The terms \(j\log j,e\log e,j\log\log z,e\log\log z\) are negligible compared with the corresponding moment times \(\log z\), and the transfer error remains negligible since its logarithmic prefactors are \(O(L L_2)\). Thus the exceptional proportion for \(\gg z/\log z\) **distinct late row indices** is at most
\[
 \exp\left[-\left(\frac{(1-2\epsilon)\kappa}{12\log2}+o(1)\right)
       (\log Y)\log\log Y\right].
\]
Given any coefficient \(C_*<1/(12\log2)\), choose \(\beta,\kappa\) sufficiently close to 1 with \(\kappa<\beta<1\), then \(\epsilon>0\) sufficiently small, to make the leading coefficient greater than \(C_*\). This is unconditional and uses only the proved elementary factorial fibre bound.

The all-good obstruction itself has a stronger constant. The ideal mean number of witnessing primes is \(\gg\sqrt z/\log z\), and the Bernstein \(j\)-th moment of this independent sum of bounded indicators, with \(j=t+O(1)\), gives failure for having even half this mean at most
\[
 \exp\left[-\left(\frac{(1-2\epsilon)\kappa}{4\log2}+o(1)\right)
       (\log Y)\log\log Y\right].
\]
In general a uniform lower bound \(|U_p|\gg p^\alpha\) for the unit factorial value set replaces \(1/4\) by \(\alpha/2\) in this expression. The elementary \(\alpha=1/2\) is sufficient for the unconditional stated result. These rates exclude almost every actual divisor shift even when the tested rows start at \(z/2\); they do not logically exclude each integer shift or every eventually-all-good shift.

## 7. Fixed-cardinality and central-height divisor samples

All the results above hold for Bernoulli inclusion probability \(\rho\) in any fixed interval \([\rho_0,1-\rho_0]\), with constants in lower bounds depending only on \(\rho_0>0\). The Fourier factor has squared modulus \(1-\rho(1-\rho)|1-\chi(q)|^2\), so contraction is still exponential. The ideal means \(\mathbb E W_p=\rho p/(p-1)\) are uniformly positive, with all variance and pair-intersection estimates unchanged up to constants. The same moment estimates therefore hold with the same leading exceptional exponents.

For the uniform distribution on divisors with exactly \(k_0\) distinct prime factors, where \(k_0/\pi_5(Y)=\rho\in[\rho_0,1-\rho_0]\) and \(\pi_5(Y)=\#\{5\le p\le Y\}\), generate independent Bernoulli choices with parameter \(\rho\), then condition on exactly \(k_0\) choices. Their sum is binomial and has probability \(\gg_{\rho_0}\pi_5(Y)^{-1/2}\) at its integer mean (Stirling). Conditioning multiplies the already established exceptional probabilities by only \(O_{\rho_0}(\sqrt Y)\), negligible at the stretched-logarithmic scale (and by taking \(R\) larger for arbitrary polynomial savings). This does not require a new fixed-cardinality character estimate.

In this fixed-cardinality sample, \(\mathbb E\log c=\rho\sum_{5\le p\le Y}\log p=(\rho+o(1))Y\), and the elementary without-replacement variance formula gives
\(\operatorname{Var}(\log c)\ll\sum_{p\le Y}(\log p)^2\ll Y\log Y\); the pairwise selection covariance of distinct primes is nonpositive. Hence the central actual-integer size shell \(\exp((\rho-\delta)Y)\le c\le\exp((\rho+\delta)Y)\) for any fixed \(\delta>0\) contains \(1-o(1)\) of the sample. Conditional on that shell all the exceptional proportions remain the same up to \(1+o(1)\). More generally a log-size bin of width 1 containing at least \(Y^{-A}\) of the sample for fixed \(A\) inherits the stretched-logarithmic rates, by another conditioning. Such a central bin exists by pigeonhole, since the entire log-size range has length \(O(Y)\).

## 8. Stronger conditional GRH full-independence version

Assume the Dirichlet GRH (this is the usual conditional statement). Fix \(0<\gamma<1/4\) and take \(z=Y^\gamma\). For the single whole modulus \(d=\prod_{5\le p\le z}p\), \(\log d\ll z\). The GRH prime-character estimate \(\sum_{q\le Y}\chi(q)\log q\ll\sqrt Y\log^2(Yd)\) for any nonprincipal character is the standard explicit-formula bound (also stated in Goldmakher, Proposition 2.1 proof, cited above). It gives \(o(Y)\) uniformly in \(d\) since \(\gamma<1/4\). Partial summation on \(Y/2<q\le Y\) therefore gives \(\sum_{Y/2<q\le Y}\chi(q)=o(Y/\log Y)\). By PNT, \(\sum_{Y/2<q\le Y}|1-\chi(q)|^2=2\pi((Y/2,Y])-2\operatorname{Re}\sum\chi(q)\gg Y/\log Y\). The Fourier argument yields total variation \(\exp(-cY/\log Y+O(z))\) with the **entire** small-prime residue product. Consequently the joint target-coordinate law is now exponentially close to full independence, not only bounded-order independence.

To obtain a sharp row count, in the fully independent ideal model put \(F=|\bigcup_p S_p|\). Removing a coordinate \(p\) decreases \(F\) by at most \(B_0=O(z^{2/3})\), and summing all such decreases counts only uniquely covered rows, at most \(F\). Thus \(F/B_0\) is a nonnegative self-bounding function in the sense of Boucheron–Lugosi–Massart. Their self-bounding lower-tail inequality gives
\(\Pr(F\le\mathbb EF/2)\le \exp(-\mathbb EF/(8B_0))\). Here \(\mathbb EF\ge\mathbb ET-\mathbb ED\gg z/\log z\), so the exceptional proportion for \(\gg z/\log z\) actual bad rows is \(\exp(-\Omega(z^{1/3}/\log z))\), after the negligible total-variation error. The standard inequality is the \((1,0)\)-self-bounding case; a primary reference is Boucheron–Lugosi–Massart, *On concentration of self-bounding functions* (2009), or their book *Concentration Inequalities* (2013). Even without using self-bounding, the explicit high moments of Section 4 under full independence prove an exponential-in-\(z\)-power bound by taking \(e\asymp z^{1/20}\), and suffice for a weaker variant. The chance of no witnessing prime is \(\exp(-\Omega(\sqrt z/\log z))\) by the elementary support bound and full independence. These conditional bounds also survive fixed-cardinality conditioning of Section 7.

The GRH statement still concerns the specified actual multiplicative shift clouds and not arbitrary integer shifts.


## 9. Optional sparse or dense cardinality clouds and source check

The self-bounding claim in Section 8 is directly verified in the primary Boucheron–Lugosi–Massart [2009 paper](https://doi.org/10.1214/EJP.v14-690), Definition 1 and the displayed lower-tail inequality on p. 1885 (\(\Pr(Z\le\mathbb EZ-t)\le e^{-t^2/(2\mathbb EZ)}\)). Taking \(Z=F/B_0\), \(t=\mathbb EZ/2\) gives exactly the exponent stated.

One can also let the independent inclusion parameter vary with \(Y\), assuming
\[
 \rho\ge z^{-\sigma},\qquad 1-\rho\ge z^{-\sigma}.
\]
For \(\sigma<1/2\), the Fourier mixing remains exponentially strong, since \(\rho(1-\rho)\ge\frac12 z^{-\sigma}\), and the number of ideal witnessing primes has mean at least a constant times \(z^{1/2-\sigma}/\log z\). In Section 6 the Bernstein \(j\)-moment therefore gives the no-witness failure rate
\[
 \exp\left[-\left(\frac{(1/2-\sigma)(1-2\epsilon)\kappa}{2\log2}+o(1)\right)L L_2\right].
\]
More generally replace \(1/2\) by any verified exponent \(\alpha\) of the factorial support lower bound, taking \(\sigma<\alpha\). Conditioning on exact cardinality \(k_0=\rho\pi_5(Y)\) an integer costs at most \(O(\sqrt{\pi_5(Y)})\) by the binomial probability at its mean and Stirling even here, since both \(k_0,\pi_5(Y)-k_0\) tend to infinity.

For many **distinct row indices** one can take \(0\le\sigma<1/3\). The ideal incidence mean is \(\mu=\rho(1+o(1))N\), total variance \(\ll \rho N B_0\), so the normalized Bernstein bound for \(T/\mu\) has logarithmic decay at least \((1/3-\sigma)\log z/2\) per moment. Pair-intersection means are \(O(\rho^2/z)\), and the linear projections have magnitude \(O(\rho(W_p+\rho)/\log z)\), variance \(O(\rho^3 B_0/\log^2 z)\), giving negligible failure at threshold \(c\rho N\) by the same Bernstein argument. For the degenerate pair term replace \(H_{pq}\) by \(h_{pq}+C\rho(W_p+W_q+\rho)/z\); its supremum stays \(O(B_0)\), one-endpoint conditional mean is \(O(\rho B_0/z)\), and unconditional mean \(O(\rho^2/z)\). The forest integration for \(v\) vertices and \(k\) components now gives \((CB_0)^{e-k}\rho^v/z^{v-k}\). Dividing through by \((c\rho N)^e\), the exponent in \(z\) is at most
\[
 -(e-k)/3+\sigma(e-v)\le e(-1/3+\sigma)+k(1/3-2\sigma)
 \le -e\min(1/6,1/3-\sigma),
\]
because \(v\ge2k,\ k\le e/2,\ \rho\ge z^{-\sigma}\). All combinatorial factors are \(\exp(o(e\log z))\). The moment-transfer errors acquire only factors \(z^{O(t)}\), still negligible. Thus \(\gg\rho z/\log z\) distinct late bad rows hold outside a stretched-logarithmically small fraction with a positive coefficient for every fixed \(\sigma<1/3\), including after exact cardinality conditioning. This optional variant concerns clouds with \(\rho\) tending subpolynomially to zero or one, not bounded-prime-factor shifts.

## 10. Sharpened row-count exponent by truncating unusually large factorial fibres

There is a convenient strengthening of the previous distinct-row constants, requiring only the same elementary gap argument. For a unit value modulo \(p\), call its number of occurrences among \(0!,1!,\ldots,(p-1)!\) its fibre size. For all \(d\ge2\), the number of fibres of size at least \(d\) is
\[
 \ll p^2/d^3.
\]
Indeed each such fibre supplies at least \((d-1)/2\) consecutive occurrence gaps of length at most \(2p/(d-1)\): for a larger fibre, the same argument using its full size gives at least as many short gaps as claimed. Across all these fibres, each given positive length \(h\) can occur at most \(h\) times, since its starting row is a root of the degree-\(h\) polynomial \(\prod_{i=1}^h(T+i)-1\) modulo \(p\), and each starting row and length identify its fibre. Summing over \(h\) gives the bound. The trivial fibre size sum \(p\) also shows that the number of fibres of size at least \(d\) is \(\le p/d\).

In the ideal model of Section 3 with inclusion probability \(\rho\), consequently
\[
 \Pr(W_p\ge d)\ll \rho\min(d^{-1},z d^{-3}) \quad(d\ge2).
\]
For a large fixed constant \(A_1>0\), put \(B_1=A_1\sqrt z\). Replace each row set \(S_p\) by \(S'_p=S_p\) when \(|S_p|\le B_1\) and \(S'_p=\varnothing\) otherwise (keeping just the first \(B_1\) rows would also work). These are still actual factorial witness sets, and remain functions of just one coordinate for joint-law transfer. In the ideal model the expected discarded incidence count per prime is
\[
 \mathbb E W_p1_{W_p>B_1}
 \ll B_1\Pr(W_p>B_1)+\sum_{d>B_1}\Pr(W_p\ge d)
 \ll \rho z/B_1^2=\rho/A_1^2.
\]
Since the original mean is \(\rho p/(p-1)\ge\rho\), choosing \(A_1\) sufficiently large ensures that the retained mean is at least \(\rho/2\) per prime. Every row's coverage probability only decreases, the retained sets have deterministic maximum size \(B_1=O(\sqrt z)\), and \(\mathbb E|S'_p|^2\ll\rho B_1\).

Apply the entire union-count proof to these retained sets, replacing \(B_0\) by \(B_1\) and adjusting fixed threshold constants using the retained mean \(\ge \rho N/2\). All moment-transfer and pair-intersection estimates continue to hold. For fixed-density clouds the one-coordinate Bernstein normalized moments now decay with exponent \(-j\log z/4+o(j\log z)\). The same spanning-forest bound for the degenerate pair moment gives
\[
 (Ce^2\log z\sqrt{B_1/z})^e
 =\exp[-e\log z/4+o(e\log z)].
\]
No heuristic claim about the discarded distribution is required: its expected loss was bounded by the rigorous fibre-gap tail above. Thus the distinct-row failure exponent in Section 6 improves to every fixed
\[
 C_*<1/(8\log2)
 \quad\text{in}\quad
 \exp(-C_*\,\log Y\log\log Y).
\]
For the elementary fixed-modulus variant of Section 1, the exponent improves from \(1/12\) to every \(1/8-\epsilon\). The arbitrary polynomial-saving statement remains true with more room in its constants. Under the conditional full-independence model of Section 8 the self-bounding variable is now \(F'/B_1\), so the GRH distinct-row failure improves to \(\exp(-\Omega(\sqrt z/\log z))\), the same scale as the elementary no-witness bound.

The optional sparse variant in Section 9 now extends to every fixed \(\sigma<1/2\) for distinct rows simply by replacing \(1/3\) by \(1/2\) in its normalized moment arguments. Precisely the worst degenerate graph exponent is at most \(-e\min(1/4,1/2-\sigma)\log z+o(e\log z)\), since \(-(e-k)/2+\sigma(e-v)\le e(-1/2+\sigma)+k(1/2-2\sigma)\) and \(v\ge2k\). The mean retained count remains at least \(\rho N/2\), so the lower bound \(\gg\rho z/\log z\) on distinct actual bad rows remains valid.

For comparison, without truncation one can improve the size-two graph components alone: for independent \(p,q\), the intersection size \(h_{pq}\) has \(\mathbb E h_{pq}\ll1/z\), while the fibre-tail bound gives
\[
 \Pr(h_{pq}\ge d)\le\min(C/(zd), C z^2/d^6).
\]
Splitting its second moment at \(d=z^{3/5}\) gives \(\mathbb E h_{pq}^2\ll z^{-2/5}\). By Hoeffding orthogonality the degenerate pair kernel has no larger second moment. Hence connected components with exactly two edge occurrences (necessarily the repeated pair) have normalized cost \(z^{-2/5}\), and all larger components' original forest bound costs at most \(z^{-2e_i/9}\) times log powers for component edge count \(e_i\ge3\). This alone would improve Section 6's row constant to \(1/(10\log2)\); the truncation argument above is stronger and simpler.


## 11. Incidence-based stronger truncation (using Lewko's 2026 theorem)

One can sharpen the truncation in Section 10 by invoking the prime-field Szemerédi–Trotter theorem of Lewko, [arXiv:2609.27023](https://arxiv.org/abs/2609.27023), Theorem 1, which bounds incidences of \(M\) points and \(L\) lines by \(O((ML)^{2/3}+M+L+ML/p)\). The factorial application follows the argument of Agustín-Aquino and Hernández Santiago, [Hexagon 2612.00593v1](https://hexagonmath.org/pdf/2612.00593v1), Section 2, but works for an arbitrary subset of factorial residues containing many consecutive triples, not just a complete factorial prefix.

Precisely, for \(A\subset\mathbb F_p^\times\) of size \(m\), set \(F_n=n!\bmod p\) for \(0\le n<p\) and
\[
 J=\#\{0\le n\le p-3:F_n,F_{n+1},F_{n+2}\in A\}.
\]
For \(a\in A\) define \(T_a(x)=a+a^2/x\), and \(D(x)=\#\{a\in A:T_a(x)\in A\}\). Every such triple provides a distinct pair \((x,a)=(F_n,F_{n+1})\) with \(T_a(x)=F_{n+2}\); distinctness follows from \(a/x=n+1\). Thus \(J^2\le m\sum_{x\in A}D(x)^2\). The diagonal terms in the latter sum contribute at most \(m^2\). For \(a\ne b\) put \(r=b/a\); writing \(u=T_a(x),v=T_b(x)\) gives the line
\[
 v=r^2u+ar(1-r).
\]
For every \((a,b)\), \(u\) determines \(x\); a line has at most two \((a,b)\) preimages since the slope specifies \(r\) up to sign and then the intercept specifies \(a\), with \(r\notin\{0,1\}\). Lewko's theorem applied to \(A^2\) and at most \(m^2\) such distinct lines gives
\[
 J^2\ll m^{11/3}+m^3+m^5/p .
\]
If \(J\gg p\), then \(m\gg p^{6/11}\), either trivially for \(m>p^{3/4}\) or by absorbing the last two terms into \(m^{11/3}\). All indices in the argument are consecutive triples; arbitrary isolated edges or arbitrary-gap triples are not asserted to satisfy the same incidence inequality.

Let \(A_{\rm high}\) consist of the unit residues of fibre size greater than \(B_2=A_2p^{5/11}\), with \(A_2\) a sufficiently large absolute constant. Since the sum of all fibre sizes is \(p\), one has \(|A_{\rm high}|\le p/B_2=p^{6/11}/A_2\). If more than \(3p/4\) positions had such high fibres, at least \(p-2-3(p/4)>p/5\) consecutive triples for large \(p\) would lie wholly in \(A_{\rm high}\) (each low row excludes at most three starts). This contradicts the just-derived lower bound when \(A_2\) is large. Therefore at least \(p/4\) of all rows have fibre size at most \(B_2\).

Truncate the actual witness sets by discarding fibres larger than \(A_2p^{5/11}\). In the ideal model the expected retained incidence count per target prime is at least \(\rho p/(4(p-1))\ge\rho/4\), and the uniform set bound is now \(O(z^{5/11})\). All row-probability and pair-kernel arguments in Sections 4, 9 and 10 remain valid because this again uses only a coordinate function and retains a constant incidence fraction. Replacing \(B_1=O(z^{1/2})\) by \(O(z^{5/11})\) in those moment bounds supplies normalized graph cost \(\exp(-3e\log z/11+o(e\log z))\), hence improves the row-count constant in Section 6 to every fixed
\[
 C_*<3/(22\log2).
\]
The same incidence argument on the complete factorial prefix gives unit factorial support \(\gg p^{6/11}\), so the no-witness failure coefficient improves to every \(C_*<3/(11\log2)\). The elementary (complete-period) character-mixing variant gives distinct-row exceptional \(O_\epsilon(Y^{-3/22+\epsilon})\) using this incidence theorem for truncation. Under conditional GRH full independence the truncated self-bounding argument gives \(\exp(-\Omega(z^{6/11}/\log z))\) for both distinct rows and no-witness events. The sparse selection version applies up to \(\sigma<6/11\), with graph exponent \(\min(3/11,6/11-\sigma)\) per edge and adjusted no-witness coefficient. These improvements invoke the cited new incidence theorem; Sections 1–10 do not depend on it.

## 12. Cycle–forest moment improvement without the incidence theorem

This is a further improvement of Sections 4, 6 and 9 using the elementary fibre bound only. It complements the stronger sparse parameter ranges from truncation.

Let z be the target prime scale, N=|P|≫z/log z. Ideal independent selected-prime coordinates S_p, W_p=|S_p|, h_{pq}=|S_p∩S_q|. Uniform B_0=O(z^{2/3}) bounds W_p. Allow selection probability ρ with ρ,1−ρ≥z^{-σ}, fixed 0≤σ<1/3, including dense ρ=1/2. Conditional on selection, target unit uniform; joint ideal coordinates independent. Use Hoeffding kernel γ_{pq} from the main draft. Set H_{pq}=h_{pq}+Cρ(W_p+W_q+ρ)/z, with absolute C sufficiently large. Then |γ|≤H≤CB_0, E_q(H|S_p)≤Cρ B_0/z, E H≤Cρ²/z.

### Aggregate second moment using both prime divisors

Partition the physical row range [z/2,2z] into O(z/D) consecutive blocks length ≤D (take 1≤D≤z). Let h_{pq,J}=|S_p∩S_q∩J|. By Cauchy, h_{pq}² ≤O(z/D)∑_J h_{pq,J}².

For any two distinct rows n,n+h within one block, if both belong to S_p and S_q then modulo p the corresponding factorials are (n-p)! and (n+h-p)!, equal at the same target. Since the row indices are valid for p and q, cancellation is legitimate; hence
p q | P_h(n)-1, P_h(n)=∏_{i=1}^h(n+i).
The same polynomial appears for both primes because n-p≡n modp and n-q≡n modq. It is nonzero for all such starts. Its log height O(h log z) and p,q≥z/2 imply at most O(h²) ordered distinct target-prime pairs for fixed n,h. Each compatible pair has ideal probability at most Cρ²/z² of witnessing both rows, by independent selection and uniform unit targets. Summing n,h≤D yields total within-block off-diagonal contribution O(ρ² D³/z). The within-block diagonal aggregate is ∑_{p<q} E h_{pq}≪ρ²N²/z. Thus
∑_{p<q} E h_{pq}² ≪ρ²(N²/D+D²)≪ρ² N^{4/3},
choosing D≈N^{2/3} (≤z for large z).
Extra H-correction second moment contributes O(ρ³ B_0 N²/z²), using E W_p²≤Cρ B_0. This is smaller than ρ²N^{4/3}. Hence
∑_{p≠q} E H_{pq}²≪ρ²N^{4/3}.

### Cycle–forest integration

In the ideal e-th even moment for G=∑_{p<q}γ_{pq}, any multigraph with a degree-one vertex vanishes by conditional mean-zero. Consider a connected surviving component with v vertices, e_i edge occurrences, min degree≥2. It contains a simple cycle length l≥2; for l=2 use two parallel edges. Keep that cycle and a forest of v−l extra edges rooted at the cycle vertices to connect all others. Replace remaining e_i−v edge occurrences by CB_0; replace kept |γ| by H. Integrate off-cycle leaves successively at conditional cost Cρ B_0/z each. Thus remaining cost is
(CB_0)^{e_i−l}(ρ/z)^{v−l}
times expectation of the H-product around the cycle.

For fixed distinct cycle labels p_1,...,p_l, the cycle expectation is at most ∏_{j=1}^l ||H_{p_j p_{j+1}}||_2 (cyclic indices). This is the elementary Hilbert–Schmidt trace bound: regard H as integral operator between finite probability state spaces for its two endpoints; integral around cycle equals trace of product, bounded by product HS norms using |Tr(AB)|≤||A||_HS||B||_HS and operator norm ≤ HS norm on remaining factors. For l=2 it is E H² exactly. Define symmetric real matrix M_{pq}=||H_{pq}||_2, M_{pp}=0. Sum over cycle labels dropping distinctness gives Tr(M^l)≤||M||_F^l≪C^l ρ^l N^{2l/3}; the inequality holds even when l odd since trace counts nonnegative terms and absolute trace is bounded by ∑|eigenvalues|^l≤(∑λ²)^{l/2}. Outside-cycle labels number at most N^{v−l}. Thus dividing the summed component contribution by (cρN)^{e_i},
≤C^{e_i}(B_0/N)^{e_i−l}(N/z)^{v−l} N^{-l/3}ρ^{v−e_i}
≤ z^{−e_i/3+σ(e_i−v)+o(e_i)}
≤ z^{−(1/3−σ−o(1))e_i}.
Here v≤e_i, B_0/N=O(z^{-1/3}log z), N/z=O(1/log z), ρ≥z^{-σ}. Factor across components, dropping cross-component label distinctness for upper bounds. Pattern count (Ce)^{2e} is negligible since e=z^{o(1)}. Therefore normalized ideal e-th moment of G is ≤exp(−(1/3−σ−o(1))e log z), improving tree-only exponent min(1/6,1/3−σ).

Actual-model moment transfer unchanged: each term involves ≤2e target primes, bounded ≤(CB_0)^e, and sum of ≤N^{2e} terms normalized by (cρN)^e costs at most z^{O(e)}δ_Y. Given t allowed target coordinates, take e largest even ≤t/2, so all transfer errors remain negligible. T Bernstein j≈t bound has per-moment exponent (1/3−σ)/2, and projection A terms at least this. Thus distinct-row failure overall ≤exp(−((1/3−σ)/2−o(1))t log z). Dense σ=0 gives:
- Section 4 fixed-K: Y^{−K/6+o(1)} (previous −K/12), elementary K<1 gives Y^{−1/6+ε}.
- Section 6 t≈(1−2ε)κ L L_2/(log 2 log z): exceptional coefficient approaching 1/(6 log 2) instead of 1/(12 log 2). No-witness coefficient remains as in main draft (stronger).
Sparse case: coefficient (1/3−σ)(1−2ε)κ/(2 log 2), improved for σ<1/6 and at least prior otherwise. Same conditioning costs and probability scopes.

No new statement about actual fixed c; primes in this theorem divide c and witness rows p≤n<2p. It is an origin-specific moving-shift random-product result.

## 13. Stronger hiding-product bound at polylogarithmic row scales

There is an unconditional method requiring no character sums which gives much smaller exceptional proportions at smaller row scales. Using the incidence truncation of Section 11, put \(\alpha=6/11\), \(L=\log Y\), and
\[
z=\left(c_* L/(\log L)^2\right)^{1/(1-\alpha)}
\]
for sufficiently small fixed \(c_*>0\). For fixed \(0<\rho_0<1/2\), uniform divisor clouds of density \(\rho\in[\rho_0,1-\rho_0]\) have
\[
\gg z/\log z
\]
distinct actual nonsquarefree rows in \([z/2,2z]\) with exceptional proportion
\[
\exp\left(-\Omega\left((\log Y)^{6/5}/(\log\log Y)^{17/5}\right)\right).
\]
In particular all-good shifts obey this exceptional bound. More generally for fixed \(0\le\sigma<\alpha\), \(\rho,1-\rho\ge z^{-\sigma}\), the lower row count is \(\gg\rho z/\log z\) and the exceptional proportion is \(\exp(-\Omega(\rho z^\alpha/\log z))\). Both iid inclusion and uniform exact-cardinality divisor clouds satisfy these statements. This is stronger than Sections 6 and 12 in exceptional fraction but at a smaller row scale.

### 13.1. Ideal law after fixing the selected targets

Let \(S\) be the actually included primes in \([z/2,z]\), \(s=|S|\), \(d=\prod_{p\in S}p\). The good target event \(c_1\rho z/\log z\le s\le c_2\rho z/\log z\) fails with iid probability \(\exp(-\Omega(\rho z/\log z))\) by Chernoff. In the exact-cardinality model the iid conditioning cost \(O(\sqrt Y)\) is negligible for this failure: \(\rho z/\log z\gg\log Y\) because \(\sigma<\alpha\). On this event \(\log d\asymp\rho z\), and \(d>1\). Fix all target choices.

If a vector of units \(v_p\bmod p\), \(p\in S\), were independent uniform, use the row sets \(\{p+r:0\le r<p,\ r!\equiv v_p\bmod p\}\) truncated by Section 11; all these target primes are selected. The retained mean is at least \(1/4\) per prime and cap \(B_2=O(z^{1-\alpha})\). Each row-membership probability is \(\ll1/z\). The union count \(F\) has \(\mathbb EF\ge s/4-O(s^2/z)\gg s\); removing a coordinate decreases \(F\) by at most \(B_2\), and the sum of decreases is at most \(F\). Thus the self-bounding inequality of Section 8 gives the independent CRT comparison probability
\[
\Pr_{\rm CRT}(F<c_3\rho z/\log z)\le\exp(-c_4\rho z^\alpha/\log z).
\]
No-witness probability has the same bound directly by the factorial support lower bound and independent uniform coordinates.

### 13.2. Conditional hiding construction

Call the minority status selected when \(\rho\le1/2\), omitted otherwise; its iid probability is \(\rho_*=\min(\rho,1-\rho)\). Write
\[
 k=\lfloor\log d/L\rfloor,\qquad r=\log d-kL,\quad0\le r<L.
\]
The first pool is primes \(Y/2<q\le Y\). If \(k\ge1\), hide a uniformly random \(k\)-subset of its actual minority-status primes and expose only the remaining minority primes (not individual majority statuses). If \(k=0\), expose the whole pool. If \(r\ge4\log z\), the second pool is primes \(e^r/4<q\le e^r/2\), disjoint from the first pool and all greater than \(z\) for large \(Y\). Hide a uniform one-element subset of this pool's minority primes, exposing the other minority primes. If \(r<4\log z\), skip this pool. Expose all choices outside the active pools.

Activate a pool only when it contains at least the required minority count and at most three quarters of its primes are minority. The pool sizes by PNT are \(\asymp Y/L\) and \(\asymp e^r/r\) respectively. Their iid minority means are at least \(z^{-\sigma}\) times those sizes, while \(k=O(\rho z/L)\) is polylogarithmic and only one is required in the second pool. Thus conditional on any good target choices the pool failure is at most \(\exp(-\Omega(\rho_* Y/L))\) for the first and \(\exp(-\Omega(\rho_* e^r/r))\) for the second; in the latter case \(e^r/r\gg z^4/\log z\). Sum over target choices. Exact-cardinality conditioning costs \(O(\sqrt Y)\) for these failure estimates as well, negligible relative to the claimed final exception.

On good target and pool events, condition on all exposed information. In each active pool the hidden set is uniform among all subsets of the prescribed hidden size of the unexposed pool. The hidden choices are conditionally independent across pools. Indeed for a fixed visible minority set, the original minority count in that pool is exactly its visible size plus its prescribed hidden size. Original iid assignments with these counts have equal probabilities; the uniform hiding step has the same reciprocal binomial probability for all completions. Under uniform exact-cardinality sampling all completions likewise have the same original total selected count and hence equal original probabilities; hiding probabilities again agree. Completions form the Cartesian product of the allowed hidden subsets. The good-pool event depends only on counts, fixed throughout this conditioning.

Let \(R\) be the product of hidden primes. All of them exceed \(z\), hence are units modulo \(d\). If a second pool is used, \(R\le Y^k e^r/2=d/2\); otherwise \(R\le Y^k\le d\), with equality impossible by coprimality and \(d>1\). Unique factorization and disjoint pools show distinct hidden completions have distinct products and therefore distinct residues modulo \(d\). For each \(p\in S\), actual \(c/p\bmod p\) equals a fixed unit times \(R\) if minority means selected, or fixed unit times \(R^{-1}\) if minority means omitted (multiply the full active pools and divide the visible omitted products and \(R\) modulo \(p\)). All fixed multipliers exclude \(p\) and are units. Hence coordinatewise multiplication and possible inversion give an injective CRT vector of unit residues, which is uniform on a subset of size equal to the number \(M\) of hidden completions.

### 13.3. Pointwise domination by uniform, with a controlled entropy loss

At least a quarter of each active pool remains unexposed. The first pool contributes \(M_1\ge\binom{cY/L}{k}\), with integer floors understood and \(M_1=1\) for \(k=0\). The second contributes \(M_2\ge c e^r/r\), or \(M_2=1\) if skipped. By \(\binom{m}{k}\ge(m/k)^k\),
\[
 kL-\log M_1\ll k(\log L+\log(k+1)+1)\ll k\log z.
\]
The remainder cost \(r-\log M_2\) is \(O(\log r+1)\) when active, otherwise at most \(4\log z\). With \(M=M_1M_2\), the total entropy loss is
\[
 \log d-\log M\ll k\log z+\log z\ll\rho z\log z/L+\log z.
\]
In every such exposure an event \(E\) determined only by the target unit vector has
\[
 \Pr(E\mid\text{exposed})\le \frac{\varphi(d)}M\Pr_{\rm CRT}(E)
 \le\exp(O(\rho z\log z/L+\log z))\Pr_{\rm CRT}(E).
\]
This is simple pointwise domination of a uniform law on an \(M\)-element subset by the full uniform unit group. No claim of equidistribution of the hidden-prime products is needed.

Apply this bound to the bad row-count event in Section 13.1. The ratio of the principal entropy cost to the independent-model exponent is
\[
 \frac{\rho z\log z/L}{\rho z^\alpha/\log z}
 =z^{1-\alpha}(\log z)^2/L
 =c_*(1/(1-\alpha)+o(1))^2,
\]
which can be made sufficiently small by the choice of \(c_*\). The remaining \(O(\log z)\) cost is negligible when \(\rho\ge z^{-\sigma}\) and \(\sigma<\alpha\). Thus the conditional failure probability is \(\exp(-\Omega(\rho z^\alpha/\log z))\). Average it over good exposures and include negligible target/pool failures. For fixed density, \(z^\alpha/\log z\asymp L^{6/5}/(\log L)^{17/5}\), proving the announced bounds.

Using only the elementary Section 10 truncation with \(\alpha=1/2\) gives an unconditional version with row scale \(z\asymp L^2/(\log L)^4\) and exceptional fraction \(\exp(-\Omega(L/(\log L)^3))\). The stronger incidence-based \(\alpha=6/11\) version improves the exceptional fraction of the earlier, much-later-row Goldmakher result. Neither statement settles an arbitrary shift or its eventual goodness.


## 14. Ordinary integer shifts with many medium prime factors, and an older-incidence version

The same row-set comparison also has a direct ordinary-integer consequence not restricted to primorial divisors. Let \(X\) be large, \(z\to\infty\), \(z<X\), and let \(k\ge1\) be feasible as a number of prime factors in \(\mathcal P=\{p:z/2\le p\le z\}\). Assume \(z^{2k}\le X^{1-\epsilon}\) for some fixed \(\epsilon>0\). Uniformly among positive integers \(c\le X\) with exactly \(k\) distinct prime divisors in \(\mathcal P\), the fraction having fewer than a sufficiently small constant times \(k\) distinct nonsquarefree rows in \([z/2,2z]\) is
\[
 \ll \exp(-c k/z^{5/11}).
\]
This is nontrivial when \(k/z^{5/11}\to\infty\), and applies without any smoothness assumption on the remaining factor of \(c\).

Fix a set \(S\subset\mathcal P\) of \(k\) primes and put \(d=\prod_{p\in S}p\). Write each multiple \(c=d a\), \(1\le a\le X/d\). The residue \(a\bmod d\) has pointwise density at most \(1+O(d^2/X)\) relative to uniform modulo \(d\), since the interval has length \(X/d\) and each class has at most one rounding unit of excess. Under uniform \(a\bmod d\), the coordinates \(a\bmod p\) are independent, and \(c/p\bmod p=(d/p)a\bmod p\) differs from them by known unit multipliers. Define the witness set to be empty if the coordinate is zero; otherwise use \(p+r\) with \(r!\equiv c/p\pmod p\), truncated at the Section 11 threshold. This remains valid for every actual multiple \(c\), including those with repeated prime factors; zero coordinates are merely ignored. In the ideal law the retained mean per prime is at least \(p/(4p)=1/4\), each row probability at most \(1/p\), and maximum set size \(B=O(z^{5/11})\). The union has mean \(\gg k\) since the total expected pair overlaps are \(O(k^2/z)=o(k)\), as \(k\le |\mathcal P|\ll z/\log z\). Its self-bounding lower-tail failure is \(\exp(-\Omega(k/B))\). Pointwise residue domination transfers this bound to actual multiples of \(d\), with multiplicative error \(1+O(d^2/X)=1+o(1)\), not an additive error.

Among the \(\lfloor X/d\rfloor\) multiples, the fraction with another prime \(p\in\mathcal P\setminus S\) dividing \(c\) is \(\ll\sum_{p\in\mathcal P\setminus S}1/p=O(1/\log z)\) by counting divisible \(a\)'s. Hence at least \(1-o(1)\) of these multiples have precisely the prescribed distinct target factors \(S\). Conditional on that event the same failure bound holds up to \(1+o(1)\); all estimates are uniform in \(S\). Sum over the disjoint exact factor sets to prove the ordinary-integer statement. For example, \(z=(\log X)^a\) with fixed \(1\le a<11/5\), and \(k\) a sufficiently small fixed multiple of \(\log X/\log\log X\), satisfy the size and feasibility constraints; then the exceptional conditional fraction is
\[
 \exp(-\Omega((\log X)^{1-5a/11}/\log\log X)).
\]
This is a statement about a rare but actual subset of ordinary integers; it does not bound all-good shifts of arbitrary prime-factor structure.

For an alternative to the recent Lewko incidence bound, the same consecutive-triple argument works with the published Cartesian-product point-line theorem of Stevens and de Zeeuw, as in Hu, [arXiv:2608.01781](https://arxiv.org/pdf/2608.01781), Theorem 2.1. For \(A\) of size \(m\) the nonidentity line family has between \(m(m-1)/2\) and \(m(m-1)\) lines because the parameter multiplicity is at most two. Thus, for \(m\ll p^{8/15}\), the hypotheses \(|A|^3\le L_{\rm lines}^3\) and \(|A|L_{\rm lines}\ll p^{8/5}=o(p^2)\) hold for large \(m,p\). The Cartesian estimate gives \(I(A^2,\mathcal L)\ll m^{11/4}\), hence \(J^2\ll m^{15/4}\). For \(J\gg p\) it follows that \(m\gg p^{8/15}\); if \(m\) was already larger this is automatic. Applying to high-fibre rows as in Section 11 allows truncation at \(B=O(p^{7/15})\) retaining at least one quarter of the rows. It also recovers the unit factorial support lower bound \(p^{8/15}\). Thus all the incidence-based results may conservatively take \(\alpha=8/15\): particularly the purely combinatorial hiding-product result with \(z=(c_*L/(\log L)^2)^{15/7}\) gives exceptional fraction
\[
 \exp(-\Omega(L^{8/7}/(\log L)^{23/7}))
\]
at fixed density, still much sharper than the Goldmakher stretched-log scale, while relying only on the older published incidence theorem and its explicit factorial-transition derivation. The arbitrary-subset application is the same proof with \(J\) consecutive triples counted instead of a full prefix.
