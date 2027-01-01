# Pointwise shifted-power squarefree-kernel regulator barrier via Bombieri's G_m theorem

For prime-power bases, the earlier [pointwise parity-kernel theorem](shifted-powers-pointwise-square-kernel.md) gives the stronger lower bound including a genus factor; this is an alternative regulator argument for arbitrary fixed integer bases and a moving-shift inequality.

1 January 2027. A different, unconditional high-height actual-square obstruction, using an existing effective Diophantine theorem rather than the earlier native-period/reciprocal arguments. No novelty priority asserted; search found the primary source below. It controls only the extreme near-full-height square divisor or a small-regulator squarefree kernel, not the full private-owner tail.

Fix a>=2 and nonzero integer c. For n sufficiently large, write
    a^n+c=k z²
with k squarefree positive and z positive integer. Put tau=n mod2, s=ceil(n/2), x=a^s, D=a^tau k. Then D is nonsquare for all sufficiently large n, and the regulator R_D of the real quadratic field Q(sqrt D) satisfies
    R_D >>_(a,c) sqrt n.
Consequently
    k >>_(a,c) n/(log n)^2.
In particular for every actual square divisor t²|a^n+c (whole composite t as well as a prime p),
    t² <<_(a,c) a^n (log n)^2/n,
    t <<_(a,c) a^(n/2) log n/sqrt n.
These bounds hold pointwise for all n large, not just density-one rows; no assumption on the native status of actual primes.

More generally for fixed a, delta∈(0,1), and moving nonzero integral c with |c|<=a^((1-delta)n), whenever D is nonsquare the proof gives
    n <<_(a,delta) (1+R_D)(1+R_D+log(2|c|)).
If D is square, the elementary difference-of-squares relation below instead forces |c|>>_a a^(n/2), so this exceptional case is excluded for |c|=o(a^(n/2)). The moving-shift assertion does not claim uniform eventual badness.

## 1. Exact quadratic norm and fundamental unit reduction

The identities from the definitions give x²-D z²=mu:=-a^tau c, nonzero. If D is square, write y=z sqrt D∈Z. Then (x-y)(x+y)=mu, where |x-y|>=1 and x+y>=x. Thus |mu|>=x and fixed c makes D square impossible for n large. This also proves the stated moving-square exception.

Otherwise K=Q(sqrt D) is real quadratic, its squarefree radicand d divides D and satisfies d<=a k. Put beta=x+z sqrt D>0, an algebraic integer of norm mu. Its conjugate beta'=mu/beta is nonzero. Since |c|<=a^((1-delta)n) for fixed delta and n large, z sqrt D=sqrt(x²-mu)∼x uniformly, and beta∼2x, with absolute constants. Let epsilon>1 be the fundamental totally positive unit of the ring of integers O_K. Its norm is 1, and log epsilon is either R_D or 2R_D depending on the sign of the ordinary fundamental unit. Denote L=log epsilon. In particular L≫1 uniformly in the quadratic field, since a totally positive quadratic unit >1 has integer trace>=3.

Choose integer m>=0 so alpha=beta epsilon^(-m) lies in [1,epsilon), by the floor logarithmic reduction. This uses only unit integrality, not a classification of Pell solution orbits. Then alpha∈O_K, positive and of norm mu, with conjugate mu/alpha. Its absolute Weil height obeys
    h(alpha)= (log max(1,alpha)+log max(1,|mu|/alpha))/2
              <= (L+log^+|mu|)/2.
Since alpha is integral there are no finite-place height terms. Write
    A=alpha/2,   xi=epsilon^m a^(-s).
The positive real numbers epsilon and a are multiplicatively independent: if epsilon^i a^j is torsion, take norms to get a^(2j)=1, hence j=0, i=0. They form a free rank-two generating system for Gamma=<epsilon,a>⊂K^*. The height h(A) is O_a(1+L+log(2|c|)), while the product heights h(epsilon)h(a)=(L/2)log a.

## 2. Actual near-one relation and effective G_m bound

The exact norm identity gives, since beta+beta'=2x,
    Lambda=A xi -1 = beta/(2x)-1 = -beta'/(2x)=-mu/(2x beta).
It is nonzero. Also |Lambda|<=C_a |c|/a^n; hence for |c|<=a^((1-delta)n) its logarithm is <=-delta n log a+O_a(1). On the other hand
    h(A xi)=h(beta/(2x)) <= h(beta)+log(2x) <= C_a n
for all sufficiently large n uniformly in c in this range: beta∼2x and |beta'|=|mu|/beta=O(x), so h(beta)=O(log x). Consequently one can choose a uniform fixed kappa in (0,1], depending only on a,delta, such that
    0<|1-A xi|<exp(-kappa h(A xi))<1.
The final strict inequality holds since A xi is positive and different from 1, so it is not a root of unity and has positive Weil height.

Apply Theorem 2.2 of Yann Bugeaud, Effective simultaneous rational approximation to pairs of real quadratic numbers, Moscow Journal of Combinatorics and Number Theory 9 (2020), 353–360, pp.356–357. Primary PDF https://msp.org/cnt/2020/9-4/moscow-v9-n4-s.pdf (theorem checked at lines 240–255 of indexed full volume; regulator bound Eq. (1-2) at lines 177–184). This is the Bombieri effective G_m approximation theorem with explicit degree/kappa dependence. In fixed real field degree 2 and rank 2, it states that for the chosen generators xi_1,xi_2 there is Q=const(kappa) h(xi_1)h(xi_2) such that
    h(xi) <= 10 Q max(h(A),Q)
under exactly the near-one condition above (constant universal for fixed degree,rank,kappa). We have Q=O_(a,delta)(L). Also via the norm and the elementary height inequalities,
    2s log a = h(Norm_(K/Q)(xi)) <= 2 h(xi),
because Norm epsilon=1 and Norm a=a². Therefore
    n <<_(a,delta) h(xi)
      <<_(a,delta) (1+L)(1+L+log(2|c|)).
As L is R_D or 2R_D, this is the moving-shift regulator tradeoff. For fixed c take delta=1/2 for all sufficiently large n; then n<<_(a,c) R_D², using R_D≫1.

## 3. Conversion to actual square divisor/cofactor heights

The standard real quadratic regulator upper bound (Bugeaud Eq. (1-2), citing Hua Theorem 13.4) is
    R_D < sqrt d (1+log sqrt d)
for squarefree radicand d>=2. Equivalently one can use Dirichlet's class number formula 2h_K R_D=sqrt(Delta_K) L(1,chi_Delta), h_K>=1, Delta_K<=4d, and the elementary L(1,chi)=O(log Delta) from periodic character sums. Thus R_D² <<_a k(log(2k))². Combining with n<<_(a,c)R_D² gives
    n <<_(a,c) k(log(2k))².
If k<=n, replace log(2k) by log(2n); otherwise the desired k lower bound is trivial. Hence k>> n/(log n)².

For any positive t²|a^n+c, the residual cofactor (a^n+c)/t² is a positive integer whose squarefree part is the same k; it equals k times a square and is at least k. The asserted pointwise upper bound on t² follows. All constants may be ineffective in size practically but the input theorem supplies effective constants in principle.

## Scope

This is a direct unconditional regulator/kern obstruction for actual huge square divisors, and a moving-shift norm tradeoff. It does not eliminate primes of size a^(epsilon n) with fixed epsilon<1/2, generic isolated owners, unknown common-W plateaus, or prove squarefree infinitude. The theorem is not claimed as a new general result of transcendence theory; the number-theoretic input is explicitly the existing Bombieri–Bugeaud G_m theorem.