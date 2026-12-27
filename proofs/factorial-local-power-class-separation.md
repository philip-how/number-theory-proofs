# Local power-class separation of actual shifted factorials and their factorial bases

*AI-assisted partial theorem, 27 December 2026; internally checked, not externally refereed.* Direct square/depth information, using algebraic Taylor truncation rather than prime-contact transport, large-prime mass, or ordinary multiplicative rank. No fixed-shift squarefree-infinitude theorem.

## 1. Exact local power-class separation (weighted version)

Fix integer k>=2. Let X tend to infinity through positive integers and let m distinct rows n_i lie in [X,X+H], 1<=H<=X, with m>=1 and mH=o(X). Let integer weights e_i∈{1,...,k−1}. Consider either of:

(A) A fixed nonzero integer b and fixed nonzero integer polynomial f, with S_i=|b n_i!+f(n_i)| and base B_i=|b| n_i!; or

(B) a possibly varying reduced rational shift a_i/b_i, nonzero a_i∈Z, b_i>0, max(|a_i|,b_i)<=X^delta for fixed 0<=delta<1/2, with S_i=b_i n_i!+a_i>0 and base B_i=b_i n_i!. Require the n_i to be distinct (not multiple shifts at the same row).

Then it is IMPOSSIBLE that both products

    prod_i B_i^{e_i}    and    prod_i S_i^{e_i}

are perfect k-th powers in positive integers.

This includes k=2, fixed s=±1, and ordinary unweighted nonempty subsets, without any restriction on the size, number or heights of repeated prime factors. For fixed b,f the little-o span condition may be replaced by (sum e_i) H <=(1−epsilon)X with fixed epsilon>0: the proof below still has a fixed exponential margin, since m distinct rows imply M=sum e_i=O_k(H+1), hence M=o(X) under MH=O(X). We present the simpler mH=o(X) form uniformly for both cases.

## 2. Leading integer power and nonpolynomial radical

In case A put A=|b| X!, D_i=n_i!/X! and a_i=sgn(b) f(n_i); then S_i=A D_i+a_i for all sufficiently large X, with B_i=A D_i. In case B put A=X!, D_i=b_i n_i!/X!, same identity S_i=A D_i+a_i. Let Dmax=(X+H)!/X! (use floor endpoint if not integer), and let

    B = Dmax                       in case A,
    B = Dmax * lcm_i b_i            in case B.

Every positive integer D_i divides B in either case. Its log height obeys log B<=H log(2X)+O(m log X), with the O(m log X) term absent in case A. Let M=sum e_i, so M<= (k−1)m.

By the prime number theorem choose a prime l in ((X+H)/2,X] for large X; such an interval is a positive dyadic fraction since H=o(X). It does not divide fixed b or any b_i of case B, and occurs exactly once in every n_i!. Hence if the base product is a kth power, its valuation M at l is divisible by k. Write M=k t. Since A^M is a kth power, so is Cprod=prod D_i^{e_i}; let C0=Cprod^(1/k) be its positive integer kth root. (For the fixed-(sum e_i)H<= (1−epsilon)X variant, H<=(1−epsilon)X still gives a fixed positive prime interval.)

Set z_i=a_i/D_i and

    F(Z)=prod_i (1+z_i Z)^{e_i},
    G(Z)=prod_i (1+z_i Z)^(e_i/k)=sum_{j>=0} c_j Z^j,

with analytic branches expanding at Z=0 and constant value one. Each z_i is nonzero and distinct: in case A |a_{n+1}/a_n|=1+O_f(1/X), while D_{n+1}/D_n=n+1, so the magnitude ratio tends to zero; in case B the ratio of |a_i/b_i| for two distinct indices is at most X^(2delta), whereas the factorial ratio is at least X+1, so magnitudes also differ. Consequently F is a degree-M polynomial with distinct linear roots of respective multiplicities e_i not divisible by k, so it is NOT a kth power polynomial.

