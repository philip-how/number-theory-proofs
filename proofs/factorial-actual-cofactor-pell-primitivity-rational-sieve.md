# Fundamental Pell units of genuine single factorial-owner cofactors: rational trace sieve

2 January 2027. AI-assisted proof note. This concerns the actual cofactor (n!+c)/P^h of a SINGLE owner, not a cofactor pair or a replacement row. The main new mechanism is the Weil image deficiency of the rational trace C_ell(k)=2s+2c/P^h, uniform even in the growing prime root index ell. Together with the 2-adic index bound and weighted factorial root-label argument it excludes all proper Pell powers of the translated actual cofactor, in a polynomial owner-height range. It does not exclude an arbitrary cofactor or prove squarefree infinity.

## 1. Statement

Fix a nonzero integer c, integer h>=2, real A with 1<=A<2, real B>0, and beta>=0 with A/2+beta<1. In the dyad X<=n<=2X let S_X be ANY prescribed menu of at most X^beta integers s with |s|<=X^B. For every genuine positive integer divisor base P with P^h | n!+c, P<=X^A and P^h>2|c|, put

    T=(n!+c)/P^h,    E=T+s+sqrt((T+s)^2-1).

For sufficiently large X, E is a positive nonsquare-field algebraic integer norm-one unit. Outside O_(c,h,A,B)(X^(A/2+beta) (log X)^C) physical rows for an absolute exponent C (e.g. C=12 suffices), simultaneously for EVERY such P and s, E is the fundamental positive unit of the full ring of integers and that field has no norm-minus-one units. In particular all exterior prime-power owners n<P<=n^(2-epsilon) with fixed h and fixed s have this property on density-one rows (apply a slightly larger A<2 to absorb dyadic constants). No primality assumption on P is needed. The lower condition P^h>2|c| excludes trivial fixed small divisor bases.

For a fixed s, this excludes an actual cofactor T having T+s=C_j(k)/2 for any j>=2 and integral norm-one trace k>2, including arbitrarily growing j; it also excludes T+s=(k^2+2)/2 for integral norm-minus-one trace k. Earlier fixed-degree cofactor polynomials cover individual fixed j but not the simultaneous unrestricted j. The proof below needs no GRH, abc, or effective subspace theorem.

## 2. Uniform bound on the root degree

Let E=eta^m, where eta>1 is the generator of the positive norm-one subgroup, m>=1. Write

    t=s+c/P^h,      gamma=t+sqrt(t^2-1).

Either branch may be chosen; they are inverse roots of the quadratic with rational trace 2t and product 1. Since P^h>2|c|, 2t is not an integer (the nonzero correction 2c/P^h has absolute value <1), so gamma is not an algebraic integer; neither branch is an algebraic integer. In particular gamma cannot be multiplicatively dependent with the algebraic integer unit eta: a nonzero power of gamma equal to an integral unit would imply gamma integral (integral closure, also after inversion since the other branch has the same nonintegral trace). Neither gamma is a root of unity.

At every actual row v_2(P^h)<=v_2(c) for sufficiently large n, since v_2(n!)>v_2(c) and P^h divides n!+c. Therefore t is a 2-adic integer, and gamma and gamma^-1 are 2-adic units in every completion. Eta is an integral unit. The exact identity

    (eta^m-gamma)(eta^m-gamma^-1)=2(n!/P^h) eta^m

has right hand 2-adic valuation n+O_c(log n). Also gamma-gamma^-1=2 sqrt(t^2-1) is nonzero since t is not a half-integer, and its valuation has absolute value O_(c,h,A,B)(log X), because t has rational numerator and denominator of polynomial height. Thus one factor has valuation >=n-O_(c,h,A,B)(log X). The high factor is nonzero by the same identity.

