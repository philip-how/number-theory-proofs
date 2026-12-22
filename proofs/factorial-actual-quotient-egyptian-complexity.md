# Signed Egyptian precision and a smooth-denominator complexity bound at actual factorial square owners

AI-assisted proof note, 22 December 2026. The qualitative fixed-length small-support obstruction already follows from [graded rational representations](factorial-graded-rational-cofactor-representations.md). The new point is a fully elementary arbitrary-denominator signed precision inequality, and a strictly stronger quantitative growth bound for factorial-smooth denominators.

## Statements and scope
This is an actual-cofactor structural restriction. The smooth-denominator improvement uses the named externally checked rational abc input; the all-height specialization uses the previously derived effective radical-deficit bound. Neither proves recurring square divisibility or squarefree infinitude. The elementary portion uses no ABC. Let c be fixed nonzero signed integer, n large, F=n!, P>1 an actual divisor of F+c with gcd(P,F)=1 (in particular P=p² for an exterior prime p>n), and Q=(F+c)/P. Suppose
Q/F = 1/P + c/(PF) = Σ_{i=1}^k a_i/d_i,
where integers a_i≠0, integers d_i≥1 satisfy gcd(d_i,P)=1, and |a_i|≤B for B≥1. The signed representation includes Q=Σ a_i u_i with positive divisors u_i of F (take d_i=F/u_i), a natural cofactor complexity. No assumptions on cancellation or distinctness are needed.

## Elementary theorem (arbitrary denominators prime to P)
Exact:
  log(PF/|c|) ≤ 2^k log(2kBP).
Also, order terms by decreasing |a_i|/d_i. Then
  log(PF/|c|) ≤ log(2P) + Σ_{i=1}^k 2^{k-i} log(2(k-i+1)P|a_i|).
Proof: Write S_j=Σ_{i≤j}a_i/d_i, L_j=lcm(d_1,...,d_j), L_0=1, ρ_j=1/P−S_j=R_j/(P L_j), R_j=L_j−P L_j S_j. Here gcd(R_j,P)=1 since gcd(L_j,P)=1 and therefore R_j≠0. Put δ=|c|/(PF)>0. All |ρ_j|≥1/(P L_j). Let J be the first j∈{0,...,k} with δ≥|ρ_j|/2. Such J exists since |ρ_k|=δ. For j<J, |S_k−S_j|≥|ρ_j|−δ>|ρ_j|/2. At least one remaining summand has magnitude ≥|ρ_j|/[2(k−j)], and the chosen order ensures
  d_{j+1} ≤ 2(k−j)|a_{j+1}| P L_j/|R_j|.
Thus L_{j+1}≤2(k−j)|a_{j+1}| P L_j²; iterating from 1 yields log L_J bounded by the first J terms of the weighted sum (weights 2^{J−i}). At stopping, δ≥1/(2P L_J), so log(1/δ)≤log(2P)+log L_J. All summands of weighted sum nonnegative, giving full k bound. Bounding all coefficients by log(2kBP) and using geometric sum 2^k−1 gives the simpler inequality. This includes J=0, k=1, small P, either sign c, and arbitrarily severe cancellation.

Polynomial height corollary: for P=p², p≤n^A, B≤n^D (fixed A,D), k≥log_2 n−O_{A,D,c}(1). Indeed if k>2log n trivial, else denominator log(2kBP)=O(log n), log(PF/|c|)≫n log n. No ABC needed.

## Smooth denominators: improved growth rate via rational ABC
Assume additionally all prime divisors of the d_i are ≤n (automatic for divisor sums). Named input: the classical rational ABC statement in Andrew Sutherland's MIT verification of the Alpoge–Anon–Claude formal development, https://math.mit.edu/~drew/alpoge-anon-claude/further/#AbcConjecture and exact statement https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/further/statements/AbcConjecture.lean . This is an externally checked input, not our own proof. We use for pairwise coprime nonzero integers x+y=z, max absolute value bounded by C_epsilon rad(xyz)^(1+epsilon) for any epsilon>0. Reduction to positive triples by changing signs is harmless.

Retain magnitude ordering, stopping J, and L_j,R_j. Set ell_j=log(P L_j), u_j=log|R_j|≥0, Delta_j=ell_{j+1}−ell_j≥0, E=log(2kB). Before stop, d_{j+1}≤exp(ell_j−u_j+E), hence Delta_j≤ell_j−u_j+E. Let d=d_{j+1}, a=a_{j+1}, g=gcd(L_j,d). Exact relation:
  R_{j+1}=(d/g)R_j − P(L_j/g)a.
