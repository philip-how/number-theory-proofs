# Exact Dickman refinement to the rough-sieved Hecke radical cutoff

31 December 2026. Addendum to the [rough-sieved Hecke note](factorial-odd-power-rough-sieved-hecke-cutoff.md). Its statement and all analytic/sieve steps remain unchanged except Section 2's estimate of nonsmooth rough ideals; the improvement is in the fixed exponent cutoff for larger odd primes. No arbitrary singleton claim.

Let \(\rho(t)\) be the Dickman function (1 for \(0\le t\le1\), \(t\rho'(t)=-\rho(t-1)\) for t>1). For fixed odd prime \(\ell\), define \(t_\ell>1\) by \(\rho(t_\ell)=1/\ell\). Then the radical cutoff of that note improves to
\[
0<\alpha<\frac{8 t_\ell}{3(\ell-1)}.
\]
Indeed choose any fixed \(t>\max(1,3(\ell-1)\alpha/8)\) with \(\rho(t)>1/\ell\) (and t<t_\ell); take H=n^t, and select remaining sieve parameters as before, with margins based on \(\rho(t)-1/\ell>0\) rather than \((1-1/\ell)-\log t\).

For completeness, denote \(g=\prod_{N\mathfrak p\le Y}(1-1/N\mathfrak p)\), rough means prime ideal norms >Y, and the established formula (3) of that note is
\[
 A_{\mathrm{rough}}(M)=\kappa_F g M(1+O(\tau))+O_F((1+\log\log n)M^{1-1/d}D_s^{1/d}),\quad D_s=n^\eta,\quad Y=n^{\varepsilon_s}.
\]
Fix integer k with \(1\le k\le \lfloor t\rfloor\). Define \(T_k\) to be the count of pairs (rough ideal \(\mathfrak a\) of norm≤H, unordered k-subset of distinct prime ideal divisors of \(\mathfrak a\) with norm>n). Also \(T_0=A_{\mathrm{rough}}(H)\). Exactly by finite inclusion-exclusion the count of rough ideals all of whose prime ideal divisors have norm≤n is
\[
 S_{\mathrm{rough,smooth}}=\sum_{k=0}^{\lfloor t\rfloor}(-1)^k T_k.
\]
No additional terms arise: a product of more than t distinct prime ideals each norm>n exceeds H.

For each such k-subset put \(\mathfrak b=\prod\mathfrak p_i\), all its primes >n>Y. Then \(T_k=\sum_{N\mathfrak b\le H}A_{\mathrm{rough}}(H/N\mathfrak b)\). On moderate products \(N\mathfrak b\le H/n^{\eta_0}\), insert the count formula. Its total error from remainder is bounded by
\[
O_{F,t}((1+\log\log n)H^{1-1/d}D_s^{1/d}(H/n^{\eta_0})^{1/d})=o(gH)
\]
since moderate products \(\mathfrak b\) are distinct squarefree ideals and the sum of \((N\mathfrak b)^{-1+1/d}\) over all ideals up to X is \(O_F(X^{1/d})\). For main term, the weighted prime measure on \(x=\log N\mathfrak p/\log n \in[1,t]\) with mass \(1/N\mathfrak p\) converges weakly to \(dx/x\), by fixed-field PNT/Mertens in ranges \([n^{u},n^{v}]\) for fixed \(1\le u<v\le t\). Products of these measures converge; the simplex boundary \(\sum x_i=t-\eta_0\) has Lebesgue measure zero. Repeated primes have total weight \(O_{F,t}(1/n)\) by summing \(1/(N\mathfrak p)^2\) (and the bounded total reciprocal mass of the other factors). The unordered k-subsets therefore have total reciprocal weight converging to
\[
 \frac1{k!}\int_{\substack{x_i\ge1\\\sum x_i\le t-\eta_0}}\prod_{i=1}^k\frac{dx_i}{x_i}=\frac{I_k(t-\eta_0)}{k!}.
\]

Tail products \(H/n^{\eta_0}<N\mathfrak b\le H\) have a rough complementary ideal \(\mathfrak m\) of norm≤\(n^{\eta_0}\). Overcount by choosing an ordered k−1 list of the prime ideals of \(\mathfrak b\) (each >n, norm≤H) and then its last prime ideal. With partial product \(B'=\prod_{i<k}N\mathfrak p_i\), last prime norm≤H/(B' N\mathfrak m). If this upper limit≤n there are no candidates; otherwise the prime ideal theorem bounds count by \(O_F(H/(B' N\mathfrak m\log n))\), uniformly (all upper limits ≥n). Therefore the tail is at most
\[
 O_F\left(\frac H{\log n}
       \left(\sum_{n<N\mathfrak p\le H}\frac1{N\mathfrak p}\right)^{k-1}
       \sum_{\substack{N\mathfrak m\le n^{\eta_0}\\\mathfrak m\ \mathrm{rough}}}\frac1{N\mathfrak m}\right)
 =O_{F,t}(gH\eta_0),
\]
using the rough harmonic Euler-product bound of the preceding note, with constant independent of ε_s,η0. For k=1 this is its familiar tail bound. Since t is fixed, \(I_k(t-\eta_0)=I_k(t)+O_t(\eta_0)\): the integrand is bounded by 1 on the finite cube [1,t]^k and the slab width gives \(O_t(\eta_0)\) (k=1 immediate). It follows that uniformly for fixed k,
\[
 T_k=\kappa_F gH\left(\frac{I_k(t)}{k!}+O_{F,t}(\tau+\eta_0)+o(1)\right).
\]
For k=0 set \(I_0(t)=1\). Summation yields
\[
 S_{\mathrm{rough,smooth}}=\kappa_F gH\left(\sum_{k=0}^{\lfloor t\rfloor}\frac{(-1)^k I_k(t)}{k!}+O_{F,t}(\tau+\eta_0)+o(1)\right)
 =\kappa_F gH(\rho(t)+O_{F,t}(\tau+\eta_0)+o(1)).
\]
The identity with Dickman follows directly: for t>1, \(t I_k'(t)=k I_{k-1}(t-1)\) by integrating over the simplex boundary and using \(t=\sum x_i\) to cancel one denominator in turn. The alternating sum therefore has delay differential equation \(t\rho'(t)=-\rho(t-1)\) and initial value 1. It is positive decreasing and tends to zero: differentiating gives \(t\rho(t)=\int_{t-1}^t\rho(u)\,du\) with equality at t=1; a first zero would contradict positivity of preceding integral, then the delay equation implies strict decrease and limit zero (otherwise its derivative would stay below −c/t). Thus unique t_\ell as defined.

Choose η0 and τ small relative to \(\rho(t)-1/\ell\). Remove the same bad prime ideal mass \(O(gH\delta_{\ell,\alpha}/\varepsilon_s)+o(gH)\) as before, and choose δ sufficiently small. More than \(1/\ell+\rho_0\) proportion of rough ideals then have character 1, yielding the identical smoothed Hecke contradiction. No need to alter the weight-level argument or log-height \(\le\delta n\log n\) result. For \(\ell=3\), \(t_3=e^{2/3}<2\), so old cutoff unchanged. For \(\ell\ge5\), \(\rho(e^{1-1/\ell})>1/\ell\) because \(t>2\) and positive k=2 term (there are no terms k≥3 at t≤e), hence strictly improved fixed exponent cutoff.
