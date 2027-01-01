# Prime-power cliques: every shared actual squareowner transfers to one fixed rational native bank

1 January 2027. Strengthens the ordinary-only clique transfer to ALL native statuses, including common-W and mixed statuses. Fix odd C>1, A=−2, N_n=2^n+C for odd n. For any fixed K>=2 there exist arbitrarily large positive integer K-tuples of distinct increasing indices
  i_1<...<i_K
such that for every sufficiently large odd prime r and every prime p which is a shared actual squareowner of two rows N_{r^{i_s}}, N_{r^{i_t}}, one of the following holds:
- p² divides fixed A−C (bilateral, quotient order 1);
- the fixed rational number A/C has exact order r^u modulo both p and p² for some u>=1, and p²|Phi_{r^u}(A,C), the homogeneous cyclotomic polynomial (private quotient r^u).
In particular for C=3 the bilateral alternative is impossible (A−C=−5 squarefree). Across this arbitrarily large clique, all actual shared squareowners (ordinary or wild) belong to primitive native squareowner banks of the single fixed ratio −2/3 at prime-power orders. All others must be pairwise disjoint. No existence or sparsity assumption.

## 1. Exact all-depth transfer

For large r, p=r cannot divide any N_{r^i}, since A^{r^i}≡A modr by iterative Fermat and r∤A−C. Also p cannot divide A C because these are coprime (C odd), so p is odd and p∤r.

Let p²|N_{r^i} and put D1=ord_p(A), D2=ord_{p²}(A). Since D2/D1 is 1 or p, their r-adic valuations coincide. The actual square relation A^{r^i}=C modulo p² gives
  gcd(D2,r^i)=gcd(D1,r^i)=r^u,
where u>=0 is precisely the tame quotient exponent: the order of A modulo F_p^*/<C> is r^u. At square depth, the quotient order of A in <A,C>/<C> is likewise r^u. Write D2=r^u F. The exact order of C modulo p² is F. If a second square contact occurs at r^{i+h}, then
  D2 | r^i (r^h−1).
Since r∤r^h−1, necessarily v_r(D2)<=i, hence v_r(D2)=u and r∤F. Thus
  F | r^h−1.
Conversely in this stable range a second contact occurs exactly when h is a multiple of ord_F(r), interpreting ord_1(r)=1. Below this range (v_r(D2)>i), an old owner is permanently single-use along increasing powers. These statements are independent of ordinary status.

If h|i, then F|r^i−1 and gcd(r^u,r^i−1)=1, so mod p² the fixed ratio A/C=A^(1−r^i) has exact order
  D2/gcd(D2,r^i−1)=r^u.
Its order mod p is also r^u because D1 divides D2 and has the same r-adic valuation. If u=0, A=C modulo p² and p²|A−C. Otherwise p² divides A^(r^u)−C^(r^u), while p does not divide A^(r^{u−1})−C^(r^{u−1}), because the tame order of A/C is r^u. Dividing these integer factors proves p²|Phi_{r^u}(A,C). The ratio therefore has genuinely native order at p² for the shared contact, no condition on ord_{p²}(A) or ord_{p²}(C) individually. More generally it suffices that ord_F(r)|i.

## 2. Arbitrarily large finite index cliques

Construct K distinct integer offsets h_1,...,h_K such that for every prime power q^e, at most one residue class modulo q^e contains at least two offsets. Start with one offset. At any finite stage, for each prime q dividing an old pair difference, let E_q=max_{s≠t} v_q(h_s−h_t) and b_q the unique old collision residue modulo q^{E_q}. For each e<=E_q its reduction is the unique collision residue at q^e. Choose a new distinct offset h satisfying h≡b_q mod q^{E_q} for all such finitely many q by CRT. For lower powers any new collision lies in the same allowed class; at powers beyond E_q, and for other primes, old residues are pairwise distinct, so only one new collided class can appear. Thus the invariant is preserved indefinitely and any finite K is attainable.

For the final offsets, choose a common translation L≡−b_q mod q^{E_q} for each q dividing any difference. Increase L along the fixed CRT progression so every i_s=L+h_s is positive. For every pair, the endpoints' offsets lie in the collision class at each prime power dividing their difference, hence the translated endpoints are both divisible by every such prime power. Therefore |i_s−i_t| divides both i_s,i_t, equivalently gcd(i_s,i_t)=|i_s−i_t|. Order indices increasingly. Arbitrarily large translations L are available with fixed differences; no dependence on r or on any owner selection.

## 3. Application

