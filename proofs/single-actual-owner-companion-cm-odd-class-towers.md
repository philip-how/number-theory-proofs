# Effective same-exponent companion CM fields give infinite odd class towers from a single actual prime owner

2 January 2027. AI-assisted partial proof. Scope: one actual prime of any fixed odd shifted dyadic value, not an invented prime bank. No implication of squarefree scarcity. The new feature is an effective growing family of independent fixed-shift companions, with all their quadratic characters split at the SAME actual prime, combined with CM anti-inertia and a degree-small natural pure-radical base. This reaches the moving native odd prime rank of a single homogeneous ±1 owner and works at exact depth two without requiring a many-owner progression. It also works at ordinary depth one. Prior notes on pure radical tame transfer and all-row 2-class towers do not furnish this effective one-owner odd-rank amplification; prior paired powered source note uses changed exponents and actual primitive factor banks.

## 1. Effective independence of an explicit companion menu

Fix any odd integer c, positive or negative. Choose a single positive integer J large enough that the following positive shifts all exceed zero. For i≥1 define
    b_i=2^(J+i) if c≠1 mod8 (J≥2);
    b_i=2·3^(J+i) if c≡1 mod8.
    c_i=c+b_i².
Then the c_i are positive, odd, distinct, and all equal to the same s≠1 mod8. Indeed in the first case b_i²≡0 mod8 and s=c mod8; in the second b_i²≡4 mod8 and s=5. Also fix a power of two b_0 with c_0=c−b_0²<0. Thus c_0 is nonzero negative odd and distinct from all c_i.

For x=2^n, n≥3 and x>−c_0, put A_i=x+c_i=D_i z_i² with D_i positive odd squarefree, for 0≤i≤k. Define C=max(2,c_1,...,c_k). For every
    x > 1+(k+2)(12C)^(k+2),                     (1)
the k classes D_1,...,D_k in Q*/Q*² are independent. Since log₂ C=O_c(k+1), condition (1) follows from n≥A_c(k+1)² for a sufficiently large effective constant A_c. The constant is independent of n,k,p and the exponent depth.

Proof. For a nonempty subset S, the product P(x)=∏_{i∈S}(x+c_i) has squareclass ∏D_i. If |S| odd, it is congruent to s mod8 and cannot be a square. If |S|=2d even, write H(u)=∏(1+c_i u)^(1/2)=Σ a_j u^j with branches 1 at u=0. On |u|=1/(2C), |H(u)|≤(3/2)^d, so Cauchy's coefficient estimate yields |a_j|≤(3/2)^d(2C)^j. The coefficient a_j has denominator dividing 4^j, from the binomial expansion of each factor: for t≥1, binom(1/2,t)=(-1)^(t−1) Catalan_(t−1)/2^(2t−1), and coefficients in each product at total degree j multiply denominators dividing 4^j.

Put Q(X)=Σ_{j=0}^d a_j X^(d−j), with denominator dividing B=4^d. Its value at integer x lies in (1/B)Z. At real x≥4C the positive sqrt P(x)=x^d H(1/x) has
   |sqrt P(x)−Q(x)|≤2(3/2)^d(2C)^(d+1)/x
                    =4C(3C)^d/x.
Multiplying by B gives ≤4C(12C)^d/x<1 by (1). Also this difference is NOT zero. Since P(X) has distinct simple roots −c_i, it is not a square polynomial, so R(X)=B²(P(X)−Q(X)²) is a nonzero integer polynomial. Coefficients of Q have absolute value ≤(3C)^d, those of Q² ≤(d+1)(3C)^(2d), and those of P ≤(1+C)^(2d). Consequently coefficients of R have absolute value ≤(d+2)(12C)^(2d). The elementary polynomial root bound gives each complex root modulus ≤1+(d+2)(12C)^(2d) (nonzero constant R has no roots), which is strictly below x by (1). Thus sqrt P(x) is strictly between Q(x) and an adjacent point of its (1/B)-grid, and cannot be an integer. This proves independence uniformly for all subsets.

The negative class −D_0 is independent of the k positive classes by sign at the real place. Therefore
    L=Q(sqrt(D_1),...,sqrt(D_k),sqrt(−D_0))
