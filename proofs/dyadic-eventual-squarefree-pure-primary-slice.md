# Pure p-primary exponent slices force large fixed-depth mixed-order wild banks
AI-assisted proof of a necessary condition, 28 December 2026. Assumes hypothetical eventual squarefreeness of a fixed positive odd shift N_n=2^n+c, but NO rank sparsity, reciprocal-rank summability, Teichmuller convergence, or ABC/ERH input. It applies to every odd auxiliary prime, not just actual bank primes.

## 1. Setup and statement
Let c>0 odd and suppose N_n squarefree for all sufficiently large n. Then they are squarefree for every positive n: any odd prime-square contact recurs periodically. Every actual bank prime q (a prime of some N_n) is coprime to 2c and base-two Wieferich, since otherwise the tame order modulo q lifts to q times that order modulo q², permitting a square contact in the same period. Write B for the actual bank and d_q=ord_q2.

Fix ANY positive anchor index r, with A=N_r and b=−c/2^r. Fix ANY odd prime p, possibly outside B, and put
     L=lcm({d_q:q|A}∪{ord_p2}),   a=v_p(L),
     I=v_p(A)∈{0,1},   h=v_p(2^{p−1}−1),   e=h−I≥1.
The latter inequality holds because if I=1, p is a bank prime and h≥2; otherwise h≥1. Let D=2^{r p^e}+c^{p^e}, a positive integer. Choose an integer v≥0 such that v≥max_{q|D, q odd} v_p(d_q); for q= p itself d_q still means ord_p2. One can avoid factorization by taking v=ceil(log_p D). Put k=a+v+e+1. Then, for every sufficiently large X, at least log₂ log₂ X−O_{c,r,p,L,v}(1) distinct actual bank primes q≤X outside A satisfy ALL of
    q^{p−1} ≢1 mod p^k,   ord_q(b) has a prime-to-p factor >1,
    q divides some actual N_{r+Lt}≤X with t≡p^v mod p^{v+1}.
(The count is integral and can be given an exact floor as below.) In particular there are infinitely many actual Wieferich primes at some FIXED non-Teichmuller depth for every odd auxiliary p. This extends the previous finite-outside rank graph by ruling out the all-depth finite-outside alternative without assuming reciprocal-rank convergence.

## 2. The pure exponent slice
For integers t≥0 all anchor factors recur exactly once; R(t)=N_{r+Lt}/A is an integer coprime to A. For q∉A, occurrence in the progression is either empty or a single congruence class modulo d'_q=d_q/gcd(d_q,L), equal to the order of g=2^L mod q. It is exactly the condition g^t≡b mod q (q∤2c). For p outside A, p itself cannot occur along this progression: L is multiple of ord_p2, so N_{r+Lt}≡A≠0 modp. For p in A it is canceled. Thus every possible outsider q is distinct from p and has unit residue modulo p^k.

On the entire progression, R_p(t)=1+(2^r/A)(g^t−1) is a p-unit; LTE gives for every positive integer t
                v_p(R_p(t)−1)=a+h−I+v_p(t)=a+e+v_p(t).
Therefore on the phase t≡p^v mod p^{v+1}, the principal-unit power R_p(t)^{p−1} differs from 1 at exact valuation k−1. In particular at EVERY actual row in this phase there must be at least one outside prime q with q^{p−1}≢1 modp^k, from exact squarefree factorization R(t)=∏_{q|R(t)}q.

