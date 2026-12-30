# Midpoint refinement of the incompatible quadratic-cofactor period screen

AI-assisted proof note, 30 December 2026. Unconditional partial result using classical Ridout exactly through [the rational gap lemma](shifted-power-rational-near-power-cofactor-gap.md), §§1,3. No generic singleton exclusion. Applies to actual fixed +3 square divisors with squarefree cofactor, whether ordinary or not.

## 1. Setup and midpoint norm

Let N=2^n, B≥1 integral, R=(N+3)/B²>0 integral squarefree. Since n≥3 and B odd, R≡3 mod8. Let a=1 for odd n or a=2 for even n (the incompatible phase), D=aR, and θ=√D. D is squarefree, D≡3 mod8 or 6 mod16 respectively; D≥3. For large rows θ is irrational. Neither D admits a norm −1 unit in Z[√D], by reducing x²−Dy²=−1 mod8. Its ring of integers is Z[√D]. Write the regular continued fraction θ=[b0; overline(b1,…,b_{ℓ})], with minimal period ℓ=2s even. Let P_i,Q_i be the usual integral complete-quotient coordinates, θ_i=(√D+P_i)/Q_i, P_0=0,Q_0=1, and let u_i/v_i denote convergents (u_{−1}=1,v_{−1}=0). Put

   M=Q_s, u=u_{s−1}, v=v_{s−1}, u'=u_{s−2}, v'=v_{s−2}.

By the classical palindrome/symmetry identities P_s=P_{s+1}, so 2P_s=b_s M. Also M | D−P_s² and 1≤M<2√D by reduced complete quotients. (Q_s=1 would force P_s=b0, since the conjugate complete quotient lies strictly between −1 and 0, and hence period s, contrary to minimality.) Thus M>1. For odd q |M, the full q-primary power of M divides P_s, so divides D; squarefree D implies q exponent one. If M even and D odd then P_s must be odd, so v2(M)≤v2(2P_s)=1. If M even and D even then P_s even, and v2(D−P_s²)=1; again v2(M)≤1. Consequently M is squarefree and divides 2D.

Comparing rational and √D terms in the standard convergent identity

 θ=(u θ_s+u')/(v θ_s+v')

gives u=P_s v+M v' and Dv=P_s u+M u'. The determinant u v'−u'v=(−1)^s gives

 u²−D v²=(−1)^s M.                                      (1)

