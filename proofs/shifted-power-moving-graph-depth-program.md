# Uniform moving-graph height and native-depth screens at actual +3 square owners

AI-assisted internally checked partial proof, 27 December 2026. These are effective pointwise restrictions on prescribed low-complexity algebraic descriptions, not a statement that a general owner has such a description. The native-depth-incompatible branch and rational-program corollary are unconditional. The compatible-branch extension explicitly invokes the pinned effective rational abc inequality already used elsewhere in this repository.

Fix a base B≥2 and fixed nonzero integer c (in particular B=2,c=3). Let X_n=B^n, N_n=X_n+c≠0. A graph P(T,X,Y) in Z[T,X,Y] may vary with n. Write its degrees in each variable at most D≥1, and maximum absolute coefficient at most H≥2. Call it primitive in X when its coefficient polynomials A_i(T,Y) in
    P(T,X,Y)=sum_{i=0}^D A_i(T,Y) X^i
have no common nonconstant factor over Q[T,Y]. A genuinely X-dependent irreducible graph is primitive in this sense; an arbitrary primitive graph need not be irreducible. A degree-zero-in-X primitive nonzero polynomial is a nonzero constant and cannot vanish.

## 1. Exact evaluation collapse and effective zero-fibre capacity

For any positive integer p, no primality or square contact needed, suppose
    P(n,B^n,p)=0.
If
    (D+1)^3 H n^D p^D < B^n,                          (1)
then every A_i(n,p)=0. Indeed |A_i(n,p)|≤(D+1)^2 H n^D p^D for n,p≥1. If a highest nonzero evaluated coefficient exists, its absolute value is at least one; the sum of all lower terms has smaller absolute size than B to the power of that highest exponent times n by (1). Equivalently inductively reduce the integer equation modulo B^n. This is an exact collapse, not just approximate cancellation.

For a primitive-in-X P, the collapsed rank-only system forces
    log(2n) ≪ D(log H+D log(2D))                      (2)
with an absolute constant. Here is a uniform resultant proof, including specialization exceptions. Choose a nonzero A=A_i. If A is constant there is no common zero, so assume it has positive total degree at most 2D and at most 2D distinct irreducible factors. For each such irreducible f, some A_i is not divisible by f (primitivity). In the fraction field of Q[T,Y]/(f), the polynomial
    B_t(T,Y)=sum_{i=0}^D t^i A_i(T,Y)
in an auxiliary integer t is nonzero of degree at most D. Thus at most D integers t can give divisibility by f. Across all factors at most 2D² integers t are bad. Choose t in {0,...,2D²} outside them. Then A,B_t are coprime in Q[T,Y], each has degree in each variable at most D, and coefficient bound
    log H' ≤ log H + O(D log(2D)).
If both are independent of Y, their coprime univariate polynomials have no common root. Otherwise take R(T)=Res_Y(A,B_t), nonzero since both are coprime over Q(T)[Y] (a nonzero polynomial of T alone is a unit in Q(T)). The determinantal formula has size at most 2D, entries polynomials of degree ≤D and coefficient ℓ1 norm ≤(D+1)H'. Hence
    deg R ≤2D², log max(2, ||R||_∞) ≪ D(log H+D log(2D)).
At an actual common zero (n,p), R(n)=0 even if specialization lowers leading degrees: the usual resultant Bezout identity in the coefficient ring, obtained from the adjugate Sylvester matrix, gives R(T)=U(T,Y)A+V(T,Y)B_t. Evaluate it at (n,p). A nonzero integer polynomial's largest root has absolute value at most 1+max absolute coefficient (nonzero integer leading coefficient has modulus≥1). This proves (2); if R is nonzero constant there is no root. This argument does not merely count common zeros of a fixed graph: it is pointwise uniform across moving coefficients.

In particular, along a sequence n→∞ with
    D(log H+D log(2D)) = o(log n),                   (3)
