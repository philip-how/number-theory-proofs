# Effective finite-place rigidity of actual repeated-divisor graphs

28 December 2026. A direct owner/cofactor theorem. This is an exclusion of bounded-complexity algebraic graphs carrying actual repeated divisors near the top power bound. It does not impose a rational congruence shape on the divisor, but still assumes an algebraic graph; it does not exclude generic singleton owners or prove fixed-shift squarefree infinitude.

## Theorem

Fix integers h>=2 and degree caps. Let B(Y) in Q[Y] be nonconstant squarefree of degree q>=1, and G(P,Y) in Q[P,Y] an irreducible polynomial of degree d>=1 in P. Their rational coefficient heights are at most H>=2 (numerator and positive denominator in lowest terms). Suppose y,p,Q are positive integers satisfying
             G(p,y)=0,    p^h Q=B(y)>0.
Assume y>H^C for sufficiently large effective C depending only on fixed degrees and h. If G depends on both variables, then:

1. Its leading P coefficient is constant, so normalize G monic. Write G=Σ_{i=0}^d A_i(Y) P^i, A_d=1. Put A_0=(-1)^d N(P), M=deg A_0. Then A_0!=0, M=deg_Y G>=1, and
                hM <= d q,   A_0(Y)^h divides B(Y)^d in Q[Y].
   In particular d>=h.

2. Every root ξ of B has multiplicity j_ξ in A_0, 0<=j_ξ<=floor(d/h), and
             ord_ξ A_i >= ceil(j_ξ−i/h),
             deg A_i <= (d−i)M/d,
where negative lower orders are vacuous. Thus M=Σ_ξ j_ξ. If d<2h, each j_ξ∈{0,1}; consequently A_i=0 for 1<=i<h. In this range the actual cofactor has exact expression
       Q=−[B(y)/A_0(y)] [p^(d−h)+Σ_{i=h}^{d−1} A_i(y)p^(i−h)].
   At d=h, G=P^h+A_0(Y), with squarefree A_0 dividing B up to scalar: all nontrivial bounded-degree root descriptions become pure powers of divisors of the original polynomial.

3. Either the graph is exactly the tautological fixed-cofactor graph
                 G=P^h−B(Y)/Q_*
   with d=h and Q=Q_* a positive rational integer determined by G, OR hM<dq and
                Q >= H^(−C) y^((dq−hM)/d) >= H^(−C) y^(1/d).
   The exponent is quantized by the actual norm degree M. In particular any actual divisor with cofactor subheight (log Q=o(log y) and log H=o(log y)) on a bounded-degree algebraic graph must have its graph equal to the tautological equation.

4. If B is irreducible over Q, then A_0=a B^j for some nonzero rational a and integer j>=1. Except for the tautological graph, j<=floor((d−1)/h), so
            p <= H^C y^[q floor((d−1)/h)/d],
            Q >= H^(−C) y^[q(d−h floor((d−1)/h))/d].
   In particular if d=h the tautological graph is the only possibility; d<h is impossible.

If G is univariate in P, irreducibility and rational root make G linear and p<=H^O, so Q>=H^(−C)y^q; if univariate in Y, y<=H^O is excluded by threshold. Constant graph impossible. The theorem is uniform in the coefficients, degree caps fixed. No optimized C claimed.

## 1. Effectivity and weighted degree

We use the same primary Runge theorem as the [strict all-depth residue margin](shifted-power-all-depth-strict-moving-runge.md): P.G. Walsh, *A quantitative version of Runge's theorem on diophantine equations*, Acta Arith.62 (1992),157–172, DOI 10.4064/aa-62-2-157-172, introduction lists Runge conditions C1–C4 and the Hilliker–Straus fixed-degree coefficient-height bound. For a rational irreducible polynomial of fixed degrees and rational coefficient height H, clear denominators (bounded H^O by fixed number of coefficients). If C1 fails (highest power in either variable appears with nonconstant coefficient in other), or C2 fails (monomial above line joining pure highest variable powers), all integral points have coordinates <=H^O. This requires only irreducibility over Q, not absolute irreducibility. All points here integral.

