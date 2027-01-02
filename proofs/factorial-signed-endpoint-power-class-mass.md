# Independent factorial valuation-mass obstruction to rational power endpoint classes

1 January 2027. AI-assisted partial proof. Companion to the actual ordinary owner-radix near-full recurrence/Hankel result (11:30). This does not use the Bugeaud–Laurent lower bound on heights. It is an independent exact restriction on the power class of the rational endpoint ratio of a real full/near-full digit recurrence, as well as on any actual signed binomial endpoint equation. It remains a scoped profile exclusion: no argument forces an arbitrary cofactor into the forbidden power classes.

## 1. General exact endpoint identity and inequalities

Let F=n!, p>n prime, m≥1, and A,B,C nonzero integers satisfying

    C F = A p^m + B,     R=−B/A∈Q^*.

Write h(R)=log max(|numerator|,positive denominator) in lowest terms. Since CF≠0, R≠p^m. All inputs may move with n. The following inequalities are necessary, independent of the size of C.

(a) For every odd prime ℓ|m for which R∈Q^ℓ (including signed powers, since ℓ odd),

    Σ_(q≤n prime, q≠ℓ, q not≡1 modℓ) v_q(F) log q
        ≤ log|A| + (m/ℓ)log p + h(R)/ℓ + log 2.         (1)

Moreover uniformly over arbitrary moving odd prime ℓ,

    Σ_(q in left bank) v_q(F) log q
        ≥ (1/ℓ+1/6−o(1)) log F.                        (2)

In particular if m log p ≤log F+o(log F), then any such odd power class requires log|A|+h(R)/ℓ ≥(1/6−o(1))log F.

(b) If m even and R is a negative rational square,

    log|A| ≥(1/2−o(1))log F.                            (3)

(c) If 8|m and R is a rational eighth power,

    (1/2−o(1)) log F
        ≤ log|A|+(m/4)log p+h(R)/4+log 2.              (4)

In particular under the same upper bound on m log p, such a class requires log|A|+h(R)/4 ≥(1/4−o(1))log F.

(d) If 4|m and R is a rational fourth power, define χ=χ_(−4), the nonprincipal quadratic character modulo four, and fixed

    S=Σ_(q odd prime) χ(q) log q/(q−1),  λ=(log 2−S)/2>0.

Then

    (1/2)log F + λ n+o(n)
        ≤ log|A|+(m/2)log p+h(R)/2+2log 2.             (5)

Consequently when m log p ≤log F+o(n), such a fourth class requires log|A|+h(R)/2 ≥(λ−o(1))n. The fourth-power result is a linear-n refinement, while (1)–(4) operate on the larger n log n scale.

## 2. Elementary local valuation transfer to one factor

For (a) write R=(u/v)^ℓ with coprime nonzero integer u and positive integer v, k=m/ℓ, a=vp^k and b=u. Then

    v^ℓ C F=A(a^ℓ−b^ℓ),  h(u/v)=h(R)/ℓ.

For each prime q≤n, p is a q-unit and u,v coprime, so a,b cannot both be divisible by q. If q divides either u or v the difference a^ℓ−b^ℓ is a q-unit, giving v_q(F)≤v_q(A) (the factors v^ℓ and C on the left only increase its valuation). For q∤uv, q≠ℓ and q not≡1 modℓ, the group F_q^* has unique ℓth-root inversion because gcd(ℓ,q−1)=1. Thus divisibility of a^ℓ−b^ℓ implies a≡b modq and the other factor Σ a^(ℓ−1−i)b^i is a q-unit: it reduces to ℓ b^(ℓ−1) nonzero. The valuation of the power difference therefore equals v_q(a−b), including zero cases (the word zero here means valuation 0, not the integer difference). This yields for every q in the indicated bank

    v_q(F) ≤ v_q(A)+v_q(a−b).

The integer a−b≠0 follows from CF≠0. Summing log weights gives (1), since log|a−b|≤k log p+h(u/v)+log2. Both signs of u are allowed.

