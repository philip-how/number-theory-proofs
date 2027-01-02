# Superlinear rational companion rank: an all-height wild CM detector at every exterior factorial owner

2 January 2027. AI-assisted partial proof. For each fixed signed nonzero integer c, and every sufficiently large n, we build a bank of rational-square-scaled companions of n!+c of squareclass rank greater than n^(1+δ) for a fixed δ>0. Every exterior prime p>n dividing n!+c splits completely in the same bank. This removes the height restriction from the previously established wild CM anti-ray depth test and tower construction for these factorial rows. It does not exclude any actual square divisor.

## 1. The bank

Write C=|c|, ε=sgn(c), N=n!+c. For ε=+1 take primitive positive integer pairs (u,v) with n/8≤u≤n/6, n/16≤v≤n/12. For ε=−1 interchange the two boxes. Thus d=C ε(u²−v²)>0, d≤C n², and |u−v| and u+v are positive integers at most n/4. Put

    A=v² n!−d=v² N−c u²,
    B=A/d=v² n!/d−1,
    Z=−c A.

All quantities other than Z are positive for sufficiently large n. The number M of primitive pairs is (area of the fixed scaled rectangle)/ζ(2) × n² + O(n log n) by Möbius inversion: the two interval counts for divisibility by j have O(1) errors, and summing their product for j≤n costs O(n log n). Hence M≥η n² for some fixed η>0, for large n. Each reduced fraction u/v is distinct.

For every prime q≤n, v_q(n!)>v_q(d). When q∤C and q divides either u−v or u+v, let j=max(v_q(u−v),v_q(u+v)). Then for all 1≤i≤j, q^i≤n/4, so v_q(n!)≥4j>2j≥v_q(d); if j=0 then v_q(n!)≥1. For the finitely many primes q|C, v_q(d)=O_c(log n) whereas v_q(n!)≫_q n. All prime factors of d are at most n for large n. Thus n!/d is integral, divisible by every prime ≤n, and its 2-adic valuation is at least 3 (the same linear-versus-logarithmic estimate). Consequently B is a positive integer, is coprime to all primes ≤n, and B≡−1 mod8. In particular B is not an integer square and has an odd valuation at some prime q>n.

If p>n is any actual prime divisor of N, p∤cuvd and

    Z=−c(v²N−c u²)≡c²u² mod p.

Thus Z has a nonzero square residue at every exterior owner simultaneously. The squareclass of Z projects on primes >n to the parity vector of B, because Z=−c d B and c,d are n-smooth. Its sign is negative for c>0 and positive for c<0.

## 2. Superlinear rank by actual residue slopes

Consider the finite F₂ matrix whose rows are the odd-prime-valuation vectors of B at all primes q>n occurring in these B. Every row is nonzero. Let R be its rank. If q divides a row's B then q divides A, so

    (u/v)² ≡ N/c mod q.

