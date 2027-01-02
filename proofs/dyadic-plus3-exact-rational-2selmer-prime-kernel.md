# Exact rational 2-Selmer ranks at prime parity kernels in the actual +3 family

2 January 2027. Structural cofactor theorem, not a general singleton exclusion. Unlike earlier relative class genus / halfpoint degree theorems, this computes the rational elliptic 2-Selmer group and in several sectors the exact rational Mordell–Weil rank and absence of 2-primary Tate–Shafarevich group. No assumption that the original positive row has only one erased owner; the prime parity kernel may coexist with any number of square contacts.

## 1. Setup and fixed fields

Write n=3k+r, r=0,1,2, k≥3, and the genuine row 2^n+3=Tz², T>0 squarefree. Then T≡3 mod8, z odd, Tz coprime3, T>1. Define
  B=3·2^(2r), X=2^(k+r), β=∛B,
  F=Q(β), E_T : y²=x³+B T³.
The rational point Q=(T X, 2^r T² z) has y²=T³(X³+B). Its cubic 2-descent field is the fixed F, a complex cubic with one real place. We use the previously checked repository proof [relative genus and halving rank note](dyadic-plus3-relative-genus-exact-halving-rank.md), Section 1 for the exact class number h(F)=1, the complete unit group modulo squares, and its indicated nontrivial positive unit class ε_r:
  r=0: b=∛3=β, ε_0=b²−2.
  r=1: b=∛12=β, c=b²/2, c³=18, ε_1=1−3c+c².
  r=2: b=∛6=β/2, ε_2=1−6b+3b².
In every case ε_r has norm +1. Together with −1 these form a basis of units modulo squares. The 2-adic local structure in the same proof is: for r=0 one unramified degree-one and one unramified degree-two branch; for r=1 and 2 the unique totally ramified cubic completion, uniformizer c and b respectively, normalized valuation v(2)=3. At 3 the completion is totally ramified cubic in every case. The cubic is irreducible, so E_T(Q)[2]=0.

We use standard 2-descent: its global cohomology is identified with the norm-square kernel of F×/F×²→Q×/Q×², with local product-of-fields analogues. The Kummer map is (x,y)↦x+Tβ away from 2-torsion and O; the local versions extend continuously. An element lies in Sel_2(E_T) iff its restriction at every place is in the local Kummer image. Reference: Barrera Salazar, Pacetti and Tornaría, On 2-Selmer groups and quadratic twists of elliptic curves, Math. Res. Lett. 28 (2021), §1 (starting with the 2-torsion permutation-module exact sequence), https://www.intlpress.com/site/pub/files/_fulltext/journals/mrl/2021/0028/0006/MRL-2021-0028-0006-a001.pdf. At odd good-reduction places these local Kummer images are exactly unramified classes; as F is unramified there, this means even valuations in every factor of the local algebra. At infinity a norm-square element is positive at the sole real embedding, and the local cohomology kernel is trivial.

## 2. Exact local groups at odd primes dividing T

Every q|T splits F with at least one degree-one prime, since q|X³+B and q>3. It has factorization type (1,2) for q≡2 mod3 and (1,1,1) for q≡1 mod3. Write s_q=2 or 3 accordingly, and let θ_i denote the roots of −B in the respective unramified local factors (θ_i=−β_i). In the degree-two factor either conjugate root may be used.

At q|T, the local Kummer image is mapped injectively, by the vector of valuation parities, to
  V_q={v∈F_2^(s_q): ∑_i f_i v_i=0},
where f_i are the residue degrees. Moreover this map is onto, and its nonzero classes admit a simple explicit unit test.