Since G^k=F, the truncated polynomial P(Z)=sum_{0<=j<=t} c_j Z^j cannot agree with G through degree M: otherwise F-P^k would vanish to order >=M+1 but have degree <=M, forcing F=P^k. Therefore the first nonzero coefficient c_j beyond t occurs at some j0 with

    t+1 <= j0 <= M.                                      (2)

## 3. Exact coefficient denominator, analytic bound and tail separation

For rational exponent e_i/k, the binomial coefficient binom(e_i/k,j) has denominator dividing k^(2j). Proof prime by prime: at l not dividing k the exponent is an l-adic integer, and binom(e_i/k,j) is l-integral by approximating the exponent by nonnegative integers modulo an arbitrarily high power of l (the numerator product differs by a multiple of that power, and divide by fixed j!). At l|k the denominator valuation is at most j v_l(k)+v_l(j!)<= j v_l(k)+j/(l−1)<=2j v_l(k). This proves the claim. Thus for each rational coefficient in G,

    den(c_j) divides (k² B)^j.                           (3)

In particular |c_j|>= (k²B)^(-j) whenever c_j neq 0.

Put Z0=max(1,max_i |z_i|). Its logarithm is O_f(log X) in A and <=delta log X in B. Each factor of G on |Z|=1/(2Z0) has |1+z_iZ|<=3/2, so |G|<=(3/2)^t<=2^M. Cauchy's coefficient estimate gives

    |c_j| <= 2^M (2Z0)^j.                               (4)

Since A=exp((1+o(1))X log X), eventually A>4Z0. At z=1/A, the tail after j0 obeys

    |sum_{j>j0} c_j A^(-j)|
         <= 2^(M+1) (2Z0)^(j0+1) A^(-j0-1).

Divide this by |c_(j0)|A^(-j0) and use (2)–(3). The ratio is at most

    2^(M+1) (2Z0)^(M+1) (k² B)^M / A = o(1),             (5)

because M log B+M log Z0+O_k(M)=O_k(m(H+m)log X)=o(X log X) (m<=H+1). Thus the tail beyond degree t is NONZERO at 1/A, not just formally nonzero. In the fixed b,f variant with MH<=(1-epsilon)X, M log B<= (1-epsilon+o(1))X log X and the other log terms are o(X log X), so (5) still holds with powerfully small exponential margin.

If the shifted product is also a kth power, its positive integer kth root Q must satisfy

    Q = A^t C0 G(1/A)
      = Q0 + A^t C0 sum_{j>t} c_j A^(-j),
    Q0=A^t C0 P(1/A) in Q.

Since t-j is nonnegative for j<=t, (3) yields den(Q0) dividing (k²B)^t. By (4), the nonzero difference has absolute value

    0<|Q-Q0| <= C0 2^(M+1) (2Z0)^(t+1)/A.

Multiplying by (k²B)^t, its log upper bound is

    log C0 + t log(k²B)+O_k(M log(2Z0)) - log A <0

for all large X: log C0<=t max_i log D_i<=t log B, so leading sum <=2t log B <= M log B. The same asymptotics used in (5) apply. But a nonzero difference between an integer Q and a rational Q0 has magnitude at least 1/den(Q0) >= (k²B)^(-t), contradiction. This proves the theorem.

The proof is a direct elementary real/rational separation of the TWO power-class patterns, not merely a near-one multiplicative relation. No assumption on prime factors of S_i was used.

## 4. Squareclass and higher prime-power class rank of simple cofactors

Let k now be a fixed prime, and choose m actual rows satisfying the window condition. In the F_k vector space of prime valuation classes (finitely supported vectors indexed by primes), define maps

    A_map: F_k^m → prime classes, i ↦ class(B_i),
    S_map: F_k^m → prime classes, i ↦ class(S_i).

The theorem implies ker(A_map) intersect ker(S_map)={0}: any nonzero common vector lifts on its support to exponents in 1,...,k-1, making both positive integer products kth powers, impossible. Thus S_map restricted to ker(A_map) is injective and

    rank S_map >= m - rank A_map,

