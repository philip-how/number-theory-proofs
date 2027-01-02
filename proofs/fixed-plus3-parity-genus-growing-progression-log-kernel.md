# Unconditional fixed +3 parity-kernel amplification by cheap odd-depth progressions

2 January 2027. AI-assisted proof note. This is a genuine actual-row, arbitrary-squarepart result, not a structured cofactor assumption and not fixed-shift squarefree infinitude. It uses the already established fixed-shift pointwise quadratic kernel inequality and injectivity, plus the classical Granville–Soundararajan Euler-product approximation for quadratic L-values. No ERH or named effective ABC/Subspace inputs.

**Theorem.** For every fixed 0<B<1, infinitely many positive integers n satisfy
    D_n=sf(2^n+3) > n²(log n)^B,
where sf is the parity kernel (product of primes of odd valuation). Consequently all actual square divisors on these rows satisfy
    p² | 2^n+3  =>  p ≪ 2^(n/2)/(n(log n)^(B/2)).
The same statement holds for arbitrary integral square divisors p², not only prime p. The exponent B may approach 1 along a sequence. This is only a near-square-root tail exclusion on infinitely many fixed-shift integer rows. It is not a density theorem for all n, does not address prime exponents alone, and does not exclude unrestricted ordinary or native singleton squares.

The earlier published unconditional pointwise result gives
    n 2^ω(D_n) ≪ sqrt(D_n) L(1,χ_n),                    (1)
where χ_n is the primitive real quadratic character of Q(sqrt(3D_n)), with conductor 3D_n for n≥3. These fields are injective for sufficiently large n. The earlier pinned-Euler lemma gave the genus-refined bound D_n≫n²4^ω(D_n) on a fixed initial progression with growing small-prime pinning, but no unconditional growth of ω(D_n) for fixed +3 at a usable quantitative scale. The earlier prescribed-valuation theorem used ERH for general positive shifts. Our new step forces arbitrarily many genuine odd valuations within one progressively refined integer progression at polynomial cost in the *parity factors*, using their actual occurrence and allowing one forbidden residue per selected prime. It does not require ordinary depth, Artin-type density, or a bound on the existing valuation.

## 1. Local progression invariant and cheap odd-depth extension

A state consists of an integer modulus M≥1, a residue a with 0≤a<M, distinct selected odd primes q1,...,qj not dividing 6, and for each selected q either no exclusion or one forbidden residue for t modulo q in the free parameter n=a+M t. Put P=∏selected q. Require P|M, and that every positive n in the progression avoiding all the forbidden residues has v_q(2^n+3) odd for each selected q. All primes q which occur in 2^n+3 are odd and distinct from 3, since 2^n is a unit modulo 3.

Suppose m is a positive row in the state avoiding all exclusions and a new q∉{selected} divides D_m. Thus h=v_q(2^m+3) is odd and positive. Let d=ord_q(2), ℓ=lcm(M,d), w=v_q(2^d−1)≥1, and H0=v_q(2^ℓ−1)=w+v_q(M), using d|q−1 and LTE. Along n=m+ℓ u,
    (2^n+3)−(2^m+3)=2^m(2^(ℓu)−1).
For u any integer for which n>0, the right side has q-valuation H0+v_q(u) (∞ if u=0), by LTE or inversion for negative u.

If h<H0, every row of this ℓ-progression already has valuation h. Refine modulus to M'=lcm(ℓ,q), selecting residue m. No new exclusion is required.

If h≥H0, write 2^ℓ=1+q^H0 c with c a q-unit. Modulo q^(H0+1),
    (2^(m+ℓu)+3)/q^H0 ≡ (2^m+3)/q^H0 + 2^m c u (mod q).
This formula follows for nonnegative u by binomial expansion and extends to negative u by the q-adically invertible unit; a directly equivalent congruence avoids division. There is exactly one bad residue u0 mod q at which valuation exceeds H0. If H0 is odd, choose any u1≠u0 mod q and refine to M'=ℓq and residue m+ℓu1. Then every row in the refined progression has exact odd valuation H0.

If H0 is even, choose u=u0 mod q, take base m1=m+ℓu0 and M'=ℓq. Now v_q(2^m1+3)≥H0+1, and v_q(2^M'−1)=H0+1. The same linear congruence, with m1,M' and H0+1, shows that in the new free parameter there is exactly one forbidden residue mod q; on every other row the valuation is exactly H0+1, odd. This is why a q² modulus cost beyond ℓ is never needed: retain a single forbidden residue instead of fixing one of its allowed lifts.

