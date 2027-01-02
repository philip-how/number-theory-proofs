# Algebraic phase-model obstruction for actual factorial owner pairs via root-block determinant

2 January 2027. AI-assisted partial result. Strengthens the independently audited arbitrary-height rational reflected-digit model to arbitrary bounded-degree algebraic phase equations, with branch switching allowed. The new nonresonance is a coefficient-independent determinant theorem on the ordered near-integer roots of the actual fixed-target transfer polynomial and their extremely separated derivative magnitudes. It also yields a pointwise local algebraic-complexity exclusion for harmonic and reflected-digit differences at almost all primes. It constrains structured pairs of actual square contacts, not unrestricted original singleton owners.

## 1. Fixed-target gap polynomial and root-derivative determinant

Let

    P_h(X)=prod_(i=1 to h)(X+i), F_(h,sigma)=P_h-sigma, sigma∈{+1,-1}.

The +1 target marker is irreducible over Q for every h by the elementary argument: any monic integer factorization gk=P_h-1 makes g(-i),k(-i) opposite +/-1, so g+k vanishes at h distinct integers but has degree <h, impossible. For sigma=-1, any such factorization makes g(-i)=k(-i)=+/-1, hence g=k; however for all sufficiently large h the roots are simple, so no square factorization, proving eventual irreducibility there too.

For either sigma, fixed-radius Rouche disks around each -i show one root in each disk for all sufficiently large h. On |z+i|=1/3 the product magnitude is at least (1/3)(2/3)^(h-1)(i-1)!(h-i)!, tending uniformly to infinity. Thus all roots alpha_i (indexed by disks about -i, 1<=i<=h) are real and simple, and alpha_i=-i+delta_i with delta_i→0 exponentially in h log h, uniformly. For the last quantitative assertion, factor P_h(z)=(z+i)B_i(z); on the circle the product B_i is exponentially large uniformly, and nonvanishing in the disk. The minimum modulus principle bounds |B_i| below by that boundary size, so at the level root delta_i= sigma/B_i(alpha_i) is exponentially small.

For any fixed i (uniformly over a fixed finite initial block) the derivative at its root is

    y_i=P_h'(alpha_i)
        =(-1)^(i-1) (i-1)! (h-i)! (1+o(1)).

Indeed B_i(alpha_i)/B_i(-i)=prod_(j!=i)(1+delta_i/(j-i))=1+o(1), since |delta_i| log h=o(1). Also delta_i B_i'(alpha_i)/B_i(alpha_i)=O(|delta_i| log h)=o(1). The derivative identity P_h'=B_i+(X+i)B_i' proves the formula. In particular, for bounded i,

    |y_i/y_(i+1)| = ((h-i)/i)(1+o(1)).

Now fix nonnegative integers A,B and set M=(A+1)(B+1). For sufficiently large h>=M the rectangular monomials X^a Y^b, 0<=a<=A, 0<=b<=B, evaluated at the first M pairs (alpha_i,y_i) have a nonsingular square evaluation matrix. This assertion is uniform in sigma and depends only on A,B,h, not on any algebraic model coefficients.

Proof: group matrix columns by Y exponent b. Expand the determinant in row-block partitions of {1,...,M}, each block having A+1 rows for its common b. Each term is, up to sign, the product of y_i raised to its assigned b and the ordinary Vandermonde determinants of the corresponding alpha rows (powers X^0,...,X^A). All alpha_i in this fixed block converge to distinct integers -i, so all such Vandermonde magnitudes are bounded above and bounded away from zero by constants depending only on A,B. For h large the absolute y_i decrease strictly with i and each adjacent magnitude ratio is at least c_(A,B) h. The unique row-block assignment maximizing the product of y magnitudes assigns the first A+1 rows to b=B, next A+1 to b=B-1, and so on. Every other assignment has an inversion i<j with assigned b_i<b_j. Swapping that pair increases the magnitude product by (|y_i|/|y_j|)^(b_j-b_i)>=c_(A,B) h; continued swaps reach the sorted maximizing assignment. Hence every nonmaximizing block term has magnitude O_(A,B)(1/h) times the leading term, including its bounded Vandermonde ratios. There are only a fixed finite number of block partitions. The unique leading term cannot be canceled for sufficiently large h, proving nonsingularity. This proof is unchanged if all y_i are multiplied by sigma.

