# Sparse Hankel diagonal dominance from factorial convexity: stronger consecutive actual cofactor recurrence bound

2 Jan 2027, 09:00 pass. An independent archimedean strengthening of the peer row-Hankel theorem in consecutive physical rows. No modular inverse transfer, coefficient bounds, or distinct selected primes. In particular it beats the Xia-type ordinary-contact lower-rank scale X^(1/3) for arbitrary polynomial-height squareowners on a full consecutive block; the modular boundary-propagation theorem remains stronger for arbitrary omitted rows and supplies additional actual repeated-prime structure. This theorem excludes a low-recurrence profile only, not a generic squareowner.

## 1. Exact discrete factorial convexity and sparse nonsingularity

Fix C>1, c≠0. Consider any consecutive integer rows n=N,...,N+k-1 in [X,CX] and choose arbitrary actual positive erased divisors a_n | n!+c (or arbitrary positive real a_n if only the archimedean statement is desired). Put
    Q_n = (n!+c)/(c a_n),   E = max_n log a_n − min_n log a_n ≥0.
For fixed c, uniformly over the entire block,
    log|Q_n| = log(n!) − log|c| − log a_n + o(1),
where the error tends to zero in X and is independent of all erasures. Thus only the RANGE E of log-erasure magnitudes enters.

Set X_* = ceil(CX)+1 and choose integer stride
    D = ceil(sqrt( 2 X_* (E+3) )).
For any subblock start n0, and any m≥1 for which n0+2(m−1)D remains in the original block, form the real symmetric sparse Hankel
    H_ij = Q_{n0+(i+j)D}, 0≤i,j<m.
Then H is nonsingular. In particular all such sparse Hankels have full rank.

Proof. For x,s positive integer indices with x+2s≤CX, discrete strong convexity is exact:
    log(x!) + log((x+2s)!) − 2 log((x+s)!)
      = sum_{j=1}^s log(1+s/(x+j))
      ≥ sum_{j=1}^s s/(x+s+j) ≥ s²/X_*,
using log(1+u)≥u/(1+u) for u≥0. Set x=n0+2min(i,j)D, s=|i−j|D. For diagonal scaling A_ij=H_ij/sqrt(|H_ii H_jj|), the erasure correction
    (log a_{n0+2iD}+log a_{n0+2jD})/2 − log a_{n0+(i+j)D}
is at most E; the common c factor cancels. Thus for i≠j,
    |A_ij| ≤ exp(E+o(1)−D²(i−j)²/(2X_*)).
Each diagonal has absolute value one. Summing two tails, and using E≥0, the absolute off-diagonal row sum is at most
    2 exp(o(1)) sum_{j≥1} exp(E−(E+3)j²)
    ≤ 2 exp(o(1)) sum_{j≥1} exp(−3j²) <1
for large X (for instance j²≥j gives sum≤e^(−3)/(1−e^(−3))). Strict diagonal dominance gives nonsingularity: if A v=0 with v≠0, choose coordinate of maximal modulus and compare row diagonal term to sum of off-diagonal terms. Diagonal scaling by nonzero factors preserves rank. Sign c has no role.

The numerical choice 3 is a convenient margin only. More generally use any D for which 2 sum_{j≥1} exp(E−D²j²/(2X_*)) is strictly below 1 with room for the uniform o(1) error. All statements are deterministic.

## 2. Consequence for homogeneous recurrences of arbitrary real coefficients

Assume the full consecutive list has a nonzero real recurrence of order at most r:
    sum_{j=0}^r b_j Q_{N+i+j}=0  for 0≤i<k−r.
The coefficients may be arbitrary real and may depend on X, the actual owner choices, and the row block; no size restriction. Let a,b be first/last nonzero coefficient indices and d=b−a. If d=0 all Q in the active segment vanish, impossible. Otherwise on the segment of rows with index a,...,k−r−1+b, length k−r+d, this is an ordinary order-d recurrence with nonzero endpoints in every allowed window. Its companion matrix T0 of size d sends successive state vectors to one another; nonzero last coefficient suffices for forward recurrence (nonzero first also makes T0 invertible). Sampling every D steps gives powers T0^D. For any sampled subsequence in that segment, the corresponding square Hankel has rank≤d: each entry Q_{n0+(i+j)D} is one fixed coordinate of the state vector (T0^D)^(i+j) v0, factored as a row vector at i times a column vector at j; the state is well-defined on the segment until its last full window, and may be extended uniquely thereafter by the recurrence to include the final d−1 scalar positions. Equivalently Cayley–Hamilton of T0^D gives a real recurrence of degree at most d on this sampled sequence. In either formulation no assertion about coefficient magnitudes is needed.