For each old selected q_i, on the refined progression its old free parameter is t_i=t_{init}+(M'/M)t_new. Here t_{init} includes the shift ℓu1/M or ℓu0/M from m, but if q_i divides M'/M then this shift need not itself vanish modulo q_i merely because q_i divides M'/M. In this case check the two possibilities. If q_i|ℓ/M, the shift is zero modulo q_i, so the old parameter is fixed at the good value of m. Otherwise q_i divides q, because M'/M divides (ℓ/M)q. But q is new and distinct from all old q_i, so this second possibility is impossible. Thus whenever q_i divides M'/M the old constraint becomes permanently good. Otherwise the pulled-back exclusion is still exactly one residue modulo q_i. Reducing the new base modulo M' merely translates all residues for the free parameter. Hence the invariant is preserved. Moreover
    P'=Pq | M',  M | M',  M'≤M d q≤M q².            (2)
This argument is unconditional in q, w and h, and does not require useful estimates on these depths.

## 2. Selecting a fresh actual odd prime

The good free parameters t satisfy at most one forbidden residue modulo each of j distinct primes. If s≤j exclusions are present, CRT inclusion-exclusion in any interval of L consecutive integers gives
    #good = L∏_(excluded q)(1−1/q)+O(2^s)
with absolute error at most 2^s. The product is at least 2^(−j). Thus one can always select a good actual row m in
    M≤m≤M(3+2·4^j),                             (3)
by looking in t=1,...,2·4^j and using 0≤a<M (for j=0 this is also immediate). The lower bound (1) together with the elementary L(1,χ_n)≪log(2D_n) yields the published pointwise D_m≫m²/(log m)^2. For M large this is >M≥P, so D_m cannot be supported on the selected primes only. It necessarily has a new q, to which §1 applies.

If the desired theorem's inequality already holds at such an m, we have a successful row and can terminate the construction. Otherwise D_m≤m²(log m)^B, and because P|D_m (the invariant), the chosen new q satisfies
    q≤D_m/P≤m²(log m)^B/P.                       (4)
This use of the *remaining* parity product, not simply q≤D_m, is essential for the exponent below.

## 3. Initial Euler pinning and iteration budget

Take Y→∞, M_0=lcm(1,...,floor Y), a_0=0, P_0=1, no selected primes. Write A0=log M0, A_j=log M_j, B_j=log P_j, and set k=ceil((log Y)^2). Classical Chebyshev estimates give A0≍Y (indeed PNT gives A0~Y); in particular k=o(A0). Start from this state and iterate §2 up to k times unless a successful row is found.

All selected refinements remain in n≡0 mod M0. For every odd prime l≤Y distinct from 3, 2^n≡1 mod l, so 2^n+3≡4 mod l. Hence l∤D_n and χ_n(l)=(3/l), the fixed primitive character χ_12, on these primes. At l=3 characters both vanish and at l=2 their Euler factors differ by a fixed bounded ratio. Thus
    ∏_(l≤Y)(1−χ_n(l)/l)^(-1)≪1                   (5)
uniformly in the entire refined progression, since the Euler product at 1 for the fixed nonprincipal χ_12 converges and is bounded.

Suppose no successful row is found during the k extensions. From (2),
    A_j≤A0+2B_j.
From (3), log m≤A_j+O(j+1)=A_j+O(k), uniformly. Taking logarithms of (4) gives
    B_(j+1)≤2 log m + B loglog m
             ≤(2+o(1)) A_j
             ≤(2+o(1))A0+(4+o(1))B_j.
The small o(1) is uniform for all 0≤j<k and tends to zero as Y→∞: A_j≥A0≍Y, k=o(A0), and log A/A→0 uniformly for A≥A0. More explicitly, there exists ε_Y→0 such that
    B_(j+1)≤(2+ε_Y) A0+(4+2ε_Y)B_j .
Solving this geometric recurrence from B_0=0 yields
    A_k ≤ C A0(4+2ε_Y)^k,
    log A_k ≤ log Y + k log(4+2ε_Y)+O(1).         (6)
Also log A_k≥log A0=log Y+O(1). This bound is entirely elementary after the pointwise kernel inequality; no estimate for the distribution of primes dividing D_m was invoked.

## 4. Final actual row and Euler-product estimate

If the construction has not stopped, fix X=M_k^4 (any fixed power >1 would suffice). In [X,2X] the refined progression contains ≫ (X/M_k) 2^(−k) admissible rows by CRT inclusion-exclusion, because X/M_k=M_k³ dominates 4^k as k=o(A0). In particular it contains X^(3/4−o(1)) admissible actual exponents, and every one contains the chosen k distinct primes at odd valuation. Thus ω(D_n)≥k.

If any admissible row has D_n>n²(log n)^B we are done. Assume otherwise; all the admissible characters χ_n have conductor 3D_n≤3(2X)²(log(2X))^B≤X³ for sufficiently large X. By Granville–Soundararajan, *The distribution of values of L(1,χ_d)*, Proposition 2.2 (https://arxiv.org/pdf/math/0206031, p.7), with e.g. cutoff (log Q)^100 and conductor range Q=X³, all but at most X^0.1 primitive characters have
    L(1,χ)=(1+o(1))∏_(l≤(log Q)^100)(1−χ(l)/l)^(-1).
By actual-field injectivity the same exceptional row count applies. The candidate row count X^(3/4−o(1)) exceeds this. Choose one admissible nonexceptional n∈[X,2X]. From (5), Mertens' product, and Q=X³, we get
    L(1,χ_n) ≪ log((log Q)^100)/log Y
              ≪ loglog X/log Y.
Indeed Y≤C log X since A_k≥A0; for large Y the cutoff dominates Y. Formula (1) and ω(D_n)≥k yield
    D_n ≫ n² 4^k (log Y/loglog X)^2.              (7)
Using (6), since log X=4A_k and n∈[X,2X],
    loglog n ≤ log Y + k log(4+2ε_Y)+O(1).
Also loglog X/logY = O(1+k/logY). Therefore
    log [4^k(logY/loglog X)^2 / (log n)^B]
    ≥ k(log4−B log(4+2ε_Y)) − B logY − O(log(2+k/logY)).
For fixed B<1, this tends to +∞ because k=ceil((logY)^2) and ε_Y→0. Hence (7) contradicts D_n≤n²(log n)^B for large Y. In either the earlier termination or the final stage we have a successful integer row n≥M0→∞. This proves the theorem.

## 5. Scope, previous inputs, and exact square-divisor corollary

The proof uses the unconditional published pointwise kernel and injectivity theorem at https://github.com/philip-how/number-theory-proofs/blob/main/proofs/shifted-powers-pointwise-square-kernel.md and the previously published Euler pinning idea at https://github.com/philip-how/number-theory-proofs/blob/main/proofs/shifted-powers-pinned-euler-kernel.md. Its new content is the actual odd-depth extension with no assumptions on native depths, preserving forbidden classes and controlling joint modulus/product growth down to base 4. This gives a genuinely growing genus factor without the ERH-dependent prescribed-prime bank. The proof applies to +3 integer rows, not prime-only rows (a selected progression can be nonreduced). It may generalize to other fixed shifts and prime bases with minor local changes; no such generalization is needed for the theorem stated here.

For a successful row write 2^n+3=D_n y². Every actual integral square divisor b² divides y², hence b≤y. Therefore b<sqrt((2^n+3)/(n²(log n)^B)), giving the displayed square-divisor cutoff. This does not prevent ordinary singleton square owners well below that near-root scale.

## 6. Stronger logarithmic endpoint with double-logarithmic loss (no initial growing pinning needed)

The recurrence can be solved without the multiplicative o(1) in (6), and the initial modulus can be fixed. This gives the stronger unconditional statement
    limsup_(n→∞) [ D_n (loglog n)^2 / (n² log n) ] > 0.         (8)
In particular there is a positive constant c and infinitely many actual integer rows n on which every square divisor b² satisfies
    b ≪ 2^(n/2) loglog n / (n sqrt(log n)).
The constant is not made effective here. Proof by contradiction to limsup zero supplies a positive constant independent of the chosen row, not merely a varying coefficient. Equation (8) implies the theorem above for every B<1.

Assume limsup in (8) were zero. Then for all n≥3 we have
    D_n ≤ C0 n² log n
with some finite C0≥1, by enlarging C0 to absorb finitely many initial rows. Fix once and for all a sufficiently large finite M0 so that the pointwise D_m>M whenever m≥M≥M0. Start with any residue, no selected primes, and apply §§1–2 indefinitely, *without stopping at successful rows*. The new prime existence uses only D_m>M≥P and remains valid at every step. Write A0=log M0, A_j=log M_j, B_j=log P_j as before. The inclusion-exclusion selection (3), now with j arbitrary, gives log m≤A_j+O(j+1). The product-sensitive upper bound becomes
    B_(j+1)≤ log D_m
             ≤ 2 A_j + O(j+1+log C0+log(A_j+j+1))
             ≤ 4 B_j + 2 A0 + O(j+1+log C0+log(A_j+j+1)).     (9)
Here A_j≤A0+2B_j by (2). All constants are absolute (the shift is fixed).

For clarity the additive error in (9) is summable after dividing by 4^(j+1). First use log(A_j+j+1)≤A_j+j+1 and A_j≤A0+2B_j, giving
    B_(j+1) ≤ C1 B_j + C2(A0+log C0+j+1)
for fixed absolute C1>1,C2. Solving this crude linear recurrence yields B_j≤C3(C1+1)^j with C3 depending only on the fixed C0,M0; hence log(A_j+j+1)=O_(C0,M0)(j+1). Substituting this back into (9),
    B_(j+1)≤4B_j+C4(j+1).
Since B0=0,
    B_j≤ C4 4^j ∑_(i=0)^(j−1)(i+1)/4^(i+1) ≪_(C0,M0)4^j.
Therefore
    A_j≪_(C0,M0)4^j.                              (10)
On the other hand P_j divides M_j and is a product of j distinct positive primes, so A_j≥log(P_j)≥log((j+1)!)≫j log(2j). In particular M_j→∞ and j=o(A_j).

At j=k take X=M_k^4. Exactly as before, there are ≫(X/M_k)2^(−k) = X^(3/4−o(1)) admissible actual rows in [X,2X], all with ω(D_n)≥k. The CRT inclusion-exclusion error 2^k is negligible since k=o(log X). All characters satisfy conductor≤X³ for sufficiently large X by the assumed global polynomial upper bound D_n≤C0 n² log n. The same Granville–Soundararajan approximation and actual-field injectivity remove at most X^0.1 exceptional rows. Without any small-prime pinning, Mertens' product gives on every surviving row
    L(1,χ_n) ≪ loglog X.
Pick one such n. From (1),
    D_n ≫ n² 4^k / (loglog X)^2.
By (10), 4^k≫_(C0,M0) A_k = (log X)/4. Since n∈[X,2X], this proves
    D_n (loglog n)^2 / (n² log n) ≫_(C0,M0) 1
along an unbounded sequence of actual rows. This contradicts the assumed limsup zero, proving (8).

The exact lower bound (8) does not require an unconditional bounded L-value theorem for these newly generated progressions. It uses only the ordinary classical Euler-product approximation outside a power-small exceptional set, for which the progression candidate count is sufficient. The earlier growing pinning proof remains a separate explicit way to reach every exponent B<1 and retains a bounded-tail description along the selected final rows. The stronger endpoint proof is shorter once the local selection invariant and product-sensitive modulus bound are in place.

## 7. Unconditional slow growing parity support on many actual rows at every large scale

There is a distinct no-contradiction corollary of the progression invariant. For every sufficiently large X there are X^(1−o(1)) actual integer rows n∈[X,2X] with
    ω(D_n) ≥ log^*X−O(1),
    D_n ≫ n² 4^(log^*X)/(loglog X)^2.              (11)
Here log^*x is the least number of iterated natural logarithms needed to reach ≤1; changing its conventional small endpoint changes only an absolute additive constant. The implied constants depend only on the fixed shift and initial modulus. Thus the genuinely growing genus factor is available unconditionally on near-full-power sets of rows at *every* sufficiently large scale, even without a global small-kernel assumption. The logarithmic endpoint (8) is stronger on an infinite subsequence but does not assert this frequency.

Fix M0 sufficiently large and iterate §§1–2 indefinitely, using only the unconditional fresh odd prime existence. For every j, P_j|M_j and P_j has j distinct primes; in particular log M_j≥log((j+1)!), so j=O(log M_j). Formula (3) gives m≤M_j(3+2·4^j)≤M_j^C for a fixed C. Trivially q≤D_m≤2^m+3 and (2) then yield
    A_(j+1)=log M_(j+1)≤A_j+2 log q ≪ M_j^C=exp(C A_j).
By enlarging C≥1, this is A_(j+1)≤exp(C A_j) for all j. Choose a fixed tower starting value T0 sufficiently large that A0≤T0/(2C), and set T_(j+1)=exp(T_j). Inductively if A_j≤T_j/(2C) then A_(j+1)≤exp(T_j/2)≤T_(j+1)/(2C), by the large choice of T0. Hence log M_j≤T_j/(2C), and M_j≤T_(j+1).

Choose a fixed integer C0 with T0≤exp^{∘C0}(1), so M_j≤exp^{∘(j+1+C0)}(1). For large X put L=log^*X and k=max(0,L−C0−5). From the definition of L, X>exp^{∘(L−1)}(1), and our bound gives M_k≤exp^{∘(L−4)}(1)<loglog X (in fact less than its triple logarithm). Thus the admissible count in [X,2X] is at least a constant times X/(M_k 2^k)−2^k=X^(1−o(1)), and every such row has ω(D_n)≥k≥log^*X−O(1).

For the subset with D_n≤X³, use the same GS approximation on conductor≤3X³ and injective fields, removing only O(X^.1) exceptional rows. Mertens gives L(1,χ_n)≪loglog X, and (1) proves D_n≫n²4^k/(loglog X)^2. For D_n>X³, this last bound holds automatically because 4^k=exp(O(log^*X))=X^{o(1)} and n≤2X. Thus after only a negligible deletion (11) holds on X^(1−o(1)) rows. No search over the distribution or ordinary/native status of primes has entered.

## 8. General fixed bases and signed shifts

The local and combinatorial argument is not special to +3. It gives the following version for any fixed integer base b≥2 and fixed nonzero signed integer c. Write D_n=sf(b^n+c) for large n. Put λ=0 if b is a prime power, or if b is odd and gcd(b,c)=1; put λ=1 for the remaining fixed-b cases. Then
    limsup_(n→∞) [ D_n (loglog n)^2 (log n)^(2λ−1) / n² ] > 0,    (12)
and at every sufficiently large scale X there are X^(1−o(1)) rows n∈[X,2X] satisfying
    ω(D_n) ≥ log^*X−O_(b,c)(1),
    D_n ≫_(b,c) n² 4^(log^*X) / ((log n)^(2λ)(loglog X)^2).     (13)
For λ=0 this is the same logarithmic endpoint and parity-support gain as +3; for λ=1 the endpoint still improves the general pointwise n²/(log n)^4 scale to n²/(log n (loglog n)^2) along infinitely many rows.

Here are the exact adaptations. Use the earlier pointwise theorem and its class-number proof for fixed composite bases, which gives a quadratic character χ_n of conductor ≍_(b,c)D_n, bounded field multiplicity (injectivity in the prime-base cases), and
    n 2^ω(D_n) ≪_(b,c) sqrt(D_n) L(1,χ_n) (log n)^λ.           (14)
The formula follows directly from its pre-trivial-L bound and genus argument; its fixed odd coprime base case has λ=0 by the rank-one valuation direction. For a prime power b=q0^g, apply the prime-base statement to exponent gn, stripping the fixed q0^v_q0(c) if necessary; the resulting exponent gn−v_q0(c) is asymptotic to gn, and the parity kernel changes by at most the fixed factor q0. This yields λ=0 and bounded multiplicity on the actual original exponent subsequence. For general even/composite bases, strip the fixed base-prime part as in that theorem; it changes the parity factor and field conductor only by a bounded fixed factor. The quadratic field character and multiplicity here are those already constructed and proved in that reference, not a new class-order claim.

The fresh-prime step now excludes q in the fixed set of primes dividing 2bc. Primes common to b and c have exactly their fixed v_q(c) for large m; all other prime factors of bc cannot occur in b^m+c. The discarded part of a squarefree D_m is at most the fixed product of primes dividing 2bc. From (14), the elementary L upper bound gives D_m≫_(b,c)m²/(log m)^(2+2λ), eventually greater than this fixed product times M whenever m≥M sufficiently large. Thus D_m cannot be supported on selected primes and discarded ones alone; there is a fresh odd q coprime to bc. Replace 2 by b in §1, use d=ord_q(b), w=v_q(b^d−1), and the identical LTE and linear-lift proof. All q-dependent modulus and exclusion bounds remain unchanged.

For (12) assume its limsup zero, giving D_m≤C0 m² log m for all sufficiently large m (and after enlarging C0 all relevant rows). The exact recurrence in §6 is unaffected, while (14) yields D_n≫ n²4^k/((log n)^(2λ)(loglog X)^2). With A_k≪4^k this contradicts limsup zero in (12). The conductor range for Euler approximation is still polynomial under the assumed upper bound, and bounded field multiplicity merely multiplies the exceptional row count by a fixed constant. For (13) the tower majorant of §7 uses q≤|b^m+c|, whose logarithm is O_(b,c)(m), and all subsequent counts and exceptional deletions are the same; the (log n)^(2λ) loss comes exactly from (14). Thus both results are unconditional with no assertion of squarefree recurrence.
