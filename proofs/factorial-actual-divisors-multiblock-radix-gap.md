# Signed multiblock restrictions for actual factorial divisors

*AI-assisted research note, 1 January 2027; no priority claim. The degree and all block coefficients may move. These elementary arguments exclude the specified short-block profiles of actual divisors of n!+c, including square cofactors, not unrestricted fixed-shift squarefree infinitude.*

## Part I. Factorial radix B=m!

### Theorem

Fix nonzero integer c and η∈(0,1/2). Let n≥m→∞, k=floor(n/m)≥1, r=n−km, 0≤r<m, B=m!, and R=n!/(B^k r!), the positive integer multinomial coefficient. Suppose M=P(B)>0 for an arbitrary nonconstant P∈Z[T] of ANY degree d≥1 with positive leading coefficient a. Put H=max(2,|c|,||P||∞), allowing all polynomial coefficients and d to move. There are no actual integer square divisors t²>|c| with
    n!+c=t² M
for all sufficiently large m (depending only on c,η), provided
    log R +(k+1)log(2H) ≤ (1/2−η) log B.                   (1)
In particular the stronger, fully explicit condition replaces log R by n log(k+1), since R≤(k+1)^n. This includes arbitrary actual exterior prime-square owners t=p>n.

### Proof

Define integral pseudoremainders S_j(T) of degree <d by S_0=1 and, writing b_j=[T^(d−1)]S_j,
    S_(j+1)=a T S_j−b_j P.
Leading degree-d coefficients cancel. At each coefficient at most two contributions occur, each bounded by H||S_j||∞, so
    ||S_j||∞≤(2H)^j,     S_j≡(aT)^j mod P in Z[T].
No inverses, primitivity or gcd restriction.

Let ρ=R r!, so n!=ρ B^k. Since actual M=P(B)|n!+c, the two low-degree integer marker polynomials
    G_1(T)=ρ S_k(T)+c a^k,
    G_2(T)= R S_(k+1)(T)+c a^(k+1) (B/r!)
have G_i(B)≡0 mod M. The first follows from multiplication by a^k. For the second,
    G_2(B)≡a^(k+1)[R B^(k+1)+c B/r!]
          =a^(k+1)(B/r!)(n!+c)≡0 mod M,
and B/r! is integer because r<m.

Choose G_1 if r!≤sqrt B, otherwise G_2. In either case the coefficient norm is ≤(1+|c|) R(2H)^(k+1) sqrt B, including its constant coefficient. Indeed both ρ≤R sqrt B in the first and B/r!<sqrt B in the second; R≥1. Condition (1) makes this O_c(B^(1−η)), uniformly in d. Also (1) implies H≤B^(1/4), since k+1≥2. Thus
    M=P(B)≥B^d−H(B^d−1)/(B−1)≥(3/4)B^d
for large m, while the selected marker of degree <d satisfies
    |G_i(B)|≤O_c(B^(1−η))(B^d−1)/(B−1)=o(B^d).
These strict inequalities and divisibility force G_i(B)=0. Every integer coefficient has magnitude <B/2 for large m. Successively reducing the equation mod B shows the constant coefficient is zero, then dividing by B and repeating proves G_i=0 as an integer polynomial.

The pseudoremainder congruence then shows P divides in Q[T] the respective binomial
    J_1(T)=ρ T^k+c,      J_2(T)=R T^(k+1)+c B/r!.
Both needed binomials are irreducible over Q. For J_1, k=1 is immediate. If k≥2, choose a prime q∈(n/2,n] by Bertrand; q>m since n≥2m, hence q> |c| for large m, v_q(R)=1 and q∤c,B,r!. All roots of J_1 have q-adic valuation −1/k, as follows directly by taking the kth power. If a monic rational proper factor has degree j with 0<j<k, its rational constant term is (up to sign) a product of j such nonzero roots, with q-adic valuation −j/k not integral: contradiction. Similarly J_2 roots have q-adic valuation −1/(k+1), proving irreducibility when k≥2. For k=1 the second marker is chosen only if r!>sqrt(m!), which implies r>m/3 for sufficiently large m by Stirling. Then m<n<2m and n>4m/3. PNT gives q∈(m,4m/3)⊂(n/2,n] for large m, again q>m, v_q(R)=1, q∤c,B/r!, so the exact same valuation proof establishes irreducibility of J_2. This uses only prime existence in a fixed relative interval. All signs of c allowed.

