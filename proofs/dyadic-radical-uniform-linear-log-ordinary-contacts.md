# Radical-height uniform ordinary square contacts, with logarithmic witnesses for power shifts

This is a refinement of [Uniform polylogarithmic ordinary square-contact bounds](dyadic-uniform-polylog-ordinary-square-recurrence.md) and [Near-logarithmic roughness of the true fixed-shift coset obstruction](dyadic-near-logarithmic-coset-obstruction.md). Its analytic inputs are exactly the named Ogarko arXiv:2612.36233v2 Proposition 7.1 and Dedekind ERH used in the first note (including the single-base-2 Hooley residual-index tail). It is not an independent proof of those inputs, nor an assertion that a fixed shift has infinitely many wholly squarefree rows.

For nonzero integer b let R=rad(|b|), P=1+log R, v=v₂(|b|), with rad(1)=1. Ordinary means 2^(p−1)≠1 mod p². There are absolute constants C,c>0 such that for every b and every X≥C P² there are at least cX/log X distinct ordinary primes p∤2b in [X/11−O(1),X] which have b∈<2> modulo p. Thus the least ordinary contact prime is O(P²), independently of the multiplicities of the odd prime factors of b. In particular an actual positive exponent n≤v+O(P⁴) gives p²|2^n−b; for every fixed exact depth k≥2 there is an exponent n≤v+O_k(P^(2k+2)) giving valuation exactly k. (The displayed v is a harmless upper allowance; one may choose a positive representative modulo the actual p-adic order without first removing powers of 2.)

For high-power shifts this improves to a linear logarithmic prime bound:

* If b=2^v t², t positive odd, then the minus family 2^n−b admits the same uniform block count for all X≥C P.
* For b=2^v t^h, t positive odd, with h divisible by any of 6, 8, 20, or 28, the same linear-logarithmic block bound holds for a common bank of ordinary primes p, each active for **both** b and −b. The constants here are absolute, since only the four displayed fixed divisor exponents are used.
* For these linear cases the first square-contact exponent may be chosen O(P²), and the first exact-depth-k contact exponent O_k(P^(k+1)), or with the extra v allowance if desired. The same prime can be used for any chosen exact depth and, in the both-sign cases, for either sign (the required exponent can differ).

These bounds are also uniform over a finite or infinite family of targets whose odd prime supports have finite union: replace R by the product of the primes in that union and impose one common eligible power divisor exponent from the above list. The same ordinary primes then give all targets their contacts, at individually determined exponents. No simultaneous equality of exponents is claimed.

## 1. Remove prime multiplicities from the field height

Follow the polynomial-height theorem, whose fixed finite local test for odd signed target b₀ uses a positive primitive root d of |b₀| and the bounded-degree Galois field
  L_d = Q(ζ_(2M), 2^(1/M), d^(1/M)).
Here M is an absolute fixed integer chosen from the cutoff and depth caps, independent of b. The Chebotarev/Haar mass of this finite test and the fixed Ogarko and residual-tail losses are unchanged. Write d=z^M d_* with d_* positive M-power-free. Then L_d=L_(d_*) exactly, since the chosen positive real M-th roots differ by the rational integer z. In particular
  d_*≤rad(d)^(M−1)≤R^(M−1).
The same elementary primitive-element discriminant estimate in the earlier note consequently gives log|D_(L_d)|≪_M 1+log R, and the same bound holds for its intermediate/compositum fields. Although d_* need not be primitive, the field equality is exact and the original primitive-d density calculation remains applicable. All splitting comparisons agree at p∤2b because the removed factors are actual M-th powers modulo p. The extra omitted primes dividing b, whether or not they ramify in the chosen field, cost at most O(log R) in the compact weighted estimate.

The fixed compact smooth minorant G≤Ogarko's profile and the bounded-degree ERH explicit formula therefore give a finite-test sum δ X∫G+O(√X P), exactly as in the earlier note but with log R in place of log |b|. The absolute margin, Ogarko asymptotic and base-2 residual cutoff are target-independent. Take X≥C P² and C sufficiently large, absorb O(log R), and retain a positive constant times X across the compact profile. Division by the maximum weight per prime gives the claimed ordinary block count. Unit odd core cases have the same (or larger) fixed tame density as before. Multiplication by 2^v does not change membership in <2> modulo an odd prime, so handle the even core without any cost in field degree or height.

