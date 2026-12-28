# Odd-shift quadratic regulator and prime-power same-kernel rigidity

AI-assisted proof note, 28 December 2026; independently checked. Generalizes the exact +3 arguments to every fixed odd c>1 for the regulator and to fixed odd prime powers for the rigidity. No priority claim, no fixed-shift squarefree-infinitude conclusion.

Fix odd c>1, n≥3, A=2^n+c=T z² with T>1 squarefree and z>0. Then T,z odd and gcd(c,Tz)=1 (because gcd(c,2^n)=1). Set u=n mod2, y=2^{(n+u)/2}, D=2^u T, C=2^u c. The actual norm element α=y+z√D has norm −C, lies in the maximal order O_K of K=Q√D, and y²+C=D z². Let I=1 if D≡1 mod4, else 0. The regulator R=log ε of K satisfies
  R ≥ [ (log T−2 I log2)_+ ]² / (4 log c).                  (G1)

For every rational prime ℓ|c, ℓ∤2D and D≡y²z^{−2} modℓ≠0, so ℓ splits. Since α+barα=2y is an ℓ-unit, its full exponent v_ℓ(c) is at exactly one chosen oriented prime above ℓ. At least one such prime exists because c>1. If u=1, 2 ramifies and (α) has exponent one at its unique prime. Set a=log α−½log C. By the [quadratic regulator argument](shifted-plus3-quadratic-logarithmic-regulator-barrier.md), the lattice of (jR+b a,b log c/2) has no nonzero point with |first|+|second| < (log T)/2−I log2. Indeed choose integral element ε^j α^b or ε^j barα^{−b} when b negative, divided by 2^{u floor(|b|/2)}. Its largest log absolute embedding is |jR+b a|+|b|log c/2+u(|b| mod2)log2/2. It is nonrational by asymmetric valuations at any ℓ|c if b≠0, or by nontrivial unit if b=0. Every nonrational integral quadratic element is (x+w√D)/2 with x,w integers and w nonzero (and x,w both even if I=0), so max absolute embedding ≥2^{−I}√D. Subtract the possible ramified-two rounding log. Minkowski diamond gives (G1) by determinant R log c/2. This is unconditional all heights; for z polynomial, R≥(n log2−O(log n))²/(4log c).

## Prime-power c rigidity

Assume c=ℓ^a0 for an odd prime ℓ and a0≥1 fixed. Suppose another true equation 2^{n'}+c^f=T w², n'≥3 same parity u, f≥1 integer. Let y'=2^{(n'+u)/2}, C'=2^u c^f, γ=y'+w√D, a'=log γ−½log C'>0. At ℓ all valuations of γ are at exactly one split prime, total a0 f (same primitive trace logic). If u=1, one exponent at the ramified prime2. Define R0 as the RHS of (G1).

**Odd f:** Normalized α_f=α^f /2^{u(f−1)/2} is integral and has ideal of the same orientation and exponents as γ (or conjugate orientation). Thus γ=±ε^j α_f or ±ε^j barα_f. If
   a' +f a <R0,                                             (G2)
then j=0. Positive balanced logs force γ=α_f (not its conjugate up to sign). The real coefficient of α_f cannot be a power of2 for odd f≥3: when u=0, divide by y in the binomial formula to get an odd integer >1 (last term f(Dz²)^((f−1)/2) odd and >1); when u=1 put X0=y/2, α/√2=X0√2+z√T, divide rational coefficient of √2(α/√2)^f by y, and only the term with one factor X0√2 survives mod2, equal to f(Tz²)^((f−1)/2)>1. Thus f=1 and n'=n.

**Even f, u=0:** α_f=α^f integral with exactly the same ideal (up to orientation) as γ, so (G2) again forces j=0. But Nα^f=c^f>0 while Nγ=−c^f, and multiplying by ±1 or conjugating cannot change a quadratic norm sign. Contradiction.