By nonconstant P and irreducibility, P is a positive rational scalar times the whole J_i. If g_i is the positive integer content of J_i, its primitive part J_i/g_i has integral coefficients with gcd one. A rational scalar multiplying this primitive polynomial to an integral polynomial must be integer by Bézout on its coefficients; positivity of leading terms makes it ≥1. For i=1, g_1=gcd(ρ,|c|)≤|c|. For i=2, g_2=gcd(R, |c|B/r!)≤|c|B/r!. Evaluating at B, both primitive whole-binomial alternatives imply
    M=P(B) ≥ (n!+c)/|c|,
because J_1(B)=n!+c and J_2(B)=(B/r!)(n!+c), which are both positive. The actual equality then implies t²≤|c|, contradiction.

### Consequences and scope

- For fixed k and any η>0, any polynomial coefficient height log(2H)≤(1/[2(k+1)]−ε) log(m!) (with fixed ε>0 and suitable smaller margin η) is excluded for every sufficiently large m and uniformly in r<m, since log R≤n log(k+1)=O_k(m)=o(log B). The polynomial may have arbitrary degree, so this is a genuinely many-block restriction, not a fixed-support torus or a binary near-square condition.
- For fixed coefficients bounded by any constant, k≤κ log m/loglog m with fixed κ<1/2 satisfies (1) for some fixed η>0. More generally growing dense signed coefficient heights allowed up to ((1/2−η)log(m!)−n log(k+1))/(k+1) minus log2. All factorial-radix blocks may be arbitrarily dense within this height.
- In particular if an actual cofactor M is represented in ordinary base m! with ALL digits (including its leading digit) below this bound, then no actual p>n square divisor exists. No assumption that an arbitrary cofactor has this digit gap for any m. The exact multinomial version may be stronger than the entropy upper bound in (1).
- This is distinct from fixed-degree/torsion moving families, since d is unbounded and coefficient signs arbitrary. Also distinct from effective abc radical deficit: the latter independently excludes very high actual owners pointwise under the named theorem, including some of these cofactor heights, but this proof is direct elementary without that dependency.
- Unlike dyadic multi-block analogues, arbitrary signed c and content of P are handled uniformly: the valuation-one prime q from the actual factorial ratio R makes the relevant binomial irreducible regardless of fixed c's prime exponents. The only exceptions from tiny square divisors t²≤|c| are outside the exterior owner problem.
- No claim of arbitrary fixed-shift squarefree infinitude.



## Part II. Sharper uniform and anchor-adaptive tradeoff

Same actual cofactor n!+c=t²P(B), t²>|c|, B=m!, n=km+r, k≥1, 0≤r<m, R=n!/(B^k r!), moving nonconstant integer P with positive leading coefficient, H=max(2,|c|,||P||∞), fixed c≠0.

Write L=log B, s=log R, x=log(r!), h=(k+1)log(2H). For any fixed η∈(0,1/2), the sharper sufficient exclusion condition is
    s+2h ≤ (1−2η)L.                                      (3)
As before the term s may be bounded by n log(k+1). This doubles the admissible multinomial entropy weight relative to Part I, whose condition was s+h≤(1/2−η)L. It includes the previous condition because s≥0.

Proof: keep the exact same pseudoremainders S_j, ||S_j||∞≤(2H)^j, and the two marker polynomials
    G_1= R r! S_k+c a^k,
    G_2= R S_(k+1)+c a^(k+1) B/r!.
The actual divisibility at B is unchanged. Instead of the product bound R (2H)^(k+1) sqrt B for both, use
    ||G_1||∞ ≤ (1+|c|) R r! (2H)^k
    ||G_2||∞ ≤ (1+|c|) max(R,B/r!) (2H)^(k+1).
