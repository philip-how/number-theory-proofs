# Second residual and matched-power compression: new effective general-depth margin

All heights below are multiplicative rational heights. A preceding result used throughout is [the positive full-depth moving margin](shifted-power-effective-positive-full-depth-moving-margin.md), together with its [height-loss extension](shifted-power-effective-full-depth-slope-height-loss.md) and [signed depth-two analysis](shifted-power-uniform-moving-signed-depth-two-thirteen-halves.md). References to numbered carry identities refer to these notes unless specified otherwise.

For fixed e≥3 define δ_e=(e−2)/(e(e−1)). For integers b≥2, a,s,k,D,m≥1, n≥0, r≠0, sign ε=±1 and hits sD=kX+r, X=b^m, D^e|b^n+εa>0, we prove b^n≥X^(2e+2+δ_e)/(2a|r|s)^C_e for an effectively computable C_e depending only e. This strengthens prior δ=2(e−2)/(2e²−e+1). All signs, moving bases/parameters, no floor-normalization issue. This is partial low-height residue geometry only.

## 1. Matched-power boundary lemma

Fix e≥3. Let integers X,Y≥1 be arbitrary. Let H≥2 with 2a|r|s≤H, and suppose rational c=εY/(a X^(2e+2)) has multiplicative height≤H^C0 for a fixed exponent C0. If k,D are positive integers with sD=kX+r and D^e|Y+εa>0, then X≤H^C1 for a computable C1 depending only e,C0. This lemma does not require X,Y to be powers of one fixed base.

Proof: suppose X≫all fixed H powers. Define κ=k/r,t=κX,d=(1+t)^e,Q0=εr^eQ/(as^e), Q=(Y+εa)/D^e, so exact normalized equation dQ0=1+c X^(2e+2). All inverse/Pade carry operations from earlier effective theorem apply unchanged with this height assumption. Here are the needed replacements explicitly.

- Any admission exponent j≤2e+2 has normalized Y/(a X^j)=ε c X^(2e+2−j), denominator≤H^O. We only need j≤2e+1 for Padé, and cap inverse partition J=e+3≤2e+2. The good/bad p-adic arguments use primes p|X, d unit when v_p(X)>v_p(r), else bounded bad product ≤|r|. When needed for the inverse polynomial constant term use stricter good condition v_p(X)>v_p(r)+v_p(fixed constant), bad X product still H^O. At p∤X original rational carry denominators H^O.
- Nonzero inverse carry: if Q0=R_j(t), then κ^j P_j(kX/r)=c X^(2e+2−j), where P_j fixed integer polynomial of degree e−1 with nonzero constant and leading. Clear fixed and r denominators, giving P^*_j(kX) with coefficients H^O. Outside X support, its prime valuations on exact equality can be bounded by numerator/denominator of c and fixed r powers (κ^j numerator k only decreases possible valuations), so total H^O. At good primes dividing X, polynomial constant-term valuation exact. At bad primes, using same equality with v_p(X)≤v_p(r)+fixed factors and c height H^O bounds total H^O. Thus |P^*_j(kX)|≤H^O, impossible since kX≫H^O and fixed nonzero leading. This is the earlier no-zero argument with c height replacing Y exponent bounds. For Padé zero carry, same coprime numerator/denominator resultant and gcd with k proof independent of pure base, giving |V^*(kX)|≤H^O contrary growth. All carry denominator exponents and strict/lower bounds effectively controlled.
- Inverse partition λ=H^−A (fixed large A chosen before exponent C1), maximal j as before. Size Y≈_H X^(2e+2), so prior baseline and offdiagonal alternatives with j≥3 contradict their strict margin above 2e+2, including j=e+1, capped endpoint. All prior admissibility deficits absorbed as above.
- j1 and j2 follow directly from the elementary residual arguments in §4, using the stronger admission furnished by the matched height assumption.

## 2. Exact second residual in j2