has exact degree 2^(k+1), is multiquadratic and CM, and its complex conjugation τ swaps the two embeddings over each real embedding of its maximal real subfield. All generators come from the k+1 specified same-exponent fixed-shift actual integers, with shifts taken from one explicit infinite menu independent of n and the marked p.

For every odd prime ℓ≥5, μ_ℓ is not contained in L: Gal(Q(ζ_ℓ)/Q) is cyclic of order ℓ−1≥4 and cannot be a quotient of an elementary abelian 2-group. For ℓ=3 and fixed k, we can additionally guarantee μ_3⊄L for all sufficiently large n. Indeed −3 could lie in the span only as (−D_0)∏_{i∈S}D_i, so 3∏_{i∈S∪{0}}(x+c_i) would be a square. For each fixed subset, the affine smooth curve Y²=3∏(X+c_i), XZ=1 has at least three missing geometric points in its smooth projective model (two over X=0, where the product is nonzero, and at least one over infinity). Siegel's S-integral theorem with S={2} gives only finitely many integer squares at X=2^n. Take the union over fixed finitely many subsets. This ℓ=3 supplement is not claimed effective for growing k. The moving native prime application uses ℓ≥5.

## 2. Split actual-owner local anti-inertia: one source, arbitrary rank

Let N=2^n+c>1 and let p be an actual odd prime of N with an odd prime ℓ dividing p−1. Require ℓ≥5 or μ_3⊄L. Then p≥7 (if ℓ=3, smallest possibility p=7), so none of the b_i or b_0 vanish modulo p. The exact same-exponent congruences are
    A_i ≡ b_i² mod p (i≥1),     A_0 ≡ −b_0² mod p.
Thus p∤D_i z_i for every i, and D_i, −D_0 are nonzero quadratic residues. Accordingly p splits completely in L, all its 2^(k+1) places being unramified with residue F_p. This uses actual arithmetic at the original p, not a manufactured companion prime.

More generally fix m=ℓ^a with a≥1 and take any nonempty bank P of DISTINCT actual primes p|N with m|p−1. The single-owner case |P|=1 is the important application. All p∈P are split completely in L, as just proved. Let M=∏_{p∈P}p O_L be a squarefree finite modulus. Let E/L be the ℓ-primary part of its ray class field; it is a finite abelian ℓ-extension, invariant under Gal(L/Q), with no ramification away from M. The usual ray class exact sequence identifies its full inertia subgroup I (generated by all places over P) with
    I = B_ℓ / image_ℓ(O_L^×),
    B_ℓ=∏_{p∈P} ((O_L/pO_L)^×)_(ℓ)
       ≅∏_{p∈P} (C_{ℓ^vℓ(p−1)})^(2^(k+1)).
Here we use primary projections of finite abelian groups; taking the ℓ-Sylow is exact. The ray class exact sequence and local reciprocity identify each coordinate with its inertia image and I with the kernel of the map to the ordinary class group.

Write additive notation and decompose B_ℓ=B_ℓ^+⊕B_ℓ^- by (1±τ)/2, since 2 invertible at ℓ. At each split p, τ swaps the places in disjoint pairs and acts trivially on their residue fields F_p. Hence
    B_ℓ^- ≅ ∏_{p∈P}(C_{ℓ^vℓ(p−1)})^(2^k).
For every global unit u of the CM field, u/τu is an algebraic integer unit with all absolute conjugates 1, hence a root of unity by Kronecker's theorem. That root has order prime to ℓ because μ_ℓ⊄L, so its projected residue at all p is zero in B_ℓ. Thus the image of every unit lies in B_ℓ^+, and I^-≅B_ℓ^- exactly, with no loss from the global units.

Let G=Gal(E/L), and E_0=E^(m I), where mI denotes multiples by m in the subgroup I≤G. This subgroup is invariant under Gal(L/Q), so E_0 is normal over Q if needed. The full inertia subgroup of E_0/L is I/mI, of exponent dividing m, with exact anti-subgroup
    (I/mI)^- = I^-/m I^- ≅ (C_m)^(|P|·2^k).          (2)