Indeed each polynomial coefficient is a sum, not a product of the R and B/r! terms. Under (3), s<L and H≤B^(1/4). If x≤(L−s)/2 select G_1: its norm logarithm ≤s+x+h+O_c(1)≤(L+s)/2+h+O_c(1). Otherwise choose G_2: its norm logarithm ≤max(s,L−x)+h+O_c(1)≤(L+s)/2+h+O_c(1), since s≤L and L−x<(L+s)/2. By (3) this is ≤(1−η)L+O_c(1). Hence the same comparison with P(B)≥(3/4)B^d and small coefficient uniqueness gives the selected G_i=0 identically.

The earlier irreducibility and positive primitive scalar argument applies unchanged for k≥2, since any q∈(n/2,n] has q>m and v_q(R)=1. For k=1, G_1's associated binomial is linear. If G_2 is selected, s=log binom(n,m)≤n log2=O(m)=o(L), so x>(L−s)/2≥(1/2−o(1))L. This implies r>m/3 for large m, and the fixed relative prime interval used in Part I gives q>m and q>n/2. The second binomial is irreducible there as well. Thus in all cases actual P(B)≥(n!+c)/|c|, contradiction.

### Exact anchor-adaptive alternatives

Even beyond (3), one can select either marker directly if for fixed η>0, H=o(B) and the corresponding condition holds:
  (i) s+x+k log(2H) ≤ (1−η)L;
  (ii) max(s,L−x)+(k+1)log(2H) ≤ (1−η)L,
where for (ii) with k=1 require additionally some prime q∈(m,n] (e.g. n≥(1+δ)m fixed δ>0). These give coefficient norms O_c(B^(1−η)) and ensure P(B)≥(3/4)B^d for large m. The previous irreducibility arguments hold. The explicit H=o(B) can be omitted here since each inequality already implies log(2H)≤(1−η)L/k or /(k+1), hence H=o(B). For k=1 and (i) no prime interval needed. Under condition (3) the special extra clause for k=1, (ii) is automatic by our choice of marker.

### Consequence

Fixed bounded H now permits k≤κ log m/loglog m for any κ<1 (not just κ<1/2), uniformly in r<m, since n log(k+1)≤(κ+o(1))L and h=o(L). Arbitrarily growing degree unchanged, and explicit moving coefficient tradeoff (3) is stronger by a factor of two in the entropy term. Still a pointwise exclusion of a genuine actual factorial-radix-gap profile only, with no assumption or proof that arbitrary cofactor admits this representation.


## Part III. Arbitrary factorial-supported radix, proper divisors and small multiples

### General criterion

Fix nonzero integer c and η∈(0,1). Let n→∞, B≥2 with B→∞, k≥1, B^k|n!, and set R=n!/B^k. Let M|n!+c be an actual positive divisor, N=n!+c>0, and t≥1 integer. Suppose P∈Z[T] is nonconstant of arbitrary moving degree d, positive leading coefficient a, with H=max(2,|c|,||P||∞), satisfying
    P(B)=tM,     N/M>t|c|.
Then such a representation is impossible for all sufficiently large B, uniformly in all moving parameters, if
    log R+k log(2H)+log t ≤ (1−η) log B.                 (1)
In particular t=1 includes every proper divisor M with complement >|c|, hence the actual square cofactor when exterior p² divides N, or the owner square itself M=p² whenever the residual complement N/p²>|c|.

Proof: use integral pseudoremainders S_j of degree<d, congruent to (aT)^j mod P, coefficient norm ≤(2H)^j as in Part I, and the single marker polynomial G(T)=R S_k(T)+c a^k. Since M|P(B), M|N=R B^k+c, one has M|G(B). The norm is ≤(1+|c|)R(2H)^k. From (1), H=o(B), so P(B)≥(3/4)B^d for large B by leading dominance. Hence |G(B)|/M ≤ O_c(t R(2H)^k/(B−1))=O_c(B^(−η))<1. It follows G(B)=0 and because integer coefficients all have magnitude <B, successively reducing and dividing by B gives G=0 identically. Thus P divides J(T)=R T^k+c in Q[T].

For k=1 J is linear. For k≥2 a prime q∈(n/2,n] by Bertrand has v_q(n!)=1. Since B^k|n!, q∤B, hence v_q(R)=1, and q∤c for all large n. Every root of J has q-adic valuation −1/k, so a proper monic rational factor of degree j would have constant-term valuation −j/k not integral; J is irreducible. Thus P is a rational scalar times all of J, necessarily a positive integer multiple of its primitive part by integrality/content. That content is gcd(R,|c|)≤|c|. Evaluating at B yields tM=P(B)≥N/|c|, contradicting N/M>t|c|. No other coprimality assumption.

