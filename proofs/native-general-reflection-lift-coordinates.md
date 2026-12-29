# Native reflection coordinates across arbitrary base lifts

*AI-assisted supplementary note, December 2026. This extends the actual native reflection theorem to arbitrary orders and bases, and gives a true lift-identification map without requiring the unknown base in its coefficients. No priority or owner-rarity claim.*

Let p be odd, beta in F_p^* of exact order N>=3. Then N divides p-1. Let theta in Z_p be its Teichmuller lift. For every x in Z_p put a=theta(1+p x). For physical exponents z=1..N-1 define the normalized principal log and reflection defect
  T_a(z)=log_p(1-a^z)/p,
  H_z(x)=T_a(N-z)-T_a(z).
The inputs are units since beta^z!=1.

## Exact universal coordinate theorem

Define D by interpolation on 1..N-1 over F_p:
  D(z)=z+N/(beta^z-1).
Then D is odd about N/2, with degree at least floor((N-1)/2) except when N=4,p=5,beta=2 (when D is zero); its degree is at most N-3 for N even, and N-2 for N odd. At most O(sqrt N) physical nodes have D(z)=0. More generally its agreement with any polynomial of degree <=k has at most O(sqrt(max(1,k) N)) nodes, and its graph has additive energy O(N²).

Proof. The reflection value identity uses beta^(N-z)=beta^(-z); D(N-z)=-D(z). Reflection preserves all physical nodes, so the unique interpolant, of degree <=N-2, is centered odd. If its degree is below floor((N-1)/2), set m=max(1,deg D). For N>=5, 2(m+1)<=N-1, and the exponential-polynomial sequence (beta^z-1)(D(z)-z)-N is annihilated by the order-2(m+1) recurrence (S-beta)^(m+1)(S-1)^(m+1) with unit constant. Its N-1 consecutive physical zeros would force the index-zero value -N to vanish, impossible. For N=3,4, the lower bound is 1. If D were identically zero, D(1)=0 gives beta=1-N, while D(N-1)=0 follows by reflection. For N=3, beta=-2 and beta²+beta+1=3, impossible p>N. For N=4, beta=-3 and beta²+1=10, forcing p=5 (p>4); beta=-3=2 mod5, indeed D values are zero at z=1,2,3! This last case is a genuine exception. For N=4 and p=5 the polynomial is zero. In every other N=4 case the degree is 1.

The agreement and graph estimates follow exactly as in Theorem 4 of the [native reflection note](dyadic-native-actual-all-depth-wild-reflection.md), replacing 2 by beta and 2r by N; those proofs use only exact residue order N. In particular they apply even to the small exceptional zero polynomial (the constants are absolute).

For every physical node with D(z)!=0, H_z:Z_p -> Z_p is a bijective isometry. Its power series has no constant term, linear coefficient a unit reducing to -D(z), and all higher coefficients divisible by p. To see this, for k=z or N-z write
  (1-a^k)/(1-theta^k)
   =1-(theta^k/(1-theta^k)) [(1+p x)^k-1].
The coefficient of x^j in the bracket is divisible by p^j. The logarithm divided by p gives linear coefficient -k theta^k/(1-theta^k); all degree >=2 coefficients are divisible by p because a degree-j term in the logarithmic expansion has valuation >=j-v_p(i)-1 for summation index i<=j, positive for j>=2, p odd. These valuations tend to infinity with j, so the series and its coefficientwise divided differences converge everywhere on Z_p. The Teichmuller reference H_z(0)=0 because (1-theta^(N-z))/(1-theta^z)=-theta^(-z) is a root of unity. Reduction of the linear coefficient gives -[(N-z)beta^(-z)/(1-beta^(-z))-z beta^z/(1-beta^z)]=-D(z). Thus H_z(x)-H_z(y) is (x-y) times a unit when D(z)!=0. Reduction mod p is a nonzero scalar, and every digit lifts uniquely; this proves both compatible finite bijections and the bijective isometry on Z_p.

