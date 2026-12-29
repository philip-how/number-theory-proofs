# Unconditional exclusion of an eventual bounded-depth prime-cofactor factorial profile, at arbitrary owner heights

*AI-assisted partial result, 29 December 2026. No priority claim.* This extends the [height-restricted prime-cofactor obstruction](factorial-two-valuation-one-primes-reflection.md#unconditional-exclusion-of-an-eventual-prime-cofactor-shape) using a pointwise elementary quadratic-character obstruction at the actual output. No abc, ERH, or uniform owner-height bound is used. It does not exclude unrestricted singleton square owners with composite cofactors.

Fix a sign s=+1 or -1, write S_n=n!+s, and let sf denote the product of prime factors of odd valuation (unsigned).

**Theorem 1 (arbitrary heights).** For either sign, it is impossible that every sufficiently large n has the form

    n!+s = p_n^2 q_n,   p_n,q_n distinct primes.

More generally, fix an integer E>=2. Define the restricted profile to mean that every prime valuation of S_n is at most E, and sf(S_n) is either 1 or a prime. There are infinitely many rows outside this profile (for s=-1 even counting only odd rows). In fact, every sufficiently large odd input row in the profile produces an unbounded genuine output with at least two distinct odd-valuation prime factors, whose row index exceeds n sqrt(log n)/2.

**Theorem 2 (singleton input transfer and quantitative count).** Fix E>=2. Every sufficiently large odd input

    n!+s = p^e q,  p,q distinct primes,  2<=e<=E,

has an actual endpoint or reflection output v with a valuation-one prime r in {p,q}, with

    r >= (n!)^(1/(2E+1)),   v/r -> 1.

In particular sf(S_v) has at least two distinct prime factors. For any fixed e and any fixed epsilon>0 with epsilon<1/(2e), the lower bound improves to r >= (n!)^(1/(2e)-epsilon) for sufficiently large n (uniform in actual heights). If E is fixed, the number of positive rows v<=Y which are not of the displayed singleton prime-cofactor shape with even e is at least >>_E log Y/loglog Y, unconditionally. For s=-1 these counted outputs can all be chosen odd. The count uses a finite exact factorial-modulus determinant to control all possible colliding outputs, including high repeated-owner transfers. The exponent bound and transfer do not require e even; the output's having two odd prime factors does not itself preclude a profile p^e q with odd e. Thus in the quantitative counting and eventual-exclusion statements the allowed e are **even**. No assertion about a wholly arbitrary composite cofactor is inferred.

## 1. An elementary pointwise output obstruction

For n>=4, suppose

    S_n = q z²

for a prime q and positive integer z, with no assumption that z is coprime to q. Since every prime r<=n divides n! but not S_n, q>n and all such r are coprime to z. Modulo 8, z is odd and z²=1, so q=s mod 8. In particular D=s q is a signed squarefree fundamental discriminant, D=1 mod 8. At every odd prime r<=n,

    q z² = s mod r

forces (D/r)=1. At 2 the same quadratic character is +1 because D=1 mod 8. Thus the primitive quadratic Dirichlet character chi_D with conductor q is +1 at every positive integer <=n, by complete multiplicativity and factorization into primes <=n. Exactly (q-1)/2 residues modulo q have value +1, and the integers 1,...,n are distinct residues since n<q. Consequently

    q >= 2n+1.                                               (1)

This is a pointwise assertion, not a density estimate. More generally the elementary argument shows that sf(S_n) cannot be 1 or a single prime q<=2n if there is a valuation-one prime r<=2n: in the square case no valuation-one prime exists, and in the single-prime case any valuation-one prime must be that q. In particular an actual valuation-one prime r at a row v with v/r->1 forces sf(S_v) to contain at least two distinct primes, since r<2v+1 for all sufficiently large v.

## 2. Exact reflection/endpoint test

For odd n>=3, let r>2n+2 be an actual prime divisor of S_n and write S_n=r A, allowing repeated primes. Put

    W=((r-1)!+1)/r,  H_n=sum_{j=1}^n 1/j,
    v_R=r-1-n, v_E=r-1 (s=+1), or r-2 (s=-1),
    w=0 (s=+1), or 1 (s=-1).

All denominators in H_n are prime to r. By multiplication of the last n factors and n odd,

    (r-1)! = -v_R! n! (1-r H_n) mod r².

Substitute n!=-s+r A and W to get

    v_R! = (1-rW+rH_n)/(-s+rA)
         = -s+r(sW-sH_n-A) mod r².

Thus r is an actual ordinary prime divisor of S_(v_R), and has square depth there precisely when A=s(W-H_n) mod r. At the endpoint r also divides S_(v_E), and square depth means W=w mod r: immediate from Wilson for plus, and (r-2)!=1+r(1-W) mod r² for minus. Hence if both genuine companions have square depth,

    A = s(w-H_n) mod r.                                     (2)

Both outputs v_R and v_E satisfy v/r->1 whenever r/n->infinity; both are odd for the minus sign.

Write L_n=lcm(1,...,n), so log L_n=O(n) by the elementary Chebyshev estimate. Also H_n<=1+log n and H_n-w is nonzero. If r²|S_n, then r|A and (2) forces r|L_n(H_n-w). This is a nonzero integer of magnitude exp(O(n)). Thus a repeated input prime r with log r/n->infinity cannot have both companions square. One companion is exact-once.

If r is an actual simple input prime, sufficient for the same conclusion is

    L_n(A+1+H_n)<r.                                         (3)

Indeed (2) would then force exact rational equality A=s(w-H_n), by multiplying by L_n and using the size bound. This is impossible because H_n-w is nonintegral: in H_n the unique denominator with maximum 2-adic valuation is the largest power of two at most n, so the sum has exactly that strictly negative valuation (and subtraction of integer w changes nothing). These tests depend on genuine actual A=S_n/r, not on any formal congruence alone.

## 3. Bounded-depth inputs with at most one odd-valuation prime

Suppose S_n has every valuation at most E and sf(S_n) either 1 or prime. Put K=sqrt(log n) and consider repeated primes r>Kn. If any such prime has an exact-once companion, we are done. Otherwise each has both genuine square companions and section 2 forces r to divide L_n(H_n-w). Their distinct product thus divides the absolute value of that nonzero integer, so the logarithm of their full repeated prime-power product is O_E(n). All lower repeated primes contribute at most E sum_{r<=Kn}log r=O_E(K n) by Chebyshev. Consequently the full repeated part R of S_n has log R=O_E(K n)=o(log(n!)).

If the input has no simple prime, S_n=R, contradiction. The parity-kernel condition allows at most one simple prime q, so there must be exactly one. Then S_n=R q and log q=(1-o(1))log(n!), whereas log R=o(log(n!)). Thus (3) holds for q>Kn with A=R. An actual companion is exact-once. In either case its transfer prime r>Kn and output v=r+O(n), hence v>=Kn/2 and r<2v+1 for large n. Section 1 forces sf(S_v) to have at least two distinct prime factors, independently of the output's depths. This proves the per-input assertion. If the profile held eventually over all rows, choosing an odd input gives an unbounded output violating it. For minus both outputs are odd and eventual odd-row profile is also excluded; for plus the endpoint may be even, so no odd-only output assertion is made.

## 4. Factorial-scale transfer for singleton input

Suppose S_n=p^e q with distinct primes and 2<=e<=E. Put F=n! and alpha=1/(2E+1). If p>=F^alpha, then log p/n->infinity and repeated prime p transfers by section 2. Otherwise p^e<=F^(E alpha), so

    q=(F+s)/p^e >= (1+o(1))F^(1-E alpha),

and q/p^e >= (1+o(1))F^(1-2E alpha)=(1+o(1))F^alpha. Since alpha>0 is fixed, (3) holds with r=q and A=p^e. This transfers q. In both cases r>=F^alpha for large n, v=r+O(n), and section 1 gives at least two distinct odd-valuation primes in the actual output. For an individual fixed e replace alpha by 1/(2e)-epsilon: the same proof uses q/p^e >=(1+o(1))F^(2e epsilon) in the second branch (and q>=F^alpha). If e is even, the original singleton shape has sf=q, so the output is outside the entire even-e singleton family regardless of its repeated part. This proves the unconditional eventual exclusion even with unbounded p and q. No input height restriction beyond the true equality was used.

## 5. Unconditional quantitative count

Let B=B(Y)=max{n:n!+1<=Y}, so B~log Y/loglog Y. Fix E. Take all odd input rows n in [B/2,B]. There are (1/4+o(1))B of them. If at least B/8 inputs are outside the family S_n=p^e q with distinct primes and even 2<=e<=E, count those rows. Otherwise there are >>B actual transfers from singleton inputs in this dyad. Each output exceeds B for large B, because r>=((floor(B/2))!)^alpha, and output <=r<=S_n<=Y. All outputs are outside the even-e singleton family.

In fact the number of inputs transferred to any one output is O_E(1), by the exact factorial-modulus determinant (the finite criterion of [actual exponential-width corridors](factorial-actual-exponential-width-corridors.md), at ordinary depth). Here are all details of this constant-multiplicity special case.

Fix an output v receiving at least one input in this dyad. Every possible transfer prime r is in [P,P+H], where P=v+1 and H=B+1. From the preceding factorial-scale transfer, r>=((floor(B/2))!)^alpha and r-v<=B+1. Therefore for large B, log P >= (alpha/4) B log B, with H<=P. Partition [B/2,B] into O_E(1) integer subintervals [A,A+L] with L<=alpha B/16 (rounding endpoint conventions by 1 is harmless). Write M=A!, T=A+L<=B. In each subinterval log P-L log T-log 2 = Delta >= (alpha/8) B log B for sufficiently large B, and log M<=B log B. For each hit row choose one actual transfer prime r dividing its S_n, put x=r-P, a_n=S_n/r>0. Then

    (P+x) a_n = s mod M,       a_n <= M exp(-Delta).

Distinct hit rows in this short interval cannot use the same prime: such a prime divides (n+1)...n'-1 for n<n', whose positive logarithmic size is <L log T<log P.

Choose a fixed integer I>16/alpha, independent of B. Consider the matrix across these hit rows with columns

    1,x,...,x^I, a_n,x a_n,...,x^I a_n.

In any square minor on 2I+2 rows, replace the column x^i a_n (1<=i<=I) with x^(i-1)((P+x)a_n-s), an integral triangular determinant-one column operation. These I columns are multiples of M, so the minor determinant is divisible by M^I. On the other hand its absolute value is at most

    (2I+2)! (H+1)^[I(I+1)] (M exp(-Delta))^(I+1),

which is strictly below M^I for large B, because (I+1)Delta>log M+I(I+1)log(H+1)+log((2I+2)!). Hence all minors vanish. There is a nonzero real polynomial relation a(x) a_n + b(x)=0 with degrees of a,b<=I. If either polynomial is identically zero, positivity and distinct coordinates give <=I hit rows. Otherwise discard coordinates lying at distance strictly below 1 from any complex root of a or b; each root removes at most two integer coordinates, hence <=4I rows. At remaining coordinates factor both polynomials over C. Since |x-x'|<=H and both root distances >=1, each factor's ratio in absolute value is between (H+1)^(-1) and H+1. Thus the positive cofactors satisfy a_n/a_(n') <=(H+1)^(2I) in either order.

For the earliest and latest remaining rows n<=n', the genuine factorial ratio instead gives

    a_(n')/a_n = (n'!+s)/(n!+s) · r_n/r_(n')
              >= (A+1)^(n'-n)/4,

using n!>3, H<=P, and r_n,r_(n') in [P,P+H]. Consequently n'-n <= [2I log(H+1)+log4]/log(A+1)=O_E(1). Including the <=4I discarded coordinates proves O_E(1) hits in that subinterval, and summing the O_E(1) subintervals proves constant multiplicity per output. The argument is valid at ordinary depth, whether the transferred prime was simple or repeated at the input, and uses only actual integer cofactors.

There are >>B transferred inputs in the second branch, hence >>_E B distinct outputs, all outside the restricted even-e singleton family. Together with the first branch this gives the asserted >>_E log Y/loglog Y count unconditionally. The minus outputs are odd as noted.

## 6. Bounded total repeated multiplicity (any number of repeated primes)

A direct corollary broadens the quantitative result beyond a single repeated prime. Fix an integer M0>=1. For a positive S define its total repeated exponent mass

    E_rep(S)=sum_{l prime: v_l(S)>=2} v_l(S).

Then for either fixed sign, unconditionally

    #{n<=Y : E_rep(S_n)>M0 or sf(S_n) has >=2 prime factors}
          >>_(M0) log Y/loglog Y,

again counting only odd rows for minus. Thus the eventual profile of bounded total repeated exponent mass and parity kernel containing at most one prime is impossible. This includes the singleton profile but allows multiple repeated primes and arbitrary heights, as long as their total exponent mass remains bounded.

To verify, at an odd input in the complementary profile take alpha=1/(2M0+1) and F=n!. If any repeated prime r>=F^alpha, section 2 transfers it exactly once because log r/n->infinity. Otherwise the full repeated part R is <=F^(M0 alpha). Parity kernel at most one prime permits at most one valuation-one prime q. No such simple prime would imply S_n=R<=F^(M0 alpha), impossible for large n. With exactly one, q=S_n/R gives q/R >=(1+o(1))F^(1-2M0 alpha)=(1+o(1))F^alpha, so (3) holds with A=R and q transfers. In either case r>=F^alpha for large n and output v/r->1, and section 1 forces at least two odd-prime factors at output. Counting all odd inputs in [B/2,B], either already outside the profile or transferring, and using the identical depth-one determinant multiplicity argument of section 5 with this fixed alpha yields the stated count. No input or output height restriction was silently imposed.

## Scope and relation
The key new input is the elementary pointwise obstruction (1), which replaces abc or a height assumption on the output by a fixed quadratic character. The Wilson identities are those of the earlier reflection work, proved here to make applicability at repeated input primes explicit. The result only excludes eventual singleton prime-cofactor shapes (and an eventual bounded-depth profile of at most one odd prime), not arbitrary prime-square divisors in factorial values. Rows counted as outside profile can still have repeated primes and many simple factors; neither named fixed-shift squarefree question is resolved.
