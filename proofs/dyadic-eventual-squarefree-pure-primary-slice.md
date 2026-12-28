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
