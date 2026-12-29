# Ridout separation of actual proportional factor clusters in shifted powers

AI-assisted partial result, 29 December 2026. Classical and unconditional. We prove two direct arithmetic restrictions on actual integer factorizations of B^n+c with fixed B≥2, fixed nonzero c, and any fixed total multiplicity. The factors may be prime or composite. The second result applies to an arbitrary isolated square divisor with an even number of tightly clustered companion factors. Section 5 gives a sharper law for superlinear rational-power profiles. None asserts that all unknown square owners have a cluster profile.

## 1. Ridout input

For each fixed positive real algebraic irrational α, finite set of primes S, and ε>0, Ridout's theorem gives a positive constant c_(α,S,ε) such that, for every reduced nonzero rational a/b (b>0), with H=max(|a|,b),

    |α−a/b| ∏_{l∈S}|a|_l |b|_l ≥ c_(α,S,ε) H^(−2−ε).

This lower bound follows from the finite-exception form by decreasing the constant over the finite exceptional set. If a/b stays in a fixed compact subinterval of the positive real line and either a or b is S-supported, the product is at most the reciprocal of that numerator or denominator, which is comparable to H. Thus the absolute approximation error is bounded below by a constant times H^(−1−ε). We may replace reduced H by an upper bound for the unreduced height; reduction never increases it, and preserves S-support of an initially S-supported numerator or denominator. For rational α a/b≠α, the elementary denominator bound |α−a/b|≥1/(b den(α)) supplies the same conclusion. We address equality separately.

Input: D. Ridout, *Rational approximations to algebraic numbers*, Mathematika 4 (1957), 125–131, https://doi.org/10.1112/S0025579300001182. The normalized p-adic form used here is also stated in J.-H. Evertse, *Quantitative versions of the Subspace Theorem and applications*, and the classical statement (not its explicit threshold) in https://math.mit.edu/~drew/abc-lean/index.html, lines 802–812.

## 2. All factors in one proportional cluster

Fix κ>0 rational, positive rational ratios a_1,...,a_j, positive integer exponents e_i with E=Σe_i≥2. Assume either c>0, or E≥3. Consider actual solutions

    B^n+c = κ ∏_{i=1}^j s_i^(e_i),

where s_i are positive integers, and let Q be a positive integer tending to infinity along the solutions. Set δ_i=s_i/a_i−Q and D=1+max_i|δ_i|. For every fixed ε∈(0,1), there exists a constant C>0 depending only on the fixed data and ε such that for all sufficiently large Q,

    D ≥ C Q^((1−ε)/2).                                     (1)

In particular no such profile can hold on infinitely many solutions with D≤Q^(1/2−η) for any η>0. The center Q can be any one of the actual factors (and a repeated owner if its exponent is ≥2).

Proof. If D≥Q/10 the conclusion is immediate. Otherwise every Q+δ_i is comparable to Q. Put A=κ∏a_i^(e_i)>0 (fixed rational), and define the weighted arithmetic and geometric means

    M=Q+(1/E)Σ_i e_i δ_i,    G=(∏_i (Q+δ_i)^(e_i))^(1/E).

Since a_i are fixed rational and s_i,Q integers, M has denominator dividing a fixed integer L. The standard second-order Taylor estimate for log(1+x) near zero gives

    log(G/Q)=(Σ e_i δ_i)/(E Q)+O_E(D²/Q²),
    G=M+O_E(D²/Q).

Here and below the range |δ_i|≤Q/10 gives uniform Taylor constants. Also G=(B^n/A)^(1/E)(1+c/B^n)^(1/E), and B^(n/E) is comparable to Q from the actual product equality. Split n=Et+i, 0≤i<E. Put α_i=(B^i/A)^(1/E)>0, one of finitely many fixed algebraic numbers. Then

    |M/B^t−α_i| ≪ (D²+1)/Q².                               (2)

Indeed G/B^t=α_i+O(B^(−n)) and E≥2. The rational M/B^t has denominator dividing L B^t; its numerator and denominator before reduction are both O(Q), and its denominator is supported on a fixed finite set of primes. It stays in a fixed compact positive interval. If α_i is irrational, §1 gives |M/B^t−α_i|≫Q^(−1−ε).

If α_i is rational, the same lower bound holds unless M/B^t=α_i exactly. When c>0, equality would give G>M, contradicting weighted AM–GM. For c<0 and E≥3, equality would imply

    0<log(M/G)=−(1/E)log(1+c/B^n)=O(Q^(−E)).

