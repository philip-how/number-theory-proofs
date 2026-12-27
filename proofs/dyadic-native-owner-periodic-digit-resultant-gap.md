# Exact base-radical digit cycles and resultant-depth gaps at actual native square owners

*AI-assisted proof, 27 December 2026.* Let p be an actual native square owner, N>=1, m=2N=ord_p2, p=1+m t, h=v_p(2^N+1)>=2. Let theta=2^(1/p), L=Q(theta), Lambda=Z[theta], O=O_L, f=1+theta^N, A=2^N+1. Standard pure-field local normalization gives [O:Lambda]=p and O=Lambda+Z omega, omega=(theta-2)^(p-1)/p; there are two degree-one p-primes P1 and P2 with e=1,p-1 respectively. Theta reduces to 2 at both. Omega reduces to 0 at P1 and -1 at P2 (see the [trace-lattice proof](dyadic-native-square-owner-integral-trace-lattice.md)). These results need h>=2, not that the owner is unique.

The [companion house estimate](dyadic-native-owner-integral-separator-house.md) proves uniform archimedean size lower bounds for every integral element in a nontrivial index-p coset.

## Explicit periodic base-theta representatives and short resultant numerators

Choose a nonzero coset j modulo p and take its unique representative gamma_j in the coefficient box (-1,0)^p: write gamma_j=(1/p) sum a_k theta^k, where each a_k in {-p+1,...,-1} represents j 2^-k modulo p. Extend the integer sequence a_k periodically of length m=ord_p2=2N; note a_(p-1)=a_0 since p-1=m t.

The principal ideal (theta) has norm2, unique prime above2. Define digit d(gamma)∈{0,1} its residue modulo (theta), and division map T(gamma)=(gamma-d(gamma))/theta, an integral element. Since p odd and theta vanishes mod(theta), for our numerator form d=a_0 mod2. Dividing by theta and using theta^p=2 rotates numerator coefficients left and sets the final coefficient to (a_0-p d)/2. This integer lies again in {-p+1,...,-1}, and modulo p is a_0/2, so equals a_1=a_p. Thus T gamma_j=gamma_(j/2). This gives a genuine period exactly m (the coset cycles with that order, all j nonzero). After N steps, T^N gamma_j=gamma_-j, and by complementing all negative coefficients
gamma_j+gamma_-j= -sum_{k=0}^{p-1}theta^k=-1/(theta-1).
Here theta-1 is a global unit of norm1 because its norm is (-1)^p(1^p-2)=1.

Let d_k∈{0,1} be the successive first N digits, D_j(X)=sum_{k=0}^{N-1}d_k X^k, and E_j(X)=(X-1)D_j(X)-X^N. Then E_j is a nonzero signed binary difference polynomial of degree at most N with all coefficients in {-1,0,1}. Iterating T gives T^N gamma_j=theta^-N(gamma_j-D_j(theta)), so the complement identity yields
( theta-1)(1+theta^N) gamma_j=E_j(theta).
In particular the actual f ideal divides E_j(theta) in O for every nonzero j, even at both p branches.

The scalar numerator recurrence is a_k=2 a_(k+1)+p d_k. Unroll N steps, noting a_N=-p-a_0 since 2^-N=-1 modp and both are negative representatives:
a_0=2^N(-p-a_0)+p D_j(2).
This gives
E_j(2)=D_j(2)-2^N=(A/p) a_0.
Hence these p-1 short signed-difference polynomials have rational evaluations exactly the nonzero negative multiples -u A/p, 1<=u<p. Every evaluation has p-valuation h-1, while Norm(E_j(theta))=A Norm(gamma_j) has p-valuation at least h (and is an integer multiple of A). At all ordinary companions q, its rational evaluation has at least the original valuation, with equality when q does not divide a_0. For the particular a_0=-1 we have E_j(2)=-A/p, squarefree if the owner p is the sole depth-two factor of A.

This does NOT construct squarefree numbers 2^n+1 at a different exponent. It explicitly relates the exact owner p to short binary periodic words whose rational evaluation loses one p-power and whose algebraic resultant retains it via splitting between the two normalized ideal branches. In particular a resultant argument using only that E_j(2) is a multiple of A/p cannot yet rule out the situation; there is no established sufficiently small signed Hamming-weight bound for one of these words, and arbitrary multiples may have high weight. No singleton exclusion claim.

## Exact resultant-depth gap for at least half the cosets

The residues of gamma_j at the two p-branches can be computed explicitly from the digit polynomial. Let theta_0 be the Q_p root of 2, and a=-theta_0^N∈1+p Z_p. Then A=1-a^p, f(theta_0)=1-a, so A/f(theta_0)=sum_{k=0}^{p-1}a^k ≡p mod p² (expand a≡1 modp, sum k divisible by p, p odd). Hence f(theta_0)/(A/p)≡1 modp. We also know v_p(theta_0-2)=h-1. Taylor f(theta_0)=A+N2^(N-1)(theta_0-2)+O((theta_0-2)^2), so dividing by A/p of depth h-1 and reducing gives (theta_0-2)/(A/p)≡-2/N modp, since A/(A/p)=p and 2^N≡-1. In the relation gamma_j=E_j(theta)/((theta-1)f(theta)), reduce at the linear branch P1 using E_j(2)=(A/p)a_0. This gives
R_j=gamma_j(P1) ≡ a_0 - 2 E'_j(2)/N modp.
At the ramified branch P2 the residue differs by -j=-a_0 modp from P1 because the index coset generator omega has residues 0,-1. Thus
R'_j=gamma_j(P2) ≡ -2 E'_j(2)/N modp.
Equivalently derive the latter by Taylor at P2, where f has val1 and the constant E_j(2) has val (h-1)(p-1)>1. In these formulas both branch residue fields are canonically F_p.

The complement relation gamma_j+gamma_-j=-1/(theta-1) gives R_j+R_-j=R'_j+R'_-j=-1. For j not congruent ±1, if R_j=0 then R_-j=-1 and R'_-j=-1+j≠0; if R'_j=0 then R_j=j and R_-j=-1-j≠0 and R'_-j=-1. Hence in each of the (p-3)/2 pairs {j,-j} excluding ±1, at least one representative is a unit at BOTH p-prime branches (possibly both representatives). Its rational norm has p-valuation0, so for at least (p-3)/2 distinct binary words E_j we have the exact gap
v_p(E_j(2))=h-1, v_p( N_L/Q E_j(theta))=h.
This is an actual resultant-depth gap, not merely inequality. As a finite diagnostic, independent exact residue loops for the known W prime p=1093, N=182 gave both branch residues nonzero for 1091 of the 1092 representatives; unique P1-zero at a_0=-629 (P2 residue 629, E'_j(2)≡690), no P2-zero. The formula can be computed without algebraic approximations by E'_j(2)=D_j(2)+D'_j(2)-N2^(N-1) modp. This example not a native odd-prime-rank case, but satisfies the exact hypotheses p>2N, ord_p2=2N. No claim all words have exact valuation, nor any singleton exclusion.