Set e=(−1)^s. With W=A_1···A_{s−1}, A_i=[[b_i,1],[1,0]], the palindrome b_i=b_{ℓ−i} (1≤i≤ℓ−1) implies the fundamental Pell convergent matrix is A_0 W A_s W^t. Since A_0 W=[[u,u'],[v,v']], and A_0^{-1}(1,0)^t=(0,1)^t, its first column is

 (b_s u v+u'v+uv', b_s v²+2vv')^t
   = ((u²+Dv²)/M, 2uv/M)^t.

The equality follows from b_s M=2P_s and the two identities above. Therefore the positive norm-one fundamental unit is

 ε_D=(u+v√D)²/M,                                         (2)

including s=1 with the empty W. No unproved regulator relation is used.

If R is prime and large, the inequality 1<M<2√D and M|2D force M=2, for both scales. In general write R=qT with q prime. If q>2√D, then q∤M, hence M≤2aT. In the prime R case, (1) necessarily has sign e=−1: for D≡3 mod8 the equation u²−Dv²=+2 fails mod8; for D≡6 mod16 it fails mod16 (v odd gives Dv²≡6 mod16, u even so u²=0 or4; v even gives Dv²=0 or8 and u even). Thus s is odd, ℓ≡2 mod4. This period parity is classical, no priority claim.

## 2. Midpoint denominator/regulator screen

Suppose B² M≤N^(1/2−δ) for a fixed δ>0, along rows with n→∞. For every fixed η>0, eventually

 v > N^(1/4−η).                                           (3)

Indeed the rational gap lemma §1 with r=e_power=2, coefficient 1/a, and x=u/v (reduced) has no exact anchor on the incompatible phase; it gives for every fixed τ>0

 |R−u²/(a v²)−3/B²| ≥ C N^(1/2−τ)/(B² v^(1+τ) v_*).

Here v_*≤v is the odd part, and C depends only on fixed parameters and τ. By (1), multiply by B²v² and use triangle inequality:

 B² M/a+3v² ≥ C N^(1/2−τ) v^(1−τ)/v_* ≥ C N^(1/2−τ) v^(−τ).    (4)

If v≤N^(1/4−η), the right side ≥C N^(1/2−5τ/4), while the left side O(N^(1/2−δ)+N^(1/2−2η)). Take 5τ/4<min(δ,2η); contradiction. For η≥1/4 the claim is either trivial or follows from smaller η. This proves (3) uniformly over varying B,D,M under the margin.

Equation (2) now gives the stronger incompatible-field joint regulator bound

 log ε_D ≥ (3/2−o(1)) log N − 2 log B − log M.             (5)

Indeed u+v√D≥v√D, log D=log N−2log B+O(1), and 2log v≥(1/2−o(1))log N by (3). In particular if B≤N^β, R=qT with T≤N^γ, q prime and 2β+γ<1/2, then q>2√D for large N (since q=R/T≥N^(1−2β−γ), √D≍√N/B, and more directly q/√D ≍ √N/(BT)≥N^(1/2−β−γ)). Hence M≤2aT and the margin in (3) holds. This gives log ε_D≥(3/2−2β−γ−o(1))logN. For prime R and log B=o(n), the lower bound is (3/2−o(1))logN, in the incompatible field; prior prime-kernel half-regulator theorem is in the compatible norm−3/−6 mirror and has different input and stronger scales there.

## 3. Stronger period threshold on small midpoint norm

Fix a positive integer S, δ1>0, δ2>0. Under

 B≤N^(1/[4 max(1,S−1)]−δ1),    B² M≤N^(1/2−δ2),          (6)

there are no sufficiently late rows of period ℓ≤2S. If the first exponent is negative the range is empty. Otherwise use the proved initial-digit estimate (7) of the published rational gap note: for every fixed η>0 and sufficiently small fixed τ>0, a convergent denominator v_i≤N^(1/4−η) has next digit b_{i+1}≪ B N^(2τ). (Its hypotheses B≤N^1/4 and incompatible algebraic root are met.) Starting v_0=1, v_{−1}=0, the ordinary denominator recursion gives

 v_i≤(C B N^(2τ)+1)^i ≤ N^(1/4−η)    (0≤i≤S−1),

by choosing η,τ small in terms of S,δ1 and inducting. For S=1 the induction is empty and v_0=1 suffices. If ℓ=2s≤2S, the midpoint denominator v_{s−1} violates (3) with δ2 and same η. This proves (6).

For prime cofactor R, M=2 automatically, so B≤N^(1/[4 max(1,S−1)]−δ1) alone excludes periods ≤2S (choose δ2>0 from the strict margin). One may replace S by the largest positive odd integer ≤S in this prime case (since period ≡2 mod4). For R=qT with T≤N^γ and B≤N^β, require 2β+γ<1/2 and β<1/[4 max(1,S−1)] to apply (6). This improves the existing generic exponent 1/[4 max(1,2S−1)] by using only first half of the period when midpoint residual is small/dominant cofactor prime.

## 4. All-midpoint structure and exact completion identity

For completeness, the complementary regime has a different exact restriction, not an improvement over the published general all-period threshold. Write M=h M0, h=1 or2, M0 odd. Since M0|D and D squarefree, every q|M0 divides u by (1); write u=M0 w, with w>0 integral, gcd(w,v)=1. Equation (1) becomes

 M0 w²−(D/M0) v²=e h.

Completing the square gives

 D = (M0 w/v−e h/(2wv))² − h²/(4w²v²).                  (7)

The approximant x=M0 w/v−e h/(2wv) is positive for large D (since u/v≈√D and the correction ≤1), with reduced denominator ≤2wv. Apply the rational gap again with coefficient1/a and this x:

 C N^(1/2−τ) ≤ (B² h²/(4a)+3w²v²) (2wv)^τ · O(1).

In derivation multiply the gap by B² w² v²; qden^{1+τ} qden_*≤(2wv)^{2+τ}; exact anchor impossible on incompatible phase. Thus for sequences where log v,log w=O(log N) and B≤N^(1/4−δ), wv≥N^(1/4−o(1)). The height condition holds in the following applications: if v≥N^1/4 the desired lower bound on v is already weaker and immediate; otherwise u/v≈√D, w=u/M0≤C v√D≤N^0.75 times constant. For every fixed η>0 if v≤N^(1/4−η), (4) forces B² M≥N^(1/2−o(1)), hence wv≤C v²√D/M≤v² B N^o(1) (because √D≈√N/B and M0=M/h). Combined with (7), this gives v≥N^(1/8−o(1))/√B. More formally along any sequence with B≤N^(1/4−δ), either v≥N^(1/4−η) for arbitrarily chosen small fixed η, or in the remaining branch the uniform margin in (4) permits τ→0 and yields the stated lower bound. If the claimed asymptotic inequality failed by a fixed exponent, pass to that subsequence and choose a fixed small η to ensure v≤N^(1/4−η), obtaining contradiction.

The small-M/dominant-prime result (3)–(6) is the main strengthening. For arbitrary M the exact completion (7) returns the same general all-period exponent, not a generic singleton contradiction. All claims here concern actual R and D. Orthodox midpoint CF identities and Ridout gap are the only inputs; no Chebotarev, class-number hypothesis, or conditional abc. No claim of historical priority. Prior overlap: the published incompatible-phase period theorem uses final digit; compatible prime-kernel half-regulator uses actual norm−3/−6 generator and quadratic/subspace estimates in the other quadratic field. This midpoint proof concerns the noncompatible squarefree D and improves only short period on small M or dominant-prime cofactor.

## 5. Two-sided midpoint band: actual divisor locus under bounded period
Fix S≥1 and δ>0. Consider only actual rows with period ℓ=2s≤2S and

 B≤N^(1/[4 max(1,S−1)]−δ).                               (8)

Then along these rows uniformly

 N^(1/2−o(1)) / B² ≤ M ≤ N^(1/4+o(1)) B^(2s−3),           (9)

where M is a genuine squarefree divisor of 2D, M>1. This bounds the actual cofactor's divisor geometry, not merely its period. The o(1) may be read as: for every fixed positive ξ the bounds with ξ in place of o(1) hold eventually; fixed constants are absorbed.

Proof. The same initial-digit induction used in §3 works with arbitrarily small fixed τ,η allowed by the strict margin (8). It gives, for some fixed η0>0 independent of row and s,

 v≤N^(1/4−η0),     v≤B^(s−1) N^o(1).

For the second bound, choose η0 first small in terms of S,δ and then τ arbitrarily small; (C B N^(2τ)+1)^(s−1)≤B^(s−1) N^ξ for each fixed ξ>0 and sufficiently large N. Now (4), with τ arbitrarily small and the uniform saving in v², forces B²M≥N^(1/2−o(1)), proving the lower bound in (9). Since u/v≈√D (convergent approximation ≤1), w=u/M0≤C v√D/M with h≤2, so

 wv≤C v² √D/M ≤N^(1/2+o(1)) B^(2s−3)/M.

Under (8), B≤N^(1/4−δ') for some fixed δ'>0 (possibly different margin). Equation (7) and its gap consequence in §4 yield wv≥N^(1/4−o(1)); here log w,log v=O(logN) from the displayed v bound and M≥2. Substituting yields the upper bound of (9).

Thus (8) also excludes periods with the LARGE midpoint residual M≥N^(1/4+ξ) B^(2s−3), for any fixed ξ>0, in addition to the small-M branch (6). Together the lower/upper band (9) recovers the published generic threshold B≥N^(1/[4(2s−1)]−o(1)) under (8); for s=1 the two bounds and B<N^.25−δ are incompatible, as expected. For fixed s≥2 and B=N^(β+o(1)) at the critical β=1/[4(2s−1)], (8) has a strict margin for some δ>0 when S=s. Then the two bounds in (9) have matching exponents:

 M=N^(1/2−2β+o(1)),       D/M=N^(1/2+o(1)).

More generally if M is within N^o of its maximal scale √D, (9) forces B≥N^(1/[8(s−1)]−o(1)) for s≥2, improving the general 1/[4(2s−1)] cutoff for this large-residual sector. For small M the stronger half-period threshold in §3 applies. Since M|2D, its odd part M0 divides actual R (a=1 or2), and M0=M/h with h≤2, so all of these are literal restrictions on an actual divisor of the squarefree cofactor. No statement that arbitrary actual cofactors lie in a short-period or dominant-prime sector is made.
