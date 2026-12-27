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
