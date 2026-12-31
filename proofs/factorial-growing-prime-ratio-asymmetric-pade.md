# Exponential prime-exponent gap for actual shifted-factorial ratios via asymmetric Padé

31 December 2026. Extends the [full smooth-modulus truncation](factorial-growing-prime-ratio-smooth-truncation.md). New Padé step replaces the near-cubic range by exponential gaps. Classical Brun–Titchmarsh and elementary multinomial divisibility; no abc, effective Diophantine theorem, or cofactor model. This is a relation between entire actual shifted values, NOT a generic isolated square-owner exclusion.

## Statement

Fix signed nonzero integer c and let q be odd primes tending to infinity with n and log q=o(n log n). Suppose m>n and
(m!+c)/(n!+c)=(x/y)^q, x>y≥1 positive coprime integers.
Write A=n!/|c|, H=log A, s=sgn(c); n large makes A an integer. For c>0 any such sequence satisfies
liminf log m / (q log n) ≥ 1.
For c<0, for every fixed ε∈(0,1/2) no actual ratios on such sequence satisfy BOTH
log m ≤ (1−ε) q log n,       log m ≤ (1/2−ε) H
for all sufficiently large n (uniform in m along the q regime). In particular for q=o(n), both signs require liminf log m/(q log n)≥1. At q≥κ n/log n and q=o(n), this gives m≥exp((κ−o(1))n), much stronger than the elementary near-cubic relation. For an integer ratio y=1 with c>0 and q/n→∞, no ratios exist at all in this exponent regime: n!+c divides m!+c, but m≥n!+c would imply m! divisible by n!+c and hence contradict fixed c, so log m≤H+O_c(1)=o(qlog n).

## 1. Local-good modulus and size

As in the audited truncation theorem let
A_g=∏_{p|A, p≠q, p≠1 mod q}p^{v_p(A)}, E=log(A/A_g).
The classical Brun–Titchmarsh estimate (elementary direct estimate enough if q≥log²n) proves E=o(H) uniformly for q→∞: if q>n then E=0, else E≪(n/q)[log n+log q loglog(3n/q)]. At primes of A_g, x,y are units and qth powering is an automorphism on every prime-power unit group since q≠p and q∤p−1 (also p=2 since q odd). As A|m!/|c|, ratio is 1 mod A_g, so x/y≡1 mod A_g. Thus x−y≥A_g and log x≥H−E.

Put h=log(m!)/q and t=h/H. With g=gcd(m!+c,n!+c), x^q=(m!+c)/g, y^q=(n!+c)/g, so
log x≤h+O_c(1), log y≤H/q+O_c(1),
log(x/y)=h−H/q+O_c(1/q),
t≥1−o(1).
Also m/n→∞ since q→∞ and log m!≥q(H−E−O(1)).

## 2. Explicit asymmetric Padé polynomials, elementary proof

Set α=−1/q and for integers K≥J≥0 define
Q(z)=Σ_{l=0}^J binom(K+J−l,K) binom(K−α,l) z^l,
P(z)=Σ_{l=0}^K binom(K+J−l,J) binom(J+α,l) z^l.
Both constant terms are binom(K+J,K). The exact rational formal identity is
Q(z)(1+z)^α − P(z) = O(z^{K+J+1}).

Here is a self-contained proof. In Q[[z,w]], mod z^{K+J+1}, Q equals the w^K coefficient of
(1+w)^(J+α) (1+w+z)^(K−α).
Indeed expand in z; the coefficient uses binom(K+J−l,K), zero for J<l≤K+J. Multiply by (1+z)^α and make the formal coefficient-extraction substitution w→(1+z)w; extracting w^K introduces (1+z)^(-K), which cancels the other prefactors. This gives
[w^K] (1+w)^(K−α)(1+w+wz)^(J+α).
Expanding the second factor in wz, the coefficient z^l is binom(J+α,l) binom(K+J−l,K−l)=binom(J+α,l) binom(K+J−l,J) for l≤K, and zero beyond. This is exactly P.

For every good prime p≠q all coefficients of Q,P and of the residual formal series are p-integral because binomial polynomials take Z_p into Z_p by density of nonnegative integer arguments. A positive integer B=q^(K+ceil(K/(q−1))) clears both polynomials: each generalized binomial numerator is a product of terms with denominator q, and its q-denominator exponent is at most l+v_q(l!)≤K(1+1/(q−1)); denominator primes other than q absent by the integrality argument. Thus log B=O(K log q). For all l≤J, |binom(K−α,l)|≤binom(K+1,l)≤2^(K+1). For l≤J, |binom(J+α,l)|≤binom(J,l)≤2^J; thereafter each consecutive coefficient magnitude ratio is ≤1, so the bound persists through K. All coefficients of Q,P are therefore bounded by exp(O(K+J+1)), and at z=±A their absolute values are ≤A^J exp(O(K+J+1)) and ≤A^K exp(O(K+J+1)), respectively.

