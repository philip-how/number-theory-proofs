# Dyadic fixed-shift actual squareowner cofactor gap at subexponential height

2 January 2027. Extends the previously audited square-root Vieta descent and modulo-eight nonresonance to cofactor logarithms H≫sqrt(log F) but H=o(log F). Unlike the higher-depth Padé theorem this directly applies to genuine squareowners, and the strongest dyadic corollary retains the SAME fixed literal shift throughout. It is a joint spacing theorem, not singleton exclusion.

## 1. General square-root descent in a subexponential cofactor window

Let F→infinity, L=log F, sqrt(L)=o(H), H=o(L). Fix 0<σ≤1 and 0<ε<1. Consider actual positive integers N_1,N_2=(1+o(1))F with positive difference h=N_1−N_2=O(exp((1−σ)H)), and factorizations
    N_1=A_1 X², N_2=A_2 Y², X,Y>1 distinct, min(A_1,A_2)≥exp(H).
Then either
    Q=|A_1−A_2| > exp((1−ε)σ H²/L),                           (1)
or the exact zero-resonance alternative of the prior square-root Vieta theorem must hold, namely
    ε_sign=sign(A_1−A_2)=+1,  Q|4h,  hQ is a square,
    4M=h P_j(2U/Q),    h/gcd(h,4M)=d^j,    d≤Q,
where U=A_1+A_2, M=(N_1+N_2)/2, P_j is the trace polynomial P_0=2,P_1=T,P_(j+1)=T P_j−P_(j−1), d is the reduced denominator of 2U/Q, and j≥3 odd with j≤(1+ε/4)L/H+O(1). This is an explicit moving logarithmic gap even very far below polynomial cofactor heights. Equal roots are excluded. If N_1=N_2 and roots are distinct, the stronger elementary gap Q≥sqrt(min(A_1,A_2)) holds, since A_1,A_2 have the same squarefree part and different square multiples.

### Proof

We use the exact integer recurrence of the [earlier Vieta theorem](dyadic-opposite-square-root-cofactor-gap.md). Since h=o(min A_i), Q=0 impossible (A_2|h would force h=0). Put S=X+Y, V=|Y−X|, and ε_sign=sgn(A_1−A_2). The sign of Y−X equals ε_sign by the exact row difference and h<A_2. Algebra gives
    Q(S²+V²)−2U S V=4 ε_sign h.
Define b_0=S,b_1=Q V and
    b_(i+1)=2U b_i−Q² b_(i−1).
They are integers, and the preserved conic gives
    b_(i−1)b_(i+1)=b_i²−4 ε_sign h Q^(2i−1).
The previously checked exact zero classification (including the p-adic nonvanishing proof when Q∤4h) gives precisely the stated resonance conditions at the first zero index i≥2, with j=2i−1. We prove a zero must occur if (1) fails.

Assume log Q≤(1−ε)σ H²/L=o(H). The exact difference implies A_1/A_2→1, Y/X→1, and
    A_2 |Y²−X²|≤Q X²+h.
Since |Y²−X²|≥X and h=o(A_2), X≥A_2/(2Q). Also S≤3 sqrt(F). Using SV=|Y²−X²|, we obtain
    |b_1/b_0| = Q V/S ≤ 2Q²/A_2 ≤ exp(−(1−o(1))H).
Here h=o(X²) follows from X≥exp((1−o(1))H) and h≤exp((1−σ)H+O(1)).

Set J=ceil((1+ε/4)L/(2H)), c=σε/2. Then J→infinity and J=o(H) by H/sqrt(L)→infinity. Uniformly for 1≤i≤J,
    log(4h Q^(2i−1)) ≤ (1−σ)H+[(1+ε/4)(1−ε)σ+o(1)]H
                        ≤ (1−c)H
for large F. Let B0=exp((1−c/2)H/2). Until the first |b_i|≤B0, the ratio b_(i+1)/b_i is b_i/b_(i−1) times a factor of modulus at most 1+exp(−cH/2), by the product recurrence. Up to J factors their product is 1+o(1), so all ratios through the first small term obey |b_i/b_(i−1)|≤exp(−(1−o(1))H). If no zero has yet occurred, a first small term must occur by i≤J: otherwise multiplying these ratios from b_0≤3 sqrt F gives |b_J|<1 (because J H≥(1+ε/4)L/2 with fixed slack). In the nonzero case b_i integer implies |b_(i−1)|≥exp((1−o(1))H). The product recurrence then yields
    |b_(i+1)|≤[exp((1−c/2)H)+exp((1−c)H)]/exp((1−o(1))H)<1.
Thus b_(i+1)=0. The first zero index is at most J+1, giving j≤2J+1=(1+ε/4)L/H+O(1). This proves the alternative. The prior exact classification is algebraic and requires no fixed bound on j; it transfers unchanged.

## 2. SAME fixed odd signed shift, dyadic base, no resonance

Fix b=2^a with a≥1, and any fixed signed nonzero odd c. For actual square-root divisors with original cofactors
    b^n+c=A x²,    b^(n+r)+c=B y²,  x,y>1,
write F=b^(n+r), L=log F, b^r=f w² with f=2^(a r mod 2). Suppose sqrt(L)=o(H), H=o(L), min(A,B)≥exp(H), and take any exponent distances
    r≥2,   r log b≤(1−σ)H
with fixed 0<σ<1. The normalized rows are
    F+b^r c=(f A)(w x)²,   F+c=B y².
They are (1+o(1))F and their positive ordered difference is h=|c|(b^r−1)=O(exp((1−σ)H)). Since original x,y odd and w even for r≥2, normalized roots are distinct automatically. Apply §1.

The elementary mod-eight argument excludes the entire resonance independently of j. Original cofactors A,B≡c mod8 for all sufficiently large n, because their original chosen roots are odd. The difference h is odd. If f=1, then Q=|A−B| is divisible by 8, incompatible with Q|4h. If f=2 (only when a,r odd), r≥2 then r≥3, so b^r divisible8. The resonance requires positive normalized cofactor difference in the ordering of the rows; therefore Q≡|c| mod8, h≡−|c| mod8, hQ≡7 mod8, not a square. This excludes the other case.

Consequently for EVERY fixed 0<ε<1 and all sufficiently large n, throughout the entire indicated moving-distance window one has the actual parity-normalized original cofactor gap
    |2^(a r mod 2) A−B| > exp((1−ε)σ H²/L).
No S-unit, gcd estimate, ABC, Padé theorem, or exceptional exponent set is used. In particular for b=2 and c=3 or ±1 this applies to all actual square-prime owners, no rank or coindex condition, even when the cofactor lower scale is only exp(ω(n) sqrt(n)) for arbitrarily slowly diverging ω. The exponent-distance window grows with H; this is much larger than bounded shift distances.

For actual normalized roots X=w x and Y=y in an upper cofactor band min(X,Y)=P≥exp((L−C H)/2) with fixed C, the exact two-row formulas give
    |fA−B| ≤ F |X²−Y²|/(X² Y²) + |c|(b^r+1)/P².
The second term is exp(−L+O_C(H))=o(1). For comparable X,Y the first is O(F|X−Y|/P³); if not comparable the lower bound below follows immediately from |X−Y|≥P and P²≤O(F exp(−H)). Therefore
    |y−w x| >> (P³/F) exp((1−ε)σ H²/L).
This is actual separation of naturally scaled high square roots of the SAME fixed shifted-power sequence. It does not force arbitrary unknown squareowners to choose nearly equal cofactors or scaled roots, and does not establish fixed-shift squarefree infinitude.
