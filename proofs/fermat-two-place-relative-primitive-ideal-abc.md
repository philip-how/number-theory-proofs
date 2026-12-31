# Primitive-ideal relative ABC at two nonowner cyclotomic places

31 December 2026. Sharpens the index-four two-place reconstruction result by working with the actual denominator ideal in the fixed subfield, instead of losing height to rationalization or a nonprimitive integral pair. Applies to fully algebraic fractions. It is a local profile exclusion, not a generic singleton-owner contradiction.

## 1. Overlap collapse in an index-l subfield

Use the fixed K=Q(z), z=ζ_D, D=2^t, d=φ(D), h≥2, actual p^h|a^d+1, owner place P, η=a−z, and balanced W generating P^h I J₀ of norm κ B p^h, as in the preceding overlap-collapse note. Assume one common integral fraction α/β of house≤H, β a unit at the tested local places, reconstructs V=η/W there. Put U=Wα/β+z, Z=Wα+β z. As previously proved, if S contains owner P and the tested local places, for any σ the algebraic integer σ(Z)β−Zσ(β) is divisible by Q^h at all Q∈S∩σ S and has absolute norm O_K(B p^h H^(2d)). Thus σ(U)=U whenever
  B H^(2d) ≤ c_K p^(h(m_σ−1)),   m_σ=|S∩σ S|.                                      (1)
For rational denominator β=b, the corresponding smaller difference σ(Z)−Z gives B H^d instead of B H^(2d).

Choose a power of two l≥4 with l²|D (in particular l=4 for all D≥16). Let ω=z^(D/l), a primitive l-th root, and σ:z↦ω z. This automorphism fixes ω since D/l≡0 mod l, and has exact order l. Its fixed field L=Q(z^l): the containment is clear and [K:Q(z^l)]=l. Write m=[L:Q]=d/l.

Test just the two nonowner places σP and σ²P. Then S={P,σP,σ²P} has S∩σS containing σP,σ²P, so (1) forces U=R∈L when B H^(2d)≤c p^h (or B H^d≤c p^h for rational denominator). More generally a larger set of consecutive orbit places gives a larger m_σ and hence the corresponding broader range. No other p-adic local reconstruction assumptions are made.

All tested places lie over the same prime P_L of L below P, because σ fixes L. At a tested place, β unit implies R=U≡a modulo its h-th power. Since p splits completely in both fields, R is P_L-integral with R−a divisible by P_L^h. In particular R≠0 because a is p-unit. Define
  M=N_(K/L)(R−z)=prod_(j=0)^(l−1)(R−ω^j z)=R^l−z^l∈L.
It is nonzero because R−z=Wα/β≠0. Its P_L valuation is at least h: at original P, R−z=(R−a)+(a−z) has valuation≥h; at every other prime in this fiber the factor R−z is a unit since R≡a and η has unique owner; all relative residue degrees are one. Thus this is an actual inherited p-depth in the relative norm.

## 2. Primitive fractional-ideal normalization

Define denominator ideal C of R in O_L by v_q(C)=max(0,−v_q(R)), and numerator ideal A=(R) C. These are coprime integral ideals, not assumed principal. If q divides C, for every prime Q of K above q the element R−z has valuation exactly v_Q(R)=−v_Q(C O_K), because z a local unit and R has negative valuation. Since (R−z)β=Wα is integral, β is divisible at every such Q by C O_K. Hence
  N_L(C)^l≤N_K(β),   c=log N_L C≤(log N_K β)/l.                                    (2)
Here N_K β denotes positive absolute field norm, since K is totally imaginary. In particular β need not be a unit at all p-places. At the owner prime below P the reconstruction implies R integral, so P_L∤C.

Put J=(M) C^l. This is an integral ideal coprime to C: at q|C, R^l has negative valuation and z^l a unit, so v_q(M)=−l v_q(C), and these cancel exactly; at other q M is integral. Moreover v_(P_L)(J)≥h.

We use x=R^l/z^l∈L, x≠0,1. Its absolute height satisfies
  m h_abs(x) = l [sum_(τ:L→C) log max(1,|τ R|) + c]
               ≥ log N_L J − m log2.                                                (3)
This is the exact normalized fractional-pair height formula, with z^l a root of unity. The inequality uses |τ M|≤2 max(1,|τ R|^l) and log N_L J=log |N_L M|+l c.

The unnormalized finite radical of x counts precisely the union of prime ideal supports of A,C,J: at C both x and x−1 have negative valuation, counted once; elsewhere x positive valuation means A, and x−1 positive valuation means J. In particular
  m rad_abs(x) ≤ log N_L A+log N_L C+log N_L J−(h−1)log p,                          (4)