Assume a contrary hit to the new coefficient, b^n<X^(2e+2+δ_e)/H^K for sufficiently large fixed effective K. Use same H, ρ=X^δ_e H^−K, c=ε b^h0/a, h0=n−(2e+2)m. Previous effective positive δ_older>0 ensures h0>0 once X≫H^C, and c≥H^−O. Upper |c|≤ρ, h0≤δ_e m and ρ≥H^−O. All j≠2 excluded as before: j1 fifth carry margin2/5, j≥3 strict offdiagonal margins≥1/(e+1) or1/3 as appropriate, and δ_e<all these. (Indeed (e−2)/(e(e−1))<1/(e+1).)

In j2, previous mixed P gives k≥X/(H^O ρ^(1/(e−2))), B≤H^Oρ^β with β=2(e−1)/(e−2), q'≤H^Oρ^(β/2), exact Padé carries as in the height-loss extension §8, q'=(W−M)/κ. Write A0=e(e+1)/2,C0=C_l≠0,Fnum=[1−d(1−et)]/t²,V=V_l(t), Dpoly=(d−V)/t and E0=e(e−1), L0=A0^e E0/3. Exact dB=cX^(2e)+κ²Fnum, dq'=c X² Dpoly−C0 κ^(2e), dM=cX V+C0κ^(2e+1).

Earlier first residual gives R1=C0B^e+A0^e q' with R1/X+L0 M∈X/H^O lattice. Here it still forces exact zero even at bigger δ_e because |R1|/X²≤H^Oρ^(eβ)/X² and eβδ_e=2 exactly; the H^-K factor handles equality. M/X tiny by fixed small λ. Thus exact R1+L0 X M=0.

Multiply by d^e, insert all identities, and divide by X². Pure κ term is
 C0 κ^(2e+2) P2(t),  P2(t)=[Fnum^e−A0^e d^(e−1)+L0 t d^(e−1)]/t²,
a polynomial because constant and linear coefficients cancel. Remaining terms:
 c d^(e−1)(A0^e Dpoly+L0 V)
 + C0 Σ_{j=1}^e binom(e,j)c^j X^(2ej−2)κ^(2(e−j))Fnum^(e−j).
They are all in H^O lattices. The sum divisible by X (indeed X^(2e−2)). Reduce modulo X; t=κX, so
 C0 P2(0) κ^(2e+2) + R0 c ∈ X/H^O lattice,    R0=A0^e Dpoly(0)+L0.
Both constants nonzero. Explicit Fnum/A0=1+2(e−1)t/3+(e−1)(e−2)t²/4+..., d^(e−1) exponent E0. Thus P2(0)=A0^e E0(2e²−e+8)/36>0. Also Dpoly(0)=e−V_l'(0)=(e+1)/(2e)>0 by previous Padé coefficient identity; hence R0>0.

## 3. Effective base compression with no integrality-of-fractional-exponent problem

Choose a common integer denominator D0≤H^O for the congruence and all parameter denominators, enlarged by numerators/denominators of fixed nonzero constants C0 P2(0),R0. Let E_p=v_p(D0) so every valuation error below O(E_p) with constant only e. For p|b write L=v_p(X)=m v_p(b), h_p=v_p(c)=h0 v_p(b)−v_p(a)≤δ_e L, and K_p=v_p(κ)=v_p(k)−v_p(r).

Call good those p|b with L>10 E_p (increase fixed multiplier if needed to absorb lattice power). Then the valuation of R0 c is at most δ_e L+E_p < L−E_p (since δ_e<1/2), strictly below the modulus depth of second residual congruence. Therefore two terms must have equal valuation:
                (2e+2) K_p = h_p+O(E_p).
Equivalently v_p(k)=h0 v_p(b)/(2e+2)+O(E_p), including possible denominators r,a. For bad p, the sum v_p(X) logp ≤10 log D0=O(log H).