For positive A, Q(A)≥A^J because its coefficients are positive and its leading coefficient binom(K−α,J)≥1. For negative argument −A, provided (K+J+1)^2=o(A), we likewise have |Q(−A)|≥A^J/2 for large A. Indeed consecutive backwards coefficient ratio Q_{l−1}/Q_l equals [(K+J−l+1)/(J−l+1)]·[l/(K−α−l+1)], bounded O((K+J+1)^2) uniformly for 1≤l≤J. Thus the sum of magnitudes below the leading term is at most o(1) times that term. In either permitted case,
|P(sA)/Q(sA)| ≤ A^(K−J) exp(O(K+J+1)).
No nonzero-leading-residual assumption needed.

## 3. Congruence at every good prime, exact factorial multiplier

If m≥(K+J+1)n, the multinomial integer identity implies (n!)^(K+J+1)|m!. Hence A^(K+J+1)|(m!/|c|). By good-prime root uniqueness and convergent p-adic binomial series, the actual R=x/y is congruent to (1+sA)^α at each good prime p to depth (K+J+1)v_p(A). Multiplying by the p-integral Q and using the Padé identity, we obtain the exact integer congruence
B[Q(sA)x−P(sA)y] ≡ 0 mod A_g^(K+J+1).
This exploits the full exact factorial multiplier rather than a smooth comparator. The integer on the left has magnitude at most the sum of two archimedean terms with log bounds
JH+h+O(K log q+K+J+1),
KH+H/q+O(K log q+K+J+1),
while the modulus log is (K+J+1)(H−E).

## 4. Contradiction, unbounded t=h/H

Suppose log m≤(1−ε)q log n with fixed ε∈(0,1/2). For c<0 also impose log m≤(1/2−ε)H. It suffices to treat separately t bounded on a subsequence or t→∞; any counterexample sequence has such a subsequence.

In the unbounded case choose a fixed 0<δ<1/3 small enough that (1+3δ)(1−ε)<1. Put
K=ceil((1+δ)t), J=ceil(2δ t).
Since t n = n log(m!)/(qH) ≤ m log m/(q(H/n)) ≤(1−ε+o(1))m, and n/m→0, we have (K+J+1)n≤(1+3δ)t n+3n<m for large n. Thus the exact congruence holds.

The modulus log minus the first arch term log is at least KH−h+H−(K+J+1)E−O(K log q+K+J+1)≥δh+H−o(h), since E=o(H), log q=o(H), K+J≈t. The second log margin is at least JH+H−H/q−(K+J+1)E−O(K log q+K+J+1)≥2δh+H−o(h). Hence the left integer has absolute size strictly below its divisor and is zero. Therefore R=P(sA)/Q(sA) as rational numbers, provided denominator nonzero. For c>0 this follows from positivity. For c<0, K+J≈ log(m!)/(q H), so log(K+J+1)≤log m+loglog m+O(1)≤(1/2−ε/2)H, ensuring (K+J+1)^2=o(A) and the previous dominance bound.

The ratio's logarithmic absolute size is therefore ≤(K−J)H+O(K+J+1)≤(1−δ)t H+H+o(h)=(1−δ+o(1))h, whereas log R=h−H/q+O_c(1/q)=(1−o(1))h. Contradiction.

## 5. Bounded t=h/H

Here take K=J=j=ceil(2t) bounded (t≥1−o(1)). Then (2j+1)n<m since m/n→∞. Both arch bounds are ≤jH+h+o(H), and modulus log=(2j+1)H−o(H), strictly larger with uniform H margin. The congruence again gives R=P(sA)/Q(sA). The estimate in §2 applies to both signs (j bounded ensures dominance), so log|P/Q|=O(1), but log R≥(1−o(1))H→∞, impossible.

This completes the proof for every fixed ε, yielding the stated liminf and negative-sign conditional window. No claim is made for arbitrary q with log q comparable to H. These are exact higher-power ratio restrictions and still do not prove existence of squarefree shifted factorial values.


---

## Fixed prime q≥5: elementary polynomial row gap for shifted-factorial perfect-power ratios

