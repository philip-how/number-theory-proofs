# Fixed odd shifts on factorial and general divisibility chains: subexponential moving square-cofactor gap

2 January 2027. Direct corollary of the [subexponential Vieta gap](dyadic-fixed-shift-squareowner-subexponential-moving-cofactor-gap.md) and its exact zero-resonance criterion. This transfers the same-shift elementary parity obstruction beyond dyadic powers to literal factorial rows. It is a joint actual squareowner theorem, not singleton exclusion.

Let c be a fixed signed nonzero odd integer. Take any two positive integers F_1,F_2 with F_1|F_2, F_2>F_1→infinity, 8|F_1. Put F=F_2,L=log F,K=F_2/F_1, and K=f w² with f its squarefree part. Consider actual literal rows
    F_1+c=A x²,    F_2+c=B y²,    x,y>1.
Suppose sqrt(L)=o(H), H=o(L), min(A,B)≥exp(H), and for fixed 0<σ<1,
    log K≤(1−σ)H,    8|K,   f not congruent to 5 modulo 8.
Then for every fixed 0<ε<1 and sufficiently large F,
    |f A−B| > exp((1−ε)σ H²/L).                               (1)

Indeed normalize the actual earlier row:
    F+Kc=(f A)(w x)²,     F+c=B y².
Both rows are asymptotic to F; their positive ordered difference is h=|c|(K−1)=O(exp((1−σ)H)). Original x,y odd, and w even since 8|K, so normalized roots are distinct automatically. The subexponential square-root Vieta theorem gives (1) unless the exact zero resonance occurs; necessary conditions are positive ordered cofactor difference Q=|fA−B|, Q|4h and hQ a square. But h is odd, original cofactors A,B≡c mod8, and at a resonance the sign gives Q≡(f−1)|c| mod8. Hence hQ≡1−f mod8. For squarefree f, residues 2,3,6,7 are impossible since the result is not a square modulo8; residue 1 (including f=1) gives Q≡0 mod8, contradicting Q|4h. The only surviving possible residue is f≡5 mod8, excluded by hypothesis. This proves (1), with no extra arithmetic input, for arbitrary divisibility chains satisfying the stated local assumptions.

### Literal factorial corollary and guaranteed distances

Let F_1=n!, F_2=(n+r)!, r≥4. Then K is the product of r consecutive integers n+1,...,n+r, so K divisible8 (one multiple of4 and another even term) and w even. Thus (1) applies to actual n!+c=A x², (n+r)!+c=B y² at every moving distance r satisfying log K≤(1−σ)H and sf(K) not congruent to 5 mod8. The allowed r scale is of order H/log n for r=o(n); indeed log K=(1+o(1))r log n. For H comparable to sqrt(n log n) times a slowly growing factor, this gives a diverging gap throughout a growing factorial short-lag window, without polynomial cofactor lower height.

There are unconditionally many distances with the required f condition: in any consecutive list of R prefix lengths r≥4, apart from O(1) endpoints, choose every index t for which n+t≡2 mod4. Then v_2(n+t)=1, so the parity of v_2(K) flips between prefixes t−1 and t. One of these two distinct prefix lengths therefore has odd v_2(K), hence even squarefree part f and satisfies f≠5 mod8. The index pairs for successive t are disjoint. At least R/4−O(1) distances of every such range are guaranteed to pass this purely local filter (there may be more). This guarantee is on available distances, not on the existence of actual owners at those distances.

The general theorem includes arbitrary actual composite x,y and any odd fixed signed factorial shift c, irrespective of exterior prime rank or order. The exceptional sf(K)≡5 case is not claimed impossible; additional necessary resonance conditions from the Vieta theorem may still screen it. No conclusion about occurrence of isolated squareowners or fixed-shift squarefree infinitude follows.


### Ternary and quinary local filters remove more exceptional distances

The assumption f≠5 mod8 can be omitted in either of the following additional cases:
* 3∤c, 3|F_1,K, and v_3(K) is even.
* 5∤c, 5|F_1,K, and f≡±1 mod5 (equivalently f is a nonzero square modulo5).

To see this, for a prime ell in either case, at a candidate resonance the actual roots x,y are ell-units since F_1,F_2 are divisible ell and c is an ell-unit. Thus A/c≡x^(-2), B/c≡y^(-2) mod ell. Also h≡−|c| mod ell, and the positive ordered cofactor direction implies
    hQ/c² ≡ B/c−f A/c ≡ y^(-2)−f x^(-2) (mod ell).
The condition Q|4h forbids zero on the right for odd ell. For ell=3, v_3(K) even makes f an ell-unit; the two unit squares are both 1, so the difference is 1−f, either zero or nonsquare 2. For ell=5 under the stated f condition, both unit squares and f lie in {1,−1}. The difference is zero or ±2, neither a nonzero square. Thus hQ square is impossible in both cases. No assumption on other residues of the actual owners is needed.

For factorials with 3∤c and r≥4, both divisibility conditions for ell=3 hold eventually. Hence even v_3(K) is another unconditional full-gap filter, irrespective of f mod8. The guaranteed distance proportion improves from 1/4 to 11/36 (up to O(1) endpoints): retain all disjoint prefix pairs straddling n+t≡2 mod4, and add the prefix pairs straddling n+t≡0 mod4 AND n+t≡3 or6 mod9. The first group flips v_2(K) parity; the latter flips v_3(K) parity and is disjoint from the first (all chosen t are even and separated by at least 2, with no duplicates). Each pair has at least one distance passing a full-gap filter. The first density is 9/36 and the second 2/36 by CRT. The mod5 condition may remove still more distances but we do not need a quantitative guarantee.


For the actual exterior **prime** owners in factorial rows there is no restriction 3∤c or 5∤c in these extra filters. More generally they work for ell dividing c whenever the original chosen roots x,y are ell-units and v_ell(F_1)>v_ell(c), with f an ell-unit as assumed above. Write a=v_ell(c), c_0=c/ell^a. Then A,B have valuation exactly a; put A'=A/ell^a,B'=B/ell^a,h'=h/ell^a,Q'=Q/ell^a. Both h' and c_0 are ell-units. A candidate resonance forces Q' an ell-unit by Q|4h, and h'Q'=hQ/ell^(2a) a square. The identical residue now reads h'Q'/c_0²≡y^(-2)−f x^(-2) mod ell, giving the same contradiction. For actual factorial exterior prime squareowners p>n, q>n+r these unit assumptions are automatic at 3 and 5 for large n, regardless of the fixed odd c; factorial valuations eventually exceed each fixed v_ell(c). Consequently the ≥11/36 guaranteed-distance conclusion holds for EVERY fixed signed nonzero odd c in the genuine exterior prime-squareowner sector.
