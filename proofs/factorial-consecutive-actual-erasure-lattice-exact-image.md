# Exact image and sharp last minimum of the consecutive actual factorial erasure lattice

2 January 2027. Actual fixed signed shift, arbitrary consecutive physical rows, arbitrary genuine exterior composite erasures. In particular the prime-square owner may be different or repeated at different rows. Independent of prime-height assumptions. The theorem strengthens the earlier polynomial-relation transfer: the exact image gives a sharp obstruction to making the universal linear congruence stronger without using additional arithmetic. It is not an upper bound for generic isolated square owners.

## 1. Setup and exact image

Fix nonzero integer c. Take N sufficiently large in terms of c, k>=3, and n_i=N+i (i=0,...,k-1). For every row choose an arbitrary positive divisor a_i of n_i!+c whose prime factors are >n_i; a_i=1 is allowed. In particular a_i=p_i^2 for any actual exterior prime-square owner, or all the exterior square factors at that row. Put
  G_i=n_i!/c, Q_i=(G_i+1)/a_i, L=lcm_i a_i, B_i=L/a_i, g=|G_0|.
These are integers: c divides N!, and gcd(c,a_i)=1 because n_i>|c|. For negative c, G_i and Q_i are signed; the arguments use absolute values where relevant. All Q_i are nonzero for sufficiently large N. Set vectors Q=(Q_i), B=(B_i) in Z^k.

**Theorem.** The actual integer map
  Z^k --> Z^2,  b --> (u,v)=(Q dot b, B dot b)
has image EXACTLY
  {(u,v) in Z^2 : v == L u mod g}.                       (1)
Equivalently, if the exact integer cofactor sum sum_i b_i Q_i equals u, the simultaneous rational inverse sum sum_i b_i/a_i ranges through exactly u+(g/L) Z, with every value attained by some integer coefficient vector. In particular
  B dot ker_Z(Q)=g Z.                                  (2)
This is an exact saturation, not merely a necessary congruence.

Proof. The containment is immediate from L Q_i=(G_i+1)B_i and g|G_i. It remains to show that the rank-two image has index g. For a rank-two integer matrix the index of its column lattice in Z^2 equals the gcd of all 2x2 minors (Smith normal form, or the elementary unimodular row/column reduction). The minors here are
  D_ij = Q_i B_j-Q_j B_i = L (G_i-G_j)/(a_i a_j).      (3)
They are nonzero for i != j, since G_i is strictly monotone. The expression is an integer by its first definition, even when the two erasures share a large prime.

If a prime ell does not divide L, all a_i and L are ell-units, so the minimum ell-valuation of the minors is exactly that of the gcd of the factorial differences G_i-G_j. Every difference is divisible by G_0, whereas the first two adjacent differences are N G_0 and (N+1)^2 G_0, whose gcd has absolute value g. Thus the minimum is v_ell(g).

Now let p|L. It is an exterior prime for at least one selected row, so p>N and p does not divide c or g. Choose i attaining H=v_p(L)=v_p(a_i)>0. Then n_i!+c ==0 mod p and hence G_i ==-1 mod p. There exists j with G_j not congruent to -1 modulo p: otherwise the first two consecutive rows would both satisfy this congruence, which together with G_1=(N+1)G_0 would imply p|N, impossible since p>N. The row j has p not dividing a_j. In (3) the p-valuation of L/a_i a_j is now zero, and G_i-G_j is a p-unit. Hence one minor is a p-unit. This proves that the gcd of the minors is exactly g. The lattice on the right of (1) has index g as the kernel of the surjective map (u,v) --> v-Lu mod g. Its contained sublattice with the same index equals it. This proves (1)-(2).

The auxiliary fact gcd(Q_i)=1 also follows from (1). Independently, for any two consecutive sufficiently large rows the gcd of G_i+1 and G_{i+1}+1 divides n_i, by subtracting (n_i+1)(G_i+1) from G_{i+1}+1. Every prime ell dividing n_i has v_ell(n_i!)>v_ell(c), so G_i is divisible by ell and G_i+1 is an ell-unit. Thus the adjacent normalized rows, and hence Q_i,Q_{i+1}, are coprime. This explains exact primitivity without the index computation.

