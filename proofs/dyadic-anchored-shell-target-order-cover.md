# Actual anchored-shell obstruction to low smooth target-order square covers

*AI-assisted partial result. All prime owners and phase conditions in this theorem are genuine ones for a fixed integer shift. It excludes a specified smooth anchor-relative target-order menu from covering an eventual tail; an unrestricted infinite cover remains open.*

Fix integers \(b\ge2\), \(c\ne0\), \((b,c)=1\), and \(n_0\ge1\) such that \(b^{n_0}+c\ne0\) is squarefree in absolute value. Write
\[
 A=-c,\qquad B=b^{n_0},\qquad H_*=\max(|A|,B)>1,\qquad u=A/B .
\]
In particular \(u\ne\pm1\), as \((A,B)=1\) and \(B>1\).

Let \(S=\{\ell_1,\ldots,\ell_r\}\) be a fixed nonempty finite set of distinct rational primes, put \(L_S=\sum_{\ell\in S}\log\ell\), and define
\[
 H_k=\prod_{\ell\in S}\ell^k,\qquad
 n=n_0+H_k t,\quad t\ge1,\quad (t,\prod_{\ell\in S}\ell)=1.
\]
We refer to this set of exponents as the anchored shell at level \(k\). A genuine prime-square owner \(p\) satisfies \(p^2\mid b^n+c\). Its lifted period is \(m_p=\operatorname{ord}_{p^2}(b)\), defined since \(p\nmid b\).

For a fixed \(k\), put
\[
 q=q_p=\operatorname{ord}_{p^2}(u)
\]
at each genuine owner (the rational \(u\) is a unit at \(p\)). This order is nontrivial because the seed is squarefree. For \(U>0\), call a shell row screened if it has an owner with \(q\) supported on \(S\) and \(\log q\le U\). **No restriction is made on the prime factors of its actual lifted period \(m_p\).** Let \(D_k(U)\) be the relative natural density of screened rows inside the anchored shell; this density exists because this finite menu of quotients leads to finitely many owner primes, as shown below.

**Theorem.** For all sufficiently large \(k\), uniformly in \(U>0\),
\[
 D_k(U)\le \frac{\log H_*}{2}
 \sum_{\substack{q>1,\ \log q\le U\\ \operatorname{supp}(q)\subseteq S}}
    \frac1{k\sum_{\ell\mid q}\log\ell+\log q}
       +O_{b,c,n_0,S}(1/k).                                      \tag{1}
\]
For \(r\ge2\) and fixed \(\lambda>0\) this gives
\[
 D_k(\lambda k^{1/r})\le
 \frac{\lambda^r\log H_*}
 {2r! L_S\prod_{\ell\in S}\log\ell}+o(1).                         \tag{2}
\]
For \(r=1\), \(S=\{\ell\}\), the corresponding bound is
\[
 D_k(\lambda k)\le
 \frac{\log H_*}{2\log\ell}
          \log\!\left(1+\frac{\lambda}{\log\ell}\right)+o(1).    \tag{3}
\]
These bounds also hold up to \(o(1)\) for the proportion inside any interval of \(T\) consecutive multiplier integers \(t\), uniformly in its starting point, when \(U=\lambda k^{1/r}\) and
\[
 T\ge e^U k^{-1/(2r)}.                                          \tag{4}
\]

In particular, choose \(\lambda\) so that the right leading coefficient in (2) or (3) is strictly below one. If this fixed shift is eventually nonsquarefree, a positive proportion of each sufficiently large anchored shell, and of the intervals in (4) lying in the eventual tail, must have actual square owners whose anchor-relative orders \(q_p\) either have a prime factor outside \(S\) or satisfy \(\log q_p>\lambda k^{1/r}\). This is an obstruction to a low-excess \(S\)-smooth target-order eventual cover, not to arbitrary infinite covers.

## Exact local reduction

Write \(m'=m_p/(m_p,H_k)\), the exact order of \(b^{H_k}\) modulo \(p^2\). The contact says \(b^{H_k t}\equiv u\bmod p^2\), so
\[
                     q=\frac{m'}{(m',t)}>1 .
\]
The last strict inequality follows from squarefreeness of the seed. Since \(t\) is coprime to \(S\), the \(S\)-part of \(m'\) is exactly \(q\) whenever \(q\) is \(S\)-smooth, even when \(m'\) has an unrestricted cofactor coprime to \(S\). The finitely many primes \(p\in S\) and the prime 2 cannot be screened owners for sufficiently large \(k\): the \(S\)-part of each of their fixed lifted periods is then already absorbed by \(H_k\), forcing a screened \(q=1\). Hence \(p\notin S\) and \(p\) is odd, so in particular \(p\nmid q\).

