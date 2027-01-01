# Wronskian bounds for Bernoulli, Euler and Genocchi zeros modulo primes

*AI-assisted research note, 1 January 2027. Independently checked algebraic arguments; no priority claim. These finite-field multiplicity results do not settle fixed-shift squarefree infinitude.*

## Part I. Consecutive Bernoulli zeros

**Theorem.** Let p≥5 be prime. Suppose h≥1 consecutive positive even Bernoulli numbers vanish modulo p, ending at even index n≤p−3:
 B_n≡B_(n−2)≡...≡B_(n−2h+2)≡0 mod p.
Then
                         2h²+4h ≤ n.                       (1)
In particular every consecutive zero run in the even Bernoulli indices 2,4,...,p−3 has length at most floor(sqrt((p−1)/2)−1). Indeed (1) gives 2(h+1)²≤n+2≤p−1.

### 1. Bernoulli polynomial multiple roots at three points

Use the standard generating polynomial definitions, with B_1=−1/2. For m≤p−3, all B_m are p-integral by induction from the Bernoulli recursion
 B_m=−1/(m+1) Σ_(j=0)^(m−1) binom(m+1,j) B_j
since m+1<p; thus all Bernoulli polynomial coefficients are p-integral. Recall the elementary identities
 B_n'(x)=n B_(n−1)(x),
 B_n(x+1)−B_n(x)=n x^(n−1),
 B_n(1−x)=(−1)^n B_n(x),
 B_j(1/2)=(2^(1−j)−1) B_j.
All can be derived directly from t e^(xt)/(e^t−1); denominators here p-units at the degrees under discussion. Also B_j=0 for odd j>1.

Since B_2=1/6 is nonzero modulo p, the smallest even index in the assumed run is at least 4. Therefore n−2h+1≥3, so **all** Bernoulli numbers at indices n,n−1,...,n−2h+1 vanish modulo p (even ones by the run, odd ones identically). For F(x)=B_n(x) viewed in F_p[x], the coefficient/derivative identity implies ord_(x=0)F≥2h. The reflection identity gives ord_(x=1)F≥2h. The half-value identity plus all the same derivative vanishings gives ord_(x=1/2)F≥2h. Denominator factorials of derivatives through degree n are p-units, so this is genuine polynomial multiplicity.

### 2. A finite-dimensional space of shifted Bernoulli polynomials

Set T=h (we retain T in the calculation). Consider the subspace V⊂F_p[x] spanned by
 F(x), x^(n−1), (x+1)^(n−1), ...,(x+T−1)^(n−1).
It contains every F(x+j) for 0≤j≤T by the difference equation
 F(x+j+1)−F(x+j)=n(x+j)^(n−1).
The T shifted monomials of degree n−1 are independent and have a row-echelon basis of successive degrees n−1,n−2,...,n−T. Indeed their coefficient matrix for those T top-degree columns has entries binom(n−1,k) j^k, k=0,...,T−1, j=0,...,T−1; all binomial factors are nonzero mod p, and the Vandermonde determinant in distinct j is nonzero. Since F is monic degree n, V has dimension T+1 and a basis P_0,...,P_T of distinct degrees n,n−1,...,n−T.

Let W(x)=det(P_i^(j)(x))_(0≤i,j≤T) be its Wronskian. It is nonzero in F_p[x] and
 deg W=(T+1)(n−T).                                         (2)
Indeed its leading coefficient is the product of leading coefficients times determinant of falling factorials of the distinct degrees n,n−1,...,n−T, which is their Vandermonde (falling factorials monic in the degree variable) up to sign. All degrees lie in [0,p), so this determinant is nonzero. Degree is sum of degrees minus 0+1+...+T=(T+1)n−T(T+1), proving (2).

We will use the elementary valuation bound for W at any point a∈F_p. Choose a basis of V row-echelon in Taylor coefficients at a; the vanishing orders m_0<...<m_T are distinct nonnegative integers, so m_i≥i. Under change of basis W is multiplied by a nonzero scalar. Each j-th derivative lowers order by at most j, hence
 ord_a W ≥ Σ_i m_i − T(T+1)/2.                            (3)
This does not require equality of derivative orders; cancellation can only increase order. If V contains one nonzero polynomial of order at least 2h, then m_T≥2h, so (3) gives ord_a W≥2h−T. If it contains two independent polynomials of order at least 2h, one of them of order at least n−1, then m_(T−1)≥2h,m_T≥n−1, and
 ord_a W ≥ (0+...+(T−2))+2h+(n−1)−T(T+1)/2
          =n+2h−2T.                                      (4)
For T=1 the empty sum is zero and the same formula holds. These assertions about the last echelon orders follow by the dimension of subspaces of V vanishing to a specified order, even if the two original polynomials have equal orders.

### 3. Distinct points with large orders; degree comparison

For each j=0,...,T−1 consider the integer point a=−j. The polynomials F(x+j) and (x+j)^(n−1) both lie in V; they are independent (degrees n and n−1), the former has order at least 2h, and the latter order n−1≥2h (n≥2h+2 from the smallest irregular index bound). Thus (4) gives order at least n+2h−2T at each of these T integer points.