Use the same precise Bugeaud--Laurent Corollary 1 as in the audited positive factorial midpoint proof (primary: https://irma.math.unistra.fr/~bugeaud/travaux/logpadicdef.pdf). For multiplicatively independent algebraic p-units b1,b2 of compositum degree <=D, positive exponents m,1 and logarithmic height parameters H_i>=max(h(b_i),log p/D_loc), it gives at fixed p,D the upper bound

    C_(p,D) H_1 H_2 max(1,log(2+m/(D_loc H_2)+1/(D_loc H_1)))^2.

Here p=2, D<=4, b1=eta, b2=the branch gamma^+/-1. Eta's height is (log eta)/2, bounded below absolutely because its integer trace is >=3. Take H_1 comparable to log eta=(log E)/m << X log X/m. The rational trace of gamma has numerator and denominator bounded by X^O(1), so h(gamma)=O(log X) by the elementary root height estimate; take H_2 comparable to log X (inverse branch same height). This proves

    X << (X log^2 X/m) log^2(2+m),
    m << log^2 X (loglog X)^2

by eventual monotonicity of x/log^2(2+x). The estimate is uniform for all prescribed s, and also applies to any integral norm-one root, not just the generator.

If E is not the fundamental positive unit in the full ring of integers, then either it has an odd-prime-index norm-one root, or it is the square of some integral unit (norm +1 or -1). This includes the case where the field has a norm-minus-one unit, since every positive norm-one unit is then a square of an integral unit. Hence all exceptions meet one of

    C_ell(k)=2T+2s       (ell odd prime <= M:=C log^2 X (loglog X)^2),
    k^2=2T+2(s+1)        (norm-one square),
    k^2=2T+2(s-1)        (norm-minus-one square).

C_j is the integral monic trace polynomial defined by C_0=2,C_1=k,C_(j+1)=k C_j-C_(j-1); C_j(z+z^-1)=z^j+z^-j. For odd-prime root k is the integer trace of a positive norm-one unit; for a norm-minus-one square k is the integer trace z-z^-1 of the square root. There is no assumption on j of an initial proper power, since it has a prime divisor or is a square.

## 3. Uniform forbidden-residue density for an odd root

Fix one s and odd prime ell<=M. Put L=lcm(h,ell). Let q be a large prime with q≡1 mod L, q∤2c. If s is not exactly +/-1 exclude q|(s^2-1); when s=+/-1 treat the double denominator root explicitly below. The actual trace equation requires, at every such q<=X not dividing P,

    C_ell(k) = 2s + 2c/P^h mod q.

Also P cannot be zero mod these q because q<=n, q∤c, P^h|n!+c. Work in F_q. For u in F_q^* with u^2-2su+1 nonzero set

    R(u)=2c u/(u^2-2su+1).

Count u which are NOT ell-th powers in F_q^* and for which R(u) is an h-th power in F_q^*. By orthogonality with a character chi_L of exact order L, put chi_h=chi_L^(L/h), chi_ell=chi_L^(L/ell). The count is

    sum_u (1-(1/ell) sum_(b=0)^(ell-1) chi_ell^b(u))
              * ((1/h) sum_(a=0)^(h-1) chi_h^a(R(u)))
      = (1-1/ell) q/h + O_h(sqrt q),

uniformly in ell, s and the allowed q. Indeed every nontrivial character term is a Weil multiplicative sum with a bounded number of distinct zeros/poles. If s^2!=1 mod q, R has simple poles at the two distinct nonzero denominator roots in the algebraic closure. For a nonzero a the function R(u)^(aL/h) u^(bL/ell) has at either pole order -aL/h not divisible by L, so is not an L-th power up to scalar. For a=0,b!=0 its zero at 0 supplies the obstruction. If s=+/-1, the pole is double at u=s; the same argument works unless h divides 2a. The only nonzero remaining case is h even and a=h/2, when the zero at u=0 has normalized order a/h+b/ell=1/2+b/ell, not an integer because ell is odd. Thus all nontrivial terms have at least one order not divisible by L. Applying the usual Weil bound to the rational character function (replace denominators with powers modulo L; only a bounded number of distinct roots) gives O(sqrt q) with an absolute constant. Sum of absolute Fourier weights is <=2, so there is no loss growing with ell. The trivial term differs from q by O(1) excluded poles and zero.

For each counted u there are exactly h nonzero P residues with P^h=R(u). Each such P is FORBIDDEN for the trace congruence: it gives

    u+u^-1 = 2s+2c/P^h.

If k were a solution, let z solve Z^2-k Z+1=0 in F_(q^2). Then z^ell is u or u^-1. If z lies in F_q^* this contradicts the non-ell-power property. Otherwise z^q=z^-1, so the order divides q+1. Since z^ell in F_q, z^(q-1) has order dividing both ell and q+1, coprime because q≡1 mod ell and ell odd. Thus z lies in F_q after all. Equivalently only +/-1 could be in the intersection and they are ell-powers. Each P receives at most two u labels since u solves its displayed quadratic. Consequently the number of forbidden nonzero P residues is at least

    (h/2)((1-1/ell)q/h - O_h(sqrt q)) >= q/4

for all sufficiently large q depending only on h (ell>=3). This remains valid if h and ell share factors; the common character argument used L=lcm(h,ell), not a false independence assumption.

## 4. Even roots and the ordinary additive large sieve

The two possible square equations require

    k^2 = 2(s+tau)+2c/P^h mod q,       tau=+/-1.

For even h and s+tau!=0, this implies that 2(s+tau)P^h+2c is a square residue (multiply by P^h, already a square). For q∤2c h(s+tau), the polynomial has simple nonzero roots and is not a square over the algebraic closure; Weil gives (1/2+o(1))q nonsquare residues uniformly. For odd h multiply instead by the square P^(h+1), obtaining the necessary square-residue condition on 2(s+tau)P^(h+1)+2cP; its root at 0 is simple for every q∤2c, so again it is nonsquare, including s+tau=0. In the remaining degenerate case h even, s+tau=0, the EXACT equation yields z^2=2n!+2c with z=P^(h/2)k integral. This single fixed quadratic has O_c(log^2 X) physical rows by the same root-label argument in Section 5 (degree two, fixed separable polynomial); it need not be sieved in P. Thus all nondegenerate even-root cases have a constant forbidden-residue proportion at every sufficiently large good q<=X.

Take Y=X^A and Q=floor(sqrt Y), reducing to Q<=X/2 if needed; for A<2 this is automatic eventually. For each fixed s,ell choose q in (Q/2,Q] satisfying q≡1 mod L and the stated good conditions. Uniform Siegel--Walfisz (L=O_h(polylog X)) yields #q >>_h Q/(ell log Q) since phi(L)<=h ell. Deleting divisors of c h and the nonzero s^2-1 costs O_(c,h,B)(log X), negligible here. For the even case take all good primes in the interval, #q>>Q/log Q.

For an integer set B contained in [1,Y], denote its size by Z and suppose its residues mod each of these q occupy <=(1-delta)q classes, with delta>=1/4. Finite Parseval and Cauchy give

    sum_(a=1)^(q-1) |sum_(b in B) exp(2 pi i a b/q)|^2
      = q sum_r count(r)^2 - Z^2 >= (delta/(1-delta)) Z^2.

The classical additive large sieve over reduced fractions a/q, q<=Q, bounds the total by (Y+Q^2) Z. Hence Z<< (Y+Q^2)/#q. Applied to the fixed s,ell candidates P this proves

    #P <<_h ell sqrt Y log Y,

and O_h(sqrt Y log Y) in either nondegenerate even case. All residue constraints were necessary at actual rows, so these sets can be formed independently of n. This large sieve is unconditional; no prime-P distribution or probabilistic factorial digits enter.

## 5. Uniform fixed-base trace fibre: elementary weighted root labels

For a fixed P,s,ell, the odd equation is

    G(k):= P^h(C_ell(k)-2s)-2c = 2 n!.

For an even equation use G(k)=P^h(k^2-2(s+tau))-2c. These polynomials are separable: in odd degree the critical values of C_ell are +/-2, as follows by differentiating C_ell(z+z^-1)=z^ell+z^-ell at z!=+/-1; at +/-2 the derivative is nonzero in characteristic zero. The actual level 2s+2c/P^h is neither +/-2 because it is not an integer. In degree two, the level is nonzero for the same reason. Take degree d=ell or2. Leading coefficient a=P^h and coefficient logheight U=O_(h,A,B)(d+log X) by the trace recurrence. The integer discriminant is nonzero and standard Mahler discriminant bound gives log|disc G|=O(d(U+log d)). Define at each prime q the local loss budget

    C_q=v_q(a)+v_q(disc G).

To justify the root labels uniformly including bad primes, take all roots alpha_i in an algebraic closure of Q_q, v_q(q)=1. Integral coefficients imply via the multiplicative Gauss norm that the sum of negative root valuations is at least -v_q(a). For any pair the negative valuation of alpha_i-alpha_j is at least the sum of the negative parts of the two root valuations. The total negative pair valuations is hence at least -(d-1)v_q(a). The discriminant formula then bounds the sum of positive pair separation valuations by v_q(disc G)/2. Choose for each integer solution k a root alpha closest in valuation. Every other root beta contributes v_q(k-beta)<=v_q(alpha-beta) by maximality and ultrametricity. From v_q(G(k))>=v_q(N!) for a block starting at N we get

    v_q(k-alpha)>=v_q(N!)-C_q.

The total budget sum_q C_q log q is O(d(U+log d))=polylog X. For roots not uniquely closest use any fixed tie rule.

Put w_q=(v_q(N!)-C_q)_+ log q, W=sum_q w_q. Thus W=log(N!)+O(polylog X), w_2>=c_0 X for large X because C_2=polylog X. A pair of distinct integer solutions with the same label at q has v_q(k-k') log q>=w_q. Distinct n give distinct k for fixed polynomial. At all solutions the special trace archimedean estimate is

    log |k| <= log((N+J)!)/d + O(1)

uniformly for a block N<=n<=N+J: odd trace uses alpha^ell=E with alpha>1, k=alpha+alpha^-1<=2 E^(1/ell), E=O(n!) since P>=1, |s| polynomial; even uses k^2=2T+2(s+tau)=O(n!). Thus the same bound with O(1) controls log|k-k'|.

Retain a largest common 2-label class of size t among all k in the block (lose at most factor d). Weighted label agreement summed over all ordered pairs, including the diagonal, is at least

    t^2 [W/d+(1-1/d)w_2],

because at q=2 all labels agree, and at any other q the sum of squared occupancies of <=d labels is at least t^2/d. On the other hand the diagonal contributes tW, and each distinct pair at most M0=log((N+J)!)/d+O(1), by divisibility of its difference. Hence

    t^2 [W/d+(1-1/d)w_2-M0] <= t(W-M0).

Choose J=floor(min(X,c_1 d X/log X)) for sufficiently small absolute c_1. Then the bracket is >>X, since log((N+J)!)-log(N!)<=O(J log X), the total bad-prime budget is polylogarithmic, and (1-1/d)w_2>=w_2/2. So t=O(log X). Restoring d labels and summing O(1+log X/d) blocks gives the uniform fibre bound

    #physical rows for fixed P,s,ell = O((d+log X)log X).

Exactly the same argument with fixed G(z)=z^2-2c, G(z)=2n!, degree 2, proves the O_c(log^2 X) degenerate even-case count in Section 4. No irreducibility, splitting field estimate or generic root-spacing theorem is used in this section; only the elementary local labels already underlying the published sparse polynomial fibre theorem.

## 6. Total count and scope

For each fixed s sum over odd ell<=M and their independently sieved candidates. The bound is at most

    O(sqrt Y (log Y)(log X) sum_(ell<=M) ell(ell+log X))
      = sqrt Y (log X)^O(1).

Using M=O(log^2 X (loglog X)^2), absolute exponent 12 is more than sufficient. Even cases have the same or smaller bound, plus the fixed quadratic. Multiplication by |S_X|<=X^beta gives the theorem. The estimates also apply to Y between X and X^2/(log X)^K with Q<=X/2; for fixed s, a sufficiently large absolute K (e.g. 30) gives o(X) exceptions with Y at this near-quadratic endpoint.

Compared with the earlier fixed-degree factorial polynomial cofactor theorems, the new part is the UNIFORM unrestricted Pell power index, controlled by the 2-adic two-log estimate and a character sum whose loss is independent of the growing ell. It also permits all signed midpoint integers in a polynomial-size prescribed menu. The conclusion is an actual single-cofactor structure restriction. A generic T need not be a proper Pell trace and may already have a primitive unit; hence this neither bounds the number of arbitrary square owners nor solves a fixed shift. No independent novelty/priority claim.
