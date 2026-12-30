# Rectangular norm-descent/character-block orbit amplification and ordinary companion product

Proof note, December 30 2026. Combines the earlier variable-height Fermat norm-descent ladder with the fixed-base character-block and residue-degree amplification theorems. The new point is simultaneous independent layer × tame-block factors for the SAME actual owner, and transfer of this entire orbit subgroup to its actual ordinary companions at a singleton repeated depth. Not a fixed-shift exclusion.

## 1. Fixed odd cofactor; all odd blocks throughout a descent ladder

Fix odd m≥1, let N_a=m 2^(a+2), F=Phi_(N_a)(2), and K_b=Q(zeta_(m2^(b+2))) for 0≤b≤a, with compatible roots. Let P_a be any actual native repeated owner of alpha=2−zeta_(N_a), so the rational prime p below it has order N_a and h=v_p(F)≥2. Put C_a=[P_a/bar P_a]; for b≤a let C_b=Norm_(a/b) C_a. Write Gal(K_b/Q)=B×W_b, B=(Z/m)^*×{±1}, W_b cyclic of order 2^b, with j=complex conjugation in B. Let Omega range over rational Galois orbits of odd characters of B. Denote by d_Omega their common character order, d'_Omega its odd part, and E_Omega the integral numerator of the tame idempotent as in [every odd base-character block](native-owner-every-odd-base-character-block.md).

Choose fixed R with 2^R>2^lambda, where lambda is the fixed tower's 2-primary Iwasawa lambda. The [final-step norm-kernel theorem](native-owner-final-step-norm-kernel.md) gives 2^lambda as the order of the 2-primary norm kernel in a sufficiently high quadratic step. Put H=R|B|, J=|B| and C=16 H J (all constants depend only on m). For sufficiently large a define
  K_m^*(a)=floor(log_2(log_2 a/C)).
For every b=a−k, 0≤k≤K_m^*(a), we prove that every Omega is excited in the final step of C_b by an odd prime ell_(b,Omega) not dividing |B|, with relative minus growth in layer b. Any ell chosen this way tends to infinity uniformly in actual owner as a→∞. The effective fixed-dyadic additive-Fourier stabilization yields
  w_ell=max(v_2(ell−1),v_2(ell+1))>3b/5−O_m(1),
  ell_(b,Omega)>>_m (m2^(b+2))^(3/5).

To prove this simultaneous extension, at b put A=2^(2^k), xi=zeta_(m2^(b+2)). Norm_(a/b) alpha=A−xi, of rational norm F by the cyclotomic power identity. The only possible imprimitive primes of F at original rank N_a would be odd divisors of fixed m with N_a=ord_q(2) q^u, impossible for large a since the 2-part of N_a grows. Thus every q|F is native at N_a, and ord_q(A)=m2^(b+2), all split completely at layer b. In particular the norm of P_a is the unique prime P_b at xi≡A modulo p, of depth h in A−xi. We have C_b=[P_b/barP_b]. Another distinct native rational q supports this element at every b: at even h use Granville's primitive odd-valuation theorem at N_a (large), at odd h≥3 use the fixed-ray non-pure-power/witness theorem in §4 of the cited every-odd-block note. This witness is uniform across all orientations in each lower layer, since the rational norm F is unchanged.

We need the variable-base relative class box for at most H sign orientations and coefficients |w_i|≤J h. The same proof as [Fermat norm descent](fermat-owner-norm-descent-ladder.md), §§2 and 5, gives it with these constants. In detail, for beta_i=A−xi^(u_i), with primitive u_i distinct up to sign, let P_i unique prime above p supporting beta_i, and suppose I=∏(P_i/barP_i)^(w_i) is principal. Set B0=∏ beta_i bar beta_i, choose integral generator gamma of (B0)^J I, and delta=B0^(2J)/gamma integral. Valuations show integrality because exact depth h and |w_i|≤J h. Set T0=delta bar gamma, so
  T0 bar T0=B0^(4J),  (T0)=(B0^(2J)) bar I/I.
