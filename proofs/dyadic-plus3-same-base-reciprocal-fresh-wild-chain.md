# Same-base reciprocal exact factor-bank chains and maximal wild fresh sources

31 December 2026. AI-assisted partial proof for Erdős #1102; partial actual-row arithmetic. This transfers the entire factor bank between 2^n+3 and 3·2^m+1, in contrast to cross-base reciprocal rows 3^t+a which can have native-rank obstructions. It gives exact fresh cofactor residue classes and simultaneous maximal wild order in infinitely many pairwise disjoint genuine new factor banks. It does not exclude an unrestricted singleton owner.

## 1. Exact full transfer in both directions

Write A_n=2^n+3 and B_m=3·2^m+1 for sufficiently large positive integer n,m. Every rational prime dividing either row is >3. Given either row M at exponent n, write M=∏_{q|M} q^{h_q}, and define
 L_M=lcm_{q|M} ord_{q^{h_q+1}}(2).
Choose a larger positive exponent m with m+n≡0 mod 2L_M, and take the other family at exponent m. The parity matches (m≡n mod2). For each q|M we have 2^m≡2^{-n} mod q^{h_q+1}. If starting with A_n, then
 B_m=2^m(3+2^{-m})≡2^m A_n mod q^{h_q+1}.
Since 2^m is a q-unit, exact q-adic depth in B_m is h_q. If starting with B_n, then A_m=2^m+3≡2^{-n}B_n mod q^{h_q+1}, again preserving exact depth. Thus the starting row M divides the target row M', and F=M'/M is a positive integer coprime to M. By taking m sufficiently large we ensure F>1. There is no restriction involving prime exponents, divisibility of tame order by the index, or ordinary/Wieferich type.

Moreover ord_{q^{h_q+1}}2 divides q^{h_q}(q-1), hence L_M <= M ∏_{q|M}(q-1) < M rad(M)<=M². One may choose m>n as small as the first representative of -n mod2L_M above n+O(1), giving m<=n+2L_M+O(1); the O(1) ensures target larger in the B→A direction. Thus log m=O(log M)=O(n), although no useful polynomial exponent bound is claimed.

## 2. Matching orientations in the two fixed imaginary quadratic norm fields

For even n=2a, m=2b, work in K=Q(s), s=√−3, with ring of integers O_K, class number 1 and units μ6. Set
 λ=2^a+s,     N_K λ=A_n,
 μ=1+2^b s,   N_K μ=B_m.
At each q|A_n the oriented prime 𝔮 dividing λ is unique, since λ−barλ=2s a q-unit. In O_K/𝔮^{h_q}≅Z/q^{h_q}, s≡−2^a and 2^{a+b}≡1 by the choice (n+m)/2 multiple L_M. Hence μ≡1−2^{a+b}=0 in the same orientation. Exact rational depth shows equality of ideal depths. The conjugate prime cannot also divide μ since μ−barμ=2·2^b s is a q-unit. Conversely if starting from B_m, s≡−2^{-b} at its oriented 𝔮, giving λ≡2^a−2^{-b}=0. Thus orientation matches in either direction, at every carried prime.

In the A→B direction δ=μ/λ is integral: its ideal has exactly the positive fresh-factor valuations and zero at all original primes; there is no extra norm support at2,3, since both norms odd and coprime3. Norm δ=F. At every carried oriented prime, barλ≡−2s and barμ≡2, hence
             barδ ≡ −1/s mod 𝔮^{h_q}.                     (1)
The denominator is a q-unit. In the B→A direction use the inverse quotient λ/μ, also integral by full exact transfer, and the congruence is the inverse of (1). This holds even though the exponents vary and F has arbitrary prime factorization.

For odd n=2a+1, m=2b+1, work in K=Q(s), s=√−6, O_K=Z[s], class number 2 and units ±1. Put
 λ=2^{a+1}+s,   N_K λ=2 A_n,
 μ=1+2^b s,     N_K μ=B_m.
Again each odd q dividing the appropriate row has a unique orientation, since conjugate differences are q-units. At an A-oriented 𝔮, s≡−2^{a+1}, and 2^{a+b+1}≡1 because (n+m)/2 multiple L_M, so μ≡0. The converse uses s≡−2^{-b}. Exact depths and uniqueness follow as in the even case. The norm correction at 2 is simple: the unique ramified prime P₂ above2 has v_{P₂}(λ)=1 because N_Kλ=2A_n with A_n odd, while μ is a unit at P₂. Thus λ²/2 is integral and its ideal is precisely the product of squares of all A_n oriented prime ideals to their actual powers. μ² has the analogous B_m prime-square ideal factorization with no 2 support. Neither has 3 support. In the A→B direction define
 δ=μ²/(λ²/2)=2μ²/λ² .
Its valuations are exactly twice the fresh actual prime-factor depths, zero at all original primes and all other primes (including2,3), so it is integral and N_Kδ=F². At a carried orientation barλ≡−2s, barμ≡2, giving
            barδ ≡ 2·4/(-24)=−1/3 mod 𝔮^{h_q}.          (2)
For B→A use the integral inverse quotient and inverse congruence. In both parities the local residue ring is Z/q^{h_q} because q splits and is unramified (norm equation, q>3, rational root of the relevant quadratic polynomial nonzero). All inverse values are in its unit group.

## 3. Fresh actual cofactor aggregate orders

In the even field choose any principal generators π_l of all oriented prime ideals dividing the fresh quotient F. The integral quotient δ has
 δ=u ∏_{l|F} π_l^{v_l(F)}