At an odd prime the lifted period is either \(d_p=\operatorname{ord}_p(b)\) or \(p d_p\). Because \(p\notin S\), the \(S\)-part of \(m_p\) divides \(d_p\mid p-1\) in both cases. Since \(q\) is coprime to \(p\), the order of \(u\) modulo \(p\) is again exactly \(q\). Hence
\[
                  p^2\mid\Phi_q(A,B).
\]
Indeed all proper-divisor cyclotomic factors in \(A^q-B^q\) are units modulo \(p\) by the exact residue order. For each \(\ell\mid q\), if \(v_\ell(q)=j>0\) then \(v_\ell(m_p)=v_\ell(d_p)=k+j\). Thus, whether or not \(p\) is Wieferich,
\[
\log p\ge\log d_p\ge k\sum_{\ell\mid q}\log\ell+\log q.           \tag{5}
\]

Each \(q>1\) is associated to a fixed nonzero integer \(\Phi_q(A,B)\), irrespective of the possible values of \(m_p\) with that quotient. For distinct genuine owners assigned to this \(q\), the product of their squares divides that integer. The usual cyclotomic product formula gives the uniform bound
\[
 \log|\Phi_q(A,B)|\le\varphi(q)\log H_*+C_{A,B}.                 \tag{6}
\]
To check this even for negative \(A\), put \(\eta\) equal to the signed ratio of the smaller absolute base to the larger one. Then \(|\eta|<1\), and
\[
 \log|\Phi_q(A,B)|=\varphi(q)\log H_*+
                   \sum_{d\mid q}\mu(q/d)\log|1-\eta^d|.
\]
The sum of the absolute log corrections over all \(d\ge1\) converges. This proves (6).

