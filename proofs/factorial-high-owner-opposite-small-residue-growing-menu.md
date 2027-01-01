# Actual factorial square owners exclude every proper opposite divisor in a growing signed small-residue menu near cubic scale
*AI-assisted research note; independently checked by another AI pass. Not a completed proof of Erdős #1102.*


1 January 2027. Extends the exact opposite-carrier argument (previous ±1 residue) to arbitrary small nonzero signed residues and to proper composite divisors of the opposite shifted value. The proof uses the independently audited uniform moving-height factorial polynomial fibre theorem [uniform moving-height factorial polynomial fibre theorem](factorial-polynomial-fibre-uniform-moving-height.md) (O(log² X) per fixed polynomial of polynomial coefficient height). No ABC, GRH, class-field condition, or prime/factorization heuristic. This is a genuine restriction on the actual original fixed-shift p² owner and opposite support, not a generic singleton exclusion.

Fix nonzero integer c, put F=n!/|c| for all large n, s=sign c, so F is even and divisible by every prime ≤n (since fixed normalization removed). Suppose actual integer P>n odd, P²|F+s, Q=(F+s)/P² positive odd. For prime P>n this is equivalent to the original actual p²|n!+c. Allow P odd composite as well. Fix ε>0, ρ≥0 with ε+3ρ<1. Consider the high-owner condition
    P³ ≥ F/n^ε.                                           (0)
Then, on all but O_(c,ε,ρ)(X^(ε+3ρ) (log X)^3) rows n∈[X,2X], there exists NO such P together with any proper nonunit divisor u of F−s (1<u<F−s) satisfying
    u≡ χ r mod P, χ∈{±1}, 1≤r≤n^ρ.                       (1)
This includes every proper opposite prime factor of these residues. The count permits P and u both varying arbitrarily over rows. If F−s itself is prime, its whole value has the trivial residue −2s modulo P, so it is deliberately not a proper divisor. No existence of an opposite small-residue proper divisor is asserted.

## 1. Actual exact carry with small signed residue

All prime factors of F−s exceed n, so u>n, and its complementary integer v=(F−s)/u is odd and >1, in fact >n. Because ρ<1, r≤n^ρ<n. By (1) there is an integer k with u=kP+χr. Necessarily k≥1: k=0 would imply u=χr≤n, impossible, and negative k yields u<0. This does not require either u or P prime.

The original exact identity
    uv = F−s = P²Q−2s
gives χ r v≡−2s modP. Define integer A=(r v+2sχ)/P; it is positive since v≥3 and r≥1. Thus
    r v=A P−2sχ.
Multiply the exact equations:
    r(F−s)=(kP+χr)(AP−2sχ)
           =kA P²+χ(rA−2s k)P−2sr.
Comparing with r(F−s)=rP²Q−2sr proves the exact carry
    rQ=kA+χ L,       L=(rA−2s k)/P∈Z.                    (2)
If L=0, then rA=2s k forces s=+1, rA=2k and Q=kA/r=A²/2. This is incompatible with Q being an odd integer: for A odd it is not integral, and for A even it is even. Hence L is nonzero and
    rA+2k≥|L|P≥P.                                        (3)
This is why proper divisor is required; the whole opposite value v=1 could have r=2, χ=−s and A=0, making the ordinary trivial residue −2s. In our actual range no such exception can occur.

Since k,A≥1,
    |L|≤(rA+2k)/P≤(r+2)kA/P.
As (0) gives P exponentially large in n log n, uniformly r≤n^ρ we have (r+2)/P=o(1). Thus from (2),
    kA≪ rQ≪ r P n^ε.                                    (4)
The second inequality uses Q=(F+s)/P²≤P n^ε+O(P^(−2)). Also (3) forces either k≥P/4 or A≥P/(2r). Both cannot hold for large n because then kA≥P²/(8r), contradicting (4) (r² n^ε is polynomial and P exponential).

## 2. Two exact cubic equations with bounded parameter products

Case (a): k≥P/4. By (4), A=O(r n^ε), thus rA=o(k). The sign of L=(rA−2sk)/P is −s. Put H=−sL>0 integer; then
    k=(P H+s r A)/2.
Substitute into (2) and use P²Q=F+s:
    2rF=A H P³ + s(r A²−2χ H)P²−2rs.                  (5)
Furthermore
    A H ≤(2kA+r A²)/P = O(kA/P) = O(r n^ε),
since rA=o(k) and (4). Thus this cubic is determined by a pair of positive integers (A,H) of product O(r n^ε), r and the finite sign choices.

Case (b): A≥P/(2r). Now k=O(r² n^ε) by (4), so k=o(rA). Hence L=(rA−2s k)/P>0 integer and rA=P L+2s k. Substitute:
    r²F=k L P³+(2s k²+χr L)P²−r²s.                    (6)
Also
    k L≤(r k A+2k²)/P=O(r kA/P)=O(r² n^ε).
Thus this cubic is determined by positive pair (k,L) of product O(r² n^ε), r and signs. All big-O constants uniform across P,u,r and n for fixed c,ε,ρ. Neither case assumes factor separability, irreducibility, or bounded degree of the original shifted-factorial factorization.

## 3. Uniform polynomial menu count

For fixed r≤(2X)^ρ, the number of positive pairs of product ≤Y is O(Y log(2Y)) by summing floor(Y/i) for 1≤i≤Y. Hence all possible coefficient arrays in (5)–(6), over r≤(2X)^ρ and signs, number at most
    O(X^ε logX Σ_(r≤(2X)^ρ)(r+r²))
      = O_(ε,ρ)(X^(ε+3ρ) logX).
The coefficients of both degree-3 polynomials are bounded by X^{O(ε+ρ+1)}: the pair factors themselves are bounded by their displayed product, r polynomial, and c fixed. After multiplying by |c|, their right-hand values are 2r n! or r² n!, respectively; the fixed multipliers D0 of n! for each catalogue entry are also polynomially bounded. Leading coefficients AH or kL are positive, so genuinely degree3. Repeated roots, special split cases and reducible polynomials cause no issue in the uniform moving-height factorial fibre bound. For every fixed equation there are O_c,ε,ρ(log² X) possible physical n in the dyad, with no condition on the integer variable P beyond satisfying that equation.

Summing over the entire catalogue therefore gives
    # exceptional physical rows ≪ X^(ε+3ρ) log³ X = o(X)
whenever ε+3ρ<1. This proves (0)–(1) cannot occur on the remaining density-one rows.

## Limitations

The growing signed residue menu extends the earlier ±1 high-owner opposite carry restriction. It even forbids every proper divisor in that menu, not merely those individually prime. But the full opposite value may be prime, or all its proper divisors may have signed residues much larger than n^ρ modulo the exponentially large owner P. The existence of a small-residue proper divisor is not automatic from factorization. No proof of the absence of the original P², no statement about arbitrary intermediate/polynomial-height P, and no fixed-shift squarefree-infinitude conclusion.
