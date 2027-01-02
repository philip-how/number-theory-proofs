# All-parity moving fixed-shift prime-squareowner separation by factoring the Vieta trace resonance

2 January 2027. This removes the exceptional squarefree normalization class f≡5 mod8 from the divisibility-chain subexponential squareowner gap, for actual prime square roots in the high-owner cofactor window. It includes EVERY moving factorial exponent distance in that window and every even fixed base, with the same fixed odd signed shift. Only elementary trace factorization and rational cancellation are used, beyond the earlier Vieta descent. It is not an individual owner exclusion.

## Theorem

Fix signed nonzero odd c. Let F_1|F_2, F_2>F_1→infinity, 8|F_1, and put F=F_2,L=log F,K=F_2/F_1=f w² with f squarefree. Suppose 8|K. Let sqrt(L)=o(H), H=o(L), and fix σ∈(0,1), ε∈(0,1), C≥1. Consider actual rows
    F_1+c=A x²,    F_2+c=B y²,
where x>1 is any integer and y>1 is PRIME, and
    exp(H)≤min(A,B),  max(A,B)≤exp(C H),    log K≤(1−σ)H.
Then for every sufficiently large F,
    |f A−B| > exp((1−ε) σ H²/L).                               (1)
There is NO restriction on f modulo8. The prime restriction is only on the original later root y, hence applies in particular to both genuine exterior prime-squareowners of fixed factorial shifts. The upper cofactor window is essential to the proof and is compatible with actual near-maximal square roots.

In particular F_1=n!, F_2=(n+r)!, r≥4, yields the full gap at EVERY allowed moving distance with log[(n+r)!/n!]≤(1−σ)H, and not merely the earlier 1/4 or 11/36 fraction of distances. The same result holds F_1=b^n,F_2=b^(n+r) for any fixed EVEN b and K=b^r divisible8 (e.g. r≥3). All signed fixed odd c are included. The separate lower-cofactor-only dyadic b=2^a theorem remains stronger in its own no-upper-window setting.

## 1. Reduce the only possible local resonance

Normalize the earlier actual row:
    F+Kc=(f A)(w x)²,    F+c=B y².
These rows are (1+o(1))F and their positive ordered difference h=|c|(K−1)=O(exp((1−σ)H)). Both original roots odd, w even, so normalized roots distinct. Write the ordered rows as N_1=A_1 X²>N_2=A_2 Y², U=A_1+A_2,M=(N_1+N_2)/2. The previously checked subexponential Vieta theorem gives (1) unless the exact zero resonance occurs:
    A_1>A_2,   Q=A_1−A_2≤exp((1−ε)σ H²/L),   Q|4h,   hQ is a square,
    4M=h P_j(T),     T=2U/Q>2,     j≥3 odd,
where P_j is the monic integral trace polynomial P_0=2,P_1=T,P_(j+1)=T P_j−P_(j−1). The previous mod-eight argument forces f≡5mod8 (all other squarefree residues excluded). In this exceptional case A,B≡c mod8, so v_2(Q)=2, v_2(U)=1, and T is an odd 2-adic unit. Also h odd and 4M=4F+2c(K+1) has v_2=1. Hence P_j(T) is even. The recurrence modulo2 at odd T has period 3 with values 0,1,1, so 3|j.

Moreover T≥exp(H−o(H)), since min(A_1,A_2)≥exp(H) and log Q≤(1−ε)σH²/L=o(H). The upper cofactors and K bound give max(A_1,A_2)≤exp((C+1)H), hence T≤4 exp((C+1)H). Therefore j=3 is impossible: h P_3(T)≤exp(O_C(H))=exp(o(L)), whereas 4M=(4+o(1))F. Thus write j=3m with odd m≥3.

## 2. Exact odd-degree trace factors

For every odd s=2v+1≥1 there are monic integral polynomials W_s,Z_s of degree v satisfying
    P_s(T)−2=(T−2) W_s(T)²,
    P_s(T)+2=(T+2) Z_s(T)².
For proof use the formal variable z with T=z+z^(-1), so P_s(T)=z^s+z^(-s). Then
    W_s(T) = z^(−v) (z^s−1)/(z−1),
    Z_s(T) = z^(−v) (z^s+1)/(z+1).
These are symmetric Laurent polynomials, hence integral polynomials in T by pairing powers z^i+z^(−i)=P_i(T). Their highest symmetric power has coefficient one, proving monicity. Squaring the formulas gives the displayed trace factorizations. Moreover for odd m,
    W_(3m)(T)=W_m(T)(P_m(T)+1),
    Z_(3m)(T)=Z_m(T)(P_m(T)−1),
by the factorization of z^(3m)±1 and the Laurent descriptions.

For actual real T>2 put z=(T+sqrt(T²−4))/2≥T/2>1. The formulas give W_m(T)≥z^((m−1)/2), Z_m(T)≥(1/2)z^((m−1)/2); also P_m(T)±1≥z^m−1. In particular, since m≥3 and T→infinity, every one of these factors is ≫T, uniformly in m (the factor 1/2 is harmless).

## 3. Prime root incompatible with composite odd trace index

From 4M=h P_j(T) and N_1−N_2=h,
    4N_1=h(P_j(T)+2),   4N_2=h(P_j(T)−2).
Since A_1>A_2 and Q=A_1−A_2, T+2=4A_1/Q and T−2=4A_2/Q. The positive square-root identities are therefore
    X=sqrt(h/Q) Z_j(T),   Y=sqrt(h/Q) W_j(T).