The relative Fourier mean square is ≤(A+1)^(8 H J) (fewer than H phases also allowed), hence its coefficient support size S is at most this integer bound in the relative dyadic basis over Q(zeta_m). Each nonzero integral coefficient has mean square over base embeddings ≥1. The sparse Laurent dilation/classification in the cited ladder works with these fixed exponents and H target phases if relative degree D_b=2^(b+1) > L0^(S+H), where L0=8(4HJ)+8 is a sufficient constant box size (exponent span from total factor exponent 4J across H phases). Nonunit dilation is divided by its power of 2, with coefficient field enlarged as in that proof. All target exponents remain odd; normalized dyadic valuation of A is a power of2, so the binomials remain irreducible by root valuation denominator. Primitive-content/scalar comparison is identical. It follows
  (T0)=∏ (beta_i)^(j_i)(bar beta_i)^(4J−j_i), 0≤j_i≤4J.
At the distinct native companion q in the same beta_i, compare valuations to get j_i=2J. At P_i the resulting comparison yields w_i=0. Distinct phases up to sign have disjoint prime-ideal supports over p and q because p,q split and both are native at the lower rank. The dilation threshold holds throughout the ladder: A≤a^(1/C), S=O_m(a^(1/2)), while log D_b~ a log2. This proves the box.

For each Omega at level b, tau_b=nontrivial element of Gal(K_b/K_(b−1)), take R wild automorphisms sigma_i whose 2R tame cosets sigma_i B, tau_b sigma_i B are all distinct; available wild group grows and each choice excludes at most 4 others. Let
  V_b,Omega=(tau_b−1) E_Omega C_b.
The 2^R subset sums of sigma_i V_b,Omega are all distinct by the variable-base box just proved: pair sign orientations as in the cited block theorem, giving at most 2R |B|/2=H distinct sign orientations, coefficients bounded by 2|B|≤J h. A nonzero coset's coefficient at the identity is a_1=|Omega|>0. Hence their generated subgroup exceeds the 2-primary norm-kernel size. Some odd ell divides the order of V_b,Omega, since all these generators are conjugate. It grows in the final minus layer at b, and Washington's stabilization eliminates every fixed exceptional ell, in particular divisors of |B|, uniformly for b→∞. This proves the asserted per-cell excitation and quantitative ell bound.

## 2. Independent grid components and residue-degree/order-depth amplification at top

Let G_a be the Galois orbit subgroup of the original C_a. Work in its prime-to-2|B| primary part, denoted G_a(*), and in each odd ell-primary component for ell∤|B|. For every b let e_b be the averaging projector over Gal(K_a/K_b) (division by 2^(a−b) allowed), and f_b=e_b−e_(b−1) for b≥1. Let e_Omega=E_Omega/|B|. These commute; f_b for different b are orthogonal, as are e_Omega for different Omega. Every e_b/f_b/e_Omega sends G_a(*) to itself, by linear combinations of conjugation and invertible integer multiplications. The norm-extension identity from the cited ladder is
  f_b C_a = 2^(−(a−b+1)) j_(a/b)(C_b−tau_b C_b)
on the odd primary groups, where j_(a/b) is ideal extension, injective there by norm∘extension multiplication 2^(a−b). Therefore
  f_b e_Omega C_a = −[2^(a−b+1)|B|]^(−1) j_(a/b) V_b,Omega.
These equations are read componentwise on ell-primary groups, ell∤2|B|. In particular the ell-depth (valuation of order) of this top projection is exactly the ell-depth e_(b,Omega,ell)=v_ell(ord V_b,Omega) at its lower final layer.

On the image of f_b, wild characters have exact order 2^b: f_b selects those factoring through K_b but not K_(b−1), in the cyclic group. On e_Omega they have tame character image order d_Omega. Apply [residue-degree amplification](native-owner-residue-degree-amplification.md) to the cyclic Galois orbit module of this projection: for ell∤2|B| its nonzero successive ell-primary layers have dimension multiples of
  F_(b,Omega,ell) = ord_(lcm(2^b,d_Omega))(ell)
                 = lcm(ord_(2^b)(ell),ord_(d_Omega)(ell)).
