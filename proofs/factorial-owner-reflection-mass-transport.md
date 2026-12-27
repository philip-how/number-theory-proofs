# Actual square-owner reflection mass transport without simple-factor floors

*AI-assisted proof note, 27 December 2026.* Unconditional restrictions on the distribution of genuine repeated prime contacts and on transfer to exact-once prime factors. No fixed-shift squarefree-infinitude theorem.

Fix s=±1 and let C_X be all actual pairs (n,p) with 3<=n<=X odd and p prime, p²|n!+s. No assumption of a unique p per row, or any profile on the remaining factors. Necessarily p>n+1 (n+1 is even and all prime factors exceed n). Put

    r=p-1-n,   x(n,p)=(n+1/2)/p.

Then r is positive odd, Wilson reflection gives p|r!+s, and x(n,p)+x(r,p)=1. If p²|r!+s and r>=3, (n,p)↔(r,p) is an exact involution of genuine repeated contacts (on the unrestricted row set). If r!+s is divisible by p exactly once, call (n,p) a failure, or transfer; its actual output contact is (r,p). Different failures have different output contacts, since n=p-1-r. The only exception to this dichotomy within the n>=3 domain is r=1,s=-1, where r!-1=0 and p=n+2. The number Z_X of such exceptional input contacts is O(X/log X), by the prime count bound; for s=+1 r=1 cannot have p>3.

## 1. Tail comparison and signed moment budget

For a fixed a in (1/2,1), write C_X^+(a) for the contacts with x>=a and C_X^-(a) for those with x<=1-a. Let F_X^+(a) be the failures in C_X^+(a). Then

    |F_X^+(a)| >= |C_X^+(a)| - |C_X^-(a)| - Z_X.        (1)

Indeed x>=a>1/2 implies r<n<=X; every nonfailed nonexceptional such pair maps injectively to a genuine repeated contact in C_X^-(a).

Let g:[0,1]→R be bounded, nondecreasing and antisymmetric around 1/2, i.e. g(1-t)=-g(t). Then

    sum_{(n,p)∈C_X} g(x(n,p))
       <= sum_{(n,p)∈F_X} g(x(n,p)) + ||g||∞ Z_X.       (2)

Here F_X is the entire failure set (so terms on the right may be negative). Complete involution pairs within C_X cancel exactly; midpoint fixed pairs contribute zero; nonfailed contacts whose reflected outputs exceed X have x<1/2 and g(x)<=0. The exceptional zero-factor contacts contribute at most the indicated norm bound. More generally the same argument holds after multiplying every summand by any nonnegative weight W(p), replacing the final error by ||g||∞ sum_{exceptional} W(p), because the weight is constant along each reflection orbit.

Taking g(t)=2t-1 gives

    |F_X| >= 2 sum_{(n,p)∈C_X} (x(n,p)-1/2) - Z_X.   (3)

For an increasing concave f on [0,1], Jensen gives the parallel inequality

    sum_{C_X} f(x) <= |C_X| f(1/2)
                  + sum_{F_X} (f(x)-f(1/2))
                  + (f(1)-f(1/2)) Z_X.                (4)

Indeed completed pairs have total at most 2f(1/2), midpoint equals f(1/2), crossing pairs inside have x<1/2; exceptions bounded by f(1), and failures kept explicitly. Thus a positive fixed proportion excess above the midpoint average enforces a positive proportion of actual exact-once transferred contacts.

## 2. Scale-sensitive form and unique-owner corollaries

For 0<delta<1, define Near(X,delta) = contacts in C_X with p<=(1+delta)(n+1/2), and Far(Y,delta) = contacts in C_Y with p>=(1+1/delta)(n+1/2). Reflection for near contacts gives

    r+1/2 = p-(n+1/2) <= delta(n+1/2) <= delta(X+1/2).

If it is square, the same relation gives p>=(1+1/delta)(r+1/2). Therefore

    |Near(X,delta)| <= |F_X intersect Near(X,delta)|
         + |Far(delta X+delta/2,delta)| + Z_X.         (5)

These are true actual-owner counts, no hypothesis on simple prime factors. If each sufficiently large odd row has at most J repeated primes, the far term is at most J delta X/2+O(J+1), with finite initial rows contributing only O(1) contacts. For eventual singleton owners at every odd row, N_X=(1/2+o(1))X. Equations (3)–(5) imply:

