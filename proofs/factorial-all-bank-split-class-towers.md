# Infinite class towers with the entire factorial prime bank split

*AI-assisted proof note, 29 December 2026.* This is a uniform radical construction for actual shifted factorial rows. Unlike the small-exterior-height rational genus towers, it does not require an actual exterior prime to be below any height bound. Moreover all rational primes at most n split at every level of the resulting relative tower. It applies to every sufficiently large normalized row for odd class prime l, and to negative shifts for l=2. It also applies to every squarefree positive shifted factorial row. It is a structural theorem, not a restriction on the occurrence of prime-square owners.

## 1. Statement

Fix a prime l and a positive delta. For all sufficiently large n depending on l and delta, let C be any positive integer such that
\[
 C\mid n!/\operatorname{rad}(n!),\quad M=n!/C,\quad v_l(M)\ge\delta n.
\]
Put A=M+s>1, s=±1, and write A=D z^l with D positive l-power-free. Suppose D>1. There exists an odd squarefree m, with m coprime to l, m comparable to n (constants depending only on l,delta), and all prime factors of m at most n, such that for
\[
 E=\mathbf Q(\zeta_m,\zeta_l),\quad R^m=-s/M,\quad
 L=E(R),\quad F=L((D/M)^{1/l}),
\]
the field F has an infinite everywhere-unramified pro-l extension in which **every prime of F above every rational prime q≤n splits completely**. In fact the restricted Hilbert class group has an elementary abelian l-quotient of rank at least m−1. The absolute degree of F is at most l(l−1)m phi(m)=O(n²). Section 6 sharpens this to degree O(n) with m comparable to sqrt n, retaining every splitting condition.

For fixed signed nonzero c, take C=|c| and s=sign(c), so the raw shifted factorial is n!+c=CA. The hypotheses on C and v_l(M) hold eventually. If l is odd then D>1 for all sufficiently large n, by section 5. If l=2 and s=−1 then D>1 for all sufficiently large n. If l=2 and s=+1, only the perfect-square normalized Brocard-type rows are excluded by this hypothesis.

## 2. Choice of radical degree and ramification accounting

Fix an odd squarefree m0 coprime to l so large that
\[
 \varphi(m_0)/m_0<1/[16 l(l-1)] .
\]
Such a product of primes exists by divergence of the reciprocal primes; for l=2 exclude 2. Fix 0<eta<min(delta/20,1/20). Choose a prime k in the interval [eta n/m0,2 eta n/m0], avoiding all prime divisors of m0 l(l−1) and every nonzero integer v_q(M) for q≤1+m0/eta. This excludes only O_{m0,eta}(1) possible k for large n: the finitely many integers have sizes ≤n, so each has at most one prime factor of size comparable to n. The prime number theorem supplies many primes in that interval. For every other q≤n, v_q(M)≤v_q(n!)≤n/(q−1)<eta n/m0≤k. Since M is divisible by every q≤n, all the valuations are positive, and therefore
\[
 m=m_0 k,\qquad (m,v_q(M))\le m_0\quad(q\le n).
\]
In particular m is odd, squarefree, coprime to l, and eta n≤m≤2eta n. Its totient ratio is at most that of m0.

For a prime q0 in (n/2,n] (Bertrand), v_q0(M)=1 by strict divisibility, and q0 does not divide ml. The cyclotomic field E is unramified at q0. The valuation of R^m at every prime above q0 is −1; consequently adjoining R has degree m. As E contains the mth roots of unity, L/E is cyclic of degree m (the valuation of R forces ramification index m locally). Thus [L:Q]=m phi(m)(l−1), and [F:Q]≤l(l−1)m phi(m). At every prime of F above any rational q≤n, the absolute ramification index e satisfies m | e v_q(M), because R is in F. Hence e≥m/m0. The number S of prime ideals of F over the entire factorial prime bank is bounded by
\[
 |S|\le \pi(n)[F:\mathbf Q]m_0/m
       \le l(l-1)m_0\varphi(m)\pi(n) = o(m^2).
\]
This bound holds even when q divides m or l. All constants, including m0, are fixed as n grows. The choice of the large prime factor k is what prevents the number of prescribed splitting relations from overwhelming the Golod–Shafarevich inequality.

## 3. A large elementary l-extension

