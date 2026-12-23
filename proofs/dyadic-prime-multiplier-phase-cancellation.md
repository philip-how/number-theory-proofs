# Prime-multiplier phase cancellation and genuine ordinary-square target-order sieve

*AI-assisted partial result for a fixed integer shift. The owner prime height is unrestricted. This clears ordinary square owners on density-one prime-multiplier rows within specified target-order ranges, and constrains the surviving cancellation branch. It does not exclude common-Wieferich owners or arbitrary isolated square owners.*

Fix integers \(b\ge2\), \(c\ne0\), \((b,c)=1\), and a seed \(n_0\ge1\) such that \(b^{n_0}+c\ne0\) is squarefree in absolute value. Put
\[
 A=-c,\quad B=b^{n_0},\quad u=A/B,\quad H_*=\max(|A|,B).
\]
Thus \(u\ne\pm1\). Let \(T\to\infty\), and let \(t\) run over the primes in \([T,2T]\). For any integer anchor \(H\ge1\), possibly depending on \(T\), consider genuine rows
\[
                        n=n_0+Ht .
\]
A square owner \(p\) always means an actual prime with \(p^2\mid b^n+c\). It is automatically coprime to \(bc\). Define
\[
 d_b=\operatorname{ord}_p(b),\quad
 d=\operatorname{ord}_p(u),\quad
 m=\operatorname{ord}_{p^2}(b),\quad
 q=\operatorname{ord}_{p^2}(u),\quad
 m'=\frac{m}{(m,H)} .
\]
At a genuine contact,
\[
                    b^{Ht}\equiv u\bmod p^2,\qquad
                    q=\frac{m'}{(m',t)}>1.                              \tag{1}
\]
The strict inequality follows from the squarefree seed. We say **prime-multiplier cancellation** occurs if \(t\mid m'\); then \(q=m'/t\). It is **wild cancellation** when \(p=t\), and **tame cancellation** when \(p\ne t\). This describes exact actual phase cancellation, not just divisibility by a hypothetical period.

## 1. A uniform cancellation sieve for any target-order menu

For a finite set \(\mathcal D\) of positive integers define its mass
\[
                 M(\mathcal D)=\sum_{d\in\mathcal D}\varphi(d).
\]
Uniformly for all anchors \(H\), the number of prime multipliers \(t\in[T,2T]\) having any genuine square owner with cancellation and \(d\in\mathcal D\) is at most
\[
 \frac{\log H_*}{\log T}M(\mathcal D)
       +O_{b,c,n_0}\!\left(\frac{|\mathcal D|}{\log T}\right).             \tag{2}
\]
In particular the relative exceptional proportion among prime multipliers is \(O_{b,c,n_0}(M(\mathcal D)/T)\). There is no bound on owner height, index, native Wieferich depth, or the size of \(H\).

