# Native Galois-orbit class relations: a depth-sensitive forbidden sparse relation theorem

## Statement

Fix dyadic C>=2, odd prime r, U a primitive C-th root, zeta a primitive r-th root, F=Q(U), K=F(zeta), alpha=2-U zeta. Write G=Gal(K/Q) as pairs sigma=(j,t) with j a unit modulo C, t a unit modulo r, and alpha_sigma=2-U^j zeta^t. Let p_i be any finite set of distinct primes with ord_(p_i)(2)=Cr, and h_i=v_(p_i)(2^(Cr)-1)>=1. For each i, P_i is the unique prime above p_i dividing alpha, and P_(i,sigma)=sigma(P_i) the unique prime above p_i dividing alpha_sigma. All p_i split completely. The P_(i,sigma) enumerate the primes above p_i without repetition.

Suppose the fractional ideal product prod_(i,sigma) P_(i,sigma)^(e_(i,sigma)) is principal for integer signed exponents. Let bar sigma denote complex conjugation times sigma, and define

 delta_(i,sigma)=e_(i,sigma)-e_(i,bar sigma),
 M_i=max_sigma delta_(i,sigma)>=0,
 Theta=prod_i p_i^(M_i),
 K_sigma=max_i ceil(max(delta_(i,sigma),0)/h_i),
 K_total=sum_sigma K_sigma, S=#{sigma:K_sigma>0}.

If at least one delta is nonzero, then K_total>=1 and

 r <= 4*9^(K_total) [ceil(log_2(2*3^(K_total-1)*Theta))+1].   (1)

With ell_sigma=ceil(K_sigma/5) when K_sigma>0 and ell_sigma=0 otherwise, E=sum ell_sigma, a sharper filtered bound is

 r <= 4*36^S*(29/5)^(K_total) [ceil(log_2(2*3^(K_total-1)*6^E*Theta))+1].    (2)

The bounds apply to arbitrary principal fractional ideal relations without any principality assumption on individual primes. Relations symmetric under complex conjugation (all delta=0) are not constrained.

## Proof

Let gamma in K^* generate the given fractional ideal. Put theta=Theta*bar gamma/gamma. For prime P_(i,sigma) its exponent is M_i+e_(i,bar sigma)-e_(i,sigma)=M_i-delta_(i,sigma)>=0. At all other primes its exponent is zero. Thus theta is integral, and complex conjugation commutes with all embeddings of K so every embedding has absolute value Theta.

Represent theta=sum_(j0=0)^(r-1)c_(j0) zeta^j0, c_(j0) in O_F, with cyclic indices and arbitrary common-coefficient ambiguity. Center by mu=(1/r)sum c_(j0). Relative Fourier Parseval gives for every embedding tau of F

 sum_(j0=0)^(r-1)|tau(c_(j0)-mu)|^2=(r-1)Theta^2/r.

For each i with Mi>0, and each prime q|p_i of F, reduce coefficients modulo q^Mi, a ring isomorphic to Z/p_i^Mi Z. Every primitive r-th root b in that ring corresponds to exactly one prime P_(i,sigma) above q. Fourier evaluation at b of the reduced coefficient vector equals the image of theta under reduction modulo P_(i,sigma)^Mi. This value has exact q-adic valuation Mi-delta_(i,sigma) if delta_(i,sigma)>0, and is zero modulo q^Mi otherwise. Fourier inversion over the ring is valid since r and all differences of distinct r-th roots are units; the coefficient formula is the sum of contributions (value/r)*b^(-j0) from all r roots, including an ambiguous constant contribution at b=1.

Write T for forward cyclic shift. For each sigma=(j,t), let X_sigma=U^(-j)T^t, L_sigma=2 X_sigma-1. At the Fourier component b^(-j0) associated to P_(i,sigma), the eigenvalue of X_sigma is U^(-j)b^(-t), and v_p_i(2 U^(-j)b^(-t)-1)=h_i exactly using the p-adic Hensel lift: 2-U^j zeta^t is alpha_sigma, with valuation h_i at its own prime. At any other primitive Fourier component above p_i, L_sigma is a unit, since the two primitive factors U^j,b^t uniquely decompose 2 in the cyclic subgroup of order Cr. Explicitly if U^j b^t=U^j' b^t'=2 then (U^j-j')=(b^t'-t), an intersection of C- and r-roots, so j=j' and t=t' modulo their respective conductors. This claim is valid for every q orientation and every i.

Define the unfiltered vector

 R=(T-1) prod_sigma L_sigma^(K_sigma) c.