Consider instead the profinite exponent t* whose p-adic coordinate is p^v and whose coordinates at every other prime are zero. This lies in the specified phase and has well-defined residues in every finite modulus. If an outside contact congruence includes t*, then by cyclic group order,
             ord_q(b)=d'_q/gcd(d'_q,t*)=p^J,
             J=max(0,v_p(d'_q)−v).
Here the gcd depends only on the residue mod d'_q and is well-defined. The prime-to-p part of d'_q divides that residue because all non-p coordinates of t* are zero. The case J=0 gives b≡1 modq, so q|A, excluded. Thus J≥1, v_p(d'_q)=v+J, and necessarily v_p(d_q)=a+v+J. Since d_q|q−1, we obtain q≡1 modp^{a+v+J}. If J≥e+1, q≡1 modp^k, so it is Teichmuller at the chosen depth. If 1≤J≤e, then q|D since b^{p^e}=1 modulo q (the exponent p^e is odd). But v≥v_p(d_q) by construction, contradicting v_p(d_q)=a+v+J>v. We conclude that **no outside non-Teichmuller congruence class contains t***.

The same argument also excludes p-power direction order for any useful q in the REAL phase, not just on the profinite slice. Indeed for any actual t≡p^v mod p^{v+1}, the p-part of ord_q b is p^{max(0,v_p(d'_q)−v)}. If ord_q b is a p-power, the same cases J=0, 1≤J≤e, J≥e+1 respectively give anchor, contradiction to finite D, or Teichmuller. Therefore every q meeting this phase and outside torsion has direction order containing a prime-to-p factor >1.

## 3. Recover real bounded rows without freezing a giant lcm
For X large, let Y=floor(log₂(X−c)) and consider all integers t≥1 with 1≤r+Lt≤Y, t=p^v+p^{v+1}u. The set of permissible integer u is a consecutive interval of length
                     B_X≥Y/(Lp^{v+1})−O_{r,L,v}(1),
tending to infinity. Every such row has N_{r+Lt}≤X and some outsider q≤X with q^{p−1}≢1 modp^k. Let F_X be precisely those actual outsider non-Teichmuller q≤X whose contact class meets at least one of these bounded rows; set m_X=|F_X|. This is a finite prime family, and all its members satisfy the prime-to-p direction constraint in §2.

The induced occurrence class for each q in integer u is a single congruence class, possibly empty, but here nonempty because of the definition F_X. Their union covers the entire bounded u-interval. It cannot cover all integers: t* lies in the phase, so u*=(t*−p^v)/p^{v+1} is a well-defined profinite integer (division is valid at p because t*_p=p^v, and p^{v+1} is a unit in each other coordinate). This u* avoids every member class. Their finite common period is finite, and by CRT an actual integer matching u* modulo that period avoids them all. In particular no universal class exists.

Use the following elementary uncovered-class lemma, as in the [multi-anchor Hall proof](dyadic-eventual-squarefree-multi-anchor-hall.md). If m congruence classes u≡a_j mod m_j do not cover Z, their union cannot cover any interval of 2^m consecutive integers. Indeed the exponential polynomial \(\prod_j(\exp(2πi(u-a_j)/m_j)-1)\) is nonzero at some integer, and is a sum of at most 2^m distinct nonzero exponential frequency terms λ^u (after combining equal λ). A Vandermonde matrix proves it cannot vanish on that many consecutive integers. Apply to the finite family F_X. Since its union covers the actual interval of B_X consecutive u, we must have 2^{m_X}>B_X, i.e.
                    m_X ≥ floor(log₂ B_X)+1.
As B_X is of order log₂ X, this is the asserted fixed-depth loglog count. Neither the lcm of all outsider moduli nor their rank size is used in the actual bounded interval; the CRT argument is used only to show the family is globally noncovering.

## 4. Joint accumulation subgroup consequence
For any finite nonempty set S of odd auxiliary primes, let K∞ be the set of accumulation points, as q→∞ through B\S, of vectors (q^{p−1})_{p∈S} in the compact principal-unit group U_S=∏_{p∈S}(1+pZ_p). This set is nonempty and compact (B infinite by the theorem). For each p∈S the fixed-depth count above gives infinitely many q whose p-coordinate is not 1 modulo p^{k_p}. Compactness gives an accumulation point whose p-coordinate is nontrivial, since the corresponding cylinder complement is closed. Thus the closed subgroup H generated by K∞ has nontrivial projection to every procyclic factor 1+pZ_p. Such a projection is open by the log isomorphism to pZ_p (closed nontrivial additive subgroups are p^j Z_p).

Every closed subgroup of a finite product of pro-p groups of pairwise distinct primes splits into the product of its projections. To verify here, for any x∈H and desired p-coordinate, choose integers n_j tending to 1 p-adically and 0 p'-adically for every p'≠p, by CRT. Then x^{n_j}∈H converges to x's p-coordinate embedded with identities elsewhere, because principal units are continuous exponentiation in each Z_p. H closed gives all isolated coordinate projections and hence their finite product. So H is open in U_S. In particular the accumulation subgroup of actual bank profiles cannot lie in any infinite-index closed subgroup on any finite set of odd auxiliary primes. This statement involves the closed GROUP generated by accumulation points, not the Haar measure of a bounded product of the points (the latter stronger conclusion in the separate summable-rank proof needs extra hypotheses). It is compatible with a sparse bank whose residue profiles spread sufficiently; no unconditional contradiction to eventual squarefreeness is obtained.

## 5. Quantitative geometric high-rank alternatives, multiplied by loglog X, simultaneous disjoint banks
The pure-slice argument accommodates an arbitrarily large (fixed) number of p-adic phases. Let S be any finite nonempty set of odd auxiliary primes, use one fixed anchor A=N_r, and let the common L be the lcm of all anchor ranks and all ord_p2 for p∈S. For each auxiliary p put a_p=v_p(L), I_p=v_p(A), h_p=v_p(2^{p−1}−1), e_p=h_p−I_p≥1. Choose independent integers J_p≥e_p and v_p^*≥max_{q|D_p,q odd} v_p(d_q), with D_p=2^{r p^{J_p}}+c^{p^{J_p}}. Define
        k_p=a_p+v_p^*+J_p+1,
        M_p=v_p^*+J_p−e_p+1=k_p−a_p−e_p,
        P_p=(p−1)p^{J_p−e_p},    M=∏_{p∈S}p^{M_p}.
For each p introduce its P_p distinct CRT phases t mod M with p-coordinate of valuation v_p^* modulo p^{M_p}, and all other s∈S coordinates equal to zero modulo s^{M_s}. These are distinct both within each p and between p's. For every such phase associated to p, fix a p-adic integer u in its p-coordinate (a representative with valuation v_p^*); take pure exponent t* with p-coordinate u and all other prime coordinates zero. It is in this phase. The target v_p(R_p(t)^{p−1}−1)=a_p+e_p+v_p^*≤k_p−1 at every actual t in that phase. If any outsider q contacts pure t*, direction b has order p^{J'} with J'≥1 and v_p(d_q)=a_p+v_p^*+J'. If J'≤J_p, q divides finite D_p, contradicting v_p^* choice. If J'>J_p, q≡1 modp^{k_p}, so it cannot be a useful non-Teichmuller p-neighbor. As in §2, all q useful in the REAL phase must have mixed direction order (if pure p-power, same finite bank or torsion contradiction).

For X sufficiently large let Y=floor(log₂(X−c)), and B_X be the minimum number of integers t≥1 with 1≤r+Lt≤Y in any of these CRT phases. Then B_X≥(Y−r)/(LM)−2, and let R_X=floor(log₂ B_X)+1. Each p-phase requires at least R_X distinct actual q≤X useful at p (non-anchor, q^{p−1}≢1 modp^{k_p}, meeting some actual bounded row in that phase). Indeed their finite congruence classes on its integer parameter line cover the whole consecutive actual block; the pure t* in that phase gives a globally uncovered profinite point, so the Vandermonde lemma applies exactly as in §3 (now dividing by M in the profinite integers, valid because t* is in the phase).

Define L_p(X) (low useful bank) as all useful q≤X across p's phases with v_p(d'_q)<M_p, and H_p(X) the corresponding high bank with v_p(d'_q)≥M_p. A high q contacts at most ONE p-phase, since its contact residue fixes a unique residue modulo p^{M_p}. On EVERY p-phase at most |L_p(X)| of the required R_X labels are low, so summing high labels over the P_p phases without duplicating gives
             |H_p(X)| ≥ P_p (R_X−|L_p(X)|)_+.
More strongly these high banks H_p(X) are pairwise disjoint for different auxiliary p: if q∈H_p(X), its fixed p-contact residue has valuation v_p^*<M_p and is therefore nonzero modp^{M_p}. Every phase associated to another auxiliary s has p-coordinate zero modp^{M_p}, so this q cannot be useful on ANY s-phase, let alone belong to H_s(X). Consequently
             |∪_{p∈S} H_p(X)| ≥ Σ_{p∈S} (p−1)p^{J_p−e_p}(R_X−|L_p(X)|)_+.
Every q in H_p(X) satisfies
                 k_p−e_p=a_p+M_p ≤ v_p(d_q) ≤ v_p(q−1) < k_p,
as v_p(d'_q)>0 entails v_p(d_q)=a_p+v_p(d'_q), while a q with q≡1 modp^{k_p} is Teichmuller. On an actual depth-two anchor p, I_p=1,h_p=2 so e_p=1, giving exact equality v_p(d_q)=v_p(q−1)=k_p−1.
This gives a simultaneous quantitative alternative without any finite-outside or summability hypothesis. For any fixed θ∈(0,1), either some low bank has at least θR_X actual primes by X, or there are ≥(1−θ)R_X Σ_{p∈S}(p−1)p^{J_p−e_p} HIGH primes in pairwise disjoint p-assigned banks. R_X=log₂log₂ X−O_{c,r,S,L,(J_p,v_p^*)}(1). The geometric demands are independently arbitrary through J_p, now multiplied by a diverging loglog X factor rather than just constant high-rank counts, and each prime is a genuine actual mixed-direction factor. The low-rich alternative remains permitted; no fixed-shift closure follows.

## 6. Growing geometric demands: efficient p-adic phase selection with v=O(log J)
Sections 1–5 used a crude v exceeding every rank of a finite directional divisor bank, unnecessarily huge when J grows. A weighted measure argument selects v of order log J and retains at least three quarters of all geometric phases. This gives polynomial-in-log X high demands instead of only fixed constants.

Fix auxiliary p, anchor r, common L, and e=h−I as earlier (all fixed). Let J≥e be arbitrary, possibly growing. Set H=J−e+1≥1. For each j=1,...,J, consider the q∉A whose direction b has exact order p^j modulo q and whose contact congruence on the L-progression is nonempty. Such q divide D_j=2^{r p^j}+c^{p^j}, so the sum of their distinct logs is at most log D_j≤2p^j log C_0, where C_0=max(2^r,c)≥2. They are coprime to 2c and distinct from p. For any actual t in the phase of valuation v, occurrence imposes v_p(d'_q)=v+j; hence each such q can matter for at MOST ONE nonnegative valuation v(q)=v_p(d'_q)−j. At that valuation, v_p(d_q)=a+v+j, implying log q≥(a+v+j)log p. In particular for v(q)∈[V,2V], log q≥(V+j)log p.

At a fixed valuation v, count the P=(p−1)p^{J−e}=φ(p^H) residue cells modulo p^{v+H} of exact valuation v. One relevant q with direction p^j can meet at most fraction 1/φ(p^{min(j,H)}) of these cells: its contact condition fixes the nonzero residue of t/p^v modulo p^j, and at the coarser level fixes all min(j,H) low digits. This holds for actual t (ignoring non-p coordinates only overcounts). Since j≤J and j−H≤e−1, the fraction is at most p^{e−1}/φ(p^j). Define β_v to be the fraction of these cells contaminated by at least one such q with 1≤j≤J (that is, the cell is compatible with its p-adic contact congruence). Sum the union bound for β_v over v∈[V,2V]. Each q has only one possible v; the count in each j-bank with eligible v is bounded by log D_j/((V+j)log p). Therefore
          Σ_{v=V}^{2V} β_v
       ≤ Σ_{j=1}^{J} [p^{e−1}/φ(p^j)] · log D_j/((V+j)log p)
       ≤ C_p p^{e−1} Σ_{j=1}^J 1/(V+j)
       ≤ C_p p^{e−1} log(1+J/V),
where C_p=3 log C_0/log p (using φ(p^j)≥(2/3)p^j). Choose
           V=max(1,ceil(4 C_p p^{e−1} log(J+1))).
Averaging over V+1 integer valuations gives some v∈[V,2V] with β_v≤1/4. Thus v=O_{c,r,p,e}(log(J+1)) and at least 3P/4 of its coarse exact-valuation-v cells are uncontaminated, with no possible pure-p-power-direction q j≤J meeting the p-adic phase at all.

Use k=a+v+J+1 and M_p=v+H=k−a−e as before, but keep only uncontaminated cells. The target v_p(R^{p−1}−1)=a+e+v<k in every such cell. If q useful at p has direction order p^{j'} with j'≤J, it cannot meet an uncontaminated cell; if j'>J, v_p(d_q)=a+v+j'≥k gives Teichmuller residue; if order1, q is anchor and canceled. Therefore all useful q are genuinely mixed direction in these cells, and the pure p-slice (choose any p-adic representative in each cell, other prime coordinates zero) avoids all useful q. No maximum-rank cutoff on v is needed.

For the simultaneous version, apply this selection independently to every fixed p∈S. Let P'_p≥(3/4)φ(p^{J_p−e_p+1}) be the integer number of retained p-cells, use the full CRT modulus M=∏p^{M_p}, and fix all other s-coordinates zero as in §5. The same Vandermonde proof and disjointness across p and cells give
          |∪ H_p(X)| ≥ Σ_{p∈S} P'_p (R_X−|L_p(X)|)_+,
R_X=floor(log₂B_X)+1, B_X the minimum actual block size. This proof holds with J_p, v_p, k_p, M_p dependent on X because it is a finite exact statement for each X.

For instance let T=log₂(X−c), choose any fixed positive θ_p with Σ_p θ_p<1, and J_p=floor(θ_p log_p T) (eventually ≥e_p). The selection above gives v_p=O(log log T) and
            p^{M_p}=O(T^{θ_p}(\log T)^{O_{c,r,S}(1)}),
            M≤T^{Σθ_p+o(1)},  P'_p ≫_{c,r,S} T^{θ_p}.
Consequently B_X≥T^{1−Σθ_p−o(1)}/L, R_X≥(1−Σθ_p−o(1)) log₂ T. For every fixed δ∈(0,1), for all sufficiently large X either some low bank has at least δR_X actual primes by X, or the disjoint high useful banks have total count
             |∪ H_p(X)| ≥ (1−δ)R_X Σ_p P'_p
          ≫_{c,r,S,θ,δ} (log X)^{max θ_p} loglog X.
Each q∈H_p has k_p−e_p≤v_p(d_q)≤v_p(q−1)<k_p, and mixed direction. In particular a SINGLE auxiliary p permits any fixed θ<1, giving arbitrarily near-logarithmic growing high-bank demands, unless a low bank already achieves ≍loglog X. The corresponding high ranks have p-parts ≳T^{θ} p^{v_p}, and actual p-depths k_p growing as θ log_p T+O(log log T). This is still an alternative, not a general contradiction or a global lower bound of that size on the high bank when the low branch holds.

## 7. Stronger low-rank branch: prime-to-p blocking-witness complexity
Here use a single fixed auxiliary p for clarity, with good p-cells from §6 (or the fixed-level construction). For each potential outsider q meeting one of those cells and non-Teich at p^k, the mixed direction order \(\nu_q=\operatorname{ord}_q(-c/2^r)\) has a non-p prime factor. Its contact residue satisfies \(\nu_q=d'_q/\gcd(d'_q,a_q)\), where a_q is any representative of its class modulo d'_q. For each prime ℓ≠p dividing ν_q define its blocking witness
           w_ℓ(q)=ℓ^{v_ℓ(d'_q)−v_ℓ(ν_q)+1}.
This is the first ℓ-power not dividing a_q (because v_ℓ(a_q)<v_ℓ(d'_q) for ℓ|ν_q), and it divides d'_q. The set W(q) of these prime-power witnesses is nonempty. Whenever t is required to be divisible by some w∈W(q), q CANNOT contact (its class is nonzero modulo w). This is stronger than freezing the entire prime-to-p rank of q.

For any U coprime to p, impose t≡0 mod U on all the good p-cells. The pure p-slices still lie in these restrictions and avoid all useful q; actual bounded integer blocks now have minimum size B_X(U)≥(T−r)/(L p^{M_p} U)−2, T=floor(log₂(X−c)). Define L_p(U) and H_p(U) as low/high useful primes meeting some restricted bounded row, where low/high still means v_p(d'_q)<M_p / ≥M_p. Every surviving q satisfies
                       w ∤ U for EVERY w∈W(q).
The same Vandermonde proof and distinct high phases give, exactly,
      |H_p(U)| ≥ P'_p (R_X(U)−|L_p(U)|)_+,
      R_X(U)=floor(log₂ B_X(U))+1,
whenever B_X(U)>0. All these primes were already useful in the unrestricted phases; the restriction only removes actual rows, not changes q properties.

Consequently when using J=floor(θ log_p T), any fixed η>0 with θ+η<1 leaves B_X(U)≥T^{1−θ−η−o(1)}/L uniformly over U≤T^η coprime p. Thus R_X(U)≥(1−θ−η−o(1))log₂T. For a common integer R≤min_{U≤T^η,(U,p)=1}R_X(U), with R=(1−θ−η−o(1))log₂T, if the original high bank is below δ P'_p R for a fixed δ<1, then for EVERY such affordable U the remaining low bank must contain at least (1−δ)R actual primes ALL of whose blocking witnesses fail divisibility by U. In particular no collection of inexpensive blocking witnesses whose lcm≤T^η can eliminate all but fewer than that many low labels. This is a precise finite covering-complexity tradeoff, independent of rank summability. One may choose U to block a particular subset of low primes by taking a witness from each and their lcm, whenever the resulting U fits the bound.

A useful uniform choice is U=lcm(1,...,⌊Y⌋) with p-part removed, where Y=η' log T and η'>0 sufficiently small in terms η. The Chebyshev bound log lcm(1,...,Y)=ψ(Y)=O(Y) ensures U≤T^η. Then EVERY surviving useful q (high or low) has
                min_{ℓ≠p,ℓ|ν_q} ℓ^{v_ℓ(d'_q)−v_ℓ(ν_q)+1} > Y ≍ loglog X.
In particular its prime-to-p effective rank exceeds Y, and all its non-p direction primes ℓ≤Y require large rank slack v_ℓ(d'_q)−v_ℓ(ν_q)≥floor(log_ℓY). Thus the growing-level low-rich alternative entails ≍loglog X genuinely actual primes with growing prime-to-p blocking witnesses, not simply a p-rank defect. If any non-p direction ℓ has equal rank and direction valuations, it must be >Y. More general