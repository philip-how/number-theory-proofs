# Exact anticyclotomic source-depth relation in the actual shifted-number cofactor field

*AI-assisted research note, 1 January 2027; separately checked in two AI proof passes.* This is a direct statement about the *actual* cofactor field, rather than the canonical mixed field or an owner-dependent auxiliary twist. It gives a small source-prime witness and an exact single-source result for negative dyadic rows. It does not exclude arbitrary exterior square owners.

Let F=n!/c for a fixed positive integer c and n sufficiently large, or F=2^n with n>=3. Suppose S=F+s=B²D>0, s=±1, D>1 positive squarefree, B≥1. In the factorial case require p>n; in the dyadic case require an odd actual owner p>n (the general identity below does not require p>n). Let h=v_p(S)≥1, t=floor(h/2), δ=h−2t∈{0,1}. Assume p≥5. Put d=sD, K=Q(√d), and α=(1+B√d)/2. In the minus case d=−D<0. Since F≡0 mod8, d≡1 mod8 and B is odd. Thus α is integral in the maximal order O_K, with trace 1 and norm −sF/4. In the factorial case D is n-rough (and d≠−1,−3 for large n); in the dyadic case D≡7 mod8 for s=−1, so likewise the imaginary field has only scalar global units ±1. D=1 is a separate perfect-square row, not claimed excluded except that F−1 cannot be a square for F divisible by8.

## 1. Exact local principal anti-depth

At p, v_p(B)=t and v_p(√d)=δ/2. Denote the quadratic conjugation by bar. Normalize all local valuations by v_p(p)=1. For a p-unit x in the quadratic local algebra define 
    L_p(x) = log_p((x/bar x)^(p²−1)) / (2(p²−1)√d) .
The exponent p²−1 kills prime-to-p residue torsion, including in the split and ramified cases. The logarithm is well-defined on the resulting principal units because p≥5 and minimal positive valuation ≥1/2>1/(p−1). It is additive under multiplication; conjugate interchange negates numerator and √d simultaneously. Its values lie in Q_p, by anti-invariance of the logarithm, and in Z_p by the local integral basis {1,√d} at odd p. In the unramified case its image on local units is p Z_p; in the ramified case it is Z_p. Indeed division by √d subtracts δ/2 from the valuation of the trace-zero logarithm. Every such value is obtained from exp(z√d) for z in the appropriate lattice; the factor 2 in the definition exactly cancels the conjugate difference.

Now α/barα=(1+B√d)/(1−B√d), and the convergent expansion yields
    L_p(α) = B + B³d/3 + B⁵d²/5 + ... .
For h≥1, every i≥1 later term has valuation relative to B at least ih−v_p(2i+1)>0 (v_p(2i+1)<i for p≥5). Hence v_p(L_p(α))=t exactly and L_p(α)/B≡1 mod p. This works also in the ramified odd-depth case.

For conductor p^a, a≥1, the p-primary part of the local scalar-unit quotient (O_K/p^a O_K)^×/(Z/p^a Z)^× identifies under L_p with
    p^b Z_p / p^a Z_p ,  b=1−δ .
To check the kernel, the logarithm of a local principal unit is integral and its trace-zero coefficient is divisible by p^a exactly when it is scalar modulo p^a. More explicitly, remove prime-to-p residue torsion by prime-to-p exponent p²−1, then use log/exp on the anti component and note that any scalar principal-unit part is killed by the quotient. In split and inert cases the prime-to-p scalar quotient has order p−χ_d(p); in the ramified case it is trivial. Thus the asserted local p group is cyclic. In particular α's local p class has exact order p^max(0,a−t).

In the imaginary minus case global units are rational scalars, so the order-class exact sequence identifies this entire local p-primary quotient with the kernel of Pic(Z+p^a O_K)_(p)→Cl(O_K)_(p). In the real plus case let ε be a fundamental unit of O_K, and u=v_p(L_p(ε)). It is finite: local vanishing of log after torsion removal implies ε/barε root of unity in a local embedding, hence algebraically root of unity, impossible for a real fundamental unit. Then u≥b. The global unit image kills precisely the subgroup corresponding to p^u Z_p modulo p^a, giving α's exact p-primary order 
    p^max(0,min(a,u)−t).
For the imaginary case one can use u=∞. Here and below a principal local-to-class map may invert all signs according to Artin convention; exact orders and witnessed nonvanishings do not depend on that convention.

## 2. Factorial source-prime relation, arbitrary actual owner height

Because α+barα=1, their integral ideals are coprime. For every rational ℓ|F/4 there is a unique oriented prime P_ℓ of K above ℓ dividing α; ℓ is split (a ramified/inert prime would divide both α and barα), and Norm P_ℓ=ℓ. This includes ℓ=2 since d≡1 mod8. The exact principal factorization is
    (α)=∏_(ℓ|F/4) P_ℓ^w_ℓ,  w_ℓ=v_ℓ(F/4).
All these ideals are coprime to p. In the factorial case primes ℓ≤n, and 0<w_ℓ<n<p for all such ℓ, using Legendre formula. Contracting to R_a=Z+p^a O_K preserves their invertibility, multiplication and norms. In the p-primary part of the finite order class group the exact relation is consequently
    Σ w_ℓ [P_ℓ]_(p) = [αO_K ∩ R_a]_(p).