## 2. A genuine short/long relation-lattice split

Let Lambda=ker_Z(Q) and Lambda0=ker_Z(Q) intersect ker_Z(B). These have ranks k-1 and k-2, respectively. Their quotient is infinite cyclic by (2), with exact marker B dot b /g. All the following size bounds are unconditional, and do not presume any rare-owner theorem.

Write A=max a_i and X=n_{k-1}. Let e_i denote the standard coordinate vectors. Define for i=0,...,k-2
  v_i = a_{i+1} e_{i+1}-(n_i+1)a_i e_i.
Direct recurrence gives
  Q dot v_i=-n_i,  B dot v_i=-L n_i.
Consequently, for i=0,...,k-3,
  w_i = n_{i+1} v_i-n_i v_{i+1} lies in Lambda0.       (4)
The w_i are linearly independent because the first nonzero coordinate of w_i is i with nonzero coefficient. Each has support in just three consecutive rows and Euclidean norm O(A X^2). Thus all k-2 successive minima of Lambda0 in its real span are O(A X^2), with an absolute implied constant.

Let B_perp be the orthogonal projection of B to the real hyperplane Q^perp; it is nonzero since the vectors are independent. For every b in Lambda\Lambda0,
  ||b||_2 >= g/||B_perp||_2,                          (5)
because B dot b is a nonzero integer multiple of g. Conversely, by (2) some b* in Lambda satisfies B dot b*=g. Its component perpendicular to Lambda0's real span, inside Q^perp, is exactly b_min=g B_perp/||B_perp||_2^2, of norm g/||B_perp||_2. Subtract b_min from b*: the difference belongs to span_R(w_i). Round the coefficients of that real linear combination to nearest integers, and subtract the rounded combination of w_i from b*. The resulting integer vector b still satisfies Q dot b=0 and B dot b=g, and has distance <=(1/2)sum ||w_i||_2 = O(k A X^2) from b_min. Orthogonality gives the slightly sharper square-sum bound, though the triangle inequality suffices. Thus the smallest norm of an actual relation outside Lambda0 is between
  g/||B_perp||_2  and  g/||B_perp||_2 + O(k A X^2).  (6)
The same adjustment works for any specified (u,v) in (1): take one integral preimage, project to the affine plane point of minimum norm with these two prescribed linear values, and adjust the difference by rounded w_i. Hence there is an integral preimage within O(k A X^2) of the least-norm real preimage.

If g/||B_perp||_2 is much larger than A X^2, the full lattice Lambda has k-2 short linearly independent relations, but its final successive minimum is at least g/||B_perp||_2. If the ratio is much larger than k A X^2, the final minimum is (1+o(1))g/||B_perp||_2 by adjoining the vector in (6) to the k-2 short vectors (4). This is an exact sharp-scale obstruction to finding a small additive relation that fails the earlier inverse transfer: such a relation exists, but its norm is forced enormous, and the order of that enormous threshold is known.

### Linear owner band example

Fix C0>1,C1>=1. Suppose X<=n_i<=C0 X (rename X here as the lower scale), and every erasure is a_i=p_i^2 for actual exterior primes p_i<=C1 X. In particular a_i ~ X^2 uniformly, including repeated p_i. Prime number theorem, or the weaker elementary Chebyshev theta bound, gives
  log L = 2 sum_{p distinct chosen} log p = O_C1(X).
On the other hand log g = N log N-N+O_c(log N) is of order X log X, hence g/L grows like exp((1+o(1))N log N) and is bigger than every fixed power of X.

Uniformly, ||B_perp||_2 is comparable to sqrt(k) L/X^2. To see this, B_i are all comparable to L/X^2, whereas |Q_{i-1}|/|Q_i|=O_C1,c(1/X) by the factorial ratio and comparable a_i. Thus the unit vector in the Q direction has its last coordinate of absolute value 1+O(X^-2), and all its earlier coordinates have a sum of absolute values O(1/X). As a result
  ||B_perp||_2^2 = sum_{i<k-1} B_i^2 + O(B_max^2/X),
