# Logarithmically sharper almost-prime phase strata by a reduced rough progression

1 January 2027. This is an elementary logarithmic sharpening of the actual cofactor phase theorem. It is valid for every proper almost-prime stratum with at least as many unused prime factors as used ones. No new polynomial exponent is claimed.

Keep the previous notation: n is a product of k distinct odd primes in [X,2X], A=-sigma a, D=ord_p(A), d=ord_p(a), g=gcd(D,n), t=omega(g)>=1, f=D/g, m=n/g. For actual p|A^n-C^(u_j), f is the exact order of A^g and C^(u_j). Thus p divides C^(u_j f)-1; for fixed p,f the gcd g is intrinsic and the residual m has one phase modulo f, a reduced class because gcd(m,f)=1.

For all fixed 1<=t<=k/2, let
    H_t=o(X^t loglog X/(log X)^(2t-1)).
Then, simultaneously on a relative-density-one bank of all k-prime-product rows, every actual contact of stratum t has true native rank d>X^t H_t. In particular one may take
    H_t=X^t loglog X/((log X)^(2t-1) w(X))
for an arbitrary diverging w(X) (within the nontrivial growing range). This gains a loglog factor over simple product splitting and a larger log gain over the unrestricted integer-spacing estimate when k is large relative to t. For t>k/2 use the preceding unrestricted phase bound, whose second term then governs the polynomial threshold.

## 1. Simple partial-product splitting

Choose any q between 0 and k-t. The residual m factors as a product of q specified primes and a remaining product of k-t-q primes. In counting possible m, fix q of its factors (e.g. the least q in increasing order); there are at most O_k((X/log X)^q) possibilities. Those factors are coprime to f because actual gcd(m,f)=1, so they can be divided out from the one m phase. The residual product has size O_k(X^(k-t-q)) and lies in a single reduced class modulo f. Integer spacing therefore gives at most
    O_k((X/log X)^q(1+X^(k-t-q)/f))
possible m for this p,f.

If d<=X^t H then f<=2H, and at each f,j the candidate prime p>X has at most O_menu(f/log X) choices. Summing the preceding estimate and dividing by the full bank size asymptotic to a constant times (X/log X)^k gives relative deletion
    O_menu,k((H/X^t+H²/X^(k-q))(log X)^(k-q-1)).
For t<=k/2 choose q=k-2t, obtaining H=o(X^t/(log X)^(2t-1)). The residual product now consists of exactly t primes >=X. This is the configuration where its additional roughness gives the loglog improvement below.

## 2. Self-contained elementary upper-bound sieve for the residual progression

Suppose f<=2H with H in the regime of the statement; thus f is at most X^t divided by a growing power of log X, for all sufficiently large X (any exponent less than 2t-1 suffices). Put M0=X^t/f, which tends to infinity uniformly. Fix the reduced residue class c mod f of the last t-prime product. The integers in that class in [X^t,(2X)^t] are c+f ell for ell in an integer interval of length O_t(M0). As all prime factors of an actual residual product are >=X, it avoids every prime <=z, where
    z=floor(M0^(1/(4t))) <= X^(1/4) < X.
For each prime q<=z not dividing f there is exactly one forbidden residue of ell mod q. For q|f the class is already coprime to q. For each squarefree e supported on primes <=z not dividing f, CRT gives one forbidden simultaneous residue mod e, whose number of occurrences in the ell interval of length L=O_t(M0) is L/e+O(1), uniformly.

For clarity the needed Selberg-bound argument is included explicitly. Let I consist of squarefree d<=z coprime to f (then all prime factors <=z), including d=1. For weights lambda_d supported on I with lambda_1=1, the number S avoiding all primes in this sieve is at most the sum over the interval of (sum lambda_d)^2, where the inner sum includes those d in I dividing c+f ell: for a survivor the sum is exactly one. Expansion and CRT give
    S <= L sum_(d,e in I) lambda_d lambda_e/[d,e]
          + O((sum_(d in I)|lambda_d|)^2).
Define G_f(z)=sum_(l in I) mu(l)^2/phi(l). Using gcd(d,e)=sum_(l|d,e)phi(l), the quadratic form on the right is
    sum_(l in I) phi(l) y_l², where y_l=sum_(l|d in I)lambda_d/d.
The constraint lambda_1=1 is equivalent by finite Mobius inversion to sum_(l in I)mu(l)y_l=1. Take y_l=mu(l)/(phi(l)G_f(z)), and recover
    lambda_d=mu(d)(d/phi(d)) G_(fd)(z/d)/G_f(z).
This gives lambda_1=1 and main quadratic value 1/G_f(z). Since G_(fd)(z/d)<=G_f(z), |lambda_d|<=d/phi(d); the elementary Euler expansion d/phi(d)=sum_(q|d)mu²(q)/phi(q) gives sum_(d<=z)d/phi(d)=O(z). The error is therefore O(z²).

Uniformly in f, G_f(z)>> (phi(f)/f) log z. Indeed split each squarefree l<=z from the unrestricted sum G_1(z) into its part supported on primes dividing f and its coprime part. By multiplicativity and positivity,
    G_1(z)<=prod_(q|f)(1+1/(q-1)) G_f(z)=(f/phi(f))G_f(z).
Also G_1(z)>=sum_(l<=z)mu²(l)/l>>log z, because squarefree integers have positive lower density (elementary union bound over squares followed by partial summation). Combining and using log z asymptotic to (1/(4t)) log M0, the main bound is
    O_t(M0 f/(phi(f) log M0)).
The error z²<=M0^(1/(2t)) is absorbed in this bound as M0→infinity. This proves, uniformly for the reduced AP,
    #possible residual products <= O_t(X^t/(phi(f) log(X^t/f))).
No distribution theorem for products of primes in growing moduli is needed. They are counted only as rough integers in the progression.

## 3. Sum the actual candidate inventory

Fixing k-2t prime factors as in Section 1 and applying the rough progression bound to the remaining t factors gives at most
    O_k((X/log X)^(k-2t) X^t/(phi(f) log(X^t/f)))
possible m. Multiply by O_menu(f/log X) actual-prime candidates at each f, and sum f<=2H, fixed colors. Since sum_(f<=2H)f/phi(f)=O(H), there are at most
    O_menu,k(X^(k-t) H / ((log X)^(k-2t+1) log(X^t/(2H))))
bad rows. Dividing by the full bank size gives relative deletion
    O_menu,k((H/X^t) (log X)^(2t-1)/log(X^t/(2H))).
In the stated regime H=o(X^t loglog X/(log X)^(2t-1)), the denominator is at least a positive constant depending on t times loglog X for large X. Thus this relative fraction tends to zero. A fixed finite union over t<=k/2 proves the simultaneously retained bank.

When t=1 this gives H=o(X loglog X/log X), also obtainable directly from Brun--Titchmarsh on the last prime. At a fixed or growing depth b, the exact lifted cofactor identity p^b|C^(u_j f_b)-1 divides the candidate-prime budget by b, so the same relative bound is divided by b, provided H remains inside the regime M0=X^t/f→infinity uniformly. As before this is a native gain only through the native plateau, otherwise a lifted-rank restriction.

## Scope

This does not improve the polynomial exponent t+min(t,k/2), nor the full private stratum t=k. It uses roughness of the genuinely required remaining prime factors, not an assumed uniform distribution of phase classes. The private high-rank isolated-owner branch, and the possibility of arbitrary actual owners in its surviving ranks, remain open.