for global unit u∈μ6. Consequently at each carried prime q, the actual fresh conjugate source
 S_{F,q} = [∏_{l|F} barπ_l^{v_l(F)}]
in (Z/q^{h_q})^*/μ6 is exactly [−1/s] in A→B and its inverse in B→A. Orient each fresh prime by the target norm element. These products involve only ACTUAL fresh factors, with their actual multiplicities, not an arbitrary residue model.

In the odd field use generators γ_l of the squared oriented prime ideals (class number 2 ensures existence). Then δ=u∏γ_l^{v_l(F)}, u=±1, and the corresponding fresh source S_{F,q} in (Z/q^{h_q})^*/{±1} is [−1/3] or its inverse, by (2). This uses odd row pair contributions as they actually occur in ideal factorization after the exact norm-2 correction.

At any carried q, write w_q=v_q(log_q 3), where log_q is the p-adic logarithm killing finite residue torsion, with valuation normalized v_q(q)=1. It is finite, and w_q=v_q(3^{q−1}−1)≥1. In the even case, twice the log of −1/s is −log(−3)=−log3, with factor2 a q-unit. In the odd case log(−1/3)=−log3. Consequently the q-primary order of the actual fresh source in either direction and either parity is exactly
                    q^[max(0,h_q−w_q)].                  (3)
Indeed mod q^h, principal unit logarithm is an isomorphism 1+qZ_q → qZ_q, and quotienting by global units of order dividing6 or2 cannot affect q-primary order.

There is an especially useful consequence at an actual repeated ordinary owner p with p∤n in the initial A_n row. The congruence of exact depth h_p gives v_p(log3−n log2)=h_p. Since p ordinary to2, v_p(log2)=1; p∤n and h_p≥2 therefore imply w_p=1. For initial B_n row the same argument uses log3+n log2 instead. More generally if h_p>v_p(n)+1 at an ordinary p, then w_p=v_p(n)+1. Thus (3) gives full wild order p^{h_p−1} at every ordinary strict singleton owner p>n, all depths, and at arbitrary ordinary owners with p∤n. This is independent of the original cofactor being wild-quiet.

The tame contribution can be read as well. At a carried q, put D_q=ord_{q^{h_q}}(2). In the A_n case 2^n≡−3, so −1/3=2^(−n); the even source's square equals this and the odd source exactly equals it (before global-unit quotient, in A→B direction). Thus total order of S_{F,q} is at least D_q/(6 gcd(D_q,n)) (and in the odd case exact order D'/gcd(D',2) for D'=D_q/gcd(D_q,n)). In B→A the same bound uses exponent n of the starting row, because −1/3≡2^n and the source may invert. These bounds use only the corresponding local field and its finite global unit group.

If p has full wild order (3) nontrivial, at least one actual fresh prime factor l of F has weighted conjugate generator with that full p-primary order. Otherwise all the factors would lie in the proper subgroup of the cyclic p-primary component and their product would too. In the maximal-wild case p^{h−1}, this also shows the selected factor multiplicity v_l(F) is not divisible by p. If target row is itself a true singleton with the inherited repeated owner p, every fresh prime has valuation1, so the witness is then exact-once.

## 4. Infinite pairwise disjoint fresh banks and simultaneous order

Start from any actual A or B row and recursively use §1 to alternate family, picking each target strictly larger. Every previous prime factor is retained forever at its exact depth, orientations match, and each fresh quotient F_j>1 is coprime to all preceding rows/fresh banks. Hence the F_j yield infinitely many pairwise disjoint rational prime-factor banks, all genuine. The field and original carried orientations are fixed throughout because exponents retain parity and every transfer aligns orientation.

For every original repeated prime p, each fresh bank independently has exact p-primary aggregate order (3) in its local quotient. In particular if the original owner p is strict ordinary (p>initial index), every new disjoint bank contains an actual fresh companion giving the full p-primary order. For a finite set P of initial carried repeated primes, form the profile group product of their local quotients, with each companion's conjugate generator mapped simultaneously via their fixed oriented embeddings; this is meaningful because every new l is coprime to all original p. The aggregate of each F_j has order divisible by
              ∏_{p∈P} p^[max(0,h_p−w_p)],
since the respective p-primary orders occur in the different coordinates and are coprime across distinct p. Equivalently the least common multiple of orders of the actual fresh weighted companion profiles is divisible by this product. This simultaneous assertion does not claim that a single fresh companion realizes all components at once.

## 5. Relation to earlier work and obstruction

The prior `dyadic-plus3-full-reciprocal-bank-quotient.md` transfers between a^r+3 and 3^t+a on inverse PRIME exponent progressions, retaining a maximal nonnative factor bank and forcing its fresh-minus-sacrificed aggregate via powers of 2. The present reciprocal family 3·2^m+1 stays in the same base and uses negative exponent inverse rather than reciprocal prime index. Full transfer of all primes at exact depth is automatic from common periods under this change, so no rank-divisible bank is sacrificed. The exact residues (1),(2) and their iteration force a constant fixed wild source at every step. The earlier natural source nonidentity theorem is different, being within one original row, without this reciprocal full inheritance.

A sequence of rows may retain one repeated prime forever while acquiring disjoint exact-once fresh companions with the prescribed residue source. Thus existence of these companion banks does not force a new square owner or exclude a singleton of the original row. The target family here is also 3·2^m+1, not 3^m+a. No fixed-shift squarefree-infinitude claim follows.

AI-assisted partial arithmetic; independently audit before publication. The class number facts for Q√−3 and Q√−6 and their units are classical and are also proved in the prior natural-source and reciprocal-bank notes.