Apply this to G. A nonconstant leading P coefficient fails C1, so it is constant and we may normalize monic at H^O cost. C1 also means the term of highest Y-degree occurs as A_0's degree; since G is not divisible by P, A_0!=0. Denote M=deg_Y G=deg A_0. C2 implies
                    deg A_i <= (d−i) M/d.
This immediately bounds roots p at real y>>H^O by
                    |p| <= H^O y^(M/d)
(for example scale P by y^(M/d) and apply elementary Cauchy bound). No unproved leading-orbit hypothesis is needed.

## 2. Transfer integrality to the actual cofactor, including all finite places

Let L=Q(Y)[P]/(G), a field of degree d over Q(Y) (Gauss lemma). View P and f=B(Y)/P^h as algebraic functions in L. P is integral over Q[Y] since G is monic; f need not a priori be integral.

Suppose f has a pole at some place of L above a finite value of Y (over the algebraic closure). Its minimal polynomial over Q(Y), cleared primitively to W(Y,Z) in Q[Y,Z], is irreducible. W divides the nonzero resultant eliminating P between G(P,Y) and P^h Z−B(Y). Nonzero follows from P not identically zero on any conjugate root; degree and rational coefficient height of the resultant are bounded by fixed powers of H (Sylvester determinant). Fixed-degree rational factor coefficients have height H^O by Gauss lemma and univariate factor height after Kronecker substitution with degree-preserving base. Thus W has bounded degrees and height H^O.

If the leading Z coefficient of W were a constant nonzero, then normalize monic: all roots Z at Y near any finite complex point are bounded by Cauchy's bound, contradicting the pole on a conjugate branch. Hence W fails Runge C1. Since the original actual cofactor Q is integer, W(y,Q)=0: substitute Z=B(Y)/P^h into W, multiply by P^(h deg_Z W), and use divisibility by the monic G in Q[Y,P], then evaluate at p>0 and y. Effective Runge yields y<=H^O, contrary to threshold. A pole also ensures W depends on both variables; no constant-algebraic-function exception here.

Therefore f has no finite Y-poles at any algebraic branch. It is integral over Q[Y]: equivalently every coefficient of its characteristic polynomial over Q(Y) is a symmetric combination of conjugate branch values and a rational function with no finite poles, hence polynomial. In particular N(f) and N(P) are polynomials, and exact equality P^h f=B gives
                 N(P)^h N(f)=B^d.
So A_0^h | B^d and M h<=dq. As B squarefree, every multiplicity j_ξ<=floor(d/h), proving d>=h when M>=1.

This is the actual finite-place argument: one cannot merely choose arbitrary bounded-height formal cofactor; it is the exact divisor quotient and its integrality at the actual point giving the Runge transfer.

## 3. Local multiplicity constraints on every graph coefficient

Fix any root ξ of B. Extend valuation normalized by v(Y−ξ)=1 to all Puiseux roots P_1,...,P_d of G, counted with multiplicity. Monicity gives v(P_l)>=0, and regularity of f on every branch gives
               h v(P_l) <= v(B)=1.
The sum of these valuations equals j_ξ=ord_ξ A_0. Since A_i is a signed elementary symmetric function of d−i roots, each term omits at most i root contributions, each at most1/h. Thus every term has valuation >=j_ξ−i/h. The coefficient is a polynomial (integer valuation), proving ord_ξ A_i >=ceil(j_ξ−i/h). This does not require unramified local places or simple roots of G.

If d<2h, then every j_ξ∈{0,1}, A_0 squarefree up to scalar; for 1<=i<h the local order is >=1 at every root of A_0. Hence A_0 divides A_i, but deg A_i<M, forcing A_i=0. The exact graph equation at (p,y) gives p^h[p^(d−h)+Σ_{i=h}^{d−1}A_i(y)p^(i−h)]=−A_0(y). Multiplying by B(y)/A_0(y) gives the cofactor identity. At d=h, only p^h+A_0(y)=0 remains.

## 4. Boundary classification and strict cofactor lower bound