Companion to the exact asymmetric Padé pin the preceding asymmetric Padé proof (7,379 bytes, 04:45:25 UTC). This is the same exact local/Padé mechanism, with fixed prime q and nonvanishing bad-prime mass optimized. No singleton exclusion.

For fixed integer c≠0 and fixed odd prime q≥5, for every fixed ε>0 and sufficiently large n there is no ratio
(m!+c)/(n!+c)=R^q,   n<m≤ n^{q(q−3)/(q−1)−ε},
R positive rational. This is unconditional and both signs. In particular q=5 forbids m≤n^(5/2−ε); q=7 forbids m≤n^(14/3−ε). It is a higher-kernel ratio restriction much stronger than fixed-q linear recurrence gaps; the independently named checked abc theorem in the repository already gives global exclusion with that input, which is not used here.

## Notation and local inputs

Use the same A=n!/|c|, H=log A, s=sgn(c), A_g good prime-power modulus, E=log(A/A_g), h=log(m!)/q, t=h/H, R=x/y, all as in companion pin. For fixed q, PNT in progressions and Legendre's formula give E/H→ρ=1/(q−1); the additional omitted p=q costs O_q(n)=o(H). First root congruence R≡1 mod A_g forces t≥1−ρ−o(1). Size logs x≤h+O(1), y≤H/q+O(1), log R=h−H/q+O(1), where notation logs x means log x.

For integers K≥J use the asymmetric Padé polynomials Q,P and B from companion pin. When (K+J+1)n≤m, the nonzero-modulus integer B[Q(sA)x−P(sA)y] is divisible by A_g^(K+J+1). Its two arch terms have log sizes at most JH+h+O_q(K+J+1), KH+H/q+O_q(K+J+1), and modulus log (K+J+1)(H−E). Once equality results, for both signs
log |P(sA)/Q(sA)| ≤ (K−J)H+O(K+J+1)
provided (K+J+1)^2=o(A) (automatic for positive sign; for negative sign the stated condition gives leading-term dominance and nonzero denominator). All these facts were proved in the companion pin, including the explicit formal Padé identity.

Suppose counterexamples exist in the stated polynomial m range along n→∞. Pass to a subsequence on which t is bounded and converges, or t→∞.

## Unbounded t

Let k0=(q−2)/(q−3), j0=1/(q−3). They satisfy
(1−ρ)k0−ρ j0=1,    (1−ρ)j0−ρ k0=0,    k0−j0=1.
Choose a small fixed δ>0 such that
(k0+j0+5δ)( (q−3)/(q−1)−ε/q )<1.
If exponent cutoff≤1 the original interval is empty, so assume strict positive range and such δ exists. Set
K=ceil((k0+2δ)t), J=ceil((j0+3δ)t).
Choose δ<1/2 so K≥J. Then (K+J+1)n≤m for large n: t n≤m log m/[q(H/n)], log m≤(q(q−3)/(q−1)−ε)log n and n/m→0 (unbounded t under polynomial m implies m/n→∞). Thus the exact congruence holds.

Subtract its first arch bound from modulus log, divide by tH, and take liminf. This is at least
(1−ρ)(k0+2δ)−ρ(j0+3δ)−1=δ(2q−7)/(q−1)>0.
For the second arch term the corresponding liminf is at least
(1−ρ)(j0+3δ)−ρ(k0+2δ)=δ(3q−8)/(q−1)>0,
since y log term H/q is o(tH). The additional fixed-q coefficient costs O(K+J) are o(tH). Therefore the integer is zero and R=P(sA)/Q(sA). K,J are polynomially bounded in n because m is, so the negative-argument dominance condition holds. But log|P/Q|≤(K−J)H+O(K+J)=(1−δ+o(1))tH, whereas log R=(1−o(1))tH. Contradiction.

## Bounded t

Now t→t0≥(q−2)/(q−1) and m/n→q t0 (since bounded t implies m=O_q(n), hence logs m and n asymptotic). For some integer j≥1 the strict inequalities
(2j+1)/q < t0 < j+1−(2j+1)/(q−1)
hold. Indeed these intervals overlap strictly: for q≥5 their upper-minus-next-lower is at least its q=5 value j/10+3/20>0, and their union covers (3/q,∞), which contains t0. Choose K=J=j. The first lower bound implies (2j+1)n<m, allowing the exact congruence. The upper bound gives J+t0<(2j+1)(1−ρ), a fixed first arch margin; the second margin j+1/q<(2j+1)(1−ρ) follows directly for j≥1,q≥5. The Padé congruence thus forces exact equality R=P(sA)/Q(sA), whose logarithmic magnitude is O(1) for fixed j by the leading estimate. But log R=(t0−1/q+o(1))H→∞, contradiction.

