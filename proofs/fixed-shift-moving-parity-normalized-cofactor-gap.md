# Moving-distance original-cofactor power gap and exact reduced-difference resonance

2 January 2027. Uses the Vieta recurrence, the stronger moving-window ratio descent and elementary mod-8 parity obstruction, and the exact denominator version of the odd-perfect-power reduced-gap criterion. The strongest result for power-of-two bases and arbitrary odd fixed shifts is ENTIRELY ELEMENTARY and compares the ORIGINAL actual cofactors up to a single parity factor. Supplementary general-base results use the named classical S-unit and independent-power gcd theorems only where stated. No generic isolated-owner rarity or squarefree-infinitude claim.

## 1. Exact zero-resonance characterization, arbitrary difference and root parity

Let positive integer rows N_1=A_1 X², N_2=A_2 Y² have h=N_1−N_2>0, with X,Y>1 and X≠Y. Suppose min(A_1,A_2)>h. Put Q=|A_1−A_2|>0, ε=sgn(A_1−A_2), U=A_1+A_2, S=X+Y, D=|Y−X|. The sign of Y−X is ε by (A_1−A_2)X²=A_2(Y²−X²)+h (A_2>h). Substitution gives the exact conic
    Q(S²+D²)−2USD=4εh.
Define L=2U/Q>2, a_0=S,a_1=D,a_(i+1)=L a_i−a_(i−1), b_i=Q^i a_i. Preserving the conic gives both the integral and product recurrences
    b_(i+1)=2U b_i−Q² b_(i−1),
    b_(i−1)b_(i+1)=b_i²−4εh Q^(2i−1).                          (1)

If there is a first zero, then ε=+1 and Q|4h. Negative ε forbids a first zero by the product form. If Q∤4h choose ell with q=v_ell(Q)>w=v_ell(4h). The initial conic gives s+d'+v=w<q, with s=v_ell(S),d'=v_ell(D),v=v_ell(2U). Then v_ell(b_i)=q+d'+(i−1)v for i≥1: at b_2 the second term's valuation exceeds first by q+2s−w>0; subsequently the difference is 2q−2v>0. No zero occurs.

At the first zero a_i=0, i≥2, the preceding a_(i−1)=±2sqrt(h/Q) is rational, so hQ is a square integer. The backward recurrence with positive S,D and L>2 gives
    S=c0 V_i(L), D=c0 V_(i−1)(L), c0=2sqrt(h/Q)>0,
where V_0=0,V_1=1,V_(k+1)=L V_k−V_(k−1).
If P_j denotes the monic trace polynomial P_0=2,P_1=T,P_(j+1)=T P_j−P_(j−1), then
    (L²−4)V_i V_(i−1)=P_(2i−1)(L)−L.
Using 8M=U(S²+D²)−2Q SD for the literal midpoint M=(N_1+N_2)/2, the conic yields the exact trace identity
    4M=h P_j(L),     j=2i−1≥3 odd.                             (2)
Write L=ell0/d in lowest terms. Since P_j is monic and integral, at every prime q dividing d its value has valuation −j v_q(d), while at q not dividing d it is integral. As 4M is integral, this proves the EXACT denominator identity
    h/gcd(h,4M)=d^j,     d≤Q.                                 (3)
This works for ANY h, even or odd. Since gcd(h,4M)=gcd(h,4N_2), it differs from the literal row gcd G0=gcd(h,N_2) by a factor at most 4, and agrees with it when h odd. Thus in the odd case a zero forces h/G0 to be a perfect odd jth power (allowing value 1), with known denominator d. No coprime-root condition is needed.

## 2. Full explicit moving window rho<delta

Let F→∞, take N_1,N_2=(1+o(1))F with positive difference h=O(F^rho), where 0≤rho<δ<1 are fixed. Suppose min(A_1,A_2)≥F^δ and roots X,Y>1 distinct. Put
    Delta=δ−rho,  J=ceil(2/δ),  η=min(δ/16, Delta/[32(J+1)]),  κ=(δ+rho)/4.
Then either
    |A_1−A_2|≥F^η,                                           (4)
or ALL zero-resonance conditions of §1 occur with j≤J0=ceil(3/δ)+3.

