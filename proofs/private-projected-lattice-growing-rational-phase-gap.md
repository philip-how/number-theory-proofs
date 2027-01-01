# Actual private native projected lattice: growing rational-phase gap

*AI-assisted research note, 1 January 2027; checked by a separate AI pass.* This gives an unconditional new restriction on actual private prime-row owners of any fixed coprime independent dyadic shift, including common-W squareowners. It controls a growing two-dimensional signed monomial menu, not merely fixed linear shifts. The proof combines the exact p-primary projected lattice with actual target-order factor normality and a uniform sifted weighted moment. No unrestricted high-order owner exclusion is claimed.

## 1. Exact native projected geometry

Fix integers A,C with |A|,|C|>1, coprime and multiplicatively independent, with signs allowed; for positive dyadic shift take A=-2,C>1 odd and r odd. At a prime row r in [X,2X], suppose p is an odd actual private contact A^r=C (mod p), p not dividing AC, and Q=ord_{F_p^*/<C>}(A)=r. Then D=ord_p(A)=rf, f=ord_p(C), p≥rf+1. Each p intrinsically determines at most one such r. At an actual depth h= v_p(A^r-C)≥1 put s_A=v_p(A^(p-1)-1), positive. For 1≤k≤h the exact order modulo p^k is D_k=r f p^{max(0,k-s_A)}, by LTE (r≠p, and f|p-1).

For signed integer directions a,b, the rational monomial B=A^a C^b is well-defined as a unit modulo p^k. The actual depth relation gives B=A^(a+rb) modulo p^k, hence
     ord_{p^k}(B) = D_k/gcd(D_k,a+rb).                               (1)
In particular in the near-critical regime 2≤f<r, r∤f. A direction has true order exactly r at depth k precisely when
     f p^{max(0,k-s_A)} | a+rb,       r∤a.
Thus the projected phase lattice has index f p^{max(0,k-s_A)} in Z² (excluding the additional sublattice r|a for primitive rank r). This is an exact lift, not a tame reciprocal inference. At depth 2, common-W (s_A≥2) keeps the tame index f; ordinary s_A=1 raises it to fp. A nonzero rank-r direction at depth 2 in the latter case satisfies |a|+r|b|≥fp>rf². In the former case, if f<r and f tends to infinity, elementary pigeonhole (or Minkowski) supplies a nonzero direction with max(|a|,|b|)≤2√f and f|a+rb. Indeed the (floor√f+1)² points in the corresponding square have two with the same residue; neither coordinate of their difference can vanish, since r is a unit modulo f and their absolute values are <f. In particular r∤a for f<r and large f. Thus the ordinary/common-W distinction gives a genuine huge gap for projected primitive rank-r relations. The next theorem puts a growing lower bound on the short tame side, including much more than exact rank r.

## 2. Main theorem: a growing two-dimensional menu

Write L=log X and l=loglog X. Fix any 0<beta<1/2. There exist c,kappa>0 depending only on beta such that on a relative-density-one bank of primes r in [X,2X], simultaneously for EVERY actual private first-contact owner p with target order f≤sqrt(X)L^c at ANY prime height and EVERY signed nonzero integer direction (a,b) with max(|a|,|b|)≤H=floor(L^kappa),
     j=f/gcd(f,a+rb) > Y=exp(L^beta).                              (2)
For a=0 or b=0 this is immediate after the lower cutoff on f below. Otherwise r∤a, and the actual monomial B has tame order rj. If p is an actual squareowner, then (1) at k=2 gives true order rj in the common-W case and prj in the ordinary case: |a+rb|≤3HX<p once f≫H, hence p∤a+rb. The statement covers all native statuses, both signs, and independent fixed A,C. The geometry is not an owner rarity theorem: a common-W exact-rank-r direction of length O(√f) remains possible, but no direction of polylogarithmic length in this menu has even a stretched-log-small residual quotient j.

## 3. Parameters and actual source inventory

Let I(t)=1-t+t log t. Choose epsilon>0 so small that 2epsilon<1-beta and
     J0=(1-beta)I(2epsilon/(1-beta)) > beta.
This is possible since I(t)→1 as t→0+. Set
     J-=(1-beta)I(1-epsilon/(1-beta)) >0,
     J+=(1-beta)I(1+epsilon/(1-beta)) >0.
Choose c>0 and kappa>0 so small that
     2c<J-,        3kappa<J+,       3kappa+beta<J0.
Strict inequalities absorb all o(1) losses and loglog factors.

For each fixed f, candidate primes p divide C^f-1, and each p>X uniquely labels its r. Therefore any catalogue S of possible f deletes at most O_C(Σ_{f∈S} f/log X) prime rows; relative to the prime-row bank this is O_C(Σ f/X). In particular f≤sqrt X/L is density-zero, since Σ_{f≤sqrt X/L} f=O(X/L²). From now on sqrt X/L < f≤sqrt X L^c.

Take E=E_X={ell prime:ell>Y}, and omega_E(t)=number of distinct prime factors in E. For any z>0 fixed the nonnegative multiplicative weight w_z(n)=z^{omega_E(n)} belongs uniformly in E to the class M(A1,A2) of Pollack's weighted sieve theorem (Theorem A as stated in Kai (Steve) Fan, arXiv:2508.06005v3, p.2, https://arxiv.org/pdf/2508.06005). Indeed bounded exponential growth in Omega(n) and subpower growth follow from the fact each prime contributes at most max(1,z) once; only a fixed finite set of small primes can violate max(1,z)≤q^eta for any fixed eta>0. With no excluded residues, this theorem yields uniformly in E
     Σ_{n≤M} z^{omega_E(n)} ≪_z M exp((z−1) μ_E(M)),
     μ_E(M)=Σ_{ell≤M,ell∈E}1/ell,