Put h_j=1−zeta_m^j R (0≤j<m). Their product is 1−R^m=A/M. Because D>1, there is a prime p|A with v_p(A) not divisible by l. It necessarily exceeds n and does not divide ml. Above every prime of E at p, the right hand side R^m=−s/M is congruent to 1. Hensel's lemma gives a root congruent to 1 and hence, by roots of unity, m distinct roots in that local field. Thus p splits completely in L/E. Choose the m primes above one prime of E at p. At each exactly one h_j is nonunit, and its valuation equals the rational valuation v_p(A) since E is unramified at p and the product A/M has that valuation. The resulting valuation matrix modulo l is a permutation matrix times v_p(A), and hence invertible. The m elements h_j are independent in L*/L*^l.

The field F is the Kummer extension killing the product class, since A=D z^l. Passing from L to F loses at most one dimension of the span of the h_j (indeed exactly one): an element of L* becomes an lth power in a cyclic degree-l Kummer extension precisely when its class lies in the generating line. Therefore
\[
 U=F(h_0^{1/l},\ldots,h_{m-1}^{1/l})
\]
is elementary abelian of relative rank at least m−1.

At any prime of F above q>n, R is a unit and q does not divide ml. Each h_j is integral. If q does not divide A all h_j are units and the Kummer extension is unramified, since the lth-power map is invertible on principal units at q≠l. If q|A there is exactly one nonunit h_j at each place of L; its valuation is v_q(A), or equivalently this times the cyclotomic absolute ramification index (equal to one here), and the other h_j are units. In F the product is an lth power, so its valuation is divisible by l. The single nonunit h_j then also has valuation divisible by l. Every Kummer extension is consequently unramified at q.

Now take q≤n, so q|M, and v(R)<0. Write
\[
 h_j=(-\zeta_m^j R)(1-\zeta_m^{-j}/R).
\]
If q≠l, the second factor is an lth power by Hensel's lemma, as is 1+M/s. For q=l, normalize the valuation by v(l)=1; we have
\[
 v(R^{-1})=v_l(M)/m\ge\delta/(2\eta)> 2 ,
\]
so the same two principal units are lth powers by the strong Hensel criterion. All zeta_m^j are lth powers because gcd(m,l)=1. Since m is odd, (−R)^m=s/M, and
\[
 A/M=(s/M)(1+M/s).
\]
The product A/M is already an lth power in F, and the last factor is locally an lth power; therefore (−R)^m is locally an lth power, as is −R because m is coprime to l. It follows that each h_j is an lth power in every completion of F above q≤n. All places in S split completely in U/F. Finally F has no real places (m>2), so there is no infinite-place obstruction.

## 4. Infinite restricted tower

For a number field with no real places let G be the maximal everywhere-unramified pro-l Galois group with every prime in a finite set S required to split. Its generator rank d is the dimension of the corresponding elementary abelian quotient. Its minimal relation rank satisfies the usual Shafarevich bound
\[
 r\le d+r_2+1+|S|.
\]
For clarity, start with the ordinary unramified tower group, whose relation rank is at most d0+r2+1, and impose one Frobenius relator for each prime in S. A pro-l presentation can eliminate d0−d generators using relators whose linear terms are independent in the Frattini quotient; this reduces the number of relations by the same amount and gives the displayed bound. This is also the usual restricted tower relation inequality. The finite nontrivial pro-l Golod–Shafarevich inequality is r>d²/4.

Here d≥m−1 by U/F, and
\[
 r_2=[F:\mathbf Q]/2
       \le l(l-1)m\varphi(m)/2
       <m^2/32,\qquad |S|=o(m^2).
\]
For large n, d²/4−d≥(m−1)²/4−(m−1)>r_2+1+|S|. This contradicts finiteness. Hence the restricted group is infinite, as claimed.

## 5. Unconditional inputs for the l-free kernel

If l=2 and s=−1, a square A would give M=z²+1, impossible because every rational prime ≤n divides M, including 3.

For fixed odd l and log C=O(n) (in particular fixed c), the elementary argument in [Higher perfect powers in normalized shifted factorials](factorial-normalized-higher-perfect-powers.md) rules out A=z^l, for either sign: M=z^l−s is a difference or sum with 1. Every q|M with q≠l, q not congruent to 1 mod l, divides the appropriate linear factor z−1 or z+1 to its full valuation, because the remaining cyclotomic quotient there is l times a unit. By the prime number theorem in the fixed progression and Legendre's formula the other primes account for (1−1/(l−1)+o(1)) n log n of the logarithmic mass of n!, and deleting C of log size O(n) leaves that estimate unchanged at leading order. Yet the linear factor has logarithm at most (log M)/l+log2=(1/l+o(1))n log n. Since 1−1/(l−1)>1/l for every odd prime l, this is impossible. Thus all sufficiently large fixed signed shifts satisfy D>1 for odd l.