If all δ_i equal, M=G, impossible. Otherwise the δ_i lie in a fixed rational lattice (since the a_i are fixed); hence the weighted variance Σ e_i(δ_i−(M−Q))² is bounded below by a strictly positive constant depending only on the fixed data. Put u_i=(δ_i−(M−Q))/M. Then Σe_i u_i=0 and |u_i|<1/2. The inequality log(1+u)≤u−c0 u² on |u|≤1/2 gives log(M/G)≫Q^(−2). This contradicts E≥3 for large Q. Thus equality cannot occur. Combining the lower bound with (2) and D≥1 proves (1). ∎

The restriction for c<0,E=2 is necessary in general: B^(2t)−1=(B^t−1)(B^t+1) gives a cluster of bounded spread. The positive sign c=1 relevant to Fermat plus rows has no restriction besides E≥2.

## 3. Companions in a proportional cluster, owner outside it

Fix m≥1, κ>0 rational, positive rational ratios a_j, and positive integer companion multiplicities e_j with Σe_j=2m. Suppose actual integer q≥1 and positive integers s_j satisfy

    B^n+c = κ q² ∏_j s_j^(e_j).

The integer q is an arbitrary actual square divisor; no relation between q and the companion center is required. Let T≥1 be an integer (the companion center) and let δ_j=s_j/a_j−T, D=1+max_j|δ_j|. For any ε∈(0,1), if q is sufficiently large depending only on the fixed data, then

    T^(1−mε) ≪ q^(1+ε) D^(m+1).                           (3)

The implied constant depends on the fixed data and ε, not the solution. In particular, on an unbounded sequence of q and n with D=exp(o(n)),

    liminf (log q)/n ≥ (log B)/(2(m+1)).                   (4)

Thus if a genuine isolated square owner has subexponential size in n, its fixed even number of ordinary companion factors cannot form a fixed proportional cluster of subexponential deviations. For two companions, the lower exponent is (log B)/4, including the case where only their difference, not their relation to the owner, is controlled.

Proof. If D≥T/10, (3) is immediate on adjusting the constant because m≥1 and q≥1. Otherwise put A=κ∏a_j^(e_j) and define the monic polynomial, with row-dependent rational coefficients,

    P(X)=∏_j (X+δ_j)^(e_j),  deg P=2m.

All δ_j belong to a fixed rational lattice. Expand the analytic branch about z=0,

    ∏_j (1+δ_j z)^(e_j/2)=Σ_{k≥0} b_k z^k, b_0=1.

For k≤m, b_k is a rational polynomial of total degree k in δ_j with coefficients and denominators depending only on the fixed multiplicities. Thus b_0,...,b_m belong to a fixed rational lattice. For |z|=1/(2D), every factor is on a fixed compact disk about 1, all branches analytic and positive at zero, so the entire product is uniformly bounded and Cauchy's estimate gives |b_k|≪_m (2D)^k for all k. The polynomial part

    H(X)=Σ_{k=0}^m b_k X^(m−k)

has coefficient denominators dividing a fixed integer L. At T with D<T/10, the convergent tail gives

    sqrt(P(T)) = H(T)+O_m(D^(m+1)/T).                       (5)

If necessary decrease the fixed threshold D/T below 1/10 (the complementary range is again trivial in (3)). Then H(T) and sqrt(P(T)) are positive and comparable to T^m, uniformly, by (5) and positivity of the factors. In particular H(T)≠0.

Split n=2t+i, i∈{0,1}, and set α_i=√(A/B^i)>0. From the actual equality and (5),

    |B^t/(q H(T))−α_i| ≪ D^(m+1)/T^(m+1) + 1/(q² T^(2m)).  (6)

To see this, B^t = α_i q sqrt(P(T)) sqrt(1−c/(A q²P(T))). For sufficiently large q, the last square root is 1+O(1/(q² T^(2m))) uniformly, and division by qH(T) gives (6). The rational on the left has unreduced representation (L B^t)/(q L H(T)), with numerator supported on the fixed primes dividing LB. Both numerator and denominator have size O(q T^m), and the quotient is in a fixed compact positive interval. By §1, if α_i irrational the error is ≫(q T^m)^(−1−ε).

For rational α_i, the same lower bound is valid for unequal fractions. In the equality case B^t=α_i q H(T), squaring and multiplying by B^i gives B^n=A q² H(T)^2. Subtracting the actual equation yields

    c=A q² (P(T)−H(T)^2).

Since A fixed rational and the denominators of P(T), H(T) divide fixed integers for integer T, there exists fixed positive integer L' such that L' A(P(T)−H(T)^2)∈Z for every row. Thus q² divides L'c, contradicting sufficiently large q. Exact equality is excluded for either sign of c.

