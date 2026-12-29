# Native dyadic wild log interpolation: exact high-degree first-depth signal

*AI-assisted research note, 29 December 2026. No priority claim. The statements describe necessary exact local structure of actual native owners, not a proof of squarefree infinitude.*

Let p be an odd prime, ord_p(2)=2r, r>=3. Let h=v_p(2^r+1), U=(2^r+1)/p^h (an integer unit at p). This is an actual base-2 native owner, including arbitrary composite r. The interpolation results below detect the exact local contact depth and its normalized ordinary cofactor from arbitrary-degree physical profiles, not just low-degree trial profiles. They do not bound the number of such owners or resolve fixed-shift squarefree infinitude.

## Theorem 1 (exact odd coefficient depth and cofactor readout)

For each integer z in 1..2r-1 define
  T(z) = log_p(1-2^z)/p in Z_p,
where log_p is the additive p-adic logarithm on units, extended by zero on Teichmuller roots. Every 1-2^z is a unit at p. Let P be the unique polynomial in Z_p[Z] of degree <=2r-2 agreeing with T on these nodes. The Vandermonde determinant is a unit because p>=2r+1. Let
  Delta(Z)=P(2r-Z)-P(Z).
Then all coefficients of Delta are divisible by p^(h-1). There is an explicit nonzero polynomial D in F_p[Z], depending only on r,p and the residue 2, such that
  Delta(Z) / p^(h-1) = (U/r) D(Z) mod p,
  D(z)=z+2r/(2^z-1) for z=1..2r-1.
The polynomial D is odd about r, has degree <=2r-3, and degree >=r-1. In particular if r is odd its degree is >=r. Some centered odd coefficient of P of degree at least r-1 has valuation exactly h-1. The minimum valuation of all centered odd coefficients of P equals h-1. Thus p is a square owner exactly when every centered odd coefficient of P is divisible by p, and the exact h and U mod p can be recovered from the odd coefficient vector of the arbitrary-degree actual profile.

Proof. Let theta be the unique Teichmuller root congruent to 2 modulo p, of exact order 2r. Since theta^r=-1, (2/theta)^r=-2^r=1-p^h U. The subgroup 1+pZ_p has no prime-to-p torsion and raising to r is invertible there; the binomial expansion gives
  2/theta = 1-p^h U/r mod p^(h+1).
For every physical exponent z, write T*(z)=log_p(1-theta^z)/p. Since 1-theta^z is a unit, expanding the quotient of 1-2^z by 1-theta^z gives
  T(z)=T*(z)+p^(h-1)(U/r) z 2^z/(1-2^z) mod p^h.
Indeed log(1+x)=x mod p^(h+1) for x in p^h Z_p, including h=1, as p is odd.
The reference profile satisfies T*(2r-z)=T*(z) exactly, because the ratio (1-theta^(-z))/(1-theta^z)=-theta^(-z) is a root of unity. Its unique interpolant P* is centered even, since both reflected polynomials coincide on the entire physical node set. Define R to be the unique F_p-interpolant of z 2^z/(1-2^z). The unit interpolation determinant transfers the pointwise logarithmic congruence to all polynomial coefficients:
  P=P*+p^(h-1)(U/r) R mod p^h.
Here any integral lift of R suffices. Taking reflected differences yields D(Z)=R(2r-Z)-R(Z) and the stated formula; substitution of y=2^z gives (2r-z)/(y-1)+zy/(y-1)=z+2r/(y-1). It is centered odd (p odd), hence degree at most 2r-3.

Suppose deg D<=r-2 and put m=max(1,deg D), taking m=1 also if D=0. Then m<=r-2. The bi-infinite exponential-polynomial sequence over F_p
  E(z)=(2^z-1)(D(z)-z)-2r
is annihilated by (S-2)^(m+1)(S-1)^(m+1), where S is the forward shift. This follows by successive polynomial differences, since the two pieces are polynomial times 2^z and polynomial times 1. The recurrence has order 2(m+1)<=2r-2 and nonzero constant coefficient, so any run of at least that many zeros forces all terms zero, including backwards. Yet E vanishes at the 2r-1 consecutive physical nodes by the interpolation formula, while E(0)=-2r != 0 mod p. Contradiction. Finally if P(r+X)=sum a_j X^j, Delta(r+X)=-2 sum_{j odd} a_j X^j, so its first-depth odd vector is nonzero and has a highest-degree entry at degree >=r-1. All the asserted valuations and recoveries follow. For any nonzero centered coefficient d_j of D, U/r = -2 (a_j/p^(h-1))/d_j mod p.

For prime odd r>=5 one can write M=(2^r+1)/3=p^h C, since p>=2r+1>3. The ordinary native cofactor C has the exact residue readout
  C = -2r a_j / (3 p^(h-1) d_j) mod p
