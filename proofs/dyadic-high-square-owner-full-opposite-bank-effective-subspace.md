# A full power-width opposite-bank survival theorem for actual dyadic square owners

1 January 2027. This excludes every prospective opposite congruent prime, not just a narrow coindex family, whenever the actual repeated owner is at or moderately below the square-root scale in x. There is no native/rank/primality-density hypothesis on the exponent. The proof uses the named externally kernel-checked EffectiveSubspace theorem, not ABC, and is not itself Lean-formalized. It does not establish that an original square owner cannot exist or that some opposite killer must exist.

## Theorem

There is an absolute constant δ>0 such that for all sufficiently large positive integers m, put x=2^m. For every odd prime p with p²|x²+1 and
\[
p\ge x^{1/2-\delta},
\]
there is NO odd prime q|x²−1 satisfying q≡1 or −1 modulo p.

The result therefore applies to every genuine prospective opposite-bank anti Pell ray killer in the previous theorem (which additionally requires χ=(2/q) and full fixed-unit p-order). It does not require p to be native, r prime, the color fixed, or the depth exactly two. It materially upgrades the prior fixed prime-rank carry corridor and its exp(O(√log p)) coindex bound by removing the entire prospective opposite congruent bank in a fixed positive exponent neighborhood, with the stated named analytic input.

## 1. Exact carry, valid in both opposite signs and arbitrary rank

Suppose an actual pair exists and let χ∈{±1} with q≡χ modp. Since both primes are odd and distinct (the own and opposite rows are coprime), write
\[
q=kp+\chi,\quad k\ge2\ \text{even}.
\]
Let ε∈{±1} with q|x+ε, t=(x+ε)/q positive odd. Set T=εt−2χ, y_0=χt−ε. Since x=y_0+kpt and p²|x²+1, one has
\[
u=(y_0^2+1)/p=(T^2+2\chi T+2)/p\in\mathbb Z_{>0},
\quad
L=(u+2kT)/p\in\mathbb Z.
\]
Indeed t y_0=χ(y_0²+ε y_0)≡εt−2χ=T modulo p, so the second integrality uses the full square contact. The exact identity is
\[
L p^2=2\epsilon x+t^2-4\chi\epsilon t-4\chi q+8.
\]
Because x even, t,q odd, its right side is odd; thus L is odd and nonzero. Also y_0²+1≥p implies t≥√(p−1)−1, so q≤(x+1)/(√(p−1)−1). From q≥2p−1, t≤(x+1)/(2p−1). These inequalities show uniformly that
\[
p^2\ll x
\]
for any such pair with p→∞. To see this, along a hypothetical subsequence p²/x→∞, each of the terms in the absolute carry bound divided by p² tends to zero: x/p²→0, t²/p²≪x²/p⁴→0, t/p²≤t²/p²+1/p²→0, and q/p²≪x/p^{5/2}→0. This contradicts |L|≥1.

To prove the theorem it now suffices to rule out every sequence of actual pairs with m→∞ and p²=x^{1+o(1)} (equivalently log p/log x→1/2). Indeed if there were no positive fixed δ as in the theorem, choosing δ→0 and arbitrarily large counterexamples yields such a sequence by the preceding upper bound. Throughout the rest assume such a sequence, and all o(1) notation refers to it. From the carry and elementary upper bounds t≤p^{1+o(1)}, q≤p^{3/2+o(1)}, we already have
\[
1\le |L|=p^{o(1)}.
\]
No fixed L or sign restriction is made.

## 2. Integral alternating exchange squeezes every such k to subpower