If hM<dq, then p upper bound from §1 and B(y)>=H^(−O)y^q (nonzero leading coefficient and y>>H^O) imply Q>=H^(−O) y^(q−hM/d). Since dq−hM is positive integer, this proves strict cofactor gap ≥y^(1/d)/H^C.

If hM=dq, all q roots of B must have multiplicity j_ξ=d/h (maximal) in A_0. Thus d=h j with j integer and A_0=a B^j. For i not divisible h, §3 gives divisibility of A_i by B^ceil(j−i/h), whose degree is strictly larger than (d−i)M/d=q(j−i/h). Hence A_i=0. For i=h r, coefficient degree bound and divisibility force A_i=a_r B^(j−r) with rational scalar a_r (possibly0, a_j=1). Therefore
           G(P,Y)=B(Y)^j F(P^h/B(Y)),
           F(Z)=Σ_{r=0}^j a_r Z^r in Q[Z], monic.
At actual point F(1/Q)=0, rational root. If j>1, factor F=(Z−1/Q)F1 in Q[Z] and homogenize this factorization:
 G=(P^h−B/Q) · [B^(j−1) F1(P^h/B)],
two nonconstant rational polynomial factors, contradicting irreducibility. Thus j=1,d=h and G=P^h−B/Q_* exactly with Q_*=Q fixed by graph. This proves dichotomy.

When B irreducible all j_ξ equal j, A_0=a B^j, M=qj. Then beyond tautological case j<=floor((d−1)/h), yielding the stated stronger bound.

## 5. Actual dyadic owner applications and precise limitation

Take B(Y)=2^r Y^q+c, fixed q>=1 and signed integer c!=0, with n=qk+r, Y=2^k, r signed integer possibly moving. This B is squarefree (constant nonzero, derivative vanishes only at Y=0), height includes 2^|r|. For c=+3 or −3 B is irreducible by 3-adic Eisenstein (power-of-two leading coefficient a 3-unit). Let H include all graph rational coefficient heights, |c|, and 2^|r|. If log H=o(k), then any actual positive divisor p with p^h|2^n+c, p lying on irreducible bounded-degree algebraic graph G(p,2^k)=0, must obey:
 - d<h impossible when genuine graph depends on both variables.
 - if c=±3 and d=h, only graph P^h−(2^rY^q+c)/Q, i.e. tautological constant-cofactor graph.
 - for c=±3 and d>h, p≤ (2^n)^([floor((d−1)/h)]/d+o(1)); equivalently cofactor ≥(2^n)^(1−h floor((d−1)/h)/d−o(1)). Example h=2,d=3,4,6 give p≤(2^n)^(1/3,1/4,1/3+o(1)) respectively. (Exponents for d4 and d6 improve the naive upper 1/2; d3 same 1/3 gap.)
 - for general fixed c with possible reducible B, nontrivial graphs always cofactor ≥Y^(1/d−o(1)), and at degree d=h the graph must be pure power of a divisor of B as in §3.

The theorem works with moving b>=2,Y=b^k,n=qk+r and B=b^rY^q+c whenever H subheight includes b^|r|. It also works for fixed squarefree polynomial families evaluated at any large integers y without power assumption.

These are actual deterministic graph rigidity statements, not a density or heuristic argument. There is no claim that an arbitrary actual owner p satisfies such a small-degree graph. Indeed graph Q P^h−B(Y)=0 is always available if actual Q is small, and our classification explicitly retains that tautology. The new restriction is that no OTHER bounded-complexity algebraic owner graph can carry such a very-high power divisor of a squarefree polynomial value, and below the first saturation degree h no genuine graph is possible at all. No generic square-owner exclusion.

## 6. Exact multi-point graph-factor inventory at the extreme high-owner band

The same theorem can be applied to a reducible rational polynomial G(P,Y), with fixed degree caps d0 in P and a0 in Y and coefficient height <=H. Suppose there are any finite number of actual points (p_i,y_i,Q_i) with p_i^h Q_i=B(y_i)>0, G(p_i,y_i)=0, where
        y_i>H^C, p_i>H^C,   Q_i< y_i^(1/d0)/H^C