At each of the two additional integer points 1 and −T, F(x) or F(x+T) gives one polynomial of order≥2h, hence W order≥2h−T. At the T+1 midpoint points a=1/2−j, j=0,...,T, F(x+j) likewise has order≥2h, hence W order≥2h−T. All T+(T+3)=2T+3 points are distinct in F_p: the integer range is [−T,1], midpoint range [1/2−T,1/2]. Any doubled midpoint–integer difference is a nonzero odd integer of absolute value at most 2T+1<p; and within each range the span is <p. Here T=h≤(n−2)/2≤(p−5)/2 ensures the required strict bound.

Nonzero W must have degree at least the sum of its orders at these distinct points. Hence by (2),
 T(n+2h−2T)+(T+3)(2h−T) ≤ (T+1)(n−T).
Substitute T=h to obtain
 h n + h² +3h ≤ h n + n − h² − h,
equivalently 2h²+4h≤n, proving (1).

### 4. Scope and immediate gap form

Any consecutive interval of positive even indices entirely within [2,p−3] of length h satisfying 2h²+4h>p−3 contains a Bernoulli number nonzero modulo p. The stronger localized form (1) uses the actual last index rather than p−3. This applies to all primes p≥5; no regularity assumption or distribution estimate. It is a structural run-length upper bound, not a bound on the total index of irregularity.

The proof's three sources of forced Wronskian multiplicities are (i) the Bernoulli difference equation providing an (n−1)-fold vanishing monomial at each interior integer translation, (ii) multiple roots at 0 and 1 of the Bernoulli polynomial, and (iii) the half-argument identity providing the additional midpoint roots. Every used root/multiplicity, degree and characteristic restriction has been explicit. In particular the statement is independent of any unverified search-indexed claim about consecutive Bernoulli zeros.


## Part II. General multiplicity bounds and Euler/Genocchi zero runs

### Common Wronskian lemma

Let f(X) be monic of degree m<p over a field of characteristic p, and 0≤T≤m. Its T+1 shifts f(X+j), 0≤j≤T, span a space V with a basis of distinct degrees m,m−1,...,m−T. Indeed the matrix of the top T+1 coefficients is triangular (after subtracting the lower terms of f) to the Vandermonde evaluation matrix of polynomials in j of degrees 0,...,T with leading coefficients binom(m,k), all nonzero mod p. The Wronskian W of a basis of V is nonzero and degree (T+1)(m−T). Its leading coefficient is the product of basis leading coefficients and Vandermonde of the distinct degrees, nonzero because m<p.

At an algebraic point x, a nonzero polynomial in V vanishing to order at least u gives ord_x W≥u−T. Two independent polynomials vanishing to orders at least u,v give ord_x W≥u+v−2T+1. To see this, use a basis adapted to the filtration by vanishing order; the distinct pivot orders are integers and the sum of all orders minus T(T+1)/2 is a lower bound for the determinant's vanishing. With one prescribed vector the other T pivot orders sum at least 0+...+(T−1); with two, the other T−1 sum at least 0+...+(T−2). These bounds remain valid if a right side is negative. Two independent vectors at the same x give at least the sum of the separate lower bounds plus 1. This needs no assumption that x rational.

### 1. All roots of Bernoulli polynomials

For odd p and 2≤m≤p−2, all Bernoulli polynomials B_m(X) have p-integral coefficients. Their shift identity B_m(X+1)−B_m(X)=m X^(m−1) shows that V contains the T powers (X+j)^(m−1), j=0,...,T−1. A root a∈F_pbar of B_m of multiplicity L gives T+1 translated roots a−j of order L. The first family of points (−j) is internally distinct; so is the second. At overlap, the power polynomial and Bernoulli shift are independent because their degrees differ. Therefore
  (T+1)(m−T) ≥ T(m−1−T)+(T+1)(L−T).
Thus m≥(T+1)(L−T) for every T≤m. Taking T=floor((L−1)/2) gives
  floor((L+1)^2/4) ≤ m,
and in particular L ≤ sqrt(4m+1)−1. All roots, even those not rational over F_p, satisfy this. This is separate from the stronger consecutive-even Bernoulli zero run theorem 2h²+4h≤n obtained by the additional roots at 0,1,1/2.

### 2. All roots of Euler polynomials

Let E_m(X) be monic Euler polynomials, defined by generating 2 exp(Xt)/(exp(t)+1); coefficients have denominators powers of 2. For 2≤m<p, identity E_m(X+1)+E_m(X)=2 X^m shows that the same shift space contains T powers (X+j)^m. No translate of E_m is a scalar multiple of a pure m-th power: otherwise monicity would give E_m(X)=(X+b)^m, and comparing the coefficient of X^(m−1) in the sum identity forces b=−1/2. Then the coefficient of X^(m−2) is binom(m,2)/2 nonzero mod p, contradiction. Hence at any overlap the Euler shift and the power polynomial are independent, including equal degrees.

For a root a∈F_pbar of multiplicity L we get the inequality
  (T+1)(m−T) ≥ T(m−T)+(T+1)(L−T),
