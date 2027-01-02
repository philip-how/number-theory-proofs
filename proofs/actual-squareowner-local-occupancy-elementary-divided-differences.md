# Elementary divided-difference exclusion of near-maximal actual squareowners in every short interval

2 January 2027. This lowers the cofactor logarithmic height threshold for actual squareowner local rarity from H≫(log F)^(2/3) (uniform Vinogradov–Korobov) to H≫log log F. The saving in the interval logarithm is smaller, but the permitted cofactor cutoff is vastly smaller. The proof is elementary rational denominator separation by integer divided differences, not an exponential-sum estimate. No fixed-shift singleton exclusion is asserted.

## Theorem

Let F→infinity, L=log F, and H=H(F) satisfy log L=o(H), H=o(L). Put
    D=(1/3) log(H/log L),   Y=exp(H−D).
Then in EVERY interval I of length Y contained in [(1−o(1))F,(1+o(1))F], uniformly in its center, the number of actual integer N having a factorization
    N=A x²,     x>1,  1≤A≤exp(H)
is O(exp(H−2D)), hence o(Y). This excludes all roots x≥sqrt(N/exp(H)) for density one of the integers in each such interval, even for composite roots. The smallest allowed H is now just above log L, so the cofactor cutoff can be arbitrarily slowly superpolynomial in log F, and the local shift interval is shorter than that cutoff by a diverging factor.

For instance take F=2^n and H=(log n)log log n. Every interval of length roughly exp(H)/(log log n)^(1/3) near F contains a relative-density-one subset with NO actual square divisor x² having cofactor ≤exp(H). The theorem does not identify which fixed c yields clean F+c, or exclude smaller roots.

There is also a constant-fraction polynomial-cutoff version. For any fixed C>1, any interval I of length L^C near F as above contains at most
    (2/(C+1)+o(1)) L^C
integer rows admitting such a square divisor with A≤L^C. In particular a positive fraction is clean in this restricted high-root sector when the cofactor cutoff is only polynomial in log F. Here the 2/(C+1) coefficient is a limsup upper bound, not a claim of optimality.

## 1. Elementary rational denominator fact

For k+1 distinct integer nodes a_0<a_1<...<a_k contained in an interval of length B, where B is a positive integer, the order-k divided difference of arbitrary integer values z_i is
    R=sum_(i=0)^k z_i / prod_(j≠i)(a_i−a_j).
Its reduced denominator divides B!. Indeed for each fixed i the positive distances to nodes to the left are distinct integers ≤a_i−a_0, and their product divides (a_i−a_0)!. The analogous right distances have product dividing (a_k−a_i)!. The product of both factorials divides (a_k−a_0)! (by the integer binomial coefficient), which in turn divides B!. Signs do not affect divisibility. Thus the common denominator B! works for every summand. In particular if R≠0 then |R|≥1/B!.

The real divided-difference mean value theorem says for a k-times differentiable f on the node interval,
    sum_(i=0)^k f(a_i)/prod_(j≠i)(a_i−a_j) = f^(k)(ξ)/k!
at some ξ between the extreme nodes. We use this standard repeated-Rolle identity with variable finite k, needing no implicit constant. Perturbing each value by at most η changes this divided difference by at most η·2^k/k!: each denominator's absolute value is at least i!(k−i)! since the distances between increasing integers are at least their index differences. Summing the reciprocals gives 2^k/k!. The cruder bound (k+1)η is also always available.

## 2. Actual squareowner hit count per cofactor block

Write F0 for the lower endpoint of I, so log F0=L+o(1). For each A≤exp(H), at most one integer root x can give N=A x²∈I, since the spacing between such values near F exceeds sqrt(F) while Y=exp(o(L)). The low range A≤exp(H−2D) therefore contributes O(exp(H−2D)) rows directly.

Cover the remaining A by consecutive dyadic intervals [T,2T] starting from exp(H−2D), and allow the last interval to be truncated or enlarged by a factor of at most two. Uniformly log T=(1+o(1))H, and the sum of their T is O(exp(H)) by the geometric series. Define f(a)=sqrt(F0/a). Any actual squareowner hit at A in this dyad provides an integer x with
    |x−f(A)| ≤ |A x²−F0|/[A(x+f(A))]
             ≪ Y/sqrt(F T) = exp(−L/2+o(L)),                  (1)
uniformly.

Take
    k=floor(3 L/(4 log T)),    B=floor(L/(16 log L)).
Both tend to infinity, with k=O(L/H)=o(L), B=o(L), and B≪T since H≫log L. Partition [T,2T] into blocks of at most B consecutive integers. We claim every block contains at most k actual hits.

Otherwise take k+1 distinct hit nodes in a block, with corresponding integer roots x_i. The divided difference of f is f^(k)(ξ)/k!, whose magnitude is
    sqrt(F0) ξ^(−k−1/2) (1/2)_k/k!.
