# Homogeneous extension: uniform ordinary native mass for coprime rational bases

31 December 2026. This extends the all-rank degree-uniform relative abc theorem from integer bases to arbitrary coprime integers a>b≥1, uniformly even when a,b vary and are nearly equal. Uses the same named independently checked external theorem, not a new proof of abc. No fixed-shift squarefree conclusion is inferred.

For a rank D→∞ write
  M=Phi_D(a,b)=b^φ(D) Phi_D(a/b)>0,
  e_q=v_q(M),    a>b≥1, gcd(a,b)=1.
A native q is a prime with ord_q(a/b)=D (necessarily q∤ab). For a native q, its exact exponent in M equals v_q(a^(q−1)−b^(q−1)) by LTE; thus e_q=1 is true ordinariness of the rational base modulo q².

Uniformly for all such a,b, as D→∞,
  log M−log rad M ≤ (65536 log2+o(1)) φ(D)log a / loglog D,                            (1)
  sum_(q|M, e_q=1, ord_q(a/b)=D) log q = (1−o(1)) φ(D)log a,                          (2)
and some actual ordinary native q satisfies q≥(1/4−o(1)) φ(D)^2 log a. The constant in (1) comes from the named explicit external theorem and need not be sharp.

## 1. Exact input and homogeneous radical transport

