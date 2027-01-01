# Odd-prime even-plus squarefree kernels: fixed-index exclusion and smooth-ray class-order saturation

*AI-assisted research note, 1 January 2027; no priority claim. Uses classical Siegel finiteness and elementary local arguments, together with the [primitive-unit classification](prime-unit-shifts-elementary-pell-indices.md). All results concern actual kernels, not fixed-shift squarefree infinitude.*

## Part I. Uniform exclusion of fixed proper class-index defects

Let q≥3 be odd prime, m≥1, q^(2m)+1=D B² with D>2 positive squarefree. Put K=Q√D. The prime q splits in K (B²D≡1 modq), and let P be the oriented prime dividing λ=1+B√D. The exact ordinary class order d of P divides 2m. We show:
1. d∤m, hence k=2m/d is ODD and d even.
2. For every fixed odd k>1, only finitely many pairs (q,m) satisfy exact index 2m/d=k, with NO fixed-q assumption. Equivalently every proper class-index loss bounded by any fixed constant is absent outside a finite set across all odd prime bases and exponents, except the explicit D=2 field excluded above. This does not assert d=2m eventually, since the proper index can grow unboundedly.

### 1. Exact order parity and norm-unit inputs

Write x=q^m, ε=x+B√D. It is an integral norm−1 unit. Since x odd, x²+1≡2 mod8; B odd and D≡2 mod8, so O_K=Z[√D]. By the linked elementary prime-power Pell argument, ε is the full fundamental unit for D>2. Recall briefly: if ε=η^t in this order with η>1 fundamental, then norm−1 forces t odd and normη=−1. Its positive integer real coefficient x0 divides x (trace of odd powers is x0 times integral polynomial). If x0=1, D times square radical coefficient equals2, forcing D=2. Otherwise x0≥q and is q-power. At q, η/η' unit and trace-zero order t0=1 because q|x0; unramified local LTE gives v_q(x_t/x0)=v_q(t), while sinh ratio x_t/x0>t if t>1. As both are pure q-powers this is impossible, so t=1. Thus full units are ±ε^j.

The ideals of λ and β=ε+1 are
    (λ)=P^(2m),       (β)=P^m P_2 ,
where P_2 is the unique ramified prime above2. Indeed Norm λ=−q^(2m), trace2 prime-to-q, so only one q orientation. Norm β=2q^m, and β≡λ modq since x≡0, so it uses the same orientation with exponent m; ramified P2 exponent1. Hence [P]^m=[P_2]^−1. The class of P2 has order2 and is NONTRIVIAL: if principal generator η2, then Norm η2=±2 and η2²/2 is a totally positive norm-one unit, hence ε^(2j) because Nε=−1. Thus (η2/ε^j)²=2, forcing K=Q√2, excluded. Therefore d|2m but d∤m. Writing k=2m/d gives k odd, d even (since k|m). If k>1 necessarily k≥3.

### 2. Actual trace equation for any fixed proper index

Take a principal generator γ of P^d, integral and nonrational (since its ideal is supported on a single split prime). Its norm is ν q^d=ν y², ν=±1, y=q^(d/2) positive integer≥q, and x=q^m=y^k. Equality of principal ideals gives
    λ=σ γ^k ε^j ,  σ∈{±1}, j∈Z .
Replace γ by a unit multiple ε^a and adjust j modulo k to normalize |j|≤(k−1)/2. Then ν=(-1)^(j+1) by norms (ν^k=ν). Fix k,j,σ; only finitely many j,σ occur for fixed k. As y→∞ use ε=x+√(x²+1)=2x(1+O(x^−2)), λ=1+√(x²+1)=x(1+x^−1+O(x^−2)). In the positive √D embedding,
    γ = C y^(1−j) (1+O_{k,j}(y^−k)),    C=σ 2^(−j/k),
because k odd and γ^k=σ λ ε^(−j).
Conjugate γ'=ν y²/γ gives trace integer T=γ+γ' with
    T = C y^(1−j) + ν C^−1 y^(1+j) + O_{k,j}(y^(1+|j|−k)).
