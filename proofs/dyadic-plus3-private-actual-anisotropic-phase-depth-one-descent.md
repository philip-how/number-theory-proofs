# Actual private square owners in narrow rational tame-phase corridors: exact depth-one descent

31 December 2026. Fixed shift +3 (and analogous independent positive odd shifts). An elementary actual-owner screen for anisotropic near-rational phases, beyond the ordinary lifted-period cutoff. No generic singleton closure.

Let n∈[N,2N], p>3 an actual ordinary square owner of 2^n+3, d=ord_p(2), and assume p d>N so this owner is private within the dyad. For integers q≥1 and h∈Z suppose qn=h+a d for an integer a. Define the genuine signed marker
  M_(h,q)=2^h−(−3)^q   if h≥0,
  M_(h,q)=1−2^(−h)(−3)^q if h<0.
These are nonzero integers by parity and multiplicative independence. Then p divides M_(h,q). More strongly,
  v_p(M_(h,q)) = 1 whenever p∤a. At depth ≥2 of the original row, ordinariness forces the marker's quotient digit
  M_(h,q)/p ≡ −a (2^d−1)/p · (−3)^q   mod p    (h≥0),
and for h<0 the right side is multiplied by 2^(−h). This follows from 2^h=(2^n)^q(2^d)^(−a) in Q_p and (2^d)^(−a)≡1−a p (2^d−1)/p modp². Because p ordinary, (2^d−1)/p is a p-unit. Thus every marker with 0<|a|<p is an actual EXACT-ONCE prime descent from the original square owner, independently of all other factors. If a=0 the marker is the original powered relation and no lower-depth conclusion follows. The conclusion holds for all fixed exact original depths ≥2, not just singleton p².

In particular if p>N, q≤d/4 and |h|≤N/2, then a>0 (since qn≥N>|h|) and a=(qn−h)/d≤N/2+N/(2d)<p for all sufficiently large N with d≥2. Thus every such relation gives an exact-once marker, with height logarithm O(q+|h|) versus original log height ≍N.

## Quantitative anisotropic row exclusion

For any Q,H≥1 and P≥3, the number of n in [N,2N] admitting ANY private ordinary p≥P with a square contact and q≤Q, |h|≤H as above is at most
  O(Q(H+1)(Q+H)/log P).
This includes ALL prime heights above P, not only a polynomial-height corridor. Indeed each integer marker has log absolute magnitude O(q+|h|+1), so at most O((q+|h|+1)/log P) distinct prime divisors ≥P. Sum over all q,h. Each distinct private p is counted at most once as an owner of an actual n in the dyad, since square-hit phase is one class modulo p d>N. No pair-distribution assumption. The same count holds for even all actual private contacts whose exact square period exceeds N, regardless of ordinariness, without the exact-once descent statement.

Consequently for relative density one among both prime exponents and integer exponents, every actual ordinary owner p>N has NO representation
  q n≡h (mod ord_p(2)), 1≤q≤Q, |h|≤H
if Q(H+1)(Q+H)=o(N). This is a rectangular rather than isotropic relation exclusion: e.g. with any fixed Q, every private p>N avoids ALL fixed-denominator rational tame-phase corridors of physical width H=N^(1/2−ε); if Q=N^γ, H=N^δ, it suffices that γ+δ+max(γ,δ)<1. The exact same argument handles rational corridors in n/(p−1), since d|p−1; the latter may be expressed as |q n−a(p−1)|≤H. In a putative eventual-bad scenario the actual owner must escape this entire near-rational family even though its prime height is unbounded.

A height-adaptive version follows by dyadic bands j≥0 of T_j≤log p<2T_j, T_j=2^j log N, up to the trivial maximum log p≪N. For any fixed summable weights w_j>0, and ε_N→0, assign integers Q_j,H_j≥1 with
  Q_j(H_j+1)(Q_j+H_j) ≤ ε_N (N/log N) T_j w_j.
Then all but O(ε_N N/log N) rows (and hence relative density one of prime rows) have every actual private p>N escaping that band's entire rectangle. This gives adjustable short target powers q even at exponentially high primes rather than one fixed symmetric cutoff. The actual marker descent is exact once whenever its small a condition holds.

Overlap: the published height-adaptive rank-diagonal proof uses an isotropic collision inventory O(d^(3/2)) and target-order inventory O(Q²). The present statement screens individual anisotropic relations of the ACTUAL phase n modulo d even when the order itself is arbitrarily large; its distinctive additional feature is exact depth-one transfer to the shorter signed marker. It does not force an arbitrary phase into any of these rectangles, and generic high private owners can escape them. The elementary proof and limitation are independent of ABC or external analytic hypotheses.