Proof: put t=B T³, v_q(t)=3. A point with v_q(x)≤0 has x³ dominating t; since 1+t/x³ is a principal unit at odd q, x is a square in Q_q, and x−Tθ_i is a square in every factor. If v_q(x)>1, v_q(x³+t)=3 is odd, impossible. If v_q(x)=1, write x=T u, u∈Z_q×. Necessarily v_q(u³+B) is odd positive, so u reduces to a degree-one root θ_j; for i≠j the class x−Tθ_i has valuation1, with normalized unit residue
  (T/q)(θ_j−θ_i) in the residue field of factor i.                 (A)
At selected branch j the valuation is even. Conversely pick u in the chosen root class modulo q so v_q(u³+B)=1 and choose its next digit so T³(u³+B)/q⁴ is a square unit. This is possible by the nonzero derivative at θ_j and arbitrary next digit. Then a local point exists and gives this parity vector. The cases of the identity and exact rational 2-torsion give the same classification by continuity (affine points away from torsion are dense in their local coset, using the open formal subgroup of doubles). The nonzero parity vectors are exactly 1 at all i≠j, 0 at a degree-one j: one in type (1,2), three in split type. Their set with zero equals V_q. Since a class of zero valuations must be zero by the classification, the map is injective. For a fixed nonzero vector the local image thus consists of its unique class; condition (A), matching the unit signs in all unselected factors, suffices because the norm-square condition then determines the squareclass of the selected degree-one factor. For zero vector all local components must be squares.

At 3, the local norm-square kernel itself is zero: the single degree-three totally ramified completion has residue characteristic odd, its squareclass group has dimension2, as does Q_3, and the norm is surjective since it acts as the identity on classes of rational scalars. Thus no extra local valuation or unit dimension at 3.

## 3. Exact dyadic local groups and the fixed unit test

All twists by T≡3 mod8 are locally isomorphic at 2 to the twist by 3: T/3 is a rational square in Q_2, and the local norm-square class under x scaling changes only by a rational square. We may compute on y²=x³+27B with Kummer x+3β. We use the standard local index |E(Q_2)/2E(Q_2)|=2|E(Q_2)[2]| (the formal open subgroup is one-dimensional over Z_2). This is dimension1 when r=1 or2 (the valuation v2(27B)=2 or4 is not divisible by3), and dimension2 when r=0 (there is one nonidentity rational 2-torsion because the cube map on Q_2× units is bijective).

**r=0.** The points with x=2 and x=4 exist over Q_2, since x³+81 is 1 mod8. Their Kummer classes A=2+3b, D=4+3b are units in both local factors. At the degree-one factor b_0³=3 we have b_0≡3 mod8; A and D have rational squareclasses 3 and5, independent in Q_2×/Q_2×². Hence these classes span the local Kummer image, which therefore has even valuations in every branch. But ε_0 is not in it. Its degree-one class is7 mod8, so the only potential combination is AD. At the degree-two factor the relation b²+b_0 b+b_0²=0 gives b²≡−3b−1 mod8. Thus ε_0≡5(b+1), AD≡7(b+1) mod8, and ε_0/(AD)≡3 mod8, since b+1 is a unit. The class of this ratio is the class of rational3, because any unit ≡1 mod8 is a square in the unramified quadratic completion (Hensel). Rational3 is not square there: Q_2(√3) is ramified, whereas that field is unramified. This excludes ε_0.

**r=1.** In F_2=Q_2(c), c³=18, b=c²/3, the model is y²=x³+324 and the Kummer class is x+c². The point x=5 exists since 449≡1 mod8; its class V=5+c² is nonsquare. Divide it by (1+c)²(1+c²)². The numerator of the difference from one is
  (5+c²)−(1+c)²(1+c²)²
  =4−2c−2c²−4c³−3c⁴−2c⁵−c⁶.
