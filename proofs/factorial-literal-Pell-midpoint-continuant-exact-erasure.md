# Exact continued-fraction midpoint encodes the literal factorial square erasure

10:00 pass, 2 January 2027. Elementary identity for actual factorial Pell fields, on rows where the canonical norm-one factorial unit is fundamental; no generic squareowner rarity. New exact midpoint extraction rather than merely a large-regulator condition.

Fix c>0, sign s=±1, n large, F=n!/c integer. Write F=D A², F+s=T z² with D,T positive squarefree, A,z positive. Then gcd(F,F+s)=1; A is even for large n, z is odd and all its prime factors exceed n. D>1 and A>1; assume T>1. In the actual real quadratic E=Q(sqrt(DT)) put M=DT squarefree. The canonical positive norm-one unit is
    X+Y sqrt(M)=2F+s+2Az sqrt(M),  X=2F+s, Y=2Az.
It has no norm-minus-one unit: its positive square root A sqrt D+z sqrt T lies outside E (D,T independent squareclasses), while a norm-minus-one generator would make every totally positive norm-one unit a square in E. Assume the canonical unit itself is the fundamental norm-one unit in E; the previously audited fixed signed-shift primitive proof supplies this on all but O_c(Xscale^(33/34)) rows in dyadic n∈[Xscale,2Xscale], independently of actual owner height. One may equally use the stronger prior primitivity result wherever its hypotheses apply. Since the canonical unit has integer Pell coordinates, it is also the fundamental norm-one solution in the integer order Z[sqrt M]. We reserve X,Y for its Pell coordinates, not the dyadic scale.

Let the ordinary simple continued fraction of sqrt M have period
    sqrt M=[a0; overline(a1,...,a_(2k−1),2a0)]
of even length 2k (norm−1 Pell equation is insoluble). It is palindromic in the first 2k−1 digits. Write b=a_k and
    N=M(a1)...M(a_(k−1))=[[u,v],[w,t]], M(a)=[[a,1],[1,0]],
with the empty product I if k=1. Then det N=u t−v w=δ=(-1)^(k−1). The convergent [a0;a1,...,a_(2k−1)] equals X/Y by the standard Pell continued fraction theorem.

## 1. Exact factorization of the palindrome

The palindromic product of the digit matrices before the final 2a0 is N M(b) N^T. Its entries are
    P=u(bu+2v), Q=buw+vw+ut, R=bw²+2wt.
Multiplication by M(a0) gives Y=P and X=a0P+Q. Since Q−δ=w(bu+2v) and Q+δ=u(bw+2t), this is the exact pair
    X−δ=(a0 u+w)(bu+2v),
    X+δ=u[a0(bu+2v)+bw+2t].                         (1)
The prefix has gcd(u,w)=1, so (with no factor 2 loss!)
    gcd(Y,X−δ)=bu+2v.                              (2)
On the other hand the literal factorization gives
    gcd(Y,X−s)=gcd(2Az,2D A²)=2A,
    gcd(Y,X+s)=gcd(2Az,2T z²)=2z,                  (3)
using gcd(F,F+s)=1. Combining (2) and (3) yields exactly
    δ=s:   u=z,   bu+2v=2A,   a0 z+w=D A;
    δ=−s:  u=A,   bu+2v=2z,   a0 A+w=T z.          (4)
Thus the actual FULL square part z of the normalized shifted factorial, including every exterior owner power in it, is encoded by one of the two exact half-period continuants. No odd-prime-only approximation, conductor uncertainty or omitted factor is used.

In a nonempty prefix u≥1, 0<v≤u and 0<w≤u; both inequalities are strict if u>1. This follows either from the explicit convergent matrix or induction, with equality only possible at a single digit 1 and u=1. For the empty prefix v=w=0 and u=1. The middle digit is positive, hence bu+2v≥u. Therefore:
* If z<A/2, then δ=s necessarily (the alternative requires 2z≥A).
* If z>2A, then δ=−s necessarily (the first alternative requires 2A≥z).
In particular when the actual square erasure has polynomial height, z≪A because log A=(1/2+o(1))n log n (for example D≤prod_(q≤n)q has log O(n), while logF∼nlogn). In that sector the half-period parity is fixed: k odd for s=+1, k even for s=−1.

If k=1 then δ=+1 and u=1. For s=+1, (4) forces z=1, i.e. no exterior repeated factor at all. Conversely if z=1, positive sign and canonical fundamental, then δ=s and u=1; any nonempty prefix with u=1 must have exactly one digit equal to1 (all longer prefixes have numerator≥2), which would give δ=−1. Thus k=1 exactly. For s=−1, k=1 would require u=A=1, impossible for large n. Consequently in the positive shift case, PERIOD TWO is equivalent to squarefreeness of the normalized F+1 on the canonical fundamental nonsquare rows. Every actual squareowner forces period at least four in positive sign, and if z<A/2 then it forces period at least SIX (k odd and k≠1). In negative sign period two is impossible irrespective of owner. These are actual arithmetic restrictions, not a claim that period four or six is rare.

## 2. Exact middle digit and Euclidean algorithm reconstruction in the small-erasure branch

Suppose z<A/2 and z>1; this includes any actual even-depth owner whose FULL normalized square erasure z is of polynomial height (the height of a single owner alone does not bound z). Then δ=s, u=z. From (4), 2A=b z+2v with z odd, so b is even. Since 0<v<z and gcd(A,z)=1,
    b=2 floor(A/z),  v=A mod z,  a0=floor(D A/z),  w=D A mod z,  t=(s+v w)/z.          (5)
The equality for a0 follows from a0 z+w=D A and 0<w<z. The expression for t follows from det N=s. All residues in (5) are the least positive ones. The integrality of t is consistent with the actual row congruence F=D A²≡−s mod z. The palindromic CF prefix is determined by these rational continuants: the reversed digit list a_(k−1),...,a1 is the positive simple continued fraction of u/v=z/(A mod z), with its terminal convention fixed by determinant parity s. A rational >1 has its canonical positive-digit representation with terminal digit ≥2 and exactly one alternative obtained by replacing the last digit d≥2 by (d−1,1); these have opposite length parity. Thus the full period is recovered by a Euclidean algorithm on the literal square erasure and one residue modulo it, plus the explicit central and final digits. In particular its length is O(log(2z)) uniformly, independently of the gigantic ordinary size of F. This is sharper than a generic O(log M) or worst-case regulator-based length bound when z is small.

Example: in positive sign, the first possible period SIX (k=3) has prefix M(a1)M(a2), hence z=a1 a2+1, v=a1, w=a2. It is equivalent to the exact least-positive-residue equation
    (A mod z) (D A mod z)=z−1,                    (6)
among this small-erasure canonical branch, because t=1 if and only if the prefix determinant+1 represents two digits: from v,w≥1 and u=vw+1, the matrix is exactly M(v)M(w) and the rational representation has even length 2. The generic congruence only requires that product to be −1 modulo z, so (6) is a stricter necessary and sufficient arithmetic condition for this very short period. It is not claimed that the short period case has zero density among actual squareowners.

## Scope

The identity is exact and useful as an alternate encoding of unknown literal square erasures by ordinary continued-fraction periods. It gives a direct deterministic period-two criterion for positive normalized shifts, fixed midpoint parity in the small/large erasure sectors, and a quantitative period bound and full Euclidean description when the square erasure is small compared with A. It is not an algorithm for revealing the erasure without factoring M (which itself contains the unknown cofactor squareclass), and no distribution estimate for the periods of these actual fields is presently available. The arbitrary isolated squareowner remains unresolved.