Here ξ∈[T,2T], so log ξ=log T+O(1). The coefficient (1/2)_k/k!=binom(2k,k)/4^k is in [1/(2k+1),1] (central binomial is the largest of 2k+1 coefficients). Its logarithm is O(log(k+1)). Consequently the magnitude is exp(−L/4+o(L)): k log T=3L/4+O(H), k=o(L), log T=o(L). All errors are uniform in the dyad/block. The actual integer divided difference R of x_i differs by at most (k+1)exp(−L/2+o(L)) from (1), so R is nonzero and still has magnitude exp(−L/4+o(L)). But §1 gives |R|≥1/B!≥exp(−L/16+o(L)), since log B!≤B log B. This is impossible. The block bound follows.

Thus the entire dyad supplies at most
    k(2+T/B) ≪ T log L/H
hits; the additive k is absorbed since T≫B. Summing geometrically gives O(exp(H) log L/H)=O(exp(H−3D)) because D=(1/3)log(H/log L). Together with the low range this proves O(exp(H−2D)). This argument is wholly elementary and uniform even though k grows nearly linearly in L.

## 3. Polynomial-cutoff sharpened constants

For fixed C>1 take H=C log L, Y=exp(H)=L^C. Discard the low cofactor band A≤exp(H−sqrt(H)), contributing o(exp(H)). In all remaining dyads log T=(1+o(1))H, T≫L, so the same perturbation bound (1) holds. Choose fixed constants α,β with
    1/2<α<C/(C−1),      0<β<α−1/2,
and put k=floor(α L/log T), B=floor(β L/log L). The divided difference magnitude is now exp((1/2−α)L+o(L)), strictly smaller than the rational lower bound exp(−β L+o(L)). Using the sharper perturbation bound from §1 and log k!=(α/C+o(1))L, the actual integer-value perturbation is at most
    exp(−L/2+o(L)) · 2^k/k! = exp(−(1/2+α/C)L+o(L)).
This is o(exp((1/2−α)L+o(L))) because α(1−1/C)<1. Thus the integer-root divided difference is nonzero and again violates rational separation, so a block contains at most k hits. If B<k the same block assertion is trivial and still valid.

In a truncated dyad of actual integer length M the count is ≤k(M/B+O(1)). Uniformly k/B=(α/(β C))+o(1). The disjoint dyad lengths sum to at most exp(H)+O(1). There are O(sqrt(H)+1) such dyads and total endpoint overhead O(k sqrt(H))=O(L/sqrt(H))=o(exp(H)), since C>1. Taking α arbitrarily close to C/(C−1) from below and β arbitrarily close to α−1/2 from below gives limsup count divided by exp(H) at most
    [C/(C−1)]/[C(C/(C−1)−1/2)] = 2/(C+1).
No constants need vary with F in the proof of any given limsup bound.

## 4. A linear-logarithmic boundary: every interval of length 0.9 log F

There is a further useful explicit endpoint. In every interval of length 0.9L near F, at least c L/log L of its literal integers (for some absolute c>0) have NO actual square divisor with cofactor A≤0.9L. The fraction need not be bounded away from zero.

To prove this, restrict just the cofactor block starting at T=ceil(0.57 L), and put k=floor(0.325 L), B=k+floor(0.002 L/log L). Use the B consecutive integer nodes starting at T, lying wholly below 0.9 L for large L. If k+1 hits occur, their actual square-root perturbation is exp(−L/2+O(log L)), and the sharper divided-difference perturbation bound is
    exp(−L/2−k log k+k(1+log 2)+O(log L)).
The f divided difference lies between exp(L/2−k log(T+B)+O(log L)) and exp(L/2−k log T+O(log L)) by the same central-binomial derivative formula. The lower value dominates the perturbation with an exponential margin, since
    L−k[1+log(2(T+B)/k)]
      = [1−0.325(1+log(2·0.895/0.325))+o(1)]L > 0.11 L.
The rational denominator bound has
    log B! = k log k−k+0.002 L+o(L)
by Stirling and B−k=0.002 L/log L+O(1). Thus even the upper f divided-difference magnitude is smaller than 1/B! by an exponential margin, since
    k[1+log(T/k)]−L/2−0.002 L
      = [0.325(1+log(0.57/0.325))−0.502+o(1)]L > 0.005 L.
The explicit numerical inequalities here have strict fixed margins. As before the divided difference would be a nonzero rational of impossibly small size. So this block has at most k actual cofactor hits and at least B−k≫L/log L missing cofactor values. Every other A≤0.9L supplies at most one actual row because consecutive root squares have enormous spacing relative to the interval. The total row count with such a squareowner is consequently at most floor(0.9 L)−(B−k), while every interval of length 0.9L contains at least floor(0.9 L) integers up to a harmless endpoint constant. This proves the claimed clean rows, and the same reasoning permits a slightly shorter interval of length 0.9L−c' L/log L for a sufficiently small absolute c'>0.

The argument neither uses rank or coindex information nor assumes that the root is prime. It applies to arbitrary centers F and to actual shifted power or factorial neighborhoods, but selection of one fixed integer shift across those neighborhoods remains unresolved.
