# Actual cofactor phase improves almost-prime and dense numerical rank strata

1 January 2027. This strengthens the preceding reciprocal/rank-strata theorems by using the actual congruence phase of the residual exponent after its exponent/order gcd is removed. The earlier counting allowed every row containing a given gcd; in fact the remaining factor is confined to one arithmetic progression. This improves the polynomial rank exponent for every proper almost-prime stratum, and the numerical-gcd cutoff on a density-one bank of general odd integer rows.

Fix integers a,C>1, sign sigma=±1, A=-sigma a, and a fixed finite menu of positive integer exponents u_j. At any odd integer row n, consider an actual contact p|A^n-C^(u_j), p∤2aC. Put
    D=ord_p(A), d=ord_p(a), g=gcd(D,n), m=n/g,
    f=D/g=ord_p(C^(u_j)).
Then p|C^(u_j f)-1 and D<=2d. The new observation is the exact cofactor phase
    (A^g)^m=C^(u_j) mod p.
The order of A^g is f, so all compatible m for this fixed p,f (and fixed color j) lie in ONE residue class modulo f. Indeed g=D/f is itself determined by p,f, and if m,m' both satisfy the relation, f divides m-m'. The actual gcd definition also gives gcd(m,f)=1, though the bounds below need only integer spacing, not this unit-class property.

## 1. Improved rank strata for products of k large distinct primes

Let k>=1 be fixed and let n range over products of k distinct odd primes in [X,2X]. For every fixed epsilon>0, a relative-density-one subset of the entire row bank simultaneously satisfies, at every actual contact of any fixed color with t=omega(g)>=1,
    d > X^(t+min(t,k/2)-epsilon),   p > X^(t+min(t,k/2)-epsilon).
This improves the previous exponent 3t/2 for every t<k; in particular for k=2,t=1 it gives d>X^(2-epsilon) instead of X^(3/2-epsilon). For t=k it agrees with the earlier full-private exponent. No claim that a particular stratum occurs is made.

Proof. In the stratum t, the squarefree g consists of t of the fixed-size primes, so g>=X^t and p>D>=g>=X. If d<=X^t H, then f<=2H. At each f and color j, the candidate prime p>X divides C^(u_j f)-1, hence the number of choices is O_menu(f/log X). For each candidate p,f, compute g=D/f. Unless g is a product of t distinct primes in [X,2X], discard the candidate; otherwise the complementary m is a product of k-t such primes, in particular
    X^(k-t)<=m<=(2X)^(k-t).
By the actual cofactor phase, the count of possible m is at most
    O_k(1+X^(k-t)/f).
This is true even over all integers in that interval and may overcount possible prime products, which is harmless. In the t=k case m=1 and the bound is valid as well.

Thus the total number of bad rows with a contact in stratum t and d<=X^t H is at most
    O_menu,k((H X^(k-t)+H²)/log X),
by summing O(f/log X) times O(1+X^(k-t)/f) over f<=2H and the fixed colors. The full row bank has cardinality asymptotic to a fixed positive constant times (X/log X)^k by the prime number theorem. The relative excluded fraction is
    O_menu,k((H/X^t+H²/X^k)(log X)^(k-1)).
For each t choose H=X^(min(t,k/2)-epsilon), with 0<epsilon<1/2; then the two terms are at most X^(-epsilon) and X^(-2epsilon), respectively, so their product with the fixed log power tends to zero. Union over t=1,...,k proves the simultaneous density-one statement. Larger epsilon follow from any smaller epsilon.

The same proof works at one prescribed square-or-higher contact depth b=b(X)>=1, replacing D,d by D_b=ord_(p^b)(A), d_b=ord_(p^b)(a). In a nonzero t stratum p>2X (p-1 contains an odd factor r>=X), so p∤n and gcd(D_b,n)=g because D_b differs from D only by a power of p. Now f_b=D_b/g, p^b|C^(u_j f_b)-1, and the actual m phase has modulus f_b. The bound on bad rows becomes
    O_menu,k((H X^(k-t)+H²)/(b log X)).
Thus one may take any H_t with
    (H_t/X^t+H_t²/X^k)(log X)^(k-1)/b=o(1).