which is comparable to k L^2/X^4 for k>=3. Formula (6) therefore proves that the last minimum is comparable to
  g X^2/(L sqrt(k)),
and the sharper expression (1+o(1))g/||B_perp||_2 itself also holds. The k-2 earlier minima are O(X^4). This conditional-on-actual-full-block structural statement is not a prohibition of all such blocks.

## 3. LCM, not support product, in the earlier polynomial relation transfer

For arbitrary rows n_i>=N and exterior erasures a_i, retain Q_i=(n_i!/c_i+1)/a_i with possibly varying fixed or growing integral nonzero shifts c_i dividing n_i!. Let M be a positive integer dividing every integer n_i!/c_i. Let P(Y_1,...,Y_k) be an integer polynomial. For each monomial Y^alpha in its support write D_alpha=prod a_i^{alpha_i} and take
  A_P=lcm_{alpha in supp P} D_alpha.
Then A_P P(Q_1,...,Q_k) and A_P P(1/a_1,...,1/a_k) are integers, and they are congruent modulo M: for each monomial, multiplying by A_P clears the denominator and the numerator product prod(1+n_i!/c_i)^{alpha_i} is 1 modulo M. Hence if P(Q)=0 and
  ||P||_1 A_P < M,
the integer A_P P(1/a_i) is divisible by M but its absolute value is less than M, since a_i>=1. It is zero. The same argument bounds the distance from any exact integer target if one includes that target as a constant polynomial coefficient.

This replaces the earlier denominator product bound prod_i a_i^{deg_i P} by the actual lcm across monomials. For repeated exterior p^h erasures, this can be drastically smaller and permits completely unrestricted numbers of rows/support. In particular, for arbitrary many actual rows n_i>=X with all chosen p_i<=CX and a_i=p_i^2, total degree d gives A_P|L^d, where L=prod_{p chosen}p^2. Thus log A_P <= (2C+o(1))d X by PNT. For fixed nonzero c, shifts identical, M=|floor(X)!/c| has log M=(1+o(1))X log X. For every fixed eta>0, the transfer holds uniformly whenever
  log||P||_1 + (2C+eta)d X < (1-eta)X log X
for large X. There is no restriction on the number of actual rows or monomials beyond this norm budget. The same works for bounded variable c_i dividing the bare factorial after choosing their common modulus; no dependence on the number of rows beyond the maximum prime valuation of the shift.

In particular any exact integer linear relation of bounded coefficients on the full actual linear-band owner cofactor graph, including repeated owner primes, satisfies sum b_i/p_i^2=0 (or with a constant term, the corresponding exact rational relation). Reducing after multiplication by the LCM shows each prime-group coefficient sum is 0 modulo p^2. For consecutive rows section 1 gives the EXACT modulus beyond this small-coefficient restriction: even the larger rational values g/L times arbitrary integers really occur, and section 2 determines the first norm scale where they occur.

## 4. Scope and capacity barrier

The earlier direct transfer / distinct-pole argument ruled out short linear relations by clearing a product of all active owner denominators. The lcm refinement permits the whole linear-prime graph, and (1) shows the exact integer image, including converse, not only necessary congruence. It does not force a relation in the required small coefficient range: (6) proves that the missing relation must actually be huge even though the other k-2 relation directions have explicit polynomial-sized generators.

A tempting attempt to derive owner rarity is to pigeonhole many short sums of Q_i and exploit the extra congruence for each prime group. However a fixed common factorial modulus capable of recovering all residues needs log M at least log L. In a descending archimedean enumeration, the extra entropy benefit of fixing a prime group's final coefficient modulo p^2 rather than through the factorial growth interval is only log(p^2/n_i), below that group's log(p^2) modulus cost. The exact image and short/long lattice split above make this particular barrier transparent; a generic entropy contradiction would need further information, such as genuinely independent constraints beyond the linear inverse marker. This capacity comparison is an explanation, not a theorem ruling out all other additive methods.

