# Global mixed-rank reciprocal weight summability and arbitrary-integer multiplier inheritance

1 January 2027. An unconditional global arithmetic support estimate, stronger than bilateral-only reciprocal weights. Gives arbitrary smaller INTEGER m (not necessarily prime), multiplied by a polynomially dominant prime s, almost no inherited squareowners from m itself. Also constrains inheritance from ALL divisors u|m, including genuinely new old-row first hits. Fixed +3 throughout; no ABC or native sparsity.

## 1. Global two-order weight

For supporting primes p>3 such that −3∈<2> modulo p, write d=ord_p(2), f=ord_p(−3), g=d/f (an integer intrinsic to p). Actual same-shift contact implies g=gcd(d,n). Use the established two-base collision support bound Σ_{p:d≤T} log p≪T^(3/2). Also Σ_{p:f∈[F,2F)} log p≪F² by the primitive Φ_f(−3) size summed over f. Hence in dyads d∈[D,2D), f∈[F,2F), F≤2D,
    Σ log p ≪ min(D^(3/2),F²).
For a height cutoff p>Y>3 and weights 1/(d φ(f)), the contribution of this box is
    ≪ min(D^(1/2)/F,F/D) loglog(3F)/logY .
The crossover F=D^(3/4). Summing over dyadic F below or above crossover by geometric series gives O(D^(−1/4) loglog(3D)/logY); sum dyadic D to infinity converges. In particular
    Σ_{support p>Y} 1/[d φ(f)] ≪ 1/logY,
    Σ_{support p>Y, d≥T} 1/[d φ(f)] ≪ T^(−1/4) loglog(3T)/logY.            (1)
The constants are absolute for fixed bases. This covers ALL quotient gcds, not just g=1 or bounded g. Replacing φ(f) by f^β gives convergence for every β>2/3: for 2/3<β<2 sum small F term F^(2−β)/D and large F term D^(1/2)/F^β, both O(D^(1/2−3β/4)); for β≥2 monotonicity suffices. Thus a genuine power margin beyond the reciprocal weighted square-contact requirement.

For old actual square contact p²|2^u+3 and n=u v, square recurrence requires v≡1 mod D2/gcd(D2,u), D2=ord_{p²}(2). Since d|D2, the latter quotient is divisible by f=d/gcd(d,u). Accordingly v≡1 mod f is necessary at all native/ordinary statuses, even p|u.

## 2. Arbitrary integer m times very large prime s

Choose fixed A>2, Z=X^A, m in integer interval (X,2X], s prime in (Z,2Z], Q≍Z/logZ. Target n=m s distinct because s>m and n<Z² for large X. There are ≍X Q target rows. Inherited from m means p² divides old 2^m+3 and actual 2^(m s)+3. Then s≡1 mod f as above.

For d≤2X, old m lies in one reduced or nonreduced residue mod d, at most O(X/d) possibilities. Residual s lies in reduced class 1 mod f, f≤d≤2X, so BT gives O(Q/φ(f)). Relative incidence sum over p>Y ≪Σ1/(d φ(f))≪1/logY by (1).

For d>2X there is at most one old m per p, and p>d>2X. Set H=X sqrt(log X). For f≤H the number of possible p for each f is O(φ(f)/logX); BT gives O(Q/φ(f)) residual s. Summing yields O(Q H/logX)=o(XQ). For H<f≤sqrtZ, elementary old incidence total O(X²/logX), since sum log(2^m+3)=O(X²) and each such p≥X. Apply BT per incidence, relative ≤O(X loglogZ/(H logX))=o(1). For f>sqrtZ, integer spacing in s gives O(sqrtZ+1) options, old total O(X²/logX), relative O(X/sqrtZ)=o(1). Thus all inherited squareowners from m of any growing cutoff p>Y(X)→∞ are absent density-one, all statuses, no factorization assumption on m.

In fact remove finite-small inherited sources in a fixed AP of the large prime alone. Given η choose Y sufficiently large, L0=lcm of f(p) at all supporting p≤Y. Sample s≡−1 mod L0, leaving m unrestricted. Every p≤Y has f≥3 (because −3≠±1 mod p>3), so recurrence s≡1 mod f impossible. For p>Y, lower-d compatibility of the two s classes forces gcd(f,L0)|2. Hence φ(lcm(f,L0))=φ(f)φ(L0), and conditional BT relative count O(1/φ(f)) with absolute-in-L0 constants for large X. By (1) low-d tail remains O(1/logY) relative; high-d absolute o remains relative o in fixed AP. Therefore ≥1−η proportion of target rows in this fixed AP have NO inherited squareowner from m. This does not assert absence of small NEW squareowners or inheritance from proper divisors of m.