Indeed h=o(F^δ), so sign and recurrence apply. Suppose Q<F^η. Then A_1/A_2→1, Y/X→1. Since A_2|Y²−X²|≤Q X²+h and distinct positive roots have |Y²−X²|≥X, we get X≥(A_2−h)/Q≥F^(δ−η)/2. Consequently S grows polynomially and S≤3 sqrt F. From A_2 SD≤QX²+h and h=o(S²),
    |b_1/b_0|=QD/S ≤2Q²/A_2≤2F^(−δ+2η).
Through 1≤i≤J, correction |4h Q^(2i−1)|≤F^(rho+Delta/8) for large F since (2J−1)η<Delta/16. Until first |b_i|≤F^κ, equation (1) shows the ratios b_(i+1)/b_i equal b_i/b_(i−1) times a factor of absolute value at most 1+O(F^(−Delta/4)), because 2κ=rho+Delta/2. With at most J such factors, all ratios through first small term have modulus≤4F^(−δ+2η)≤F^(−δ+3η). A first small index i≤J must occur if no zero already, else multiplication of the decreasing ratios from S≤3 sqrt F would give |b_J|<1 (since (δ−3η)J>1). If all terms through J+1 are nonzero, the previous integer satisfies |b_(i−1)|≥F^(δ−3η), and (1) yields
    0<|b_(i+1)| ≤ (F^(2κ)+F^(rho+Delta/8))/F^(δ−3η)<1.
The exponents are strictly negative after division: 2κ−δ+3η=−Delta/2+3η<0 and rho+Delta/8<2κ. Contradiction. Thus an exact zero is necessary. Finally L=2U/Q≥4F^(δ−η), P_j(L)≥(L−1)^j, M=O(F), h≥1, imply j≤J0 eventually. This gives the wider moving interval delta rather than the preliminary quadratic-in-delta interval.

## 3. Application to one fixed shifted-power sequence, preserving original cofactors modulo parity

Fix integer b≥2 and signed nonzero c with gcd(b,c)=1. Let n→∞, r≥1, F=b^(n+r). Consider actual positive rows
    b^n+c=A x²,   b^(n+r)+c=B y²,   x,y>1, min(A,B)≥F^δ.
Write b^r=f w², f=1 if r even and f=squarefree part of b if r odd. Multiply the earlier row by b^r and absorb its actual square into the root:
    F+b^r c=(f A)(w x)²,     F+c=B y².
Order these rows by size; their difference is h=|c|(b^r−1)>0. If r/(n+r)≤rho<δ, then h=O(F^rho) and both normalized rows are (1+o(1))F. Thus §2 applies to the ORIGINAL cofactors modulo parity,
    Q=|f A−B|.                                               (5)
Retain the off-diagonal requirement w x≠y; it is AUTOMATIC for even b, odd c and r≥2, because original roots are odd and w even. The same theorem applies to the raw normalization Q=|b^r A−B| if the original x,y are distinct, but the parity-local exclusions below are SPECIFIC to (5).

The literal row gcd G0=gcd(F+b^r c,F+c) equals gcd(h,b^n+c), since gcd(b,h)=1. In particular gcd(h,4M) is G0 times a factor at most4, with exact equality if h odd. The resonance alternative is
    h/gcd(h,4M)=d^j,   d≤Q, j odd≥3 bounded by J0.              (6)

## 4. Elementary local nonresonance: every power-of-two base, every odd fixed shift, ALL moving distances

Suppose b even, c odd. For all large n, actual original cofactors A,B≡c mod8 since x,y odd and both original leading powers divisible8. Also h is odd. If f=1 (in particular all even r), then Q=|A−B| divisible8, impossible under resonance Q|4h. If f≠1 and b^r divisible8 (all r≥3), the required ε=+ means Q=f A−B for c>0 or Q=B−f A for c<0. Hence
    Q≡(f−1)|c| mod8,    h≡−|c| mod8,
    hQ≡1−f mod8.
Resonance requires hQ square. For squarefree f even, f≡2 or6 mod8, impossible. For f odd residues3 or7 impossible; residue1 gives Q≡0 mod8, impossible by Q|4h. Thus the ONLY possible odd-r case is f≡5 mod8.

