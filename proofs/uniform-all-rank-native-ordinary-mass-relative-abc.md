# Uniform near-total ordinary native prime mass in every cyclotomic rank

31 December 2026. AI-assisted consequence of the independently verified, degree-uniform Alpöge–Anonymous–Claude relative abc theorem. The result applies uniformly to every integer base a≥2 and every rank D tending to infinity, without smoothness, squarefull-rank, or repeated-factor assumptions. It sharpens the whole-exponent radical-deficit argument by localizing directly to each primitive cyclotomic value. No full-row squarefreeness or unrestricted singleton-square-owner exclusion follows.

## 1. Exact statement

Write M=Phi_D(a), e_q=v_q(M) for rational primes q|M. A native q is one with ord_q(a)=D, and an ordinary native q is a native prime with e_q=1. This is the true base-a non-Wieferich condition: since q−1 is a multiple of D and q∤q−1, LTE gives v_q(a^(q−1)−1)=v_q(a^D−1)=e_q for native q.

With all logarithms natural, as D→∞ the following hold uniformly in integer a≥2:
  log M − log rad M ≤ (65536 log 2 + o(1)) φ(D) log a / loglog D,                     (1)
  sum_(q|M,e_q=1,ord_q(a)=D) log q = (1−o(1)) φ(D) log a.                            (2)
Moreover some actual ordinary native q satisfies
  q ≥ (1/4−o(1)) φ(D)^2 log a.                                                       (3)
In (1) the numerical coefficient is an upper bound from the explicit theorem and need not be optimal. The exact-once conclusion in (2) allows arbitrarily many actual repeated primes provided their total weighted logarithmic mass is o(φ(D)log a). In particular a single repeated prime may remain.

## 2. Named input

Use the slope-one component of AbcInequalityRelative.AllDegrees from the published statement at https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/d4095ece07abc1a29b3b774a14932f72dc158b13/statements/AbcInequalityRelative.lean (blob a0be418f0c5a4acb539d227a5e9dad3fd84cb7d4). The proof wrapper is https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/d4095ece07abc1a29b3b774a14932f72dc158b13/projects/02-sharp-mordell-faltings-bmy/src/Statements/AbcInequalityRelativeProvedB.lean (blob 0a9737abed12ecf7bd425c599e2a0526c5ccffab), whose theoremProved has exactly AllDegrees as its type. Andrew V. Sutherland's independent verification report dated 16 Dec 2026, https://math.mit.edu/~drew/alpoge-anon-claude/, lists this exact target as passed (eight per-target export/comparison/kernel checks, whole-project closure replays, dependence only on the three standard Lean axioms). We use this published named theorem as a theorem, not a new independent proof of it; we inspected the statement and actual proof wrapper, but did not independently rerun Lean.

For every number field F, x∈F with x≠0,1, and t∈Z_{≥0}, put A_t=1+1/(t+1). The verified slope-one inequality gives
  h_abs(x) ≤ A_t rad_abs(x) + B_t log|disc F|/[F:Q] + C_t(1+log[F:Q])^E_t,
where B_t=E_t=2^(2^13(t+2)), C_t=2^(2^(2^16(t+2))). The constants depend only on t, not on F. The formal h_abs is relative Mathlib Height.logHeight₁ divided by field degree. The formal normalized radical sums log norms of finite prime ideals at which either x or x−1 has nonzero additive valuation (equivalently multiplicative valuation differing from 1), divided by field degree.

## 3. Uniform cyclotomic radical transport without a split-prime or native hypothesis

For ANY positive integers d,h with a≥2, put Y=a^h, F=Q(zeta_d), ζ a primitive d-th root (including ζ=1 for d=1), f=φ(d), and A=Phi_d(Y)>0. The algebraic integer x=Y/ζ has absolute logarithmic height log Y, since every archimedean conjugate has absolute value Y and no finite denominator.

The exact normalized radical contribution of x−1 is (log rad A)/f, even when dividing rational primes are ramified. Indeed O_F=Z[ζ] and Norm_F/Q(Y−ζ)=Phi_d(Y). For any rational prime q|A, the quotient
  O_F/(q,Y−ζ) ≅ F_q[T]/(Phi_d(T),T−Y) ≅ F_q
is a field, since Phi_d(Y)≡0 modq. Hence there is exactly one prime ideal above q dividing Y−ζ, of absolute norm q; any ideal above q dividing it must contain this maximal ideal. This ring-quotient argument does not require q∤d, splitting, or separability modulo q. Dividing by the cyclotomic unit ζ does not alter the ideal. The prime divisors of x itself are precisely those above primes dividing a, contributing at most log rad(a)≤log a to the normalized radical (sum of residue degrees over q is at most f). They are disjoint from divisors of Y−ζ since no prime ideal can divide both x and x−1. Therefore
  rad_abs(x) ≤ log a + (log rad A)/f.
The normalized field discriminant satisfies log|disc F|/f≤log d by the cyclotomic discriminant formula, also valid trivially for d=1,2, and log f≤log d.

We will also use the uniform archimedean estimate
  log Phi_u(b) = φ(u) log b+O(1),                                                     (4)
for all positive u and integer b≥2. This follows by Möbius inversion of the identity b^u−1=prod_(v|u)Phi_v(b):
  log Phi_u(b)−φ(u)log b = sum_(v|u) μ(u/v) log(1−b^(−v)),
whose absolute value is bounded by the convergent absolute sum over all v≥1 at b=2. Thus the uniform error is independent of rank, unlike a crude termwise unit-circle root estimate.

## 4. Drop a few large prime divisors of the rank