The pair −2c−3c⁴=−56c has depth10; the unique minimum among remaining terms is −2c², depth5. Thus this normalized ratio has depth exactly5, impossible for a square unit: for any unit written 1+d (residue field F_2), v((1+d)²−1)=2v(d) if v(d)<3, at least6 if v(d)=3, and 3+v(d)≥7 if v(d)>3. Therefore V spans the one-dimensional local Kummer image and has even valuation. The positive unit ε_1 has depth v(ε_1−1)=1, so neither ε_1 nor ε_1/V is a square unit; every square unit has depth at least2, and V≡1 modulo the square of the maximal ideal. Thus ε_1 is not in the local image.

**r=2.** In F_2=Q_2(b), b³=6, β=2b, the model is y²=x³+1296 and the Kummer class is x+6b. The point x=1 exists since 1297≡1 mod8. Divide W=1+6b by the square (1+b²)², yielding
  W/(1+b²)² −1=−2b²/(1+b²)²,
of exact depth5. As above this is nonsquare, so W spans the local Kummer line. On the other hand
  ε_2/(1+b)²−1=(2b²−8b)/(1+b)²
also has exact depth5. The quotient of these two normalized units is in U_6=1+𝔭^6, because the residue field is F_2 and both leading coefficients at depth5 are equal. It has square norm to Q_2 (norms of W and ε_2 and of the divided squares are squares). U_7 consists of squares by Hensel since 7>2v(2)=6, and U_6/U_7 has order2 generated by rational5 (5−1=4 has v=6). Its class cannot be the latter, since its norm would have rational squareclass 5³=5, nonsquare. Thus quotient is square, proving ε_2 generates the local Kummer line. Again every local image class has even valuation.

For a computational refinement in the ramified cubic cases, both local norm-square kernels have dimension2 (local squareclass dimensions 5 and3, with norm surjective). In r=1 the kernel is spanned by ε_1 and V, and in r=2 by ε_2 and 7(1+b) (the latter has norm 7⁴ and depth1). Thus the dyadic Kummer condition in both r=1,2 is exactly that a norm-square class, after removing its even uniformizer valuation, be represented by a unit congruent1 modulo 𝔭². This condition is intrinsic because unit squares are 1 mod 𝔭². In r=0 use the explicit span of A,D above.

## 4. Global Selmer bound, exact kernel, and a finite matrix criterion

Put d_T=∑_{q|T}(s_q−1)=ω(T)+ω_{q≡1 mod3}(T). Every Selmer class has even valuations away from T, including 2 and3, by §§1–3. At q|T it has parity in V_q. Since h(F)=1, the entire global norm-square subgroup with these allowed valuations is isomorphic as an F_2-vector space to F_2^(1+d_T). For each parity vector choose positive generators of the prime ideals with odd coordinates; their product has positive square rational norm because the residue-degree weighted parity sum is zero. All other choices with that parity differ modulo squares by a unit with positive norm, exactly the span of ε_r. This proves surjectivity onto the full valuation space and exact one-dimensional global kernel before local tests.

On Sel_2 itself the valuation map
  v : Sel_2(E_T) → ⊕_{q|T} V_q
has kernel of dimension κ_r(T), where
  κ_r(T)=0 for r=0 or1;
  κ_2(T)=1 iff ε_2 is a square residue at every prime of F above every q|T,
  κ_2(T)=0 otherwise.                                      (B)
Indeed r=0,1 fail at 2, and ε_2 passes at 2; at3 and infinity the local kernel is trivial, at any remaining good odd place a unit class is unramified, and at q|T a unit class belongs to the local image iff it is trivial by §2. At an odd place squareness of a unit is exactly its residue square test. This proves (B) in both directions and yields the global upper bound
  dim Sel_2(E_T) ≤ d_T+κ_r(T).                              (C)

