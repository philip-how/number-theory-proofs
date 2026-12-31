# Two-level ordinary-ancestor spectrum forced by an eventual prime-rank Wieferich cover

31 December 2026. Uses the newly derived uniform all-rank ordinary native mass consequence of the independently verified Alpöge–Anonymous–Claude relative abc theorem (see [uniform all-rank ordinary mass](uniform-all-rank-native-ordinary-mass-relative-abc.md)). The Aurifeuilian split below is elementary. We use it to sharpen an actual quantitative necessity on a much more restricted class of Wieferich primes than the total global count. This is not an unconditional fixed-shift squarefree theorem.

## 1. Ancestry necessity and statement

Fix a nonempty finite set S of dyadic colors s≥0 with squarefree seeds F_s=2^(2^s)+1, and write C_s=2^(s+1). Assume for every s∈S that 2^(2^s q)+1 is nonsquarefree for all sufficiently large odd PRIME ranks q. Such q avoid the finitely many seed primes. The ordinary nonnative factors belong to the fixed seed and have unchanged depth one by LTE, so each such row has a true native base-2 Wieferich owner Q with ord_Q(2)=C_s q.

Define W_S^anc(Y) to count actual base-2 Wieferich primes Q≤Y with ord_Q(2)=C_s q for some s∈S and some odd prime q that is itself ORDINARY at base2, i.e. v_q(2^(q−1)−1)=1. Then under the eventual prime-rank cover assumption,
  liminf_(Y→∞) W_S^anc(Y)/loglog Y ≥ [3 ζ(2)ζ(3)/(2 ζ(6) log2)] |S|.                 (1)
The ancestor q has a further exact native order D=ord_q(2); this lower bound is obtained by forcing distinct Q through many distinct D, not by counting all possible W primes. For every sufficiently large integer D at least one such actual Q occurs for each color, with q having exact order D and q≫φ(D)^2. In fact for D≡4 mod8 there are at least TWO distinct ordinary q, one in each of two coprime-away-from-D Aurifeuilian factors, with sharply smaller heights. That stronger actual source property yields the constant in (1).

In particular for every sufficiently large prime p (including any actual W prime p), set D=p to get a chain p→q→Q with ord_q(2)=p, q ordinary, and ord_Q(2)=C_s q, Q Wieferich. Distinct p give disjoint descendants, since the parent p is recovered from q's exact order, and distinct colors or q give distinct Q. One may iterate from W parents to many new W descendants in this manner; each branching step has at least |S| children, and q≫p² by the all-rank ordinary mass theorem. This is a necessary alternating-order ancestry forest, not a contradiction without an upper bound on this restricted W set.

## 2. Exact two integer factors for D=4m, m odd

Let m≥1 be odd and D=4m. Work in K=Q(zeta_(8m)), write ζ for a primitive 8m-th root chosen so that ζ^m=e^(2πi/8), and let χ(a)=(2/a) be the real quadratic Dirichlet character modulo 8, restricted to a∈(Z/8mZ)^×. Define
  F_+(X)=prod_(a:χ(a)=+1)(X−ζ^a),
  F_−(X)=prod_(a:χ(a)=−1)(X−ζ^a).
These are monic degree φ(8m)/2=2φ(m) polynomials. Their coefficients are algebraic integers in Q(sqrt2), since the kernel of χ fixes exactly that quadratic subfield of K. Galois conjugation of sqrt2 interchanges the root sets and therefore the polynomials. Also a+4m is again a reduced exponent, χ(a+4m)=−χ(a) (since m odd), and ζ^(a+4m)=−ζ^a. Hence F_−(−X)=F_+(X), with no sign since their degree is even. The two evaluations
  A_+ = F_+(sqrt2),   A_− = F_−(sqrt2)
are therefore rational integers: each is algebraic integral and fixed by the nontrivial conjugation of Q(sqrt2). They are positive because −1 is in the character kernel and thus every root set contains its conjugate pairs, none real, whose evaluated products have strictly positive real norm. Their exact product is
  A_+ A_− = Phi_(8m)(sqrt2) = Phi_(4m)(2).
The last identity holds because Phi_(8m)(X)=Phi_(4m)(X²): squaring a primitive 8m-th root gives a primitive 4m-th root, and conversely either square root of a primitive 4m-th root has exact order 8m.

The two integer factors have comparable logarithmic heights uniformly in m:
  log A_± = (1/2)φ(D) log2 + O(1).                                                  (2)
Indeed their log ratio is, by the absolutely convergent logarithm expansion at |sqrt2|>1,
  log A_+ − log A_−
    = −sum_(k≥1) 2^(−k/2) Re(sum_(a mod8m reduced) χ(a)ζ^(ak))/k.
Using CRT modulo 8 and m, the twisted inner sum factors into a mod8 sum of at most four unit terms and a Ramanujan sum c_m(k) (its argument may be multiplied by a fixed unit modulo m, leaving its value unchanged). The standard Ramanujan sum formula gives |c_m(k)|≤gcd(m,k)≤k; e.g. |c_m(k)| is either zero or φ(m)/φ(m/g) for g=gcd(m,k), and the latter is at most g. Thus the absolute log ratio is at most 4 sum_(k≥1)2^(−k/2), uniformly bounded. Together with the uniform Möbius-product estimate log Phi_D(2)=φ(D)log2+O(1), this proves (2).