All coefficients R_j0 are integral in F, independent of the common coefficient. Its constant Fourier component vanishes, and every nonconstant component modulo q^Mi is killed: components with delta<=0 were zero to start with; components with positive delta have starting valuation Mi-delta and gain at least K_sigma h_i>=delta from their own factor. Thus R_j0 lies in Theta O_F for every j0, by the complete splitting and pairwise coprime p_i.

Choose sigma0=(j*,t*) with K_sigma0>0 and an i attaining that maximum. Define W by removing one copy of L_sigma0 in the operator defining R, so

 R_j0=2 U^(-j*) W_(j0+t*)-W_j0.

At the selected prime p_i, all Fourier components of W vanish modulo q^Mi, except the one at P_(i,sigma0), where its valuation is exactly

 Mi-delta_(i,sigma0)+(K_sigma0-1)h_i <Mi.

Indeed other factors are units there and T-1 is nonzero at all primitive r-th roots. Fourier inversion at the owning q gives W_j0 residue equal to a single nonzero scalar times b^(-j0); therefore every W_j0 is nonzero.

The cyclic shift T is unitary in each complex embedding's coefficient l2 norm. Each L_sigma has operator norm <=3 (each X_sigma unitary), T-1 norm<=2. Centering and using Parseval gives summed Cassels energy

 sum_j0 M_F(R_j0) <4*9^(K_total) Theta^2,

where M_F(x) is the mean over embeddings of |tau x|^2. Each nonzero R_j0 is divisible by Theta, hence contributes at least Theta^2 by the integer norm of R_j0/Theta and AM-GM. So there are fewer than 4*9^(K_total) nonzero indices. Each W_j0 at every embedding is bounded by 2*3^(K_total-1)*Theta by the per-embedding Parseval norm and operator bounds.

Traverse cyclic indices in increments of t*, a permutation single cycle since r is prime and t* nonzero modulo r. Any run of s=ceil(log_2(2*3^(K_total-1)*Theta))+1 zero R values causes contraction of every embedding of W by 2^s, contradicting nonzero integer norm. If all R values vanish, repeat the cycle to get such a run. Therefore nonzero R indices have cyclic gaps at most s; summing gaps yields (1), including s>r.

## Sharper filter: proof of (2)

Multiply both W and R by

 prod_sigma [(1+X_sigma)(1+X_sigma+X_sigma^2)]^ell_sigma.

These factors are units at every primitive Fourier root above each p_i. Indeed X_sigma there is (U^j b^t)^(-1), of exact order Cr>=6, whereas zeros of 1+X and 1+X+X^2 have orders 2 and 3 (p_i>Cr, so characteristic 2 or 3 cannot occur). Thus the nonzero W and Theta-divisible R congruences persist. In each complex embedding, the X_sigma commute and are unitary diagonal in cyclic Fourier basis.

For each complex z on the unit circle and x=Re z, set

 f(x)=(5-4x)(2+2x)^(1/5)|1+2x|^(2/5).

We claim f(x)<=29/5 on [-1,1]. It suffices to bound

 f(x)^5=(5-4x)^5(2+2x)(1+2x)^2.

The endpoint x=1 has value 36; x=-1 and x=-1/2 give zero. Away from zeros the logarithmic derivative is -20/(5-4x)+1/(1+x)+4/(1+2x), whose numerator after common denominator is 5-50x-64x^2. Its only roots are (-25±3 sqrt(105))/64. They lie respectively in the intervals [8970,8971]/100000 and [-87096,-87095]/100000 (each by squaring the equivalent rational enclosure for sqrt(105)). On the first interval [l,u], the factorwise upper bound (5-4l)^5(2+2u)(1+2u)^2 is <6529; on the second, (5-4l)^5(2+2u)(1+2l)^2<6245. These are exact rational inequalities, each strictly less than (29/5)^5=6563.56768. Hence the claim follows by compactness and the critical point list.

Now |2z-1|^2=5-4x, |1+z|^2=2+2x, and |1+z+z^2|=|1+2x|. For any k>=1, ell=ceil(k/5), bounding the fractional-power expression by f(x)^k and the extra rounding factors by 2^2*3^2 gives

 |(2z-1)^k[(1+z)(1+z+z^2)]^ell|^2 <=36*(29/5)^k.

At zeros of either filter the left side is zero and the inequality remains valid directly. Multiplying over the S nonzero K_sigma and using T-1 norm<=2 yields R energy <4*36^S*(29/5)^(K_total)*Theta^2. The simple embeddingwise bound on W gains factor 6^E by triangle inequality (each filter norm <=2*3). The same cyclic contraction proof gives (2).

## Consequences

