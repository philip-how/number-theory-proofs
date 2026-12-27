# No proper perfect powers in the primitive prime-rank limb for any dyadic seed

*AI-assisted research proof, 27 December 2026. No priority claim.* Let P be a power of 2 (including 1) and r any odd prime. Then

    L=(2^(Pr)+1)/(2^P+1)=Phi_(2Pr)(2)

is not a proper integer power. The case P=1 is a classical theorem. This complements the [earlier elementary all-base result for P≥r](dyadic-alternating-repunit-perfect-power-exclusion.md); the following uniform certificate treats every P>=2 together, not merely a fixed finite menu of colors. The conclusion rules out a sole repeated native factor when all prime factors are native, or a common divisor >1 of every factor depth. It does NOT rule out a mixed-support square owner and does not settle squarefree infinitude.

## 1. Rank-prime exception and power exponents

Write F=2^P+1. Reducing the alternating geometric sum L modulo F gives L≡r (mod F), so gcd(L,F)=gcd(r,F). If r|F then r is odd and LTE gives v_r(L)=v_r(2^(Pr)+1)−v_r(2^P+1)=v_r(r)=1, ruling out any proper power. We may therefore assume gcd(L,F)=1.

Suppose L=y^q with y>1 and q prime (take a prime divisor of a putative power exponent). The square case q=2 is excluded by W. Ljunggren, Norsk Mat. Tidsskr. 25 (1943), 17–20, Theorem 1, original text https://msleziak.com/temp/Ljunggren.pdf. This theorem covers all integer bases |x|>1 for the geometric sum (x^r−1)/(x−1), with only the two positive-base exceptions. Apply x=−2^P and r odd >2. Thus q is odd.

For P=1, Le Mao-hua, The Diophantine Equation 2^m+1=3y^n, Journal of Jishou University 22(2) (2001), 1–4, https://zkxb.jsu.edu.cn/EN/article/downloadArticleFile.do?attachType=PDF&id=1295, is the classical claim excluding all m>2,n>1,y>1. Independent corroboration is Bugeaud–Mignotte–Siksek, A multi-Frey approach to some multi-parameter families of Diophantine equations, Canad. J. Math. (2008), https://doi.org/10.4153/CJM-2008-024-9, theorem 1.1, Table 8: taking its prime parameter 3, u=1, r=m>2, y=1 and x>1 gives no solution. For q=2 the signed Ljunggren result suffices. Thus we handle P=1 by a classical result, not a new claim.

Assume P>=2. The exact identity F y^q=2^(Pr)+1 implies

  L≡1 (mod 2^P),  L≡1−2^P (mod 2^(P+1)).

Since taking an odd power is an automorphism of the finite 2-group of units modulo 2^P, y≡1 (mod 2^P). The same congruence or odd-power LTE gives v_2(y−1)=P. Hence y>=F. Also L<2^(P(r−1)), so q<r−1, in particular r>q. This already rules out odd q when r=3.

Bennett, Rational approximation to algebraic numbers of small height: the Diophantine equation |ax^n−by^n|=1, J. Reine Angew. Math. 535 (2001), 1–49, Theorem 1.1, https://personal.math.ubc.ca/~bennett/B-Crelle2.pdf, gives uniqueness of a positive integer solution for each pair of positive coefficients and exponent n>=3. Thus r≠1 mod q: otherwise r=1+qk (k>=1), and both (X,Y)=(1,1) and (2^(Pk),y) solve |2^P X^q−F Y^q|=1. Also r≠0 mod q since r>q prime.

## 2. Uniform bound q<1536

