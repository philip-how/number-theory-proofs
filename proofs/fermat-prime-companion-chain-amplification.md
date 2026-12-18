# Prime-factor chains amplify an eventual Fermat square cover

*AI-assisted proof note. This is an implication of a hypothetical persistent covering, not a squarefree-infinitude proof.*

Let \(b(M)=\prod_p p^{\lfloor v_p(M)/2\rfloor}\), the square root of the largest square dividing \(M\). Fix \(s\ge0\), put \(A=2^{2^s}\) and \(C=2^{s+1}\), and suppose \(A+1\) is squarefree. If \(A^r+1\) is nonsquarefree for every sufficiently large prime \(r\), then \(b(2^n+1)/n^2\) is unbounded on an explicit multiplicative chain of exponents \(n\) with squarefree odd part. The corresponding assertion simultaneously in \(t\) distinct squarefree Fermat colors forces \(b(2^N-1)/N^{t+1}\) to be unbounded on a single Mersenne chain.

For an odd prime \(r\ge7\) not dividing \(A+1\), all primes dividing \(\Psi(r)=(A^r+1)/(A+1)=\Phi_{Cr}(2)\) have exact multiplicative order \(Cr\) in base \(2\). Indeed a prime divisor either has this order or divides the seed; by LTE the latter could contribute to the quotient only if it equals \(r\), which was excluded. The layer is not a proper perfect power: apply [Bennett and Levin, Proposition 1](https://personal.math.ubc.ca/~bennett/BeLe-Mona-2015.pdf), to the base \(-A\) in the Nagell–Ljunggren equation. The exceptional indices are at most five. Otherwise the perfect-power exponent would be odd at least three and some prime divisor of \(-A\) would be 1 modulo that exponent, impossible because its only prime divisor is 2. See also [Pineda Montoya, Proposition 8.1](https://hexagonmath.org/pdf/2612.02751v1).

In the hypothetical tail choose a square owner \(p_i\) in the layer at a prime \(r_i\). The layer has a distinct prime factor \(r_{i+1}\), else it would be a proper perfect power. This supplies an infinite chain, with \(r_{i+1}>Cr_i\). For \(u_m=r_0\cdots r_m\), all \(p_i\) with \(i\le m\) still divide \(A^{u_m}+1\) to exponent at least two. Each \(r_i\) with \(1\le i\le m\) divides \(A^{r_{i-1}}+1\), and because \(r_i\mid u_m/r_{i-1}\), LTE makes its valuation at least two in \(A^{u_m}+1\). The two sets of primes are disjoint: exact orders force \(p_j=r_i\) only if \(j=i-1\), which the choice of distinct companion excludes; \(r_0\) is smaller than all \(p_j\). Thus
\[
b(2^{2^s u_m}+1)\ \ge\ \frac{u_m}{r_0}\prod_{i=0}^m p_i
\ >\ C^{m+1}u_m^2/r_0.
\]

For several colors \(S\), build the companion chain in just one of them and choose one square owner \(p_{i,s}\) in every color at \(r_i\). Exact orders \(2^{s+1}r_i\) distinguish these primes from one another and from the chain primes in the other color. With \(N=2^{1+\max S}u_m\), each of those orders divides \(N\); all their squares divide \(2^N-1\), as do the chain squares by LTE in the chosen color. Hence
\[
b(2^N-1)>\left(\prod_{s\in S}2^{s+1}\right)^{m+1}u_m^{|S|+1}/r_0.
\]
The known distinct-prime factorizations of the [first twelve Fermat seeds](https://maths-people.anu.edu.au/brent/pd/rpb161.pdf) give \(t=12\). In particular, if \(2^n+1\) were squarefree only finitely often, the Mersenne ratio \(b(2^N-1)/N^{13}\) would be unbounded on this chain. No upper bound ruling out that behavior is proved here. The implication deliberately uses extremal exponent choices, not typical rows.


## A reusable carrier and a quantitative amplification

The same covering hypothesis gives a quantitative improvement without using Nagell–Ljunggren. Fix a palette \(S\) of \(t\) colors, a color \(s_0\in S\), and a large integer \(K\). Let \(L\) be the product of the odd primes up to \(1+K\max_{s\in S}2^{s+1}\); thus \(\log L=O_S(K)\) by Chebyshev's estimate. Set \(C_0=2^{s_0+1}\). By the [primitive divisor theorem](https://zenodo.org/records/2131326), choose \(r_0\) of exact order \(C_0L\), and recursively choose \(r_{i+1}\) of exact order \(C_0Lr_i\). There are no exceptional ranks for large \(K\). These are increasing primes congruent to 1 modulo \(L\). Every chain vertex has an order with composite odd part, so is distinct from every pure prime-rank owner \(p_{i,s}\).

For \(p_{i,s}=1+2^{s+1}r_i k\) we must have \(k>K\): otherwise an odd prime divisor \(q\) of \(1+2^{s+1}k\) divides \(L\), and hence divides \(p_{i,s}\), which is greater than \(r_i>L\ge q\). Now put \(U=L\prod_{i=0}^m r_i\). Every vertex \(r_i\), including \(r_0\), contributes a square by LTE: its original odd rank is \(L\) or \(Lr_{i-1}\), and the multiplier to \(U\) contains \(r_i\). All selected pure owners also contribute squares. Consequently, for \(N=2^{1+\max S}U\),
\[
\frac{b(2^N-1)}{N^{t+1}} >
\frac{(K^t\prod_{s\in S} 2^{s+1})^{m+1}}
{(2^{1+\max S})^{t+1}L^{t+1}}.
\]
In a single color the same bound with the appropriate fixed power-of-two constant holds for \(b(2^{2^s U}+1)/(2^sU)^2\), since all the odd multipliers are odd.

Take \(K=m\) and increase \(m\). The logarithm of the lower bound is \(t m\log m-O_S(m)\). Also \(r_0\le 2^{C_0L}\) and \(r_{i+1}\le 2^{C_0Lr_i}\); after rescaling by a sufficiently large fixed multiple of \(C_0L\), the chain is bounded above by \(m\) applications of the exponential function. Since \(\log N\le O_S(\log L)+(m+1)\log r_m\), the iterated logarithm \(\ell=\log^* N\) is at most \(m+O_S(\log^*m+1)\). The ratio is therefore at least \(\exp((t-o(1))\,\ell\log\ell)\) along these exponents, whose odd parts are squarefree. This strengthens the consequence of the hypothetical covering, but gives no upper bound contradicting it.


## A stronger consequence on squarefree-odd-part exponents

In fact, with the same persistent-cover hypothesis in \(t\) colors, there are exponents \(N\) of squarefree odd part on which
\[
\log\frac{b(2^N-1)}{N^{t+1}}
 \ \ge\ (t-o(1))\frac{\log N\,\log_3 N}{\log_2 N}.
\]
Here \(\log_j\) is the \(j\)-fold iterated natural logarithm. In one color the corresponding plus-sign bound holds with \(t=1\), for \(b(2^n+1)/n^2\). The argument uses the ordinary Chebotarev theorem for fixed fields and an upper-bound sieve, not GRH.

Choose \(s_0\) from the palette. In \((X/2,X]\), there are \(\gg_{s_0}X/\log X\) primes \(q\) with \(v_2(\operatorname{ord}_q(2))=s_0+1\), with the odd part of \(q-1\) squarefree, and with \(P^+(q-1)\le X^\eta\) for a suitable fixed \(\eta<1\). To see the color condition, for \(s_0=0,1\) take \(q\equiv3,5\pmod8\), respectively. For \(s_0\ge2\), prescribe \(v_2(q-1)=s_0+2\) and that 2 is square but not fourth-power modulo \(q\). The splitting field \(\mathbb Q(i,\sqrt[4]2)\) has dihedral group of order 8 and maximal abelian subfield \(\mathbb Q(i,\sqrt2)=\mathbb Q(\zeta_8)\). Its central involution sends \(\sqrt[4]2\) to \(-\sqrt[4]2\). It agrees on the intersection with the prescribed automorphism of \(\mathbb Q(\zeta_{2^{s_0+3}})\), so Chebotarev gives a positive-density class, in a field ramified only at 2.

This field is disjoint from each fixed odd cyclotomic field, since their common normal subfield is unramified at all finite primes. Excluding \(q\equiv1\pmod{\ell^2}\) for odd primes \(\ell\le B\) therefore retains the original class density times \(\prod_{3\le\ell\le B}(1-1/\varphi(\ell^2))\), bounded away from zero. For \(B<\ell\le X^{1/4}\) the Brun–Titchmarsh bound gives \(O(X/(B\log X))\) possible \(q\); for larger \(\ell\), summing at most \(X/\ell^2\) each gives \(O(X^{3/4})\). Fix \(B\) large first. Finally, a \(q\) with \(q-1=k\ell\), \(\ell>X^\eta\) prime, is counted by summing the [two-linear-form Brun bound](https://arxiv.org/pdf/0704.1327) for \(\ell,k\ell+1\):
\[
 \ll\sum_{k\le X^{1-\eta}}\frac{X}{\varphi(k)\log^2(X/k)}
 \ll ((1-\eta)+1/\log X)\frac{X}{\log X}
 \qquad (\eta\ge .9).
\]
Choosing \(\eta\) sufficiently close to 1 leaves the required set \(\mathcal Q\).

Set \(a_q=\operatorname{ord}_q(2)/2^{s_0+1}\), and
\[
 U=\operatorname{lcm}_{q\in\mathcal Q}(q,a_q).
\]
The \(a_q\) are squarefree and their prime factors are at most \(X^\eta\), so \(U\) is odd squarefree and \(\log U=\sum_{q\in\mathcal Q}\log q+O(X^\eta)\). In the row \(2^{2^{s_0}U}+1\), each \(q\in\mathcal Q\) contributes a square by LTE from its odd rank \(a_q\) and the multiplier \(U/a_q\), which includes \(q\). Their squares also divide \(2^N-1\) for \(N=2^{1+\max S}U\). The covering hypothesis supplies \(t\) genuine square owners \(p_{q,s}=1+2^{s+1}qk\) of exact order \(2^{s+1}q\) in every such row of prime rank \(q\), for large \(X\). Here “row of prime rank” refers to the original Fermat layer at \(q\); all of these owner squares then divide the common Mersenne number. For one color they instead all divide the common plus number. Exact orders distinguish the owners, and \(p_{q,s}>X\) distinguishes them from the \(q\)'s.

For each \(s\), summing the same Brun bound over \(k\le\log X/\log\log X\) shows the number of exceptional \(q\) is \(o(X/\log X)\). Indeed the per-\(k\) estimate is \(O_S((k/\varphi(k))X/\log^2 X)\) and \(k/\varphi(k)\) is bounded on average. So for all but \(o(|\mathcal Q|)\) primes \(q\), all \(t\) owners have \(\log(p_{q,s}/q)\ge(1-o(1))\log\log X\). Multiplying the squares and subtracting \((t+1)\log N\) gives
\[
 \log\frac{b(2^N-1)}{N^{t+1}}
 \ge (t-o(1))|\mathcal Q|\log\log X-O_S(X^\eta).
\]
Now \(\log N\sim|\mathcal Q|\log X\asymp_S X\). This proves the bound stated above. In particular any upper bound \(b(2^N-1)=O(N^{13})\) on this explicit family would already imply infinitely many squarefree \(2^n+1\); such an upper bound remains unknown.


## Conditional improvement assuming Dedekind GRH

**Assume GRH for the Dedekind zeta functions of the fields below.** The same hypothetical prime-rank cover then forces \(b(2^N-1)\ge N^{t+1+\varepsilon_S}\) for some fixed \(\varepsilon_S>0\) on the tailored squarefree-odd-part exponents, for all sufficiently large construction parameters \(X\). In a single color it likewise forces \(b(2^n+1)\ge n^{2+\varepsilon_s}\). This is a conditional strengthening of the preceding implication, not a contradiction to either cover.

Fix \(C=2^{s+1}\). A prime \(p=1+Ckr\) of exact order \(Cr\) splits completely in \(K_k=\mathbb Q(\zeta_{Ck},2^{1/k})\): its residue group is cyclic, \(Ck\mid p-1\), and 2 is a \(k\)-th power modulo \(p\). If squarefree \(d\mid r\) and \((d,2Ck)=1\), it also splits in \(\mathbb Q(\zeta_d)\). These two Galois fields are disjoint by their disjoint finite ramification. The degree of \(K_k\) is at least \(k\varphi(Ck)/2\): if its degree over \(\mathbb Q(\zeta_{Ck})\) is \(m\mid k\), then \(2^{m/k}\) is fixed by the Kummer group. The real field generated by \(2^{m/k}\) would be a Galois subfield of a cyclotomic field, which is impossible when \(k/m>2\): the Eisenstein polynomial \(T^{k/m}-2\) has nonreal roots.

Apply upper-bound Selberg sieve to \(r=(p-1)/(Ck)\in(X/2,X]\) with moduli coprime to \(2Ck\). Put \(Z=X^{1/100}\), \(k\le X^\delta\), \(\delta\le1/1000\). The dimension-one local weights are \(g(d)=1/\varphi(d)\) for squarefree allowed \(d\): count complete splitting in \(K_k\mathbb Q(\zeta_d)\) using [effective Chebotarev under GRH](https://www.numdam.org/item/PMIHES_1981__54__123_0.pdf). The sieved main-term numerator is \(O_C(kX/([K_k:\mathbb Q]\log X))\), and the Selberg denominator is at least
\[
 \sum_{\substack{d\le Z\\ (d,2Ck)=1}}\mu^2(d)/d
 \ \gg\ \frac{\varphi(2Ck)}{2Ck}\log Z.
\]
For this inequality decompose each unrestricted squarefree \(d\le Z\) into the part supported on primes of \(2Ck\) and a coprime part, then use \(\sum_{d\le Z}\mu^2(d)/d\gg\log Z\).

For uniform error control, the field for \([d,e]\) with sieve weights supported on \(d,e\le Z\) has degree \(O_C(k^2Z^2)\) and log root discriminant \(O_C(\log X)\). In fact over the cyclotomic part the relative minimal polynomial of \(\alpha=2^{1/k}\) has form \(T^m-\alpha^m\), with \(m\mid k\); the relative discriminant divides that polynomial's discriminant, and \(|\sigma(\alpha^m)|=2^{m/k}\) for every embedding \(\sigma\). This gives the stated root-discriminant bound. The GRH error per modulus is \(O_C(\sqrt{kX}\, k^2Z^2\log X)\) using the full degree, and \(|\lambda_d|\le d\) is sufficient for the Selberg weights. Summed over \(d,e,k\), the error is bounded by \(O_C(X^{1/2} Z^6 X^{(7/2)\delta}\log X)=o(X/\log X)\).

The sum of the main bounds over \(k\le X^\delta\) is
\[
 \ll_C \frac{X}{\log^2 X}\sum_{k\le X^\delta}\frac{k}{\varphi(k)^2}
 \ll_C \delta\,\frac{X}{\log X} + O_C(X/\log^2 X).
\]
The last step follows by expanding \((k/\varphi(k))^2\) into a nonnegative squarefree-divisor sum with local increments \(O(1/p)\). Choose \(\delta>0\) small compared to the positive density of \(\mathcal Q\) and sum over the finite palette. A positive fraction of \(\mathcal Q\) then admit no owner of index \(k\le X^\delta\) in any palette color. Their selected pure owners each contribute at least \(\delta\log X\) to \(\log(p_{q,s}/q)\). The auxiliary carrier cost is \(O(X^\eta)=o(X)\), so the surplus is a fixed positive multiple of \(\log N\), proving the conditional claim.