For example H_t=o(min(b X^t/(log X)^(k-1), sqrt(b X^k/(log X)^(k-1)))) suffices. This is a native-rank gain only on the native depth plateau through b; otherwise it is a lifted-order bound. There is no assertion of uniformity across infinitely many b functions.

## 2. Stronger numerical gcd strata for all odd integer rows

Take all odd n in [N,2N], and fix any G0(N)→infinity and any fixed 0<epsilon<1. There is a density-one bank such that simultaneously every actual contact with g>=G0(N) has
    d > g min(g,sqrt N)^(1-epsilon).
Hence for g<=sqrt N the true rank exceeds g^(2-epsilon), and for g>=sqrt N it exceeds g N^((1-epsilon)/2). This improves the earlier general numerical gcd barrier d>g^(3/2-epsilon) throughout the small-g sector and gives a transitional improvement for intermediate g (up to adjustment of epsilon). No dependence on p∤n is needed for this native rank statement.

Proof. Stratify g into [T,2T), with dyadic T beginning at G0, stopping after T>2N. For a candidate in that stratum, a rank cutoff d<=T H gives f<=2H and p>D>=g>=T. For each f,j there are O_menu(f/log T) possible p dividing C^(u_j f)-1. Each determines g=D/f, and the actual phase permits at most
    O(1+N/(g f)) <= O(1+N/(T f))
possible n in [N,2N] (write n=g m). Thus the bad-row count in the whole stratum is at most
    O_menu((N H/T+H²)/log T).
Relative to the odd dyadic bank this is O_menu((H/T+H²/N)/log T).

To exclude the displayed pointwise rank threshold d<=g min(g,sqrt N)^(1-epsilon) in this stratum, take
    H=4 min(T,sqrt N)^(1-epsilon).
Indeed g<2T and min(g,sqrt N)<=2 min(T,sqrt N), so the candidate satisfies d<=T H. For T<=sqrt N, the H/T term is O(T^(-epsilon)), whose dyadic sum after division by log T is O(G0^(-epsilon)/log G0)=o(1). For T>sqrt N the H/T term is at most O(N^(-epsilon/2)), and summing even over O(log N) strata gives o(1). The H²/N term is at most O(N^(-epsilon)) for every T, again summable over O(log N) strata. This gives the required simultaneous density-one bank. As p>d, the same lower bound holds for prime height. Since Q_p|g, it also implies d>Q_p min(Q_p,sqrt N)^(1-epsilon) whenever Q_p>=G0(N).

For a prescribed depth b and contacts of depth at least b with p∤n, the same computation applies to lifted D_b,d_b,gcd(D_b,n)=g and f_b=D_b/g. Its per-stratum bad-row bound is
    O_menu((N H/T+H²)/(b log T)).
This is independent of p height. Again it is a native bound only on the native plateau through b. The exact-depth reciprocal transfer itself is the preceding theorem and is asserted only with p∤n; neither of the native counting results requires that restriction.

## 3. Optional weighted high-height or depth versions

For either bank, additionally restricting to log p>=W with W>=log X (almost-prime rows) or W>=log T (numerical-g stratum) replaces the cited log denominator by W. Indeed the same product-of-candidate-primes bound for each f is O(f/W). For native plateau owners with p^b|C^(u_j f)-1 the denominator is bW. Therefore in the almost-prime case the relative bound becomes
    O((H/X^t+H²/X^k)(log X)^k/W)
at depth one (and divided by b for those plateau contacts), while the dense numerical relative bound becomes O((H/T+H²/N)/W). These are exact incidence tradeoffs for actual contacts rather than candidate distribution assumptions.

## Scope

The gain arises only from the cofactor phase left after the gcd is fixed. In the full private branch m=1, it yields no new polynomial exponent over the existing isolated-owner d>n^(3/2-epsilon) barrier, and in particular does not improve the isolated prime-row Q=r branch with k=t=1. It excludes many more partial-color/shared owner profiles across almost-prime or general integer rows, but neither forces those profiles nor excludes the private high-rank singleton branch. No fixed-shift squarefree-infinitude or Erdős #1102 closure follows.