for every nonzero centered d_j. This is the actual cofactor (other factors and all exact depths allowed), not a synthetic local parameter.

## Theorem 2 (complete affine parametrization of reflection, doubling norm and endpoint constraints)

For any s>=1 the unique polynomial P*_s of degree <=2r-2 over A=Z/p^s Z interpolating T*(z) mod p^s is centered even. Let
  F(Z)=prod_{j=1}^{r-1}(Z-j),
  L(P)(Z)=P(Z)+P(Z+r)-P(2Z).
Then L(P*_s)=F A_s, where A_s is a polynomial of degree <=r-1 satisfying
  A_s(r-Z)=(-1)^(r-1) A_s(Z),
  A_s(0) = (log_p(2)/p)/F(0) mod p^s.
Conversely, every such polynomial A_s determines a unique centered-even P of degree <=2r-2 satisfying the reflection, doubling norm at 1..r-1, and endpoint P(r)=log_p(2)/p mod p^s. Thus these constraints alone form a free affine space over A of dimension floor((r-1)/2). The actual Teichmuller interpolation belongs to this space; generic members need not arise from any actual logarithms.

Proof. Reflection is already proved. The exact Teichmuller norm identity is
  (1-theta^z)(1-theta^(z+r))=1-theta^(2z)
for 1<=z<=r-1. It forces L(P*_s)=0 at these nodes and division by the monic F is exact, because distinct nodes have unit differences (successive factor theorem). Since P is centered even, L(P)(r-Z)=L(P)(Z), and F(r-Z)=(-1)^(r-1)F(Z). Cancellation by monic F gives the parity of A_s. Finally L(P)(0)=P(r), and T*(r)=log_p(2)/p, while F(0)=(-1)^(r-1)(r-1)! is a unit.

To prove the converse and dimension, use Bernoulli polynomials B_j, standard with B_1(x)=x-1/2. For j<=2r-2 their coefficients have denominators prime to p: the Bernoulli recurrence uses only divisions by integers <=j+1<=2r-1<p. The B_j(Z/(2r)) for even j=0,2,..,2r-2 are a triangular basis of polynomials centered even about r. The multiplication identity
  B_j(x)+B_j(x+1/2)=2^(1-j) B_j(2x)
gives
  L(B_j(Z/(2r)))=(2^(1-j)-1) B_j(Z/r).
Each scalar is a unit in A since ord_p(2)=2r and j-1 is odd with |j-1|<2r. The output even-degree basis is centered about r/2. Hence L is an isomorphism between the two centered-even modules. For every allowed A_s the product F A_s is in its target, and the inverse provides exactly the desired P. If r is odd, A_s is centered even of degree <=r-1 with (r+1)/2 coefficients; evaluating at zero fixes one independent coordinate (the constant) and leaves (r-1)/2. If r is even, it is centered odd with r/2 coefficients; evaluation at zero fixes the linear coefficient since -r/2 is a unit, leaving r/2-1. This proves the dimension.

Here log_p(2)/p has valuation exactly h-1 and is congruent to -p^(h-1)U/r mod p^h, as follows from log(2/theta). Thus the endpoint affine space becomes homogeneous at every depth s<h. At s=h the inhomogeneous endpoint and Theorem 1's first-depth odd drift are tied to the same nonzero actual cofactor digit.

## Scope

Theorem 1 holds for any exact native depth, including h>=2 and arbitrary degree. It identifies a necessary high-degree signal at precision p^h that is absent from all lower-precision odd coefficients. Theorem 2 exactly describes the remaining arbitrary-degree even freedom allowed by the listed functional constraints, so they alone do not force actual nonexistence. In particular this is not an unrestricted singleton exclusion or a solution of Erdős #1102.

## Theorem 3 (all divisor norms: exact character parameter count)

Put N=2r and let f be a function on nonzero residue classes of Z/NZ valued in Z/p^s Z. Consider reflection f(-x)=f(x), all distribution relations
  f(x) = sum_{d y=x} f(y)
for each d|N and each nonzero x admitting a preimage modulo N, and all rational-prime norm anchors
  sum_{ord(x)=q} f(x) = log_p(q)/p    (for primes q|N).
Here ord(x) is the additive order modulo N. There is no f(0), and relations with target x=0 are deliberately omitted. The actual Teichmuller profile f(z)=log_p(1-theta^z)/p mod p^s satisfies all these relations, by factoring 1-theta^x over all preimages; the prime-order product is q by the cyclotomic polynomial at 1.

The set of solutions is a nonempty affine space over Z/p^s Z of free rank exactly phi(N)/2-1. Before imposing the rational-prime norm anchors the homogeneous reflection and distribution module has free rank phi(N)/2-1+omega(N). Thus for highly composite native rank r the all-divisor constraints can reduce the unrestricted phase dimension to much less than r/2. They also precisely account for this whole class of functional constraints: no additional linear restrictions arise from imposing composite divisors once prime divisors have been imposed.

