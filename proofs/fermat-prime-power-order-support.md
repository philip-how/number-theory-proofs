# Prime orders with few odd factors: a Chebotarev sieve

*AI-assisted proof note. No priority claim. This estimates the support of possible witnesses, not the number of Wieferich primes within it.*

Let $\operatorname{ord}_p(2)_{\rm odd}$ denote the odd part of the order. Then, unconditionally,
$$
\#\{p\le X:\operatorname{ord}_p(2)_{\rm odd}\text{ is an odd prime power}\}
\ll \frac{X}{\log X\,\log\log X}.
$$
The implied constant can be ineffective (Siegel's theorem). This counts all dyadic colors, and ordinary primes as well as Wieferich primes. In particular exact prime-rank Wieferich owners for Fermat $+1$ rows lie in a quantitatively sparse support; the bound is much larger than the known necessary count for failure and does not establish squarefree infinitude.

## Independent bad Frobenius conditions

For odd $\ell$ prime, call $\ell$ bad at $p$ if $p\equiv1\bmod\ell$ but $2$ is not an $\ell$th power in $\mathbb F_p^\times$. Then $\ell$ divides $\operatorname{ord}_p(2)$. For odd squarefree $m$ let $E_m=\mathbb Q(\zeta_m,2^{1/m})$. Its Galois group is the product of the groups for $E_\ell$ over primes $\ell\mid m$: over $\mathbb Q(\zeta_m)$, $T^m-2$ is Eisenstein at a prime over 2 (2 is unramified), and $E_m$ is the compositum of the $E_\ell$, by Bézout on $m/\ell$. Thus its degree is $m\varphi(m)=\prod_{\ell\mid m}\ell(\ell-1)$ and the injective product restriction map is onto. A bad $\ell$ condition is the set of $\ell-1$ nonidentity rotations on the identity cyclotomic fibre, and has density $1/\ell$. Therefore the joint bad condition for all $\ell\mid m$ has Frobenius density $1/m$.

Put $Z=(\log X)^{1/40}$. For odd squarefree $m\le Z^2$, effective Lagarias–Odlyzko Chebotarev gives
$$
A_m(X)=\operatorname{Li}(X)/m+O_B(X/(\log X)^B)
$$
for each fixed $B$, uniformly in $m$. Indeed the degree is $O(m^2)$, and the polynomial discriminant of $T^m-2$ yields $\log|\Delta_{E_m}|\ll m\varphi(m)\log(2m)$ by the relative discriminant bound. Thus the threshold $n(\log|\Delta|)^2$ is below $(\log X)^{1-\epsilon}$ and the effective exponential error is negligible even summing all relevant conjugacy classes (there are at most $O(m^2)$). For the exceptional zero, Stark's quadratic subfield reduction applies since $E_m/\mathbb Q$ is Galois. Any such quadratic subfield lies in $\mathbb Q(\zeta_m)$ because the radical extension degree is odd. Its Dirichlet conductor divides $m$. Siegel's bound gives $1-\beta\gg_\epsilon m^{-\epsilon}$, uniformly enough for the exceptional term to be smaller than every power-log error. Use PNT for $m=1$. See [Lagarias–Odlyzko in Cojocaru–Fouvry–Murty, Theorem 2.4](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/25D6EF9E08627D9EC8BE29188F4B84D8/S0008414X00025438a.pdf/div-class-title-the-square-sieve-and-the-lang-trotter-conjecture-div.pdf) and Stark, *Some effective cases of the Brauer–Siegel theorem*, Lemma 8/10.

## Direct Selberg weight and the small-rank exceptional rows

Use the elementary diagonal weight as in the repo's [chosen-translate cutoff](chosen-translate-ordinary-square-cutoffs.md). Set
$$
G=\sum_{k\le Z,\ k\text{ odd}}\frac{\mu^2(k)}{\varphi(k)}\gg\log Z,\qquad
u_k=\frac{\mu(k)}{G\varphi(k)}
$$
for odd squarefree $k\le Z$, zero otherwise. Define $\lambda_d/d=\sum_{d\mid k}\mu(k/d)u_k$. Then $\lambda_1=1$, $|\lambda_d|\le d$, and the square of the weight sum over all bad-divisor $d$ majorizes the indicator of having no bad prime through $Z$. The normalized main term is
$$
\sum_{d,e}\frac{\lambda_d\lambda_e}{[d,e]}
=\sum_k\varphi(k)\left(\sum_{k\mid d}\frac{\lambda_d}{d}\right)^2
=\frac1G.
$$
The Chebotarev errors remain negligible after summing $\ll Z^4$ total weight. Thus at most $O(X/(\log X\log Z))$ primes avoid all tested bad $\ell$.

If the odd rank is $r^j$ with $r>Z$, it avoids every tested bad prime and is counted above. If $r\le Z$, the possible exact ranks $2^s r^j\le X$ number $O(Z\log^2X)$. For a rank $t\le\sqrt X$, its actual owners divide $2^t-1$ and number $O(\sqrt X)$; for $t>\sqrt X$, they satisfy $p\equiv1\bmod t$ and again number $O(\sqrt X)$. These small-root rows therefore contribute $O(\sqrt X Z\log^2X)$, negligible. The same argument handles all ranks made entirely of primes through $Z$ (including 2): their count is $X^{o(1)}$ by Rankin, using any fixed positive exponent and the bound $\log\prod_{\ell\le Z}(1-\ell^{-\sigma})^{-1}=o(\log X)$.

The main argument also works on any fixed progression of primes coprime to its modulus, omitting its prime divisors from the tests. The Kummer fields for those remaining odd primes have maximal abelian subfield $\mathbb Q(\zeta_m)$ (the odd rotations lie in the commutator), disjoint from the fixed progression's cyclotomic field, so the joint density multiplies by the progression density. It also works in intervals $(X,X+H]$ with $H\ge X/(\log X)^B$ for fixed $B$, by the same difference of Chebotarev estimates and a sufficiently large error exponent. These are support bounds only, not direct estimates for the much sparser Wieferich subset.

## A fixed number of odd rank factors

 requiring at most k distinct odd order primes either gives an entirely Z-smooth rank (negligible as above) or at most k−1 bad tests. Group by the exact allowed bad product D, with $\omega(D)\le k-1$, enforce its tests, and sieve the remaining primes using the preceding weights restricted to coprime-to-D indices. Choose $Z$ a smaller fixed log-power depending on k, so joint fields up to $D Z^2$ still satisfy the same uniform estimates. The new denominator $G_D\gg(\varphi(D)/D)\log Z$: expand $\prod_{\ell\le Z^c,\ \ell\nmid 2D}(1+1/(\ell-1))$, normalize to independent selections of probabilities $1/\ell$, and use $\mathbb E\log d\ll c\log Z$ and Markov to retain at least half the weight on products d≤Z. The product is $\gg(\varphi(D)/D)\log Z$ by Mertens. The resulting grouped count is $O(X/(\varphi(D)\log X\log Z))$, so summing over at most k−1 primes gives the bound $O_k((X/\log X)(1+\log\log Z)^{k-1}/\log Z)$.

## Deductions from the Cureton–Thorner zero-free strip

*AI-assisted deductions. The fixed strip is the cited input, not a new proof of it. Neither conclusion settles squarefree infinitude.*

Use Cureton and Thorner, [A quasi-Riemann hypothesis for Dedekind zeta functions](https://hexagonmath.org/2610.00200v2), and the [pinned Lean development](https://github.com/AxiomMath/DedekindZetaZeroFree/tree/09afbb4ce6570c1615d58509dc197fc9f0956b7d): every number field's Dedekind zeta function is zero-free for $\Re s>31/32$. [Palomar's independent multi-kernel record](https://palomar-registry.org/entry?id=PALOMAR-2026-10-13-000010&version=2) reports checks of the stated theorem; the proof is used here as a cited input, not rerun. Our deductions use only this fixed strip, not GRH.

1. For each fixed integer $k\ge1$, the number of primes $p\le X$ for which the odd part of $\operatorname{ord}_p(2)$ has at most $k$ distinct prime factors is
$$
O_k\!\left(\frac{X(1+\log\log X)^{k-1}}{(\log X)^2}\right).
$$
In particular the support of all possible prime-power odd-rank Wieferich witnesses, across all dyadic colors, is $O(X/\log^2 X)$. This is still far too large to contradict the lower bound required by a hypothetical cover.

2. Fix finitely many dyadic colors $s$ and $Q=2^{s+1}$ in each. There is a $\delta>0$ such that at least half of the prime rows $R/2<r\le R$ for sufficiently large $R$ have **no** primitive factor of order $Qr$ with normalized cofactor $(p-1)/(Qr)\le R^\delta$, simultaneously for the chosen colors. With any cutoff $K(R)=R^{o(1)}$, the surviving relative fraction tends to one. This proves the polynomial-cofactor prime-row exclusion previously obtained under GRH by a fixed-strip input instead. It does not bound larger owners.

### Uniform smoothed split counts

Choose a fixed nonnegative smooth $\phi$ supported on $[1/4,3]$, at least one on $[1/2,2]$, and $I_\phi=\int_0^\infty\phi(t)\,dt$. For a normal field $L/\mathbb Q$ of degree $n$, the smoothed Dedekind explicit formula and the fixed strip give
$$
\sum_{\mathfrak p,j\ge1}\log N\mathfrak p\ \phi((N\mathfrak p)^j/Y)
=I_\phi Y+O_\phi\!\left(Y^{31/32}(\log|\Delta_L|+n)\right).
$$
For completeness, the zero contribution is bounded by rapid decay of the Mellin transform, the strip, and the standard unit-height zero-count $O(\log|\Delta_L|+n\log(2+|t|))$. The gamma and trivial terms have size $O_\phi(n Y^{1/2})$. Divide by $n$ and subtract ideal powers and residue degrees at least two. Their normalized contribution is at most $O_\phi(Y^{1/2}\log Y)$ since the rational prime is at most $\sqrt{3Y}$ and each rational prime contributes at most $n\log(3Y)$ over all such powers. For the fields here all ramified primes are supported on the indicated moduli, so their normalized contribution is harmless as well. Thus the split-rational-prime log weight has main term $I_\phi Y/n$ and error
$$
O_\phi\!\left(Y^{31/32}\big(1+\log|\Delta_L|/n\big)+Y^{1/2}\log Y\right).
$$
Normalized absolute constants are essential; no uniform unsmoothed Chebotarev estimate is assumed.

### Few odd factors at polynomial sieve depth

Use bad primes and Selberg weights as in the unconditional support sieve above. For odd squarefree $m$, a prime has every $\ell\mid m$ bad precisely as counted by the signed indicator
$$
\sum_{d\mid m}\mu(d)\cdot\mathbf 1_{\{p\ \mathrm{splits\ completely\ in}\ K_{m,d}\}},
\qquad K_{m,d}=\mathbb Q(\zeta_m,2^{1/d}),
$$
apart from ramified primes not in the smoothed range. In fact bad means $p\equiv1\bmod\ell$ but not splitting in $E_\ell$; expand the product of these differences. The degree of $K_{m,d}$ is $d\varphi(m)$ by Eisenstein over $\mathbb Q(\zeta_m)$ at a prime over 2. Its log root discriminant is $O(\log(2m))$ by the polynomial discriminant of $T^d-2$. The main weight is
$$I_\phi Y\sum_{d\mid m}\frac{\mu(d)}{d\varphi(m)}=\frac{I_\phi Y}{m},$$
and error $O(mY^{31/32}\log(2mY))$. Thus the usual density $1/m$ is available with power-saving error to small polynomial levels, using only Dedekind zeta functions of normal fields, not estimates for arbitrary Frobenius classes.

Choose $Z=Y^\epsilon$ with tiny fixed $\epsilon>0$ depending on $k$, for example $(2k+4)\epsilon<1/32$. If the whole rank is supported on primes through $Z$, and has at most $k$ distinct odd primes, there are $O_k(Z^k(\log Y)^{k+1})$ possible exact ranks $t$ up to $2Y$. Each supplies at most $O(\sqrt Y)$ primes: for $t\le\sqrt Y$ count prime divisors of $2^t-1$, and for $t>\sqrt Y$ count integers in $1\bmod t$. This is negligible for the same choice of $\epsilon$.

Otherwise at least one of the at most $k$ odd order primes exceeds $Z$, and so at most $k-1$ tested primes are bad. Group by their exact squarefree product $D$, of at most $k-1$ prime factors, and use Selberg deletion of all remaining bad primes through $Z$. With the weights from the linked support note restricted to $(d,D)=1$, the denominator is $\gg (\varphi(D)/D)\log Z$. Because the desired condition is multiplied by $1/D$, the main bound on each group is $O(Y/(\varphi(D)\log Y\log Z))$ after removing the log weight. For the errors, every tested product has $m\le Z^{k+1}$, the total squared-weight bound per $D$ is $O(Z^4)$, and there are at most $Z^{k-1}$ choices of $D$. The resulting total is $O(Y^{31/32}Z^{2k+4}\operatorname{polylog}Y)=o(Y/\log^2Y)$. Sum the main terms using
$$
\sum_{\substack{D\mid\prod_{3\le\ell\le Z}\ell\\ \omega(D)\le k-1}}\frac1{\varphi(D)}\ll_k(1+\log\log Z)^{k-1},
$$
and sum dyadic intervals.

### Polynomial cofactor exclusion on prime rows

Use the fields $L_{k,d}=\mathbb Q(\zeta_{Qkd},2^{1/k})$ from [the earlier prime-row cutoff](fermat-prime-power-rank-cutoffs.md). To avoid overloading $k$ in 1, here $k$ denotes the normalized cofactor and $d$ the odd squarefree sieve divisor. If $p=1+Qkr$ is primitive, $2$ is a $k$th power mod $p$. Thus the necessary conditions with $d\mid r$ are equivalent to $p$ splitting in $L_{k,d}$. The radical degree over the cyclotomic field is $k$ or $k/2$: if it is $e$, then $2^{1/(k/e)}$ lies in an abelian field, whereas this real Eisenstein radical is nonnormal for degree at least three. The case $k/2$ occurs precisely when $k$ is even and $8\mid Qk$ (independent of odd $d$), by the conductor of $\sqrt2$. So
$$
[L_{k,d}:\mathbb Q]=e\varphi(Qkd),\qquad
g(\ell)=\frac{[L_{k,1}:\mathbb Q]}{[L_{k,\ell}:\mathbb Q]}=
\begin{cases}1/\ell,&\ell\mid Qk,\\1/(\ell-1),&\ell\nmid Qk.\end{cases}
$$
The relative polynomial $T^e-2^{e/k}$ has constant term 2 or $\sqrt2$, and its discriminant proves log root discriminant $O(\log(2Qkd))$.

Sieve primality of $r$ by odd squarefree $d\le Z=R^\epsilon$, using the smoothed split count with $Y=QkR$ and the fixed bump above. All rows $R/2<r\le R$ correspond to $p/Y\in[1/2,2]$. The dimension-one Selberg denominator is $\gg\log Z$ uniformly because the $g(\ell)$ above differ from $1/\ell$ by a summable $O(1/\ell^2)$, and the weights have size $O(\log Z)$. After dividing by $\log R$, the per-cofactor main bound is $O(R/(\varphi(k)\log R\log Z))$. Summing $k\le K$ gives main term $O(R(1+\log K)/(\log R\log Z))$ and error
$$ O_Q(R^{31/32}K^2Z^2\operatorname{polylog}R). $$
Choose $\epsilon,\delta>0$ with $2\epsilon+2\delta<1/32$ and take $K=R^\delta$. The error is $o(R/\log R)$, and the main bound is $O((\delta/\epsilon)R/\log R)$. Choosing $\delta$ small enough relative to the finite color family leaves at least half the prime rows by the PNT. For $K=R^{o(1)}$ the losses are $o(R/\log R)$. An owner prime can still be much larger than the polynomial cutoff, so this is not a positive-density theorem for fully squarefree rows.

### Prime-modulus Erdős–Kac consequence and attribution

Filip Saidak, “New Erdős–Kac type theorems,” Archiv der Mathematik 85 (2005), 345–361, Theorem 1.1 (https://uncg.edu/~f_saidak/basel.pdf), already states the following Gaussian limit for squarefree fixed bases under the quasi-GRH uniform Kummer strip/split-count condition in Lemma 2.3. The checked 31/32 strip discharges the hypothesis for base 2; this is not a new law. Saidak's Lemma 5.2 also establishes stronger bounded moments of the residual index under that condition.

For a short direct proof, set I(p)=(p−1)/ord_p(2). On Y<p≤2Y the event ℓ|I(p) for prime ℓ is complete splitting in E_ℓ=Q(ζ_ℓ,2^(1/ℓ)), of degree ℓ(ℓ−1). Summing the nonnegative smoothing majorant's splitting count over ℓ≤Y^ε gives O(Y/log Y) since Σ_ℓ1/(ℓ(ℓ−1)) converges and ε<1/32 makes summed strip errors o(Y/log Y). At most O_ε(1) larger primes divide any I(p), as I(p)≤2Y. Dyadic summation and Markov therefore give ω(I(p))=O_P(1). The difference between ω(p−1) and ω(ord_p(2)) is at most ω(I(p)). Halberstam’s shifted-prime Erdős–Kac law for ω(p−1) and Slutsky then give the standard Gaussian limit for (ω(ord_p(2))−log log p)/sqrt(log log p) over primes p≤X. This specifically uses prime moduli; no composite-modulus conclusion is made here.


## Growing numbers of rank factors: a lower-tail estimate

The grouped sieve also gives a bound with a growing factor threshold. Let
\(I(u)=1-u+u\log u\) for \(0<u<1\), and let \(\omega_{\rm odd}\) count distinct odd prime factors. For fixed \(0<u<1\), the proportion of primes \(p\le X\) with
\(\omega_{\rm odd}(\operatorname{ord}_p(2))\le u\log_3 X\) is at most
\[
 (\log_2 X)^{-I(u)+o(1)}
\]
using the unconditional polylogarithmic-depth sieve. With the cited fixed zero-free strip, the proportion with
\(\omega_{\rm odd}(\operatorname{ord}_p(2))\le u\log_2 X\) is at most
\[
 (\log X)^{-I(u)+o(1)}.
\]
Here the iterated logarithms are natural.

For uniformity when \(k\) grows, take the test bound \(Z=(\log X)^{c/(k+1)}\) in the first case and \(Z=X^{c/(k+1)}\) in the second, with an absolute sufficiently small \(c>0\). The polynomial growth of the fields and total sieve weights in \(Z^{O(k+1)}\) satisfies the same error bounds as above. For the unconditional case, all joint moduli are bounded by a fixed sufficiently small power of \(\log X\); for the strip case they are bounded by a sufficiently small power of \(X\). The exceptional ranks with all odd factors through \(Z\) can now be counted as \(O((1+Z)^k(1+\log X)^{k+1})\) possible ranks. Splitting ranks at \(\sqrt X\) as before leaves a power-saving exceptional count in both cases. Omitting the bad product \(D\) from a sieve changes its denominator by at most \(D/\varphi(D)\): decompose the squarefree summands of the full denominator into their factors dividing \(D\) and those coprime to \(D\). Thus the constants in the grouped main estimate can be taken absolute.

Writing \(L=\sum_{\ell\le Z,\,\ell\ {\rm odd\ prime}}1/(\ell-1)=\log\log Z+O(1)\), the summed main estimate divided by \(\pi(X)\) is
\[
 \ll \frac{1}{\log Z}\sum_{j<k}\frac{L^j}{j!}.
\]
In the first case \(k=\lfloor u\log_3 X\rfloor\), and in the second \(k=\lfloor u\log_2 X\rfloor\); in each \(k/L\to u\). Stirling's formula bounds the expression by \(\exp(-I(u)L+o(L))\). In the smoothed strip argument, sum the bound on dyadic blocks, treating \(p\le\sqrt X\) trivially; on the remaining blocks the iterated logs in this estimate differ by \(O(1)\), so the exponent stays the same. These are bounds for the rank support, not for the high square divisors themselves.