a primitive X-dependent actual graph relation requires failure of (1), i.e.
    D log p ≥ n log B − log H − D log n −3 log(D+1).  (4)
This is an unconditional lower bound on degree/height tradeoff even before the square-divisibility property is used.

## 2. Native square-depth incompatibility eliminates the branch unconditionally

Suppose p is an actual prime with p^h|N_n for integer h≥2, and consider
    P(T,−c,Y)=sum_j C_j(T)Y^j.
If some C_j with j<h is nonzero as an integer polynomial, call the graph incompatible with the asserted depth, and take the least such j. (This is exactly P not belonging to the ideal (X+c,Y^h) in Q[T,X,Y].) Then
    P(n,B^n,p) ≡ P(n,−c,p) ≡ p^j C_j(n) (mod p^(j+1)).
The first congruence uses divisibility B^n+c by p^h with h≥j+1; the second uses vanishing of all lower coefficient polynomials, not an approximation. Hence p|C_j(n). Their degrees in T are at most D, and coefficient bound
    max |coeff C_j| ≤ (D+1)H max(1,|c|)^D.
Under (3), logH+D+log(D+1)=o(log n) (for fixed c), so the integer polynomial C_j cannot vanish at sufficiently large n by the same explicit largest-root bound. Thus
    log p ≤ log |C_j(n)| ≪_c log H+D log n+D+log(2D).
Combined with (3), this makes the left logarithm of (1) o(n): indeed D² log n=o(n), since (3) implies D² log(2D)=o(log n) and log²n=o(n). The evaluation collapses, contradicting (2). Therefore:

**Unconditional theorem.** For every sequence of primitive-in-X graph polynomials obeying (3), no large actual row with p^h|B^n+c, h≥2, can satisfy an incompatible graph relation P(n,B^n,p)=0. The degree h may even vary; the least incompatible j<h controls the same bounds because j≤D. In the square case h=2 this tests just P(T,−c,0) and the coefficient of Y (equivalently P_Y(T,−c,0)). No ordinary, prime-height, primitive rank or recurrence hypothesis is used.

This is a genuinely valuation-sensitive obstruction: low X-degree graphs whose specialization is not divisible by Y² cannot hold at actual square owners in the stated range, even when the high-prime height is unrestricted. Compatible graphs (X+c,Y²) are not excluded unconditionally by this argument.

## 3. Compatible branch under the named effective rational abc input

Use the [pinned checked effective abc consequence](effective-abc-high-square-witnesses.md), §1, explicitly as input. For the actual p²|B^n+c uniformly,
    log p ≤ (3.2·10^6+o(1)) (log B) n/L_3(n),
where L_3 is the third iterated base-two logarithm. In particular log p=o(n).

Under (3), if D=o(L_3(n)), or even D≤γ L_3(n) for any fixed γ<1/(3.2·10^6), the logarithm of (1)'s left side is
    D log p + O(log H +D log n+log(2D))
    ≤ (γ·3.2·10^6+o(1)) n log B < n log B
in the latter case (and o(n) in the former). Thus (1) holds, yielding contradiction as before. This removes every compatible as well as incompatible primitive X-dependent graph under the named input; the conclusion is pointwise for moving graphs.

For a fixed primitive irreducible graph P it already follows just from log p=o(n) that there are no sufficiently large actual square-owner rows. This conditional simplification complements the unconditional fixed-graph density theorem, which does not assume abc and has no coefficient complexity restrictions.

## 4. Arbitrary graph content and factor height

One may remove the primitive-in-X assumption by separating the coefficient content, at modest cost. Write P=C(T,Y)P0(T,X,Y), up to a rational scalar, with C the common polynomial content of the X-coefficients and P0 primitive in X, both chosen integral via Gauss lemma. If C(n,p)≠0, the actual relation gives P0(n,B^n,p)=0. If P0 is constant there is no such equality.

