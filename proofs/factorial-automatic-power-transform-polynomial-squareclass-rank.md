# Polynomial powerclass rank of automatic actual square-owner transforms

31 December 2026. AI-assisted research note checked by a separate AI reviewer. Direct intrinsic consequence of every actual owner in the smooth-summand range, strengthening the previous automatic family. It is not a count or exclusion of arbitrary owners.

Fix a nonzero integer c and C<9 sqrt(e)/4. For sufficiently large n, suppose n<p<=n^C is an actual prime-square owner of n!+c. As in [the smooth-summand transform family](factorial-smooth-summand-power-transform-family.md), use Balog's classical smooth-summand theorem to choose 0<d<p with
    A=p²−d², gcd(A,d)=1, P+(A)<=n^(1−delta)
for some fixed delta>0 depending only on C. Write F=n!/|c|, s=sign(c), q0=(F+s)/p². For every fixed
    0<kappa<min(delta,1/2)
take M=floor(n^kappa). The same elementary valuation proof permits every m<=M, because m v_l(A)=O(n^kappa logn)=o(n^delta) at every prime l|A. Thus F/A^m is integral and divisible by every prime <=n even after normalization by |c|. Define positive actual transforms
    M_m=(d^(2m)F/A^m+(-1)^m s)/p².
They are positive integers for large n, and M_m>=F p^(−2m)/(2p²)=F^(1−o(1)) uniformly in m (since m=o(n), p<=n^C).

**Theorem.** Taking all m<=M of the parity for which (-1)^m s=−1, the actual integers M_m have linearly independent squareclasses in positive rational squareclasses. Thus every actual p² owner in this range forces rank floor((M+O(1))/2) >> n^kappa, with no input assumption on its actual cofactor. This includes either sign of the fixed factorial shift. For either parity, any two transforms among the full previous range m<=n^(delta/2) already have distinct squareclasses.

## 1. Pairwise separation at the full earlier transform range

Suppose m<r of the same parity, r−m=2h, and M_m=D y², M_r=D z² for a common positive squarefree integer D and positive integers y,z. Exact cancellation of the common factorial term gives
    D (A^h z−d^(2h)y)(A^h z+d^(2h)y)
      = (-1)^m s (A^(2h)−d^(4h))/p².
The right side is a nonzero integer (A≠d² because p²≠2d²) of absolute size <=2p^(4h)/p²=F^(o(1)). The left side, if nonzero, has absolute magnitude at least D y>=sqrt(M_m)=F^(1/2−o(1)), since the first factor is a nonzero integer. Contradiction. This is stronger than the former adjacent-gcd separation and has no extra upper constraint on C.

## 2. Uniform square-root polynomial gap

We give the quantitative argument for arbitrary even subsets rather than just invoke a fixed-degree square-values theorem, because the subset size can grow polynomially. Let S be a nonempty subset of the selected parity, |S|=t=2k even, and U=sum_{m in S} m<=tM. Set a=d², b=A, so gcd(a,b)=1, and define
    P_S(T)=product_{m in S} (a^m T−b^m).
The leading coefficient a^U=d^(2U) is a positive square. Its roots (b/a)^m are distinct since a,b positive unequal. Consequently P_S is not a square in Q[T]. If product_{m in S} M_m is a rational square, then so is P_S(F), since
    P_S(F)=p^(2t) b^U product_{m in S} M_m
and U even (all m have the same parity, t even). P_S(F) is a positive integer, so a rational square value would have an integer square root.

Write u_m=−(b/a)^m and W=max(1,max|u_m|)<=p^(2M). Near z=0, choose the analytic square root
    G(z)=product_{m in S} (1+u_m z)^(1/2)=sum_{j>=0} c_j z^j,
    G(0)=1.
On the circle |z|=1/(2W) every factor has modulus <=sqrt(3/2), so |G(z)|<= (3/2)^(t/2). Cauchy's estimate gives |c_j| <= (3/2)^(t/2)(2W)^j. The finite binomial expansions also show that the denominator of c_j divides 4^j a^(M j): each summand is a product of binomial(1/2,j_m) u_m^j_m with sum j_m=j; the binomial denominator divides 4^j_m (standard central-binomial formula), and the aggregate denominator from u_m divides a^(sum m j_m), which divides a^(M j). These common denominator bounds do not grow with the number of summands.

Define the rational polynomial
    R_S(T)=d^U sum_{j=0}^k c_j T^(k−j).
A common denominator is L=4^k a^(M k). Its log, and all logarithmic coefficient bounds here, are O_C(Mt log n + t) uniformly, i.e. o(log F) since t<=M and M²=o(n). More explicitly the coefficient heights after multiplying by L are bounded by L d^U (3/2)^(t/2)(2W)^k, whose logarithm is of that order.

For F>=4W, the positive real sqrt P_S(F)=d^U F^k G(1/F), since all underlying factors are positive for F enormous. The power-series tail gives
    |sqrt P_S(F)−R_S(F)|
       <= 2 d^U (3/2)^(t/2)(2W)^(k+1)/F
       = F^(−1+o(1)).
The bounds are uniform over every even subset; thus eventually this is <1/L. If sqrt P_S(F) is an integer, comparison with the rational R_S(F) having denominator dividing L forces equality.

But P_S(T)−R_S(T)^2 is a nonzero rational polynomial since P_S has simple distinct roots. Multiply by L², obtaining a nonzero integral polynomial with coefficients of magnitude exp(O_C(Mt log n+t+log t))=F^o(1): for P_S use coefficient sum at most d^(2U) product(1+|u_m|)<=d^(2U)(1+W)^t, and for R_S use the preceding coefficient bound times O(t) terms per coefficient. Cauchy's elementary complex-root bound (leading coefficient nonzero integer of magnitude >=1) bounds every real root in absolute value by 1+max coefficient magnitude=F^o(1). It cannot vanish at the actual F. Thus no nonempty even subset gives a square.

For an odd subset, each M_m≡−1/p² modulo 3 because F/A^m is divisible by 3 and p>n>3. Its product is a unit nonsquare modulo 3, excluding a rational square (equivalently integer square). Together these prove full independence of every selected transform. No distribution, prime factors of the M_m beyond arithmetic congruences, or special profile of the original cofactor was assumed.

This theorem is stronger intrinsic structure but is compatible with an isolated actual owner: integers of these enormous heights have enough possible exterior prime coordinates for the demonstrated rank. A further argument linking their squareclasses or prime supports to those of the original shifted factorial is necessary to exclude the starting p.
