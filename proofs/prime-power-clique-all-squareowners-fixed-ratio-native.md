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