as well as combined map rank exactly m. This is rank modulo kth powers, not just rational multiplicative rank. For actual inputs where every repeated prime exponent is divisible by k (e.g. true singleton exact depth-two p_i² when k=2), let T_i be the product of all simple prime factors. Then class(S_i)=class(T_i) in F_k, so the conclusion is precisely a restriction on the actual SIMPLE-factor classes, with NO owner-height bound, no factor-count bound and no simple-factor floor.

## 5. Structured factorial-step pairs, a concrete input family

Select J disjoint pairs of consecutive indices (r_j−1,r_j), with r_j a perfect kth power, within [X,X+H]. For fixed b,f, the base ratio B_(r_j)/B_(r_j−1)=r_j is a kth power. In F_k^(2J) the J pair-difference vectors (coefficient +1 on r_j and −1 on r_j−1) lie in ker(A_map) and are independent by disjoint support. If 2J H=o(X), their images under S_map are independent by section 4. In the actual repeated-exponents-multiple-k profile, this says the J simple cofactor ratios T_(r_j)/T_(r_j−1) have independent classes modulo kth powers. For k=2 these are the squareclasses of the products of the two simple cofactors in each pair.

Consequently every such pair has a simple prime appearing in EXACTLY ONE of its members, and simultaneously one can choose DISTINCT such simple primes for all the selected pairs: for any subset of pairs, independent class vectors have rank equal to subset size, so their support union has at least that many prime coordinates. Hall yields an injection. No actual prime height information is required. In particular, on a hypothetical eventual exact singleton p² profile at all rows, the conclusion applies to every sufficiently large square-step pair and to simultaneous sparse families of such pairs.

For k=2 choose all square steps in [X+1,X+H] with H=X^alpha and 1/2<alpha<3/4. Their number J~H/(2 sqrt X) tends infinity, they are disjoint, and 2J H=O(H²/sqrt X)=o(X). Hence the theorem supplies growing independent families and distinct simple-prime assignments on these structured actual n's, conditional only on the even-repeated-depth property at members, without a low owner-height or simple-factor-mass profile. For any fixed prime k, number of perfect kth-power steps J~H/(k X^(1-1/k)); choose 1-1/k<alpha<1-1/(2k), giving growing J and 2J H=o(X).

Caveat: square-step pairs use both index parities, so an assumption restricted only to odd singleton rows is not sufficient for this concrete pair application. The general power-class intersection theorem holds on any chosen set including a single parity. Neither independence modulo squares nor distinct-simple-prime matching forces a selected row to be squarefree: it may still have its own square owner. The theorem addresses genuine repeated-factor parity constraints across structured rows, not unrestricted singleton existence.


## Addendum: Multi-label and sparse global corollaries

*Addendum to the audited local power-class separation theorem, 27 December 2026.* These are actual simple-factor parity/rank restrictions; cross-menu statements are not fixed-shift closure.

### A1. Multiple integer shifts at one or more physical rows

Let X be large and let m distinct LABELS (n_i,c_i) be selected, where X<=n_i<=X+H, c_i nonzero integers with |c_i|<=X^delta, fixed 0<=delta<1. Repeated physical n_i are now allowed, but not duplicate labels. Fix k>=2 and exponents e_i∈{1,...,k−1}, M=sum e_i. Assume

    M(H+1)=o(X).

Set A=X!, D_i=n_i!/A, S_i=n_i!+c_i, B_i=n_i!. Then the proof of local power-class separation continues unchanged: it is impossible that both prod B_i^{e_i} and prod S_i^{e_i} are perfect k-th powers. Indeed all D_i divide Dmax=(X+H)!/X!, and coefficients z_i=c_i/D_i are pairwise distinct: at equal n the shifts are distinct, and at different n the D ratio is >=X+1 while the ratio of nonzero |c_i| is <=X^delta<X. Thus F(Z)=prod(1+z_i Z)^{e_i} is not a kth power. A prime in ((X+H)/2,X] forces k|M if the base product is a kth power; the common Taylor coefficient denominator is (k²Dmax)^j and log Zmax=O(log X). The exact tail nonvanishing and rational-gap inequalities require M log Dmax + O_k(M log X)=o(XlogX), precisely ensured by M(H+1)=o(X). No longer need m<=H+1; in particular H=0 (one physical n) and m=o(X) are allowed.