No statement is made about the frequency of actual owners. Generic arbitrary isolated p^2|n!+c and squarefree-infinitude remain open in this work.

## 5. Exact formal polynomial image and saturation at every degree

Return to the consecutive fixed-c setup of sections 1–2, and put A_i=n_i!/N! and t_0=G_0=N!/c (signed, nonzero). Use a formal rational parameter T and affine forms
  L_i(T)=(A_i T+1)/a_i.
Their literal evaluation at T=t_0 is Q_i, and their inverse specialization at T=0 is 1/a_i. Set Z=(T-t_0)/L and C_i=A_i B_i. Then L_i(T)=Q_i+C_i Z exactly, and B_i=L Q_i-t_0 C_i. It follows immediately from the exact minor gcd of section 1 that the 2xk integer matrix with rows Q,C has minor gcd one: every corresponding minor for Q,B is -t_0 times that for Q,C. Consequently the map b --> (Q dot b,C dot b) surjects Z^2. In particular there are integral linear combinations of the L_i(T) giving respectively the literal constant polynomial 1 and the formal variable Z.

Therefore the ring generated by the actual affine forms over Z is EXACTLY Z[Z]. More precisely the additive group of their integral polynomial expressions with total degree at most d maps onto all integer polynomials in Z of degree at most d, with no loss of degree: every power Z^j is the j-th power of one integral linear combination producing Z, and constants are allowed. Conversely each integral polynomial expression is visibly an integer polynomial in Z of at most that degree.

For every d>=1 let
  u=P(Q_i),  v=L^d P(1/a_i),  P in Z[Y_0,...,Y_{k-1}] of total degree <=d.
The set of attainable pairs (u,v) is EXACTLY
  {(u,v) in Z^2 : v == L^d u mod g}.                   (7)
In fact by the preceding image ring theorem write the induced polynomial as sum_{j=0}^d b_j Z^j, with arbitrary integers b_j. Its actual value is u=b_0 whereas its inverse value times L^d is
  v=L^d u+sum_{j=1}^d b_j (-t_0)^j L^{d-j}.
All primes dividing L are exterior to the first row, so gcd(t_0,L)=1. Hence the gcd of the d integers (-t_0)^j L^{d-j} is exactly |t_0|=g (already the first and last suffice when d>=2, while d=1 is immediate). Bézout's identity with unrestricted integer b_j proves both directions of (7).

Thus the earlier inverse transfer modulus g is not only exact for linear relations: at every total degree the paired actual/inverse image is saturated with the full L^d denominator. For example, there exists an integral polynomial P of total degree at most d satisfying P(Q)=0 and P(1/a_i)=g/L^d, although this existence theorem does not control its coefficient height. No stronger divisibility modulus can be universally required of these pairs without putting additional restrictions on the polynomial, the coefficients or the arithmetic. The polynomial coefficient-norm threshold in section 3 is a sufficient smallness criterion; (7) is exact at unrestricted norm, not an assertion of its sharpness in coefficient norm as d grows.

More specifically the ideal of integral polynomial expressions whose formal restriction vanishes is generated by affine integral relations: choose one integral combination of the L_i giving Z and call the corresponding linear form in Y variables W(Y). Every Y_i can then be reduced modulo the affine polynomials Y_i-Q_i-C_i W(Y) to Q_i+C_i W(Y). Any expression P is congruent modulo these generators to P(Q_i+C_i W(Y)), an integer polynomial in W. Under formal substitution W maps to Z, so this last polynomial vanishes identically exactly when its coefficients are zero. This establishes the equality of the formal kernel ideal with the ideal generated by these affine relations. The kernel of actual evaluation is obtained by additionally adjoining W(Y), since the actual point corresponds to Z=0 and every P with P(Q)=0 restricts to an integer multiple polynomial of Z. This distinction is a precise algebraic version of the short/long lattice phenomenon: the formal affine identities include the easy local recurrence relations, whereas the extra parameter equation is the direction whose least-degree-one coefficient scale is exponentially large in the linear owner band.