At any ordinary tame contact prime p, ord_(p^j)(2)=d_p p^(j−1). Tame membership therefore lifts to all prime-power depths. The recurring square-contact progression has a positive representative ≤d_p p<p², and an exact depth k has a representative ≤d_p p^k<p^(k+1) because exactly one of p lifts to the next depth must be avoided. This directly proves the first-exponent versions without a v allowance if one works with the actual target b mod p^j. The weaker v+ bounds in the statement also follow from lifting the odd core first.

## 2. A target-independent bank for sufficiently powered shifts

Write i_p=(p−1)/ord_p(2) and D_p=ord_p(2). Under the same ERH single-base-2 residual-tail estimate, the limiting finite-primary density calculations in the near-logarithmic note are actual density statements for the following fixed banks:
  U_h^-={p odd : i_p divides h}, and
  U_h^±={p odd : i_p divides h, D_p even}.
To see the passage explicitly, take the finite Boolean splitting approximation there with cutoff Y containing all prime divisors of fixed h. Failure of the actual index condition on a finite-test prime requires some prime ℓ>Y dividing i_p. Its limsup relative density tends to zero with Y by the named Hooley ERH theorem. Thus both upper and lower densities equal the previously absolutely convergent finite-primary limits. No shift-dependent field is involved.

Write h=2^E u, u odd, and A=∏_{ℓ prime}(1−1/[ℓ(ℓ−1)]). In the notation and explicitly checked algebraic degree computation of that note, these densities are
  δ_h^-=(1−1/f_(E+1)) C(u),
  δ_h^±=D_E C(u),
  f₀=1, f₁=2, f₂=8, f_e=2^(2e−2) (e≥3),
  D₀=1/2, D₁=5/8, D_E=17/24−1/(3·4^E) (E≥2),
  C(u)=2A ∏_{ℓ^w||u,ℓ odd}(1+(1−ℓ^(−2w))/(ℓ²−ℓ−1)).
The relevant specializations are
  δ_2^-=7A/4,
  δ_6^±=53A/36,
  δ_8^±=45A/32,
  δ_20^±=5489A/3800,
  δ_28^±=22627A/16072.
All strictly exceed 0.5254231, the upper bound for Ogarko's normalized compact Wieferich weight R_O/I (use R_O here to distinguish that constant from rad(|b|)). For an exact rational certificate, A>3739/10000: the finite product through primes≤10000 multiplied by (1−1/10000) is a lower bound, since Σ_{m>10000}1/[m(m−1)]=1/10000. Exact check:
~~~text
a=b=1
for q in primes_up_to(10000):
    a *= q*(q-1)-1
    b *= q*(q-1)
assert 9999*a > 3739*b
for u,v in [(7,4),(53,36),(45,32),(5489,3800),(22627,16072)]:
    assert 3739*u*10_000_000 > 5254231*v*10000
~~~
The smallest lower margin among the displayed banks is the eighth-power branch, 0.525796875−0.5254231>0.0003737. These choices are sufficient, not a classification of all possible exponents.

Let F be Ogarko's profile, supported on [12/11,12], with integral I and maximum 4/5. For each of these fixed banks U, its established natural density δ implies
  Σ_(p∈U) F(p/Z)log p = (δ I+o(1))Z
by partial summation and PNT. This qualitative asymptotic is for a fixed c-independent set. Subtract Ogarko's Wieferich inequality to obtain a constant times Z positive weight of ordinary members of U in each profile window, for all sufficiently large Z. Since there are only five fixed banks, the minimum positive constant and threshold are absolute.

For any p in U_h^-, every t^h with p∤t lies in <2> modulo p: the cyclic quotient F_p^×/<2> has order i_p|h. Multiplication by powers of 2 preserves this. For U_h^±, D_p even means −1∈<2>, so both signs lie in <2>. The same bank works when the target exponent is any multiple of eligible h. Remove p dividing any prime-support product R: the lost weight is at most (4/5)log R. For Z≥C(1+log R) this is less than half the fixed margin; surviving weighted mass remains ≫Z and dividing by (4/5)log(12Z) gives ≫Z/log Z ordinary contact primes. Take Z=floor(X/12) and enlarge C. This proves the linear-logarithmic results and their common-support form. Unit targets are allowed.

## 3. Sharp order of the logarithmic height dependence

This linear dependence cannot uniformly be improved to o(log R) for these powered-shift classes. Let R_Y be the product of all odd primes≤Y and b_Y=R_Y^h for any one eligible fixed even h. Then every odd prime p≤Y divides b_Y and cannot be a contact prime at all, ordinary or otherwise, since 2^n is invertible mod p. By the prime number theorem log rad(b_Y)=log R_Y=(1+o(1))Y. Thus any uniform upper bound for the least odd contact prime must be at least (1−o(1))log rad(b_Y) along this family. The statement is about least prime height, not the least exponent height.