For each pair i_s<i_t of the clique, the gap h=i_t−i_s divides i_s. Section1 therefore applies to every shared actual prime-square owner. For +3, the bilateral alternative p²|−5 is impossible, so every shared actual squareowner transfers to the primitive native ratio bank of −2/3. In all cases a private transferred p has ord_p(A/C)=ord_{p²}(A/C)=r^u, and u is the actual quotient exponent of the original contact. Any actual owner not in the specified fixed bank cannot own two rows. This is a uniform, exact statement for this finite clique simultaneously across ALL depths at least two; it remains valid if p happens to divide N to higher valuation. For shared depth p^k instead of p² one can repeat Section1 with D_k/D1 a p-power and obtain the same order equality at every intermediate depth up to k. Thus p^k|Phi_{r^u}(A,C) in the private branch, or p^k|A−C in the bilateral branch.

## Scope

The original ordinary-only transfer was independently checked. This extension uses only the equality of r-adic valuations of tame and lifted orders, which holds for all p distinct from r; it therefore handles common-W as well. The result is a multiple-actual-owner exclusion of all shared contacts except a fixed rational primitive native bank. It still does not rule out fresh squareowners, or show that the ratio's primitive native bank is sparse; no fixed-shift squarefree-infinitude conclusion.

AI-assisted research note; internally checked, not externally refereed.


## Supplement: Growing near-linear affine clique with no shared actual squareowners

1 January 2027. A second direct application of the unique-collision CRT clique. For any fixed base a>=2, signed fixed shift c coprime to a, and fixed b>=0 with A0=a^b+c nonzero, every two rows of
   n_s=b+M i_s R,     s=1,...,K
have common prime-power divisors of a^{n_s}+c and a^{n_t}+c only among the prime powers dividing A0, whenever the positive integer i_s are a clique (every pair difference divides both endpoints), M,R positive integers. In particular if A0 is squarefree, no p² actual owner can be shared. For fixed +3, a=2,b=1 gives A0=5; no shared squareowners at any depth regardless of native status, on arbitrarily-large finite cliques of actual near-linear exponents.

Proof: p common divisor is a unit for a since gcd(a,c)=1. If p^k divides both actual values, then ord_{p^k}(a) divides n_t−n_s=M R (i_t−i_s), which divides M R i_s=n_s−b by clique property. Thus a^{n_s}≡a^b modulo p^k, so p^k|A0. For b=0 and C=3, A0=4 and all actual values odd; this gives entire integers 2^{M R i_s}+3 pairwise coprime. For b=1, M can force each row to the same safe finite anchor at all small primes.

## Size of the explicit clique

Start with offsets 0,1,2 (they satisfy unique collision residue for every prime power). If j offsets have maximum absolute value H_j>=2, keep them nonnegative, and let L_j be lcm of all nonzero differences. Then L_j<=H_j^{j(j−1)/2}. For each prime q dividing L_j, let E_q be its exponent and choose new offset congruent to the unique old collision residue mod q^{E_q}. CRT gives a residue class mod L_j; choose its least nonnegative representative and add at most j L_j to make it distinct, so H_{j+1} <= H_j+(j+1)L_j. Induction gives log H_j <= exp(O(j log j)): take logarithms and iterate the factor O(j²), starting from fixed H_3. The unique-collision argument from the all-status prime-power clique remains valid. At final stage choose translation L≡−b_q mod q^{E_q}; least nonnegative representative plus L_K ensures all positive and pair differences divide both endpoints. Maximum index i_s<=2L_K+H_K<=exp(exp(O(K logK))). This bound is absolute.

## Growing bank with no low squareowners

Now +3, take R large arbitrary integer, 0<δ<1 fixed, U=(log R)^δ, M=lcm_{odd primes p<=U} ord_{p²}(2). As before log M=O(U), since each period divides p(p−1) and their lcm divides lcm(1,...,floor U)^2. Choose K=floor(ε_δ loglog R/logloglog R), with fixed sufficiently small ε_δ>0. Then the clique above has max i_s<=exp(O((log R)^δ)). Actual exponents n_s=1+M i_s R are distinct, all at most R exp(O((log R)^δ))=R^{1+o(1)} and all >=R. For odd p<=U, n_s≡1 mod ord_{p²}(2), so 2^{n_s}+3≡5 mod p², which never vanishes. The prime 2 cannot divide these odd values. No squareowner can be shared across rows by the initial affine argument.

Thus an actual growing bank of K near-linear rows has all actual squareowners strictly above U and pairwise disjoint. Under eventual nonsquarefreeness each bank necessarily contains at least K distinct high actual squareowner primes. This is a structural distinct-owner restriction, not a rarity result; there remains no contradiction with a fresh prime for every row.