One can compute the group exactly using a binary matrix with 1+d_T columns: choose a basis of each V_q and the global generators just described plus ε_r; for each column impose its local squareclass image modulo the local Kummer span at 2 and at each q|T. This is a linear map from a finite dimensional vector space over F_2, and the Selmer group is exactly its kernel, by the full local conditions above. At q the Kummer span has parity labels from §2 and normalized residue signs (A); for zero label all components square. At 2 use §3. There are no residual places or moving uncertain class group computations. In particular actual factorization supplies a distinguished nonzero parity vector at every q: the Kummer class of Q is T(X+β). The single selected root β=−X modulo q has v_q(X+β)=v_q(2^n+3) odd, by simple-root norm factorization, all other local factors units. Thus v(Q) has 0 at selected factor and 1 at every other one, precisely the nonzero vector of §2. This proves Q is nontorsion: E_T(Q)[2]=0, so odd-order torsion is divisible by 2 and has trivial Kummer class. It also gives an exact necessary test for any proposed actual cofactor and root-selection profile, without knowing the erased square part z. In r=0,1 at most one possible global class with this parity vector can be Selmer; r=2 permits two exactly in the case (B).

## 5. Exact prime parity-kernel ranks, and rank-one conclusions

The root number of E_T is determined solely by n mod6. Use Desjardins, Root number of twists of an elliptic curve, J. Théor. Nombres Bordeaux (2020), Lemma 3.11 and Theorem 4.6, https://jtnb.centre-mersenne.org/item/10.5802/jtnb.1112.pdf (sextic twist local formulas). Here t=B T³ is sixth-powerfree, t_(2)=3T³≡1 mod4, v2(t)=2r, so W_2=−1 for r=0,1 and +1 for r=2. At 3, v3(t)=1 and t_(3)=2^(2r)T³≡(−1)^n mod3, so W_3=−1 for even n and +1 for odd n. For q≥5 dividing T the valuation of t is3, with local sign (−1/q); their product is (−1/T)=−1. The real sign is −1. Thus W(E_T)=W_2 W_3. Explicitly,
  n mod6        0  1  2  3  4  5
  W(E_T)        +  −  −  −  +  +.