(0) **Individual actual-owner class order.** If P_i^m is principal for some native p=p_i, h=h_i, take e_(i,id)=m and all other exponents zero. Then positive delta is m only at id, M=m, S=1, K_total=k=ceil(m/h), Theta=p^m. Thus

 r <= 144*(29/5)^k [ceil(log_2(2*3^(k-1)*6^ceil(k/5)*p^m))+1].   (3)

For any fixed bound K0 on m/h, (3) implies r<<_K0 m log p +1; if h log p=o(r), the class order divided by h tends to infinity. If p<=r^D and h<=r^epsilon for fixed D and 0<=epsilon<1, then

 m/h >= [(1-epsilon) log r - O_D,epsilon(log log r)]/log(29/5).

Indeed if m/h>=log r the inequality holds for all large r. Otherwise m<=h log r, k<=1+log r, and the bracket is O_D(r^epsilon(log r)^2); take logs and use k<m/h+1. For h=r^o(1), and in particular bounded depth, m/h>=(1-o(1))log r/log(29/5). This excludes all bounded principal powers for polynomial-height native owners, with strength increasing linearly in the actual depth, and does not require a bound on the number of other prime factors of alpha.

(1) Distinct Galois conjugates of one polynomial-height native owner have distinct ideal classes for all sufficiently large r (fixed C and p<=r^D). Indeed if [P_sigma]=[P_tau] for sigma!=tau then e_sigma=1,e_tau=-1 gives nonzero anti-invariant part. If tau=bar sigma then one positive delta=2, so K_total<=2 and M=2; otherwise two positive deltas=1, K_total=2, M=1. Both cases give r<<_D log r, impossible. This even holds for ordinary h=1, while h>=2 reduces K in the conjugate case.

(2) Distinct actual native owner primes of same alpha (not necessarily same p) have distinct ideal classes, and no bounded number of them admits a nontrivial integral relation of bounded coefficients when their p_i<=r^D. Restrict e_(i,sigma) to sigma=id only. Then positive delta occur only at id or bar, K_total bounded independently of number of p_i, while log Theta=sum_i |e_i| log p_i. Bound (1) yields r<<_(coefficient bound,C) sum_i |e_i| log p_i. Thus in particular at least Omega(r/log r) primes are needed in such a bounded-coefficient relation if all p_i are polynomial-height. More generally if h_i>=h0 all i, any relation with max |e_i|<=L gives K_total<=2 ceil(L/h0) and S<=2, so (2) gives a precise depth-sensitive weighted relation bound with exponential factor (29/5)^(2 ceil(L/h0)). This is not a singleton exclusion.

(3) A single polynomial-height owner generates a large anti-invariant orbit subgroup. Choose one sigma from each conjugation pair and consider the N=phi(C)(r-1)/2 classes g_sigma=[P_sigma/P_bar sigma]. If h>=2, a relation with coefficients in {-1,0,1} and support t gives K_total=t, M=2. By (1), t >= (log r - O_D,C(log log r))/log 9 (if t>=log r trivial; otherwise log Theta=O_D(log r), K_total<=log r). For fixed small epsilon>0, set s=floor((1-epsilon)log r/(2 log 9)); for all large r any two distinct s-element subsets of the N g_sigma have unequal class products, since their difference has t<=2s, violating this bound. Therefore the subgroup they generate has size at least binom(N,s)=exp(((1-epsilon)/(2 log 9)+o(1))(log r)^2). This is an orbit-subgroup size bound, not an upper bound on the field's class number, and does not force a contradiction.

## Finite local diagnostics

The companion exact BigInt checker, `checks/fermat-native-class-orbit-recurrence-check.js`, passed 1,560 synthetic single-owner depth cases, 2,376 dyadic orientations, 14,784 Fourier residue checks and 34,320 W*/R* residue and exact valuation checks. It also passed 306 synthetic signed-orbit relation patterns, 1,275 dyadic orientations, 8,526 exact nontrivial Fourier component valuations, and 19,602 exact W/R coefficient checks (3,006 of W surviving with the predicted valuation). The synthetic local base is constructed by adding p^h to a primitive Cr-th Teichmuller root, forcing the chosen exact depth; corresponding operators use that base in place of 2. The relation patterns prescribe Fourier coefficients and valuations exactly, but do not claim the corresponding global principal relation or constant-house element exists. The checker also verifies the two rational filter upper bounds. These are diagnostic local identities and rational inequalities, not evidence of unknown base-two Wieferich primes, and the theorem does not depend on computation.

## Scope

These are unconditional restrictions on actual ideals at native owners and their exact Galois orbits, including relations that do not reduce to an individual class order. They do not eliminate arbitrary long or high-coefficient relations, do not constrain conjugation-symmetric principal relations, and do not imply squarefree infinitude. All fields and ideals are actual; no moving shift, synthetic owner or independence hypothesis is used.