All these directions exist simultaneously. The maximal exponent of each local inertia is m or a divisor thereof; as usual local inertia is cyclic in this tame situation. No assertion that every local individual inertia has order m is needed.

## 3. Natural pure-radical base absorbs all inertia, with NO cyclotomic-degree overhead

Assume additionally every p∈P has gcd(v_p(N),m)=1. Put F=L(N^(1/m)), taking the positive real radical as an algebraic number (F is totally imaginary because L is). We prove
    [F:Q]=2^(k+1)m,    Cl(F) surjects onto (C_m)^(|P|·2^k).   (3)
At each place of L over p∈P, L_v=Q_p. Since v_p(N)=h coprime to m, any local root Y^m=N has valuation h/m, forcing local degree at least m by the valuation denominator. The polynomial degree is m, so the extension has degree and ramification exactly m, and F/L has a unique place over each such p-place. It follows also that [F:L]=m. Locally p≡1 modm implies Q_p contains μ_m, and this is a cyclic tame totally ramified local extension.

For global intersection, let C=L(ζ_m), K=C(N^(1/m)). Every chosen p splits in C (it splits L and Q(ζ_m)), so the same valuation proves [K:C]=m. Thus F∩C=L; indeed [FC:C]=[F:L]=m and separability implies linear disjointness. K/L is the Galois normal closure after adjoining all m radical roots. Gal(K/L)=C_m ⋊ Δ, where Δ=Gal(C/L) embeds into (Z/m)^×. The complement consists of automorphisms of C lifted to fix the chosen radical (by linear disjointness). Its action on the cyclic radical rotations is the ordinary cyclotomic action. There exists t∈Δ whose residue modℓ is not 1: otherwise Δ fixes ζ_ℓ, forcing ζ_ℓ∈L, excluded above. The commutator with a generating rotation is rotation^(t−1), again a generator since gcd(t−1,m)=1. Therefore the maximal abelian subextension of K/L is contained in C (in fact equals C). Every abelian subextension of F/L is consequently contained in F∩C=L. As E_0/L is abelian, E_0∩F=L, even though F/L need not be Galois. Hence restriction gives Gal(E_0 F/F)≅Gal(E_0/L).

At each p-place, E_0/L is tame of inertia order dividing m, while F/L is tame totally ramified of degree m. The compositum over the local L_v has inertia order exactly m: tame inertia in the finite compositum is cyclic, injects into the product of the two original inertia images, and surjects onto the inertia of F/L, so its order is both a divisor and a multiple of m. Thus E_0 F/F is unramified at all these places. Equivalently this is the local tame Abhyankar lemma. At every other finite place E_0/L is unramified and remains so under base change. F has no real places. We have obtained an everywhere unramified abelian extension whose Galois group contains the subgroup in (2). Finite abelian ℓ-group structure implies a group containing C_(ℓ^a)^D has a quotient C_(ℓ^a)^D: its subgroup of a-th power-order cyclic coordinates requires at least D invariant factors of exponent ≥a. To be fully explicit, (C_(ℓ^a)^D)·ℓ^(a−1) is an elementary ℓ-group of rank D inside ℓ^(a−1)G; any invariant factor of G of order <ℓ^a disappears under this multiplication, proving the required count. Class field theory gives (3).

This argument does not require regular ℓ, any upper bound on p, any unknown Wieferich hypothesis, or any special h beyond gcd(h,ℓ)=1. In particular h=2 always satisfies the latter. The root degree m is the natural one and the factor ζ_m never needs to be adjoined to the final field.

## 4. Odd class towers at a SINGLE native square owner, uniformly moving m

Use a single actual prime p and let t=2^k. The totally imaginary F has r_1=0, r_2=t m. Its ℓ-class rank d≥t by (3). The standard Golod–Shafarevich sufficient criterion says that d>2+2 sqrt(r_1+r_2+1) implies an infinite ordinary Hilbert ℓ-class field tower (the +1 gives a safe root-of-unity margin). Equivalently it suffices that d²/4>d+r_1+r_2+1. Choose k=ceil(log₂(32m)), so 32m≤t<64m and
    t²/4>t+t m+1.
