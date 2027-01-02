# Simultaneous base-adic angular rigidity at arbitrary fixed coprime shifted powers

2 January 2027, 08:30 pass. Generalizes the actual +3 dyadic angle theorem to every fixed pair of coprime integers b>=2 and nonzero signed c, using one trace and all primes dividing b simultaneously. No class exponent assumption, and includes positive and negative shifts (real fields handled by balanced generators). Gives an actual ordinary polynomial-height owner screen for sufficiently deep joint angular directions, as well as all-height individual inequalities. Not a generic existence theorem for such directions.

## 1. Fixed quadratic color and actual ideal division

Let N=b^n+c>0 for sufficiently large n, n=2m+epsilon, epsilon=0 or1. Set D0=b^epsilon c and choose s=sqrt(-D0). If -D0 is a rational square, then n's color is a difference of squares:
    N=b^(2m+epsilon)−|c|,
    b^epsilon N=(b^(m+epsilon)−sqrt(|D0|))(b^(m+epsilon)+sqrt(|D0|)).
Here p∤2bc dividing N divides at most one factor, so p^e<=O_b,c(sqrt N) directly for all e with p^e|N. Exclude that color henceforth.

Otherwise E=Q(s) is imaginary or real quadratic. Fix alpha=b^(m+epsilon)+s, so Norm alpha=b^epsilon N. At any p∤2bc with p^e|N, e>=2 even, the prime splits and exactly one ideal P over p divides alpha; this follows because alpha and conjugate have difference 2s and hence are unit-coprime at every prime over p. More explicitly, p dividing Norm alpha cannot be inert, since then alpha and conjugate share its unique prime ideal; it is not ramified outside 2bc. Thus v_P(alpha)>=e.

For each ideal class of P choose an integral ideal J in its inverse class, coprime to b. This is possible by the same CRT construction as in the companion +3 proof: take integral J0 in P's class and choose x∈J0 realizing exact J0-valuations at all primes above b, then J=(x)/J0 is the desired integral inverse-class representative. Only finitely many fixed J arise. Let kappa=Norm J. Choose pi∈O_E with (pi)=PJ, so |Norm pi|=kappa p. In real fields balance the generator by a power of a fixed infinite-order unit, giving |sigma_i(pi)|≍_(b,c) sqrt(p) at both embeddings; in imaginary fields this is automatic. Use a fixed integral basis 1,omega of E and write pi=A+B omega.

Take any f=C+D omega in J with gcd(Norm f,b)=1. Then F=|Norm f|/kappa positive integer, coprime to b. Define
    beta=alpha (f/pi)^e.
Its ideal is integral because ((f)/J) is integral and alpha divisible by P^e. The identities
    Norm beta=b^epsilon N (F/p)^e,
    beta/(-bar beta)=(alpha/(-bar alpha)) Z^(−e),
    Z=pi bar f/(bar pi f)
are exact. No condition on class-group exponent or p principal needed.

Trace beta is nonzero for all sufficiently large n. In real fields Norm beta>0, whereas trace-zero nonzero elements have negative norm. In imaginary fields a trace-zero element has norm of square class sf(|D0|)=sf(b^epsilon c), whereas Norm beta has square class b^epsilon N, since e even. Equality requires N/c to be a rational square. If positive c nonsquare, choose a rational prime l with odd v_l(c); gcd(b,c)=1 ensures l∤N, contradiction. If c is a positive square, write c=a². The equation N=x² would give (x−a)(x+a)=b^n; both positive factors are S-units on the fixed primes dividing b, with difference 2a. Dividing by 2a yields a fixed S-unit equation in the enlarged fixed support, hence finitely many solutions by the standard S-unit theorem. Thus N nonsquare eventually. This argument includes c=1 and extra-unit fields.

## 2. Exact angular transfer at every base prime

For each rational prime l|b put B_l=v_l(b)>0, and use normalized valuations at places over l with v(l)=1. Let lambda_l=v_l(omega−bar omega)>=0 (same at all places over l, since the square is a fixed nonzero rational discriminant). The actual alpha has valuation
    a_l=epsilon B_l/2
at every place over l, because the s term has smaller valuation than b^(m+epsilon), and gcd(b,c)=1. The alpha trace ratio minus one therefore has depth
    h_l=v_l(2)+(m+epsilon)B_l−a_l .
Pi and f are local units (Norm J and p, Norm f prime to b), and beta has the same valuation a_l. Put Delta=A D−B C and t_l=v_l(Delta), infinity if zero. The numerator pi bar f−bar pi f is −Delta(omega−bar omega); hence Z−1 has exact depth t_l+lambda_l.