Use the explicit rational two-logarithm estimate of Bugeaud, Math. Proc. Cambridge Philos. Soc. 127 (1999), 373–381, Theorem 2, reproduced with full hypotheses as Theorem BU on p. 261 of Bugeaud–Mignotte–Roy, Pacific J. Math. 193 (2000), https://msp.org/pjm/2000/193-2/pjm-v193-n2-p01-s.pdf. For clarity its relevant bound is:

  v_p(alpha_1^b1−alpha_2^b2)
  <= [36.1 g/(E^3(log p)^4)] log A1 log A2
      max{log b' + log(E log p)+0.4, 6 E log p, 5}^2

where b'=b1/log A2+b2/log A1, g is least positive with both rational p-adic unit powers congruent to 1 mod p, E<=v_p(alpha_1^g−1) with E>1/(p−1), log Ai bounds max(log numerator, log denominator, E log p), the rationals are multiplicatively independent, and for p=2 one also requires v_2(alpha_2−1)>=2.

Apply p=2, alpha_1=y, alpha_2=1/F, b1=q, b2=1, g=1 and E=P. Both rationals are 2-adic units with v_2(alpha_i−1)=P, and multiplicative independence follows from gcd(y,F)=1 and y,F>1. Since log y>=log F>P log2, take log A1=log y, log A2=log F. The form equals 2^(Pr)/F and has valuation Pr, while Pr> q log y/log2. Therefore

 q < [36.1 log F/(P^3(log2)^3)] M^2,
 M <= max{6Plog2, 0.4+log(q+1)}.

Here log b'+log(Plog2)<=log(q+1) by log y,log F>=Plog2, and 6Plog2>5.

For P>=2 and log2>0.69, the bound log F/(P log2) <=1+2^(−P)/(P log2) <=163/138 holds. If the first branch gives M, then

 q < (1299.6)*(163/138)=176529/115<1536.

If the second branch gives M, its quadratic coefficient is at most

 (36.1)*(163/138)/(4*(0.69)^2)=7355375/328509<23.

For q>=1536 the ratio 23(log(q+1)+0.4)^2/q is strictly decreasing: differentiating gives the sign of 2q/(q+1)−log(q+1)−0.4, negative in this range. At q=1536 it is <23*(7.5+0.4)^2/1536<1, since sum_(k=0)^12 (7.5)^k/k! =559014132443/322961408>1537. This rules out q>=1536 in the second branch as well. Consequently q is one of the 241 odd primes <=1535. (The BU theorem also gives a 53.8/4 alternative with smaller bounds for high P; the broader bound used here already suffices.)

## 3. Exact finite pair sieve, simultaneous in every power of 2 P>=2

The [standalone exact checker](../checks/fermat-dyadic-prime-rank-perfect-power.py) contains a list of 241 exponent primes q, and a short list of test primes p for each. All p are independently checked prime, q|ord_p(2)=d, d's prime factors are <=q, and d is computed by a full multiplicative cycle of 2 rather than assumed. Since r>q prime, gcd(r,d)=1.

Fix one such p,d. For P=2^s with s>=1, its residue P0 mod d belongs to the finite cycle-with-transient obtained by x=2 mod d and repeatedly x←2x mod d until first repetition. This list represents ALL s>=1, not just a range of actual seed sizes. For each P0 in that list let X=2^P0 mod p. Its multiplicative order is D=d/g, g=gcd(P0,d), with q|D because q is odd and d is divisible by q. Hence X≠−1 mod p, and in particular X+1 is invertible.

Enumerate z over all qth powers mod p, INCLUDING 0 (if p divides a putative y). The rational-value equation implies

  2^(Pr) ≡ z(X+1)−1 mod p.

If the right side does not belong to the cyclic subgroup <2>, reject. Otherwise the exact log table gives the unique e mod d such that 2^e is that residue. Necessarily e≡P0 r mod d. This requires g|e. On dividing by g, the congruence gives unique

  r0 ≡ (e/g)*(P0/g)^(-1) mod D.

Because gcd(r,d)=1, gcd(r0,D)=1. Since q|D the pair (P mod q,r mod q) therefore belongs to the finite set of pairs (P0 mod q,r0 mod q) obtained this way, with r0 mod q neither 0 nor 1 by Section 1. This is a necessary condition, and the code allows a superset if any lifts are not represented by prime r. There is no assumption that the actual color P0 is the same residue modulo different d: we only intersect the common pair of residues modulo q, which every true solution must satisfy simultaneously for every test prime.

The exact verifier generates the qth power set directly from pow(z,q,p) for every integer 0<=z<p, generates the complete 2-log table by successive multiplication, independently tests d's prime support and verifies all intermediate intersection sizes. It uses only standard Python integer arithmetic, gcd and isqrt. No SymPy, numerical approximation, probabilistic primality or external files are needed. It verifies 241 exponent primes, 666 test moduli total, largest p=88469, at most six tests per q, and every final pair intersection empty. Therefore there is no odd prime q in the uniform range, proving the theorem.

## 4. Consequence for actual native owners

For any dyadic color C=2P and prime rank r>3 not dividing the Fermat seed F, all prime factors of L=Phi_(Cr)(2) are native. If there is any square owner (of even or odd positive depth), then L must have at least two distinct prime factors: one sole prime of depth >=2 would make L a proper perfect power. Hence the all-color simultaneous native splitting theorem applies to the full support, with no mixed-support assumption to check and no parity restriction on the depth of the original square owner. More strongly the gcd of the full depth vector is exactly one. This includes an isolated W square owner with its (possibly ordinary) cofactor factors, but does not exclude it. The fixed-shift squarefree problem remains open.

## 5. Composite odd lengths: an eventual consequence for each fixed seed

Fix dyadic P and F=2^P+1. For odd n>1 let L_n=(2^(Pn)+1)/F and r be the largest prime factor of n. If r does not divide F, every prime p dividing L_r is unramified at rank 2r and has ord_p(2^P)=2r; thus p>=2r+1>r and p does not divide n. LTE gives v_p(L_n)=v_p(L_r)+v_p(n/r)=v_p(L_r). Since the exact depth vector of L_r has gcd one by the theorem, L_n cannot be a proper power.

In fact, for each fixed P, all sufficiently large odd n give L_n that is not a proper power. Only lengths with all prime factors at most R, the largest prime factor of F, remain. In such unbounded lengths there is a prime s<=R whose exponent a=v_s(n) grows. Consider A_a=Phi_(2s^a)(2^P)=Phi_(2s)(X), X=(2^P)^(s^(a−1)). The only possible rank prime is s, and it occurs to exact depth one iff s divides F, by cyclotomic reduction and LTE. Strip that factor, writing B_a=A_a/d where d=s if s divides F and d=1 otherwise. Every prime p dividing B_a has ord_p(2^P)=2s^a by distinct primitive root reduction, so p>=2s^a+1>R at high levels. Its valuation in the original L_n is exactly its depth in B_a: it divides the row at s^a but not earlier rank factors, and LTE adds v_p(n/s^a)=0; dividing out F also leaves it unchanged for sufficiently high a (no such p divides F).

For fixed s>=5, the rational polynomial Phi_(2s)(X)/d has at least four distinct simple roots. Schinzel and Tijdeman, Acta Arith. 31 (1976), 199–204, [Corollary 2](https://matwbn.icm.edu.pl/ksiazki/aa/aa31/aa3129.pdf), gives effective finiteness of all integer perfect-power values at exponents >=2. Thus B_a has gcd of prime depths one eventually. For s=3, their Corollary 1 applies to the quadratic for exponents >=3; squares are excluded when d=1 by (X−1)^2<X^2−X+1<X^2, and when d=3 by B_a≡3 mod8 for X>=8 a power of two. Taking a maximum over the finite set of primes s<=R proves the assertion, since if every exponent a stays below its corresponding threshold then n stays bounded. This does not exclude mixed-support repeated factors or assert squarefree infinitude.