or m≥(T+1)L−T². Maximizing integer T near L/2 (T≤m) proves
  floor((L+2)^2/4)−1 ≤ m.
This is a stronger all-root multiplicity restriction than the Bernoulli one in the same degree.

In particular define secant Euler numbers e_i by 2/(exp(t)+exp(−t))=Σ e_i t^i/i!, so e_i=2^i E_i(1/2). The odd e_i vanish. If h consecutive even e_i vanish modulo p ending at even n<p, with indices starting at least 2, the derivative identity E_n^(j)(X)=(n)_j E_(n−j)(X) gives a root of multiplicity at least 2h at x=1/2. (If the run starts at 2 it is impossible as e_2=−1.) Therefore
  h²+2h ≤ n.
No p-adic or analytic assumptions.

### 3. Genocchi runs, exploiting two endpoint roots

Define G_n(X)=n E_(n−1)(X), so G_n=G_n(0)=2(1−2^n)B_n, G_n(X+1)+G_n(X)=2n X^(n−1). For h consecutive even Genocchi numbers vanishing mod p with final n even, 2≤n≤p−2, first index cannot be 2 (G_2=−1); thus n−2h+1≥3. All odd G_i for i≥3 vanish. The Appell derivative identity gives multiplicity ≥2h at X=0. The shift sum identity and n−1≥2h give the same multiplicity at 1. Work with degree m=n−1 monic polynomial G_n(X)/n=E_(n−1)(X), n−1≥3. Its T+1 shifts span V as above, containing T pure powers of degree n−1. At x=−j for j=0,...,T−1 choose the power and G_n(X+j); the two are independent by the nonpure-power argument. The order is ≥(n−1)+2h−2T+1=n+2h−2T. At x=1 and x=−T there is one shift vanishing to order≥2h, so W order≥2h−T. All T+2 points distinct mod p. Thus
  (T+1)(n−1−T) ≥ T(n+2h−2T)+2(2h−T).
Rearrange n≥2hT−T²+4h+1; choose T=h (≤n−1):
  h²+4h+1 ≤ n.
This applies whether Genocchi zeros come from Bernoulli zeros or 2^i−1. It does not strengthen the original Bernoulli consecutive-run bound where both apply.

### 4. Global multiplicity tail and additive collision bound
For either family put m=deg f, f=B_m or E_m, with the preceding p-integrality and m<p assumptions. Fix 0≤T≤m−1; let L_a be the multiplicity of each distinct root a in F_pbar and put w_a=max(L_a−T,0), taking w_0=w_1=0 if not roots. Set S_T=Σ_a w_a and w_*=min(w_0,w_1). For every point x count the translated high-root vectors f(X+j) for 0≤j≤T such that w_(x+j)>0. Let P_x=1 if x=−j for 0≤j≤T−1, and zero otherwise. At a point with P_x=1, if both f(X+j) and f(X+j+1) are counted, omit the one with smaller weight w_0 or w_1. Write r_x for the number of retained high-root vectors.

The T+1 shifts are a basis, as shown above; the power at −j is a nonzero multiple of their difference (Bernoulli) or sum (Euler) at indices j and j+1. Hence after the specified deletion the retained vectors and the power at every point are independent. For R independent vectors with assigned orders u_i, the same filtration argument gives ord_x W≥Σ_i(u_i−T)+binom(R,2): the remaining T+1−R pivots have distinct orders at least 0,...,T−R. Here all counted weights are nonnegative. The power's degree M is m−1 for Bernoulli and m for Euler. Sum over all points in the algebraic closure. Each root a contributes T+1 translates of weight w_a, and the only omitted contribution is T w_*. Thus
   (T+1) S_T − T w_* + Σ_x binom(r_x+P_x,2) ≤ m (Bernoulli),
   (T+1) S_T − T w_* + Σ_x binom(r_x+P_x,2) ≤ m−T (Euler).
These are exact global constraints on the high-multiplicity root pattern and additive collisions. In particular, away from the two exceptional points 0,1, the number R_L of distinct roots of multiplicity at least L lies below m/[(T+1)(L−T)] (Bernoulli) or (m−T)/[(T+1)(L−T)] (Euler). Taking T=floor((L−1)/2) gives R_L≤m/floor((L+1)^2/4) for either family. Unlike the trivial degree bound m/L, it is quadratic in the multiplicity threshold. If both 0 and 1 are high roots, every power point retains at least one high shift so the collision sum is at least T.

Taking roots 0,1,1/2 of multiplicity 2h for consecutive Bernoulli zeros (T=h and 2T+1<p) yields S_T≥3h, w_*=h or more generally (T+1)S_T−T w_*≥(2T+3)(2h−T), with collision sum≥T. Hence n≥2h²+4h, exactly recovering the Bernoulli run theorem in Part I from the global pattern inequality. For Genocchi zeros, normalized G_n(X)/n=E_(n−1)(X) has roots 0,1 of mult 2h; taking T=h gives n−1−h≥(T+2)(2h−T)+T =h²+3h, hence n≥h²+4h+1 as above.