All three integers nonzero. Let G be gcd of the two right summands, equivalently gcd of all three. Since gcd(d/g,L_j/g)=1 and gcd(d,P)=1, gcd(d/g,P L_j/g)=1; primewise gcd bound gives G≤|a R_j|. This does not require reduced fractions or minimal representation. Thus the normalized max is at least |P (L_j/g)a|/G≥P L_j/(g|R_j|). Normalized radical support is contained in primes dividing P L_j d a R_j R_{j+1}; the d,L_j prime logs are ≤theta(n)=Σ_{p≤n}log p. Therefore, writing alpha=1/(1+epsilon),
  log(P L_j/g)−u_j ≤ (1+epsilon)[theta(n)+log rad(P)+log B+u_j+u_{j+1}]+C_epsilon',
where C_epsilon' can be taken nonnegative. But log(P L_j/g)=ell_j+Delta_j−log d≥Delta_j+u_j−E before stop. Combining,
  u_j+u_{j+1} ≥ alpha Delta_j − S,
where S=theta(n)+log rad(P)+log B+alpha(E+C_epsilon')≥0.

For j+2≤J, use Delta_{j+1}≤ell_{j+1}−u_{j+1}+E:
  ell_{j+2}≤2ell_j+2Delta_j−u_{j+1}+E
             ≤2ell_j+(2−alpha)Delta_j+u_j+S+E
             ≤(4−alpha)ell_j+(alpha−1)u_j+S+(3−alpha)E
             ≤(4−alpha)ell_j+S+3E.
Also ell_{j+1}≤2ell_j+E. At stopping ell_J≥log(1/(2δ))=log(PF/|c|)−log 2. In particular define T=ell_0+E+S+3E+1, a positive scale ≥ell_0+E and ≥S+3E. Inductively ell_j≤2^j(ell_0+E) for all j≤J. Let j0 be the first j≤J with ell_j≥T (exists provided ell_J≥T). Then j0≥log_2[T/(ell_0+E)], ell_j0≤2T+E≤3T. Pair recurrence yields ell_{j0+2m}≤(4−alpha)^m[3T+T/(3−alpha)]≤4T(4−alpha)^m, and a final odd step costs at most a fixed factor (≤9T(4−alpha)^m). Consequently,
  k≥J≥log_2[T/(ell_0+E)] + 2 log(ell_J/T)/log(4−alpha) − O(1).
If ell_J<T, elementary theorem remains valid; asymptotic applications below always have ell_J/T→∞.

### Polynomial-height corollary with second-order improvement
Suppose fixed A,D,η>0, p≤n^A, B≤n^D and P=p² actual. May assume k≤2log n since desired lower bound smaller for large n. Then ell_0+E=O(log n), T=Theta(n) comparable to n (PNT; theta(n)~n), ell_J≥n log n(1−o(1)). The preceding inequality gives
  k≥log_2 n+[2/log(4−alpha)−1/log 2] loglog n−O_{epsilon,A,D,c}(1).
Choose epsilon sufficiently small depending η. Thus
  k≥log_2 n+(2/log 3−1/log 2−η) loglog n−O_{η,A,D,c}(1).
Coefficient 2/log3−1/log2≈0.3778 positive; this is a real smooth-support gain over elementary Egyptian precision.

### All actual exterior prime-square heights
Use the [earlier checked effective rational abc consequence](factorial-radical-deficit-checked-abc.md), equation (4), and its application to arbitrary composite square divisors. Since P is a square factor coprime to F, its square root divides the radical deficit in the logarithmic comparison. Thus log P ≤ (24 log 2+o(1)) L/loglog L with L=log F. In particular loglog L~loglog n. This is the previously published deficit bound; no new proof claimed. Elementary theorem alone then gives k≥log_2 loglog n−O_{D,c}(1) for B≤n^D uniformly all heights. In smooth case, assume k≤2log n as before; T=O_epsilon(n+log P+log(kB))=O_epsilon(L/loglog n), ell_J≥(1−o(1))L, hence ell_J/T≫loglog n. Dropping nonnegative first phase in growth count yields
  k≥(2/log3−η) logloglog n−O_{η,D,c}(1)
with all logs natural except explicitly stated base 2. More precise uniform two-phase bound above is stronger at smaller P.


For divisor denominators d_i | F, the full least common multiple must be divisible by F/|c| for all sufficiently large n: the reduced denominator of Q/F is F/gcd(Q,F)=F/|c|, since P is coprime to F and |c| divides F. This is a distinct cofactor-complexity restriction from earlier factoradic and base-prime digit restrictions. It does not exclude arbitrary square owners.