Every integral primitive factor of a polynomial with per-variable degrees ≤D and coefficient bound H in three variables has coefficient logarithm at most log H+O(D³). For an elementary proof, substitute (T,X,Y)=(t,t^(D+1),t^((D+1)^2)); this is injective on the original polynomial's degree box and on each factor's box, since each factor's per-variable degree is at most the product's degree. The substituted degree is less than (D+1)^3. In one variable, for integral factors G,H1 of F=G H1, Mahler measure is multiplicative, M(H1)≥1 and M(F)≤||F||_1 by Jensen's formula. Bounding each elementary symmetric root coefficient gives max|coeff G|≤2^(deg F) M(G)≤2^(deg F)||F||_1. Transfer back using injectivity; fixed scalar content introduces no worse bound (divide out gcd of coefficients). For two-variable factors, the analogous bound is log H+O(D²).

Thus if the stronger uniform size restriction
    D(log H+D³)=o(log n)                               (5)
holds, the primitive factor P0 obeys (3). An incompatible original P has incompatible P0 because if P0(T,−c,Y) were divisible by Y^h, so would P(T,−c,Y). Therefore the unconditional branch §2, or the checked-abc branch §3 with its additional D restriction, forces C(n,p)=0 for any actual relation; if C is constant, the relation is impossible. This says such a description must be explained by a rank-only coefficient factor, not genuinely exponential content. It makes no assumption that the actual prime has a prescribed relation at all.

## 5. Unconditional rational-arithmetic program lower bound

A rational straight-line program starts from variables T,X and integer constants, uses ≤L operations +,−,×,÷, and constants of absolute value ≤2^L. All divisions must be defined at the true input, and the rational-function expression must be well-defined in Q(T,X). Its output is a rational function R(T,X); say it is genuinely exponential if R is not in Q(T). This is a description complexity bound, not a claim about computational running time.

Before cancellation, represent each intermediate rational function by integer-polynomial numerator and denominator. Starting degrees ≤1, each arithmetic operation at most doubles the maximal total degree of operands; raw degree bound D0=2^L. Using coefficient ℓ1 norm, multiplication multiplies norms and addition adds two products. Thus the maximum logarithmic ℓ1 norm after L operations is O(L·2^L) (starting log norm ≤L log2; recurrence S_{k+1}≤2 S_k+log2). Reduce to coprime integer polynomials A,D1 with R=A/D1, removing scalar gcd. The two-variable factor bound of §4 gives reduced per-variable degrees ≤D0 and logarithmic coefficient bound O(L D0+D0²). This also covers cancellations of many intermediate terms.

The output equality p=R(n,B^n) is the graph
    P(T,X,Y)=D1(T,X)Y−A(T,X)=0.
It is irreducible over Q[T,X,Y] by coprimality (linear in Y), and genuinely depends on X if R is not in Q(T); hence it is primitive in X. It is automatically incompatible with actual depth≥2: if both constant and linear coefficients in Y vanished identically at X=−c, then X+c would divide both A and D1, impossible after reduction. Its degree parameter D=O(D0+1) and coefficient log H=O(L D0+D0²) meet (3) whenever
    L ≤ (1/3−ε) log_2 log n
for any fixed ε∈(0,1/3), since D(log H+D log(2D))=O(D0³+L D0²+1)=o(log n). Apply §2.

**Corollary.** At every sufficiently large actual +3 (indeed B^n+c) square-owner row, no such genuinely exponential rational program of length at most (1/3−ε) log_2 log n can output the actual owner p. This unconditional pointwise excludes short raw descriptions even after arbitrarily many divisions and cancellations, with no prime height bound. A program that simplifies to a rational function of T alone is not covered by this corollary; fixed such graphs are covered by the separate fixed-graph sieve, but no automatic growing-menu rank-only exclusion is asserted here.

No result above excludes an unrestricted isolated square owner, or forces a graph or rational program describing one. The fixed-shift squarefree-infinitude question remains open.
