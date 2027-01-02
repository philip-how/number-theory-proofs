# Power gap for actual square-root cofactors of ANY two distinct fixed shifts (off-diagonal)

2 January 2027. This generalizes the adjacent-shift Vieta theorem to arbitrary fixed integer shifts and fixed prime support, with a simpler uniform nonvanishing argument. It is essential to exclude equal chosen square-root divisors (a true common square divisor of the fixed shift difference). The pure dyadic adjacent theorem has no such exception automatically and has an elementary proof independent of S-unit finiteness.

**Theorem.** Fix integers a>b, a finite nonempty set of rational primes S, and δ>0. Write h=a−b>0. For sufficiently large positive S-smooth F (every prime factor of F in S), consider any positive integers x,y>1 giving actual square divisors F+a=A x², F+b=B y² with positive integer cofactors min(A,B)≥F^δ. Then either x=y and x²|h (whence A−B=h/x² exactly), or
    |A−B|≥F^η
for some fixed η>0 depending only on a,b,S,δ and uniformly all such actual x,y. In particular for a fixed integer base and any two fixed shifts, distinct actual square-root divisor cofactors at polynomial height cannot remain subpower-close. No individual squareowner is excluded by this result.

## Proof

If x=y the stated diagonal follows at once; it can really occur for h divisible by a square (e.g. F=2^n,a=4,b=0,x=y=2). Assume distinct x,y. If A=B, then A(x²−y²)=h, impossible because A>h for large F. Put Q=|A−B|≥1, ε=sign(A−B), U=A+B, S0=x+y, D=|y−x|≥1. The sign of y−x is ε once B>h, by (A−B)x²=B(y²−x²)+h (if y<x then B(x²−y²)>h). Substituting x=(S0−εD)/2, y=(S0+εD)/2 gives
    Q(S0²+D²)−2U S0 D=4ε h.
Let a_0=S0,a_1=D, a_(i+1)=(2U/Q)a_i−a_(i−1), and b_i=Q^i a_i. b_i are integers with recurrence b_(i+1)=2U b_i−Q² b_(i−1), and invariant conic gives
    b_(i−1)b_(i+1)=b_i²−4εh Q^(2i−1).                         (1)

First prove all b_i nonzero for large F in this polynomial-cofactor sector. If ε=−1, (1) rules out a first zero. If Q does not divide 4h, choose prime ell with q=v_ell(Q)>w=v_ell(4h). The conic gives v_ell(2U S0 D)=w, since its first term has valuation at least q>w. Put s=v_ell(S0),d=v_ell(D),v=v_ell(2U), so s+d+v=w<q. Initially v_ell(b_0)=s,v_ell(b_1)=q+d. At b_2 the second term's valuation exceeds the first by 2q+s−(v+q+d)=q+2s−w>0, hence v_ell(b_2)=q+d+v. Thereafter v_ell(b_i)=q+d+(i−1)v for i≥1 by induction: the second term exceeds the first by 2q−2v>0. No zero occurs.

It remains to handle ε=+1 and Q|4h, a fixed finite list of Q independent of F. If a first zero a_i occurs (necessarily i≥2), the preceding invariant conic implies a_(i−1)=±c0, where c0=2sqrt(h/Q)>0. Put L=2U/Q>2. The inverse recurrence a_(i−1)=L a_i−a_(i+1) expresses preceding terms as ±c0 V_j(L), where V_0=0,V_1=1,V_(j+1)=L V_j−V_(j−1). This sequence is positive strictly increasing for j≥1, so the sign must be positive because S0,D>0. Precisely S0=c0 V_i(L), D=c0 V_(i−1)(L). With w=(L+sqrt(L²−4))/2>1,
    V_k(L)=(w^k−w^(−k))/(w−w^−1),
so (L²−4)V_i V_(i−1)=P_(2i−1)(L)−L, where P_j is the monic trace polynomial P_0=2,P_1=X,P_(j+1)=X P_j−P_(j−1).

Let G=F+(a+b)/2, the literal midpoint. The opposite row sum gives 8G=U(S0²+D²)−2Q S0D. Substitute S0²+D²=L S0D+4h/Q, U=QL/2, and S0D=(4h/Q)V_i V_(i−1). Exact simplification yields
    4G = h P_j(L),       j=2i−1≥3.                            (2)
Since Q belongs to a finite fixed menu and U≥2F^δ, L≫F^δ. Also P_j(L)=w^j+w^−j≥(L−1)^j, so (2) implies j≤2/δ for all sufficiently large F. Only finitely many pairs Q,j can occur.

Clearing denominators in (2), with integer Z=2U, gives the fixed polynomial relation
    h Q^j P_j(Z/Q)−2(a+b)Q^j = 4Q^j F.                        (3)
The left side f(Z) is an integer polynomial with leading coefficient h, coefficient at Z^(j−1) zero, and coefficient at Z^(j−2) equal to −h j Q²≠0, by trace recurrence. Thus it has at least two distinct complex roots (if a monic normalization were a pure (Z−α)^j, the first coefficient forces α=0 and then the second is impossible). Its nonmonic leading coefficient is harmless for the standard fixed polynomial S-unit finiteness theorem: either enlarge the support by primes dividing h to regard every root as integral outside that support, or use the monic polynomial h^(j−1) f(Z/h) at input hZ. Since the RHS of (3) is supported on the fixed finite enlargement S union primes dividing 4Q, the usual two-root implication from Győry–Yu's effective two-variable S-unit theorem (Acta Arithmetica 123 (2006), Theorem 1, https://doi.org/10.4064/aa123-1-2, as in the audited fixed-smooth canonical Pell proof §2) gives finitely many inputs for each Q,j. Indeed in the fixed splitting field and after enlarging support by the root difference, (Z−α)/(β−α)−(Z−β)/(β−α)=1 is an S-unit equation. Thus no first zero at sufficiently large F in the claimed sector. This handles every Q|4h exception and does not need an index-uniform S-unit bound.

