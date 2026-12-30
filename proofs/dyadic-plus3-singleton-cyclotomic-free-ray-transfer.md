# Cyclotomic-free ray transfer over the fixed-degree reciprocal base at actual plus-three singleton owners

30 December 2026. This removes the varying cyclotomic factor from the first determinant ray bank and gives class quotients over a field of degree at most 24p², including exact depth-two singleton owners. No generic singleton exclusion is asserted.

## 1. The actual row and a degree-24 base

Let n=3s+r (r=0,1,2) be sufficiently large, 2^n+3=Tz² with T>0 squarefree. Let p>13 be an exact depth-two singleton owner, i.e. z=p. The weaker assumption of §4 is also allowed. Use the all-index notation of the [reciprocal Kummer theorem](dyadic-plus3-sextic-reciprocal-joint-kummer.md):
    C=Q(ζ₃), B=3·4^r, N=2^(s+r),
    δ=1 or2 with X²=δ N for integer X>0,
    α^6=δ³ B, A=C(α), K=Q√T.
Then A/C is cyclic6, AK/C has group G=C₆×C₂, and [AK:Q]=24. Both A and K are unramified at p. The actual owner implies
    (X/α)^6≡−1 mod p
at every compatible prime above p. Write F₀=AK, u a primitive order-six Galois character on A/C (σ(α)=u(σ)α, reduced in characteristic p, over F_(p²) if p is inert), and χ_T the sign on K. Let S comprise all primes of F₀ over 6(2^n+3) except p. Let 𝔪=∏_(𝔭|p) 𝔭².

We consider just the six possible characters η_j=χ_T u^j (j=0,…,5), with no determinant or cyclotomic factor. The following subsets of indices are guaranteed:
[
mathcal J=egin{cases}
{0,1,2,3,4,5},&n	ext{ odd},\
{2,4},&n	ext{ even}, r=0,\
{1,2,4,5},&n	ext{ even}, r=1,2.
end{cases}
]
Write J=|mathcal J| (respectively 6,2,4). In inert p the character coefficient field F_(p²) pairs j and −j, and each of these subsets is stable under that pairing.

## 2. The fixed-degree ray bank

Each η_j for j∈mathcal J has multiplicity two in the local p-primary ray digit source D=⊕_(𝔭|p) U¹/U² of the modulus 𝔪; here the prime fields are unramified at p, so the ordinary uniformizer p is fixed by all local automorphisms.

If p splits in C, each of its two CM places has residue contribution f equal to the decomposition degree of AK/C there. The local digit is the residue field (additive), regular representation of that cyclic decomposition group by the finite-field normal basis theorem. Inducing to G gives one regular representation per CM place, total multiplicity2 per character. If p is CM-inert, C_p is unramified quadratic and contains μ12. By the actual sixth-root condition above, A splits over C_p (Hensel), and K also splits over C_p since it is unramified quadratic or split over Q_p. Thus the local decomposition over C is trivial and local residue degree over F_p is2. The global digit source is two regular representations of G over F_p, again multiplicity2 per character after splitting coefficients.

The archimedean contribution to the rank of each nontrivial η_j in the S-unit group modulo torsion is one: all embeddings over one fixed complex embedding of C give the regular representation of G, with the trivial summand removed by the product formula. We show no S-prime permutation representation contributes any additional occurrence for the prescribed mathcal J. For q>3 dividing T, A/C is unramified at q whereas K ramifies, so inertia acts on η_j via the nontrivial sign χ_T while u is trivial; hence η_j is nontrivial on each such stabilizer. The singleton condition means these are all S-primes outside2,3.

At the fixed primes we need the actual parity and residue classes of T, not a cyclotomic determinant twist. We have K₂=Q₂√3, since T≡3 mod8, and C₂ is the unramified quadratic. At 3, K is split if n is even, and unramified quadratic if n is odd (T≡2^n mod3 because z²≡1 mod3). The cubic part of A/C is always ramified at 3: α² is a cube root of δ³ B whose valuation at the prime of C over3 is 2, prime to3. Thus η_j is nontrivial on inertia at3 for j not divisible by3, in all cases, regardless of χ_T. The quadratic part of A/C has squareclass 3δ in C. If n odd, δ=2, this squareclass is 6, which is a square in C₃: C₃ contains √−3 and −2 is a square in Q₃ by Hensel (−2≡1 mod3). Hence the quadratic A character u³ is locally trivial there, and η_0 and η_3 are nontrivial at3 by the unramified nonsplit K sign when n odd.

At 2, χ_T is ramified, and every even power u^j has order dividing3, so cannot cancel this sign on inertia; all even j are good at2. If n is odd then δ=2 and the A quadratic field over C₂ is C₂√6. Its quadratic character and χ_T (from C₂√3) have product the character of C₂√2. This too is ramified: Q₂√2 is ramified and remains so over the unramified quadratic C₂. For an odd j, the quadratic part of χ_T u^j is precisely this product, so η_j is nontrivial on inertia at2. Thus for odd n all six j are good at both fixed primes. If n is even and r=1 or2, the cubic part of A at 2 is ramified since v₂(B)=2r is prime to3 and C₂ is unramified; for j=1,5 the order-three part of u^j on inertia cannot be canceled by a quadratic sign, so these two odd indices are good as well. Together with the safe even j=2,4 this gives J=4. For even n and r=0 we only use the two safe even j=2,4. No assertion is needed about the excluded indices. This proves the decomposition-stabilizer nontriviality for the entire displayed mathcal J.

