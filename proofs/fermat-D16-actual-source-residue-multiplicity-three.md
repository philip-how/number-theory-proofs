# Actual D16 square-owner source multiplicity at most three modulo p

*AI-assisted research note, 31 December 2026; independently checked. No priority claim.* Combines [all-three quadratic-subfield critical rank-zero rigidity](fermat-critical-index-four-all-quadratic-subfields-rankzero.md) with an exact finite Galois triple-translate determinant argument. It improves the source nonconstancy from individual complete fibers to arbitrary sets of four nonowner places. Unconditional and pointwise for canonical balanced square generators; no abc/ERH.

## Theorem

Let K=Q(ζ_16), ζ=ζ_16, degree d=8 and G=(Z/16Z)^×={1,3,5,7,9,11,13,15}. Let p split completely, p²|a^8+1 for actual integer a, and mathfrak p the unique owner with a≡ζ mod mathfrak p². Choose V balanced integral generating mathfrak p J for a fixed class-compensator ideal J prime to p, and W=V² (fixed bank J²). The eight conjugate absolute values of W are O(p^(1/4)), and only one prime above p occurs in its ideal.

Transport the seven nonowner source residues to mathfrak p using σ_g(ζ)=ζ^g:
\[
 S_g=(\zeta-\zeta^g)/(\sigma_g W),\qquad g\in G\setminus\{1\}.
\]
These are units identified canonically with rational residues mod p or p², because the source (a−ζ)/W at σ_g^{-1}mathfrak p transports to this value. For sufficiently large p, **no residue value mod p occurs at four or more of these seven nonowners**. Thus there are at least three distinct source values already mod p, and likewise mod p².

For actual native prime-rank p with ord_p(2)=16r, a=2^r, coindex k=(p−1)/(16r), there is a sharper full-depth statement: unless every numerator chord ζ−ζ^g is a quadratic residue at mathfrak p, every value mod p² occurs at most twice, hence at least four distinct source values. In particular this holds whenever k≡2 mod4.

## 1. Four identical residues imply a triple-collinearity family

Suppose four nonowners share a residue c modulo mathfrak p (necessarily a unit). Let S be those four indices plus 1, of size five. For every g∈S, including the owner, the congruence
\[
 c\,\sigma_g W\equiv\zeta-\zeta^g\pmod{\mathfrak p}
\]
holds (both sides zero at g=1). For every triple T={g,h,k}⊂S define the algebraic integer
\[
 D_T(W)=(\zeta^h-\zeta^k)\sigma_gW
       +(\zeta^k-\zeta^g)\sigma_hW
       +(\zeta^g-\zeta^h)\sigma_kW.
\]
This is a collinearity determinant for the columns W_g,1,ζ^g. Multiplying by c and using the congruence shows D_T(W)≡0 mod mathfrak p, since c unit. Each translate uT⊂S (u∈G) implies σ_u D_T(W)=D_{uT}(W)≡0 mod mathfrak p, so D_T(W) is divisible by σ_u^{-1}mathfrak p. Distinct u give distinct rational-p split primes. Every arch conjugate of the determinant has magnitude O(p^(1/4)), as a fixed three-term combination of W conjugates, so if nonzero its norm is O(p²). Accordingly if at least three translates uT lie inside S, D_T(W) must vanish exactly for p sufficiently large (otherwise norm≥p³).

If S contains a full coset of any order-four subgroup H of G, its identical source congruences there give a complete L=K^H fiber constant source (owner ignored if it belongs to that coset). The earlier explicit rank-zero quadratic-subfield theorem for ALL three quadratic L⊂K excludes this at depth two already modulo p for W=V². Its exact proof used relative coefficient collapse at precision e j=4>h=2 and 2-isogeny rank-zero rigidity V²∈L+Lζ⇒V²∈L for those three fields. Therefore no such S containing a full subgroup coset is possible.

## 2. Exact seven-orbit certificate for remaining five-sets

There are binomial(8,5)=56 five-element subsets of G, and translation acts freely (a stabilizer subgroup has order dividing both 5 and 8, hence trivial). Thus seven translation orbits. The following table gives a complete representative list. Three contain an order-four subgroup coset H·u. For each other representative, the listed triple T has THREE concrete translations inside S, and the linear map W↦D_T(W) in the power basis 1,ζ,…,ζ⁷ has rank exactly six: the listed 6×6 minor using columns 2,3,4,5,6,7 (zero-based) has determinant ±64. The first two columns are zero since D_T vanishes on both W=1 and W=ζ. Thus the exact kernel is Q+Qζ.