For (b) write R=−(u/v)^2, k=m/2; then v² C F=A((vp^k)^2+u²). At every prime q≡3 mod4, q≤n, the sum of squares is a q-unit: if neither input is divisible by q, −1 is not a quadratic residue; if one is divisible, the other is not. Thus v_q(F)≤v_q(A) and summing the fixed progression factorial mass proves (3).

For (c), R=(u/v)^8 and k=m/8. At each q≡3 mod4, q≤n, if both a=vp^k,b=u are units then gcd(8,q−1)=2, so a^8−b^8 divisible by q implies a²≡b² modq. The residual factor a^6+a^4b²+a²b^4+b^6 reduces to 4b^6 nonzero; thus v_q(a^8−b^8)=v_q(a²−b²). The same equality holds when one input is a q-nonunit. The exact endpoint equation v^8 C F=A(a^8−b^8) hence transfers all the bank's factorial valuation, minus at most v_q(A), to the quadratic difference of height ≤(m/4)log p+h(R)/4+log2. Summing proves (4).

For (d) use R=(u/v)^4, k=m/4, same a,b. At every odd q≤n with q≡3 mod4 the factor a²+b² is a q-unit exactly as in (b). At q=2, if both a,b odd the factor a²+b² has valuation 1; otherwise one is even, one odd, and its valuation is 0. With v^4 C F=A(a²−b²)(a²+b²) this gives the inequality

    v_q(F) ≤ v_q(A)+v_q(a²−b²)+1_(q=2)

on the entire bank consisting of 2 and odd q≡3 mod4. The quadratic difference is nonzero and has height ≤(m/2)log p+h(R)/2+log2. The refined bank mass in §4 proves (5).

## 3. Uniform moving odd-prime mass and the constant 1/6

For a fixed odd prime ℓ, the standard PNT in reduced progressions and Legendre give

    Σ_(q≤n prime, q≡1 modℓ) v_q(n!) log q
          = (1/(ℓ−1)+o_ℓ(1)) log(n!).

Indeed v_q(n!)=n/q+O(n/q²+1) for q prime, and the log-weighted sum of these errors is O(n); partial summation of the fixed-progression PNT gives Σ log q/q=(1/(ℓ−1)+o(1))log n.

For arbitrary growing ℓ we only require an upper bound on this excluded mass. Since v_q(F)≤n/(q−1), restrict first to q≤ℓ². Write q=1+kℓ, 1≤k≤ℓ; summing even over all k gives

    Σ_(q≤min(n,ℓ²), q≡1 modℓ) log q/(q−1)
        ≪ (log(2ℓ))²/ℓ.

For q>ℓ², Montgomery–Vaughan's Brun–Titchmarsh theorem (H. L. Montgomery and R. C. Vaughan, The large sieve, Mathematika 20 (1973), 119–134, https://doi.org/10.1112/S0025579300004708) gives π(t;ℓ,1)≤2t/((ℓ−1)log(t/ℓ))≤4t/((ℓ−1)log t) for t≥ℓ². Partial summation with weight log t/(t−1), whose derivative is O(log t/t²), bounds the remaining sum by O(log(2n)/(ℓ−1)). This is uniform, and absent when ℓ²>n. Thus the excluded valuation mass is o(logF) whenever ℓ→∞ (if ℓ>n it is exactly zero). The single omitted q=ℓ has weight ≤n logℓ/(ℓ−1)=O(n) uniformly, or zero for ℓ>n.

For fixed ℓ the bank mass ratio minus 1/ℓ tends to

    1−1/(ℓ−1)−1/ℓ ≥1/6    (minimum ℓ=3).

For ℓ→∞ that difference tends to 1 by the preceding uniform estimate. This proves (2) uniformly: otherwise choose a violating sequence, pass to either a bounded ℓ (then fixed subsequence) or diverging ℓ. The standard fixed-progression mass argument also gives the half-logF estimates used in (3)–(4).

## 4. Refined fourth-power bank mass (previous character identity)

This is the same elementary character refinement used for factorial p^4−1 in published proofs/factorial-root-block-rotation.md, now transferred to arbitrary signed rational endpoints by §2.