For reduced rational labels a_i/b_i with max(|a_i|,b_i)<=X^delta, delta<1/2, take S_i=b_i n_i!+a_i, B_i=b_i n_i!, D_i=b_i n_i!/A. Distinct labels at equal n give distinct ratios a_i/D_i. Distinct n use shift-ratio height X^(2delta)<X. Common coefficient denominator base Dmax*lcm_i b_i; sufficient condition M(H+m+1)=o(X), or M(H+1)=o(X) when b_i are from a fixed finite set. The prime near the top excludes all b_i. Same theorem follows. These conditions are stricter for independently varying growing denominators.

For prime k, let the base and shifted valuation-class maps on F_k^m be A_map and S_map, as in the main theorem. Their kernels intersect trivially. If every repeated exponent of every selected S_i is divisible by k, simple part T_i has the same class as S_i. For integer labels the base class depends only on the physical row n, so rank A_map<=number d of different n. Consequently simple class rank >=m-d. For any subset of labels the same inequality holds, with d_subset<=d, so its simple-prime neighbor count is >=|subset|-d. Hall with d dummy vertices provides a simultaneous matching to distinct exact-once primes for all but at most d selected labels, with no owner height bound. At a single row d=1, rank>=m-1 and all but at most one label match. For rational varying denominators replace d by d plus the number of prime coordinates spanned by denominator classes, or use their exact rank. If k=2, genuine singleton depth-two profiles meet the even-repeated-exponent condition across labels automatically. This differs from the earlier simultaneous low-repeated-mass Hall result, which needed owner-height/log-mass control and yielded full matching.

### A2. Full mod-k independence via exact valuation-one tags

Suppose all the selected labels are at one row n, and all nonzero shifts c_i have v_l(c_i)=1 at a fixed prime l with v_l(n!)>1. Then actual v_l(n!+c_i)=1 (strict valuation inequality). For any relation of shifted classes modulo a fixed prime k, the l coordinate forces sum e_i=0 mod k. Since all base classes are identical, the base exponent vector lies in its kernel. The local power-class separation forces all coefficients zero. Thus shifted classes have FULL rank m; if all repeated exponents are multiples of k, the simple cofactors have full rank and admit a simultaneous matching to distinct exact-once primes by Hall. Same argument applies whenever all base classes are identical modulo kth powers (not only a single row).

More generally partition integer labels by physical row n. If one has a separate prime tag l_n for each row, appearing to exact exponent one in every shift of its group, dividing none of the shifts in other groups, and v_(l_n)(m!)>=2 at every physical row m, then actual valuations in the S-labels have that same pattern: one in the group, zero outside. Any shifted class relation forces sum of coefficients in each physical-row group zero modulo k. Its base class relation is then automatic; the theorem forces all coefficients zero. This yields full simple-class rank and full matching under the even/multiple-k repeated-exponent profile across all labels, without owner-height restrictions. These are exact tag conditions on selected shifts, not asserted to be true for a fixed unit shift.

### A3. Infinite sparse global pair-class independence in a single fixed unit shift

For a fixed unit shift s, each sufficiently late square-step pair r-1,r (r a perfect square) has P_r=( (r-1)!+s )(r!+s) nonsquare by the main theorem: the base product is r*((r-1)!)², a square, and the physical span is one. Moreover for every fixed odd prime l, P_r≡1 mod l once r-1>=l. 