If
    r(2D+1) ≤ k−1,
then the active segment of length ≥k−r contains r+1 by r+1 sparse Hankel entries, beginning at index a, since 2rD+1≤k−r. By §1 this matrix is nonsingular, whereas its rank from the recurrence is at most d≤r. Contradiction. Therefore every homogeneous recurrence on the whole block has order >floor((k−1)/(2D+1)); the same statement yields full column rank of the ordinary rectangular Hankel at any such r (a null vector would supply the proposed recurrence). If the bound is zero, only the trivial nonsingularity assertion is intended.

When k≥κ X for fixed κ>0 and E=o(X), the lower recurrence rank/order is thus
    Ω_{C,κ}( sqrt( X/(1+E) ) ).
More quantitatively use the explicit stride D and floor bound above.

## 3. Applications to literal actual square-owner cofactor profiles

Choose for each consecutive row any actual exterior prime p_n>n with p_n²|n!+c, and set a_n=p_n². The theorem is conditional on existence of the whole owner-covered block, and imposes high recurrence complexity on its true normalized cofactor sequence whether or not the chosen primes are distinct.

* If X<p_n≤X^A for fixed A>1 throughout, E≤2(A−1) log X, hence recurrence order and ordinary rectangular row-Hankel column rank at least Ω_{A,C,κ}(sqrt(X/log X)). This improves the prior X^(1/3) generic dense-consecutive ordinary-contact-fiber bound; that modular argument still handles arbitrary lists with omissions.
* If all p_n lie in ANY band P≤p_n≤C1 P of fixed ratio C1≥1 (no near-endpoint or absolute height requirement), E≤2 log C1=O(1), giving Ω_{C1,C,κ}(sqrt X). This applies in particular to a linear-in-X owner band and remains valid at superpolynomial owner heights provided the ratio bound is fixed. This is stronger in shape scope than the prior near-endpoint recurrence bound.
* For actual p_n at stretched logarithmic height log p_n≤X^δ, 0<δ<1, E≤2X^δ and the rank lower bound becomes Ω(X^((1−δ)/2)). More generally it is the height RANGE E, not absolute height, that matters.
* Arbitrary exterior composite or prime-power erasures, and even removals of exact-once primes, obey the same theorem with E their log-height range. No coprimality or divisibility is used in the archimedean argument except to identify the literal cofactor values.

Moving signed shifts c_n are permitted if |c_n|/n!→0 uniformly; use E=range log(a_n|c_n|) for normalized Q_n=(n!+c_n)/(c_n a_n), or E=range log a_n for unnormalized K_n=(n!+c_n)/a_n. Diagonal absolute scaling makes alternating signs harmless. The criterion uses CONSECUTIVE physical rows (or an exact evenly spaced physical row progression, with the base spacing multiplying D); arbitrary dense lists with irregular gaps are not claimed here.

The proof uses only discrete factorial convexity and diagonal dominance. It places a stronger restriction on a genuine actual-owner cofactor recurrence across a block than the earlier modular quantitative generic bound, but does not establish that actual cofactor sequences possess small recurrences. Consequently the arbitrary isolated squareowner and fixed-shift squarefree infinitude remain open.

## 4. Matching archimedean-envelope upper bound (not literal integer erasures)

The dependence on the erasure log-range is essentially sharp if one retains only this archimedean height information, rather than requiring actual integer divisibility. Fix [N,N+k−1]⊂[X,CX] of k≍X consecutive rows and a real parameter 0≤E0≤X. Put D0=ceil(sqrt(X(1+E0))) and take anchors t_j=N+jD0 within the block, adding the last row if needed. There are O_{C}(sqrt(X/(1+E0))+1) anchors. Define a positive exponential sum
    S_n=sum_j t_j! · t_j^(n−t_j),