Thus there are no counterexamples in the claimed polynomial window. No analogous assertion for q=3 is made by this approach: the good-prime log mass 1/2 is exactly critical for the two archimedean bounds. The result controls common higher-power classes at arbitrary fixed c, not fresh square owners.


---

## Adjacent Padé determinant removes all sign restrictions in growing-prime factorial ratio gap

31 December 2026. Extension by the neighboring determinant argument. Same hypotheses q odd prime, q→∞, log q=o(nlog n), fixed c≠0. Then for either sign c any actual rational qth-power ratio (m!+c)/(n!+c) must satisfy liminf log m/(q log n)≥1. The extra negative-sign restriction log m<(1/2−ε)H is entirely removed. No claim of isolated square-owner exclusion.

Use the same notation α=−1/q, and P_{K,J}, Q_{K,J} from the prior pin, integer coefficient clearing B, H=log(n!/|c|), E=o(H), h=log(m!)/q=tH. The formal extraction proof in that pin actually shows exact identity Qhat_{K,J}(z)(1+z)^α=P_{K,J}(z), where
Qhat_{K,J}(z)=Σ_{l≥0} binom(K+J−l,K) binom(K−α,l) z^l
uses generalized integer binomial for the first coefficient. Indeed [w^K] extraction with (1+w)^(J+α)(1+w+z)^(K−α) gives that infinite series, and w→(1+z)w after multiplying by (1+z)^α gives P exactly. The polynomial Q_{K,J} is the truncation through l=J, and l=J+1,…,K+J are all zero. If L=K+J+1, the first omitted coefficient is binom(−1,K) binom(K−α,L)=(-1)^K binom(K−α,L)≠0 (α nonintegral). Hence
Q_{K,J}(1+z)^α−P_{K,J}=a z^L+O(z^{L+1}), a=(-1)^(K+1)binom(K−α,L)≠0.
The neighboring pair (K+1,J) has residual order L+1. Form the cross determinant
Δ(z)=P_{K+1,J}Q_{K,J}−P_{K,J}Q_{K+1,J}.
Its degree is at most L, and substituting the two residual identities shows its first nonzero coefficient is a Q_{K+1,J}(0) at degree L. The positive constant term Q_next(0)=binom(K+J+1,K+1) is nonzero; therefore Δ is a nonzero rational monomial of degree L and cannot vanish at z=sA≠0.

Under the alleged small m bound log m≤(1−ε)q log n, the prior proof chooses K,J so that all local/arch bounds have strict margins. In the unbounded t case K=ceil((1+δ)t), J=ceil(2δ t), 0<δ small relative ε, and (K+J+2)n<m as before (the extra 1 adds n=o(m)). Both pairs therefore admit all the exact good-prime local congruences and bounded-denominator integers B[Q(sA)x−P(sA)y]. The arch estimates use only upper coefficient bounds, independent of sign and without requiring denominator dominance. For the neighboring pair the first term degree J is unchanged while modulus adds H−E; second term degree increases by one H while modulus adds H−E, losing only E=o(H). Changes in B and coefficient bounds can be absorbed in the existing δh−o(h) margins (t→∞). Thus both congruence integers have absolute size below their respective divisors and vanish exactly.

In bounded t case K=J=j=ceil(2t) bounded, (2j+2)n<m as m/n→∞. The old arch margins are at least H−o(H) and the same neighbor changes preserve them, again no sign assumption. Therefore in all cases both xQ_{K,J}(sA)=yP_{K,J}(sA) and xQ_{K+1,J}(sA)=yP_{K+1,J}(sA). Multiplying across and subtracting gives yΔ(sA)=0, impossible since y>0 and Δ(sA)≠0. No division by Q and no concern for cancellation of Q at negative A is needed.

Consequently the positive integer-ratio corollary also holds for negative c: under q/n→∞ and log q=o(H), y=1 would force m<n!+c (otherwise n!+c|m! and n!+c|m!+c, contradict fixed nonzero c for large n), hence log m≤H+O(1)=o(q log n), impossible. More generally if n!+c has an actual owner p≤exp(o(q log n)) of exact depth h not divisible by q, then any such ratio must have m<p and violates the new gap; this is solely a joint owner/ratio obstruction.