The fixed character PNT implies the conditionally convergent sum Σ χ(q)log q/q. For Legendre's first powers, split at n/T for fixed T>1: replacing floor(n/q) by n/q below n/T has normalized log-weight error O(1/T). Above n/T group by the finitely many possible floor counts j, each weighted signed prime sum o(n) by the fixed character PNT; the corresponding tail of the convergent Σχ(q)logq/q tends to zero. Let n→∞, then T→∞. Legendre's higher powers obey dominated convergence by absolute convergence of Σ_(q odd) logq/(q(q−1)). Thus

    Σ_(q odd prime) χ(q) v_q(n!) log q = n S+o(n).

The Euler logarithmic derivative at 1 gives

    −L'(1,χ)/L(1,χ)=Σ_(q odd) χ(q)log q/(q−χ(q)).

The difference from S is absolutely convergent; at χ=−1 the S summand is strictly more negative, and at χ=+1 it is identical. Hence S≤−L'/L<0. To check the last sign, L(1,χ)=π/4>0 and L'(1,χ)=log 3/3−log 5/5+log 7/7−...>0 by the alternating series with decreasing log x/x for x≥3. Thus λ>log2/2. Since v₂(F)=n−s₂(n)=n+O(log n), the mass of 2 and odd q≡3 mod4 is

    [logF+v₂(F)log2−Σ_(q odd)χ(q)v_q(F)logq]/2
       = (1/2)logF+λ n+o(n),

as asserted in (5).

## 5. Actual ordinary radix recurrence consequence, extending beyond BL threshold in the power branch

Fix c≠0 and actual p²|F+c, Q=(F+c)/p². Let D be the number of ordinary base-p digits of Q and consider a consecutive block of L digits omitting s low and t high digits with solved real recurrence order r. Set w=r+s+t. The exact elementary rationalization and generating identity in factorial-actual-owner-radix-near-full-recurrence-complexity.md §§1–2 apply whenever w≤δ D for a sufficiently small absolute δ depending at most on c, and p in the polynomial-height range n<p≤n^K (any fixed K). To see this, in those sections the elementary requirements are just r<p, L>4r+3, 0<|C(p)|<p^m and log|B|<log F; all hold for sufficiently small fixed δ because D≤(1+o(1))n logn/logp≤(1+o(1))n and p>n. The same minimal-order convention includes an identically zero block, by taking order zero in the generating polynomial construction. No BL assumption enters the construction.

In particular the exact signed endpoint C(p)F=A p^m+B has m=D−t+2, A,B,C nonzero and

    log max(2,|A|,|B|,|C|) ≤ C_c w (1+log p),
    m log p ≤ log F+O(log p),

with C_c fixed. The first bound comes from Cramer's rule determinant height and the omitted boundary digit integers, not an extra bound on the actual real recurrence coefficients.

Consequently there is a small fixed δ_c>0 such that under w≤δ_c D, its rational endpoint ratio R=−B/A satisfies simultaneously:

- R is not a rational ℓth power for ANY odd prime ℓ dividing m, even moving ℓ.
- If m is even, R is not a negative rational square.
- If 8|m, R is not a rational eighth power.

Indeed log|A| and h(R) are ≪_c δ_c logF under this score bound, and the endpoint exponent satisfies m logp≤logF+o(logF); (1)–(4) rule out each branch. Under the stronger score bound w(1+log p)≤δ'_c n with sufficiently small fixed δ'_c, R is also not a rational fourth power when 4|m, by (5) and log p=O_K(log n)=o(n).

The score δ_c D is almost linear n at polynomial owner heights, larger than the unconditional BL order lower bound n/(log²n loglog²n); this is only in the indicated rational power classes. Generic endpoint ratios can avoid every such power class, and generic actual digit sequences can have high rank. No unrestricted singleton rarity follows. No priority claim for the elementary power-factor mass method itself; the independent extension here is arbitrary moving signed endpoint coefficients, uniform odd-prime power classes and actual near-full ordinary owner-radix recurrence endpoints.