Since p∤|G|, these representation multiplicities translate to rank-one p-adic S-unit lattices after extending split coefficients. There is no p-primary torsion in the unit group at all, because F₀ is unramified at p whereas μ_p ramifies for p>13. Therefore each η_j has unit image of dimension at most1 in the elementary digit source of dimension2. The usual S-ray exact sequence gives a nonzero η_j local kernel in the ray class group. We may choose an irreducible quotient of that p-primary ray isotype modulo p (we do not assume its local kernel splits or that the quotient ramifies). For split p this gives one cyclic degree-p field per character. For inert p conjugate pairs yield rank-two elementary quotients over F_p; for the two rational characters the quotients are rank-one. Class field theory therefore gives a compositum M₀/F₀ with G-stable group
    W≈(F_p)^J
having exactly the indicated J split character dimensions, unramified outside p and split at S. They are jointly independent because each irreducible appears once, distinct modules, and simultaneous G-stable restriction projects onto every selected factor.

## 3. Minimal local rank bounds and small-base unramified transfer

At split p, if p≡1 mod12 then A splits locally by the actual sixth-root condition, so all η_j restrict to the same decomposition character χ_T at each of the two CM places. Its local digit occurrence is one-dimensional; hence every relative inertia image projected into W has dimension at most1. Its nonzero local lines across G-conjugate primes above one CM place have orbit size at most6 (common K sign does not change a line, and A character ratios have order dividing6). Thus at most twelve lines across both places.

If p≡7 mod12 then local A Frobenius has order2, and the restrictions separate into at most two parity groups of j. Within a parity group they all coincide and the local digit supports that restricted character with multiplicity one; thus each parity contributes at most a line. Its orbit size per CM place is at most3, as ratios are even powers of u. In the even n, r=0 case, mathcal J contains only even j, so the local rank bound is still1. In all other split p≡7 cases the bound is2. Inert p occurs only for odd n (if n even then −3 is a square modp, forcing split CM); D over C is trivial and the local digit dimension is two. Hence in inert p the relative inertia rank is at most2, with at most six conjugate subspaces across the unique CM place, since the K sign is common to all characters.

Define d=1 for split p≡1 mod12 or for split p≡7 with even n,r=0, and d=2 otherwise. There is a surjection f:W→(F_p)^d that is injective on every relative inertia subgroup. In the rank-one case choose a nonzero functional avoiding the at most twelve annihilator hyperplanes of the nonzero local lines; their union cannot exhaust the dual because p>13. In split rank-two case choose one functional per parity subspace, each avoiding the at most six local line-annihilators, and take the direct sum. In inert rank-two case choose successive independent functionals, first nonzero on each of the at most six nonzero local subspaces, second nonzero on their remaining at-most-one-dimensional intersections with the first kernel. The same union bound works. In all cases the map is onto, and no claim is made that the local upper rank bound d must be attained.

Put F=M₀^ker f. As in the reciprocal class transfer theorem, intersection of the kernel with each inertia is zero. Thus M₀/F is everywhere unramified, split S, giving the unconditional actual singleton constraint
    [F:Q]=24 p^d,   Cl_S(F)(p) surjects onto (Z/p)^(J−d).
In particular odd n gives rank5 over degree 24p when split p≡1 mod12, rank4 over degree 24p² when split p≡7 or inert. Even n with r=1,2 gives rank3 over 24p (split≡1) or rank2 over 24p² (split≡7). Even n with r=0 gives rank1 over 24p in either split congruence. The ordinary class group has the same quotient. This construction uses no cyclotomic factor in the base, and the ray modulus is simply p-place exponent2.

## 4. Scope and combination

As in the determinant ray-bank theorem, the singleton condition can be weakened: it suffices that for every other even-depth owner q≠p (q|z, q∤T) the actual Frobenius restriction of each selected η_j to its decomposition subgroup in F₀/C is nontrivial. Unlike determinant-twisted characters, this condition need not follow from a simple size bound on q, so we state it directly rather than falsely claiming the earlier q^(6 f) criterion. All odd-depth owners belong to T and are automatically harmless.

The p-extensions just constructed can also be pulled back to the larger L_det or full reciprocal L, because those base extensions have degree prime to p. They supply the t=0 character subset disjoint from the previous determinant-power chars with 1≤t≤p−2 and from the actual reciprocal point chars. Local inertia dimensions and projection arguments therefore combine directly if desired, though the main point of this note is the fixed-degree base and the low ray modulus. These are lower bounds on actual class groups of smaller—but still p-dependent—fields, not an exclusion of generic singleton prime-square owners and not fixed-shift squarefree infinitude.
