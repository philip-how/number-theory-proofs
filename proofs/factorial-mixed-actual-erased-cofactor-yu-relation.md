# Exact mixed multiplicative relation pressure on actual erased factorial cofactors

2 Jan 2027, 08:30 pass. Uses the same named primary Yu 2013 input as the prior individual actual-cofactor-neighbor logarithmic mass theorem, but now controls exact mixed relations across arbitrary different physical rows and erasures, and in particular sees repeated prime erasures themselves rather than their invisible squareclass. Not a generic singleton owner exclusion.

Let X large, fix any finite family (not necessarily bounded in number) of actual shifted factorial rows n_i∈[X,2X], nonzero signed integer shifts c_i of polynomial height |c_i|≤X^A (fixed A), n_i!+c_i>0. For each take a literal positive divisor a_i of n_i!+c_i, and any integer neighbor offset V_i, with nonzero marker M_i=c_i−a_i V_i. Define the genuine neighbor N_i=(n_i!+c_i)/a_i−V_i (possibly signed, nonzero), normalized neighbor Q_i=N_i/M_i. Thus EXACTLY

    a_i Q_i = 1+n_i!/M_i.

Choose arbitrary integer exponents e_i (only active nonzero considered) and write

    R=∏_i Q_i^(e_i) in Q*,  U=R∏_i a_i^(e_i)=∏_i (1+n_i!/M_i)^(e_i).

Suppose marker logarithmic heights satisfy max_i log(2+|M_i|)≤H=o(X) (uniform). At q=3, Legendre gives v_3(n_i!)=n_i/2+O(log X) and v_3(M_i)≤H/log3, so every factor defining U is a 3-adic unit congruent1 mod 3^(X/2−o(X)), even for negative M_i and negative integer e_i. In particular U is a 3-adic unit, and if U≠1 then

    v_3(U−1)≥(1/2−o(1))X.                               (1)

For every rational prime p≠3 occurring in the erasures, let b_p=Σ_i e_i v_p(a_i), discard zeros, set P={p≠3:b_p≠0}, t=|P|+1. Put R0=R·3^(−v_3(R)); the 3-valuation of R exactly cancels the erased 3-valuation since U is a unit, so

    U=R0∏_(p∈P) p^(b_p).

All bases are literal rational 3-adic units, irrespective of whether some a_i contains a fixed small prime. Define B=max(3,max |b_p|), B_E=max(3,max |e_i|), and k the number of active indices. Size of actual erasures gives uniformly v_p(a_i)≤log(n_i!+c_i)/log p≪X log X, hence B≪k B_E X log X. Write h(R) for usual logarithmic rational height. Then every nontrivial U implies

    log X ≤ Σ_(p∈P) log max(log p,t) + log max(1,h(R),t)
                  + log log B + O(t+1).                 (2)

Uniform constants absolute apart from the eventual small marker and shift bounds. This is the main relation-pressure theorem. It allows arbitrary rows/spans within dyad, exponent signs, actual owner heights and erasure types; the exceptional U=1 is explicitly retained. No approximation of p-adic values is used.

## Proof of (2)

Use exactly the primary input from the previous independently audited proof actual-factorial-cofactor-yu2013-critical-one.md: K. Yu, p-adic logarithmic forms and a problem of Erdős, Acta Math. 211 (2013), pp.315–382, Theorem 2, (1.27), constants (1.10),(1.25),(1.26), hypotheses (1.5),(1.16). Primary PDF https://projecteuclid.org/journals/acta-mathematica/volume-211/issue-2/p-adic-logarithmic-forms-and-a-problem-of-Erd%C5%91s/10.1007/s11511-013-0106-x.pdf. Fixed K=Q, q=3, e_3=f_3=d=1, no extra roots of unity condition. The prior proof explicitly checked C_2^*≤exp(O(t)), unlike the older t^t factor, because the factorial constant is (t+1)^(t+1)/(t−1)!. The theorem allows dependent bases through rank/independent-subset minimum Ω; use product upper bound of all adjusted heights max(h(base),O(t+1)). U≠1 and (1) imply positive multiplicative rank: U≠−1 since v_3(−2)=0, so cannot be a rational root of unity. R0 has height ≤2h(R) since stripping valuation reduces/adds at most the original logarithmic size. Thus Yu gives

    X/4 ≤ exp(O(t+1)) max(1,h(R),t) (log B) ∏_(p∈P) max(log p,t),