## 3. ALL old divisors u|m: exact reciprocal phase weight

Work now on unrestricted large-prime bank. Suppose p² owns old u|m and new n=m s, with arbitrary positive u≤2X. Write m=u v. Necessary new recurrence v s≡1 mod f. For fixed u,p, there are O(X/u) candidate v; those with gcd(v,f)>1 are impossible, others force one reduced s class mod f. For f≤sqrtZ, BT gives O(Q/φ(f)), hence relative incidence per old (u,p) at most O(1/[u φ(f)]). For f>sqrtZ use integer s spacing O(sqrtZ+1); logp≳logX because p>f, and
    Σ_{u≤2X} (X/u) # {p|2^u+3: p>sqrtZ} ≪ X²/logX.
Thus this entire tail contributes O(X/sqrtZ)=o(1), regardless of old order, status, or g. All following counts use f≤sqrtZ and may generously allow all tame old contacts.

If u≥d (old not first tame representative except boundary), harmonic sum over all such old u≤2X for a fixed p is O(log(2X)/d), since u lies in one class modulo d. Summing gives relative O(logX Σ1/[d φ(f)]). By (1), all such inheritance with d≥(log X)^(4+ε), any fixed ε>0, is density-zero. Also all such inheritance with logp≥W(X), W(X)/logX→∞, is density-zero. This is an all-divisor screen independent of m's number of factors.

## 4. Old first tame hit u<d: sharp actual central structural bank

For u<d, each p owns at most one possible old u in the entire interval (not just among divisors of a chosen m). On dyads u∈[U,2U), f∈[F,2F), the total logp mass of candidates is O(U²) by summing actual integer values 2^u+3 over u, and O(F²) by target cyclotomic inventory. Therefore relative bad incidence from a height cutoff logp≥W is at most
    ≪ min(U/F,F/U) loglog(3F)/W.                      (2)
Here p>d>u and p>f, so logp≥c log(2 max(U,F)). Let U0(X)→∞ arbitrarily slowly. The following properties hold simultaneously for ALL inherited old first tame hits u≥U0 on density-one target rows:
- For every fixed ε>0, u/(log u)^ε < f < u(log u)^ε. Indeed outside this band, summing (2) over F dyads for each fixed U gives O(loglog U/log^(1+ε)U), by geometric ratios and logp≥log max(U,F). Sum U dyads from U0→∞; this converges with tail o(1).
- For every fixed ε>0, g=d/f > u^(1/3−ε). Restrict to f in the already proved band (choose any fixed logarithmic width). If g≤u^(1/3−ε), then d≤C U^(4/3−ε)(log U)^η and rank collision log mass O(U^(2−3ε/2)(log U)^(3η/2)). Multiply by 1/(u φ(f)) bounded by log factors/U², and divide by logp≥logU; gives power-saving relative contribution per U,F dyad, summable in all U≥U0.
- For every fixed ε>0, log p < (log u)(loglog u)^(2+ε). Use W(U) comparable to this threshold in (2), summing ALL F dyads first gives O(loglog U/W(U)); dyadic U tail converges because Σ_{j≥log_2 U0} 1/[j(log j)^(1+ε)] converges.
In particular surviving inherited first-tame-hit sources have central f=u log^{o(1)}u in the density-tail sense, g≥u^{1/3−o(1)}, and polynomial-to-quasipolynomial p height. These constraints apply to all proper divisors u of arbitrary integer m, with no prime-product hypothesis on u or m.

As a global high-height consequence, ignore u cutoff and use (2) with common W(X). Summing F per U gives O(loglog(3U)/W); summing O(logX) U dyads yields O(logX loglogX/W). Thus for W≫logX loglogX, all inherited first-tame-hit contacts from any u|m with logp≥W are absent density-one. Together with section3, ALL inherited contacts from any u|m of height logp≫logX loglogX vanish density-one (f>sqrtZ already treated). This is a direct all-divisor actual-owner screen.

## 5. Scope

No fixed-shift squarefree-infinitude consequence. Even with almost no inheritance from m itself, arbitrary divisor-new owners and old central first-tame-hit native recurrence remain possible. The global mixed-rank weight and all-divisor central constraints are unconditional; they do not presume genuine common-W scarcity.