for sufficiently large common effective C (degree caps fixed). Factor G into rational irreducibles; their coefficient heights remain H^O by fixed-degree factor bounds. For each point choose one irreducible factor vanishing there. The y_i and p_i thresholds exclude univariate factors. The strict cofactor upper bound excludes every nontrivial graph case by the theorem, because its owner degree d<=d0 and cofactor lower bound is >= y_i^(1/d)/H^O. The factor must therefore be precisely a scalar multiple of Q_i P^h−B(Y).

These binomials are irreducible even over algebraically closed constant field in variables P,Y: at any simple root ξ of B, the polynomial P^h−B(Y)/Q_i is Eisenstein for valuation Y−ξ over the corresponding local field, and hence irreducible over Qbar(Y); monicity then gives irreducibility in Qbar[Y,P]. They are pairwise nonassociated for distinct positive values Q_i. Consequently
      ∏_(distinct Q_i) (Q_i P^h−B(Y)) divides G(P,Y) in Q[P,Y].
In particular the number t of distinct actual cofactor labels satisfies
            t <= min(floor(d0/h),floor(a0/q)).
This exact factor inventory applies regardless of how points or graph are chosen and requires no independence or distribution assumption. For fixed-degree small-height graphs, sufficiently high actual repeated owners with many distinct small cofactors cannot lie on a common algebraic graph: its only permitted factors at those points are the precise actual tautologies. It is a deterministic separation statement rather than an unrestricted count of rows.

## 7. No initial resonance hypothesis for very high algebraic owners of shifted powers

The polynomial input B in §5 was written only when n=qk+r with q bounded and |r| small. In the very-high-owner band one can REMOVE this hypothesis altogether, because a bounded-degree graph itself forces a rational Newton slope. This yields an exact classification of the original graph, not only its pullback.

**Theorem (nonresonant graph).** Fix h>=2 and degree caps d0,a0. There are effectively computable constants C,C1>0 and eta>0, depending only on these caps and h, such that for arbitrary integers b>=2,c!=0, positive k,n,p,Q, Y=b^k, and any irreducible rational polynomial G(P,Y) of the fixed degree caps and coefficient height <=H (H>=max(2,|c|)), suppose
       p^h Q=b^n+c>0,  G(p,Y)=0,  p>H^C,  Q<Y^eta/H^C.
Then there exist coprime positive integers a,b0, bounded solely by the degree caps and h, such that the original G, up to nonzero rational scalar, is exactly
       (Q P^h−c)^b0 − b^(b0 n−a k) Y^a.
Moreover Q<=H^C1 and |b0 n−a k| log b<=C1 log H. Thus every very high owner on a fixed-degree small-height graph, regardless of the exponent ratio n/k, lies on the exact fractional-power tautology. In particular d=deg_P G is h b0, deg_Y G=a, and gcd(d/h,a)=1. If not of this form, the cofactor is at least Y^eta/H^C (or the owner itself small <=H^C). This is shape-specific, not a theorem that arbitrary owners admit such graphs.

### Proof

Write λ=log p/log Y. G cannot be univariate P because irreducibility and actual rational root would give p<=H^O; it cannot be univariate Y since the cofactor upper bound and Q>=1 give Y^eta>H^C. Let G=Σ c_(ij) P^i Y^j. A nonzero coefficient has modulus in [1/H,H]. Choose a monomial with largest exponent iλ+j and a distinct one with second-largest exponent. At actual (p,Y) their exponent gap is at most (2log H+log M)/log Y, where M is a fixed upper bound for number of monomials: otherwise the largest monomial dominates sum of all others, contradicting G=0. If their P exponents coincide, gap is a nonzero integer, impossible for C large and eta small. Thus setting λ0 to their rational equality slope gives
        |λ−λ0| log Y <= 2log H+log M.
λ0 has bounded numerator and denominator. It cannot equal zero since that gives p<=H^O (choose C beyond this); it cannot be negative as λ>0 and its nonzero magnitude is bounded below by reciprocal of fixed d0, whereas log H/log Y<eta/C. Hence λ0>0. In particular p grows at least Y^(1/(2d0)) after choosing eta small. This also ensures |c|/(p^h Q) tiny because |c|<=H.