## Supplement: arbitrary odd rank, including every fixed prime-power ray

The previous results concern prime r, but neither the ideal relation construction nor the constant-house certificate itself requires primality. Let n>=3 be any odd integer and replace K by Q(U,zeta_n), with zeta_n primitive n-th root, and r by n throughout the native owner and orbit definitions (in particular, t a unit modulo n and ord_(p_i)(2)=Cn). Let omega(n) be the number of distinct prime factors of n. Then the same notation and hypothesis of a nonzero anti-invariant relation yield

 n <= 4^omega(n)*9^(K_total) [ceil(log_2(2^omega(n)*3^(K_total-1)*Theta))+1],       (4)

 n <= 4^omega(n)*36^S*(29/5)^(K_total)
      [ceil(log_2(2^omega(n)*3^(K_total-1)*6^E*Theta))+1].                        (5)

Indeed, C and n are coprime, so all cyclotomic integrality, Galois labeling, complete splitting, unique primitive-root decomposition and local depth identities remain valid. Since O_K=O_F[zeta_n], theta has an integral cyclic coefficient vector of length n. Its Fourier values at primitive n-th roots are exactly the images of theta, of absolute value Theta under each complex embedding. Nonprimitive Fourier values depend on the representative and need not have any size bound.

This is addressed by the integer-coefficient shift operator

 J(T)=prod_(ell prime, ell|n)(T^(n/ell)-1).

In the n-th discrete Fourier basis it annihilates every imprimitive mode, because a nonprimitive n-th root has order dividing n/ell for some prime ell|n. At each primitive n-th root its eigenvalue is nonzero, and is a unit modulo every q^Mi over p_i: all primitive n-th roots have the same order n modulo p_i and p_i does not divide n. Thus replacing T-1 by J(T) throughout the W/R construction kills all irrelevant imprimitive components integrally without damaging the unique selected surviving component.

For each complex embedding tau of F, orthogonally project the coefficient vector tau(c) onto the primitive Fourier modes. Call the resulting complex vector tau(c)_prim; this is merely an analytic projection, not claimed to have integral entries. Parseval with the unnormalized forward Fourier transform gives

 ||tau(c)_prim||_2^2 = phi(n)*Theta^2/n.

The operator J kills the complementary modes, so applying the full W/R operators to the original integral vector or the primitive projection yields exactly the same complex output. In particular the bound ||J||<=2^omega(n) replaces the previous bound ||T-1||<=2 in both the energy bound for R and the pointwise bound for W. All W/R outputs remain integral since the defining operators act on the original integral vector. The reduction argument still works over q^Mi, Fourier inversion on all n roots being valid since n and their pairwise differences are units; arbitrary imprimitive Fourier values are killed by J. At the chosen p_i, only the selected primitive component of W survives, with the same predicted valuation and consequent nonzero W_j for every index. The sharper filter factors remain units there, because Cn>=6. Finally t* is a unit modulo n by its Galois label, so traversal in increments of t* is one full cycle even when n is composite. The same cyclic contraction and norm count prove (4) and (5).

In particular for every prime-power rank n=r^a, with r an odd prime (including a fixed r and a tending to infinity), omega(n)=1; the constants in (4) and (5) are then identical to (1) and (2). If one such actual owner p has h=v_p(2^(Cn)-1), and P^m is principal, (5) gives exactly (3) with n replacing r. For p<=n^D, h<=n^epsilon, 0<=epsilon<1, it yields

 m/h >= [(1-epsilon) log n - O_D,epsilon(log log n)]/log(29/5).

More generally for arbitrary odd n the same proof subtracts omega(n) log 4 from the numerator (up to the same O(log log n)), i.e.

 m/h >= [(1-epsilon) log n - omega(n) log 4 - O_D,epsilon(log log n)]/log(29/5).

Since omega(n)=o(log n) (the product of omega(n) distinct primes is at least (omega(n)+1)!), the leading logarithmic bound is unchanged for bounded or subpolynomial native depth. This controls actual high-rank owners along fixed odd-prime rays, but does not show that any such rank lacks an owner; the class group may accommodate the growing orders.

The same composite-rank diagnostic now also checks 168 synthetic signed relation patterns at composite n in {9,15,21,25,27,33,35,45,49}, 642 dyadic orientations, 10,460 exact primitive Fourier valuations, 31,660 W/R coefficient checks (4,704 surviving W at the predicted valuation), and includes 4,728 arbitrary imprimitive Fourier contributions to test that J(T) kills them. As before all synthetic local base/ideal data are only diagnostic, not claims of unknown native square owners.