Consequently full parity-normalized power gap (4)–(5) holds ELEMENTARILY at every allowed r≥2 if b's squarefree part is not 5 mod8, and at every even r for arbitrary even b. This includes EVERY fixed power-of-two base and EVERY odd fixed signed c, including +3 and homogeneous ±1, with the full moving interval r/(n+r)≤rho<δ, no parity or 3-adic restrictions. No S-unit/BCZ input is used. In particular for b=2 the inequality is
    |2^(r mod 2) A−B|≥2^((n+r)η)
for all r≥2 in that range, any actual square-root divisors, any square depth. For +3 at r=1 the diagonal x=y would require x²|3 impossible, and v_3(h)=1 excludes resonance via §5 below; for other r=1 cases one can use the prior fixed-shift theorem with its off-diagonal exception, or the same mod8 check when b^r divisible8 and w>1. The elementary exclusion here does not imply the raw exponentially reweighted comparison has no resonance.

A few further local filters in the exceptional f≡5 mod8 branch: Q then has v2(Q)=2, both normalized cofactors are odd and U≡6c mod8 has v2(U)=1. Thus L=2U/Q is an odd 2-adic unit. The ordered midpoint has 4M=4F+2c(b^r+1), of 2-valuation one for r≥3. Equation (2) with h odd forces P_j(L) even. Modulo 2 the trace recurrence at odd L has period 3, values 0,1,1. Consequently 3|j, so the literal reduced difference h/G0 in (6) must in particular be a perfect CUBE, not merely an odd power. If 3|b but 3∤f and f≡2 mod3, resonance is impossible: original x,y are 3-units, hence A,B≡c mod3, hQ≡(1−f)c²≡2 mod3. For large enough r with b^r divisible32, the square condition on hQ also implies
    f (y/x)² ≡29 mod32,
by multiplying hQ by the unit square (xy/c)² to obtain x²−f y² modulo32; a square of valuation2 is 4 mod32. This restricts actual root residues but is not a uniform exclusion: f≡5 mod8 makes −3/f a square in Z_2, so the local ratio constraint can be 2-adically compatible. No complete elementary resolution of all exceptional bases is claimed.

## 5. Fixed-shift prime valuation filters, any base

For any odd prime ell|c and gcd(b,c)=1, v_ell(4M)=0 since 4M=4F+2c(b^r+1). Thus (3) forces j|v_ell(c)+v_ell(b^r−1). In particular if that valuation has no odd divisor ≥3 in the finite j menu, full gap follows. For b=2,c=3 its value is 1 at odd r and 2+v_3(r) at even r, so this filter works for the RAW normalization as well, at all odd r and even r coprime3. It is not necessary for the stronger parity normalization of §4 on this base.

For odd b and even c, original rows are odd, and when v2(h)≥3 we have v2(4M)=2 because the two odd normalized rows agree modulo4. Then (3) forces j | v2(h)−2; again a valuation with no candidate odd divisor excludes resonance. More generally the same rule is j|v_q(h)−min(v_q(h),v_q(4M)) at every rational prime q. This exact condition can be used without any probability hypothesis on actual coefficients.

## 6. Independent shifts: full distance-exponential gap, any base/parity

If |c|>1, gcd(b,c)=1 gives multiplicative independence of b and |c|. The literal G0 divides gcd(b^r−1,(−c)^r−1): G0 is coprime bc, b^r≡1 mod G0 and b^n≡−c mod G0. The named classical Bugeaud–Corvaja–Zannier gcd theorem for independent positive integer bases gives log G0=o(r), uniformly n (embed in the doubled exponent to handle the minus sign). Ineffective threshold is harmless here. Since gcd(h,4M)≤4G0, any resonance (6) has
    j log d=log h−log gcd(h,4M)=r log b−o(r).
As d≤Q, for every growing r (no parity restriction) we obtain
    |f A−B| ≥ min{F^η, b^(r/(2J0))}                             (7)