Consequently all but O(sqrt N) reflection pairs are individually sufficient exact coordinates of the actual base lift parameter x, given only the residue beta. For a non-Teichmuller lift with exact h=v_p(a^N-1), the identity (1+p x)^N=a^N and p∤N imply v_p(x)=h-1. The full normalized reflection function therefore recovers the exact owner depth h and the actual normalized cofactor (a^N-1)/p^h to every desired precision, from any good pair. In particular, if N is even, the native plus row a^(N/2)+1 has the same exact h (the other factor a^(N/2)-1 is a unit), and its actual cofactor is recoverable by the unique square-root branch congruent to -1 mod p. If N is odd, this is directly the native minus row a^N-1. The exceptional N=4,p=5,beta=2 or beta=-3 has no good reflection nodes; the general almost-all statement is an asymptotic in N and requires N>=5 for a guaranteed good node. For N=4,p=5,beta=3 the values D(1)=1+4/2=3 mod5, so this residue is not exceptional.

For a physical node set, the entire interpolant of H_z(x) over Z_p has at its first nonzero precision the coefficient vector -x D mod p^h (precisely H_z(x)=-x D(z) mod p^h), provided v_p(x)=h-1. Thus the odd high-degree signal and all-depth actual-owner recovery apply uniformly across arbitrary positive integer bases. Different base lifts in the same residue class have exactly distinguishable reflected profiles at all good nodes, not merely a necessary identity for a known base.

The all-divisor norm affine parameter count from Theorem 3 of the linked note also holds for any N>=3, requiring only that p be odd and N|p-1. Its proof is unchanged: the number of even characters is phi(N)/2; all prime anchors fix the trivial coordinates. No restriction on the parity of N is required.

## Multi-shift first-depth rigidity

Let a_1,...,a_t be pairwise distinct shifts modulo N, and c_1,...,c_t nonzero field coefficients. On physical z for which all shifted exponents z+a_i belong to 1..N-1 (or on the full cyclic group excluding the shifted poles, using the periodic profile below), put
  W(z)=D(z)-z=N/(beta^z-1).
For every b in F_p, the equation
  sum_i c_i W(z+a_i)=b
has at most t solutions modulo N. Indeed, with X=beta^z it is the rational equation sum_i N c_i/(beta^a_i X-1)=b. Multiplication by the t distinct linear denominators yields a polynomial of degree <=t; it is not identically zero because at every pole the corresponding nonzero term has a nonzero residue while all other terms are regular. Distinct exponents give distinct X. The same assertion holds for shifted D in place of W whenever sum_i c_i=0 on the non-wrapping physical range, since the remaining linear term sum_i c_i a_i is a constant. Thus every bounded-order nontrivial finite-difference relation on distinct shifts of the normalized first-depth drift has bounded multiplicity, including an order-k forward difference when k<N and shifts 0,...,k (all binomial coefficients nonzero mod p because k<p). After scaling by the nonzero cofactor digit -x/p^(h-1), it also holds for the actual normalized drift modulo p at first depth, with the same bound. This is an exact arithmetic restriction beyond just excluding low-degree polynomial profiles.

## Gowers cancellation of the first-depth rational drift

Write e_p(u)=exp(2 pi i u/p). Extend W on the cyclic group Z/NZ by any value at zero. For every nonzero scalar lambda in F_p and every fixed positive integer k (put t=2^k), the unit-modulus function F(z)=e_p(lambda W(z)) satisfies
  ||F||_(U^k)^(2^k) <= C [2^k sqrt(p)+4^k]/N
with an absolute constant C. In particular all fixed-order Gowers norms tend to zero whenever N/sqrt(p) tends to infinity. This is a theorem about the rational part of the physical first-depth reflection defect after removing its known linear term, not the arbitrary underlying even phase.