The right side has exact order p^max(0,min(a,u)−t) by §1. Therefore if min(a,u)>t, some actual source ℓ≤n has class p-order at least p^(min(a,u)−t); if every other term has strictly smaller order than the largest term, the largest term's exact order is the displayed RHS order. This is an actual source witness, not a hypothetical opposite-row source. In the minus case the witness exists at every a>t without any class-number condition; by finiteness of the original source set, some ℓ has unbounded p-primary order as a grows.

There is a more precise first-digit version when p∤h_K=|Cl(O_K)|. Let m_ℓ be ordinary ideal class order of P_ℓ and choose a generator γ_ℓ of P_ℓ^(m_ℓ); these generators are p-units. Put θ_ℓ=L_p(γ_ℓ)/m_ℓ∈p^b Z_p. In the minus case the definition does not depend on choice of generator, since units ±1. In the plus case it is well-defined modulo p^u Z_p since m_ℓ is a p-unit. Raising the factorization to an ordinary group exponent H prime to p gives
    ∏ γ_ℓ^(w_ℓ H/m_ℓ) = α^H × (global unit).
Taking normalized anti logarithms and dividing by H yields
    Σ w_ℓ θ_ℓ = L_p(α)  (minus sign)
    Σ w_ℓ θ_ℓ ≡ L_p(α) mod p^u  (plus sign).
The RHS valuation is exactly t. Hence if t=b in the minus case, or t=b<u in the plus case, at least one actual source ℓ≤n has v_p(θ_ℓ)=b, i.e. a nonzero first available anti digit. In particular this holds at every even exact depth-two minus contact (b=t=1). More generally if u>t and the least valuation among θ_ℓ is smaller than t, at least two source terms attain that least valuation, since all w_ℓ are p-units. Otherwise some source has exact depth t. This is the elementary noncancellation criterion for the actual weighted relation.

When p∤h_K, the entire p-primary Pic(R_a) is its local cyclic kernel, so a source with v_p(θ_ℓ)=b generates it for every a>b. At depth two minus, there is therefore one actual small prime ℓ≤n whose oriented prime is inert in every finite layer of the corresponding anticyclotomic pro-p ring class tower. This holds unconditionally in the high-owner corridor
    p^(t+1) > C sqrt(F+1) log(2F+2)
for a sufficiently large absolute C. Indeed D≤(F+1)/p^(2t), |disc K|≤4D, and the elementary class-number upper bound h_K≪√|disc K| log(2|disc K|) (Dirichlet formula and bounded-below real regulator in the real case) gives p>h_K. In particular true depth-two owners p>F^(1/4+ε) satisfy this hypothesis for large F.

## 3. Exact dyadic single-source order, no p-class-number assumption

Let F=2^n. The source factorization consists of just one oriented prime P_2 over2:
    (α)=P_2^(n−2).
Thus its ordinary class order divides n−2. At actual exterior p>n, multiplication by n−2 is an automorphism on every p-primary order class group, and the p-component of [P_2] lies in the local kernel (its ordinary p-component is zero). Therefore at *every* conductor p^a its exact p-order is
    ord_p([P_2]) = p^max(0,min(a,u)−t),
without any assumption on the ordinary class number of K. In particular in the actual negative dyadic cofactor field K=Q(√−sf(2^n−1)) at every exact depth-two exterior owner, [P_2]_(p) generates the entire relative local p kernel for every a≥2. This exact generation persists even if p divides the ordinary class number: over the maximal unramified p-class extension the dyadic prime has full Frobenius order in the p-primary relative ring-class layers. At arbitrary depth, its exact index inside the local p kernel in the minus case is p^(t−b) as soon as a≥t. This is a single ACTUAL source prime with an exact all-depth arithmetic marker.

If p divides n−2 (outside the exterior range), the equality (n−2)[P_2]=[α] still determines the p-order whenever the RHS has nontrivial p-order: then ord_p([P_2])=p^(max(0,min(a,u)−t)+v_p(n−2)). No conclusion on the order beyond ≤p^v_p(n−2) is forced if the RHS p-order is trivial.

## Scope/overlap

Prior `factorial-canonical-ringclass-depth-and-genus.md` concerns real K=Q√(sf(F) sf(F+s)), with principal relations of ramified ideals and fundamental-unit index. Prior `factorial-anti-invariant-owner-twist-ring-order.md` concerns imaginary Q√−sf(F) and a separate owner-dependent twist, conductor at source factorial primes. Prior `factorial-minus-singleton-norm-code.md` uses the same imaginary cofactor field and oriented factorial factorization, but its genus code concerns alternative norm representations, not this actual-owner p-primary anticyclotomic source relation. Existing dyadic adjacent positive companion transfers use different fields/signs. The present identity arises directly from the actual square-root coefficient B and distinguishes actual h by exact anti coordinate depth; it does not imply a square owner cannot occur. Even in the strongest depth-two single-source case, anticyclotomic ring-class tower growth with conductor is permitted; no ordinary class contradiction follows.