once r,n are sufficiently large in the moving window. In particular on every fixed linear-distance subwindow rho_0≤r/(n+r)≤rho<δ with rho_0>0, the right side is a genuine power F^eta' for eta'=min(η,rho_0/(2J0)). This applies odd/even base and signed c without the local §4 condition, retaining the off-diagonal exception if normalized roots coincide. The same distance-exponential lower bound applies to raw |b^r A−B| when original x≠y. This theorem uses BCZ, not ABC.

## 7. Homogeneous +1 at every fixed base, via fixed-support finiteness (unless elementary §4 applies)

Take c=+1, arbitrary fixed integer b≥2. Write g=gcd(n,r). For the actual row gcd G0, its odd part is trivial if r/g odd; otherwise its odd part equals that of b^g+1. Indeed modulo any common odd divisor of b^n+1 and b^r−1, if r/g odd, raising the former congruence to r/g and the latter to n/g gives −1=1. If r/g even, n/g odd and Bezout gives b^g≡−1; conversely b^g+1 divides both. The normalization by b^r does not affect the gcd, as it is coprime b.

If r odd, the entire odd part of b^r−1 equals that of h/G0 (and that of h/gcd(h,4M)); hence in resonance it is a jth power. If r even and G0 has nontrivial odd part, g|r/2 and b^g+1 divides one of b^(r/2)−1 or b^(r/2)+1. Their odd parts are coprime, so the OTHER factor's odd part is intact in the reduced difference and hence must be a jth power. The same intact-factor conclusion is immediate when G0 has trivial odd part. Thus every resonance at growing r yields
    b^m±1 = 2^k Z^j,       m=r or r/2→infinity,
for some j in the fixed finite odd index menu. Reduce k modulo j, absorbing the remaining 2-power into Z, to obtain b^m = 2^a Y^j ∓1 with 0≤a<j. The fixed polynomial 2^a Y^j∓1 has at least two distinct roots since j≥3 and constant nonzero. The standard effective two-variable S-unit consequence (Győry–Yu, Acta Arithmetica 123 (2006), Theorem 1, https://doi.org/10.4064/aa123-1-2 , as in prior exact off-diagonal proof) gives only finitely many integer Y at which it has fixed prime support (the primes of b). There are only finitely many j,a, so no resonance for large r. Bounded r are covered by the prior fixed-shift cofactor gap applied with the fixed parity normalization, and constants may be reduced over a finite menu. Consequently the full moving parity-normalized power gap (4) holds for homogeneous +1 at ANY fixed base, all distances in the stated moving window, with a possible fixed finite adjustment to η for bounded r, off diagonal. The even power-of-two case is stronger in being entirely elementary by §4, with explicit exponent for all r≥2.

For homogeneous −1, the same argument excludes growing resonances whenever r/g is even (then G0=b^g−1 divides the minus factor, leaving plus factor intact at its odd primes), or whenever g=gcd(n,r) is bounded (removed odd gcd factors then have fixed finite possible support, and can likewise be absorbed modulo j into fixed leading coefficients). No statement is made about the final −1 case with unbounded g and odd r/g for bases outside the elementary mod-8 sector.

## 8. Actual high-root separation after natural scale matching

In every full-gap sector, set X=w x,Y=y as in §3, P=min(X,Y), and write Q=|fA−B|. Regardless of ordering signs,
    Q ≤ F |X²−Y²|/(X²Y²) + |c|(b^r+1)/P².
If P≥F^gamma for fixed gamma>rho/2, the final term is o(F^η). If X,Y are within a factor of two, the first term is ≤3F |X−Y|/P³. If outside that interval, |X−Y|≥P and P²≪F^(1−δ), so the following asserted lower bound is automatic. Combining gives
    |y−w x| >> F^(η−1) P³.                                   (8)
In particular for P≥F^(1/3+epsilon), gamma>rho/2, the actual root separation exceeds a constant times F^(η+3epsilon). For arbitrary actual prime squareowners p,q this excludes their lying exceedingly close to the naturally scaled multiple w p across these moving exponents. It is a literal joint actual prime-height gap, not a structured cofactor ansatz.

None of the results above forces arbitrary repeated owners to choose near-equal cofactors or near-equal scaled roots, and no claim of fixed-shift squarefree infinitude or isolated-owner rarity is made.