Fix any ε with 0<ε<1. For sufficiently large D set
  t=floor((1−ε) loglog D/(65536 log2)),
  H=(log D)^(1−ε/2),   T=(log D)^(1−ε/4).
Initially let d=rad D and h=D/d. If log h≥H, keep this choice. Otherwise choose distinct prime divisors ℓ>T of d, removing them from d and multiplying h by them, stopping when log h first reaches H. This is always possible for large D. Indeed at the initial choice log rad D=log D−log h>log D−H. The total log mass of all primes ≤T is O(T)=o(log D) by the Chebyshev bound, hence the available log mass of primes >T in d is (1−o(1))log D, much larger than H.

At every stage d is squarefree and D=dh. For the dropped primes ℓ, all but possibly the last contribute total log ℓ≤H (the starting h has nonnegative log), and each has ℓ>T. Thus their reciprocal mass, including the last, is at most
  H/(T log T)+1/T = o(1/loglog D).
The same is vacuously true when no primes are removed. The exact degree comparison is
  φ(D)/(φ(d)h) = prod_(ℓ|D,ℓ∤d)(1−1/ℓ) = 1−o(1/loglog D).                           (5)
Every prime D-th root of unity has its h-th power a primitive d-th root, so the monic polynomial Phi_D(X) divides Phi_d(X^h) in Z[X]. (The root statement gives divisibility over Q and monicity gives integer quotient.) Evaluating at a yields actual integer divisibility M|A=Phi_d(a^h), both positive. By (4) and (5),
  log A = (1+o(1/loglog D)) φ(D) log a,
  log M = φ(D)log a+O(1).
In particular the aggregate log mass of all extra factors of A outside M is o(φ(D)log a/loglog D), with no need to identify them individually. This is the localization step: choosing h large did not significantly inflate the actual cyclotomic bank's size.

## 5. Quantitative application and transfer

The explicit constants obey, for this t,
  log C_t = O((log D)^(1−ε)),
  E_t = O((log D)^((1−ε)/8)),
  log B_t = O(loglog D).
As d≤D, we consequently have
  B_t log d + C_t(1+log d)^E_t ≤ exp(o(H)).
All estimates are for fixed ε, while a≥2 is arbitrary. Since h≥exp H and log a≥log2, these additive terms as well as A_t log a are o(h log a/loglog D), uniformly. Apply the verified relative abc inequality from §2 to §3:
  h log a ≤ A_t [log a+(log rad A)/f] + B_t log d + C_t(1+log d)^E_t.
Rearrange, use (4), and note 1−1/A_t=1/(t+2), giving
  log A−log rad A ≤ (1/(t+2)+o(1/loglog D)) f h log a.
The radical deficit of any positive integer U is
  δ(U)=log U−log rad U = sum_(q|U) (v_q(U)−1) log q.
It is nondecreasing under integer divisibility, since each individual summand is nonnegative and weakly increasing in valuation (zero for exponents 0 or 1). Thus M|A and (5) give
  δ(M) ≤ δ(A) ≤ (65536 log2/(1−ε)+o_ε(1)) φ(D)log a/loglog D.
Since ε was arbitrary fixed and every estimate is uniform in a≥2, this proves the uniform limsup bound (1).

The log mass of all actual repeated prime powers of M satisfies
  sum_(q:e_q≥2)e_q log q ≤ 2 δ(M),
because e≤2(e−1) for integer e≥2. Subtracting this mass from log M leaves the actual exact-once primes. All but the native exact-once primes lie among divisors of D: for q∤D, the reduction of X^D−1 is separable modulo q, so its roots split into the exact-order cyclotomic factors, giving ord_q(a)=D for every q|Phi_D(a). Any exact-once nonnative contribution thus has total log mass at most log rad D≤log D, which is negligible compared with φ(D)log a; no assumption on nonnative multiplicities is needed here. Combining with (1) and (4) proves (2). For native q, q∤D and LTE identifies the actual bank exponent with the true Wieferich depth as in §1.

## 6. A large actual ordinary native representative

All native q satisfy q≡1 mod D. The Brun–Titchmarsh bound for primes in this progression, for x>D, gives
  sum_(q≤x,q≡1 modD) log q ≤ [2 x log x]/[φ(D) log(x/D)].
Set x=c φ(D)^2 log a for fixed 0<c<1/4. The standard φ(D)≫D/loglog D implies log(x/D)≥(1−o(1))log D, uniformly a≥2, and therefore log x/log(x/D)=1+log D/log(x/D)≤2+o(1). Consequently the displayed sum is at most (4c+o(1))φ(D)log a. Since the ordinary native log mass in (2) is (1−o(1))φ(D)log a, not all those actual primes can be ≤x. Taking any fixed c<1/4 proves (3) in its uniform liminf sense.

## 7. Interpretation and exact limitation

This gives a genuine ordinary native source in every sufficiently large exponent rank D, with near-total actual ordinary log mass, even for ranks with φ(D)/D tending to zero. For a fixed base and distinct ranks these native sources are disjoint. The previous programmed outgoing-blocker construction is an application, rather than a necessary condition for this supply theorem: arbitrary rank moduli can now be used, including many old anchors simultaneously, and every large programmed bank supplies exact depth-one primes.

For Fermat color C=2P and squarefree seed, if prime ranks are eventually nonsquarefree, every such actual ordinary source q can be followed into its own row 2^(Pq)+1, which then has a genuine native Wieferich owner Q with ord_Q(2)=Cq. Programmed blocker congruences can ensure all small outgoing coindices are absent, but a single larger owner remains consistent with all of (1)–(3). The theorem does not eliminate arbitrary singleton repeated primes, bound their global count enough to settle the cover, or prove squarefree infinitude of a fixed shift.
