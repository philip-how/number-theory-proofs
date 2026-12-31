# Relative CM class-rank refinement and bounded-coindex inert rank-bank screen

31 December 2026. AI-assisted arithmetic refinement of the audited all-color whole-rank ray theorem. Uses the explicit published relative class–Selmer comparison of De et al. (Relative p-class groups and p-Selmer groups, J. Pure Appl. Algebra 230 (2026), 108222; [arXiv:2412.13022](https://arxiv.org/pdf/2412.13022), Theorems 2.3–2.4, citing Rubin). The restriction on bounded sibling coindices is genuine; no bound on the resulting class rank or universal owner contradiction follows.

Use the actual all-color Fermat E,Q and fields K,L,M,S,P of the previous note. We write \(\chi\) for the faithful scalar representation of Gal(L/K) on the connected half-line E[π] at split p, and on E[p] at inert p. Regard it as an irreducible Fp-representation of dimension one or two respectively, with endomorphism field \(k_\chi=\mathbb F_p\) or \(\mathbb F_{p^2}\). For a finite group of p-power order with Gal(L/K)-action, its χ-multiplicity means the multiplicity of this simple representation in its mod-p reduction.

Let r be the χ-multiplicity of \(\operatorname{Cl}(L)/p\); equivalently that of the relative quadratic or quartic class group (norm to the unique index-2 or index-4 subfield), because the quotient subgroup acts nontrivially on χ and its order is prime to p. This agrees with the relative class multiplicity in the named theorem, using the decomposition over Fp and the corresponding \(k_\chi\)-dimension of Hom_G to the torsion representation. The named theorem gives
\[
        r\le s_p(E)\le r+1
\]
for our j=1728 twists of good reduction at p, with Selmer dimension parity given by the root number. In particular because Q is non-torsion, if the root number is +1 then \(s_p(E)\ge2\) and \(r\ge1\). This named input concerns the ordinary class group alone, and is not asserted as newly proved.

Let \(r_S\) be the χ-multiplicity of the span of all classes of primes in S in \(\operatorname{Cl}(L)/p\). From the exact ray sequence and the actual degree-p or degree-p² translation extension with full conductor-two inertia, at exact b=1 we have the **exact χ-multiplicity**
\[
        \operatorname{mult}_{\chi}
          (\operatorname{Cl}_{P^2,S}(L)/p)
             =r-r_S+1. 
\]
Here the S-ray group is the ray class group modulo P² with all S-prime classes killed. Its image to the S-class group modulo p is surjective and the kernel is the image of the local order-p or order-p² group U1/U2. No p-rank ambiguity from a cyclic p² extension occurs: the actual M/L quotient has full inertia equal to the local group, so the image of U1/U2 in the S-ray group mod p is injective (its further map to Gal(M/L), of exponent p, is injective). The representation of this kernel is χ by the actual translation quotient. Semisimplicity for Gal(L/K), of order prime to p, gives the formula.

A prime of L above a K-prime that does **not** split completely in L/K has zero χ-projection of its ordinary class. Indeed its decomposition group is a nontrivial subgroup and fixes its class, whereas the faithful scalar representation χ has no fixed vector under any nonidentity scalar. The same applies to each prime in that orbit. Hence only completely split K-primes in S can contribute to r_S.

## Bounded-coindex inert conclusion

Suppose p is inert (p≡3 mod4), native with ord_p(2)=2n, and fix C≥1. Assume all other odd q dividing 2^{2n}−1 that are good for E and q≠p have residual index \(k_q=(q-1)/\operatorname{ord}_q(2)\le C\). Then for all sufficiently large n (depending on C), **no prime of K below S splits completely in L/K**, so r_S=0. Thus at exact b=1 the χ-multiplicity of the whole-rank S-ray group modulo p is exactly r+1, at least two if the root number is +1.

Here is the elementary proof of the no-split claim. The actual p is at least 2n+1. Any good q in the assumed bank has \(d_q=\operatorname{ord}_q(2)\mid 2n\), hence \(q=1+k_qd_q\le1+2Cn\). For q split in K, its CM Frobenius at a K-prime is a Gaussian integer α of norm q (the usual good-reduction CM Frobenius, up to the finite Hecke-character unit). Complete splitting in L=K(E[p]) would require α≡1 mod p in Z[i], so the nonzero Gaussian integer α−1 would have modulus ≥p. But \(|\alpha-1|\le\sqrt q+1<p\) for large n, contradiction. This proves no splitting for rational q split in K.

For q inert in K, the trace over Fq of the j=1728 reduction is zero: x→−x negates the cubic and −1 is nonsquare. Hence Frobenius over the residue field Fq² of K is the endomorphism [−q], by the characteristic polynomial of the rational q-Frobenius. Complete splitting in L requires −q≡1 mod p, i.e. q+1=mp with positive integer m bounded by C+1 for large n. Because q+1≥p, q−1≥p−2; the bounded residual index forces d_q≥(p−2)/C→∞. But d_q|2n and p=1+2n k_p give p≡1 mod d_q, while q+1≡2 mod d_q. Therefore m≡2 mod d_q, and the fixed bound on m forces m=2. This gives q=2p−1≡1 mod4, contrary to q inert. Thus these good q also cannot split.

At bad odd q|T the curve is a ramified quadratic twist of E_A good at q, so inertia acts via the nontrivial sign on E[p] and the K-prime does not split in L. At 2 one can acquire good reduction over an extension of the fixed K_2 of uniformly bounded degree: for each of the four fixed E_A choose a finite good-reduction extension, then adjoin sqrt T (degree at most two). If the prime of K over 2 were completely split in L, all p-torsion would be K_2-rational and hence rational over this bounded-degree good-reduction extension. Its prime-to-2 torsion injects into the finite residue elliptic curve, whose order is bounded by an absolute constant by Hasse and the bounded residue degree. This is impossible for p sufficiently large. Thus no remaining prime above S splits, completing the claim.

For comparison, at split p with *both* p and q of full native rank 2n and bounded coindices, a potentially completely split good q split in K must have α=1+πβ for a bounded Gaussian integer β≠0, where α is its CM Frobenius of norm q. Indeed \(|\beta|\le(\sqrt q+1)/\sqrt p=O_C(1)\). Then q−1 and p−1 are multiples of 2n, so \(N(\beta)+2\Re(\pi\beta)\equiv0\bmod 2n\) by expanding q=N(1+πβ). Since p=O_C(n), this quantity is O_C(sqrt n), whence for large n exactly
\[
             N(\beta)+2\Re(\pi\beta)=0,\qquad
             q=1+(p-1)N(\beta).
\]
This is a finite Gaussian linear menu, not an exclusion of these possibilities. No bound on the actual class multiplicities for this varying family is established.

## Small inert prime p=3 scope

The prior all-color inert theorem also holds at p=3 provided 3∤T, n≥4 and b=1 (or the stated high-rank bound for b≥2, though that bound is relevant to large p). The trace-zero character sum holds at3 too, giving supersingular good reduction of height two. K_3 is unramified quadratic, \(\mathcal O_{K,3}^\times\) has torsion-free principal unit subgroup by the 3-adic logarithm, and the finite inertia action is faithful mod3. The formal log is an isometry on 3\(\mathcal O\), as for all odd residue primes. Thus the Eisenstein torsion and preimage degrees are 8 and9, respectively, with the same normalized uniformizer difference valuation two. All other-place splitting arguments only require p odd and coprime to q, so apply unchanged. In particular the actual example n=15, p=3, T=3641, z=3 is in scope. The full all-depth inert discrimination calculation also uses only height two and this odd-prime formal logarithm, so the same formula holds at3. No extension to residue prime2 is claimed.

## Exact boundary n=3,p=3,T=1,z=3

This additional actual owner is also covered. Here A=8,U=1 and the original E:y²=x³−32x point Q=(-32/9,−224/27) has formal t(Q)=−3/7 of 3-adic valuation one, so Q is non-torsion by the torsion-free formal logarithm; no Nagell–Lutz argument based on k≥1 is needed. Scale x_old=4x, y_old=8y to the integral model y²=x³−2x. After adding (0,0), the scaled P'=(9/4,−21/8) has formal parameter 6/7 of valuation one at2, so the same formal inverse for [3] and rational 2-torsion give local divisibility and splitting there. The other rank-bank prime 7 is handled by the same good-reduction 2-torsion argument (A=8≡1 mod7). All inert p3 proofs above therefore apply to this boundary owner; the parent independently computed a certified ray-class check in /agent_notes/2026-12-31-cm3-inert-actual-owner-ray-certificate-1100.md (3,240 bytes, algebra independently checked). This boundary extension does not alter the high-rank asymptotic bounded menu statement.