If j=0, ν=−1 and C=σ, leading terms cancel, so T=O(y^(1−k)) and hence T=0 for large y. A rationally trace-zero γ would have γ'=-γ and equal ideal valuations at both q embeddings, inconsistent with (γ)=P^d. Thus j=0 gives only bounded y. If j≠0 the dominant term A y^l has l=1+|j|≥2, A=ν C^-1 if j>0 and C if j<0, nonzero real algebraic with A^k=±2^|j|. Its degree is k/gcd(k,|j|)≥3: reduce exponent fraction, use Eisenstein for the corresponding pure power of2 and Bezout of numerator and denominator. Since k odd and 0<|j|<k, this degree is at least3. If |j|=1 the other term is a fixed algebraic constant A0; if |j|>1 it tends0 (put A0=0). The trace equation yields T=A y^l + A0 + O(y^−δ0) for some fixed δ0>0 (indeed max error terms have negative exponents since |j|≤(k−1)/2 and k≥3). Constants depend only on fixed k,j,σ, not q,D,m.

### 3. Uniform moving-q proof via points at infinity and Siegel

For any nonzero j in the finite range, define P_k(T,N) by P_0=2, P_1=T, P_i=T P_(i−1)−N P_(i−2); it is trace of the k-th power at trace T and norm N, monic in T of degree k, with terms c_i T^(k−2i) N^i. Define Q_(j,σ)(X) as the rational polynomial
    Tr_{Q(√(X²+1))/Q(X)} [ σ(1+√(X²+1))(X+√(X²+1))^(−j) ].
It is in Z[X] because (X+√(X²+1))^−1=−X+√(X²+1), so either signed integer power uses no denominators; expand and replace squared radical by X²+1. For j≠0 its degree is l=1+|j|, with leading coefficient A^k=±2^|j| by the two embedding asymptotics above (one dominant distinct degree). Then EVERY actual (T,y) is an integral point of the fixed affine curve
    P_k(T, ν y²) = Q_(j,σ)(y^k).
Consider coordinates z=1/y, w=T/y^l. Multiply the equation by z^(lk), obtaining a polynomial F(z,w)∈Q[z,w], since lower trace monomials contribute factors z^(2i(l−1)). At z=0,
    F(0,w)=w^k−A^k .
This polynomial has k distinct nonzero roots over C. In particular (0,A) is smooth on F=0, partial derivative w nonzero; every root is smooth, and z is local parameter there.

