# Every sufficiently large rank has near-total primitive ordinary log mass in a fixed Lucas sequence

31 December 2026. AI-assisted consequence of the named, independently verified degree-uniform Alpöge–Anonymous–Claude relative abc theorem. We first give a fixed algebraic-base ideal statement and then a rational-prime corollary for fixed nondegenerate Lucas sequences (including Fibonacci). No fixed-shift squarefree-infinitude claim.

## 1. Fixed algebraic base statement

Let K be a FIXED number field of degree k, α,β nonzero algebraic integers whose principal ideals are coprime, and γ=α/β not a root of unity. Define h_γ=h_abs(γ)>0. For D tending to infinity set M=Phi_D(α,β)∈O_K, nonzero. A native prime ideal q|M is one at which α,β are units and the reduction of γ has exact multiplicative order D in its finite residue field. Write e_q=v_q(M) and Nq=|O_K/q|.

We prove
  log|N_K/Q M|−sum_(q|M) log Nq ≤ (65536 log2+o(1)) k φ(D) h_γ/loglog D,              (1)
  sum_(q native,e_q=1) log Nq = (1−o(1)) k φ(D) h_γ.                                 (2)
The asymptotics are for fixed K,α,β. No uniformity in growing algebraic bases is asserted. In particular every sufficiently large rank has an actual ordinary (exact valuation one) native prime ideal.

## 2. Exact external input

Use the slope-one component of AbcInequalityRelative.AllDegrees at pinned published source commit d4095ece07abc1a29b3b774a14932f72dc158b13:
https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/d4095ece07abc1a29b3b774a14932f72dc158b13/statements/AbcInequalityRelative.lean
with actual proof wrapper
https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/d4095ece07abc1a29b3b774a14932f72dc158b13/projects/02-sharp-mordell-faltings-bmy/src/Statements/AbcInequalityRelativeProvedB.lean
(statement and proof-wrapper blobs a0be418f0c5a4acb539d227a5e9dad3fd84cb7d4 and 0a9737abed12ecf7bd425c599e2a0526c5ccffab). Andrew V. Sutherland's independent verification report dated 16 Dec 2026, https://math.mit.edu/~drew/alpoge-anon-claude/, lists this exact target as passed with eight per-target checks, whole-project closure replays, standard axioms only. We use this published verified theorem as a theorem, without independently rerunning its Lean proofs.

Its inequality, for all number fields L, all x∈L\{0,1}, all t≥0 integers, is
  h_abs(x) ≤ A_t rad_abs(x)+B_t log|disc L|/[L:Q]+C_t(1+log[L:Q])^E_t,
  A_t=1+1/(t+1), B_t=E_t=2^(2^13(t+2)), C_t=2^(2^(2^16(t+2))),
where h_abs is normalized relative logarithmic height and rad_abs sums log norms of distinct finite prime ideals at which x or x−1 has nonzero additive valuation, divided by [L:Q].

## 3. Archimedean logarithmic norm estimates for fixed algebraic bases

For each embedding σ:K→C, put M_σ=max(|σ α|,|σ β|)>0. For integer v≥1,
  log|σ(α^v−β^v)|=v log M_σ+O_(K,α,β)(log(2v)).
If the two absolute values are unequal, the factored error log|1−z^v| with fixed |z|<1 is bounded. If equal, σ γ lies on the complex unit circle and is not a root of unity. The standard complex linear-forms-in-logarithms lower bound (Baker–Wüstholz, Logarithmic forms and group varieties, J. reine angew. Math. 442 (1993), 19–62) gives |1−(σ γ)^v|≥c v^(−C) for fixed γ and embedding. Specifically choose an integer j nearest v arg(σγ)/(2π), and apply the theorem to the nonzero linear form v log(σγ)−2j log(−1), with fixed complex logarithms and integer coefficients O(v); on the bounded imaginary interval the exponential difference is comparable to the form's modulus. The upper bound is ≤2. This proves the stated error for every embedding. There are finitely many embeddings, so the constants may be fixed throughout.

Because (α),(β) are coprime ideals, the absolute height satisfies
  k h_γ = sum_(σ over all k complex embeddings, with complex conjugates separate) log M_σ.
Indeed the finite denominator part of the relative height is exactly log|N β|; adding this to the sum of positive archimedean logs of |σ γ| gives the displayed formula. By Möbius inversion of α^u−β^u=prod_(v|u)Phi_v(α,β),
  log|N Phi_D(α,β)| = k φ(D) h_γ + O(τ(D) log(2D)).                                 (3)