Whenever t_l+lambda_l>1/(l−1), the usual local LTE for the unramified-normalized valuation, proved by the binomial expansion (odd/l-prime powers preserve depth, an lth power increases it by exactly 1 above this strict threshold), yields
    d_l=v_l(Z^e−1)=t_l+lambda_l+v_l(e).
This expression includes infinity when Delta=0. Thus at such places the exact relation gives
    v_l(Tr beta) >= a_l+min(h_l,d_l),
with equality when h_l≠d_l. Indeed the ratio difference is −Tr beta/bar beta, denominator valuation a_l; the two competing terms have depths h_l,d_l. This works at both components of a split place as they have the stated common valuations. At primes not meeting the strict LTE condition simply omit the corresponding lower bound; the trace is always integral. For l=2 one can also use the first-square branch formula from the companion if v2(Z−1)>=1 (e even), but it is not needed here.

Since the nonzero trace is a rational integer, any chosen subset L of base primes satisfying the threshold gives
    |Tr beta| >= ∏_(l∈L) l^(a_l+min(h_l,d_l)).             (A)

If E imaginary, the opposite norm bound is |Tr beta|<=2 sqrt(b^epsilon N)(F/p)^(e/2). Therefore
    p^e ∏_(l∈L) l^(2a_l+2 min(h_l,d_l)) <=4 b^epsilon N F^e.       (B)
If E real, use any direction with both embedding absolute values <=H, H>=1. The above balancing of pi and |sigma_i(alpha)|≍_(b,c) sqrt N yield
    |Tr beta| <= C_(b,c,e) sqrt N H^e / p^(e/2)
and therefore the analogous
    p^e ∏_(l∈L) l^(2a_l+2 min(h_l,d_l)) <= C'_(b,c,e) N H^(2e).  (C)
For imaginary fields one can also use this H formulation, where H= sqrt(kappa F); the sharper (B) has constants independent of e. These inequalities measure the PRODUCT of all selected local angular contacts, not merely a maximum of separate norm bounds.

For example for fixed e and H<=p^theta with theta<1/2, if the selected unsaturated contacts satisfy ∏ l^t_l >= p^sigma, then p^(e+2sigma−2e theta) <<_(b,c,e) N when exponent positive. In imaginary fields use theta via sqrt F instead. A fully saturated set L of all base primes would force |Tr beta|>= b^(m+epsilon) by (A), contradicting the archimedean bound whenever H=o(sqrt p) (or F=o(p)). Thus at least one base-prime contact must remain below its exact target depth in this regime. The product formula is valid regardless of which subset saturates.

## 3. Joint congruence lattice and actual ordinary physical row count

Fix a row dyad n∈[X,2X], prime band P0<=p<=2P0 with P0>X, and restrict to ordinary p (ord_(p²)b=p ord_p b). These primes give at most one physical row each, since their period exceeds X. Treat the two colors and finitely many J choices separately, and fix any finite direction menu f∈J unit at base primes. For thresholds T_l>=0 impose Delta≡0 mod l^T_l at selected primes l|b, equivalently Delta≡0 mod M=∏ l^T_l.

Because Norm f is a unit at each such l, at least one of C,D is a unit mod l (otherwise f∈l O). Thus gcd(C,D,M)=1, even when different coordinates are units at different l. The integer lattice
    Lambda_f={ (A,B)∈Z² : AD−BC≡0 mod M}
has index exactly M by surjectivity of the defining map onto Z/M. The balanced generator coordinates satisfy |A|,|B|<=C_(b,c) sqrt(P0). Uniformly over this lattice and direction the number of such pairs is
    O_(b,c)(1+sqrt(P0)+P0/M).                             (D)

For completeness take a shortest nonzero lattice vector v (primitive in the lattice), complete to a basis v,w and subtract multiples of v so the parallel projection of w is at most |v|/2. The perpendicular projection is M/|v|; by minimality |w|>=|v| this is >=sqrt(3)|v|/2. In a Euclidean disk of radius R the w coefficient has O(1+R|v|/M) possibilities and the v coefficient O(1+R/|v|+R|v|/M)=O(1+R/|v|). Their product is O(1+R+R²/M) since |v|>=1 and |v|/M<<1/|v|. This proves (D), taking a disk containing the generator box. Each pair can give at most one p through |Norm pi|/kappa, and ordinary physical uniqueness applies. Summing over M_dir directions across fixed colors/classes gives

    #physical ordinary incidences <<_(b,c) M_dir (P0/M+sqrt(P0)+1).

In particular for the full menu of directions of archimedean embedding size H<=P0^theta (in imaginary fields equivalently F<<P0^(2theta)), M_dir=O_(b,c)(P0^(2theta)). If P0=X^a with a>1 and M>=P0^sigma, this is a power-saving count on integer or prime rows when
    a(1+2theta−sigma)<1 and a(1/2+2theta)<1.