Proof. The composite relations follow by iterating prime relations: if d=ab|N, each preimage y of x under multiplication by a is nonzero, and either has no preimages under b or has them all. In fact when x has a preimage under ab, every y under a has a preimage under b, since a b divides N and the solutions y to a y=x are a single coset modulo N/a, which is divisible by b. Summing their b-preimage identities therefore gives the ab relation.

For integral rank, first work over Z_p, then extend to the ring O of a finite unramified extension of Q_p containing all roots of unity of order |G|, G=(Z/NZ)^*. Such an extension exists because |G|=phi(N)<p, so all these roots are of order prime to p. Reflection allows only even characters chi of G. Character projections and reconstruction are integral over O because |G| is a unit. For each d>1 dividing N, restrict to nodes of exact order d, written x=(N/d)u with u in (Z/dZ)^*. In the chi-isotypic part a function on this layer is zero unless the character factors through (Z/dZ)^*, i.e. its conductor f_chi divides d; if it does, write its value as c_d chi(u), using the induced character on modulus d. This assertion follows from the transitive action of G on the layer and the stabilizer kernel of reduction to units modulo d.

Fix a prime ell with ell*d|N, and consider the distribution equation with target x=(N/d)u. If ell divides d, the ell preimages are all of exact order ell*d and are indexed by u+j*d modulo ell*d, j=0..ell-1. If chi factors through d, their contributions all equal c_(ell*d) chi(u), so
  c_d = ell c_(ell*d).
If ell does not divide d, exactly one preimage has order d, with modular index ell^(-1)u, and ell-1 have order ell*d. In a character factoring through d this gives
  (1-chi(ell)^(-1)) c_d = (ell-1)c_(ell*d).
If chi does not factor through d, but through ell*d, the preimage sum on order ell*d vanishes: the primitive indices constitute a fiber of the unit reduction map, and summing a nontrivial character of its kernel gives zero. The order-d terms are then also zero. When chi does not factor through ell*d, all terms are zero. These are all prime relations, since a nonzero target of order d has an ell-preimage exactly when ell*d divides N. In both recursions ell and ell-1 are units (ell<p). No division by 1-chi(ell)^(-1) is needed.

For any nontrivial even character its conductor f_chi is >1. The recursions freely determine all c_d (d multiple of f_chi) from one scalar c_(f_chi), by multiplying primes one at a time. They are compatible in every order: the factor associated to a first occurrence of ell absent from the conductor is (1-chi(ell)^(-1))/(ell-1); every further occurrence of that prime contributes 1/ell, and primes in the conductor contribute 1/ell for every new occurrence. Thus there is exactly one O-free coordinate per nontrivial even character, even when a factor is zero.

For the trivial character, the conductor is 1, but the order-one layer is absent. Each prime q|N supplies one independent scalar c_q. The prime-power layers have c_(q^a)=c_q/q^(a-1), and every mixed-prime layer is zero by the second recurrence. These solve every trivial-character relation and exhaust it. The rational-prime norm anchors specify (q-1)c_q=log_p(q)/p; the factors q-1 are units, and the nontrivial character sums on any prime layer vanish. Consequently each anchor independently fixes the corresponding trivial coordinate. There are phi(N)/2 even characters (N>=6, so -1 is a nontrivial element of G). This proves both parameter counts over O, at integral precision and every reduction mod p^s.

For completeness the same ranks hold as free affine spaces over the original ring. The reflection/distribution equations, with or without homogeneous anchor rows, are matrices over Z_p. Their Smith normal form has no nonzero nonunit diagonal invariant: after extension to O the explicit isotypic recursions eliminate variables using unit pivots, leaving exactly the stated free coordinates, with no residual torsion or extra mod-p kernel dimension. The rank and unit status can also be read from the ranks over Frac(O) and O/p, which coincide by the same recursions. Smith form over Z_p then gives a free solution module of the asserted rank at each precision Z/p^s Z. The actual Teichmuller logarithms yield a solution of the inhomogeneous anchor system, so translation by that solution gives the asserted affine space. This completes the proof.

Combining Theorems 1 and 3, at precisions s<h the actual native profile agrees with the affine Teichmuller one; at s=h its deviation is exactly p^(h-1)(U/r) times the fixed interpolant R. All divisor norm defects at first depth therefore have the same actual cofactor digit and no independent nuisance parameters. This does not say the resulting affine space contains only actual logarithmic profiles.

## Theorem 4 (first-depth reflection drift has low agreement with every low-degree profile)

Let N=2r and let D be Theorem 1's centered-odd defect. Uniformly over Q in F_p[Z] of degree <=k, k>=0, the number M of physical nodes z=1..N-1 at which D(z)=Q(z) satisfies
  M(M-1)/2 <= 2 max(1,k) (N-2).