Thus its size is at least ell^(e_(b,Omega,ell) F_(b,Omega,ell)). (The group is a quotient of the finite-etale cyclic group ring over Z_ell, so each lifted simple constituent is cyclic over its own unramified DVR; the cited filtration argument suffices.)

All the image subgroups across distinct (b,Omega,ell) lie in the direct sum of orthogonal idempotent and primary components of G_a(*). Therefore the simultaneous product lower bound is
  |G_a(*)| >= ∏_(b,Omega,ell) ell^(e_(b,Omega,ell) F_(b,Omega,ell)),       (1)
over any chosen collection of nonzero e in the ladder. The factors can be multiplied even if the same ell occurs across different b or Omega; this is a lower bound on the orbit subgroup size, not on the order of the single class. For the selected ell_(b,Omega) from §1, since ell^F=1 modulo lcm(2^b,d_Omega)=2^b d'_Omega for all large b, each factor is >=2^b d'_Omega+1. Thus unconditionally
  |G_a(*)| >= ∏_(b=a−K_m^*(a))^a ∏_(Omega odd rational) (2^b d'_Omega+1). (2)
If S_m is the number of odd rational tame orbits, this gives
  log |G_a(*)| >= (1−o_m(1)) S_m a log log a.
The logarithms here are natural. This strengthens the previous per-layer prime-only product, including for pure m=1 despite just one block. If a chosen prime ell in a cell satisfies ell≤N_a^beta, fixed beta<1, then F≥2^(b−w_ell)>>_m N_a^(1−beta−o(1)), by the cited order formula and t=2. Its contribution to log size is correspondingly ≥e F log ell, yielding the same rank-size tradeoff simultaneously throughout the grid. All bounds also hold for the ordinary Galois orbit subgroup generated by [P_a], since that subgroup maps onto G_a under 1−j.

## 3. Actual companion product constraints

Since all q|F are native for large a, let P_(a,q) be their unique supporting primes in alpha, C_(a,q) their relative classes, G_(a,q) their orbit subgroups, and h_q their exact depths. Principal factorization gives
  ∑_(q|F) h_q C_(a,q)=0.
If p is the only repeated owner and h_p=2, all other q have h_q=1, and the equation on prime-to-2|B| parts solves
  C_a(*) = −(1/2) ∑_(q!=p) C_(a,q)(*).
The subgroup generated by every ordinary companion orbit thus contains G_a(*) itself (closed under conjugation and invertible integer multiplications). In particular
  ∏_(q!=p) |G_(a,q)(*)| >= |sum_(q!=p) G_(a,q)(*)| >= |G_a(*)|,
with the full bounds (1)–(2) on the right. No distinctness assertion about which q contribute to which cells.

More precisely, one may project the principal relation to each (b,Omega,ell) and further to each lifted simple Galois component over Z_ell in that cell, as in the residue-degree theorem. For every component where the p-projection has order ell^e>1, at least one actual exact-once companion q must have projected order ell^e_q with e_q≥e (else the sum of strictly smaller primary orders could not cancel it, 2 invertible). Thus each needed layer × block × simple factor is witnessed by some ordinary same-factor prime; for that q the corresponding orbit contribution is divisible by ell^(e F). This also proves the product bound componentwise without assuming distinct class primes or distinct companions. For general h, on ell∤2|B| with v_ell(h)<e the same conclusion gives weighted order-depth lower bound e−v_ell(h). The whole-subgroup inclusion for singleton exact depth2 is stronger and applies even to all other nonzero components not explicitly selected by the proof.

No inference of a fixed-shift squarefree theorem is made. In particular the resulting orbit size remains far below general upper bounds for the entire class group, and one ordinary companion can in principle supply many grid components.