Proof. For t distinct shifted residues and arbitrary nonzero coefficients c_i, the rational function R(X)=sum_i c_i N/(beta^a_i X-1) has exactly t distinct simple poles, no pole at zero or infinity. Put m=(p-1)/N. The map y->y^m sends F_p^* onto <beta> with each fiber of size m. The composed rational function R(y^m) has exactly tm distinct simple poles: y^m=beta^(-a_i) each has m roots, derivative m y^(m-1) is nonzero there, and poles from distinct i do not overlap. Its additive character is nondegenerate, since an Artin-Schreier function S^p-S plus a constant cannot have a simple pole. The classical Weil bound for additive character sums of rational functions (simple-pole case, e.g. the additive case of Cochrane's [exponential sum bound](https://www.math.ksu.edu/~cochrane/research/stepmix.pdf)) is O(tm sqrt(p)) with an absolute constant, since each pole contributes conductor 2 and infinity is regular. Removing y=0 adds at most one. Dividing by m gives O(t sqrt(p)) over the subgroup, excluding shifted holes.

Use the usual normalized cube definition of U^k on Z/NZ. For a fixed tuple h_1,...,h_k of cube shifts, if the t vertices a_omega=sum omega_i h_i are all distinct modulo N, the product of the F(z+a_omega) with alternating conjugations has phase R(beta^z) with exactly t nonzero coefficients +/-lambda. Its normalized average over z is O((t sqrt(p)+t)/N), allowing the at most t shifted holes. If two cube vertices collide, the average has absolute value at most one. For each distinct pair omega,omega', equality of vertices is a linear equation in h_i with at least one coefficient +/-1, so it holds for exactly 1/N of all shift tuples. A union bound gives collision proportion <= t(t-1)/(2N). Averaging proves the claimed Gowers estimate (the cube average itself is nonnegative). The same estimate holds for the rational part of the normalized actual first-depth drift, since the actual cofactor scalar is nonzero. This is nontrivial only in the stated rank regime.

## Two fixed small rational anchors suffice

In fact, away from the exceptional N=4,p=5,beta=2, at least one of the two physical nodes z=1,2 is a good reflection coordinate. If D(1)=0, then N=1-beta mod p. Since beta has order N>=3, beta+1 is nonzero. Substitution gives
  D(2)=2+(1-beta)/(beta²-1)=(2 beta+1)/(beta+1).
If this too is zero, beta=-1/2 and N=3/2 mod p, so N=(p+3)/2 as an integer between 3 and p-1. This is strictly larger than (p-1)/2; a divisor N of p-1 in that range must equal p-1, forcing p=5,N=4,beta=2. Conversely at that tuple both D(1),D(2) vanish and D is zero by reflection. Thus the choice between the two small anchors is always enough, and is explicitly determined by beta and N.

For the actual integer base 2 with p>=7, if N<p-1 then D(1)=N+1 is nonzero, so the first anchor alone gives
  v_p(log_p(2^(N-1)-1)) = v_p(2^N-1).
Here T_2(1)=log_p(-1)/p=0. For the primitive-order case N=p-1, D(1)=0 but D(2)=5/3 mod p is nonzero, so the second rational anchor gives exactly
  v_p(log_p((2^(N-2)-1)/3)) = v_p(2^N-1).
All ratios are p-units; signs inside the logarithms are immaterial. These logarithmic valuations are actual exact valuations, not just lower bounds, by the isometry H_z and v_p(x)=h-1. Moreover each one recovers the normalized row cofactor digit at arbitrary depth using only the residue and this one anchored rational logarithm. For even N they recover the same exact depth of the native plus row 2^(N/2)+1, and for odd N the actual native minus row. This connects the native contact to a specific ordinary neighboring Mersenne expression without any assumption on the other prime factors of the native row.

A longer actual-rational anchor bank follows without character sums. Fix an integer base b>=2 and put beta=b mod p with exact order N>=3, k=(p-1)/N. For any physical z with z(b^z-1)<N, the condition D(z)=0 would imply
  p divides k z(b^z-1)-1.
Indeed multiply z(beta^z-1)+N=0 by k and use kN=p-1. The displayed nonnegative integer is strictly less than p, so it must equal zero. This happens only when k=z=1,b=2. Consequently, apart from this explicit primitive-order exception, every initial exponent z satisfying z(b^z-1)<N is a good reflection coordinate. For fixed b, this includes a block of length log_b N-log_b(log_b N)-O(1) as N tends to infinity. Each associated actual rational number
  (b^(N-z)-1)/(b^z-1)
then has logarithm of exact p-adic valuation h, and the normalized log separately determines the actual base lift to all depths. The denominator is an actual integer of controlled size (<N/z), and the numerator is a physical neighboring minus row. This is a simultaneous anchor family growing logarithmically with the native order, even if the unconstrained even wild phase has arbitrary degree.

## Scope

These structural results distinguish an actual lift from every other lift at the full contact depth and work for dense arbitrary-degree profiles. They do not give a generic restriction on the existence of a native Wieferich contact at a particular fixed integer base. Erdős #1102 remains open.