In particular only O(sqrt(r)) reflection pairs remain equal at the first nonvanishing precision p^h, and the first-depth defect cannot be approximated by any polynomial of degree o(r) on a positive fixed fraction of the physical node set. The normalized actual discrepancy Delta/p^(h-1) has the same bounds since U/r is a nonzero scalar.

Proof. Put A(Z)=Q(Z)-Z. At a matching node z, A(z)!=0 and A(z)!=-N (as D(z)-z=N/(2^z-1)); the exact relation is 2^z=(A(z)+N)/A(z). If A is constant, there is at most one matching node. Otherwise let a be any positive gap, 1<=a<=N-2, and suppose z,z+a both match. Clearing denominators gives the polynomial equation
  2^a (A(z)+N) A(z+a) - (A(z+a)+N) A(z) = 0.
This is nonzero of degree exactly 2 deg(A), since the leading coefficient is (2^a-1) times the square of the leading coefficient of A and ord_p(2)=N. Thus at most 2 max(1,k) matching pairs have the given gap. Summing over gaps proves the bound. Taking Q=0 gives the asserted near-total failure of reflected equality at precision p^h, while equality holds at every precision below h.

There is also an exact bounded-difference-multiplicity assertion: for any nonzero physical gap a with |a|<=N-2 and any b in F_p, at most two pairs of physical nodes z,z+a satisfy D(z+a)-D(z)=b. Indeed putting x=2^z and u=2^a gives
  (b-a)(u x-1)(x-1) = N(1-u)x .
The two sides give a nonzero polynomial of degree <=2 (if b=a, the right side is a nonzero scalar times x and there are no matching nonzero x). Distinct valid z have distinct x. In particular the set of graph points (z,D(z)) in F_p^2 has additive energy O(r^2): for differences whose first coordinate is nonzero modulo p, at most two integer gaps in [-(N-2),N-2] can represent that coordinate, so there are at most four representations per nonzero-first-coordinate difference. The zero-first-coordinate differences are only the diagonal, with N-1 representations of difference (0,0); their contribution together with the off-diagonal sum is O((N-1)^2). This is a necessary robust spread property of the actual top-depth cofactor signal, not an estimate of the count of owners.

## Theorem 5 (all-depth recovery from almost every reflection pair)

For a physical node z put B_z=1-2^z, a p-adic unit, and N=2r. Let e=2^N-1. The exact reflection identity is
  Delta(z) = [log_p(1+e/B_z) - (z/N) log_p(1+e)]/p.
Indeed (1-2^(N-z))/(1-2^z)=-2^(-z)(1+e/B_z), and N log_p(2)=log_p(1+e).

Treat B_z as the fixed actual integer and define the map on Z_p
  G_z(u) = [log_p(1+p u/B_z) - (z/N) log_p(1+p u)]/p.
Its linear coefficient is 1/B_z-z/N = -D(z)/N mod p, and every higher coefficient is divisible by p because p is odd (p^(j-1)/j is p-integral of positive valuation for j>=2). The power series and its coefficientwise divided difference converge on Z_p; hence when D(z)!=0, G_z(u)-G_z(v) is (u-v) times a unit for all u,v in Z_p. Its reduction is a bijective scalar map, and recursively each residual digit has a unique lift. Therefore G_z is a bijective isometry of Z_p, inducing compatible bijections of every Z/p^s Z.

The actual value Delta(z)=G_z(e/p) at any such node determines e modulo p^(s+1) from precision p^s. Since 2^r≡-1 mod p and 2 is a unit, e=(2^r-1)(2^r+1) uniquely determines 2^r+1 modulo the same power (the squaring derivative at -1 is a unit). By Theorem 4 all but O(sqrt r) physical nodes have D(z)!=0. Thus almost every individual reflection pair gives exact all-depth recovery of the full native contact, not merely its first nonzero digit. This signal relation is exact for actual integer powers; it is not a probabilistic statement about the occurrence of p^2 contacts.

## Exact finite checks (illustrative, not proofs)

Direct integer modular exponentiation of (1-2^z)^(p-1) modulo p^(h+1), followed by the truncated p-adic logarithm and unit division, verified Theorem 1's reflection identity at every physical exponent for the ordinary primes p=13,17,19,29,37,41,43 and the actual Wieferich prime p=1093. For p=1093, r=182, h=2, U=101 mod 1093, the defect D has degree 361 (the maximal allowed 2r-3), with exactly one zero on the physical node set. All 363 direct reflection congruences modulo p^2 pass. The all-divisor relation matrices modulo the first prime p≡1 mod N independently verified both dimensions in Theorem 3 for all 78 even N=6,8,...,160.
