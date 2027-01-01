# Uniform Mordell–Weil saturation of the actual factorial CM orbit

1 January 2027. Strengthens the [all-exterior rank theorem](factorial-orbit-rank-all-owner-denominator-height-exact-CM.md), using the actual factorial denominator logmass and a small-modulus ray-class prime sieve. Inspired by the [uniform Fermat saturation theorem](fermat-uniform-orbit-saturation-index.md), but here a single 2-adic denominator yields only n rather than log(n!) height, so the second step genuinely needs the additional prime bank. No unrestricted owner exclusion, rank upper bound, or assertion on the full Mordell–Weil group.

Retain fixed positive c0, F=n!/c0 integral for large n, F+1=D z², α=F^(1/8)>0, ζ=ζ8, B=Q(α,ζ), [B:Q]=32, B'=B(√D) of degree≤64. Let Q_j be the four actual second-CM points on E_2:y²=x³−4Dx²+2D²x, as in the uniform orbit theorem. Their Z-span is independent modulo torsion, equal to the free rank-two O_2=Z[√−2] module with basis Q_0,Q_1, and point heights O_{c0}(n log n). Their fixed untwist on E'_1:y²=x³−4x²+2x has formal logs at all sufficiently deep factorial denominator places, with common sign,
\[
 G(\zeta^j\alpha),\quad G(s)=\int_0^s (u²-1)/\sqrt{1+u^8}\,du=-s+s³/3+\cdots.
\]

**Theorem.** Write Γ=E_2(B)/E_2(B)_tors and \(\Lambda=\sum_{j=0}^3\mathbb Z[Q_j]\subset\Gamma\). The saturation index
\[
 I=[\Gamma\cap(\Lambda\otimes\mathbb Q):\Lambda]
\]
is bounded by a constant depending at most on c0, uniformly all sufficiently large n. Consequently the four-point orbit remains freely independent modulo every prime larger than that fixed constant, without exterior-p or actual-contact restrictions.

## 1. Minkowski, Northcott and the first 2-adic gain

The saturated lattice in coefficient coordinates Q^4 contains Z⁴ with covolume 1/I. Minkowski gives a nonzero rational vector c=(c_j) in the saturation with |c_j|≤2 I^(-1/4) and denominators dividing I. Let R∈E_2(B) represent its class; thus I R−Σ[I c_j]Q_j is torsion. R is non-torsion and the canonical height triangle inequality yields
\[
 \hat h(R)\ll_{c0} n\log n/\sqrt I.
\]
Untwisting to fixed E'_1, R' lies in degree≤64; Northcott gives I≪(n log n)^2.