Then the tower is infinite, and [F:Q]=2tm<128m². From §1, the independence and degree conclusion hold uniformly whenever n≥A_c(k+1)², in particular whenever n≫_c (log m+1)² with sufficient effective constant. Thus moving source primes m=ℓ (as well as prime powers m) up to exp(c_c sqrt(n)) are allowed for a suitably small positive constant c_c.

In particular fix a dyadic homogeneous row 2^n+1 or 2^n−1 with prime layer n=2^s r, r odd prime and fixed s≥0, and a primitive native exact-depth2 actual owner p, meaning ord_p(2)=2n for the plus sign or n for the minus sign. Then r|p−1, so choose m=r≥5. The condition n≫(log r+1)² holds for all sufficiently large r; even s may vary since n≥r. Repeated or ordinary owner depth coprime to r is sufficient; exact square depth two is a principal case. The above F built from the ORIGINAL row N and O(log r) explicit fixed-shift same-exponent companions then has infinite ordinary Hilbert r-class tower and exact degree <128r². No many-owner bank is assumed.

For fixed odd ℓ=3 and fixed k=ceil(log₂(96)), the finite-exception argument in §1 applies, and the same single-owner tower exists on every sufficiently large n with some actual p≡1 mod3 having depth coprime to3.

## 5. Optional cyclotomic absorption, no original depth condition

For a single p with m|p−1, let T_p be the unique cyclic degree-m subfield of Q(ζ_p). It is totally real because m odd, totally ramified of degree m at p, unramified away p. Put F'=L T_p of degree 2^(k+1)m (coprime degrees m and [L:Q]). Then the same local argument gives E_0 F'/F' everywhere unramified. Although E_0∩F' need not be L, every anti element in (2) survives the intersection: the restriction Gal(E_0/L)→Gal(E_0∩F'/L) is equivariant for τ; τ acts trivially on the target since F'/Q is abelian, and as inversion on the anti elements, so their image is killed by 2 and hence trivial. Thus Gal(E_0 F'/F') contains C_m^(2^k), yielding the same class rank and tower conclusions regardless of original depth. This branch applies even to an arbitrary actual h divisible by ℓ but uses marked cyclotomic T_p instead of natural N radical.

## 6. Literature and scope

Existing repo notes explicitly checked:
- proofs/actual-owner-natural-pure-radical-tame-class-transfer.md: one cyclic cyclotomic quotient from one source, many independent sources for high rank.
- proofs/actual-dyadic-plus-minus-fixed-degree-class-towers.md: many CRT/LTE repeat-owner banks; fixed degree naturally yields tower as owner count grows, not a singleton result.
- proofs/dyadic-plus3-all-row-infinite-class-towers.md: unconditional all-row 2-class towers from Kummer orbit/odd valuation; different prime and field.
- proofs/actual-private-paired-power-source-fixed-degree-class-bank.md: changed powered copies and distinct actual primitive source banks, fixed-degree high p-rank; not this same-exponent fixed-shift companion CM anti-inertia.
- proofs/actual-owner-wild-twist-exact-class-ratio-and-towers.md: exact square-sensitive wild-vs-untwisted ambiguous class cardinality, additional regular-prime primitive hypothesis for higher-depth towers; different mechanism and prime.

Standard external ingredients: global ray class exact sequence, tame local inertia, CM Kronecker unit argument, class field theory, Golod–Shafarevich. Original reference E. S. Golod and I. R. Shafarevich, On the class field tower, translated Russian Math Surveys proof https://www.mathnet.ru/links/5a21cc42f0954bc18b8cafa9fa45217a/rm9878_eng.pdf (relation-rank bound involving unit rank and roots of unity). Modern criterion e.g. Kundu, Growth of fine Selmer groups in infinite towers, Theorem 5.2. The effective independence lemma uses only binomial coefficients and Cauchy estimates; no ineffective Siegel input except optional fixed ℓ=3 case. 

This theorem greatly amplifies ONE owner using the true SAME original exponent companions, with rank growing as ℓ, and proves tower for the moving native prime at exact depth two. But it also holds for depth one; the tower is not a contradiction. Discriminants of companion fields grow and no uniform root-discriminant bound or sharp class-rank upper bound is proved. No fixed-shift squarefree-infinitude inference or novelty priority claim.
