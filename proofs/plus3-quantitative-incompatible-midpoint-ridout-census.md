# Quantitative actual-owner midpoint census via classical Locher Ridout

AI-assisted proof note, 30 December 2026. Unconditional classical quantitative Ridout. This is a density-one quantitative restriction on actual ordinary singleton midpoint denominators/regulators, not a generic prime-square exclusion or fixed-shift squarefree-infinitude proof.

Use [the incompatible midpoint setup](plus3-incompatible-cofactor-midpoint-pell-band.md): for n≥3, N=2^n, ordinary prime p with p²|N+3, R=(N+3)/p² squarefree and p∤R (exact singleton). Let X≤n≤2X, take p>2X and p≤N^(1/4−δ) for fixed δ>0. Set m=floor(n/2), a=1 for n odd and a=2 for n even, so aN=2^{2m+1}. Let D=aR squarefree, θ=√D. Then D≡3 mod8 or6 mod16, norm −1 impossible, period ℓ=2s even. At its true midpoint let u/v the reduced (s−1)-th convergent, M the midpoint complete denominator, e=(−1)^s. From that midpoint proof

  u²−D v²=eM,   1<M<2√D,  M squarefree divides2D,
  ε_D=(u+v√D)²/M.                                       (1)

Write M=h0 M0, h0=1 or2, M0 odd. Then M0|u; put u=M0 w, w>0 integral. Completion gives

  U=2 M0 w²−e h0,  V=2 wv,
  U²−D V²=h0²,                                           (2)

with U>0 for large D, and gcd(U,V)=g0 dividing h0≤2 by norm identity. We consider v≤N^1/4 whenever an exceptional rational is counted; v larger already meets every midpoint lower bound below.

## 1. Quantitative input with exact normalization

Primary source H. Locher, *On the number of good approximations of algebraic numbers by algebraic numbers of bounded degree*, Acta Arith. 89 (1999), 97–122, Theorem 2 p.99, DOI 10.4064/aa-89-2-97-122; the indexed original page has exact statement at https://matwbn.icm.edu.pl/ksiazki/aa/aa89/aa8921.pdf#page=3 . For K=Q, F=Q(√2), d=1, use s=2 places S={∞,2}, fixed α∞=1/√2 and α₂=0. Locher's Theorem 2 bounds the rational solutions β to

  ∏_{v∈S} min(1,|α_v−β|_v)<H(β)^{−2−δ0}

of height H(β)≥max(H,4^{4/δ0}) by O(δ0^{−s−4}log(1/δ0)), with fixed-degree constants. The chosen height threshold is deliberately at least the displayed theorem threshold (typeset 4^{4d²/δ0}); α_v heights are fixed. Here H(q/P)=max(|P|,q) for a reduced rational.

Consequently, for 0<ε<1/4, rational y=P/q in lowest terms within [1,2] and q exponentially large in X (log q≫X), with ε=(log X)^−κ for fixed κ>0, at most

   O(ε^−6 log(1/ε))                                     (3)

distinct such rationals can satisfy

   |y−√2| |q|₂ < q^{−2−ε}.                              (4)

Indeed apply Locher to β=q/P, α∞=1/√2, δ0=ε/2. Arch difference ≤C|y−√2|; min(1,|q/P|₂)=|q|₂ by coprimality; H(β)≤2q. Since ε log q→∞, fixed constants are absorbed into q^{ε/2}, giving the required strict inequality for Locher, and the large height threshold holds as log q≫X≫1/ε. This uses s=2 in the primary theorem (exponent6), not the sharper secondary literature statement with differing conventions. The normalized counter includes all considered rationals collectively per X, with no bound on heights of exceptional rationals themselves.

For (1),(2) take the normalized rationals

   y1=p u/(2^m v),    y2=p U/(2^m V).

Both are positive and in [1,2] for large X. Since u/v is a convergent of θ, |θ−u/v|≤1/v²≤1; hence |y1−√2|≪p/√N+O(1/N). By (2), |U/V−θ|≤h0²/(V² θ)≪1/θ; hence |y2−√2|≪p²/N. The elementary Liouville inequality |√2−P/q|=|2q²−P²|/[q²(√2+P/q)]≥c/q² in [1,2] shows log q≫X for both reduced rational denominators since p≤N^(1/4−δ). Upper denominator bounds q≤2^m v for y1 and q≤2^m V for y2, and V=2wv≤C v²√D/M≤C N, so log q,log P=O(X). All constants may depend on fixed δ but are uniform in actual rows, v≤N^1/4.

## 2. Multiplicity of one fixed normalized rational

We count distinct row indices n per fixed rational y across all eligible p, allowing either parity (treat each parity separately, factor two). Write y=P/(2^t q_*), with P positive, q_* odd, gcd(P,2^t q_*)=1. Thus log P=O(X). Put E=P²−2^{2t+1}q_*²≠0.

For y1, first consider p∤v. Then p|P (p odd and numerator p u); there are O(X/log X) possible primes p>2X because log P=O(X). Each such ordinary prime owns at most one row n∈[X,2X], since the lifted order of 2 is p ord_p(2)>X. Therefore this case costs O(X/log X).

If p|v, coprimality u,v implies p∤u, so cancellation of the one p factor in y1 leaves p∤P. The reduced rational u/v=2^m P/(p·2^t q_*) is explicitly

  u=2^{m−t}P, v=p q_*          (m≥t),
  u=P,       v=p 2^{t−m}q_*     (m<t).

Here p may divide q_*, without affecting coprimality, since p∤P. Substituting D=(2^{2m+1}+3a)/p² into (1) gives

 M_m=|4^h E−3a q_*²|            (h=m−t≥0),
 M_m=|E−3a q_*² 4^h|            (h=t−m>0).                 (5)