by the prime reciprocal Mertens theorem. At M=sqrt X L^c we have μ_E(M)=(1-beta)l+O(1). Taking z=1-epsilon/(1-beta), exponential Markov bounds the number of f≤M with omega_E(f)<(1-beta-epsilon)l by O(M L^{-J-}). Weight by M, apply candidate inventory and 2c<J-, so on density-one prime rows all actual f in our window satisfy
     omega_E(f) ≥ (1-beta-epsilon)l.                            (3)

## 4. Uniform affine prime upper tail, square factors and the complementary m

Consider any signed a,b with 0<|a|,|b|≤H. Replace both signs if necessary to make b>0, which leaves all gcds unchanged. Then N= a+b r is positive and X/2≤N≤3HX. Count the integer values N as a subset of [1,3HX]. For every sieve prime q≤X/2 with q∤ab, N≠a (mod q): otherwise q|r, impossible for r≥X prime. The forbidden residue a is invertible, so Pollack Theorem A applies with at most one forbidden residue per prime, no need to impose the additional progression N≡a (mod b). In its exponent the sieve reciprocal sum is
     Σ_{q≤X/2,q∤ab}1/q ≥ l−O(loglog(3H)+1)=l−o(l).
For example the excluded finite primes dividing ab have reciprocal sum at most O(loglog(3H)+1), by splitting small primes and those exceeding log(3H); Mertens for all primes gives this elementary uniform bound. At the upper scale 3HX we still have μ_E=(1-beta)l+O(1). Therefore uniformly in all labels,
     Σ_{prime r∈[X,2X]} z^{omega_E(N)}
        ≪_z HX/log X · L^{(z−1)(1-beta)+o(1)}.
Take z=1+epsilon/(1-beta); Markov gives relative prime-row exceptions O(H L^{-J+ +o(1)}) for omega_E(N)>(1-beta+epsilon)l. Union over O(H²) signed pairs and 3kappa<J+ yields density zero.

There is also, uniformly over the growing menu, no square factor q²|N with q∈E on density-one prime rows. Indeed q>Y≫H, hence q∤b. For each q≤sqrt(3HX), a single residue mod q² contains O(X/q²+1) possible integers r. Sum even over all integers q>Y, giving O(X/Y+sqrt(HX)) per label. The union over O(H²) is o(X/log X). Thus for every label in our retained bank, all E prime factors of N have exponent one and
     omega_E(N) ≤ (1-beta+epsilon)l.                             (4)

Suppose contrary to (2) that j≤Y. Set g=f/j=gcd(f,N), and m=N/g a positive integer. All prime factors in E of f exceed j and hence divide g. Since N is squarefree at these E primes, the sets of E factors of g and m are disjoint. From (3),(4),
     omega_E(m)≤2epsilon l.                                    (5)
Moreover g≤f≤sqrt X L^c and g≥sqrt X/(L Y), so
     sqrt X/(2L^c) ≤ m ≤ 3H sqrt X L Y.                         (6)
The interval (6) consists of O(L^beta) dyadic intervals, since log Y=L^beta dominates log H and log L. In each [M,2M] there, μ_E(2M)=(1-beta)l+O(1) uniformly. Using the no-sieve moment with z=2epsilon/(1-beta) and (5) bounds the number in a dyad by O(M L^{-J0}). The elementary upper bound 1/phi(m)≪loglog(3m)/m then gives, for the entire catalogue (5),(6),
     Σ_m 1/phi(m) ≪ l L^{beta-J0}.                              (7)

For any fixed label, m|a+b r implies a single congruence modulo m/gcd(m,b), when consistent. This modulus is <X^{3/4} for large X by (6), and all nonreduced classes contain no prime r≥X. The Brun–Titchmarsh inequality gives relative prime-row incidence O(1/phi(m/gcd(m,b)))≪H/phi(m), since phi(m)≤gcd(m,b) phi(m/gcd(m,b)). Hence union over all catalogue m and O(H²) labels deletes relative at most
     O(H³ l L^{beta-J0})=o(1)
by the strict parameter choice. This contradicts any j≤Y at a retained row. If a=0 or b=0 but the direction is nonzero, gcd(f,r)=1 for f<r, and gcd(f,a+rb)≤H, so j≥f/H≫Y directly. This completes the result.

## Scope

This is for actual private first-power contacts, consequently actual ordinary/common-W squareowners, not merely formal order candidates. It is stronger in direction breadth than fixed-slope shifted-prime divisor estimates, because both signed coefficients grow. It does not exclude arbitrary high f, arbitrary polynomial-length directions (including the Minkowski direction O(√f)), nonprivate owners or fixed-shift nonsquarefreeness. The source inventory and weighted sieve are unconditional classical inputs; no ABC or conjectured Wieferich sparsity.


## Actual quadratic-height corridor corollary

In the retained near-critical rows of the theorem write T=(p−1)/r, so f|T. For every integer A0≥1, 1≤B0≤H and 1≤J≤Y with J|A0 T, one has |A0 T/J−B0 r|>H. Otherwise the signed direction a=A0 T/J−B0 r, b=B0 is in the prescribed menu and nonzero. But f|J(a+rb), so f/gcd(f,a+rb)|J≤Y, contrary to (2). Equivalently the actual prime cannot satisfy |A0(p−1)−J B0 r²|≤J r H whenever J|A0 T in this parameter range. In particular J=1 gives all simultaneous small-numerator rational quadratic corridors, and every divisor J≤Y of T gives the corresponding quotient restriction. This is a genuine actual prime-height constraint, not a claim that every prime lies in one of these corridors.