One of X,Y is exactly the actual prime y from the later row: it is Y if c>0 and X if c<0.

Write T=a/d in lowest terms, d≤Q since T=2U/Q. Homogenizing the monic integral trace factors gives positive integers
    U_m=d^((m−1)/2) W_m(a/d)  or  d^((m−1)/2) Z_m(a/d),
    V_m=d^m (P_m(a/d)+1)      or  d^m (P_m(a/d)−1),
with matching signs/choices according to whether the prime root is Y or X. Every such integer is coprime to d because the polynomial is monic and gcd(a,d)=1. Both U_m,V_m are ≫T≫Q by §2 and the lower T bound. Thus the original prime root has exact form
    y = t U_m V_m,    t=sqrt(h/Q)/d^((j−1)/2)>0 rational,
since j=3m and the degrees add to (j−1)/2.

The rationality and denominator control are decisive. Because the resonance requires hQ integer square, sqrt(h/Q)=sqrt(hQ)/Q, so the reduced denominator D_t of t divides Q d^((j−1)/2). Since y integral, D_t divides U_m V_m; both factors coprime d. Consequently D_t|Q, and D_t≤Q<min(U_m,V_m). Allocate prime factors of D_t between U_m and V_m (e.g. divide U_m by gcd(U_m,D_t) and V_m by the remaining denominator). Each of the resulting positive integer quotients exceeds one. The positive numerator of t only multiplies this already composite integer. Hence y cannot be prime. Contradiction.

This rules out the final f≡5mod8 resonance throughout the specified high-owner subexponential cofactor window. Neither a fixed bound on j nor an outside class-group theorem is needed; its unbounded possible growth is handled by the factorization and uniform lower estimates. It does not force actual cofactor values to be close, or imply squarefree infinitude of a fixed shift.


## 4. General composite-index obstruction and independent-shift corollary

In fact any composite odd trace index j is impossible in the small-gap subexponential Vieta branch whenever at least one of its normalized integer roots is prime. No f or parity condition is needed for this statement. Factor j=a_0 b_0 with odd integers a_0,b_0≥3. The same Laurent quotient identities give
    W_j(T)=W_(a_0)(T) W_(b_0)(P_(a_0)(T)),
    Z_j(T)=Z_(a_0)(T) Z_(b_0)(P_(a_0)(T)).
The factors are monic integral polynomials of degrees (a_0−1)/2 and a_0(b_0−1)/2. Both values are ≫T uniformly when T→infinity, by the preceding positive real estimates. Homogenizing each at the reduced a/d gives two positive integers coprime d and both >Q since T≥exp(H−o(H)), Q=exp(o(H)). The identical rational denominator argument proves the prime root composite. Thus any remaining zero resonance with an unscaled prime root MUST have j prime, not merely avoid the 3-divisibility condition. If the cofactor upper window is at most exp(C' H) and h≤exp((1−σ)H+O(1)), then T≤4exp(C'H) and P_j(T)≤2T^j; the trace identity 4M=hP_j(T) forces j≫L/H. Thus this surviving prime index necessarily tends to infinity.

A separate consequence of the exact denominator identity, without even needing a prime root, removes the zero resonance for fixed independent odd shifts in a moderately shorter upper cofactor window. Fix arbitrary integer b≥2 and fixed odd signed |c|>1 with gcd(b,c)=1. Normalize actual rows b^n+c=A x², b^(n+r)+c=B y² as before by b^r=f w², retaining distinct normalized roots. Put F=b^(n+r), L=log F. Assume sqrt(L)=o(H), H log H=o(L), exp(H)≤min(A,B)≤max(A,B)≤exp(C H), and r log b≤(1−σ)H. If the small-gap Vieta branch arose, its normalized cofactors are at most exp((C+1)H), so the preceding trace upper bound gives j≫L/H. Choose any fixed odd prime ell dividing c. We have 4M=4F+2c(b^r+1), an ell-unit by gcd(b,c)=1. The reduced-difference identity h/gcd(h,4M)=d^j then gives
    j | v_ell(h)=v_ell(c)+v_ell(b^r−1),
a positive integer O_(b,c)(1+log r) by LTE (if ord_ell(b) does not divide r the latter valuation is zero; otherwise apply LTE to that order). Since r=O_b(H), this contradicts j≫L/H≫log H. Consequently the full parity-normalized squareowner gap |f A−B|>exp((1−ε)σH²/L) holds for all such fixed independent odd shifts at EVERY fixed base, retaining only the common-normalized-root exception when it can occur. This narrower upper window uses neither BCZ nor the prime-root factorization; it follows purely from the actual Vieta denominator identity and fixed-prime depth. It gives no fixed-shift squarefree-infinitude theorem.


Even without H log H=o(L), the same independent-odd-shift argument proves that any failed gap in the general subexponential upper window must satisfy v_ell(r)≥j−O_(b,c)(1)≫L/H: the positive valuation divisible by j can only reach j through the v_ell(r) term of LTE once j→infinity. In particular for a fixed n and a common H=H_n=o(n) with H_n≫sqrt(n), among the entire permitted distance range r=O_b(H_n) and actual cofactor upper window exp(C H_n), any failure is confined to multiples of ell^(floor(c_* n/H_n)) for some fixed c_*>0 depending on the fixed comparison data. Their fraction is O(exp(−c_** n/H_n))→0, uniformly in the chosen roots, since L∼n log b in this range. This statement includes the preceding absolute exclusion when H_n log H_n=o(n) and does not require a prime root.