**Even f, u=1:** γ has ramified exponent1 whereas α^f/2^{f/2} has none, so compare their squares instead. γ²/2 and α^{2f}/2^f are integral, their norm is c^{2f}, their ideal is exclusively one split orientation above ℓ of exponent 2a0f. Balanced logs respectively 2a' and 2f a. Thus
   2(a'+f a)<R0                                             (G3)
forces equality (possibly up to sign and conjugation); squares positive at both embeddings fix the sign, positive balanced logs fix orientation. Then (γ/(α^f/2^{f/2}))²=2, impossible K=Q√(2T)≠Q√2 because squarefree T>1. This covers all parity/degree cases, with a factor two threshold loss only in the even-f odd-n case. In particular the odd-prime amplifiers below need only G2.

For fixed c, a=(n/2)log2+O_c(1) and a'≤((n'+u)/2)log2+O(1). All error constants independent of f. If z≤2^{(1−δ)n/2}, R0≥(δ n log2−O(1))²/(4 log c) for fixed δ>0. Therefore n'+f n≤κ' n² with fixed κ'<δ² log2/(2 log c) forces f=1,n'=n for odd f (and even f when u=0); halve κ' for even f,u=1.

For odd prime f≤κ n with fixed κ<δ² log2/(4 log c), if additionally f∤A, then L_f=(2^{fn}+c^f)/A cannot be a square, since n'=fn and G2 holds for all sufficiently large n. gcd(A,L_f)=1 by reducing the alternating polynomial modulo A (L_f≡f c^{f−1}); no prime dividing 2c divides L_f, and f∤L_f by Fermat modulo f. Each q|L_f has exact order 2f for rational base 2^n/c, thus q≡1 mod2f. Nonsquare L_f supplies an actual primitive new q of odd exponent, and supports for different prime f disjoint. A positive proportion of rational primes f are excluded as original A divisors by the simultaneous characters (2/f)=1,(-c/f)=-1: their two quadratic fields Q√2 and Q√(-c) are distinct, linearly disjoint quadratic extensions (one real, one imaginary), so these character pairs have unconditional density1/4 by prime number theorem in finitely many fixed reduced residue classes. This guarantees ≫_κ n/log n amplifiers in [κn/2,κn] with f∤A. Primitive means order 2f for the indicated rational base, not necessarily base2 order 2fn.

For multi-prime c, (G1) remains valid, but γ at different split primes above each divisor of c can choose independent orientations not represented by α^f or its single conjugate; the comparison of ideal generators used for rigidity does not hold automatically. The same-kernel rigidity itself is not asserted for general multi-prime c. A separate [elementary binomial argument](shifted-power-odd-c-amplified-limb-nonsquare.md) establishes nonsquareness of the amplified limb for all fixed odd c and f≤n−O_c(1), independently of the original squarefree kernel. Thus the primitive-bank corollary alone is weaker than that elementary argument; the independent-exponent same-kernel exclusion above is the distinct content. All results remain structural; no generic owner contradiction.

## Comparison with the elementary two-relation lattice

For odd f and nonresonant Δ=fn−n'≠0, there is a particularly simple independent bound. Modulo T, the rational unit 2^n/(−c) and 2^{n'}/(−c)^f are both 1. The lattice of relations generated by (n,−1) and (n',−f) has determinant |Δ|. Apply Minkowski to the weighted diamond |u|log2+|v|log c≤R, of area 2R²/(log2 log c). For R arbitrarily above √(2|Δ|log2 log c) this gives a nonzero relation (u,v). Since 2 and the odd integer c>1 are multiplicatively independent, 2^u(−c)^v−1 is a nonzero rational number. Its reduced numerator is a nonzero integer divisible by T and has absolute value at most 2 exp(|u|log2+|v|log c). Consequently
\[
 |fn-n'|\ge\frac{(\log T-\log2)_+^2}{2\log2\log c}.
\]
This already implies a comparable (and in the odd nonresonant range stronger) same-kernel exclusion than the sufficient sum bound above. The distinct contribution of the S-unit argument is the exact regulator and norm-generator rigidity, not a claim to the strongest congruence-only exclusion. In the resonant odd range n'=fn the elementary binomial limb argument linked above supplies a wider exclusion without any kernel assumption.