No assertion here controls private square owners in rows not divisible by a given finite bank or proves infinitely many wholly squarefree values.

For clarity, the stronger first-exponent conclusions in §1 hold directly as n=O(P⁴) and n=O_k(P^(2k+2)), without any v allowance, for positive exponent n and signed nonzero integer row. In the unit-core minus case b=2^v the one representative n=v gives zero and is discarded; adding one square-contact period keeps the stated order of size. If positive row value 2^n−b>0 for b>0 is required, choose a sufficiently late representative, giving n≤max(1,ceil(log₂ b)+1)+O(P⁴) in the general square-contact theorem (and analogous period bounds for exact depths and linear cases). The prime bounds and infinite recurrence never need this distinction.

## 4. Uniform positive density of nonsquarefree rows from a whole bounded-index block

A single witness p only gives a bad-row density of order p^{-2}. The whole ordinary contact bank improves this by a factor comparable to p/log p, with no independence assumption. In the general radical-height theorem one may retain the absolute bounded-index cap of the previous uniform theorem §5: the same fixed finite caps and removal of all untested residual primes imply i_p divides the fixed absolute product B₀. The powered-shift banks have i_p dividing the fixed eligible exponent h, so the same absolute bounded-index property holds across the five cases. Let J be a common absolute bound for these indices.

Fix an actual b and exact depth k≥2. Use one of the theorem's blocks of primes, denoted B_X⊂[X/12,X] for sufficiently large X, with |B_X|≫X/log X and d_p=(p−1)/i_p between c_J X and X. The natural density of exponent rows n with v_p(2^n−b)=k is
  a_p=(1−1/p)/(d_p p^(k−1))≥c X^(−k).
This follows from the unique contact progression modulo d_p p^(k−1) and exclusion of exactly one of its p next lifts. In particular S=Σ_{p∈B_X}a_p≫X^(1−k)/log X.

Let m_p=d_p p^(k−1) be the contact modulus (exact-depth rows are a subset of its congruence). For distinct p,q, intersection density is at most gcd(m_p,m_q)/(m_p m_q), regardless of compatibility, by CRT. Both m_p,m_q≫_J X^k. If p∤d_q and q∤d_p, then gcd(m_p,m_q)=gcd(d_p,d_q)≤gcd(p−1,q−1). Over all integers 1≤r,s≤X one has Σ gcd(r,s)≤Σ_{d≤X}d floor(X/d)^2=O(X² log X), using gcd(r,s)≤Σ_{d|r,d|s}d. Thus all non-cross pairs contribute O_J(X^(2−2k)log X) to intersection densities.

For cross pairs take p<q. Then q∤d_p and p|d_q implies q−1=tp with integer t≤12 (enlarge this fixed bound to cover rounding), while v_p(d_q)=1 for X large since p²>X. Moreover gcd(d_p,d_q)≤gcd(p−1,tp)=gcd(p−1,t)≤12. Hence gcd(m_p,m_q)≤12p=O(X). There are O(X) such pairs because each p admits only a bounded number of q=tp+1. Their total intersection density is O_J(X^(2−2k)). Consequently the total pairwise error is O_J(X^(2−2k)log X)=o(S), uniformly in b and for every fixed k≥2.

All these sets of exponent rows are periodic for fixed finite B_X; natural densities exist. The elementary Bonferroni bound gives density at least S/2≫X^(1−k)/log X of rows having an actual p∈B_X at exact depth k. In fact the density of rows with two or more such owners is o(S), and the density with exactly one is (1+o(1))S as X→∞ (the asymptotic error is uniform relative to S for fixed k). A zero row, if any, is irrelevant to density and not counted as exact depth.

Choosing X comparable to P² in the general theorem, or to P for powered classes (enlarge the absolute threshold to ensure all estimates), we obtain a lower natural density of positive exponent rows possessing an ordinary exact-depth-k prime of at least
  c_k/[P^(2k−2) log(2P)] in general,
  c_k/[P^(k−1) log(2P)] in the powered classes,
where P=1+log rad(|b|). In particular k=2 gives upper natural density of wholly squarefree rows ≤1−c/[P² log(2P)] generally or ≤1−c/[P log(2P)] in the powered cases. Signed rows are positive eventually for fixed b if necessary. This is stronger than the single-prime density bounds and concerns frequency of non-squarefree rows only, not existence or density of squarefree rows. All analytic inputs remain exactly those of the radical-height block theorem.