which is rational for integer n and has constant-coefficient real recurrence order at most the number of distinct anchors (each term has base t_j; the product of the linear factors of the forward-shift operator annihilates the sequence).

For f(n)=log(n!), the tangent error f(n)−f(t)−(n−t)log t is nonnegative for all n,t in the block. For n≥t it is sum_{l=t+1}^n log(l/t); for n≤t it is sum_{l=n+1}^t log(t/l). The standard bounds u/(1+u)≤log(1+u)≤u give, uniformly,
    (|n−t|−1)_+²/(2CX) ≤ f(n)−f(t)−(n−t)log t ≤ O_C((|n−t|+1)²/X).
Thus the nearest anchor supplies one summand with logarithm ≥f(n)−O_C(1+E0), while the sum of all anchor summands is at most O_C(1)exp(f(n)): with anchors on spacing D0, each shell of distances [jD0,(j+1)D0) has at most a fixed number of anchors (the added final anchor changes this by at most one), and the lower tangent error gives a convergent Gaussian majorant because D0²≥X. Consequently
    f(n)−O_C(1+E0) ≤ log S_n ≤ f(n)+O_C(1).
If desired S_n can be made an integer recurrence of the same order: write each term W_j t_j^(n−N), W_j=t_j! t_j^(N−t_j), and round W_j to nearest integer. By the same tangent estimate log W_j≥f(N)−O_C(X)≫XlogX, so rounding changes each positive coefficient by relative exp(−Ω(XlogX)), negligible uniformly throughout the block; the bounds persist.

Now set a_n'=(n!+c)/S_n>0 for fixed signed c and sufficiently large X (using either exact S_n or rounded variant). The unnormalized cofactor sequence (n!+c)/a_n'=S_n has recurrence of order O_C(sqrt(X/(1+E0))+1), with range of log a_n' of size O_C(1+E0). A common fixed scaling of the a_n' only scales the recurrence values and changes no logarithmic range. Thus no substantially stronger recurrence-order lower bound can follow solely from factorial archimedean growth and a given log-erasure range: this construction has matching order up to fixed constants. The a_n' are positive rational numbers and are NOT claimed to be integer divisors; the whole genuine prime-square-owner arithmetic is absent in this sharpness model. This explicitly delineates why the previous lower bound, despite being stronger for actual consecutive rows, cannot itself exclude arbitrary owner coverage.


## 5. Robustness against approximate cofactor-recurrence models

The same rank obstruction excludes uniformly accurate approximate recurrences. Suppose a comparison sequence \(\widetilde Q_n\) of real numbers satisfies \(|\widetilde Q_n-Q_n|\le \frac12|Q_n|\) at every row of the block. After scaling its sparse Hankel by the ORIGINAL diagonal absolute factors, every diagonal has absolute value at least 1/2. The original off-diagonal bound \(2e^{o(1)}\sum_{j\ge1}e^{-3j^2}\) is less than 1/8 for large X by the geometric majorant 2e^(−3)/(1−e^(−3))<1/8. The perturbed off-diagonal sum is therefore less than (3/2)(1/8)=3/16<1/2. Strict diagonal dominance survives. Consequently no comparison sequence with this uniform relative accuracy can obey a real homogeneous recurrence of any of the forbidden orders of §2. Equivalently the obstruction is robust to substantial, fixed relative entrywise perturbation of the sparse Hankel itself.

More generally, for nonzero comparison values with \(\max_n|\log|\widetilde Q_n/Q_n||\le H_*\), no sign matching required, repeat the magnitude argument with E'=E+2H_*; the total log correction range increases by at most 2H_*. For k≍X and E+H_*=o(X), every such comparison recurrence order is Ω(sqrt(X/(1+E+H_*))). This uses the same explicit stride and floor as before with E' substituted. Thus even an approximate constant-coefficient recurrence that predicts actual cofactor magnitudes to within a prescribed multiplicative error requires growing rank. No existence of such a comparison sequence is assumed, and the rational-erasure sharpness model in §4 still limits what archimedean size information alone can prove.