because the specified owner prime in J has absolute norm p and v≥h. Any other repeated prime contributions only strengthen this bound. This normalization avoids charging the common ideal of an integral numerator/denominator once for the height and then again for the radical.

We now bound the first two terms using the actual balanced W and original small fraction coefficients. Since R β=Wα+βz, the house of R β is O_K(H (κ B p^h)^(1/d)). Norm from K and [K:L]=l give
  log |N_L R| = (1/l)[log |N_K(R β)|−log N_K β]
              ≤ m log H+(log(κ B)+h log p)/l − (log N_K β)/l +O_K(1).
Using (2), we obtain the improved sum bound
  log N_L A+log N_L C = log |N_L R|+2c
                     ≤ 2m log H + (log(κ B)+h log p)/l +O_K(1).                    (5)

In addition
  log N_L J = log |N_L M|+l c
            = log(κ B)+h log p+log N_K α−log N_K β+l c
            ≤ log(κ B)+h log p+d log H,                                               (6)
again by (2). Thus every δ-error in a fixed-increment relative abc inequality is uniformly O(log p) in the stated power height ranges. No coprimality or primitive assumptions on the original α,β, and no rationalization by Nβ, have been used.

## 3. Degree-uniform relative ABC exclusion

Use the named independently kernel-verified Alpöge–Anonymous–Claude AbcInequalityRelative.AllDegrees slope-one theorem at pinned commit d4095ece07abc1a29b3b774a14932f72dc158b13:
https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/d4095ece07abc1a29b3b774a14932f72dc158b13/statements/AbcInequalityRelative.lean
with proof target wrapper:
https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/d4095ece07abc1a29b3b774a14932f72dc158b13/projects/02-sharp-mordell-faltings-bmy/src/Statements/AbcInequalityRelativeProvedB.lean
and Sutherland's independent verification report (all exact target checks and closure, standard axioms):
https://math.mit.edu/~drew/alpoge-anon-claude/
For this FIXED field L it supplies h_abs(x)≤(1+δ)rad_abs(x)+O_(L,δ)(1) for every fixed δ>0. We use this verified published result as theorem and have not independently rerun Lean.

Fix h≥2, ε,η₀≥0, B≤p^ε,H≤p^η₀. Whenever the overlap collapse is established from (1), combine (3) and (4):
  log N J−m log2 ≤ (1+δ)[log N A+log N C+log N J−(h−1)log p]+O_(L,δ)(1).
Cancel log N J, use (5), (6), and let fixed δ be arbitrarily small. One obtains the necessary inequality
  h(1−1/l)−1 ≤ ε/l+2m η₀+O_(K,h,ε,η₀)(δ)+o(1).
Therefore the reconstruction is impossible at all sufficiently large p whenever
  ε+2d η₀ < (l−1)h−l.                                                               (7)
This is independent of rational versus algebraic denominator. For a rational denominator the overlap step (1) can of course use the smaller H^d bound. The denominator ideal argument avoids the previous extra 4m log b loss for the index-four rational-denominator calculation as well.

In particular for l≥4 and h≥2, (l−1)h−l≥h (equality precisely h=2,l=4). Thus for fully algebraic fraction testing just TWO nonowner places σP,σ²P, the strict collapse smallness
  ε+2d η₀ < h
alone also suffices for the ABC contradiction. At h=2 and D=16,d=8, this gives ε+16η₀<2 (empty-bank η₀<1/8), versus the older rationalized two-place ε+384η₀<2. No global β p-unit hypothesis is imposed. This two-place index-four case does not force R rational, unlike the previous overlap lemma using a generating set of automorphisms; it uses only the actual relative norm in the proper fixed subfield. For D=8 the preceding two-involution rational collapse is the appropriate argument.

With k≥3 consecutive places including P in a single σ-orbit of size l, the overlap m_σ≥k−1 permits the larger ε+2dη₀<(k−2)h alongside (7), so there is a tradeoff between the number of tested places and the excluded algebraic heights. At square depth h=2, l≥4, at most l/2 nonowner places of that orbit suffice for the full relative ABC budget ε+2dη₀<l−2 (choose k=l/2+1; if k=l all overlaps only increase).

Nothing here proves that any actual owner admits the tested common fraction, or that arbitrary local generators satisfy the requisite balance with arbitrary unit corrections. The result is a pointwise small-profile exclusion at actual owners, not a fixed-shift squarefree-infinitude theorem.
