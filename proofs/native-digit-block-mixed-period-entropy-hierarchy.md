# Mixed-period source entropy and simultaneous saturated digits in actual dyadic blocks

31 December 2026. This is a finite, elementary consequence of a hypothetical eventually squarefree positive shifted dyadic family. It strengthens the binary source-count bound in [Exact auxiliary-digit incidence and cyclotomic-degree barriers](native-reciprocal-padic-saturated-order-source-dichotomy.md) from logarithmic to quadratic-logarithmic order, and forces an explicit hierarchy of **disjoint exactly saturated auxiliary-primary source levels**, with a quantitative penalty for mixed high-period substitutes. The entropy argument is for the actual additive p-adic logarithm of prime factorizations, not the separate grouped Haar-avoidance criterion for hypothetical eventually nonsquarefree families. No rank-summability, count, ERH or abc premise is used. These are necessary conditions for an all-good shift, not its exclusion and not a resolution of fixed-shift squarefree infinitude.

## 1. Actual arithmetic setup

Fix positive odd c and suppose every sufficiently late row N_n=2^n+c is squarefree. Any square divisor at a positive exponent recurs periodically, so every positive row is squarefree. Every odd prime that actually contacts any row must be base-two Wieferich (called native below): an ordinary contacting prime lifts from its tame phase to recurring square divisibility by LTE. All actual contacts here have depth exactly one.