The proofs of the original m!-radix theorem and sharper marker tradeoff likewise only use actual complement N/M>|c| rather than its being a square. The same t≥1 extension there requires N/M>t|c| and adding log t to the chosen marker exponent: in the sharp uniform condition use s+2h+2 log t≤(1−2η)L; in either anchor-adaptive criterion add log t to its left side. Divisibility modulo M and final polynomial identity argument are as just above.

### Maximal kth-power divisor radix

A canonical example is B_k=∏_{q≤n} q^floor(v_q(n!)/k), so n!=B_k^k R_k with R_k kth-power-free. For 2≤k<sqrt n the exact residual bound
    log R_k ≤ Σ_{j=1}^{k−1} θ(n/j)
follows by splitting q≤n/k and q>n/k. For the former residual exponent≤k−1, contribution≤(k−1)θ(n/k). For the latter q>sqrt n, v_q(n!)=floor(n/q)≤k−1; expand as sum of indicators over j=1..k−1 and each contribution is θ(n/j)−θ(n/k), giving cancellation of the first budget. Hence uniformly in k≤O(log n/loglog n),
    log R_k ≤ n H_(k−1)+o(n)=n log k+O(n),
using the classical PNT uniform error θ(x)=x+O(x exp(−c₀ sqrt(log x))) over x≥n/k. Here H_(k−1) is the usual harmonic number, not the coefficient height H above. Then log B_k=(log(n!)−log R_k)/k=(1+o(1)) n log n/k uniformly in this range. For fixed H and t=1, any k≤κ log n/loglog n with fixed κ<1 satisfies (1) for a suitable fixed η>0, by dividing the inequality by log B_k. B_k→∞ and no factorial-remainder branch exists. Explicit (1) also allows moving large H and positive multiplier t, budgeted together with the actual residual R_k.

This is an exact actual proper-divisor profile exclusion, not an assertion that arbitrary actual M has a short signed expansion in any of these radices. In particular unrestricted singleton square-free infinitude remains open.


## Part IV. Variable margin and second-order maximal-power radix scale

Its single-marker proof does not require fixed positive η: it suffices along a sequence B→∞ that
    log B − log R − k log(2H) − log t → +∞,
with the same actual N=n!+c, B^k|n!, R=n!/B^k, P(B)=tM, M|N, N/M>t|c|. Indeed H/B→0 since k≥1, R,t≥1, and the exact marker comparison |G(B)|/M=O_c(tR(2H)^k/(B−1)) tends to zero; coefficients <B and irreducibility/content arguments unchanged. Similarly the uniform two-marker bound in Part II can use (L−s)/2−h−log t→∞ provided k=1 second-selection still has s=o(L), as it does, and s≤L. No implicit fixed error constants depend on polynomial degree.

For maximal B_k=∏q^floor(v_q(n!)/k), fixed H,t, the exact residual θ bound of Part III now reaches the critical scale including its second-order correction. For each fixed ε>0 set
    k = floor(log n / (loglog n − logloglog n + γ + ε)),
γ Euler's constant.
Then k→∞, k≤O(logn/loglogn), and
    log k = loglog n − logloglog n + o(1).
The bound from Part III is
    log R_k ≤ n H_(k−1)+o(n)
            = n(loglog n−logloglog n+γ+o(1)).
Since log B_k=(log(n!)−log R_k)/k, Stirling and log R_k=O(n loglogn) yield
    log B_k ≥ n(loglog n−logloglog n+γ+ε)−o(n).
Here replacing log(n!)/k by n log n/k costs O(n/k)=o(n), and log R_k/k=O(n loglogn/k)=o(n); the integer floor in k only increases n log n/k. Therefore log B_k−log R_k≥(ε−o(1))n. Fixed H,t contribute O(k)=o(n), so the variable-margin exclusion holds. More generally the same argument permits log(2H)·k+log t≤(ε−δ)n for any fixed 0<δ<ε. This is a sharpened exact parameter scope for the actual proper-divisor digit-gap profile only, not a fixed-shift squarefree infinitude theorem.