**Proof.** At every such prime \(p\), its exact residue-field order \(d\) satisfies
\[
                            p\mid\Phi_d(A,B),                            \tag{3}
\]
where \(\Phi_d\) is the homogeneous cyclotomic polynomial. For \(p\ne t\), cancellation \(t\mid m'\) implies \(t\mid m\). Since \(t\ne p\), the usual lifted-order formula \(m=d_b\) or \(m=pd_b\) for odd primes gives \(t\mid d_b\mid p-1\). Thus \(p>t\ge T\). The same conclusion \(p\ge T\) is immediate in the wild case \(p=t\). The fixed prime 2 has period at most 2 and cannot cause such cancellation once \(T>2\).

For a fixed \(p>2T\), at most \(\log p/\log T\) primes in \([T,2T]\) divide \(p-1\), by the product of these distinct divisors; no wild multiplier can equal \(p\). For \(T\le p\le2T\), no prime \(t\in[T,2T]\) divides \(p-1\): a nontrivial multiple would be at least \(2T>p-1\), while \(p-1\) itself is even and not prime. There is at most the wild multiplier \(t=p\), again bounded by \(\log p/\log T\). Consequently the cancellation count is at most
\[
  \frac1{\log T}\sum_{d\in\mathcal D}
                           \sum_{p\mid\Phi_d(A,B)}\log p
     \le \frac1{\log T}\sum_{d\in\mathcal D}\log|\Phi_d(A,B)|.
\]
The uniform homogeneous cyclotomic magnitude estimate
\[
                   \log|\Phi_d(A,B)|\le\varphi(d)\log H_*+C_{A,B}
\]
follows by factoring out the larger absolute base in the product formula and summing the absolutely convergent log corrections. It holds also for \(d=1\) since \(u\ne1\). This proves (2). \(\square\)

In particular all tame target orders \(d\le D=o(\sqrt T)\) can be screened for cancellation on density-one prime multipliers. Prime \(d\le D=o(\sqrt{T\log T})\) and orders supported on any fixed set of \(r\) primes with \(D=o(T/(\log T)^{r-1})\) are also screened. For the latter use the elementary count of nonnegative exponent vectors in each unit log-size layer, giving \(\sum_{d\le D,\ {\rm supp}(d)\subseteq S}\varphi(d)\ll_S D(1+\log D)^{r-1}\). The prime case follows from partial summation of the prime number theorem.

## 2. An all-height ordinary-square sieve with any o(T) target mass

Choose any integer \(Q=Q(T)\to\infty\), \(Q<T\), and an anchor \(H\) satisfying:
- all prime factors of \(H\) are at most \(Q\);
- for every \(p\le Q\) with \(p\nmid b\), its lifted period modulo \(p^2\) divides \(H\).

For example one may take
\[
              H=\prod_{\ell\le Q,\ \ell\text{ prime}}
                      \ell^{\lceil2\log Q/\log\ell\rceil},
              \qquad \log H=O(Q).                                      \tag{4}
\]
The period at a prime \(p\le Q\) divides \(p(p-1)\), which divides this anchor.

Call an odd prime \(p\) ordinary for base \(b\) when \(b^{p-1}\not\equiv1\bmod p^2\). All primes \(p\le Q\) are excluded from owning squares on these rows by the seed and the anchor. For any finite menu \(\mathcal D=\mathcal D(T)\) with \(M(\mathcal D)=o(T)\), a density-one set of the prime multipliers has no actual ordinary owner with \(d=\operatorname{ord}_p u\in\mathcal D\), at any owner height.

**Proof.** By (2), cancellation contributes \(O(M(\mathcal D)/T)\) to the relative exceptional proportion. On the remaining branch a genuine ordinary owner has \(p>Q\), so \(p\nmid H\), and \(m=pd_b\). From (1), \((m',t)=1\), hence
\[
                q=m'=p\,d,\qquad d_b=d(d_b,H).                          \tag{5}
\]
Indeed \(m'=p d_b/(d_b,H)\) contains the full wild \(p\)-factor; reduction of \(u\)'s order modulo \(p^2\) to its residue-field order deletes that factor exactly. For a fixed owner \(p\), the phase condition on \(t\) is at most one residue class modulo \(m'=pd\) because \(b^H\) has exact order \(m'\). In this noncancelled case the residue is coprime to \(m'\), since the element \(u\) has order \(m'\).

We use the elementary reciprocal-order estimate for this fixed non-root-of-unity rational \(u=A/B\):
\[
 R_u(V):=\sum_{\substack{p>V\\p\nmid AB}}
                \frac1{p\,\varphi(\operatorname{ord}_p u)}
        \ll_{A,B}\frac{\log\log(3V)}{\sqrt V\log(2V)}.                   \tag{6}
\]
For clarity, in a prime dyad \(Y<p\le2Y\), primes of prescribed order \(d\le\sqrt Y\) divide the fixed nonzero \(A^d-B^d\), and their number is \(O_{A,B}(d/\log Y)\). Their total contribution is \(O((Y\log Y)^{-1}\sum_{d\le\sqrt Y}d/\varphi(d))=O(1/(\sqrt Y\log Y))\). Here \(\sum_{d\le x}d/\varphi(d)\ll x\), by expanding \(d/\varphi(d)=\sum_{e\mid d}\mu(e)^2/\varphi(e)\) and using convergence of \(\sum_e\mu(e)^2/(e\varphi(e))\). For the remaining \(d>\sqrt Y\), the standard lower bound \(\varphi(d)\gg d/\log\log(3d)\), \(d\le2Y\), and the prime-count bound give \(O(\log\log Y/(\sqrt Y\log Y))\). Sum the dyads.

If \(m'\le\sqrt T\), the [Brun–Titchmarsh theorem](https://doi.org/10.1112/S0025579300004708) over the interval of length \(T\) bounds the number of compatible prime multipliers by \(4T/(\varphi(m')\log T)\), up to harmless endpoint conventions. As \(p\nmid d\), \(\varphi(m')=(p-1)\varphi(d)\). Summing over \(p>Q\) gives relative exceptional proportion \(O(R_u(Q))=o(1)\).

If \(m'>\sqrt T\), then \(m'=pd<p^2\) and \(p>T^{1/4}\). A class covers at most \(T/m'+O(1)\) integer multipliers, hence at most that many prime multipliers. The sum of the first terms over all such primes is bounded by
\[
                  T\sum_{p>T^{1/4}}\frac1{p\operatorname{ord}_p u}
                    \le T R_u(T^{1/4})=o(T/\log T).
\]
For the \(O(1)\) terms, (3) holds for every actual owner with \(d\in\mathcal D\). The number of these primes \(p>T^{1/4}\) is therefore \(O(M(\mathcal D)/\log T)\), by dividing the logarithmic norm mass by \(\tfrac14\log T\). Relative to the number of prime multipliers, their contribution is \(O(M(\mathcal D)/T)\). Combining with cancellation, the total relative exceptional proportion is
\[
                \ll R_u(Q)+\log T\,R_u(T^{1/4})+
                                  M(\mathcal D)/T.                       \tag{7}
\]
This tends to zero under the stated assumption. No distribution of actual first-hit phases has been assumed. \(\square\)

For instance (7) excludes every actual ordinary owner with tame target order \(d\le D=o(\sqrt T)\) on density-one prime multipliers. The sparse-order menus from Section 1 are valid here also. Taking \(Q\to\infty\) with \(Q=o(\log T)\) in (4), the genuine row exponents satisfy \(n=T^{1+o(1)}\), so the exponent cutoff \(d\le T^{1/2-\eta}\) gives the corresponding power-scale cutoff in \(n\), with no restriction on the owner height. The same statement for a fixed \(r\)-prime-supported target-order menu reaches the near-linear order scale. Common-Wieferich owners are not excluded by (7).

## 3. Farther noncancelled clearance and the high tame-cancellation obstruction

Assume now \(|c|>1\); the coprimality \((b,c)=1\) makes \(b\) and \(u=-c/b^{n_0}\) multiplicatively independent. In this case there is a further elementary improvement for noncancelled ordinary owners and wild cancellation, using joint order rather than the separate norm inventory.

For any \(Y\ge2\), the logarithmic mass of primes outside the fixed support of \(b,u\) for which the subgroup generated by their residues has size at most \(Y\) is
\[
                                O_{b,c,n_0}(Y^{3/2}).                    \tag{8}
\]
Indeed take the grid \(b^i u^j\) for integers \(0\le i,j\le L=\lceil\sqrt Y\rceil\), with more than \(Y\) elements. At every such prime two of their residue values coincide, so the prime divides the numerator of \(b^a u^e-1\) for some \((a,e)\ne(0,0)\) with \(|a|,|e|\le L\). All such rational numerators are nonzero by multiplicative independence, and individually have logarithmic absolute numerator \(O_{b,c,n_0}(L)\). The product of the absolute nonzero numerators over the \(O(L^2)\) pairs gives the bound (8).

At an actual owner with noncancelled multiplier, (5) or its tame reduction gives
\[
                  d_b=d(d_b,H)\le Hd,\qquad
                  \langle b,u\bmod p\rangle=\langle b\bmod p\rangle .
\]
The same tame relation holds at wild cancellation \(p=t\): since \(d_b\mid p-1\), multiplication of the exponent \(H\) by \(p\) leaves the gcd with \(d_b\) unchanged; hence \(d=d_b/(d_b,H)\). Thus for either branch with \(d\le D\), the joint subgroup size is at most \(HD\).

In the all-height sieve of Section 2, keep the small-period Brun–Titchmarsh and large-period fractional term unchanged for noncancelled ordinary owners. For the large-period \(O(1)\) term, use (8) to bound the number of corresponding primes \(p>T^{1/4}\) by \(O((HD)^{3/2}/\log T)\). For wild cancellation \(p=t\), (8) bounds the number of such prime multipliers in \([T,2T]\) by the same magnitude, directly. Consequently the relative proportion having a genuine ordinary noncancelled owner with \(d\le D\), or a wild-cancellation owner with \(d\le D\), is at most
\[
          O_{b,c,n_0}\!\left(R_u(Q)+\log T\,R_u(T^{1/4})
                                 +\frac{(HD)^{3/2}}{T}\right).           \tag{9}
\]
In particular, take the anchors (4) with \(Q\to\infty\), \(Q=o(\log T)\), so \(H=T^{o(1)}\). For any fixed \(0<\eta<1/6\), put
\[
                 D_0=\sqrt T/\log T,\qquad D_1=T^{2/3-\eta}.
\]
Intersect the density-one set clearing cancellation with \(d\le D_0\) from Section 1 and the density-one set of (9) with \(D=D_1\). On the resulting genuine rows, every actual ordinary square owner with \(d\le D_1\) must have
\[
 \begin{gathered}
               D_0<d\le D_1,\qquad p\ne t,\qquad t\mid m',\\
               d_b=t\,d(d_b,H)\ge t d,\qquad
               p\ge td+1,\qquad m=p d_b\ge (td)^2 .                     \tag{10}
 \end{gathered}
\]
Indeed only tame cancellation remains; at that prime \(p\ne t\), the \(t\)-factor in \(m'\) comes from the tame order, and as \(q=m'/t=p d\), one gets the indicated exact tame-order formula. Thus on these rows any ordinary owner in the enhanced target-order band must have prime height at least \(T^{3/2}/\log T\) and true lifted period at least \(T^3/(\log T)^2\). These are \(n^{3/2-o(1)}\) and \(n^{3-o(1)}\) respectively since \(n=T^{1+o(1)}\).

This result is an actual all-height restriction on low target orders and identifies a genuine prime-factor cancellation obstruction at higher target orders. It neither bounds the remaining tame-cancellation owners nor rules out unrestricted common-Wieferich owners. It does not solve fixed-shift squarefree infinitude or the eventual-bad cover.

## 4. A simultaneous ordinary and common-Wieferich screen on one prime-multiplier family

The [optimized growing target-order anchor](dyadic-anchored-shell-target-order-cover.md) can be combined with Sections 1–3 **on the same prime multiplier rows**, with the target-order threshold for Wieferich owners kept distinct from the tame-order threshold for ordinary owners.

Assume \(|c|>1\), fix any \(0<\epsilon<1\), and for large \(T\) put
\[
 L=\log T,\qquad
 Q=\left\lfloor L^{1/2}(\log L)^{1-\epsilon}\right\rfloor,\qquad
 \delta=(\log L)^{-\epsilon},\qquad K=\frac{\log H_*}{2\delta}.
\]
For each prime \(\ell\le Q\) put
\[
 a_\ell=\#\{2\le q\le Q:P^-(q)=\ell\},\quad
 J=\sum_{\ell\le Q}\sqrt{a_\ell},\quad
 k_\ell=\left\lceil\frac{\max(2\log Q,KJ\sqrt{a_\ell})}{\log\ell}\right\rceil,
 \qquad H=\prod_{\ell\le Q}\ell^{k_\ell}.
\]
Here \(P^-\) denotes the least prime factor. This is precisely the earlier growing anchor with a now slowly varying \(\delta\). Its elementary estimates remain valid uniformly: \(J\sim\pi(Q)\), every \(a_\ell\ge1\), and the second term in the maximum dominates for sufficiently large \(Q\). Thus
\[
 \log H=KJ^2+O\!\left(\sum_{\ell\le Q}\log\ell\right)
       \asymp_{b,c,n_0} L(\log L)^{-\epsilon}=o(L).
\]
In particular \(H=T^{o(1)}\), and it satisfies both anchor conditions of Section 2.

We claim that a density-one set of the prime multipliers \(t\in[T,2T]\) has **no genuine owner of any native depth with \(q_p\le Q\)**. To see this, all owners \(p\le Q\) are already eliminated by the seed. Any actual owner \(p>Q\) with \(q=q_p\le Q\) has \(p\nmid q\), so \(q\) is also its exact target order modulo \(p\), and \(p^2\mid\Phi_q(A,B)\). Hence
\[
 \log p\le \tfrac12\log|\Phi_q(A,B)|=O_{b,c,n_0}(Q),
 \qquad m'\le p^2\le\exp(O(Q))=T^{o(1)} .
\]
Since \(t\ge T\) is prime, no such owner has prime-multiplier cancellation; its exact phase modulus is then \(m'=q\). Each owner contributes at most one reduced residue class modulo \(q\).

Moreover \(q\) is automatically supported on primes at most \(Q\) and \(p>Q\) is outside this set. The earlier anchor argument gives
\[
 \log p\ge\sum_{\ell\mid q}k_\ell\log\ell+\log q.
\]
For each \(q\le Q\), the count of actual owner primes is therefore at most
\[
 \frac{\varphi(q)\log H_*+C_{A,B}}
      {2(\sum_{\ell\mid q}k_\ell\log\ell+\log q)}.
\]
This finite menu has \(O_{b,c,n_0}(Q^2)\) owner primes in total even by the crude logarithmic norm bound. By the [Siegel–Walfisz theorem](https://doi.org/10.1007/BF01218882), uniformly in reduced classes modulo \(q\le Q\ll\log T\), the relative prime-multiplier fraction of a single class is \(1/\varphi(q)+O((\log T)^{-10})\). Summing the latter error over the whole finite menu is \(o(1)\). Grouping the main-term norm bounds by the least prime factor gives
\[
 \frac{\log H_*}{2}\sum_{2\le q\le Q}
       \frac1{\sum_{\ell\mid q}k_\ell\log\ell+\log q}
 \le\frac{\log H_*}{2}\sum_{\ell\le Q}\frac{a_\ell}{KJ\sqrt{a_\ell}}
 =\delta .
\]
The bounded norm-correction contribution is \(O(\log Q/(KJ))=o(1)\), by the elementary reciprocal-totient sum. This proves the claimed density-one low-target-order screen.

Now take
\[
 D_0=\sqrt T/\log T,\qquad D_1=\frac{T^{2/3}}{H\log T}.
\]
We have \(D_1=T^{2/3-o(1)}\) and \((H D_1)^{3/2}/T=(\log T)^{-3/2}\to0\), while \(D_0^2/T\to0\). Intersect the preceding density-one set with the density-one sets from (2) and (9). On these genuine rows:
* Every base-\(b\) Wieferich owner, which must also be Wieferich for \(u\) by the contact, has \(d=q>Q\).
* Every ordinary owner either has \(d>D_1\), or has genuine tame prime-multiplier cancellation, \(d>D_0\), and \(p\ge TD_0\), \(m\ge(TD_0)^2\).

All row exponents satisfy \(n=n_0+Ht=T^{1+o(1)}\). Thus there are density-one prime multipliers for which the common-Wieferich tame target-order cutoff is
\[
              (\log n)^{1/2}(\log\log n)^{1-\epsilon}(1+o(1)),
\]
the noncancelled and wild-cancellation ordinary tame-order cutoff is \(n^{2/3-o(1)}\), and the surviving ordinary tame-cancellation branch begins at prime height \(n^{3/2-o(1)}\) and true period \(n^{3-o(1)}\). These are simultaneous restrictions on actual owners on the same rows, not separate density statements on incompatible subsequences. The unrestricted common-Wieferich and high-order ordinary branches remain possible.

## Exact local verification

The [standalone BigInt checker](../code/dyadic-prime-multiplier-cancellation-check.cjs) constructs 26,982 genuine local prime-square contacts using bases \(2\le b\le20\), odd primes \(p\le47\), anchors \(H\le8\), and prime multipliers \(t\le43\). The shift is chosen modulo \(p^2\) to give the contact, then adjusted to be coprime to the base with squarefree positive seed \(b+c\). There are 25,918 ordinary-prime cases, 1,064 Wieferich cases, 23,342 noncancelled cases, 1,445 wild cancellations, and 2,195 tame cancellations. It checks the exact orders in (1), the cyclotomic residue norm (3), the wild square-norm identity, the noncancelled rank identity, and exact ordinary tame-cancellation formula (10) in the 24,098 ordinary cases with \(p\nmid H\), \(p\ne t\) to which the formula can apply. The largest target orders in the sample are \(q=2162\), \(d=46\). These are constructed finite checks of local arithmetic, not evidence of a fixed-shift squarefree-infinitude result.