Write h λ0=a/b0 in lowest terms, a,b0 positive and bounded. From b^n=p^h Q−c, taking real logs gives
         |b0 n−a k| log b=O(log H+log Q),
because n log b=h log p+log Q+O(|c|/(p^h Q)). All O constants here fixed-degree. Choose fixed Bezout integers u,v with u b0+v a=1, and put
         Z=b^(u k+v n),   R1=b^[v(a k−b0 n)],  R2=b^[u(b0 n−a k)].
The exponent of Z is integer; log Z=log Y/b0+O(log(HQ))>0 for eta sufficiently small. In fact log Z>=log Y/(2b0). Exact
         Y=R1 Z^b0,    b^n=R2 Z^a.
Both R1,R2 positive rational numbers with heights <=(HQ)^O. The polynomial B0(Z)=R2 Z^a+c is squarefree, and G(P,R1 Z^b0) has bounded degrees and coefficient height <=(HQ)^O, with same bounds for all irreducible factors. At actual p,Z choose a factor G0 vanishing there.

We may apply the previous graph theorem in Z with height H'=(HQ)^C2, C2 fixed large enough for coefficients of B0,G0. In fact Q<Y^eta/H^C and Q>=1 imply H Q<=Y^(2eta) for C>=1; hence H'<=Y^(2C2 eta). Select eta small enough that Z>>H'^(C3) for the previous effective threshold and Q<Z^(1/d')/H'^(C3) for all possible owner degrees d' (bounded by d0), using log Z>=log Y/(2b0). Univariate factor in P impossible because p>=Y^(1/(2d0))>>H'^O; univariate factor in Z likewise. Thus previous theorem forces G0 to be the tautological irreducible graph
                   P^h−(R2 Z^a+c)/Q,
up to scalar.

Now set R(P,Y)=(Q P^h−c)^b0−(R2^b0/R1^a)Y^a. Its pullback by Y→R1 Z^b0 vanishes identically modulo G0, as does G(P,R1 Z^b0). Therefore G divides R over Q(Y)[P]. Explicitly if gcd(G,R)=1 in Q(Y)[P], a Bézout polynomial identity expressing 1 as their combination would survive the substitution Y→R1 Z^b0 (transcendental, so nonzero rational denominators remain nonzero) and reduction modulo G0, contradiction. Since G is irreducible and primitive in P, the divisibility holds in Q[Y,P] up to scalar.

R itself is irreducible, even over algebraically closed constants: regard as polynomial in Y over Qbar(P), take valuation at any simple zero of Q P^h−c (simple since Q>0,c!=0, characteristic zero). Each Y root has valuation b0/a, denominator a since gcd(a,b0)=1. Its extension degree over Qbar(P) must be divisible by a by ramification (or Newton polygon with numerator and denominator coprime); degree a therefore irreducible. Leading Y-coefficient is constant nonzero, so R primitive and irreducible in Qbar[P,Y]. Consequently G is a scalar multiple of R. Exact R2^b0/R1^a=b^(b0 n−a k) by Bézout, proving the asserted original graph shape.

Finally the coefficients of R of P^(h b0), 1, and Y^a are respectively Q^b0, (−c)^b0, and −b^(b0 n−a k). Distinct monomials and all coefficients nonzero. Their ratios are also ratios of nonzero coefficients of G, hence rational heights <=H². Thus Q<=|c| H^(2/b0)<=H^3, and the rational power of b has multiplicative height <=H² |c|^b0, giving |b0 n−a k|log b<=(b0+2)log H. These bounds are uniform fixed-degree. This completes the effective dichotomy, without any initial resonance or offset assumption.

For fixed c and fixed graph G this forces Q bounded and exponent discrepancy b0 n−a k bounded in every high-tail sequence. The graph itself remains the exact fractional-power tautology, so no arbitrary-owner contradiction is claimed. The new point is the classification of every other moving small-degree/height graph as impossible at the high tail and the quantitative cofactor lower bound when not tautological.