For an individual owner, \(b^{H_k}\) has exact order \(m'\) modulo \(p^2\), hence there is exactly one eligible residue class \(t\bmod m'\). The \(S\)-part of \(m'\) is exactly \(q\), and that residue is coprime to \(q\). Among multipliers \(t\) coprime to \(S\), its relative density is \(1/[(m'/q)\varphi(q)]\le1/\varphi(q)\), by CRT with the primes of \(S\) outside \(q\). This inequality is valid even for arbitrarily large prime-to-\(S\) cofactor \(m'/q\). The count of genuine owners with this quotient, combining (5) and (6), is at most
\[
  \frac{\varphi(q)\log H_*+C_{A,B}}
       {2(k\sum_{\ell\mid q}\log\ell+\log q)} .                  \tag{7}
\]
Even if the classes overlap, summing their densities gives an upper bound. The fixed \(C_{A,B}\) contribution is \(O(1/k)\) because the Euler product over the finite \(S\) gives
\[
 \sum_{\substack{q\ge1\\\operatorname{supp}(q)\subseteq S}}
       \frac1{\varphi(q)}<\infty.
\]
This proves (1) and shows that the menu has finitely many owners for each \(k,U\).

## Counting quotient classes

The standard elementary lattice count for nonnegative exponent vectors with \(\sum_{\ell\in S}j_\ell\log\ell\le U\) is
\[
 \#\{q:\operatorname{supp}(q)\subseteq S,\ \log q\le U\}
   =\frac{U^r}{r!\prod_{\ell\in S}\log\ell}+O_S((1+U)^{r-1}).
\]
It follows by bracketing the simplex volume with unit boxes; vectors with at least one zero coordinate account for only \(O_S((1+U)^{r-1})\). For \(r\ge2\), \(U=\lambda k^{1/r}=o(k)\); full-support terms in (1) have denominator \(kL_S+\log q=kL_S(1+o(1))\) uniformly, and the lower-dimensional terms total \(O_S((1+U)^{r-1}/k)=o(1)\). This proves (2). For \(r=1\), take \(q=\ell^j\), \(1\le j\le\lfloor\lambda k/\log\ell\rfloor\), and sum \(1/((k+j)\log\ell)\), which proves (3) by the harmonic-sum asymptotics.

## Uniform actual multiplier windows

Each individual class \(t\bmod m'\), with \(S\)-part \(q\), subject to \(t\) coprime to \(S\), occurs in a window of \(T\) integers with count at most
\[
 \frac{\rho_S T}{\varphi(q)}+O_S(1),\qquad
                    \rho_S=\prod_{\ell\in S}(1-1/\ell).
\]
This is the elementary finite CRT inclusion-exclusion over the primes of \(S\) not dividing \(q\), uniformly in the initial point. The total number of eligible multipliers in the window is \(\rho_ST+O_S(1)\). Using (7) and \(\varphi(q)\le q\), the total number of screened owners is
\[
 \ll_{b,c,n_0,S}\frac1k
         \sum_{\substack{q>1,\log q\le U\\\operatorname{supp}(q)\subseteq S}}q
 \ll_{b,c,n_0,S}\frac{e^U(1+U)^{r-1}}{k}.
\]
For the last inequality, group the exponent vectors by log-size intervals of length one. For each interval with upper endpoint at most \(U\), fixing the first \(r-1\) exponents determines a bounded number of last exponents, giving \(O_S((1+U)^{r-1})\) vectors there; the exponentially decaying contribution from lower intervals is summable. With \(U=\lambda k^{1/r}\) the owner count is \(O(e^U k^{-1/r})\), so dividing the total \(O_S(1)\) per-class discrepancy by \(T\ge e^U k^{-1/(2r)}\) gives \(o(1)\). This also treats \(r=1\), and proves (4).

The argument uses actual lifted periods and actual anchor congruences, including their square depth. The lifted periods may have arbitrary prime factors outside \(S\); what is screened is the order of the fixed rational number \(u\) in the actual prime-square residue group. It neither bounds the unrestricted high target orders nor rules out owners for which this target order has prime factors outside \(S\). In particular, no fixed-shift squarefree-infinitude claim is made.

## A growing, optimized anchor covering all small actual target orders

There is also a useful growing-set version, in which the target order itself may be any integer up to a specified cutoff \(Q\); no smoothness restriction is imposed. Keep \(b,c,n_0,u,H_*\) fixed as above and fix a permitted coverage fraction \(0<\delta<1\). Take an integer \(Q\to\infty\), \(S_Q=\{\ell:\ell\le Q\}\), and define
\[
 a_\ell=\#\{2\le q\le Q:P^-(q)=\ell\},\qquad
 L=\sum_{\ell\le Q}\sqrt{a_\ell},\qquad K=\frac{\log H_*}{2\delta},
\]
where \(P^-(q)\) is the least prime factor. Set nonuniform anchor exponents and anchor
\[
 k_\ell=\left\lceil\frac{\max(2\log Q,\ K L\sqrt{a_\ell})}{\log\ell}\right\rceil,
 \qquad H=\prod_{\ell\le Q}\ell^{k_\ell}.
\]
Use rows \(n=n_0+Ht\) with \(t\ge1\) coprime to \(\prod_{\ell\le Q}\ell\).

**Claim.** The relative density of these rows having any genuine square owner \(p\) with \(q_p=\operatorname{ord}_{p^2}u\le Q\) is at most \(\delta+o(1)\), while
\[
 \log H=(K+o(1))\pi(Q)^2=(K+o(1))\frac{Q^2}{(\log Q)^2}.         \tag{11}
\]
The same bound holds within \(1\le t\le \lceil 2^{2\pi(Q)}Q^3\rceil\), where all row exponents have \(\log n=(1+o(1))\log H\). Thus the target-order cutoff on these actual anchored rows is
\[
 Q=\left(\frac{1}{2\sqrt K}+o(1)\right)
                       \sqrt{\log H}\,\log\log H .
\]
For an eventually nonsquarefree shift, at least \(1-\delta-o(1)\) of these anchored rows must have a genuine square owner with \(q_p>Q\).

To prove the claim, first no prime \(p\le Q\) can own a square on these rows. For \(p\nmid b\), its lifted period divides \(p(p-1)\), all of whose prime factors are at most \(Q\) and have exponents at most \(2\log Q/\log\ell\). It therefore divides \(H\), and the seed prevents its square occurrence. Primes \(p\mid b\) cannot be owners at all. Thus any owner \(p\) under consideration has \(p>Q\). Its target order \(q=q_p\le Q\) is automatically \(S_Q\)-smooth, and \(q>1\) by the seed. The previous argument for arbitrary lifted periods works with the separate anchor exponents \(k_\ell\): \(p^2\mid\Phi_q(A,B)\), the \(S_Q\)-part of \(m_p/(m_p,H)\) is \(q\), and
\[
 \log p\ge\sum_{\ell\mid q}k_\ell\log\ell+\log q .
\]
Each owner has relative class density at most \(1/\varphi(q)\). Therefore the relative covered density is at most
\[
 \frac{\log H_*}{2}
   \sum_{2\le q\le Q}\frac1{\sum_{\ell\mid q}k_\ell\log\ell+\log q}
 +\frac{C_{A,B}}2
   \sum_{2\le q\le Q}\frac1{\varphi(q)(\sum_{\ell\mid q}k_\ell\log\ell+\log q)} .
\]
Group the first sum by least prime factor. Its sum without the coefficient is bounded by
\[
             \sum_{\ell\le Q}\frac{a_\ell}{K L\sqrt{a_\ell}}
                =\frac1K .
\]
The correction is \(O(\log Q/L)=o(1)\), since \(\sum_{q\le Q}1/\varphi(q)\ll\log Q\): expand \(q/\varphi(q)=\sum_{d\mid q}\mu^2(d)/\varphi(d)\) and sum the convergent Euler product \(\sum_d\mu^2(d)/(d\varphi(d))\). The asserted density bound follows.

For \(\ell>\sqrt Q\) we have \(a_\ell=1\), and for the remaining primes Cauchy–Schwarz gives \(\sum_{\ell\le\sqrt Q}\sqrt{a_\ell}\le\sqrt{Q\pi(\sqrt Q)}=o(\pi(Q))\). Thus \(L\sim\pi(Q)\). Every \(a_\ell\ge1\), so \(K L\sqrt{a_\ell}>2\log Q\) for all large \(Q\). Summing the rounded anchor charges gives \(\log H=K L^2+O(\sum_{\ell\le Q}\log\ell)\), proving (11) by the prime number theorem.

For finite windows, the total number of candidate owner primes is \(O(Q^2/L)=O(Q\log Q)\) by the cyclotomic bound and the lower bound \(K L\) on every denominator above. For each owner, the relative phase class count in the first \(T\) multipliers differs from its expected raw count by at most \(O(2^{\pi(Q)})\): use CRT inclusion-exclusion over the primes of \(S_Q\) not dividing its phase modulus. The total number of eligible multipliers is \(\rho_{S_Q}T+O(2^{\pi(Q)})\), with \(\rho_{S_Q}=\prod_{\ell\le Q}(1-1/\ell)\asymp1/\log Q\) by Mertens. Taking \(T=\lceil2^{2\pi(Q)}Q^3\rceil\) makes the total discrepancy negligible relative to \(\rho_{S_Q}T\), and \(\log T=o(\log H)\). This proves the finite-window version and the row-size relation.

The anchor budget (11) is optimal for the particular union-bound sufficient condition just used, up to its leading constant. Indeed if exponents \(k_\ell\) give
\[
 \sum_{2\le q\le Q}\frac1{\sum_{\ell\mid q}k_\ell\log\ell+\log q}
                            \le \frac1K ,
\]
the prime \(q=\ell\) terms alone imply \(\sum_{\ell\le Q}1/((k_\ell+1)\log\ell)\le1/K\). By Cauchy–Schwarz, \(\sum_{\ell\le Q}(k_\ell+1)\log\ell\ge K\pi(Q)^2\), so necessarily \(\log H\ge K\pi(Q)^2-O(Q)\). This is a sharp statement about this formal upper-bound criterion, not a lower bound for the true density of square owners.

The construction has fixed shift and seed and arbitrarily large genuine rows. It still screens only bounded anchor-relative target orders \(q_p\), not the unrestricted remaining singleton owner.

## Exact sanity checks

The [standalone BigInt checker](../code/dyadic-anchored-target-order-check.cjs) constructs 605 finite contact examples with bases \(2\le b\le60\), primes \(p\le101\), one-primary anchors at \(k=1\), and nontrivial prime-to-anchor cofactors in the lifted phase modulus. Of these 599 use ordinary primes and six use base-specific Wieferich primes. For each, a compatible shift is selected modulo \(p^2\) and adjusted to be coprime to \(b\) with a squarefree seed \(b+c\). It verifies \(p^2\mid\Phi_q(-c,b)\), \(d_p\ge qH_1\), and the exact relative phase fraction \(1/[(m'/q)\varphi(q)]\) over 407,912 eligible residue checks. The largest \(q\) is 16. These are constructed finite checks of local identities, not fixed-shift squarefree-infinitude evidence.
