# Polynomial-order arbitrary-subspace escape for actual factorial cofactor digits, via a factorial-basis denominator

*AI-assisted partial result, 24 December 2026.* By using a denominator in the factorial polynomial basis rather than monomials, the coefficient-size cost depends on the number of missing inverse powers, not the entire word length. This strengthens the [mixed-radix complexity theorem](factorial-actual-cofactor-mixed-radix-complexity.md) and [quantitative growing-order recurrence bounds](factorial-cofactor-recurrence-runs.md), and gives stronger word diversity than the [earlier grid method](factoradic-cofactor-grid-obstructions.md#varying-endpoints-in-one-cofactor). No fixed-shift squarefree infinitude claim.

## The uniform theorem

Fix 0<α<δ<1, and let c be a fixed nonzero signed integer. Let P>1 be any integer with at least one prime divisor p>n (in particular P=p^h, p>n, h≥1). Other prime factors of P are allowed. Choose a fixed integer q≥1 such that
 β=δ−α(1+1/q)>0,
and a sufficiently large fixed constant C=C(α,δ,q). Put
 b=ceil(C(1+log P/log n)),  J=(q+1)rb,  W=J+b+1
for any integer r≥1 satisfying W≤n^α.

In the adjusted mixed-radix digit string of floor(n!/P), and also whenever P|n!+c in the canonical ascending factorial expansion of the true cofactor (n!+c)/P read in descending windows, **every arbitrarily chosen real linear subspace V⊂R^W of dimension at most r contains the word vectors of at most J distinct qualifying length-W windows**. For the adjusted string a qualifying start a satisfies a≥n^δ and a+W−1≤n. For the ascending string a qualifying endpoint a satisfies n^δ≤a≤n and a−W≥1, with word (d_{a−1},…,d_{a−W}). Bounds hold uniformly for all sufficiently large n, including moving P,r and V. No condition on other digits, no assumption of another owner, no recurrence distribution.

In particular, at P≤n^M for fixed M we have b=O_{M,α,δ}(1), so order r can be as large as c_{M,α,δ} n^α, α arbitrarily close to δ. An interval of at least W+J=(2(q+1)r+1)b+1 qualifying digits cannot satisfy any one solved homogeneous real linear recurrence of order ≤r, even with arbitrary moving coefficients, because its first J+1 length-W words would all lie in an at-most-r-dimensional subspace. This also applies in reverse reading by the linear reversal map. For unsolved relations whose highest declared-order coefficient is zero, one can discard at most that declared order of terminal positions and absorb it in the constant.

If P≤exp(n^γ), 0<γ<α<δ, then b=O(n^γ/log n+1); one may for example take r up to a sufficiently small fixed multiple of n^{α−γ} log n. At every polynomial-height owner, the required recurrence-avoiding window length is only linear in r and holds for r up to n^{δ−ε}; at superpolynomial heights the length grows as O(r(1+log P/log n)). The statement itself only needs W≤n^α, allowing wider size tradeoffs than this convenient corollary.

For r=1, every exact numerical word has bounded multiplicity J in the physical window sequence. At fixed polynomial height one can use a fixed b≥C(1+M) in place of the displayed variable b (the proof only needs the lower bound), so W,J are constants. Then every interval of L≥2W consecutive qualifying digit positions has at least (L−W+1)/J different words, and at least ((L−W+1)/J)^{1/W} distinct integer digit values. The same statements hold for descending physical intervals of the canonical true cofactor. This is linear word diversity in proportional intervals and a polynomial alphabet lower bound in power-length intervals. It is not evidence that any of these digit strings is uniformly distributed.

## 1. Exact finite-word rational functions, both conventions

For adjusted digits, let r_0=1 and use the exact divisions j r_{j−1}=P d_j+r_j with 0≤r_j<P. Then 0≤d_j≤j−1 and r_j≡j! mod P, so p∤r_j for every prime p|P with p>n, when j≤n. With a qualifying word w=(d_a,…,d_{a+W−1}),
 R/P = F_w^+(a)+ r_{a+W−1}/[P (a)_{W,+}],   R=r_{a−1},
 F_w^+(a)=Σ_{u=0}^{W−1} w_u/(a)_{u+1,+},
 (a)_{i,+}=∏_{l=0}^{i−1}(a+l),  (a)_{0,+}=1.
 When P|n!+c and P>|c|, floor(n!/P) equals the genuine cofactor minus 1_{c>0}.

For actual ascending digits q_c=(n!+c)/P=Σ_{i≥1}d_i i! with 0≤d_i≤i, let R_a=q_c mod a! in [0,a!−1]. Then P R_a=c+k_a a! for an integer k_a, and p∤k_a at every prime p|P with p>n because k_a a!≡−c mod P and n>|c| for large n. For qualifying word w=(d_{a−1},…,d_{a−W}),
 R/P = F_w^−(a)+R_{a−W}/a!−c/(P a!),   R=k_a,
 F_w^−(a)=Σ_{u=0}^{W−1} w_u/(a)_{u+1,−},
 (a)_{i,−}=∏_{l=0}^{i−1}(a−l).
 The first error has |R_{a−W}|< (a−W)!, or equivalently magnitude <1/(a)_{W,−}. Every entry of either actual word is at most n in absolute value. Both numerators R are units at every exterior prime divisor p>n of P. These identities are elementary exact division, not approximations to actual owner data.

Write ε=+1 or −1 for the selected convention, (a)_i=∏_{l=0}^{i−1}(a+ε l), and F_w=F_w^ε. We work uniformly over a≥n^δ, W≤n^α, so W/a→0.

## 2. Factorial-basis denominator and only b inverse terms

Seek U(a)=Σ_{i=0}^J u_i (a)_i with integral coefficients u_i in this basis. The exact multiplication identity is
 U(a)F_w(a)=A_w(a)+Σ_{i=0}^J u_i Σ_{k=0}^{W−1−i} w_{i+k}/[ (a+ε i)(a+ε(i+1))…(a+ε(i+k)) ].     (1)
 Here A_w(a) is an integer polynomial, comprising the terms indexed by i>u: each quotient (a)_i/(a)_{u+1} is the product of the remaining factors a+ε l, u+1≤l≤i−1, so is a polynomial with integer coefficients (empty product one). No high-degree Taylor approximation of A_w is needed.

For 0≤k<b, write the summand reciprocal as a^{−k−1}∏_{l=0}^k(1+ε(i+l)/a)^{−1}. Its formal expansion through a^{−b} has integer coefficients, each coefficient in the inner product of degree m≤b−k−1 bounded by 2^{O(b)}W^m. Indeed on |t|=1/(2W) at most b factors have denominator modulus ≥1/2, so the product is bounded by 2^b; its coefficients are integral by geometric expansions. The Cauchy geometric remainder at |t|=1/a≤1/(4W) is at most
 exp(O(b)) W^{b−k} a^{−b−1}
after multiplying by a^{−k−1}. This also covers k=0. Terms k≥b have absolute reciprocal at most (a−W)^{−k−1} and for each i their total is at most 2(a−W)^{−b−1}. Since a−W≥a/2, this is ≤exp(O(b)) a^{−b−1}. In particular no hidden constant grows as exp(W log W).

For each actual word w, setting to zero the coefficients of a^{−1},…,a^{−b} in (1) gives b homogeneous integer linear equations in u_0,…,u_J. The coefficient of u_i at order j is a sum over 0≤k≤j−1 of w_{i+k} times the indicated inner Taylor coefficient at degree j−k−1. All needed entries exist since i+k≤J+b−1<W. Each equation entry is thus bounded by
 B=n exp(C_0 b) W^b
with an absolute constant C_0. (Using W^{b−1} actually suffices.) If all b coefficients vanish for a word w, its own nonpolynomial remainder in (1) obeys
 |U(a)F_w(a)−A_w(a)|≤ n ||u||∞ (J+1) exp(C_1 b) W^b a^{−b−1},              (2)
by summing the low-k Taylor remainders and the high-k geometric tail (the factor b is absorbed in exp(C_1 b)). Both C_0,C_1 are absolute and uniform in moving b,r,W.

## 3. Surplus unknowns via elementary pigeonhole

From all the actual qualifying words lying in V choose a maximal independent real subset; they are integer word vectors of absolute size ≤n and number at most r. If there are none, there is nothing to prove; if all are zero the subset is empty. Impose the b equations from §2 on each basis word, hence D≤rb equations with integer entries bounded by B and J+1=(q+1)rb+1 unknowns. Choose integer H=max(2,ceil((4(J+1)B)^{1/q})). Among the (H+1)^{J+1} coefficient vectors with integer coordinates in [0,H], each equation output is an integer in [−(J+1)BH,(J+1)BH], with fewer than H^{q+1} possibilities because H^q≥4(J+1)B. There are therefore at most H^{(q+1)D}≤H^J distinct outputs, strictly fewer than inputs. A collision yields a nonzero integer solution of max coefficient ≤H; for D=0 choose any nonzero vector. Divide by the gcd of its coefficients. This does not affect equations and ensures the factorial-basis coefficient vector is primitive. The polynomial U(a) is primitive in the ordinary monomial basis as well: the change of basis is upper-triangular integral with diagonal ones, or, directly, at any prime the highest factorial-basis index with nonzero coefficient gives a nonzero leading term after reduction. In particular U is nonzero modulo every prime and has degree ≤J.

The constraints are linear in the word vectors, so hold for every actual qualifying word in V irrespective of its real basis coefficients. The exact A_w polynomial in (1) for that word is integral directly, so no rational-basis denominators occur. Also
 H≤O_q((n exp(C_0 b) W^{b+1})^{1/q}).
 This is why one can allow r of polynomial size: surplus unknowns limit the coefficient-height exponent even when imposing many constraints.

## 4. Exact integrality and root count

Multiply the appropriate §1 identity by P U(a). Eq. (2) bounds the nonpolynomial contribution P(UF_w−A_w). For the finite terminal remainder, use the exact ratio (a)_i/(a)_W=1/∏_{l=i}^{W−1}(a+ε l). Each factor is at least a−W and W−i≥W−J=b+1. Thus the magnitude contributed to the integer expression is at most P H(J+1)(a−W)^{−b−1}≤P H(J+1) exp(O(b)) a^{−b−1}; this includes both the adjusted terminal remainder r_{a+W−1}/P<1 and the ascending bound R_{a−W}/(a−W)!<1. There is no approximation loss exp(J²/a).

The ascending case has the extra term |c U(a)|/a!. In this convention U uses the falling factorial basis, so (a)_{i,−}/a!=1/(a−i)! exactly. The correction is at most |c| H(J+1)/(a−J)!. Since J≤W≤n^α=o(a), log H=O_q(log n+b+b log W)=O(W log n)=o(a log a), while log((a−J)!)≥(a−J) log(a−J)−(a−J), this tends to zero uniformly. Hence the integer
 R U(a)−P A_w(a)
has absolute value at most
 P n H (J+1) exp(O(b)) W^b a^{−b−1}+o(1).
The logarithm of the first quantity is at most
 log P+(1+1/q)log n+(1+1/q)(b+1)log W−(b+1)log a+O_q(b)
 ≤ log P+(1+1/q)log n−β(b+1)log n+O_q(b).
By β>0 and b≥C(1+log P/log n), choose C sufficiently large (e.g. C≥4(2+1/q)/β and enlarge the threshold for n to absorb the fixed O_q(b) into (β/2)(b+1)log n). This tends to −∞ uniformly even for moving P,r,b. Thus the integer is exactly zero. For every exterior prime p|P with p>n, p∤R, so p^{v_p(P)}|U(a). Choose any one such prime p; U mod p is nonzero of degree at most J. All qualifying physical a are distinct modulo p>n. Therefore at most J such windows lie in V, completing the proof.

## 5. Adaptive label and projective trend pattern menus

The bound is J times the size of any finite menu of at-most-r-dimensional real linear subspaces, even when that menu is selected after observing the owner. At fixed polynomial height choose fixed b≥C(1+M). For a length-W word with ≤K distinct digit values, K=r, use its label pattern σ∈{1,…,K}^W; the corresponding allowed subspace has coordinates equal whenever labels are equal and is spanned by at most K indicator vectors. There are ≤K^W such label patterns and their values are completely unrestricted. Thus at most J K^W windows have ≤K distinct digits. For K≤κ log n/loglog n, with κ sufficiently small depending on any fixed ε>0, this is O(n^ε). Taking K of that order yields almost-all-window positive-proportion adaptive alphabet diversity. This complements the polynomial alphabet lower bound in large physical intervals.

Fix s≥0 and set r=s+2, with constant b at fixed polynomial height. If the (s+1)-st ordinary adjacent finite-difference word of a length-W digit word belongs to one fixed projective vector class (all real multiples of a prescribed vector, including zero), the original word is in the inverse image of a one-dimensional linear subspace under Δ^{s+1}. The kernel has dimension s+1 because it consists of degree≤s polynomial sequences; the inverse image has dimension≤s+2. The all-zero difference pattern is also allowed separately. The same J bound therefore applies to any fixed projective finite-difference pattern, even allowing a moving polynomial trend and moving scale within each word. Consequently in any large physical interval there are linearly many projectively different finite-difference patterns, and at least a polynomial power of the interval length many distinct (s+1)-st finite-difference integer values (by counting exact words). Affine subspaces likewise reduce to one extra linear dimension.

These are direct structural statements about true cofactors whenever a singleton square owner exists; the adjusted version also applies to all trial moduli of the stated size. They do not establish generic singleton exclusion or fixed-shift squarefree infinitude.