Inductively choose square r_j so large that for each nontrivial squareclass in the finite span of earlier P_(r_i), one chosen odd prime l at which that class is a unit quadratic nonresidue is <=r_j-1. Such a prime exists for every nontrivial rational squareclass by its nonprincipal quadratic character and Dirichlet's theorem (choose a nonresidue class of the character modulo its discriminant and a prime in it); no effective uniform bound needed. Then P_(r_j) cannot match any nontrivial earlier class modulo rational squares, as its Legendre symbols at all chosen primes are +1. It also has nontrivial class itself. This constructs a sparse infinite sequence of square-step pair products with globally independent squareclasses. The greedy choice can be made among any infinite collection of square steps whose r tend to infinity.

If both rows of all selected pairs have repeated factors of even exponents (e.g. eventual singleton depth-two profile), each P_r has the same class as the product of its two simple cofactors. Thus their parity-support vectors are globally independent. For any finite set of selected pairs, support union has at least its cardinality, yielding Hall matching to a distinct prime appearing exactly once across each pair's simple parts. An infinite matching follows by compactness/König's infinity lemma: each pair has finite support, the tree of valid matchings of the first j pairs is finitely branching and has nodes at every level. Thus there is one simultaneous distinct-simple-prime assignment to all pairs in this sparse global sequence, with no owner height or simple-factor floor. It does not yield dense global matching.

For the minus shift individual odd rows, S_n=n!-1 is nonsquare for n>=3 by its residue -1 modulo 3. Given any finite prior span of positive squareclasses D, the negative rational class -D is nonsquare (even if D=1) and admits an odd prime quadratic nonresidue. For sufficiently large n, S_n≡-1 at all chosen such primes, so D S_n cannot be square for any prior nontrivial D. This gives the same sparse global independence of individual actual simple cofactors for any infinite odd-row even-repeated-exponent profile, without needing both parities. This latter construction is elementary independent of the local Taylor theorem; the plus case uses the square-step non-square product theorem to avoid assuming infinitely many nonsquare n!+1 rows.

None of these rank or matching conclusions proves squarefreeness of the individual rows.


### A4. Sparse global pair-ratio independence for any fixed prime k (Chebotarev)

Replace square steps by perfect kth-power steps r, and pair product classes by rational pair-ratio classes S_r/S_(r-1) modulo kth powers. Each such ratio is nontrivial for sufficiently late steps by the local power-class theorem applied to weights 1 and k-1 (factorial base ratio r is kth power). For unit shifts, both numerator and denominator are congruent to s modulo every fixed prime l<=r-1, so their ratio is 1 in F_l^×.

For a nontrivial rational kth-power class D, it remains nontrivial in K=Q(zeta_k): if D were a kth power there, its norm to Q would make D^(k-1) a kth power in Q, forcing D itself a kth power since gcd(k,k-1)=1. Hence the Kummer extension L=K(D^(1/k)) has degree k over K and is Galois over Q. By the Chebotarev density theorem applied to a nontrivial element of Gal(L/K) and its conjugacy class in Gal(L/Q), there exists an unramified rational prime l (avoid numerator/denominator of D) splitting in K, so l=1 mod k, at which D is not a kth power residue in F_l^×. Indeed Frobenius on the Kummer extension is nontrivial on the root, precisely this nonresidue condition. We need only existence, no density or effective bound.

For each finite prior span, choose one such l for every nontrivial rational class D in that span. A sufficiently late perfect kth-power step r has its ratio congruent to 1 at all these primes, and is itself nontrivial. Hence it is a new independent kth-power class. This greedy construction yields globally independent pair ratios along a sparse sequence, choosing both actual rows from any given infinite collection of perfect kth-power-step pairs. If all repeated exponents at BOTH members of every selected pair are divisible by k, their simple-cofactor ratio classes have the same independence. Hall and finite-branching compactness then yield distinct exact-once primes in the symmetric supports of all pairs, as before. For k=2 one can use the elementary quadratic character witness of section 3 rather than Chebotarev. This argument proves neither density of qualifying pairs nor squarefreeness of any individual input.