absorbing all fixed constants in exp(O(t)). This is (2). No new assertion about Yu's omitted proof details, or independence of R0 from prime bases, is assumed.

## Consequences for actual prime-square owners

Take V_i=0, so M_i=c_i and Q_i=(n_i!+c_i)/(c_i a_i) is the normalized literal erased cofactor. Suppose a_i=p_i^{h_i}, h_i≥2, with p_i>n_i all distinct on active support. Then P consists precisely of these k distinct primes (since p_i>n_i≥X and e_i≠0); t=k+1. If U=1, it forces R=∏ p_i^(−h_i e_i), hence

    h(R) = max(Σ_(e_i>0)h_i e_i log p_i, Σ_(e_i<0)h_i |e_i| log p_i)
        ≥ (1/2)Σ_i h_i |e_i| log p_i ≥ k log X.          (3)

So whenever h(R)<k log X, the U≠1 needed in (2) is automatic. For actual square erasures set h_i=2, though any fixed or variable ≥2 works. There is no assumption that an actual owner p_i is private across different n_i; it suffices that the chosen erased primes in the product are distinct. This is important because cofactor gcd budgets may be too large for rows far apart.

For fixed A1,A2,B1,ε>0, suppose p_i≤X^A1, |e_i|≤X^A2, h(R)≤B1 log X and h(R)<k log X. If 1≤k≤(1−ε) log X/loglog X, (2) is impossible for sufficiently large X: all log p_i on the RHS are O(log X), t=O(log X/loglog X), hence Σ terms ≤k loglog X+O(k), plus O(loglog X). Thus no such mixed cofactor product can have small rational height. In particular for any such nonempty support with distinct erased exterior primes, exact product R=1 is excluded under the same k and exponent bounds, and each relation with rational multiplier of fixed polynomial height is excluded once k>B1. This is a genuine multiplicative relation code for normalized actual squareowner cofactors across arbitrary rows, not just modulo powers or for short blocks. The U=1 exception is explicit and need not be excluded by factor-sharing arguments for general target R.

More generally for p_i≤exp((log X)^T) fixed T≥1 (with polynomial erasure exponents absorbed by literal size bound), the active support cutoff is k≤(1/T−ε)log X/loglog X. For bounded k and stretched individual log p_i≤X^(α_i), log-height target h(R)≤X^η, exponent budget log B_E≤X^δ, it suffices that Σ α_i+η+δ<1 (and when η,δ or α_i are zero interpret polylog heights with arbitrary o(1) loss); then (2) is contradicted whenever U≠1. The exact erasure product exception (3) must be accounted separately. All these are genuinely actual owner/cofactor constraints independent of squarefree kernel magnitudes and of Kummer field factorization.

## Optional un-normalized neighbor relation form

If one instead knows a small rational relation R'=∏ N_i^(e_i) between actual unnormalized neighbors, then R=R'∏ M_i^(−e_i). The rational height obeys h(R)≤h(R')+Σ |e_i|log(2+|M_i|). For polynomial markers and exp(o(log X)) exponent magnitudes with k≤O(log X/loglog X), this is X^o(1) logarithmic height provided h(R')≤X^o(1), so (2) yields the same leading support cutoff in the U≠1 case. Here h(R)<k log X need not automatically hold, and exact reciprocal-erasure exception may involve marker cancellations; retain it unless checked in the actual family. One can alternatively apply Yu with separate marker bases to handle larger exponents, charging their logarithmic heights and number of bases in the displayed inequality. We do not silently treat the neighbor marker support as fixed.

The prior Yu theorem already treated individual neighbor support and excluded small-prime-factor neighborhoods for actual cofactors. The new mixed conclusion is a sparse multiplicative-relation obstruction across arbitrary physical rows and precisely erased owner primes; it is not an individual generic p² rarity estimate. No conjectural independence or generic relation among different cofactors is claimed or inferred.