- If liminf (1/N_X) sum_{odd n<=X} (n+1/2)/p(n) >1/2, a positive proportion of all odd rows supply distinct actual exact-once reflected contacts (no owner height bound).
- If near-owner rows p<= (1+delta)(n+1/2) number >delta X/2+eta X in arbitrarily large X, at least (eta-o(1))X deliver distinct actual exact-once reflected contacts. In particular any eventual empirical distribution with more lower-endpoint mass than the reflected far-owner mass must pay transfers according to (1).
- Without singleton uniqueness, if every repeated prime at sufficiently large odd output rows i is <=kappa i for fixed kappa>1, any actual owner p at odd n with p<=kappa/(kappa-1)*n has reflected ordinary divisor of exact valuation one whenever r is sufficiently large: p>kappa r by r=p-1-n. Bounded r with nonzero r!+s cannot occur for large p; r=1 zero case gives Z_X. In particular when every owner satisfies p<=2n eventually, every sufficiently large odd input owner must transfer, apart from this zero exception. This owner-cap condition does not require that there be only one repeated prime per row, nor any assumption on simple factors.

## 3. The transferred primes can be taken at no more than near-quadratic output height

Suppose a positive proportion of odd input rows in [X,2X] produce reflected failures (or >=eta X distinct repeated input contacts produce them; no multiplicity restriction needed). For fixed nu>0 discard all failures with r<sqrt(X)/(log X)^(nu/2). Every such (r,p) has p>=X, p|r!+s and r!+s nonzero (zero is never a failure). For fixed r the number of these p is <=log|r!+s|/log X = O(r); pairs determine n uniquely. Hence O(X/log^nu X)=o(X) failures discarded in total. Every remaining distinct contact has m=r->infinity and

    p=n+r+1 <= C_nu r²(log r)^nu.

The bound follows from r>=sqrt(X)/log^(nu/2)X and n<=2X, so log X <=(2+o(1))log r. Thus linear input contact yields linear distinct exact-once output contacts, and at least c eta log X different output rows, because a fixed output r receives only primes in interval [r+X+1,r+2X+1] of length X, with O(X/log X) such primes by Brun–Titchmarsh. If each output has at most K exact-once primes, the count of distinct rows improves to c eta X/K. The dyadic qualification follows also from any global positive-density failure statement, by selecting arbitrarily large dyads with positive-density failures.

This is an unconditional quantitative transfer from **repeated** input factors, without requiring them to be at high height or the simple factors to have a floor. The hypotheses on owner distribution/number/height in the corollaries are explicitly conditional properties of actual rows, not established universally. The theorem is compatible with every sufficiently large row having one square owner and with all reflected outputs carrying another distinct repeated prime. Hence it does not prove squarefree infinitude.

Optional parity extension: on even n, the reflected ordinary sign is opposite s. One can apply the involution to simultaneous plus/minus even contact families, switching sign on reflection; the zero boundary r=0 occurs for plus n=p-1 and is O(X/log X). The fixed-family theorem above deliberately restricts to odds to avoid using another shift.


## 4. Reciprocal fixed rational families (cross-family, not a fixed integer shift result)

Fix a parity n mod 2, put epsilon=(-1)^(n+1), and let M be a finite set of nonzero rational shifts closed under c↦epsilon/c. A contact is a label (c,n,p) with c∈M, n>=3 of the fixed parity, and the nonzero integer numerator of n!+c divisible by p², with p not dividing the numerator or denominator of c. Then p>n (since otherwise n!≡0 and c a p-unit). We may discard the prime 2 and finitely many fixed small bad primes.

For r=p-1-n, r has the same parity, and Wilson reflection gives

    n! r! (1-pH_n) ≡ (-1)^n (p-1)! mod p².

Since n!≡-c mod p², the reciprocal target c'=epsilon/c is ordinary at r. Its square divisibility is equivalent to

    W_p ≡ H_n mod p,

because both squares give n!r!≡epsilon and substituting (p-1)!=-1+pW_p yields the displayed criterion, and conversely the first square plus this congruence gives r!≡-c' mod p². Also H_r≡H_n mod p by harmonic reflection. Thus the square contacts in the paired labels are exactly involutive (c,n,p) ↔ (c',r,p), with x=(n+1/2)/p and x'=1-x. In particular for coprime positive a,b, the families on odd parity are b n!+a versus a r!+b; on even parity b n!+a versus a r!-b. Signed variants follow from c's sign.