Use the unconditional p-parity theorem over Q for p=2 (T. and V. Dokchitser, On the Birch–Swinnerton-Dyer quotients modulo squares, Ann. Math. 172 (2010), §4.6 / Cor. 4.20, https://annals.math.princeton.edu/2010/172-1/p11). The Cassels pairing on the finite quotient of Sha[2^∞] by its divisible part is alternating and nondegenerate; hence the dimension of its 2-torsion is even, and dimension Sel_2 minus dimension E_T(Q)[2] has the same parity as the 2^∞-Selmer corank. Here there is no rational 2-torsion. Thus (−1)^(dim Sel_2)=W(E_T), with no finiteness assumption on Sha. Alternatively this is the classical rational 2-Selmer parity theorem of Monsky. We need this parity only to fill certain dimensions; the local matrix and kernel theorem are independent.

Now suppose T=q is prime. If n is odd, q≡2 mod3 and d_T=1; if n is even, q≡1 mod3 and d_T=2. The actual point gives positive Selmer dimension and a nonzero valuation vector; if κ=1 it and ε_2 are independent. Combining (C) with parity yields the complete classification:
  n mod6   0  1  2              3  4  5
  dimSel2  2  1  1+2κ_2(q)      1  2  2.                  (D)
In the last column κ_2(q) is automatically1, by dimension≥2 and (C), independently recovering the earlier genus-theoretic residue conclusion for that prime sector. In the n≡2 mod6 column, if κ=0 the upper bound is2 and parity odd, so dimension1; if κ=1 the actual nonzero vector and unit give dimension≥2, upper3 and odd parity, so dimension3.

In every dimension-one sector (n≡1,3 mod6 or n≡2 mod6 with κ=0), the rational rank is exactly1, and Sha(E_T)[2]=0 by the Kummer exact sequence, since the actual point is nontorsion. Then Sha(E_T)[2^∞]=0 as well: any nonzero element of finite 2-power order would give a nonzero element of order2. This conclusion is stronger than a rank bound or an analytic parity statement. The actual point generates E_T(Q) modulo 2E_T(Q); no assertion of full generator without the separately proven primitivity result. In dimension≥2 sectors, do not infer equality with rational rank or finiteness of Sha.

For arbitrary T the formula (C) sharpened by the explicit parity, and the exact matrix, remain valid. This is an actual cofactor restriction and rational elliptic rank theorem, but not a general isolated-square-owner contradiction: T may have more than one prime, and even in prime-T sectors no step forbids an erased p of depth2. In particular the actual point and the square part enter through the exact local parity labels, not an assumption of random prime residues. No priority claim.

## 6. Actual dyadic reciprocity removes the last ambiguity in the prime-kernel table

In fact κ_2(q)=1 for every genuine prime parity kernel T=q when n≡2 mod6. This does not follow just from the local Selmer rank bound. The literal power of two yields two exact quadratic residue identities, one in Q and one in the fixed Eisenstein field; both apply to an actual cofactor after all erased square factors disappear from the respective ideal symbols.

Write n=3k+2 with k even and k≥4. Put a=2^(k/2), u=2a², s=√−3, ω=(-1+s)/2, and N=2^n+3=(u³+6)/2. At the selected root of b³=6 modulo any q|N, b=−u. The value of ε_2 there is f=3u²+6u+1. Since u is divisible by8, f≡1 mod24. The integer polynomials obey
  3(u³+6) ≡ 11u+20 mod f,
  121f ≡1 mod 11u+20.
The first follows on subtracting (u−2)f, and the second by reducing 11u≡−20. Set g=(11u+20)/4, a positive odd integer; these congruences imply all required coprimality, as (f,3)=1 and (g,11)=1. In particular gcd(f,N)=1. Use Jacobi reciprocity, (2/f)=(3/f)=1 and f≡1 mod4:
  (f/N)=(N/f)=((u³+6)/f)=((11u+20)/f)
       =(g/f)=(f/g)=1.
For the final equality f is the inverse square of 11 modulo g. This proves the first exact identity for every such n, and if N=qz², that selected residue sign at the prime q is +1.

For the other two roots use E=Q(ω), whose sole prime over2 is unramified quadratic. Quadratic symbols (A/B) below are the multiplicative quadratic character of the ideal (B), for odd coprime A,B in O_E; a prime ideal contributes the usual quadratic character of its finite residue field. Define integral Eisenstein elements
  G=2a³+s,
  F=12ω²a⁴+12ωa²+1,
  R=12ωa²−6sω²a+1,
  L=−20ω²a+11s.
Here N_E/Q(G)=4a⁶+3=N, and F is the value of ε_2 at b=−uω. Exact polynomial congruences in O_E give
  F≡R mod G,
  12G≡L mod R,
  100R≡1 mod L.                                            (E)
For verification: reducing a³=−s/2 modulo G gives F≡R, with no denominator in the actual difference. Reducing a²=(sω/2)a−ω²/12 modulo R yields a³=−(5/6)ω²a−s/24 and then 12G≡L. Reducing a=(11sω)/20 modulo L yields R=1/100. These calculations are identities after clearing their displayed denominators; in fact each difference F−R,12G−L,100R−1 is an integral polynomial multiple of G,R,L respectively (direct division or multiplication checks).
All four are units at 2 and 3; L is a unit at 5. In particular R≡1 mod8, hence square in E_2. The ideal pairs (R,G) and (R,L) are coprime: at a common prime away 2,3,5 the congruences (E) force 1≡0, whereas at the exceptional primes use the unit observations. For (R,L), the third congruence proves coprimality without further conditions. Also 12 is coprime to R and 100 to L. Thus all following symbols are defined. By the global Hilbert symbol product formula for coprime odd elements, reciprocity introduces only the dyadic Hilbert symbol (no real places, and all other places either units or accounted for in the residue characters). This correction is trivial whenever one element is R, because R is dyadically a square. Hence
  (F/G)=(R/G)=(G/R)=(L/R)(12/R)^(-1)=(L/R)=(R/L)=1.
Here (12/R)=(-1/R)=1 since 12=−(2s)² and N_E/Q(R)≡1 mod4; the quadratic character of −1 for an odd ideal depends on its absolute norm modulo4. The final equality follows from 100R≡1 mod L and 100 being a square unit there. This verifies the second exact identity.

Each rational prime of N splits in E (because N is the norm of G and G−barG=2s is coprime to every such prime). Precisely one oriented prime over each divides (G) with the full rational valuation in N. If N=qz² and q is prime, only the oriented prime over q is odd in (G); therefore the ideal symbol (F/G)=1 is exactly the quadratic character at that prime, and reduction of ω picks a primitive cube root of unity in F_q. This proves the ε_2 residue at b=−uω is a square. The first rational identity gave the sign at b=−u. Since the product of ε_2 at all three roots is its rational norm +1, the remaining sign at b=−uω² is also +1. Those are the three degree-one primes of F=Q∛6 above q. This establishes κ_2(q)=1.

Combining §5 with this literal reciprocity calculation removes every case distinction from the prime parity-kernel table:
  n mod6     0  1  2  3  4  5
  dim Sel_2  2  1  3  1  2  2.
In particular n≡2 always has two distinct extra independent 2-Selmer directions beyond the actual point (the fixed unit is one). Exact rank-one and Sha[2^∞]=0 follow in both n≡1,3 sectors. The two quadratic-symbol identities in this section hold for arbitrary T as weighted products over its exact odd-valuation primes (the residue-degree-two treatment over F outside prime kernel is not claimed here); they do not show every individual ε_2 sign is square when T has multiple factors.

Scope: this is a genuine use of the literal n, not merely a near-dyadic norm model. It removes the last local-residue uncertainty for prime-kernel Selmer rank, but the exact rank remains compatible with a repeated p in the erased square part. No unrestricted owner exclusion.

Exact quotients in (E), useful for immediate integral checking: F−R=6ω²a G; 12G−L=(2ω²a+s)R; 100R−1=(−60ω²a−3s)L. These also avoid any apparent concerns about clearing denominators.

For clarity, arbitrary-T corollary of both identities (n≡2 mod6): every q|T splits into three degree-one primes of F. Label the three signs by b=-u, -uω_q, -uω_q², with ω_q selected via the unique oriented prime over q in E dividing G. Their individual row products equal +1 by N_F/Q ε_2=1. Their first and second column products over q|T are +1 respectively by the rational and Eisenstein identities, after deleting all even valuations; the third column product is then +1 as well. Thus if any q|T has a nonsquare ε_2 residue, at least one other actual cofactor prime has a nonsquare residue in the same column. When T has exactly two prime factors their full sign triples agree. This forbids a lone nontrivial ε_2 sign profile in the actual cofactor; it does not itself force or rule out repeated primes in z.

## 7. The parallel even r=1 residue theorem

The literal dyadic reciprocity has a sibling for n≡4 mod6 (r=1). It yields a new unit-residue conclusion in the fully split prime cofactor sector, despite the rational Selmer rank already being two. Write n=6h+4, a=2^h, h≥2, w=2a², N=2^n+3=2w³+3. Here β=b=∛12, c=b²/2, ε_1=1−3c+c²; the selected root b=−4a²=−2w modulo each prime of N gives c=2w², hence the value f=1−6w²+4w⁴. Put g=6w²+6w−1. We have f≡−g mod N and g≡7 mod8, g≡11 mod12. Also
  3N≡7w+8 mod g.
Set H=(7w+8)/8=7·2^(2h−2)+1, odd and ≡1 mod4. Then 49g≡−1 mod H, since substituting 7w≡−8 into 49g gives 6·64−6·56−49=−1. All relevant coprimalities follow (including gcd(H,7)=1, gcd(g,3)=1). In particular f and N are coprime. Since N≡3 mod4 and g≡3 mod4, Jacobi reciprocity gives
  (f/N)=(−g/N)=(N/g)=((7w+8)/g)=(H/g)=(g/H)=1.
We used (−1/N)=−1, the reciprocity sign −1 between g,N, (3/g)=1, (2/g)=1, and finally (−1/H)=1. Thus the selected sign is square at all prime parity kernels T=q.

For the second root b=−4a²ω, with E,ω,s as before, c=8a⁴ω². Define
  G=4a³+s,
  F=1−24a⁴ω²+64a⁸ω,
  R=1+6sω²a−12ωa²,
  L=−16ω²a+7s.
Now N_E/Q G=N and F is the other ε_1 evaluation. The exact integral identities are
  F−R=[−6ω²a+4ω a²(4a³−s)]G,
  6G−L=(−2ω²a−s)R,
  64R−1=(48ω²a−3s)L.
All four elements are units at 2 and3, R≡1 mod8, and these identities prove the necessary ideal coprimalities (any common odd prime of R,G would divide L and then 1; similarly R,L; 6 coprime R and 64 coprime L). As in §6 R is square dyadically, so quadratic reciprocity over E gives
  (F/G)=(R/G)=(G/R)=(L/R)(6/R)^(-1)=(R/L)=1.
Here 6=−2s² and (−2/R)=1 because N_E/Q R≡1 mod8; the finite-field quadratic sign of a rational integer −2 at an odd prime ideal agrees with the rational Jacobi symbol at its residue-field cardinality, hence their product is determined by the norm of R modulo8. The final symbol is1 by 64R≡1 mod L.
If N=qz², the oriented q-prime in E is the only odd factor of (G). Thus this second ε_1 residue is square at q, the first one is square by the rational calculation, and the third sign is square by N_F/Q ε_1=1. Therefore in every even r=1 prime parity-kernel sector the positive unit is a square at all three primes above q, a new extension of the earlier relative-genus theorem (which only forced this for T prime≡2 mod3). For arbitrary T the same two column products and norm relation give even numbers of nonsquare residues per oriented column just as in §6. This exact color compatibility is independent of any repeated-owner assumption, and does not imply a generic exclusion.

## 8. The r=0 residue theorem in both parities

The positive unit ε_0=b²−2 also has square residues at every place above an actual prime T=q, including the r=0 sectors where the earlier relative-genus theorem made no such odd-prime assertion. First take any n=3k, X=2^k, k≥3, N=X³+3. At the selected b=−X, ε_0=f=X²−2=2g with g=X²/2−1 positive, odd and congruent7 mod8. Put H=2X+3≡3 mod8. We have N≡H mod g and 8g≡1 mod H (reduce 2X≡−3). In particular all needed symbols are coprime. Reciprocity gives
  (f/N)=(2/N)(g/N)=−(g/N)=(N/g)=(H/g)
       =−(g/H)=−(8/H)=1.
Thus the selected sign is square if N=qz², in either parity. For odd n, q≡2 mod3 so there is only one other degree-two place. Its unit residue norm to F_q equals the inverse of the degree-one value since the rational norm of ε_0 is1. A unit in F_(q²) is a square iff its norm to F_q is a square. Hence both signs are square.

For even n=6h take a=2^h with h≥4 (the finitely smaller exponents can be checked separately; the main setup k≥3 included only h=2,3 here, but no claim is needed for such small n unless explicitly checked). Over E=Q(ω) define
  G=a³+s, F=a⁴ω²−2, R=−sω² a/2−1.
The norm of G is N, and F is ε_0 at the root b=−a²ω. The exact identities
  F−2R=ω² a G,
  3s G+1=2R(t²−2t+4),  t=sω² a
hold; for the second, t³=−3s a³ and 3sG+1=3s a³−8=−(t³+8). G and R are odd, coprime, and units at 3 (R≡−1 modulo s, G≡a³ modulo s); coprimality follows from the second identity. Also R≡−1 mod8 and G≡s mod8. In E_2 their squareclasses are thus −1 and s respectively. The dyadic Hilbert symbol (−1,s)_(E_2)=(-1,N_E2/Q2(s))_2=(-1,3)_2=−1 by the local norm projection formula and rational odd-unit Hilbert symbol. Hence for the ideal quadratic symbols,
  (F/G)=(2/G)(R/G)=(-1)·(-1)(G/R)=(G/R).
We used (2/G)=(2/N)=−1 and quadratic reciprocity with sole correction the dyadic symbol; R,G odd coprime, no real places. Since 3sG≡−1 mod R and Norm R≡1 mod8, one has
  (G/R)=(-1/R)(3/R)(s/R)=(s/R),
because 3=−s². The odd ideal pairs (s),(R) are coprime, and reciprocity gives
  (s/R)=(R/s)·(s,R)_(E_2)=(-1)·(-1)=1,
the residue field at s being F_3 and R≡−1 there. Thus (F/G)=1 as desired. When N=qz² only the oriented prime over q is odd in (G); consequently the ε_0 sign at b=−a²ω is square, and the third sign is square by norm1. The same weighted column product corollary holds for arbitrary T in this even r=0 sector.

The even r=0 proof uses h≥4 for a/2 divisible by 8; h=2,3 can be treated by finite actual factorization. At n=12, N=4099 (prime, trial division to64 verifies), and n=18, N=262147= qz² may be checked directly if prime T: use modular roots and ε_0 evaluation. No unrestricted conclusion on erased owners, and the exact odd residue result does not alter the dyadic obstruction to ε_0 as a Selmer class from §3.

Finite checks for the small even r=0 rows: n=12 gives N=T=q=4099, roots of b³=3 modulo q are 520,3595,4083; n=18 gives N=T=q=262147, roots 16416,245795,262083. Trial division through floor√q verified primality and binary modular exponentiation of b²−2 to (q−1)/2 yielded 1 for each displayed root. (The smaller n=6 likewise has q=67 and roots18,53,63 all signs +, outside k≥3 setup.) The small even r=1 row n=10 is N=1027=13·79 squarefree, not a prime parity kernel. Thus the combined odd/even statements in §§6–8 cover every actual prime parity kernel with k≥3: the positive unit ε_r is square residue at every prime above T. For r=1,2 the odd n result came from the earlier relative genus theorem (or §5 parity for r=2); the new exact symbol arguments give the even cases and both r=0 parities.

### Relative class group corollary

By the previously checked ambiguous-class rank formulas in proofs/dyadic-plus3-relative-genus-exact-halving-rank.md §2, the all-square positive unit theorem above implies for every actual prime parity kernel q, in all r, rank_2 Cl(F(√q))=s_q−1, exactly one for odd n and exactly two for even n. This resolves the earlier κ ambiguity in the fully split even r=1,2 genus formula. Moreover in the even sector q≡19 mod24 (q≡1 mod3 and q≡3 mod8), the earlier unramified halving character H=F(√q,√(X+β)) over K=F(√q) is nontrivial on the ramified prime above the selected β=−X residue at q: after dividing X+β by the local square qz², its residue squareclass is 2^(2r)/(3X²), hence its character is (3/q)=−1. This computation uses precisely the derivative norm identity from prior §4 and works at degree one. The ramified prime class has order at most two because its square is the extension of a principal F-prime. Its nontrivial halving character proves it is not in 2 Cl(K). Thus the rank-two 2-primary class group has a direct cyclic factor of exact order2: Cl(K)_2≅C_2×C_(2^a) for some a≥1. In particular the 4-rank is at most one. This is an exact consequence of the new unit-residue result, not an assertion a=1 or a generic exclusion of erased p.