These are actual matched angular sectors of ordinary high singleton owners, requiring no equidistribution of prime generator coordinates. The bound (B)/(C) is independent of this counting argument, applies to each actual owner at all heights even without ord condition, and can use multiple base primes simultaneously.

No general selection of a short f meeting the strict angular or lattice cutoffs has been shown. In general the crude pigeonhole contact would give M approximately H² (sigma≈2theta), not enough to beat the physical-row threshold when a>1. Thus this is a genuine local-to-global necessary condition and density exclusion in specified arithmetic angular sectors, not squarefree-infinitude for fixed shifts.

## 4. Noncoprime fixed b,c are allowed as well

The coprimality assumption can be removed entirely. Continue to consider exterior owner primes p∤2bc, so the oriented ideal division and generator arguments are unchanged. At each l|b replace a_l in §2 by
    a_l=(epsilon v_l(b)+v_l(c))/2.
For large n, the s term still has strictly smaller local valuation than b^(m+epsilon), so this is the exact alpha valuation, and h_l=v_l(2)+(m+epsilon)v_l(b)−a_l as before. Every LTE, trace, norm and angular lattice conclusion is unchanged with these fixed additive offsets.

The only other use of gcd(b,c)=1 was trace nonvanishing in imaginary fields. But in all cases pure trace zero would force N/c to be a rational square. For c>0 suppose r²=N/c=1+b^n/c with r positive rational. Enlarge S to contain all rational primes dividing 2bc. The rational r is integral outside S because its square is, hence r±1 are integral outside S; their nonzero product is b^n/c, a rational S-unit. Consequently both r±1 are S-units, and dividing their difference 2 by 2 gives a fixed two-variable S-unit equation. There are finitely many such r, hence finitely many n. This proves trace nonvanishing eventually for arbitrary fixed nonzero c, including shifts sharing prime factors with b. In real fields the positive-norm argument was already independent of coprimality. Thus the full theorem applies verbatim for every fixed integer b>=2 and signed c≠0 (on sufficiently large physical rows, exterior p), treating split square colors by the elementary direct factor bound of §1.

## 5. Prime-norm lattice sharpening: remove the boundary square-root loss

The box estimate (D) can be strengthened materially for the actual PRIME NORM generators at issue. Uniformly in each fixed J and direction, outside finitely many primes dividing kappa, the number of lattice points pi=A+B omega in the balanced generator box with |Norm pi|=kappa p for a prime p is

    O_(b,c)(1+P0/M),                                    (E)

instead of O(sqrt(P0)+1+P0/M). To prove this, reuse the shortest lattice vector v and reduced complementary basis vector w. If |v|>R there are no nonzero points in our containing disk of radius R=O_(b,c)(sqrt(P0)). Otherwise for points having a NONZERO w coefficient, the number of such integer coefficients is O(R|v|/M) with no additive 1 (it is at most twice the floor of the same projection bound). For each the number of v coefficients is O(1+R/|v|). Thus these points contribute O(R|v|/M+R²/M)=O(P0/M), because |v|<=R. This bounds all such points, even before asking for prime norm. The remaining points have pi=k v for a nonzero rational integer k. Their norm equation is k² |Norm v|=kappa p, where |Norm v| is a nonzero integer in the nonsplit quadratic field. For p∤kappa, no prime factor p can divide k, because its squared valuation would exceed the one on the right. Every prime factor of k therefore comes from kappa, with k²|kappa. There are O_(b,c)(1) such k. This proves (E), including very thin lattices where the previous sqrt(P0) error arose solely from nonprimitive multiples along the shortest line.

Accordingly the actual ordinary physical incidence bound is

    #owners <<_(b,c) M_dir (1+P0/M).

For the full height H<=P0^theta direction menu this is a power-saving count relative to X/log X with P0=X^a, a>1, provided
    a·2theta<1 and a(1+2theta−sigma)<1,
where M>=P0^sigma; the old additional requirement a(1/2+2theta)<1 is removed. In the usual M<=P0 range the second condition dominates. Also for any direction with F<p and p∤kappa the determinant Delta cannot vanish: collinearity of pi,f would make pi/f rational, so the quotient of absolute norms p/F would have even p-valuation, impossible. Since |Delta|<<_(b,c) sqrt(P0) H, the angular congruence itself then requires M<<_(b,c) sqrt(P0) H. Combining, near this maximal possible angular modulus the feasible power-saving parameter range is a(1/2+theta)<1 (together with theta<1/2), genuinely larger than the crude lattice bound. This uses actual prime norm and physical ordinary uniqueness, not any norm-form prime distribution or conjectural cancellation. It remains a matched angular sector, not a generic existence result.