This error is o(φ(D)/loglog D) by the standard divisor bound. More generally for d,h≥1 with dh=D and A=Phi_d(α^h,β^h),
  log|N A|=k φ(d)h h_γ + O(τ(d)log(2D)).                                             (4)

## 4. Cyclotomic compositum and exact ordinary-prime radical transport

For d≥1 set L=K(ζ_d), a Galois extension of K, f=[L:K]. The primitive d-th roots partition into r=φ(d)/f orbits under Gal(L/K); r≤k. Each orbit has exactly f elements because a primitive ζ generates L over K. Let ζ_i be one representative per orbit, and write
  A_i = Norm_(L/K)(α^h−β^h ζ_i) ∈ O_K.
Their exact product is A=Phi_d(α^h,β^h). Define x_i=γ^h/ζ_i∈L. It is neither 0 nor 1 (γ is not a root of unity), and its absolute logarithmic height is h h_γ because multiplying by roots of unity preserves height.

We have normalized log|disc L|/[L:Q]=O_K(1+log d) and log[L:Q]=O_K(1+log d). For an elementary discriminant justification, let P_i be the monic minimal polynomial of ζ_i over K, in O_K[X]. All P_i are monic distinct factors whose product is Phi_d. The relative field discriminant divides the order discriminant (disc P_i); the polynomial product discriminant formula shows disc P_i divides disc Phi_d as ideals of O_K, since all other discriminants and resultants are integral. Thus log norm of the relative discriminant is at most k log|disc Phi_d|≤k φ(d)log d (for d=1,2 trivial). The tower discriminant identity and φ(d)/f=r≤k prove the bound above. In particular L/K is unramified at every prime ideal of K outside rational primes dividing d.

Consider a prime ideal q of K not lying over d or any rational prime dividing N(αβ), so α,β units at q. If q divides A, reduce the full product of linear factors modulo any prime P of L above q. The distinct primitive d-th roots remain distinct since the residue characteristic is prime to d; thus exactly one of them equals γ^h in that residue field. This root has order d and is in the residue subfield of K, so d|Nq−1. The relative Frobenius acts on ζ by raising to Nq and fixes K, hence is identity. Consequently q splits completely in L/K. Fixing one prime P₀ above q and using the simply transitive relative Galois action on primes above q, the unique matching primitive root specifies exactly one orbit i and exactly one prime P above q at which α^h−β^h ζ_i vanishes. This prime has absolute norm Nq. Conversely such a vanishing forces q|A. Thus across all x_i, the sum of UNNORMALIZED radical contributions above these good q is exactly sum_(q good,q|A) log Nq.

For all q over d and over rational primes dividing N(αβ), use the bound per orbit sum_(P|q) log NP ≤ f log Nq. There are r orbits, so their total unnormalized contribution is at most φ(d) sum_(q exceptional) log Nq = O_(K,α,β)(φ(d)(1+log d)); the exceptional sum over q dividing d is at most k log rad d, and the other support is fixed. This includes primes where x_i has a denominator, avoiding any integral-base assumption. We obtain
  [L:Q] sum_i rad_abs(x_i)
    ≤ sum_(q|A) log Nq + O_(K,α,β)(φ(d)(1+log d)).                                  (5)

## 5. Rank localization and applying the named inequality

As in the integer and rational base notes, fix ε∈(0,1), set
  t=floor((1−ε)loglog D/(65536 log2)),
  H=(log D)^(1−ε/2), T=(log D)^(1−ε/4).
Start d=rad D, h=D/d. If log h<H remove successive primes ℓ>T from d into h until log h≥H. This is possible for every large D: the starting log rad D exceeds log D−H, and small primes ≤T carry log mass O(T)=o(log D). The dropped-prime reciprocal sum is ≤H/(T log T)+1/T=o(1/loglog D), allowing the last dropped prime to overshoot. Thus
  φ(D)/(φ(d)h)=1−o(1/loglog D),   h≥exp H.
The monic polynomial Phi_D(X) divides Phi_d(X^h) since primitive D-roots map by h-th power to primitive d-roots; homogenizing gives actual algebraic integer divisibility M|A. By (4) and τ(d)/φ(d)≪loglog(3d) (the crude τ(d)≤d is sufficient), the error there is negligible relative to φ(d)h/loglog D. Hence log|N A|=(1+o(1/loglog D)) k φ(D)h_γ.

Apply the named inequality separately to each x_i and multiply by [L:Q], then sum over i. The left total is k φ(d)h h_γ, and (5) bounds the radical term. The discriminant and degree terms summed and multiplied by field degree are bounded by
  O_K(k φ(d)[B_t(1+log d)+C_t(1+O_K(1+log d))^E_t]).
