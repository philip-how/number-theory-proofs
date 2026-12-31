# Universal polynomial-height actual-owner Kummer banks with linear rank

31 December 2026. This removes the Balog smooth-summand restriction altogether for the Kummer rank conclusion. It applies to every individual actual factorial square owner of *any fixed polynomial height*, either sign of c, with no condition on the cofactor profile. It supplies linear rank of actual transformed cofactors, including the original cofactor. It does not exclude an arbitrary initial owner.

Fix c nonzero, s=sign(c), F=n!/|c|, C>=1 fixed, and a prime p with n<p<=n^C satisfying p²|F+s (equivalently p²|n!+c for n large). Fix a prime ell>=2. Put B=2C+3, choose any fixed 0<theta<1, and let K=floor(n/(100 B ell²)). For all sufficiently large n there exist K distinct positive integers t_i, all n^theta-smooth and <=n^B, lying in one residue class mod p². Let d be their minimum (choose it as t_1). Define the genuine transformed cofactors
    M_i=(d^(2ell)F/t_i^(2ell)+s)/p², i=1,...,K.
They are positive n-rough integers, M_1=q0=(F+s)/p², 0<M_i<=q0, and their classes in Q_{>0}^×/Q_{>0}^{×ell} have rank >=K−1, hence >>_{C,ell} n. For ell=2 and c<0 all K classes are independent (including q0). This holds unconditionally throughout every fixed C; no binary smooth-summand theorem, ordinary owner matching or analytic root-cover theorem is required.

## 1. Automatic constant-denominator bank at every actual owner

By the classical fixed-ratio Dickman asymptotic, the count of n^theta-smooth integers <=n^B is asymptotic to rho(B/theta)n^B, with rho(B/theta)>0. They are all p-units because p>n. Pigeonhole modulo p² yields some unit class containing >>n^B/p²>=const n^3 values. Thus one can choose the indicated K distinct t_i there. They need not belong to a specified class. For any q|t_i, q<=n^theta, so
    v_q(n!)>=floor(n/q)>=n^(1−theta)−1
whereas v_q(t_i^(2ell))=O_{B,ell}(logn); the fixed |c| costs O_c(1). At primes q<=n not dividing t_i, v_q(F)>0 for large n. Consequently F/t_i^(2ell) is integral and divisible by every prime <=n. Since t_i≡d mod p², d^(2ell)/t_i^(2ell)≡1 mod p² and F≡−s; this proves M_i integral. Also d^(2ell) F/t_i^(2ell) >= F/n^(2ell B) tends to infinity uniformly, ensuring positivity. Since d<=t_i, the transforms are at most q0, with equality only at t_i=d. For any prime q<=n,
    M_i ≡ s/p² (mod q),
so every M_i is n-rough. The arithmetic is anchored at the actual p² contact; without it the integer transforms need not exist.

## 2. Uniform powerclass rank and explicit linear constant

Consider a hypothetical nonzero relation vector e_i∈{0,...,ell−1} and restrict to the single linear relation t=sum e_i≡0 mod ell. If ∏ M_i^(e_i) is an ell-th power, then so is the positive integer
    P(F)=product_i (d^(2ell) F+s t_i^(2ell))^(e_i),
because its ratio to the product is the ell-th power p^(2t) product_i t_i^(2ell e_i). The polynomial P(T) has degree t, leading coefficient d^(2ell t), and distinct roots −s(t_i/d)^(2ell) of multiplicities e_i<ell whenever positive. Thus P is not an ell-th power in Q[T].

Write k=t/ell<=K, D=d^(2t) (the positive leading ell-th root), u_i=s(t_i/d)^(2ell), W=max(1,max |u_i|)<=n^(2ell B). For
    G(z)=product_i(1+u_i z)^(e_i/ell)=sum_{j>=0} c_j z^j,  G(0)=1,
the analytic branches on |z|<=1/(2W) yield |G(z)|<=(3/2)^k, hence |c_j|<=(3/2)^k(2W)^j. A common denominator of c_j divides ell^j j! d^(2ell j), since the binomial coefficient product denominators divide ell^j j!, and crucially every u_i has the SAME denominator dividing d^(2ell). No lcm depending on the number of transforms is needed.

Set Q(T)=D sum_{j=0}^k c_j T^(k−j) and L=ell^k k! d^(2ell k), a common denominator for Q. At the actual F>=4W, the positive root satisfies
    |P(F)^(1/ell)−Q(F)| <= 2D (3/2)^k(2W)^(k+1)/F.
For large n the numerator's logarithm is <=(5B ell K+O_{B,ell}(1)) log n, using t<=ell K, k<=K, d<=n^B. Also log L<=(2B ell+2)K log n for large n, since ell fixed and K<=n. Thus the product of this remainder and L tends to zero with our choice K, since log F=(1+o(1))n logn and (7B ell+2)K<=0.1 n for B>=5, ell>=2. An integral ell-th root therefore forces P(F)=Q(F)^ell exactly.

The nonzero integer polynomial L^ell(P−Q^ell) has coefficient sum with logarithm <=(10 B ell²+5ell)K log n for large n. For clarity: P has coefficient sum <=(2 n^(2ell B))^t, so multiplying by L^ell costs at most (4B ell²+3ell)K logn. For LQ multiply the bounds on L, D, max|c_j| and k+1, giving log coefficient sum <=(7B ell+3)K logn; raising to ell and allowing summation of two polynomials gives the stated generous bound. Since K<=n/(100 B ell²), this log is less than n log n/4 for large n, while F has log (1+o(1))n logn. Cauchy's elementary polynomial root bound therefore forbids a root at F. Nonzeroness is certain because P has roots of multiplicities e_i not divisible by ell.

This contradiction excludes a nonzero relation with t=0 modulo ell. The relation space has dimension at most one since it injects via t into F_ell, proving rank >=K−1. For ell=2,c<0, every M_i≡−1/p² mod3 is a nonsquare unit there, so an odd subset is also nonsquare; rank is K.

In fact for fixed C one can use any K=o(n) and the same proof without constants. The explicit linear K above is retained to give a genuine linear rank lower bound rather than merely powers approaching one. This does not bound the original occurrence rate: the other M_i are shifted values at smooth-scaled factorials, not necessarily factorial rows.

## 3. Fixed higher actual contact depths

The same constant-denominator argument works if h>=2 is fixed and p^h|F+s at p<=n^C. Replace p² everywhere in the transformations by p^h, choose B=hC+3 and pigeonhole the smooth t_i modulo p^h. The M_i remain positive n-rough, include the original depth-h quotient, and have rank >=K−1 for K=floor(n/(100 B ell²)). In a relation with ell|t the denominator p^(ht) remains an ell-th power, which is the only change in the square-root polynomial proof. For ell=2,c<0 and even h, the mod3 odd-subset argument still gives full rank; for odd h the codimension-one rank is sufficient (a mod3 full-rank assertion at odd h is not uniform). No improvement from this rank to an unrestricted singleton exclusion is claimed.
