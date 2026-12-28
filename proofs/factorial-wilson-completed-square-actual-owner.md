# An actual one-owner endpoint exclusion from Wilson completion of a square

AI-assisted conditional proof note, 28 December 2026. All exclusions below are conditional on the named rational ABC statement as an explicit unproved input. This is a pointwise *single* square-contact restriction at an actual prime p in a special short-Wilson-representative regime; it does not bound generic Wilson quotients or solve #1102.

Fix a nonzero integer c, prime p large, h=p−1−n with 0<=h<p, and write s=c(-1)^h, W=W_p=((p−1)!+1)/p, H_h=sum_{j<=h}1/j, K=(s h!−1)/p. At actual p²|n!+c, K is integral, by Wilson reflection, and W≡H_h−K modp. Put L=lcm(1,...,max(h,1)). Suppose W≡a/b modp with integers b>0, p∤b, and let D=bL, U=bL H_h−aL in Z. Then J=(D K−U)/p is an integer. The exact integer equality is

 s D h! = J p² + U p + D.                 (1)

If J=0, this merely says a/b=H_h−K exactly. In particular for h>=2 the reduced denominator of H_h must divide b. Since that denominator has 2-adic valuation floor(log_2 h), this is impossible for bounded b and unbounded h. A nonzero tame marker demands h!≥(p−1)/|c|, so h→∞.

If J!=0, complete the square:

 M=4J s D h! = B²+R,
 B=2Jp+U, R=4JD−U².                       (2)

When h→∞, R cannot vanish: then J=U²/(4D), and (1) gives s h!=(1+Up/(2D))². The sign forbids s<0; for s>0 a prime in (h/2,h] not dividing fixed c occurs to exact exponent 1 in s h!, contradicting rational square. (Bertrand prime existence suffices.) This also treats U=0 with J≠0, where R=4JD nonzero.

## GCD-safe radical accounting

Use rational abc in its integer three-term form: for any fixed ε>0, a primitive nonzero signed triple with sum zero has max absolute term ≤C_ε rad(product)^{1+ε}. In (2) let g=gcd(M,B²,R)>0. Primitive radical ≤rad(M)|B||R|/g termwise: if a prime divides g, the primitive triple contributes at most that prime once, rad(M) already contributes it, and |R|/g is integer. If it does not divide g, use rad(B²)≤|B|, rad(R)≤|R|. Hence
 log|M|≤(1+ε)(log rad(M)+log|B|+log|R|)+O_ε(1)
 because the log g correction on the right is −ε logg≤0. This avoids any assumption on gcd of J,U,D.

Let T=log p/loglog p, assume h<=C T for fixed C>0, and write
 β=log b/logp, ρ=log rad(b)/logp, θ=max(0,log|U|/logp) (θ=0 if U=0), j=log|J|/logp.
All estimates uniform on bounded exponent ranges; log L and log rad(h!) are O(h)=o(logp). Suppose β,θ≤1−δ for some fixed δ>0. Then since J nonzero, (1) gives |s D h!|=|J|p²(1+o(1)), sign J=sign s; hence
 log|M|=(2j+2+o(1))logp,
 log rad(M)≤(j+ρ+o(1))logp,
 log|B|=(j+1+o(1))logp,
 log|R|≤(max(j+β,2θ)+o(1))logp.
Moreover j<=C+β−2+o(1), by Stirling (if C+β<2−δ, J≠0 impossible even directly). Thus abc implies the necessary condition
 **ρ+max(j+β,2θ)≥1−o(1)**.
In particular if fixed margins satisfy
 C+2β+ρ < 3,   2θ+ρ < 1
 uniformly by some positive constant gap, then J≠0 is impossible for sufficiently large p. The exact J=0 rational equality is the only remaining branch.

A refined pointwise form retaining the combined radical is
 log rad(J D R) >= log(|J|p)−(log g)/2−o(logp).
Indeed the primitive radical is at most rad(MR)|B|/sqrt(g) termwise: at primes dividing g, rad(MR) supplies the possible primitive prime and v_l(B)≥v_l(g)/2; at other primes the inequality is immediate. Since primitive height is |M|/g~B²/g, abc gives log rad(MR)≥(1−o(1))log(|B|/sqrt(g)), and rad(MR)≤rad(JDR) exp(o(logp)). This refinement is only strong when g is controlled; the size-based condition above requires no gcd bound.

## Clean bounded-denominator corollary

Fix ε,η>0 and a positive integer B0. Suppose actual prime p has W≡a/b modp with 1<=b<=B0 and |a|<=p^{1/2−η}. Then for all sufficiently large such p there is no actual square contact with nonzero tame marker and
 h<= (3−ε) log p/loglog p.
Indeed β,ρ=o(1), θ<=1/2−η+o(1), C=3−ε. J≠0 excluded by the above; J=0 impossible since b bounded and h→∞. Includes W=0 or any centered integral representative |W|<=p^{1/2−η}. Zero tame markers at h=0 or1 remain possible and obey exact Wilson residue requirements.