Consequently for ANY nonzero polynomial R(X,T) over Q of bidegree <=(A,B), regardless of coefficient height, F_(h,sigma) and R(X,sigma P_h'(X)) have no common complex root for sufficiently large h. Indeed irreducibility would force R(alpha_i,sigma y_i)=0 at ALL roots, contradicting nonsingularity on the fixed block. This also excludes the possibility that the substituted polynomial is identically zero. We may use one threshold h_*(A,B) for both signs.

## 2. Arbitrary algebraic models of actual harmonic phase

Fix degree bound D>=1 and a finite bank of J>=1 nonzero integer polynomials Q(X,Y) of bidegree <=(D,D), of positive Y-degree, with coefficients of magnitude <=H, H>=1. The models need not be irreducible, monic, graph-like, or single-valued. Fix a nonzero rational target a; allow actual factorial targets a or -a (or just a), and primes P<p<=2P large enough that a is a p-unit. For each prime give arbitrary K>=1 row windows with total span <=T, T>=1,T=O(P), and in each window give an arbitrary additive offset w∈F_p and optionally a selected bank model Q. Count actual physical rows n<p with n!=±a modp² (factorial equality) and

    Q(n,H_n-w)=0 modp,   H_n=sum_(j=1 to n)1/j modp.

The model may be chosen independently per window and different algebraic branches may occur at each row. Even more generally one may select the bank polynomial independently at EACH actual row in the window, keeping the additive offset w fixed for that window. In this last case pay J² instead of J below. The choices may depend on actual hits; count each row-prime at most once across intersecting windows.

Uniformly for any integer L>=1,

    M <<_D (K+1)P/logP + TP/(L logP)
           + J_star (L³ log(L+2)+L² log(H+2))/logP,                    (1)

where J_star=J for a single polynomial per window and J_star=J² when switching between polynomials at different rows is allowed. Constants depend only on D and the harmless fixed target prime exclusion, not on H,J or coefficients. In particular if K=o(logP), H<=P^A for fixed A, J_star<=P^b with fixed b<1, and T<=P^((1-b)/3-epsilon), the count is o(P) for any fixed epsilon>0. Take L comparable to P^((1-b)/3-epsilon/2) when that exponent is positive; if the width premise forces bounded T, the elementary prime count suffices. For fixed H,J_star one recovers T=o(P^(1/3)logP) by the same gap optimization as the rational-model theorem. The aggregate version uses K_total+P/logP+S/L in place of (K+1)P/logP+TP/(LlogP), with K_total windows and total span S across primes.

### Proof by polynomial elimination

For two actual hits n,n+h<p in a common window, let sigma be the ratio of their factorial targets, in {+1,-1}. Canceling factorials gives F_(h,sigma)(n)=0 modp². The harmonic difference is

    T_gap=H_(n+h)-H_n=P_h'(n)/P_h(n)=sigma P_h'(n) modp.

If the two chosen bank models are Q_1,Q_2 (identical in the single-model case), then Y=H_n-w is a common mod-p root of

    Q_1(n,Y), Q_2(n+h,Y+T_gap).

Define the integer bivariate eliminant

    R_h(X,T)=Res_Y(Q_1(X,Y), Q_2(X+h,Y+T)).

It is nonzero over Q[X,T]: in an algebraic closure of Q(X), any root y of the positive-Y-degree Q_1(X,Y) is algebraic over Q(X), while Q_2(X+h,y+T) is a nonzero polynomial in the transcendental T (its leading coefficient in Y is a nonzero polynomial in X+h). Thus neither polynomial shares a root over Q(X,T); the resultant is nonzero. Its bidegrees are bounded by O_D(1), for example each at most 2D² by the Sylvester determinant of dimension at most 2D. Its logarithmic coefficient height is O_D(log(H+2)+log(h+2)): shifts X+h and Y+T contribute only fixed-degree binomial expansions, and determinant dimension is fixed.

Set E_h(X)=R_h(X,sigma P_h'(X)). By the actual common root mod p, E_h(n)=0 modp. The resultant evaluation remains valid if a model loses degree after specialization or reduction: the fixed Sylvester matrix still has singular evaluated image when a common finite root is present. By Section 1, for all h beyond a fixed threshold depending only on D, F_(h,sigma), E_h are coprime over Q regardless of the coefficients. The degree of E_h is O_D(h), and its logarithmic coefficient height is O_D(h log(h+2)+log(H+2)), because P_h's height is <=(h+1)^h and derivative adds only a factor h. Thus the integer nonzero outer resultant satisfies

    log(2+|Res_X(F_(h,sigma),E_h)|)
                      <<_D h² log(h+2)+h log(H+2).                     (2)

At any prime p with s distinct physical starts for this marker pair, v_p of the outer resultant is at least s by the usual Sylvester evaluation argument. F_(h,sigma) monic degree h ensures s<=h, and evaluation at s distinct physical residues is surjective on the Sylvester target coefficient space by the unit Vandermonde minor. The image evaluates into p Z_p^s since both F and E vanish modp, proving the index bound. A constant nonzero E_h is included by the scalar Sylvester map. The square congruence is stronger than needed here; ordinary factorial contacts obey the same estimate.

Sum (2) over primes in the band, h<=L above the threshold, two fixed signs and J_star actual model choices to obtain the last term of (1). For all smaller h (bounded only in D) use at most h roots of each of the two monic F_(h,sigma) per prime; this pays only O_D(1) per prime, independent of J,H. Assign each hit to a containing valid window so assigned sets are disjoint, take consecutive adjacent pairs within each ordered set, and sum their gaps <=T. There are at least hit count minus K pairs, and at most T/L long gaps. Combining with the short pair bound proves (1).

## 3. Pointwise complexity of actual pair phase differences

The same determinant nonresonance gives an even more direct necessary condition without specifying a model at either endpoint. Take a bank of J_R nonzero integer polynomials R(X,T) of fixed bidegree <=(D,D), coefficient height <=H. For every sufficiently large h (threshold depending only on D), both signs sigma give nonzero integer

    Res(F_(h,sigma),R(X,sigma P_h'(X)))

with the same height bound (2). Thus the number of primes P<p<=2P dividing any such resultant over the bank and h_*<=h<=L is at most

    O_D(J_R (L³ log(L+2)+L² log(H+2))/logP).                            (3)

For every other prime, EVERY pair of genuine fixed signed-target factorial contacts at physical n,n+h<p in this gap range has NO relation R(n,H_(n+h)-H_n)=0 modp from the bank. This applies to all possible row positions simultaneously, since a relation would create the forbidden resultant factor. At fixed small h<h_* one can discard only O_D(1) possible physical pair starts per prime by the transfer root count.

One may take the whole bank of nonzero integer coefficient vectors of fixed bidegree D and height H, of size at most (2H+1)^((D+1)^2). Thus for fixed alpha,beta>0 satisfying 3alpha+beta(D+1)^2<1, choose L=floor(P^alpha), H=floor(P^beta). Then (3) excludes only O(P^(3alpha+beta(D+1)^2+o(1))) primes, a relative-density-zero exception. At every other prime, every such close genuine pair has a mod-p point (n,H_(n+h)-H_n) avoiding ALL these low-height low-degree integer algebraic relations. This is a genuine algebraic-complexity lower bound, stronger in scope than affine slope exclusions but with the expected bank-size tradeoff. It does not assert that there are any pairs at a given prime.

## 4. Actual reflected squareowner digit application and scope

At an actual square contact n!=±a modp², the exact reciprocal reflected target at t=p-1-n is B(t)=(-1)^(n+1)/(actual factorial target). It is always an ordinary contact, and its normalized first digit is

    Z_p(n)=(t!/B(t)-1)/p=H_n-W_p modp.

Hence any model Q(n,Z_p(n)-w_p)=0 with arbitrary additive offset w_p is exactly the model in Section 2 after shifting w by W_p. Models written in reflected coordinate t are covered by replacing X with -1-X modulo p, changing the bounded-degree coefficient height by only a fixed factor. The models allow algebraic branches and even independent polynomial choices at each row, not merely rational graphs. They constrain the reflected ordinary-simple branch when it has such a low-complexity phase profile, while the per-prime relation theorem (3) constrains arbitrary pair differences whether or not a global model has been proposed.

None of these phase results shows that actual original squareowner singletons have such a profile, or bounds unrestricted coverage by scattered pairs at long gaps. They are exact structural arithmetic obstructions derived from actual transfer identities, not a solution of fixed-shift squarefree infinitude.