Let Z0=∏_{good p|b} p^v_p(k), a positive divisor of k. Set X'=X Z0, k'=k/Z0, leaving sD=k'X'+r unchanged. X' has same prime support as b, so as Y=b^n, and X'≥X. At every good p,
 v_p(X')=(m+h0/(2e+2))v_p(b)+O(E_p),
whereas at bad p the omitted h0 v_p(b)/(2e+2) is O(E_p) because h0≤δ_e m and L≤10E_p. Hence for ALL primes
       v_p(Y)−(2e+2)v_p(X')=O(E_p).
Consequently rational c'=εY/(a X'^(2e+2)) has multiplicative height≤H^C0 for effective exponent depending only e (all errors' log-sum O(log H)), *without any need for b fractional roots to be integers*. Apply matched-power boundary lemma in §1 to X',Y,k',s,r,a. It gives X'≤H^C1. Contradiction X'≥X≫H^C1 by K large. Thus effective exponent 2e+2+δ_e for all signs and arbitrary moving b, H. This includes small m and arbitrary mixtures of base prime-power valuations. No Roth or Subspace needed.

A simpler fixed-base version can use maximal base normalization: then deficient p has bounded v_pκ while v_p c→∞; second residual congruence directly impossible. The new matched-power proof is what yields uniform moving parameters/base and effective log-height loss.

Optional sign observation (not needed): sign C0=(-1)^e from V(-1)=-C0 and sign of leading P(k) of sign-transformed Padé polynomial, sign u_l=(-1)^(e−1) because u_l=(-1)^l P(l), P(l)>0. Thus first residual equality requires sign(r)·sign(c)^e=−1, favorable signs excluded already there. But all signs covered by compression.

## 4. Direct elementary proof of the remaining matched-power branches

No equal prime-support assumption is needed: at primes outside X any Y valuation is bounded by that of c times fixed a; the exact inverse zero proof already bounds P_j there by the numerator of c and powers of r.

The previous §1 proof can avoid both resultants. With c height H^O, carry admission exactly via dQ0=1+c X^(2e+2), and all inverse/Pade denominators and no-zero conditions as detailed, j≥3 contradicted by strict offdiagonal/baseline margins. In j1, bounds α,B/X,C≤H^O follow as before; the exact fourth/fifth carry argument from the height-loss extension §7.1 uses only X and normalized equation, not b, and gives C=K_e α² and α²B∈X/H^O. Low conic valuations at p|X then give v_p(α)≥(2/5)v_p(X)−O(E_p), with E_p valuation of H^O common denominator/coefficients, so |α|≥X^(2/5)/H^O contradicts H^O upper. In j2, mixed P∈kX/H^O gives k≥X/H^O, |B|,|q'|≤H^O, M comparable κ^(e+1)/X^e. The exact first residual congruence R1/X+L0 M ∈ X/H^O is independent of base too (good/bad transfer uses X,r only); R1≤H^O, M/X tiny by small fixed λ, so exact R1=−L0 X M. But |M|≥X/H^O, impossible. Thus matched boundary lemma uses elementary residuals only; no resultants except the existing elementary algebraic nonzero Padé carry proof (coprime fixed polynomial resultant). Its constants remain effectively computable.

## 5. Effective absolute signed moving-base depth-two slope 13/2, no elliptic/Roth

The same compression proves the stronger uniform elementary theorem: for arbitrary b,a,s,r signed and X=b^m actual depth-two hits as above,
                   b^n ≥ X^(13/2)/(2a|r|s)^C2
with absolute effectively computable C2. This replaces the previously ineffective fixed-elliptic moving-base proof and extends the elementary [fixed-base theorem](shifted-power-effective-fixed-base-signed-thirteen-halves.md) to arbitrary moving b, including small m.

First extend the matched-power boundary lemma (§§1,4) to e=2. Suppose any integers X,Y≥1, sD=kX+r, D²|Y+εa>0, c'=εY/(aX⁶) of height H^O, X≫every fixed H power. Exact dQ0=1+c'X⁶. Same no-zero/admission/denominator argument valid (all needed exponents≤6). j1 exact fourth/fifth residual §7.1 of 1000 gives |α|≥X^2/5/H^O vs |α|≤H^O; j≥3 off-diagonal and baseline strict >6 dispose. In j2 maximal diagonal k≥X^(2/3)/H^O, inverse B≤H^O X²/k² yields B/κ² tiny. With W=c'X, first residual Rc=(M0²−64κM)/W uses exact identity
 d²Rc=W X⁴+2X²κ³(−4−3t)−64κd(1+5t/4)+κ⁷(−8−7t)/c'.
Hence Rc denominator H^O: good b-primes replaced by all good primes of X (d unit), bad prime part of X bounded by r, and c' numerator/denom H^O; for bad primes original W division costs only c' and bounded X factor, outside X likewise. Numerator comparable −7κ⁴/X²; nonzero lattice gives k≥X^(3/4)/H^O (even if |c'| small H^-O), and B≤H^O X^.5,q=(W−M)/κ≤H^O X^.25, while M comparable κ³/(4X²). Exact linear reduction as in the height-loss extension §4 gives V=3B²+108q=vX with v H^O lattice and size H^O. Bracket Hc=4Bq+153c'−(4/3)vκ satisfies Hc X=v+72M. Left H^O lattice times X, right/X tiny (v≤H^O, M/X≤O_H λ³ with λ chosen sufficiently small). Therefore v+72M=0 exactly, but |M|≥X^.25/H^O≫H^O=upper v, contradiction. Thus matched-power boundary lemma valid e=2 also, using only elementary exact carries.

Now assume b^n<X^(13/2)/H^K with K sufficiently large; use previous effective 32/5 moving-base lower (the height-loss extension §6), so h0=n−6m>0 once X≫H^C, and c=ε b^h0/a≥X^(2/5)/H^O, |c|≤ρ=X^.5/H^K. All original branches except j2 already excluded at δ=.5: j1 fourth/fifth or stronger conic argument as in the fixed-base signed depth-two note, j3 exact residual κ⁴/X²≤H^-4K+O, j4 baseline6.5 with H^O loss, j≥5 strict. j2 maximal second alternative likewise 6.5+bounded height loss and excluded by H^-K. Thus k≥X^2/3/H^O, B/κ² tiny, first Rc lattice with extra B0≤H^O |c| gives k≥X^.75/H^O. Hence |v|≤H^O c², bracket Hc=0 and v+72M=0 hold at δ=.5 by H^-2K and small λ, exactly as the height-loss extension. In particular
                         4Bq+153c+96κM=0.
The crucial reduction now uses base compression instead of deficient fixed prime or elliptic curve. All B,q,M in H^O lattices, and exact equations
 dB=cX⁴+κ²(3+2t), dM=cX(1+5t/4)+κ⁵/4,
 dq=cX²(3/4+t)−κ⁴/4
show, modulo X/H^O,
 B≡3κ², M≡κ⁵/4, q≡−κ⁴/4.
Indeed d=1 mod X up to fixed H denominators and t=κX has such denominator; multiply identity by d and subtract (d−1) times bounded-lattice variables, so no inversion problem even at bad primes. Reduce the bracket exactly to
                         21κ⁶+153c ∈ X/H^O lattice.
Choose common denominator D0≤H^O containing all bounded denominator/coefficients, E_p=v_p(D0), and good p|b with L=v_p(X)>10E_p. Since h0≤m/2, v_p(153c)≤L/2+E_p<L−E_p, so p-adic equality of two terms implies
                     6 v_p(κ)=v_p(c)+O(E_p).
As in §3 compression, define Z0=∏ good p|b p^v_p(k), X'=XZ0, k'=k/Z0, Y=b^n. Then for every prime v_p(Y)−6v_p(X')=O(E_p): good ones by equality and h0=n−6m, bad ones by h0≤m/2 and L≤10E_p, outside b both zero. Thus c'=εY/(a X'^6) has multiplicative height H^O. But matched-power e2 lemma just proved forces X'≤H^O, contradicting X'≥X≫H^O. This proves full signed effective moving-base 13/2. All constants absolute computable finite from exact prior carry identities; no elliptic-curve group computation, Roth, or normalization assumptions. As always only rational low-height residue shape, not generic owner exclusion.