In each case this value is independent of p. Because M is squarefree and M0|u, its odd part divides fixed P. Hence log M=log(h0)+∑_{r|M, r odd} log r with all the primes r among odd prime divisors of P. For each such r, E≡−2^{2t+1}q_*²≠0 mod r. If r=3, it never divides either displayed value, since the other coefficient vanishes; otherwise both E and 3a q_*² units, and r|M_m demands one specific h residue class modulo d_r=ord_r(4). Each branch h runs in an interval of length ≤X, so at most 1+X/d_r distinct m there. Since d_r≥log(r+1)/log4, over all represented m in the two branches,

 ∑_m log M_m ≪ X+log P+X∑_{r|P}log r/d_r
          ≪ X+log P+X ω(P) ≪ X²/log X.                   (6)

The last bound follows from ω(P)≪ X/log X uniformly for log P=O(X), by the elementary factorial lower bound for a product of distinct primes (small P harmless).

Now exclude the O(H0) integers m with h<H0, with H0=floor(X/√log X), and at most O(1) further m where cancellation occurs in (5). Precisely, if two summands have matching signs, their absolute sizes are within factor 2 of each other only for ≤2 consecutive h, since the variable term's size is multiplied by 4 at each step. Outside that range the absolute difference is at least half the variable term (or larger than it when the fixed term dominates), which is ≥4^h/2 since the variable coefficient is a nonzero integer. With opposite signs there is no cancellation. Hence every remaining log M_m≫H0. By (6) there are O(X²/(H0 log X)) such m. Total O(H0+X²/(H0 log X))=O(X/√log X) m, and each m determines one n in its parity. This is an upper bound on distinct rows even if there are multiple witnesses in one row.

For y2, reduce x=U/V to U0/V0=U/g0,V/g0; then U0²−D V0²=(h0/g0)²∈{1,4}. If p∤V0, p|P as before, giving O(X/log X) rows. Otherwise p∤P and the same reduced-fraction formulas hold for U0,V0 in place of u,v. On substituting into the norm, the two corresponding expressions *without absolute value* from (5) must equal fixed 1 or4. In each branch h there is at most one solution per fixed constant since E and 3a q_*² are nonzero and h↦4^h injective. This costs O(1) rows per parity. Hence any fixed y2 has O(X/log X) row multiplicity.

## 3. Quantitative density screen

Fix 0<κ<1/12 and set ε=(log X)^−κ. By (3) and the multiplicity bounds, excluding rows where either y1 or y2 satisfies (4) costs at most

 O( X (log X)^{6κ−1/2} loglog X ) = o(X).                 (7)

This excludes a row if *any* eligible ordinary high singleton p with v≤N^1/4 fails either bound; union over distinct exceptional rationals, not over an uncontrolled number of p. The result is a natural-density-one statement about integer rows, not relative prime density. Constants in this asymptotic depend on fixed κ,δ and the primary approximation theorem.

On every retained row and each eligible witness with v≤N^1/4, the negation of (4) yields

 |y−√2|≥q^{−1−ε}/q_*.

For y1, q≤2^m v and q_*≤v, giving |y1−√2|≥2^{−m(1+ε)}v^{−2−ε}. The identity

 y1²−2=(eM p²+3a v²)/(2^{2m}v²)

then gives (using comparable positive y1+√2 and v≤N^1/4)

 p²M+3a v² ≥c N^(1/2−3ε/4) ≥N^(1/2−ε)                (8)

for sufficiently large X. Constants absorb because ε log N→∞. For y2 likewise q≤2^m V, q_*≤V and

 y2²−2=(p² h0²+3a V²)/(2^{2m}V²).

With V≤C N, the lower bound gives p²h0²+3a V²≥c' N^(1/2−3ε/2)≥N^(1/2−2ε). Since p²h0²≤4 N^(1/2−2δ) is negligible for large X, it follows

 V≥N^(1/4−2ε).                                         (9)

Combining, if v≥N^(1/4−2ε) the main lower bound below is immediate. Otherwise v²<N^(1/2−4ε) and (8) gives M p²≥N^(1/2−2ε). Then V=2wv≤C v²√D/M≤C v² p N^(2ε). By (9),

 v ≥ N^(1/8−3ε)/√p.                                    (10)

The same conclusion is automatic for v>N^1/4. Thus (10) holds for every considered ordinary singleton of all retained integer rows. This is an explicit quantitative version of all-residual midpoint lower bound with only sparse exceptional rows, independent of ineffective heights of individual Ridout exceptions.

In the small-residual range p²M≤N^(1/2−2ε), (8) directly yields v≥N^(1/4−ε) (also automatic for v>N^1/4). From (1), log ε_D≥2log v+log D−log M, so here

 log ε_D ≥(3/2−2ε)logN−2logp−log M+O(1).

For v<N^(1/4−2ε), (8),(9) also give the quantitative actual divisor band

 N^(1/2−2ε)/p² ≤ M ≤ C v² N^(1/4+2ε)/p,

using V≤C v²√D/M. Hence midpoint constraints retain real actual squarefree cofactor divisors.

## Scope and limitation

For general (not midpoint) convergents, a complete denominator need not divide 2D, and the odd part need not divide fixed numerator P after cancellation. The multiplicity proof above deliberately only counts midpoint and its exact completion. It does not supply effective all-convergent digit bounds or a growing quantitative period estimate. For prime cofactor M=2, parity gives v2(u)=0 (D odd≡3 mod8) or1 (D even≡6 mod16), v odd, so y1's dyadic denominator identifies n uniquely; a stronger exception count is possible for that sector but not needed here. No named effective Ridout/ABC theorem is used. No arbitrary high ordinary owner excluded.