Fix a positive anchor r, A=N_r, an odd auxiliary prime p, and L divisible by ord_p(2) and by ord_q(2) for every q|A. Write
\[
 G=2^L,\quad C=2^r/A,\quad R(t)=N_{r+Lt}/A=1+C(G^t-1),\quad t\ge0.
\]
As in the companion, R(t) is an actual squarefree integer coprime to A, and is a p-adic unit; R(0)=1. Define
\[
 a_p=v_p(L),\quad w_p=v_p(2^{p-1}-1),\quad I=1_{p\mid A},\quad h=a_p+w_p-I\ge1,
\]
and
\[
 f(t)=\log_p(R(t)^{p-1}),\qquad z_q=\log_p(q^{p-1})\in p\mathbb Z_p.
\]
Here log_p is the p-adic principal-unit logarithm. Every outsider q that actually divides some R(t) has q≠p and one parameter phase t≡r_q mod e_q, where d_q=ord_q(2), e_q=d_q/gcd(d_q,L)>1. At every actual t,
\[
 f(t)=\sum_{q\mid R(t)} z_q,\qquad
 v_p(f(t')-f(t))=h+v_p(t'-t)\quad(t'\ne t).
\tag{1}
\]
The equality of logarithms is the actual squarefree factorization. For the valuation identity, compare R(t')/R(t)-1=C G^t(G^{t'-t}-1)/R(t), use LTE and v_p(C)=-I, and note that the logarithm and the p-1 power preserve positive principal-unit valuations (negative differences are handled by inversion). This is the same local identity as in the companion.

Fix an arbitrary actual block
\[
 t=t_0+Hj,\qquad j=0,\ldots,J-1,\qquad J=p^m,\ m\ge1,
\]
with t_0≥0, H≥1 and v=v_p(H). Only finitely many actual outsider primes occur anywhere in this block. Each such q corresponds to one nonempty phase j≡u_q mod s_q, where
\[
 s_q=e_q/\gcd(e_q,H).
\tag{2}
\]
A label of period one is constant. At any precision k, call a prime active if z_q≠0 mod p^k; inactive primes can be omitted. If several active primes have the identical step-period/step-phase pair (s,u), group their coefficients by addition modulo p^k, and discard any group whose total coefficient vanishes. Thus one can count distinct surviving **actual phase labels** rather than individual primes; every retained label has at least one actual active prime representative. The coarser bound counting all active actual primes is automatic. Grouping is performed separately at each precision.

All real logarithms and entropies in the remainder of this note use natural logs.

## 2. Quadratic-logarithmic distinct high-step source demand at full precision

Use precision k=h+v+m. By (1), f(t_0+Hj) mod p^k takes J distinct values as j runs through the block. Let j be uniform on {0,…,J−1}. The entropy of this residue is log J. It is determined by the binary indicator vector of the finite actual surviving phase labels in §1, using the exact additive identity (1).

For a positive integer T, let L_T=lcm(1,…,T) and ψ(T)=log L_T. All labels with s≤T are determined by j mod L_T, so their joint indicator entropy is at most ψ(T). This is much smaller than summing the separate binary entropies of all small-period labels. A label with s>T has incidence probability at most ceil(J/s)/J, since it has one phase of modulus s in a consecutive block of length J. Write
\[
 B(u)=-u\log u-(1-u)\log(1-u),\quad B(0)=B(1)=0.
\]
A Bernoulli variable of success probability at most u has entropy at most B(min(1/2,u)). By the entropy chain rule and subadditivity, at every precision block,
\[
 \boxed{\displaystyle
 \sum_{\text{surviving labels }s>T}
 B\left(\min\left(\frac12,\frac{\lceil J/s\rceil}{J}\right)\right)
 \ \ge\ \log J-\psi(T).}
\tag{3}
\]
Neither independence nor disjointness of the phase indicators is assumed. The only entropy fact beyond subadditivity is that a deterministic function of a finite vector has entropy at most the vector's entropy.

In particular, let M_T be the number of distinct surviving labels with s>T. For T≥1,
\[
 M_T\,B\left(\min\left(\frac12,\frac1{T+1}+\frac1J\right)\right)
 \ge\log J-\psi(T).
\tag{4}
\]
For fixed 0<τ<1, take T=floor(τ log J). The prime number theorem in its standard Chebyshev-function form gives ψ(T)=T+o(T). Since B(u)=u log(1/u)+O(u) as u tends to zero, (4) yields
\[
 \boxed{\displaystyle
 M_T\ge (\tau(1-\tau)-o(1))
 \frac{(\log J)^2}{\log\log J}.}
\tag{5}
\]
The error depends only on J and τ, not on the shift, auxiliary prime, anchor, H or phase bank. In particular τ=1/2 forces at least (1/4−o(1))(log J)^2/log log J distinct actual nonconstant source labels with s>(1/2)log J rounded down, in every such actual block. Each label has an actual active prime representative of that step-period. The previous binary-signature argument gave only log J/log 2 distinct nonconstant sources without the threshold.

A purely elementary version does not need PNT: ψ(T)≤4T log 2. To see this, ψ(2n)−ψ(n)≤log binom(2n,n)≤2n log 2 by the floor formula for prime valuations; summing over powers of two and bounding T by the next power gives the claim. Choose T=floor(log J/(8 log 2)); the right side of (4) is then at least (log J)/2. The same elementary entropy expansion proves M_T≥(1/(16 log 2)−o(1))(log J)^2/log log J.

Formula (3) also retains the exact high-period spectrum. In particular a label s≥J can have only one occurrence in this actual block and costs entropy at most B(1/J). This sharply distinguishes very-high-step singletons from recurrent mixed periods.

There is a complementary elementary coverage bound, not needed for (5). Even after including every label s≤T, their contribution to f mod p^k depends only on j mod L_T. Among rows with no surviving label s>T, there can be at most one in each such residue, because the target f-values are distinct. Hence at least J−L_T rows of the same actual block possess a surviving high-step source. At T=floor(τ log J) this is J−J^{τ+o(1)}. Unlike taking a common period of an entire bank as the step H, H here is arbitrary and no change of the actual block is required.

## 3. Simultaneous entropy at each digit and exact p-primary saturation

Assume from now on that h=a_p+1. This holds if p is ordinary to base 2 (I=0,w_p=1); it also holds if p is an actual native anchor prime of exact base-two Wieferich depth two (I=1,w_p=2). The latter provides the same statement for directed native-to-native source edges.

Keep the **same** J=p^m block of §1. For every digit index i=0,…,m−1 set
\[
 k_i=h+v+i+1=a_p+v+i+2.
\]
Use the active source labels at precision k_i. For each period s write s=p^b u, p∤u. From (2),
\[
 b=\max(0,v_p(d_q)-a_p-v).
\tag{6}
\]
If b≥i+2 then v_p(d_q)≥k_i; as d_q|q−1, this gives q≡1 mod p^{k_i}, and the prime is inactive. Thus every active label has b≤i+1. If b=i+1, then v_p(d_q)=k_i−1. Because q≡1 mod p^{k_i−1}, the p-adic valuation of z_q is exactly v_p(q−1); activity at k_i forces
\[
 \boxed{v_p(d_q)=v_p(q-1)=a_p+v+i+1.}
\tag{7}
\]
This is full auxiliary p-primary saturation: p does not divide (q−1)/d_q. It holds for every active representative of a surviving label with b=i+1. The saturated prime classes for distinct i are pairwise disjoint by their exact rank valuations.

Call the surviving labels b=i+1 saturated, and the surviving labels b≤i mixed at this precision (including b=0). Let S_i be the number of saturated labels. For T≥1 define the weighted high-mixed count
\[
 M_i(T)=\sum_{\substack{\text{surviving mixed labels }(s,u_0)\\s=p^b u,\ b\le i,\ u>T}}p^{-b}.
\tag{8}
\]
Here u_0 is the step phase; u denotes the p-free part of the period. Again, counting actual active primes instead of labels only increases these burdens.

Condition the uniform block index j on its low i digits, that is, on j mod p^i. For each fiber write j=j_0+p^i x where x runs uniformly through {0,…,J_i−1} with J_i=p^{m-i}. By (1), mod p^{k_i} the new f-digit depends precisely on x mod p and takes p distinct residues as that digit varies. Thus
\[
 H(f(t_0+Hj)\bmod p^{k_i}\mid j\bmod p^i)=\log p.
\tag{9}
\]
All fibers have equal size, and J_i is divisible by p.

For a mixed label s=p^b u with b≤i, it is compatible with exactly the fraction p^{-b} of the low-digit fibers. In a compatible fiber its indicator is a single phase of x mod u, since p∤u. If u≤T, the vector of all these low-mixed indicators within a fiber is determined by x mod L_T, so their joint conditional entropy is at most ψ(T), no matter how their compatibility depends on the lower digits. If u>T, its average conditional entropy is at most
\[
 p^{-b} B\left(\min\left(\frac12,\frac{\lceil J_i/u\rceil}{J_i}\right)\right).
\tag{10}
\]
The incompatible fibers contribute zero.

For a saturated label b=i+1, it is compatible with exactly p^{-i} of the low-digit fibers. In a compatible fiber its step period in x is p u; in particular it hits a subset of one x residue modulo p. Since J_i is a multiple of p, its incidence probability in that fiber is at most exactly 1/p. Its average conditional entropy is therefore at most p^{-i}B(1/p).

Apply conditional entropy subadditivity to the additive factorization of f at precision k_i, using (9), the low-mixed joint bound, (10) and the saturated bound. For every digit i in the very same actual block we obtain the exact inequality
\[
 \boxed{\displaystyle
 p^{-i} B(1/p) S_i+
 \sum_{\substack{\text{mixed surviving labels}\\s=p^b u,\ b\le i,\ u>T}}
 p^{-b}B\left(\min\left(\frac12,\frac{\lceil J_i/u\rceil}{J_i}\right)\right)
 \ge \log p-\psi(T).}
\tag{11}
\]
In particular, because J_i≥p,
\[
 p^{-i} B(1/p) S_i+
 B\left(\min\left(\frac12,\frac1{T+1}+\frac1p\right)\right) M_i(T)
 \ge\log p-\psi(T).
\tag{12}
\]
This is valid without a lower bound on p, with the cap at 1/2 as displayed, and at every m and i. It uses no simultaneous independence among source variables or among their digits.

Take fixed 0<τ<1 and T=floor(τ log p) for p tending to infinity. With T≥1, the PNT and the binary-entropy expansion give
\[
 \boxed{\displaystyle
 (1+o(1))\frac{S_i}{p^{i+1}}+
 \left(\frac1\tau+o(1)\right)
 \frac{\log\log p}{(\log p)^2}M_i(T)
 \ge 1-\tau-o(1).}
\tag{13}
\]
The coefficients and errors are uniform in m,i and all choices of the actual block, anchor and H; the exact coefficients are those in (12) divided by log p. The errors do not assert an upper bound on either source count. For example, with τ=1/2, at every level i either S_i≥p^{i+1}/4, or
\[
 M_i(T)\ge (1/8-o(1))(\log p)^2/\log\log p.
\tag{14}
\]
More generally if S_i<(1−τ−ε)p^{i+1} for fixed 0<ε<1−τ, then M_i(T)≥(τε−o(1))(log p)^2/log log p. In the absence of saturated sources this coefficient is τ(1−τ), as in (5).

The classes supplying S_i across the different digit levels consist of distinct actual native primes, by (7), even though the mixed source labels are allowed to recur across levels. If the mixed weighted count is small, the precise source demand scales like p^{i+1}, not logarithmically. Mixed substitutes with a large p-part face the factor p^{-b} in (11) and (12); a high p-adic order alone is not a substitute for adequate conditional digit entropy. This counts real occurrences in a single actual block and hence requires no interchange of an infinite phase sum with a finite prefix.

## 4. Scope

The argument gives unavoidable arithmetic load across genuinely mixed-order source banks, and a strong alternative for exact saturated auxiliary-primary source classes at every digit level. Arbitrary very-high-period primes, especially mixed phases with small p-part and many distinct actual labels, can still supply that load. There is no proof here that the unrestricted genuine native bank lacks that capacity. The separate eventual-squarefree exclusion and the distinct fixed-shift squarefree-infinitude problem remain open in this argument.