The earlier endpoint Wilson reconstruction handles h<= (2−ε)T by integer-size lifting and harmonic denominator. This extends a *single* actual prime's exclusion from coefficient 2 to 3 for the indicated small Wilson representative. It makes no claim that such primes have any positive density or that generic p meets the representative hypothesis. For general b,a with polynomial size, the same upper-band exclusion holds under the margins above, but J=0 can occur if b includes harmonic denominator. One may require e.g. b not divisible by 2^{floor(log_2 h)} to exclude J=0; or simply b fixed.

Source input: the rational ABC statement formulated in [the checked conditional reduction](factorial-radical-deficit-checked-abc.md). Here ABC is an explicit assumption, not asserted as established. No additional unproved hypothesis is used.

## Square smooth predecessor extension: degree d+3, single contact

Let F(T)=G(T)^2 be a fixed nonconstant square of a monic integer polynomial G with G(0)=±1; d=deg F. Assume F(p)|h! and actual p²|n!+c as before. Such an F is positive for large p, p∤F(p), and F(p)≡1 modp. Put B_0(T)=(F(T)−1)/T in Z[T]. Since F(p)|h! and p is a unit modulo F(p), K−B_0(p)=(s h!−F(p))/p is divisible by F(p). Define I=(K−B_0(p))/F(p). Then exactly
 s Q_h = 1+p I, Q_h=h!/F(p)>0 integer.
The quotient Q_h is h-smooth; moreover s Q_h cannot be a rational square when h is large, since F(p) is an integer square and s fixed up to sign, so s h! not a square by prime in (h/2,h]. From actual Wilson relation,
 W'=(W+B_0(p))/F(p) ≡ H_h−I modp.
Here W' is congruent to W+F'(0) modulo p, a fixed affine shift.

Suppose W'≡a/b with b bounded and |a|<=p^{1/2−eta}. Set D=bL, U=D(H_h−a/b), J=(D I−U)/p. Then
 s D Q_h=p²J+pU+D
 exactly. This is the same equality (1) with Q_h in place of h!. Its radical is ≤rad(h!), and log Q_h≤(C−d+o(1))log p for h<=C T. If h large and actual nonzero marker, J=0 impossible by bounded denominator because it gives a/b=H_h−I exactly. R=0 in the completion square still impossible by the parity kernel of Q_h (as above). Thus all preceding radical estimates apply with effective height exponent C−d. Taking C=d+3−epsilon proves:

**For every fixed square polynomial F=G² with G(0)=±1, bounded b, and |a|<=p^{1/2−eta} for W' (equivalently for W up to fixed numerator shift), no actual nondegenerate square owner satisfying F(p)|h! can have h<=(d+3−epsilon)T.**

E.g. F(T)=(T−1)² gives coefficient 5 rather than prior ordinary inverse-complement lower threshold 3 and depth-two pair uniqueness threshold 4. Higher F=(T±1)^{2k} similarly. This remains a special smooth-predecessor condition. No claim that generic primes satisfy it. In fact other polynomials with multiple distinct roots are unlikely/ruled out under checked polynomial radical arguments at such tiny smoothness bound; we make no such generality claim.

## Asymmetric two-contact corollary without smooth predecessor

Suppose at same p and fixed bounded signed menu there is an actual square contact at h_1<=(3/2−delta)T. If it has nonzero marker, the natural Wilson representative a/b=H_{h_1}−K_1 has b the harmonic denominator, b=p^{o(1)}, |a|<=p^{1/2−delta+o(1)}. For a possible second h_2<=(3−epsilon)T, D=bL_{h_2}=p^{o(1)}, U=D(H_{h_2}−a/b)=O(p^{1/2−delta+o(1)}). Size-based abc completion excludes J!=0, so J=0 forces H_{h_2}−K_2=a/b=H_{h_1}−K_1 literally. Harmonic fractional parts distinct for h>=2, and nonzero markers force h→∞, hence h_2=h_1 and shift equal. A degenerate second marker h=0 or1 has integral natural representative and cannot coincide. If the first is degenerate h=0,1, its W residue is 0 or1, and bounded-integral corollary excludes any nondegenerate second (the two degenerate residues are themselves distinct). Thus a square contact in the first shorter coefficient-1.5 strip suppresses all other same-p square contacts through coefficient3 (fixed menu). This is secondary shared-owner consequence; the principal new statements above concern a single actual candidate independently of a second.


For clarity, harmonic fractional-part distinction in the asymmetric corollary: for positive integers h_1<h_2, the interval h_1<j<=h_2 contains a unique integer j_* of largest 2-adic valuation. Indeed if two distinct maxima v occurred, an intermediate multiple of 2^{v+1} would lie between consecutive multiples of 2^v having odd quotient (or between the two chosen maxima), contradicting maximality. If the maximum v>=1, the difference H_{h_2}−H_{h_1}=sum 1/j has exact 2-adic valuation −v and is not integral; if v=0 then there is only one integer in the interval (two odd numbers would enclose an even), so the difference is 1/j with j>=2, again nonintegral. Also H_h nonintegral for h>=2 by the same argument on 1..h. Thus literal equality H_{h_2}−K_2=H_{h_1}−K_1 is impossible for distinct nondegenerate offsets, independently of their sizes. This proof is elementary and does not rely on a density statement.