Here log C_t=O((log D)^(1−ε)), E_t=O((log D)^((1−ε)/8)), log B_t=O(loglog D), so the bracket including fixed support terms is ≤exp(o(H)), negligible compared with h≥exp H even after dividing by loglog D. Rearranging gives
  log|N A|−sum_(q|A) log Nq
     ≤ (1/(t+2)+o(1/loglog D)) k φ(d)h h_γ.
The normalized ideal radical deficit is monotone under integral divisibility, so use M|A, degree comparison and arbitrary fixed ε→0 to prove (1). The total ordinary-plus-repeated log mass is log|N M|. Repeated ideals contribute at most twice the deficit (integer e≥2 implies e≤2(e−1)). Exact-once nonnative prime ideal factors can only occur over the rational prime divisors of D: outside Dαβ, separability of X^D−1 in the residue field implies exact order for a root of Phi_D. Ideals over αβ do not divide M by coprimality of the original pair and the extreme terms of the homogeneous polynomial. Thus the nonnative exact-once log mass is at most k log D, negligible in (3). This proves (2).

## 6. Rational primitive ordinary factors for fixed Lucas sequences

Let P,Q be fixed coprime rational integers, Q≠0, with roots α,β of X²−PX+Q distinct and γ=α/β not a root of unity (a nondegenerate Lucas sequence). These are nonzero algebraic integers in a field K of degree k=1 or 2, and their principal ideals are coprime because any common prime ideal would divide both α+β=P and αβ=Q, impossible. For D>1, the homogeneous polynomial Phi_D is symmetric in its arguments (D=2 is X+Y; for D>2 reciprocity gives symmetry). Thus M_D=Phi_D(α,β) is a nonzero rational integer: it is integral and, in a quadratic field, invariant under the nontrivial conjugation swapping roots. For K=Q it is already rational; use its absolute value if negative.

At every unramified rational prime q outside 2Q(P²−4Q), Galois conjugation preserves the native/ordinary condition of a prime ideal q above q, since it swaps γ with its inverse, preserving multiplicative order. The ideal exponent equals the rational integer exponent because such q is unramified. Thus for native q it is a true primitive exact-once rational factor precisely when the ideal exponents equal one. Dividing (1) and (2) by the fixed degree k and removing the finitely many ramified/excluded rational primes at exact-once log cost O(1), we get
  log |M_D|−log rad|M_D| ≤ (65536 log2+o(1)) φ(D) h_γ/loglog D,
  sum_(q primitive native and v_q(M_D)=1) log q = (1−o(1)) φ(D) h_γ.
For the deficit identity, any ramified rational q causes an additional nonnegative ideal deficit: summing e_P v_q(M_D)−1 over primes P|q weighted by residue degrees is at least k(v_q(M_D)−1), since sum_P e_P f_P=k and sum_P f_P≤k. So the divided ideal bound gives the required rational bound even at ramified q.

The Lucas U_D=(α^D−β^D)/(α−β) is the product of the homogeneous Phi_v over v|D,v>1. Each native q outside the fixed exclusions divides no other v factor and therefore v_q(U_D)=v_q(M_D). In the quadratic case, when q splits the order D divides q−1; when inert, Frobenius swaps α and β so γ^q=γ^−1 in the residue field and D divides q+1. For K=Q only q−1 is needed. These are the ordinary primitive primes in the exact Lucas sense; LTE at unramified places also gives v_q(U_(q−(Δ/q)))=1, Δ=P²−4Q, because D divides q−(Δ/q) and its quotient by D is prime to q. In particular the Fibonacci sequence (P=1,Q=−1, Δ=5, h_γ=log((1+sqrt5)/2)) has an ordinary primitive, hence non-Wall-Sun-Sun, prime at every sufficiently large rank.

For a large ordinary representative, all eligible q lie in the two progressions ±1 mod D. The Brun–Titchmarsh argument from the earlier all-rank integer note, summed over these two progressions, shows that primes up to x=c φ(D)^2 h_γ have log mass at most (8c+o(1))φ(D)h_γ. Taking any fixed c<1/8 and using the preceding near-total ordinary mass, some actual ordinary primitive q satisfies q≥(1/8−o(1))φ(D)^2 h_γ for every sufficiently large D. This yields a quantitative genuine ordinary primitive source at every rank, not merely an odd-valuation primitive divisor, but still does not exclude a simultaneous repeated primitive prime or prove entire squarefree Lucas terms.