If there were infinitely many unbounded positive y with the actual trace relation for fixed k,j,σ, choose a Q-irreducible component of this transformed curve containing infinitely many of the rational points (z,w); their limit is (0,A), by trace asymptotic, so the component contains this point. Such a component must be geometrically irreducible: otherwise its absolute components are conjugate, and every rational point on one lies on all its conjugates, a finite set of intersections of distinct plane curves (after reduced factorization). Its Q-defined equations now show it contains every algebraic conjugate (0,A') of A, at least three distinct smooth points of F=0. These are distinct nonsingular places on its normalization, and each has y=1/z a pole, hence lies above infinity of the ORIGINAL affine integral (T,y) model. The substitution is birational over Q on y≠0. Thus the normalization of the original geometric irreducible component has at least three points at infinity.

By classical Siegel integral-point finiteness (e.g. Vojta, *Diophantine Approximation and Nevanlinna Theory*, https://math.berkeley.edu/~vojta/cime/cime.pdf , statement of Siegel theorem for affine curves with at least three points at infinity), the original integer (T,y) points are finite. Passing through normalization does not lose integral-point applicability: remove the finite singular locus, the normalization is finite over the affine component, and its additional coordinate functions integral over the old ring after inverting a fixed finite denominator yield rational values S-integral in a fixed S at rational lifts. Thus the normalized curve finiteness applies even if the original affine component singular. This contradiction proves finitely many y uniformly over any q,m. Bounded y gives finitely many q and d (since y=q^(d/2)), and m=kd/2 fixed by those. The finite choices of j,σ complete the result.

This proof uses deep but standard ineffective Siegel, not an effective bound in moving k. It avoids any assumption on y being a prime power beyond the initial realization, so the fixed-index integral-curve conclusion is uniform in the odd prime base.

### 4. Alternate fixed-q direct S-adic approximation

For fixed q, the trace formula itself suffices by the S-adic Subspace theorem. Consider integer vector v=(T,y^l,1), y a q-power. At the real place use independent algebraic linear forms X_1−A X_2−A0 X_3, X_2, X_3. At q use the independent coordinate forms. The product of absolute values at these two places is ≪y^−δ0 y^l · y^−l = y^−δ0, since |T|_q≤1. The vector's arch norm is ≍y^l and last coordinate1 makes it primitive. Thus the normalized product is below the Subspace theorem threshold with any positive exponent smaller than δ0/l for large y. It places all such vectors in finitely many proper rational linear subspaces. An infinite sequence in one relation aT+b y^l+c=0 necessarily a≠0 (else variable y forces b=c=0), and dividing by y^l in the limit gives A=−b/a rational, contradiction. This is an independent proof for fixed q; Siegel above gives uniform moving q.

### Scope

The dyadic q2 case has a separate exact all-index elementary theorem already in repository (fermat-universal-dyadic-maximal-class-order.md), and the basic parity-kernel lower bound even for odd q was already known (shifted-powers-pointwise-square-kernel.md); the linked elementary odd-q primitive-unit theorem improves its approach. This new assertion treats the exact maximal-order class index in odd-prime even-plus fields, excludes all fixed proper index classes uniformly, but leaves the unbounded-index branch. In particular if d is a proper divisor of 2m, this only forces k=2m/d to grow along an infinite defect family, not a stronger lower bound for d or a general squarefree result. D2 is explicitly excluded because it has different primitive-unit and ramified-prime behavior. 

## Part II. Local saturation on smooth index rays

Fix odd prime q and m≥1, q^(2m)+1=D B² with D positive squarefree. Exclude D=2 for the moment; D>2 then follows (D=1 impossible). Set K=Q√D, full primitive norm−1 unit ε=q^m+B√D, λ=1+B√D of norm −q^(2m). As proved in the Part I, q splits and its oriented prime P|λ has class order d dividing 2m but not m; k=2m/d is ODD and divides m, d even. There is an integral generator γ of P^d, necessarily unit at the other q-place, and
    λ=σ γ^k ε^j,   σ=±1, j∈Z.
Let d0=ord_q(2), t0=(q−1)/d0, and w=v_q(2^(q−1)−1)≥1. Define the fixed prime menu
    S_q = {q} ∪ {odd primes ℓ: ℓ|d0}
and constant
    C_q = q^(w−1) ∏_(odd ℓ|d0) ℓ^{v_ℓ(t0)} .
For m>w, the S_q-primary part of k is at most C_q. In particular, with m_S=∏_(ℓ∈S_q) ℓ^{v_ℓ(m)}, the true class order satisfies
    d ≥ 2 m_S/C_q.

### 1. Exact local tame and wild restrictions on k

Work at the q-UNIT place of λ. The embedding of a=B√D satisfies a²=1+q^(2m) and a≡1 modq (the other place gives a≡−1). Hensel, or the equation (a−1)(a+1)=q^(2m) with a+1 q-unit, gives a≡1 modq^(2m). Hence
    λ=1+a≡2 modq^(2m),   ε=q^m+a≡1 modq^m,
and v_q(ε−1)=m exactly. Reducing the ideal relation modulo q yields 2=σ γ^k; because k odd, σ itself a kth power. Thus
    2∈(F_q^×)^k,  gcd(k,q−1)|t0.
Indeed the kth-power subgroup in a cyclic group of order q−1 has index gcd(k,q−1), and 2 lies in it iff its order d0 divides (q−1)/gcd(k,q−1). For a prime ℓ|d0, v_ℓ(t0)<v_ℓ(q−1), so min(v_ℓ(k),v_ℓ(q−1))≤v_ℓ(t0) forces v_ℓ(k)≤v_ℓ(t0). This bounds precisely the odd primes in the tame part of S_q. For primes dividing q−1 but NOT d0, the condition may fail to bound their full valuations in k; no such extra bound claimed.

For wild q, use the standard q-adic log on local units after removing Teichmuller torsion. We have v_q(log 2)=w, since log(2^(q−1)) has valuation w and q−1 unit (q odd, log/exp valid on 1+q Z_q). Also λ/2≡1 mod q^(2m) so logλ=log2+O(q^(2m)), and v_q(logε)=m. Taking log of the same local relation,
    k logγ = logλ−j logε .
Because m>w and j integer, right side has exact valuation w. The left logγ is nonzero and in q Z_q (γ a unit in Q_q); consequently v_q(k)≤w−1. This proves the claimed S-primary bound. Since k|m and its outside-S part divides the outside-S part m/m_S, we have k≤C_q m/m_S and d=2m/k≥2m_S/C_q.

### 2. Quartic and mixed-smooth kernel bounds

Quadratic genus theory implies h_K≥c d·2^{ω(D)}: the image of a cyclic order-d subgroup in Cl/Cl² has size at most two, hence index of that subgroup at least half the genus group size; for squarefree D≡2mod4 and norm−1 unit, the genus size differs from 2^ω(D) by at most absolute factor. The regulator R_K=log ε ≍ m log q exactly. Real quadratic class-number formula with discriminant 4D and elementary L(1,χ) upper ≪log(2D) gives
    √D log(2D) ≫ C_q^−1 m m_S log q · 2^{ω(D)}.
For fixed q this implies
    D ≫_q 4^{ω(D)} m² m_S² / (log(2m))² .
To justify replacing logD uniformly, use 4^ω(D)≪D^(1/2) with absolute constant (all prime factors ≥17 contribute factor≤sqrt(p), finite small factors absorbed). Since m_S≤m, if D>m^8 the claimed bound already follows with margin. Otherwise log(2D)≪log(2m). In particular without the genus factor any actual square divisor b²|q^(2m)+1 obeys
    b ≪_q q^m log(2m)/(m m_S).
This is a real pointwise upper-tail improvement whenever m_S grows. It is not a generic squareowner absence statement.

If the outside-S part m/m_S is bounded by a fixed constant, k is bounded by C_q times that constant. The uniform fixed-index Siegel theorem of Part I excludes each odd k>1 beyond finitely many rows, so ultimately k=1 and d=2m exactly throughout this smooth-ray family. In particular for **every fixed odd q**, including any Wieferich q to base2, on m=q^a with a→∞ the class order is exactly 2m for all sufficiently large a. More generally on all m supported in S_q with m→∞. If w=1 and all primes dividing m lie in S_q with t0 coprime to those tame factors, the local bound alone gives k=1 as soon as m>w. In the exact full-order rays,
    D ≫_q 4^{ω(D)} m⁴/(log(2m))²,
    b ≪_q q^m log(2m)/m²
for every actual b square divisor root. This improves the elementary regulator-only quadratic kernel bound by a full m² on those rays. No uniform threshold over q claimed (C_q can vary); the fixed-index exclusion was uniform but the S-primary constant is not.

Finally D=2 gives only finitely many rows for each fixed q: the norm−1 Pell trace q^m of (1+√2)^t has index t bounded by (q+1)/2 via the odd-q local minimal trace zero and exact LTE argument already checked in the linked elementary prime-power regulator proof. Thus the D=2 exception does not interfere with the eventual S-smooth-ray statements.

No solution of fixed-shift squarefree infinitude: these are genuine class-order and large-square-divisor restrictions on the actual rows, including full order on multiplicative subrays, but smaller isolated squareowners remain possible.