The two original integer equations are
\[
pu=T^2+2\chi T+2,\qquad Lp=2kT+u,
\]
and hence the exact conic
\[
u^2+2kTu=L(T^2+2\chi T+2).
\]
This permits the two successive rational Vieta reflections
\[
T'=2ku/L-2\chi-T,\qquad u'=-2kT'-u.
\]
Write T_s,u_s for their iterates from T_0=T,u_0=u. Since L is a nonzero odd integer, L^sT_s,L^su_s are integers for every s≥0; each step clears the only division by L. Their root product relations are TT'=(2L-u²)/L and uu'=−L((T')²+2χT'+2).

Set a_0=p and, for s≥0, a_{2s+1}=(-L)^s T_s, a_{2s+2}=(-L)^s u_s. These are integers satisfying
\[
a_{j-1}a_{j+1}=f_j(a_j),\quad
f_j(Z)=Z^2+c_j Z+d_j,\qquad
d_j=2(-L)^{j-1},
\]
where c_j=2χ(-L)^((j−1)/2) for odd j, and c_j=0 for even j. This follows directly by multiplying the two displayed Vieta root products by the appropriate powers, including the original p u=f_1(T). None has a rational zero: for odd j its discriminant is −4L^(j−1)<0; for even j and L<0 its constant is positive, while for even j and L>0 a zero would require a rational square root of 2 L^(j−1) of odd 2-adic valuation. The initial a_0,a_1,a_2 are nonzero once p large since t→∞. Thus every a_j is a nonzero integer, even with L negative or varying.

We claim k=p^{o(1)}. If not, pass to a subsequence k≥p^η for some fixed η>0. Then |T|≤t+2≤p^{1−η+o(1)} because q≥kp−1 and x=p^{2+o(1)}; also |T|≥p^{1/2+o(1)} from the elementary lower bound on t. Fix an integer J>1/η. For j≤J+1, the coefficient heights of f_j are p^{o(1)}, as |L|=p^{o(1)}. The absolute growth exponents log|a_j|/logp are bounded and nonnegative: nonnegativity follows integrality and nonvanishing, and boundedness follows by induction from the recurrence with denominator |a_{j−1}|≥1 and polynomially bounded initial terms. Passing to a further subsequence, let α_j be their limits for 0≤j≤J+1. Then α_0=1, 1/2≤α_1≤1−η.

If α_j=0 for some j≥2 and previous α_{j−1}>0, the recurrence gives |a_{j+1}|≤p^{o(1)−α_{j−1}}, contrary to its nonzero integrality. Thus no first zero can occur through j=J. At every j with α_j>0, the leading square in f_j dominates its lower terms (all coefficients subpower), giving α_{j+1}=2α_j−α_{j−1}. Consequently α_J=1+J(α_1−1)≤1−Jη<0, another contradiction. This proves the claim. Henceforth put H=max(2,k,|L|), with log H=o(log p).

## 3. Exact algebraic quartic and uniform first-order approximation

Put w=T+q. Completing the square in p u=T²+2χT+2 and Lp=2kT+u gives
\[
w^2=q^2+Lp^2-2=(k^2+L)p^2+2\chi k p-1.
\]
Also x=ε(qt/ε−1)=ε(q(T+2χ)−1) and q=kp+χ imply
\[
\epsilon x=q w-k^2p^2.
\]
These are exact rational integer identities. In particular
\[
(\epsilon x+k^2p^2)^2=(kp+\chi)^2((k^2+L)p^2+2\chi kp-1). \tag{Q}
\]
Let a=1 if m even, a=2 if m odd, and y=2^floor(m/2), so x=a y². Let d=√(k²+L) be the positive real root. This is defined eventually: k²+L is a nonzero odd integer, and if negative then the displayed w² would be negative because k=p^{o(1)}. Write σ=sign(w)∈{±1}; w is certainly nonzero eventually. Uniform Taylor expansion gives
\[
w=\sigma(dp+\chi k/d+O(H^C/p))
\]
for some absolute C. Here d≥1 and all coefficient heights and absolute magnitudes are bounded by fixed powers of H; the expansion's argument is 1+O(H^C/p). Consequently
\[
x=A p^2+B p+O(H^C),\qquad
A=\epsilon(\sigma k d-k^2),\quad
B=\epsilon\sigma\chi(d+k^2/d).
\]
The leading coefficient A is nonzero since L≠0; its absolute value is bounded below by H^(-C) (for σ=+1 use d−k=L/(d+k), otherwise immediate). Positivity of x and H=p^{o(1)} force A>0. Define α=√(A/a)>0 and β=B/(2aα). Another uniform square-root expansion yields
\[
|y-\alpha p-\beta|\ll H^C/p. \tag{A}
\]
The algebraic degrees of α,β are bounded, and their absolute logarithmic heights are O(log H), by their displayed algebraic formulas. More explicitly
\[
a^2\alpha^4+2a\epsilon k^2\alpha^2-k^2L=0,
\]
and d,β are rational functions of α with numerator/denominator heights O(log H). Let K be the splitting field over Q of the monic polynomial of aα,
\[
G(Z)=Z^4+2a\epsilon k^2 Z^2-a^2 k^2 L.
\]
It contains α,β, is Galois of degree D≤24 and has log |disc K|=O(log H). For the latter, its integral root generators have conjugate absolute magnitudes bounded by H^C. A linear combination of the four roots with bounded integer coefficients can separate all distinct embeddings: each pair of embeddings excludes one proper hyperplane in coefficient space, so an integer box of side >binomial(24,2) contains a point avoiding them by a simple counting bound. The resulting primitive integral element has all conjugates of magnitude ≤H^C, hence its nonzero integral polynomial discriminant log O(log H) bounds the field discriminant log. G has distinct roots because k,L,k²+L are nonzero.

## 4. Named EffectiveSubspace input and precise frames

Primary published Lean statement, lines 17–36 and 46–66:
https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/logs/EffectiveSubspace.lean
Independent verification status:
https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/
The latter reports challenge-vs-solution export comparison, standard axioms only, and full kernel acceptance. We use the precise published proposition, not a general conjectural moving-target theorem. Our present derivation is not itself Lean checked.

In usual notation, for a number field K of degree D, r-dimensional nonzero vector X, R linear forms of maximum absolute coefficient height h_L, a finite set of finite places T0, and independent selected r-form frames at every archimedean place and at each place in T0, if the normalized product of all frame values (with archimedean multiplicities) is at most
\[
\exp(-(r+1/(n+1))D\,h(X))
\]
and
\[
h(X)> C_{r,R,D,n}\left(1+h_L+\log|\mathrm{disc}(K)|+\sum_{v\in T0}\log N\mathfrak p_v\right),
\]
then there is a nonzero Y∈K^r with Y·X=0 and h(Y)≤4^r(r+1)^2(1+h_L). The precise C is the fixed integer singleBound in line46. The height h of a vector is its absolute projective logarithmic height as defined in lines19–25 (place norms and product formula); coefficient height of a form includes a leading 1 as in line27. This per-point low-height hyperplane conclusion is why the theorem is applicable even to the present varying bounded-degree fields and coefficients.

Apply r=3, n=1, X=(y,p,1). Because y,p positive rationals with y=p^{1+o(1)}, h(X)=log p+o(log p), all finite max norms are 1, and every archimedean max norm is max(y,p,1)=p^{1+o(1)}. Take the list of all coordinate forms and every Galois conjugate of \(\ell(X)=y-\alpha p-\beta\); R≤27 and h_L=O(log H)=o(log p). At each archimedean place represented by embedding τ:K→C, select the conjugate form under τ^(-1), followed by the coordinate forms p and 1. This is possible because K is normal, and under τ the selected conjugate gives exactly the small real expression in (A). The frame is independent since its y-coefficient is 1 and the other forms are p,1. At each archimedean place the normalized product is at most p^(-3+o(1)); multiplying with multiplicities gives p^(-3D+o(1)) uniformly in bounded D.

Take T0 to be all finite places above 2, selecting the three coordinate forms there. Their normalized product over those places equals y^(-D)=p^(-D+o(1)), since p is odd and the product formula applies to the dyadic integer y. Therefore the full normalized product is at most p^(-4D+o(1)), certainly ≤exp(-(3+1/2)D h(X)) eventually. The height threshold also holds: h_L and log field discriminant are O(log H), and ∑_{v|2}log N\mathfrak p_v≤D log2. Since R,D bounded, all constants C_{3,R,D,1} are fixed bounded and log H=o(log p). The named theorem gives a nonzero relation
\[
c_1y+c_2p+c_3=0,\qquad c_i\in K,\quad h((c_i))=O(1+\log H).
\]

## 5. Rational descent and exact non-square polynomial contradiction

Divide the relation by any nonzero c_i. Its coefficients now include 1 and each coefficient has absolute logarithmic height O(1+log H), by the projective height bound. Taking trace to Q gives a rational relation, nonzero because the normalized chosen coefficient has trace D. Height of each trace is O_D(1+log H) by the ordinary height inequalities for sums of boundedly many conjugates. Clearing denominators yields
\[
b_1 y+b_2 p+b_3=0,\quad b_i\in\mathbb Z,\quad
\max|b_i|\le H^C=p^{o(1)}
\]
with coefficients not all zero. Necessarily b_1,b_2 both nonzero eventually: otherwise the remaining equation would force p or y bounded by the maximum coefficient, whereas both have logarithm (1+o(1)) logp.

Substitute y=−(b_2 p+b_3)/b_1 and x=a y² into the exact quartic (Q). Clearing denominator b_1^4 produces a polynomial of degree at most four in p with integer coefficients of absolute size at most H^C=p^{o(1)}:
\[
P(Z)=
(\epsilon a(b_2 Z+b_3)^2+k^2 b_1^2 Z^2)^2
-b_1^4(kZ+\chi)^2((k^2+L)Z^2+2\chi kZ-1).
\]
This polynomial is not identically zero. Otherwise the quadratic factor \((k²+L)Z²+2χ kZ−1\) on the right would be a square in Q(Z), since all other factors are squares, but it has nonzero leading coefficient and nonzero discriminant \(4(2k²+L)\) (the latter nonzero because L odd). Its two distinct C-roots have odd multiplicity, precluding a rational-function square. This argument also covers rational α, so no irrationality hypothesis or Liouville estimate is needed.

Equation (Q) would assert P(p)=0. Every root of a nonzero integer polynomial with maximum coefficient ≤H^C has absolute value ≤1+H^C by Cauchy's bound (and a nonzero constant has no root). But p≫H^C, contradiction. This completes the theorem.

## Scope and remaining gap

This is a direct genuine same-base actual p²/opposite q incompatibility at every sufficiently high original owner, for arbitrary dyadic exponents and either congruence sign. It is not a previously established whole-row squarefree theorem. The EffectiveSubspace input is the named independent checked theorem rather than ABC, and yields only a fantastically ineffective-looking positive width here; no useful numerical δ is claimed. The actual anticyclotomic Pell ray may simply survive all opposite-bank localization, so there is no inference excluding the original high p itself. Any proof that some opposite killer necessarily exists would interact with this theorem, but no such proof is supplied.