Every native rational q|Phi_D(2) is coprime to 8m. It cannot divide both A_+ and A_−: otherwise in the residue field at any prime ideal of K above q, sqrt2 would be a common root of the two defining products. But the reductions of the 8m-th roots are distinct when q∤8m, and the two root sets are disjoint. (Equivalently the cyclotomic discriminant has no factors outside 8m.) Therefore no native q is shared between A_+ and A_−.

By the named all-rank ordinary native mass theorem the full weighted repeated-prime log mass of Phi_D(2) is o(φ(D)) as D→∞. Its exact-once nonnative factors have total log mass at most log D. Since each A_± contains total log mass asymptotic to (1/2)φ(D)log2 by (2), each must contain an actual exact depth-one native ordinary prime q_± for all sufficiently large D=4m. The q_± are distinct by the coprimality of native support, and
  ord_(q_±)(2)=D,    q_± ≤ A_± ≤ exp((1/2)φ(D)log2+O(1)).                             (3)
This is stronger than the undivided source height bound q≤Phi_D(2)=exp(φ(D)log2+O(1)) available at arbitrary D. No repeated-depth assumptions on either half are made.

## 3. Count actual ancestors by a finite divisibility partition

Let X tend to infinity, real. At ordinary ranks D, if φ(D)≤X, the all-rank ordinary theorem supplies at least one actual native ordinary q with q≤c·2^X, where c is an absolute constant by the uniform cyclotomic log estimate. For Aurifeuilian ranks D≡4 mod8, (3) supplies TWO distinct actual native ordinary q bounded by c·2^X if φ(D)≤2X. All these q are distinct across distinct D by their exact orders, and across the two factors of the same Aur rank by §2.

Fix any finite set T of odd primes. For each subset U⊂T, consider integer ranks D divisible by every prime in U and by none of T setminus U. Put
  w_U = prod_(ℓ∈U)(1/ℓ) prod_(ℓ∈T setminus U)(1−1/ℓ),
  ρ_U = prod_(ℓ∈U)(1−1/ℓ).
This divisibility pattern has natural density w_U and (independently of any other primes outside T) gives the upper bound φ(D)≤ρ_U D for odd D, or φ(D)≤(ρ_U/2)D for even D.

In each pattern count the following disjoint rank classes:
* Odd D≤X/ρ_U, density w_U/2. Each yields one q, giving (w_U/(2ρ_U)+o_T(1))X q.
* Even D not 4 mod8, D≤2X/ρ_U, density 3w_U/8. Each yields one q, giving (3w_U/(4ρ_U)+o_T(1))X q.
* D≡4 mod8 with D≤4X/ρ_U, density w_U/8. Each has φ(D)≤2X and yields TWO q, giving (w_U/ρ_U+o_T(1))X q.
In each case density is exact from CRT since T odd and finite and the count is over an initial interval with endpoint a fixed multiple of X. The finite initial ranks where the asymptotic ordinary mass or split guarantee is not yet positive contribute at most O_T(1) exceptions.

Summing over patterns gives at least
  [(9/4) prod_(ℓ∈T)(1+1/(ℓ(ℓ−1))) + o_T(1)] X
distinct actual ordinary ancestor primes q≤c·2^X. Indeed sum_U w_U/ρ_U factors as prod_(ℓ∈T)[1−1/ℓ+1/(ℓ−1)]=prod_(ℓ∈T)(1+1/(ℓ(ℓ−1))). Now allow T to contain an arbitrarily large FIXED initial set of odd primes, take X→∞ for each choice, and then take the supremum over T. The convergent Euler product satisfies
  prod_(ℓ prime)(1+1/(ℓ(ℓ−1))) = ζ(2)ζ(3)/ζ(6)
by comparing each local factor, and the ℓ=2 factor is 3/2. Therefore the number of distinct eligible actual q has lower limit at least
  (3/2) ζ(2)ζ(3)/ζ(6)
after normalization by X. This proof does not need an asymptotic for the inverse totient function.

## 4. Transfer to actual Wieferich descendants at a verified height scale

Under the eventual cover assumption, for each sufficiently large eligible actual ordinary q and each s∈S choose one genuine native repeated owner Q. All chosen owners are distinct: Q determines its exact order C_s q, whose power of two determines s and odd prime part determines q. The ordinary q already determined its exact earlier order D. Their height is bounded by
  Q²≤2^(2^s q)+1,   q≤c·2^X,
hence Q≤Y_X=exp(C_* 2^X) for a fixed C_*>0 depending only on the finite color set and the absolute source constant. Consequently the normalized lower limit of W_S^anc(Y_X)/X is at least (3/2)ζ(2)ζ(3)|S|/ζ(6). The parameter X may be real, and for any sufficiently large Y one may take X=log_2(log Y/C_*), so loglog Y=X log2+O(1). This proves (1) as a genuine liminf over all Y.

This bound is on the restricted W set whose prime rank is itself an actual ordinary source (with the explicit exact-order ancestry), not a new improvement of the previously stronger total Wieferich counting necessity. Neither arbitrary singleton exclusion nor squarefree infinitude is inferred: all of these actual W descendants may exist and may have arbitrarily large coindices. The obstruction is that an eventual cover must support this entire two-level ancestry spectrum, including the doubled Aurifeuilian half-height sources and arbitrary finite repeated recursion.