The construction applies irrespective of whether A has a repeated prime. It cannot by itself distinguish a squarefree row from a nonsquarefree row with nontrivial l-free kernel. Unlike the earlier fixed-prime rational genus sector, the large degree m is chosen from n, without requiring a particular exterior contact prime to have bounded height. The proof only uses existence of at least one exterior valuation not divisible by l; for l=2, that existence on positive normalized perfect-square rows is exactly what the hypothesis excludes.

## 6. Degree improvement to O(n)

The O(n²) absolute-degree claim above can be sharpened to O(n), without changing the full prescribed splitting bank or kernel hypothesis.

Keep the fixed m0 and l as before, but choose k among primes in [K,2K], where
\[
 K=B\sqrt n
\]
and B>0 is a sufficiently large fixed constant. There are \(\gg K/\log K\) such primes. Avoid all prime divisors of m0 l(l−1) and all valuations v_q(M) for q≤1+n/K. Since k>√n and the valuations are ≤n, each of those O(n/(K\log n)) prime-indexed integers excludes at most one candidate; the other q have v_q(M)<K≤k. Thus we retain gcd(m,v_q(M))≤m0 for every q≤n. The excluded count is O(n/(K log n))=O(B^−2 K/log K), by Chebyshev's prime bound on q≤1+n/K. Taking B sufficiently large retains a fixed positive proportion of the candidate primes.

We may also choose such k with \(\tau(k-1)\ll\log K\), where tau is the ordinary divisor function. To see this, the elementary divisor pairing bound and Brun–Titchmarsh inequality give
\[
 \sum_{K\le k\le2K,\ k\ {\rm prime}}\tau(k-1)
 \le 2\sum_{d\le \sqrt{2K}}\pi(2K;d,1)
 \ll \frac K{\log K}\sum_{d\le \sqrt{2K}}\frac1{\varphi(d)}
 \ll K .
\]
The last estimate follows from \(d/\varphi(d)=\sum_{r\mid d}\mu^2(r)/\varphi(r)\) and convergence of \(\sum_r\mu^2(r)/(r\varphi(r))\). Hence Markov's inequality, together with the prime number theorem, gives a fixed positive proportion with tau≤C0 log K for an absolute sufficiently large C0. Choose C0 so this proportion is at least three quarters, and B so the excluded-valuation fraction is at most one quarter; finite fixed exclusions are harmless. As before m=m0 k is odd squarefree coprime to l, and m factors at most n. Now m=o(n), so the strong Hensel requirement v_l(M)/m>2 is even easier.

The key improvement is to use both ramification and residue degree in the count of splitting relations. We have absolute ramification index e≥k at every q≤n. If q≠k, its absolute residue degree is at least \(\operatorname{ord}_k(q)\), because F contains the cyclotomic field Q(zeta_k), unramified at q. For q=k use just e≥k. Therefore
\[
 |S|\le [F:\mathbf Q]\frac1k
 \left(1+\sum_{q\le n,\ q\ne k,\ q\ {\rm prime}}
       \frac1{\operatorname{ord}_k(q)}\right).
\]
For a nonzero residue a mod k, the number of primes q≤n in that residue is O(n/(k log(n/k))), uniformly by Brun–Titchmarsh, since k is comparable to sqrt n. In the cyclic group F_k^*,
\[
 \sum_{a\in\mathbf F_k^*}1/\operatorname{ord}(a)
 =\sum_{d\mid k-1}\varphi(d)/d\le\tau(k-1).
\]
Consequently
\[
 \frac{|S|}{m^2}
 \le l(l-1)\frac{\varphi(m)}m
       \left(\frac1k+O\left(\frac n{k^2\log(n/k)}\tau(k-1)\right)\right)
 \ll \frac1{B^2}+o(1).
\]
Taking B large enough ensures \(|S|<m^2/32\) for all sufficiently large n. The archimedean contribution is still below m²/32 and all arguments of sections 2–4 go through, now with m comparable to sqrt n and [F:Q]=O(n). In particular the elementary l-class quotient has rank at least a positive constant times sqrt n, and the infinite tower still splits every prime above every rational q≤n. This refinement relies only on the usual prime number theorem and Brun–Titchmarsh bound, not on any new assertion about smooth shifted primes or the distribution of actual exterior contacts.
