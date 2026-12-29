# Uniform inverse sieve and growing low-factor profiles on genuine prime ranks

AI-assisted proof, 29 December 2026. We extend the [prime-rank logistic profile theorem](https://github.com/philip-how/number-theory-proofs/blob/6f4d698221324110199cb5fc5eea229924b69e58/proofs/fermat-actual-prime-rank-logistic-profile-exclusion.md) in two directions: a simple Riccati identity removes its finite Hankel-minor hypothesis; a uniform p-adic interval preimage argument then handles arbitrary bounded low tuples and genuinely growing tuples. The base rows are actual variable prime ranks, not multiplied exponents. The theorem still does not bound an unrestricted singleton square owner.

## 1. Statement

Fix a dyadic P≥1, B=2^P, C=2P. Let p≥5 be an auxiliary prime with p∤B+1, δ=ord_p B, h=v_p(B^(p−1)−1)≥1, L=log_p B of exact valuation h. Consider actual prime ranks Q≡1 mod δ with Q>max(B+1,p). Every prime of
  M_Q=(B^Q+1)/(B+1)=∏ r_i^{e_i}
is genuinely native, ord_{r_i}2=CQ, so r_i=1+CQt_i with positive integer t_i. For a level m call the factor low if v_p(t_i)<m; all other factors are deep. We seek to exclude the entire actual low bank having at most K distinct factors, positive multiplicity sum≤E<p, and every index t_i≤T. No constraints are imposed on the number, indices or multiplicities of deep factors.

**Fixed parameters.** Suppose J=2K+1≤p−2. For 0<θ<1 put m(Q)=ceil(θ log_p Q). On a relative-density-one set of primes Q≡1 mod δ the above profile is impossible with T=Q^A whenever
  AK<θ,       A(K−1)<θ/J.                                  (1)
There is **no Hankel-minor test** for the auxiliary p or B. If h<p−1 and 2h<p, J can be replaced in the second inequality by D=min(J,max(K,2h)). For K=1 the second inequality is vacuous and we recover the prior near-quadratic height cutoff. The earlier specialized two-factor and quadratic-sector refinements remain stronger where applicable.

**Growing parameters.** Fix 0<γ<θ<1. Let K=K(X) be an integer tending to infinity with K²=o(log X). For each sufficiently large dyad X<Q≤2X choose any auxiliary prime p with 2K<p<4K+2, possible by Bertrand, with p∤B+1 (automatically for large K); let δ=ord_p B, E=p−1, and
  m=floor(θ log X/log p),     T=ceil(exp(γ log X/K²)).
Then a proportion 1−o(1) of the actual primes Q≡1 mod δ in that dyad have no feasible low bank with ≤K distinct factors, total mass≤p−1, all indices≤T. The same holds with cutoff m(Q)=ceil(θ log_p Q), since its low bank contains that at m. This is a truly growing profile, with e.g. K=(log X)^a for any fixed 0<a<1/2 and T=exp(γ(log X)^(1−2a)+o((log X)^(1−2a))). The auxiliary p is allowed to be ordinary; no distributional hypothesis about Wieferich primes is needed. In a singleton repeated row of depth e≤K, the mass bound automatically permits all K low factors (including the owner, if low), since p>2K. It does not prove that every row has a low owner.

## 2. Exact analytic inversion and unconditional Riccati separation

On the fixed tame branch Q≡1 modδ the honest analytic interpolation is
  Y(Q)=B exp((Q−1)L),  M(Q)=(1+Y(Q))/(B+1).
It lies in 1+p^h Z_p on every p-adic integer, and equals the actual row at the stated integer ranks. On any fixed unit branch Q=q₀+p z, 1≤q₀≤p−1, every admissible actual factor has 1+CQt_i a p-unit; reject the incompatible residue choices. Omitting deep factors gives the exact congruence
  G(Q)=log_p M(Q) − Σ_i e_i log_p(1+CQt_i) ≡0 modp^m.       (2)
Every omitted log is divisible by p^m, regardless of multiplicity. This is why there is no assumption on the deep bank.

For a nonempty low tuple, freeze all but one index (call it t₁) and freeze the positive multiplicities, and the Teichmüller part ω₁ of 1+CQt₁. The other Teichmüller parts are determined by q₀ and the frozen t_i. Since e₁<p, the principal log isometry converts (2) into
  t₁≡ F(Q) modp^m,
  F(Q)=(ω₁ exp((log M(Q)−Σ_{i≥2} e_i log_p(1+CQt_i))/e₁)−1)/(CQ).
On the unit branch this function has an integral Taylor series in Q−q₀: write each principal radical as a constant p-unit times (1+y_i(Q−q₀))^(−e_i/e₁) with y_i integral; binomial coefficients of p-integral exponents are p-integral. The M principal radical similarly follows from expanding exp(L(Q−q₀))−1 with positive-depth coefficients, and division by CQ is a unit series. Consequently the series F(q₀+p z)=Σ b_j z^j is restricted analytic with v_p(b_j)≥j.

To establish derivative separation, provisionally fix the p-adic pseudo-index t₁=F(q₀) in (2) as a constant (it need not be a positive integer; it is p-integral and 1+Cq₀ t₁ has Teichmüller part ω₁). All factor logs remain analytic in the same branch. At q₀ put
  y_i=Ct_i/(1+Cq₀t_i),   d=min_i v_p(t_i),  ρ=min(d,h).
The j-th derivative of a factor log divided by (−1)^(j−1)(j−1)! is y_i^j. The analogous M derivative has depth≥hj for j<p, and after division by p^(hj) has reduction
  (L/p^h)^j a_j,  where a_j=[u^(j−1)] B/(e^u+B).
Indeed (Y d/dY)^(j−1)(Y/(1+Y)) is the j-th derivative with respect to (Q−1)L; changing the sign of the generating variable gives the signed normalization.

If d<h, group the minimal-depth nonzero residues y_i/p^d, with positive weights whose sum is≤E<p. The first K moments cannot all vanish modulo p by a Vandermonde matrix on the distinct nonzero residues. Thus some j≤K gives v_p G^(j)(q₀)=dj. If d>h, the first M derivative has exactly depth h and the factor derivatives deeper, giving j=1. In the remaining case d=h, suppose the first J=2K+1 derivatives all have depth>hj. Put u_i=(y_i/p^h)/(L/p^h) modp. Then
  Σ_i e_i u_i^j=a_j,   1≤j≤J.
The formal generating function g(z)=Σ_i e_i u_i/(1−u_i z) is a proper rational function P₀(z)/Q₀(z) over F_p, with deg Q₀≤K, deg P₀≤K−1, Q₀(0)=1. It matches f(z)=B/(e^z+B) to order J at 0, where the exponential truncation is legal through J<p. But f'=f²−f. Therefore
  R=P₀'Q₀−P₀Q₀'−P₀²+P₀Q₀
has degree at most 2K−1 and vanishes to order at least J−1=2K at 0. It is identically zero, so g'=g²−g as a rational identity. This is impossible for a nonzero proper rational g, even in characteristic p: at infinity g has exact positive vanishing order d'≥1, its derivative has order≥d'+1 (or zero function), while g²−g has exact order d'. Moreover g(0)=B/(B+1) is nonzero. Consequently some j≤J has v_p G^(j)(q₀)=hj. The Riccati argument wholly replaces the prior Hankel condition.

For each case there is a j≤J with valuation exactly ρj. The same analytic tail proof as the previous theorem gives last minimal Gauss coefficient of G(q₀+p z) at degree≤J, min valuation c≤(h+1)J: a factor-log coefficient degree j has val≥(d+1)j−v_p(j); an M-log coefficient val≥(h+1)j−v_p(j!)−max_{k≤j}v_p(k). Both denominator losses are zero for j<p and each ≤(j−1)/(p−1) thereafter. For j>J but j<p all are strictly greater than (ρ+1)J, and for j≥p use J≤p−2, with the ρ=0 case split (factor bound ≥p−1, M bound≥2p−2); for ρ≥1 the common lower bound (ρ+1)p−2>(ρ+1)J. Since the detected derivative gives a coefficient at most (ρ+1)J, this proves the assertion.

This transfers **exactly** to the inverse F. With t₁=F(q₀) as fixed constant, the analytic identity is
  G(Q)=e₁ log_p(1 + C Q·(F(Q)−F(q₀))/(1+C Q F(q₀))).
On Q=q₀+p z, the multiplier CQ/(1+C Q F(q₀)) is an integral analytic unit with constant-unit reduction modulo p, and F(Q)−F(q₀) is divisible by p. If its Gauss min is c≥1, every higher term of the log has valuation at least r c−v_p(r)>c for r≥2. Thus after dividing by p^c the reductions of G and of F(Q)−F(q₀) agree up to a constant unit. They have the same min valuation and same last index attaining it. In particular F is not constant, and its nonconstant min c≤(h+1)J is attained last at degree≤J.

## 3. Sharper min-depth bound in the inverse (useful uniformly in p)

In fact, when h<p−1, the nonconstant min valuation c of F(q₀+p z) satisfies
  c≤max(K,2h),   and its last minimal degree≤max(K,2h).     (3)

If any frozen index t_i is a p-unit or if ω₁≠1, the pseudo t₁ and partners include at least one p-unit (when ω₁≠1, 1+Cq₀F(q₀)≡ω₁ forces F(q₀) unit). This is the d=0 case of the Vandermonde argument, with some derivative j≤K of valuation zero, hence c≤K. The degree bound follows from v_p(b_j)≥j.

Otherwise all frozen partners are divisible by p and ω₁=1. Their Teichmüller parts equal 1. Write
  A_*(Q)=M(Q)^(1/e₁)∏_{i≥2}(1+CQt_i)^(−e_i/e₁).
This is restricted integral analytic on **all** Q∈Z_p. Its coefficient of degree j has valuation≥j−v_p(j!): the binomial series of each frozen factor has valuation≥j in degree j; for the M radical expand at Q=0 as M(0)^(1/e₁)[1+U(exp(LQ)−1)]^(1/e₁) with U∈Z_p. Binomial coefficients are integral and a total degree j term in the exponent composition has denominator of valuation≤v_p(j!), so its coefficient val≥h j−v_p(j!), which is≥j−v_p(j!). The product preserves the asserted bound. Since h<p−1, coefficients in degrees j>h have depth>h: for j<p this is immediate and for j≥p use j−v_p(j!)≥j−(j−1)/(p−1)≥p−1. The real use of the pole is the exact constant
  v_p(A_*(0)−1)=v_p(M(0)^(1/e₁)−1)=h,
since M(0)−1=[B/(B+1)](exp(−L)−1) has that depth. Define on the full p-adic disc
  H(Q)=(A_*(Q)−1)/C − Q F(q₀).
Modulo p^(h+1) this is a polynomial of degree≤h with nonzero constant at Q=0. Its translate at q₀ is also nonzero modulo p^(h+1), since translation is invertible over that ring. Exactly H(q₀)=0, so some Taylor coefficient with 1≤j≤h has depth≤h. Substituting Q=q₀+p z gives a coefficient of depth≤h+j≤2h. On the unit branch H(Q)=Q(F(Q)−F(q₀)); multiplication by Q has constant-unit reduction, hence preserves the nonconstant min and highest attaining degree. This proves c≤2h, and v_p(b_j)≥j gives the last min degree≤2h too. Combined with §2 this proves (3). Notice there is no hK loss in (3).

## 4. Uniform interval preimage lemma for an analytic map

Let p be odd, f(z)=Σ b_j z^j∈Z_p⟨z⟩ a nonconstant restricted analytic function, with min nonconstant coefficient valuation c and last minimal index D₀≤D<p. Assume m≥c+D. For a translated interval I={u+j:0≤j<T}, u∈Z_p,T≥1, the number of z residues mod p^m whose f(z) modp^m lies in I modp^m is
  ≤ T + O(p² D) p^[m(1−1/D)+c/D].                        (4)
The absolute implied constant can be chosen independent of p,D,c,f,m,T.

Proof. As D<p, the derivative f' has Gauss min c and last minimal index D₀−1. The one-variable Weierstrass preparation theorem for the restricted power series ring gives
  f'(z)=p^c U(z)P₁(z),
with U a unit in Z_p⟨z⟩ (constant-unit reduction, hence all values units on Z_p) and P₁ monic of degree d=D₀−1≤D−1, coefficients in Z_p. This standard preparation assertion depends on the **highest** index with unit reduced coefficient, exactly as here; no squarefreeness or separation of derivative roots is assumed. If d=0 the following proof works with an empty root list. Otherwise let α₁,…,α_d be the roots in an algebraic closure of Q_p, with multiplicities; they are integral.

Starting with the p discs modulo p, subdivide at each level s unless the disc centered at x, radius p^(−s), satisfies v_p(x−α_i)<s−1 for all i. Accept such a disc (and do not subdivide it). At every level s the number of unaccepted discs is at most p d: if v_p(x−α)≥s−1, all rational centers satisfying this for a given α lie in one residue class modp^(s−1), hence in at most p discs modp^s. Consequently at level s≥2 at most p²d new accepted discs occur, and at level1 at most p. Stop at s₀=ceil((m−c)/D)≥1, accepting also all good discs at that level and leaving the rest unresolved.

On an accepted disc, g=v_p(f'(x))=c+Σ_i v_p(x−α_i) ≤c+d(s−1). The derivative ratio on the disc is
  f'(x+p^s z)/f'(x)
     = U(x+p^s z)/U(x) · ∏_i (1+p^s z/(x−α_i)).
Every factor from a root has its nonconstant coefficient of valuation>1; U(x+p^s z)/U(x) has coefficients of degree j≥1 of valuation≥s j, since Taylor expansion of a restricted integral series about an integral point has integral coefficients. Hence the ratio, a rational p-adic power series with constant1, has degree-j coefficients of valuation≥j for all j≥1. This remains true with algebraic derivative roots: the product's coefficients are rational p-adic and valuation lower bounds pass through sums and products. Termwise integration shows
  (f(x+p^s z)−f(x))/(p^s f'(x)) = z + Σ_{j≥1} b'_j z^(j+1)/(j+1),
where v_p(b'_j)≥j. Since p is odd, j−v_p(j+1)≥1 for j≥1; these higher coefficients tend to zero and are all divisible by p. The normalized map is an isometry on Z_p (subtract values, factor z−z', higher terms divisible p), hence bijective on residues mod every level by their equal cardinalities. Thus on the accepted disc f is a scaled isometry with image the ball f(x)+p^(s+g) Z_p.

If s+g≤m, there are at most T/p^(s+g)+1 integers from the translated interval in that ball; each distinct target residue modulo p^m has exactly p^g preimages among domain residue classes modulo p^m. If s+g>m, the entire disc contributes at most p^(m−s)≤p^g preimages. In either case the contribution is bounded by T/p^s + p^g, where repetitions of target residues cause no upward problem. Disjoint accepted discs yield sum of their T/p^s terms≤T. If d≥1, the remaining sum is at most
  2 p² d · p^(c+d(s₀−1)),
using the geometric sum over levels; there are no accepted level-1 discs when a derivative root is integral, but the same bound is harmless regardless. Since s₀−1<(m−c)/D, this is ≤2p²D p^[m(1−1/D)+c/D]. The unresolved ≤p d discs contribute at most p d p^(m−s₀)≤p D p^[m(1−1/D)+c/D]. If d=0 all first-level discs are accepted and the sum is≤p·p^c, which also obeys the same bound because m≥c. This proves (4). The key estimate is c/D in the exponent, not a multiplicative dependence on the discriminant of the derivative polynomial.

## 5. Counts for all tuples, including growing parameters

Apply (4) to f(z)=F(q₀+p z) from §2 (translated target unnecessary for this inverse). It handles all possible free integer indices t₁≤T simultaneously, with
  O(T + p²D·p^[m(1−1/D)+c/D])
forbidden z classes modp^m, thus the same number of Q classes modp^(m+1) on the chosen branch. For fixed parameters, D=J works, or use the smaller bound in (3) when stated; c is bounded. This gives O(T+p^{m(1−1/D)}) with a fixed constant. An empty tuple requires log M(Q)≡0 modp^m, i.e. Q≡1 modp^(m−h) if m>h, because the exp and log isometries compute exact M−1 valuation h+v_p(Q−1). Its contribution at the Q modulus is at most p^{h+1}.

For a nonempty low tuple of length k≤K choose its first index as free and freeze k−1 others, allowing ordered lists to overcount. Positive integer multiplicity lists of all lengths with total at most E number at most 2^E (encode composition breaks), and each has at most T^{K−1} assignments for the frozen indices when T≥1. There are at most p² choices of Q branch and ω₁. The total forbidden Q classes after imposing Q≡1 modδ by CRT are therefore
  O(2^E p² · [T^K + p²D·p^(c_max/D) T^(K−1) p^(m(1−1/D))] + p^{h+1}),      (5)
where c_max=(h+1)J or the sharper bound (3), as appropriate. The modulus is δ p^(m+1) since δ|p−1.

For fixed parameters in a dyad X<Q≤2X let m=floor(θ log_p X), T=ceil((2X)^A). The profile at m(Q) implies the same bounded profile at m by deletion. The modulus is O(X^θ) and CRT classes may be counted by Brun–Titchmarsh on [X,2X], O(X/(φ(δ)p^m(p−1)log X)) primes per reduced class. A nonreduced class contains no primes Q>max(p,δ). Dividing by the asymptotic number X/(φ(δ) log X) of ranks in the fixed AP shows that (5) has negligible proportion under AK<θ and A(K−1)<θ/D. Summation over dyads gives the fixed-parameter assertion.

For growing K→∞ with K²=o(log X), choose the stated p∈(2K,4K+2), E=p−1. For large X, p>B+1 and h≤(p−1)log B/log p=o(K). Thus h<p−1, 2h≤K, and the direct min-depth bound (3) applies with D=K<p,c_max≤K. Its proof did not use Riccati separation or J: the unit-sector Vandermonde gives c≤K with j≤K<p, and the all-nonunit pole proof gives c≤2h, in both cases integral Taylor coefficients give the same last-degree bound. Thus the stronger degree K estimate holds uniformly without relying on the Riccati degree 2K+1. Now m=floor(θ log X/log p)≫K, hence the interval lemma applies uniformly, and p^(c_max/D)≤p. The bound (5) is
  O(2^p p^5 K [T^K+T^(K−1)p^{m(1−1/K)}]+p^{h+1}),
with absolute constants (for fixed B). If desired replace T by ceil((2X)^(γ/K²)); both choices have log T ≤γ log(2X)/K²+O(1).

The CRT modulus δ p^(m+1)≤p² X^θ has log ratio to X at least (1−θ−o(1))log X. Brun–Titchmarsh therefore applies with constants depending only on θ as above. The actual denominator prime count is uniformly (1+o(1)) X/(φ(δ)log X): Siegel–Walfisz for prime moduli progressions with modulus at most a fixed power of log X applies because δ≤p−1<4K+1=o(√log X). Dividing (5) by p^m(p−1) up to absolute constants, the bad relative fraction is bounded by
  exp(O_B,θ(p))·[T^K p^(−m)+T^(K−1)p^(−m/K)] + O_B,θ(p^{h+1−m}),
since polynomial p,K factors are absorbed by exp(O(p)). The first exponent is at most −θ log X+γ log X/K+O(K+log p) and tends to −∞. The second exponent is at most
  −(θ−γ) log X/K + O_B,θ(K+log p),
which tends to −∞ because K²=o(log X) and p=O(K). The empty-bank term tends to zero by h=O_B(p/log p) and m≫K. This proves the uniform growing-profile assertion with explicit dependence sufficient for the advertised range.

## Scope

These are actual factorization-profile exclusions, not heuristics about random Fermat digits. The low bank may still have more than K distinct factors, or total multiplicity≥p, or a residual index t larger than T; crucially an arbitrary unconstrained singleton square owner remains possible. No fixed-shift squarefree-infinitude case is proved.