At any selected place over 2 of B', its local degree over Q_2 is≤64. There are finitely many isomorphism classes of such extensions (standard finiteness theorem for p-adic fields); the fixed curve over each has compact local group with open deep formal subgroup H given by v_2(t)≥2. Each quotient finite, and H torsion-free by injective formal log. Choose a fixed integer M_2 annihilating all these finitely many quotient groups. It also kills all their local torsion. All rotated points are deep formal for large n, since v_2(α)=v_2(F)/8=(1+o(1))n/8 and √D z is the common sign of √(1+α^8); indeed F divisible8 and √D already Q_2-rational. The analytic G(s) expansion is valid at such high depth even at2 (binomial coefficients have 2-adic valuations≥−2j at degree8j, integration divides by odd exponents). Thus local formal logs give exact
\[
 \log(M_2R')=\pm M_2\sum c_j G(\zeta^j\alpha).
\]
S=Σ c_j ζ^j is nonzero by the rational basis; the nonzero algebraic integer I S has absolute norm ≪I³ (use |I c_j|≤2 I^{3/4}), so v_2(S)=O(log(2I))=O(logn), since 2 totally ramified in Qζ8. All higher terms have valuation≥3v_2(α)−v_2(I), strictly greater than the leading −α S for n large. Hence v_2(t(M_2R'))=v_2(α)+O(logn)=(1+o(1))n/8. Its negative x-height contribution at this one completion is ≫n after the bounded local degree weighting. The fixed-curve canonical height comparison gives \(\hat h(M_2R')\gg n\). Comparing with M_2² times the earlier upper bound gives
\[
 I\ll_{c0}(\log n)^2.
\]
This first gain is unconditional without any prime distribution input.

## 2. A fixed-multiplier good reduction prime bank

Let K_2=Q(√−2), O_2 its class number one maximal order. The fixed E'_1 has full CM over K_2, good reduction outside 2, and its Hecke character has fixed conductor supported above2. For a degree-one prime ideal (β) above rational split q odd, whenever β≡1 modulo that conductor, the Frobenius on the fixed CM curve is β (or its conjugate if using conjugate infinity type; all norm criteria below invariant under conjugation). Thus
\[
 \#E'_1(\mathbb F_{q^f})=N_{K_2/\mathbb Q}(1-\beta^f).
\]
This is the standard CM Frobenius formula used in the previous class-killer bank theorems.

Fix a sufficiently large absolute integer L_0 so that for all rational ℓ>L_0,
\[
 1-\frac{64}{\ell-1}\ge \ell^{-1/8}.
\]
At each fixed odd prime ℓ≤L_0 prescribe β≡1+ℓ mod ℓ² in O_2. At2 prescribe β≡1+2^t mod2^{t+1} for sufficiently large FIXED t≥3, ensuring β≡1 modulo the fixed CM conductor and distinguishing its sign (β≡1 mod4). Then
\[
 v_\ell(N(1-\beta^{32}))=2\quad(\ell\le L_0\text{ odd}),
 \qquad v_2(N(1-\beta^{32}))=2(t+5).
\]
Indeed for odd ℓ the binomial coefficient of the leading ℓ term is 32, a unit, divided by ℓ leaves a unit modulo ℓO_2; higher terms divisible ℓ². At2 repeated squaring gives exactly 2^{t+5} times a unit modulo2O_2 by the fixed deep initial congruence, since each squaring raises the 2-divisibility exactly one. Taking norm gives the stated rational valuations even at the ramified 2-prime. These conditions deliberately bound small prime valuations by FIXED constants rather than trying to avoid them (which could be impossible for the growing residue fields).

For each large rational prime ℓ|I (ℓ>L_0), impose instead that β^32−1 be a UNIT modulo ℓO_2. If ℓ splits, the unit residue ring is F_ℓ^××F_ℓ^×, and the fraction of choices excluded is at most 64/(ℓ−1), because neither coordinate may be a 32nd root of unity. If ℓ inert the fraction excluded is at most 32/(ℓ²−1), smaller. Thus in either case the allowed fraction is ≥ℓ^(-1/8). By CRT the chosen fixed small-prime residue conditions and all large-prime admissible residue classes have total fraction in the units modulo the rational-product O_2 modulus at least
\[
 c_* \prod_{\ell\mid I,\ \ell>L_0}\ell^{-1/8}\ge c_* I^{-1/8}
\]
with c_*>0 fixed. All classes have β≡1 mod4, so none are identified with each other by the unit −1; in the ray class group (class number1 and units ±1) their fraction is at least this bound. The modulus norm is \(O(\operatorname{rad}(I)^2)\ll(\log n)^4\) times a fixed constant, including the small-prime conditions.

We need a uniform prime count for these residue constraints. For precision a stronger primary result than necessary is Darbar–Mukhopadhyay–Viswanadham, *Bounded gaps between product of two primes in imaginary quadratic number fields*, Res. Number Theory 9, 11 (2023), Lemma 8 equation (3.2), https://link.springer.com/article/10.1007/s40993-022-00421-x. They prove the imaginary-quadratic ray-class Bombieri–Vinogradov estimate (via Huxley), giving for any fixed A>0, every individual ideal modulus of norm in the range 4< N(m)≤x^{1/2}/(log x)^B, and every ray class, the prime ideal count equal to total prime ideals divided by the ray class number, with error O_{K_2,A}(x/log^A x), also uniformly for endpoints ≤x. This follows by taking one nonnegative term of their stated summed max error bound. The norm-logarithmic modulus here lies within that range for every dyadic interval [X,2X] with n^{1/10}≤X≤n^{1/5}/2, uniformly (fixed constants, n eventually large). Sum across ≤O((log n)^4) classes and choose A large (e.g. 12), so errors negligible compared with the allowed fraction ≥c I^-1/8≫(log n)^−1/4 times X/logX. By the prime ideal theorem, this gives ≫ I^-1/8 X/logX prime ideals in those admissible classes in each such dyad. Discard degree-two prime ideals (O(√X) in that range) and count each rational split prime at most twice. We obtain
\[
 \#\{q\in[X,2X]\text{ selected rational split primes}\}\gg I^{-1/8} X/\log X.
\]
For each such prime choose the generator β of its prime ideal lying in the allowed class, possible by the definition of the ray class. Its normalization β≡1 mod conductor ensures the fixed CM Frobenius criterion. No distribution of factorials modulo varying primes is assumed here.

At any q in this bank, q<n and q∤c0 for large n; thus q|F and D z²=F+1≡1 modq makes √D already in Q_q. The extension B/Q is a Galois 2-group of order32 (splitting field of X^8−F), so every residue degree f at a B'-place above q divides32, since the extra √D is locally trivial. On the fixed good untwist E'_1 the reduction group order is N(1−β^f), a positive integer dividing N(1−β^{32}) since f|32. Consequently
\[
 \gcd\big(I,\#E'_1(\mathbb F_{q^f})\big)\mid M_1
\]
for a fixed M_1 consisting only of the bounded small prime powers just proved. Thus the residue order of an I-torsion point is killed by M_1 uniformly ALL local places in the selected bank. No assertion about the precise ramification degree of α is necessary.

## 3. Height lower bound forces I bounded

On the fixed E'_1 all torsion points of degree≤64 form a finite set by Northcott (canonical height0, hence bounded x-height); choose fixed M_0 killing their orders. The torsion relation I R'−Σ[I c_j]Q'_j is killed by M_0. At every q of the selected bank all Q'_j are formal, since v_q(α)=v_q(F)/8≥n/(16q) tends to infinity uniformly here; their reduction is O. Thus I kills the reduction of M_0R'. By the previous gcd bound, M R' lies in the local formal subgroup for M=M_0 M_1 fixed. Taking local logarithms and dividing by I gives
\[
 \log(MR')=\pm M\sum c_jG(\zeta^j\alpha).
\]
Formal log converges and is injective throughout the positive-valuation formal group of these q-adic places for sufficiently large q: the ramification index is bounded by64 and a nonzero depth≥1/64 exceeds 1/(q−1). Common twist branch is local, and all Q'_j use the same sign, so the expansion applies.

At the selected q we have q≥n^{1/10}≫I by the first gain. Moreover the absolute norm of I S has logarithm O(log(2I))=O(loglogn), so no such q can divide it once n large. Thus S is a unit at ALL places over q, and all c_j integral locally. The higher log terms have strictly greater valuation than the leading −α S; since q>M, the fixed multiplier is a unit there. Therefore \(\log(MR')\) and its formal parameter have exact valuation v_q(F)/8, and
\[
 v_q(x(MR'))=-v_q(F)/4
\]
at every B'-place above each selected q. This gives a negative x-height contribution \(\frac14 v_q(F)\log q\) per rational q, averaged over all local degrees as usual. In the selected dyadic intervals q≪n^{1/5}, we have v_q(F)≥floor(n/q)≥n/(2q), as q∤c0. Each admissible dyad contributes ≥c n I^-1/8 to h(x(MR')), because each q contributes ≥c n log X/X and the selected prime count is ≫I^-1/8 X/logX. There are ≫log n disjoint dyadic intervals in [n^{1/10},n^{1/5}], so
\[
 h(x(MR'))\gg_{c0} n\log n\, I^{-1/8}.
\]
The fixed-curve height comparison gives the same order lower bound for \(\hat h(MR')\). But M fixed and the initial Minkowski height bound yield
\[
 \hat h(MR')=M^2\hat h(R)\ll_{c0} n\log n\, I^{-1/2}.
\]
Comparing implies \(I^{3/8}\ll_{c0}1\), proving uniform saturation. Enlarge constant for finitely many smaller n if desired.

If p greater than the bounded index, the four-point lattice injects in Γ/pΓ, hence the actual points remain independent in E_2(B)/pE_2(B): any p-divisibility would imply corresponding dependence after passing to Γ. Its exact O_2-basis property then gives the two λ-independent classes for all such p. This is a saturation result for the explicit orbit span, not an upper bound on other Mordell–Weil rank or Tate–Shafarevich groups; no unrestricted owner exclusion follows.