Finally suppose the power gap fails, choosing a sequence F→∞ with min(A,B)≥F^δ and Q=F^o(1). ratio y/x→1; distinct positive x,y imply |y²−x²|≥x, so Bx≤Qx²+h and x≥(B−h)/Q≥F^(δ−o(1)). Hence S0∼2x lies between F^(δ−o(1)) and O(sqrt F), and Q=S0^o(1). The exact equation B S0 D≤Q x²+h implies b_1=Q D<<Q² S0/B≤S0^(1−δ0+o(1)), δ0=min(δ,1/4)>0. Fix J>2/δ0. All integer b_i are nonzero by the preceding analysis, and their growth exponents log|b_i|/log S0 are bounded nonnegative for i≤J+1 by (1). Pass to a subsequence with limits α_i. Then α_0=1,0≤α_1≤1−δ0. If a first zero exponent α_i=0 occurs with prior α_(i−1)>0 (including i=1), equation (1) bounds the next integer by S0^(o(1)−α_(i−1))<1, impossible. Otherwise each positive α_i forces α_(i+1)=2α_i−α_(i−1), since Q^(2i−1)=S0^o(1) and 4h fixed. This gives α_J=1+J(α_1−1)<0, equally impossible. Thus a positive power gap exists, as claimed.

**Scope.** This rules out near-equality of actual OFF-DIAGONAL square-root cofactors at any polynomial height for arbitrary fixed shifts on smooth F. The finite diagonal common-square exception must not be omitted. It does not bound arbitrary cofactors of unequal size, nor isolated actual squareowners. The general proof is classical S-unit-assisted, while the special F=2^n,a=1,b=−1 permits the elementary Pell no-resonance and simpler nonvanishing argument in the [elementary opposite-sign Pell proof](dyadic-opposite-square-root-cofactor-gap.md). No fixed-shift squarefree-infinitude claim.

## Explicit power exponent (alternative direct bound)

One may take β=min(δ,1/4) and η=β³/1000 in the theorem, with a sufficiently large fixed threshold. Here is the direct finite descent replacing the compactness paragraph. Suppose Q=|A−B|≤F^η, all terms b_i nonzero by the preceding proof. The exact inequalities there give S0≥F^(β−η)/2 for large F, S0≪sqrt F, D≪Q S0/B. Hence Q≤S0^(2η/β) and the initial ratio |b_1/b_0|=QD/S0≪Q²/B≤S0^(−β) for sufficiently large F (use B≥F^β and S0≪sqrt F; the exponent slack absorbs constants). Fix J=ceil(4/β). For every 1≤i≤J the correction in (1) has magnitude
    4h Q^(2i−1) ≤ S0^(β/4)
once F is sufficiently large, since Q≤S0^(2η/β), η=β³/1000, and (2J−1)·2η/β < β/8. Until the first index i with |b_i|≤S0^(β/4), the ratio r_i=b_i/b_(i−1) obeys
    r_(i+1)=r_i (1−4εh Q^(2i−1)/b_i²),
so |r_(i+1)|≤|r_i|(1+S0^(−β/4)). Over the fixed J steps, all such ratios are ≤2S0^(−β)≤S0^(−3β/4) for sufficiently large F. A first small index i≤J necessarily exists: otherwise multiplying these J ratios from b_0=S0 gives |b_J|≤S0^(1−3βJ/4)<1. At the first small index i the ratio bound remains in force (including i=1), and b_i is a nonzero integer, so |b_(i−1)|≥S0^(3β/4). Equation (1) now gives
    |b_(i+1)|≤(S0^(β/2)+S0^(β/4))/S0^(3β/4)<1,
the required integer contradiction. Thus the gap exponent is explicit. The required sufficiently-large threshold is effective from the earlier fixed-polynomial effective S-unit cutoff (a finite list of polynomials after Q|4h and bounded odd index), along with the elementary inequalities. For pure dyadic adjacent shifts the same direct descent and elementary nonvanishing proof give effective thresholds without S-unit input.

## Corollary: prescribed different leading multipliers, including a single fixed shift at two exponents

Fix positive integers u,v and integer shifts a,b with va≠ub. Suppose F is S-smooth as above, and actual chosen square-root divisors x,y>1 satisfy
    uF+a=A x²,       vF+b=B y²,
with min(A,B)≥F^δ. Multiply the first row by v and second by u. Their common leading integer is F'=uvF, supported on the fixed enlargement of S by factors of uv, with shifts va,ub and exact positive cofactors vA,uB. Theorem (interchanging row order if needed) applies with exponent parameter δ/2 for all large F, since min(vA,uB)≥(F')^(δ/2). Either x=y and x²|va−ub, or
    |vA−uB| ≥ F^η'
with η'=min(δ/2,1/4)³/1000, for all sufficiently large F. In particular take F=2^n, u=1,v=2^r for any fixed integer r≥1 and a=b=c≠0. For chosen actual square-root divisors of 2^n+c and 2^(n+r)+c with polynomial-size cofactors A,B, one must have either the equal-divisor exception x=y with x²|c(2^r−1), or the normalized cofactor power gap |2^r A−B|≥2^(n η'). This is a SAME fixed-shift, two-exponent result, not a varying-shift heuristic. It is valid for any fixed integer base in place of 2. No conclusion is asserted when the shifted leading multipliers vary with n or their normalized shifts coincide.