Use the slope-one component of Alpöge–Anonymous–Claude AbcInequalityRelative.AllDegrees at pinned source commit d4095ece07abc1a29b3b774a14932f72dc158b13:
https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/d4095ece07abc1a29b3b774a14932f72dc158b13/statements/AbcInequalityRelative.lean
and its actual wrapper:
https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/d4095ece07abc1a29b3b774a14932f72dc158b13/projects/02-sharp-mordell-faltings-bmy/src/Statements/AbcInequalityRelativeProvedB.lean
The source/wrapper blobs are a0be418f0c5a4acb539d227a5e9dad3fd84cb7d4 and 0a9737abed12ecf7bd425c599e2a0526c5ccffab, respectively. Sutherland independently checked this exact target (report 16 Dec 2026, https://math.mit.edu/~drew/alpoge-anon-claude/, eight checks and whole-project closure, standard axioms only). We use the verified published result as theorem and have not independently rerun its Lean source. In notation as in the integer-base note, its inequality is
  h_abs(x) ≤ A_t rad_abs(x)+B_t log|disc F|/[F:Q]+C_t(1+log[F:Q])^E_t,
  A_t=1+1/(t+1), B_t=E_t=2^(2^13(t+2)), C_t=2^(2^(2^16(t+2))).

For arbitrary positive d,h put F=Q(ζ_d), ζ a primitive d-th root, f=φ(d), A=Phi_d(a^h,b^h)>0, and x=(a/b)^h/ζ. The absolute height is exactly h log a. Every archimedean conjugate has absolute value (a/b)^h>1, contributing h log(a/b) after normalization; the negative finite valuations over b contribute precisely h log b by sum of ramification-degree times residue-degree equal to f. Since a,b are coprime, no prime above a contributes a denominator, and ζ is a unit.

All finite places over q|ab contribute at most log rad(ab)≤2 log a to rad_abs(x), since for a rational prime q the sum of distinct prime ideal log norms over q is at most f log q. For q not dividing ab, the denominator b^h ζ is a unit, and x−1 has the valuation of a^h−b^h ζ. Its field norm is A. All q|A are coprime to ab by the homogeneous polynomial's leading and constant coefficients ±1. Since O_F=Z[ζ], for each such q
  O_F/(q,a^h−b^hζ) ≅ F_q[T]/(Phi_d(T),T−(a/b)^h) ≅ F_q
because b is invertible modq and the displayed root is a zero of Phi_d modq. Thus exactly one prime ideal over q divides this numerator, of norm q, even if q is ramified. Consequently
  rad_abs(x) ≤ 2 log a + (log rad A)/f.
As before normalized log discriminant ≤log d and log f≤log d.

## 2. Uniform archimedean estimates with nearly equal bases

For u>1 and any a>b≥1, the exact Möbius product gives
  log Phi_u(a,b)−φ(u)log a
    = sum_(v|u) μ(u/v) log(1−(b/a)^v).
If r=b/a=1−δ, then δ≥1/a and the absolute error is at most
  sum_(v≥1)−log(1−r^v)
  ≤ sum_(k≥1) 1/[k(e^(δk)−1)] ≤ δ^(−1) sum_(k≥1)1/k² = O(a/(a−b)) ≤ O(a).
This bound is useful at small bases. A second bound works uniformly at large bases: for all unit-circle complex ζ, |a−bζ|≤2a, and |a−bζ|≥(a/4)|1−ζ|. Indeed for b≥a/2 the identity |a−bζ|²=(a−b)²+ab|1−ζ|² gives the stronger a/√2 coefficient; for b<a/2 use |a−bζ|≥a−b>a/2 and |1−ζ|≤2. For u>1, no primitive u-root equals 1, so multiplying over those roots gives
  φ(u)log a−φ(u)log4+log Phi_u(1) ≤ log Phi_u(a,b) ≤ φ(u)log a+φ(u)log2.
Since Phi_u(1) is a positive integer, this proves an absolute error O(φ(u)).

For M at u=D→∞, split at a=exp(sqrt(log D)): below it, the first bound O(a)=D^o(1) is negligible relative to φ(D)log a/loglog D using φ(D)≫D/loglog D; above it, the second error O(φ(D)) has relative size O(1/sqrt(log D))=o(1/loglog D). Thus uniformly
  log M = φ(D)log a + o(φ(D)log a/loglog D).                                           (3)
For A at u=d, apply the second bound to a^h,b^h if d>1 to get
  log A = f h log a+O(f).
If d=1, A=a^h−b^h satisfies a^(h−1)(a−b)≤A≤a^h, so log A=h log a+O(log a). The error at d=1 is negligible in the application because h tends to infinity extremely fast.

## 3. Choose d,h and apply the same uniform degree-localization argument

Fix any ε∈(0,1) and set
  t=floor((1−ε) loglog D/(65536 log2)),
  H=(log D)^(1−ε/2), T=(log D)^(1−ε/4).
Start d=rad D, h=D/d; if log h<H, remove successive primes ℓ>T from d and multiply h by them until log h≥H. As established in the all-rank note (and directly from Chebyshev), this is possible for every large D because at the start log rad D>log D−H and small primes carry only O(T)=o(log D). All but possibly the last dropped prime contribute total log mass ≤H, hence their reciprocal mass including the last is at most H/(T log T)+1/T=o(1/loglog D). Therefore
  φ(D)/(φ(d)h)=prod_(ℓ dropped)(1−1/ℓ)=1−o(1/loglog D),
  h≥exp H.
Since D=dh, Phi_D(X) divides Phi_d(X^h) as monic integer polynomials (primitive D-th roots map by h-th power to primitive d-th roots). Homogenizing this divisibility gives
  Phi_D(a,b)|Phi_d(a^h,b^h)=A.
Explicitly the homogenized quotient is an integer because the ordinary monic quotient in Z[X] has degree hφ(d)−φ(D), and multiplying it at X=a/b by b to that degree makes it integral. Both M and A are positive. By the degree comparison and §2,
  log A = (1+o(1/loglog D)) φ(D)log a.
The explicit constants satisfy log C_t=O((log D)^(1−ε)), E_t=O((log D)^((1−ε)/8)), log B_t=O(loglog D). Thus all discriminant and degree additive errors B_t log d + C_t(1+log d)^E_t ≤exp(o(H)), while h log a≥exp(H)log2. The extra input 2 A_t log a in §1 is also negligible on the required relative 1/loglog D scale. Applying the named inequality to the nonintegral x and rearranging yields
  log A−log rad A ≤ (1/(t+2)+o(1/loglog D)) f h log a.
This uses §2's log A estimate, including d=1. Radical deficit is nondecreasing under integer divisibility, so (1) follows by M|A, degree comparison and letting fixed ε→0. Every estimate is uniform a>b≥1.

For (2), subtract the full log mass of repeated prime powers from log M: that mass is at most twice the radical deficit, because e≤2(e−1) for integers e≥2. Exact-once nonnative factors occur only among primes dividing D (if q∤Dab, separation of roots in X^D−1 gives exact order for a/b), so their log mass is at most log D. Use (3) to conclude. For a native q, q−1 is a multiple of D with multiplier prime to q, and q divides only the D-th cyclotomic factor of a^D−b^D, yielding the asserted LTE identity. Finally native q≡1 mod D. The same Brun–Titchmarsh argument with x=c φ(D)^2 log a for any fixed c<1/4 bounds the total log mass of primes up to x in that progression by (4c+o(1))φ(D)log a, uniformly. Equation (2) therefore supplies an ordinary native q>x.

The homogeneous conclusion does not exclude arbitrary repeated singleton owners. It gives near-total exact-once native log mass in every sufficiently large rank of every two-term coprime recurrence, with uniformity even for nearly equal moving rational bases.