Discard boundary outputs r<3 with nonzero numerator and p tending large (there are only finitely many such contacts). If a reciprocal expression has a zero at some fixed row r, exclude that row from genuine factor contacts; finitely many labels give finitely many such r. Every input reflecting to one such row has p=n+r+1 prime, so contributes O_M(X/log X) zero exceptions through n<=X. This includes both familiar unit zero boundaries and rational factorial negative-shift zeros at larger fixed rows. All the tail, weighted moment, and scaled near/far inequalities (1)–(5), now summed over labeled contacts, hold with this O_M(X/log X) error (and an O_M(1) boundary correction). A failed contact is exact-once at the reciprocal labeled output and distinct inputs map to distinct labeled output contacts. The near-quadratic output proof is unchanged: for each small output r and label with nonzero integer numerator, there are O_M(r+1) prime divisors >=X by factorial size; fixed-size label menus and Brun–Titchmarsh give O_M(X/log X) contacts per output index. Owner-count or cap hypotheses for the labeled version must be imposed across the paired shift families, not inferred for a single fixed shift.

Earlier repo proof factorial-rational-shift-stationary-mirrors.md already establishes the actual reciprocal digit criterion for general rational functions and counts stationary contacts by discriminants; this section uses its constant-shift case rather than claiming a novel local criterion. The new feature is the global reflection involution and exact distribution/mass-transport inequalities across a fixed finite reciprocal family. No relation to fixed-shift closure is asserted.

## 5. Optional direct depth budget in a short genuine reflected row bank

For all actual repeated input contacts n∈[X,2X] odd with r=p-1-n<=H (exclude r=1 zero exception), let M be their number and F their reflected exact-once count. Each distinct actual output (r,p) has p>=X and costs at least log X in the prime factor mass of r!+s, and at least 2 log X if it is repeated. Therefore

    (2M-F)log X <= sum_{3<=r<=H, r odd} log|r!+s|.

For H tending infinity, rhs is (1+o(1)) (H²/4)log H by Stirling and summation over odd r; small |r!+s| pose no issue. Thus for H=c sqrt X fixed c>0 and near-endpoint owner contacts M>=(1/2-o(1))X (for example every odd row has one such owner), the total ordinary contact budget gives impossibility if c<2 and the depth-sensitive inequality gives F>= (1-c²/8-o(1))X when c<sqrt 8. The positive-transfer conclusion in the noncontradictory range 2<=c<sqrt 8 is independent of output owner caps and simple-factor floors. This is another owner-transfer statement, not a general near-endpoint contact exclusion beyond the earlier pooled endpoint cutoff.


## 6. Bounded-depth largest-prime dichotomy

For fixed E>=1, at an odd input n with every prime exponent in S_n=n!+s at most E, the largest ordinary prime factor q satisfies

    log S_n <= E theta(q),    q >= (1-o(1)) n log n/E,

by Stirling and the prime number theorem theta(y)~y (q->infinity as n grows). In particular q/n->infinity. Reflect to r=q-1-n, where q|r!+s. Then r/q->1, and precisely one of the following holds: (i) q is exact-once at r, giving a simple prime q=(1+o(1))r; (ii) q is repeated at r, giving a genuine square owner in the same asymptotically linear near-endpoint region q=(1+o(1))r. This dichotomy holds for each such input, with no restriction on simple-factor counts or heights and without abc. Thus along any infinite sequence of bounded-depth odd inputs (including singleton exact depth-two inputs), either there are unbounded near-linear exact-once outputs or unbounded near-endpoint repeated-owner outputs (or both). If every repeated prime at sufficiently large odd output rows is >=(1+delta)r for fixed delta>0, alternative (ii) is excluded, so every sufficiently large bounded-depth odd input supplies a distinct near-linear simple output contact. The distinct labeled contact statement follows from r,q determining n. In a dyad with eta X such inputs, under this lower owner-ratio floor the number of distinct output rows is >>eta log X by the same length-X interval prime bound. This is a transfer result under explicit owner-profile assumptions, not fixed-shift squarefree infinitude.