The right side is defined even if q|N. There are at most two slopes in F_q; v<q. For two different reduced fractions in the same residue slope, |u/v−u'/v'|≥q/(vv') because the cross determinant is a nonzero multiple of q. Bound v,v'≤n/6 (in either rectangle), and note all ratios lie in a fixed compact interval of positive length. Consequently the number of rows whose B is divisible by q, and a fortiori the number with odd q-valuation, is at most 2+L n²/q with a fixed L. This includes the case q|N (indeed then no row in that slope, since u≠0 mod q).

Choose R pivot columns restricting injectively to the row span (a full-rank minor provides them). Each nonzero row has a nonzero entry in at least one pivot. Fix δ>0 small, assume R≤n^(1+δ), and partition the pivot primes at Y=n^(1+2δ). Summing the support bound over pivots gives

    M ≤ 2R + L n²( ∑_{n<q≤Y, q prime} 1/q + R/Y ).

By the prime reciprocal Mertens theorem the sum tends to log(1+2δ). Since R/n²→0 for δ<1 and R/Y≤n^(−δ), divide by n² to obtain η≤L log(1+2δ)+o(1). Choose δ∈(0,1) so that L log(1+2δ)<η/2, a contradiction for all sufficiently large n. Hence R>n^(1+δ). Select R independent parity rows; the associated Z are independent in Q*/Q*² by their exterior prime projection.

For c>0 these Z are negative. Any k+1 selected independent classes, k+1≤R, generate a totally imaginary multiquadratic field M_k of degree 2^(k+1). For c<0 they are positive; append the negative integer Z₀=−C(n!−2C), which is negative for large n and satisfies Z₀≡C² mod every exterior p|N since n!≡C mod p. Its squareclass is independent of the positive bank by sign. Thus any k chosen independent positive classes plus Z₀ generate a totally imaginary multiquadratic field of degree 2^(k+1). In both cases the field is CM: complex conjugation is a nontrivial involution of a multiquadratic Galois field with fixed field totally real. Every exterior actual p splits completely because all radicands are p-units and square residues modulo p; their squarefree representatives have the same property. The field contains no μ_p, since the p-adic completions are Q_p and p>n large. Write t=2^k, so complex conjugation pairs the 2t places above p.

This bank is constructed from the true factorial row and works simultaneously for all its exterior primes. The radicands are rational-square-scaled affine companions, not necessarily literal fixed additive shifts.

## 3. Apply the wild mark at every height

Fix an auxiliary depth parameter a≥1. For any actual exterior p put U=−n!/c and h=v_p(N)=v_p(U−1). The local value U is rational, is a p-unit and is congruent to 1 mod p. Let E/M_k be its p-primary ray class field of modulus p^(2a) O_Mk, H its ordinary Hilbert p-class field, I the full inertia group, and set

    C_k=M_k(ζ_(p^a)),
    K=C_k((Uζ_(p^a))^(1/p^a)),
    r=min(a,h−1).

The hypotheses of [the exact wild CM anti-ray filtration](actual-owner-wild-cm-anti-bank-square-depth-detector.md), proofs 1–4, are entirely field and rational-local hypotheses: M_k is multiquadratic CM, p splits completely, and U is nonzero rational with v_p(U−1)=h≥1. Neither the factorization of U nor the original base-2 expression enters those arguments. For completeness, the ray exact sequence identifies the anti inertia with (C_(p^(2a−1)))^t because the anti part of a global CM unit is a root of unity of order prime to p. At each p-place the individual inertia coordinate has full order p^(2a−1). The rational Kummer line and cyclotomic Kummer line have distinct tame characters and remain independent after maximal unramified base change if the former is nonzero. The p-adic logarithm writes U=V^(p^(h−1)) with v_p(V−1)=1 if h≤a, or gives U a p^a-root if h≥a+1. The marked compositum therefore leaves relative inertia order p^(a−r) at each p-place. Globally the commutator with complex conjugation kills the rational radical factor in any abelian intersection; every anti inertia direction fixes the intersection with the marked field. Hence the full finite inertia in EK/K is p^(a+r−1)I, and in its maximal unramified subextension W/K the image of the specified anti-ray bank over HK is exactly (C_(p^(a+r−1)))^t. The extra anti layer coming from p^(a−1)I^- is exactly (C_(p^r))^t. At a=1 this is zero at h=1, while h≥2 gives the entire new (C_p)^t. These are precise statements about the marked class-field extension, not the entire class group of K. The detailed local and global proof is in the linked filtration.

Crucially k may now be chosen for **any** exterior p, no matter its height. Indeed p≤N≤2n! for large n, so log p=O(n log n). For fixed a let

    k=ceil(log₂(32 p^a φ(p^a))).

Then k+1=O_a(n log n)<n^(1+δ)<R for sufficiently large n, uniformly across all actual exterior p. The CM bank therefore exists at every possible prime height with this k. It supplies [K:Q]=2t p^a φ(p^a)<128(p^a φ(p^a))² and r_2=t p^a φ(p^a). If h≥2, the extra unramified anti layer forces p-class rank at least t. With t≥32p^a φ(p^a), Golod–Shafarevich's safe inequality t²/4>t+r_2+1 gives an infinite Hilbert p-class-field tower of K. In particular a=1 gives the degree bound <128p²(p−1)² for every actual exterior square owner. The depth-one case has no new ray layer for a=1, but unrelated or inherited unramified classes may exist, so no assertion of finite tower or trivial class rank follows.

This is an all-height actual-owner structural constraint. It is not a proof of squarefree infinitude, and an infinite tower is not by itself contradictory. The result holds for every fixed signed c≠0 (for c=±1 all actual primes are exterior for large n).