| Representative S | Coset contained, or witness T | Translation factors u | Minor rows (0-based) | det |
|---|---|---|---|---|
| 1,3,5,7,15 | T=1,3,7 | 1,5,7 | 0,3,4,5,6,7 | 64 |
| 1,3,5,7,11 | T=1,3,5 | 1,7,11 | 0,1,4,5,6,7 | −64 |
| 1,3,5,9,11 | H=1,3,9,11 | — | — | — |
| 1,3,5,11,15 | T=1,3,15 | 1,5,11 | 0,3,4,5,6,7 | −64 |
| 1,3,11,13,15 | T=1,3,13 | 1,11,15 | 0,1,4,5,6,7 | 64 |
| 1,3,5,9,13 | H=1,5,9,13 | — | — | — |
| 1,3,5,11,13 | 3·H=3,5,11,13, H=1,7,9,15 | — | — | — |

This is a finite exact arithmetic certificate, not a child-prime/sample heuristic. To reproduce the orbit completeness and minor calculations using arbitrary precision integers, the following pseudocode has only 56 cases; ordinary determinant can be Bareiss or any exact rational elimination.

- G=[1,3,5,7,9,11,13,15]; reps the seven sets in table.
- The set of sets {sorted({u*s mod16 : s in S}) for u in G, S in reps} equals all 5-subsets of G (56 distinct).
- For T=(g,h,k) and each power-basis column n=0,…,7, reduce modulo ζ^8=−1 the six signed monomials
  ζ^(h+gn)−ζ^(k+gn)+ζ^(k+hn)−ζ^(g+hn)+ζ^(g+kn)−ζ^(h+kn).
  Reduction of exponent t modulo16 to 0,…,7 has sign + if t<8 and − if t≥8 after subtracting 8. These integer coefficients are the column of D_T. Extract table rows and columns 2..7; exact determinant gives listed values. The translation factors are directly checked by multiplication mod16.
- Rank is ≤6 since columns 0,1 are zero, hence the nonzero determinant gives exactly 6.

For any translated representative u_0 S the witness triple translates to u_0 T; its three shown translates remain inside by commutativity of G. The exact linear rank is invariant because D_{u_0 T}=σ_{u_0} D_T and the automorphism is invertible Q-linear on K. The subgroup cosets likewise remain cosets under translation. Thus the table handles every possible five-set, even though the actual one here includes owner index1.

In the remaining witness case, norm divisibility forces exact D_T(W)=0, so W lies in Q+Qζ. This is contained in L+Lζ for any of the quadratic subfields just considered, and the canonical square rigidity forces W∈L, contradicting unique owner valuation (a subfield element has identical valuations across its relative split fiber). This completes the claimed multiplicity-at-most-three result.

## 3. Quadratic chord fingerprint and full-depth multiplicity two

For the native rank specialization ord_p(2)=16r and a=2^r, the reduction of ζ=2^r is a power of 2. Since p≡1 mod16, 2 is already quadratic residue, so ζ is square mod p. Each denominator σ_g W is a square because W=V². Thus the quadratic classes of actual sources are exactly those of numerator chords ζ−ζ^g.

Consider the mirror pairs A={3,15}, B={7,11}, C={5,13}, and the central g=9. Each pair has identical quadratic class: for mirror g'=2−g, the ratio of chord numerators is −ζ^{g−1}=(i ζ^[(g−1)/2])². Moreover the earlier actual mirror square-root norm bound gives its two source residues DISTINCT modulo p² for canonical W: if S_g=S_g' modp² then one of σ_g V±i ζ^[(g−1)/2]σ_g' V is divisible by mathfrak p², but its norm is O(p)<p² and exact vanishing impossible by distinct owner ideal orientations.

Let χ_A,χ_B,χ_C∈{±1} be the pair characters. The central chord 2ζ is square. Write ζ_8=ζ², i=ζ⁴. The A representative numerator is ζ(1−ζ_8); B is ζ(1−ζ_8³); C is ζ(1−i). Their character product obeys
\[
 \chi_A\chi_B=\chi_C,
 \quad \chi_C=(\sqrt2/p),
\]
because (1−ζ_8)(1−ζ_8³)=−i√2, and 1−i=√2 ζ_8^−1, while −i and ζ_8 are squares modulo this split p. The sign of √2 is immaterial since −1 square. the character χ_C is positive exactly when 2 is a fourth power modp, which by exact ord_p(2)=16r and p−1=16r k is equivalent to 4|k. Also k even because 2 square.

If χ_C=−1, then χ_A,χ_B are opposite. The source squareclass partition therefore consists of one mirror pair plus the central singleton on one side, and the other two mirror pairs on the other. Any given residue value modp² can occur only in one squareclass, and at most one member of each mirror pair, so its multiplicity is at most two. If χ_C=+1 but χ_A=χ_B=−1, the same partition shape holds (the central singleton accompanies pair C). The only remaining case is χ_A=χ_B=χ_C=+1, all source numerators square; then the general multiplicity-three theorem still applies. Thus nontrivial chord character fingerprint gives the sharper at-most-two bound, in particular whenever k≡2 mod4.

## Scope

This is a finite-group, exact local determinant consequence for the actual native owner field D16, not a bound on how frequently arbitrary Wieferich owners can occur. It strengthens the local source diversity constraint beyond individual subgroup fibers, and uses actual base order for the sharper quadratic fingerprint. It does not force squarefreeness of any full row.