Combine the lower bound with (6). Since ε<1, the error term (q T^m)^(−2) is negligible relative to (q T^m)^(−1−ε) for large q. Rearrangement yields (3).

To deduce (4), if D≥θT for any fixed sufficiently small θ>0 on a subsequence, then T≪D=exp(o(n)) and each s_j≪D; hence the actual equality gives log q≥ n(log B)/2−o(n). On the remaining rows T dominates D by this fixed factor, all companion factors are comparable to T, and

    log q + m log T = n(log B)/2 + O(1).

Taking logs in (3) gives (1−mε) log T ≤ (1+ε) log q + (m+1)log D+O(1). Substitute the previous identity and let ε decrease to zero (first take the liminf along n for each fixed ε); this yields (4). ∎

## 4. Scope in native Fermat rows

For a fixed dyadic seed B=2^(2^s), fixed ordinary seed multiplier κ>0, and odd prime rank r, the actual full row B^r+1 may have a native owner q of depth two and a fixed even number 2m of exact-once native companions. If their indices are fixed proportional ratios up to exp(o(r)) discrepancies in the primes themselves (in particular discrepancies polynomial in r), (4) requires q≥exp((log B)r/(2(m+1))−o(r)). This rules out all such configurations with log q=o(r) without any prime-distribution or Wieferich assumptions. Section 2 gives a stronger square-root-scale separation when the repeated owner itself lies in the same proportional cluster.

These are actual profile restrictions, not a claim that arbitrary simple companions cluster or that arbitrary square owners have subexponential size. The proof uses classical Ridout with fixed algebraic targets, not effective or moving targets, and does not solve fixed-shift squarefree infinitude.

## 5. Superlinear power-proportional profiles

There is a sharper separation when every other factor is near a fixed superlinear power of an actual integer factor T, even if the powers are fractional. Fix κ>0 rational, integer e_0≥1, fixed positive rationals a_j and fixed positive integer e_j, and fixed rational exponents λ_j>1. Assume

    B^n+c=κ T^(e_0) ∏_j s_j^(e_j),    T,s_j∈Z_{>0},

with T→∞. Define λ=min λ_j and D=1+max_j |s_j/a_j−T^(λ_j)|. For each fixed ε∈(0,min(1,λ−1)), all sufficiently large T satisfy

    D ≫ T^(λ−1−ε).                                        (7)

The constant depends only on fixed data and ε. In particular, if T is an actual repeated owner, a fixed menu of superlinear rational powers cannot describe all its companions to errors T^(λ−1−η) for any η>0. Unlike §2, there is no rational lattice assumption for the deviations.

Proof. Write δ_j=s_j/a_j−T^(λ_j), A=κ∏ a_j^(e_j), E=e_0+Σ e_j λ_j>λ. If D≥T^λ/10 then (7) is immediate. Otherwise

    B^n+c=A T^E ∏_j (1+δ_j/T^(λ_j))^(e_j)
           = A T^E (1+O(D/T^λ)),

and B^(n/E) is comparable to T. Choose a fixed positive integer L such that E L=D_0 is a positive integer, and split n=D_0 t+i, 0≤i<D_0. Let α_i=(B^i/A)^(1/E)>0. Since E>λ, the preceding equality gives

    |T/B^(L t)−α_i| ≪ D/T^λ + T^(−E).

The rational on the left has numerator and denominator O(T), denominator supported on primes of B, and stays in a compact positive interval. Each α_i is a fixed real algebraic number. If irrational, Ridout (§1) gives ≫T^(−1−ε). If rational, the same lower bound follows from the elementary denominator argument unless T/B^(Lt)=α_i.

In the latter case, raising to E (all numbers positive and rational powers taken in the positive reals) gives B^n=A T^E. Write E=D_0/L and let M be a fixed positive integer clearing the denominators of both A and κ. Raising to L and taking valuations at any rational prime l shows

    v_l(M B^n)=v_l(MA)+E v_l(T) ≥ e_0 v_l(T).

Indeed v_l(MA)≥0, and E>e_0. Thus T^(e_0)|M B^n. It also divides M(B^n+c) by the actual factorization. Consequently T^(e_0)|M c, which is impossible for sufficiently large T. Thus the exact rational target is excluded for either sign of c. Comparing the lower and upper approximation bounds, and noting E>λ>1+ε, proves (7). ∎

This also covers exact power-lock menus without any assumption on the relative size of a repeated owner and the other factors beyond the stated superlinear profile. When λ=2, deviations must be at least T^(1−o(1)), much stronger than a bare fixed algebraic relation exclusion. For λ>2 the exponent rises correspondingly. It remains a profile restriction, not an assertion that arbitrary companions have a superlinear proportional relation.
