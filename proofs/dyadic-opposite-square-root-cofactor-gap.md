# Exact joint opposite-square-root cofactor gap by elementary Pell descent

This rules out the unique nearest cofactor resonance at arbitrary opposite square-root divisors of homogeneous dyadic rows. It concerns actual integer factors on both signs simultaneously, no primality, size, native-depth or assumed distribution of Wieferich primes. It does not exclude isolated repeated factors.

## 1. The impossible exact resonance

Let n≥1 and let positive integers x,y>1 satisfy x²|2^n+1, y²|2^n−1. Put A=(2^n+1)/x² and B=(2^n−1)/y². Then
    A−B ≠ 2.                                                    (1)
Indeed n is necessarily large enough for both nontrivial divisors, and x,y,A,B are odd positive integers. If A=B+2, the exact Pell-type equation is
    (B+2)x²−B y²=2.                                             (2)
For every positive integer solution x,y, y≥x, with equality only x=y=1, by B(y²−x²)=2(x²−1). Also y/x<sqrt((B+2)/B). Define inverse Vieta/Pell step
    x'=(B+1)x−By,       y'=(B+1)y−(B+2)x.
It preserves (2), either by expanding or by multiplying sqrt(B+2)x+sqrt B y by the inverse of the norm-one unit
    u=B+1+sqrt(B(B+2)).
Since x'>[(B+1)−sqrt(B(B+2))]x>0 and x'≤x, strictly when x>1, it is a positive integer descent. Replace y' by |y'| if needed; y' cannot vanish because (B+2)x'²>2. The descent terminates at x=y=1.

For any positive solution write w=sqrt(B+2)x+sqrt B y. Its conjugate in the sign of sqrt B is 2/w, because (2). Before the absolute-value operation the inverse step gives w'=w/u; reflection y'→−y' sends w' to 2/w'. The terminal value w0=sqrt(B+2)+sqrt B has w0²=2u. Inducting backwards, all integer solutions therefore satisfy
    w²=2 u^j for an odd integer j.
(Each inverse step or reflection changes the exponent by ±2 or sign.) Since x,y>0, w²>2, so j>0; j=1 occurs only at x=y=1 by linear recovery from w and 2/w. In particular any nontrivial original pair has odd j≥3.

For our original relation, (B+2)x²+B y²=2^(n+1), and therefore
    2^n = (w²+(2/w)²)/4 = (u^j+u^(−j))/2 = T_j(B+1),           (3)
where T_j is the Chebyshev polynomial defined by T_0=1, T_1=X, T_(j+1)=2X T_j−T_(j−1). For odd j, the polynomial is odd and T_j(X)/X is an integer polynomial congruent to 1 modulo 2, by the recurrence modulo 2. At X=B+1≥2, T_j(X)/X>1 for odd j≥3 (write X=(u+u^−1)/2 with u>1 and compare u^j+u^−j with u+u^−1). Hence (3) has an odd integer factor greater than one, contradictory to a power of two. This proves (1).

The descent and Chebyshev obstruction are both elementary; no general Pell solvability assumption or external effectiveness is required. The exclusion works for all square divisors, not just prime squares, and for unequal even owner depths by absorbing extra powers into x or y.

## 2. All-height common-modulus/cofactor gap and root separation

Define M=gcd(x²−1,y²−1). This positive integer is divisible by 8. The exact actual identities give
    A x²−B y²=2,
    M | (A−B−2).
By (1) the latter integer is nonzero. Therefore
    M≤|A−B−2|,      |A−B|≥M−2.                                (4)
In particular max(A,B)≥M−2+min(A,B). This is a joint actual cofactor-height restriction: large shared divisors of the two square-root predecessors x²−1 and y²−1 cannot coexist with both true cofactors small. There is no restriction on the factorization or heights of these predecessors or the true cofactors.

Also A−B = [B(y²−x²)+2]/x², whence by (4)
    |(y/x)²−1| ≥ (M−2−2/x²)/B.                                (5)
When y≤2x this implies |x−y| ≥ x(M−3)/(3B); when y>2x their separation is already greater than x. Thus comparable actual opposite square-root parts cannot agree too closely whenever their predecessor modulus is large relative to the true cofactor. In particular if p,q of respective sides are primitive prime rank owners, take x=p^a,y=q^b at any available square depths, so their entire common gcd(p^(2a)−1,q^(2b)−1) enters (4)–(5) exactly, with no discarded large factors.

A simple rational-residue extension: if m divides (x−a) and (y−a) (or x≡±a,y≡±a mod m, with signs independent), then m|a²(A−B)−2. This integer cannot vanish: |a|≥2 is impossible because a² does not divide 2; |a|=1 by (1); a=0 immediate. Hence m≤|a²(A−B)−2|≤a²|A−B|+2. The same conclusion holds from bx≡±a, by≡±a mod m with integer coprime a,b and |a|>1, after replacing 2 by 2b², since then a² cannot divide 2b². No assertion is made for all reciprocal profiles a=±1,b>1.

## 3. Both signs at a prime rank, exact residue gap and root-product bound

Let r≥5 be an odd prime. Suppose x²|2^r+1 and y²|2^r−1, with x,y>1 supported only on actual primitive prime factors of those rows. All these primes are ≡1 mod2r: the plus primitive order is 2r, and the minus order r and p odd also imply 2r|p−1. Thus x,y≡1 mod2r, and M≥8r. Consequently
    |A−B|≥8r−2.                                                (6)
Indeed Fermat gives A≡3 mod2r, B≡1 mod2r (the odd numerators are 2^r±1≡3,1), while odd squares give A≡1 mod8, B≡7 mod8. Thus
    A=3+2r k,  B=1+2r l,       k,l≥0, rk≡rl≡3 mod4.
The equality k=l would be (1), so their nonnegative indices differ by at least four. Let v=1 if r≡3 mod4, and v=3 if r≡1 mod4; k,l≥v and at least one ≥v+4. Minimize AB over these congruences and the inequality k≠l:
    AB ≥ (3+2r(v+4))(1+2rv) or (3+2rv)(1+2r(v+4)),
hence conservatively AB≥4r² v(v+4). Since (xy)²=(2^(2r)−1)/(AB), we obtain
    xy < 2^r/(2 r sqrt(v(v+4)))
       = 2^r/(sqrt(20) r) for r≡3 mod4,
         2^r/(sqrt(84) r) for r≡1 mod4.                        (7)
This rules out simultaneous attainment of the smallest possible cofactors and gives a completely explicit joint near-maximal-height restriction. Unlike single-owner height bounds it forces a loss on at least one side. General (4) is stronger whenever the actual roots share a much larger predecessor modulus (e.g. both p−1,q−1 divisible by highly repeated r-powers or a large common factor). The statement also applies to any selected products of actual primitive factors, provided they are nontrivial square-root divisors of their respective rows; no assumption on the remaining factors.

The elementary mechanism does not distinguish an arbitrary squareowner from a squarefree row in isolation, and does not assert that either fixed shift has infinitely many squarefree values. It excludes one exact cofactor resonance at every height and propagates any shared arithmetic modulus to a compulsory opposite-side cofactor difference.
