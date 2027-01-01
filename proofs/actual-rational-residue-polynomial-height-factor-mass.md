# Polynomial-height rational-residue divisors: forbidden prime-size corridor and bounded-factor mass
1 January 2027. Direct polynomial improvement to actual nonprivate cofactor mass when the number of factors is bounded, and a middle/high factor exclusion for arbitrary actual divisors of polynomial size. No fixed-shift squarefree solution or arbitrary high singleton exclusion.

## Setup
Fix b≥2 and C with |C|>1, gcd(b,C)=1. Write N_n=b^n+C, A=b, T=−C, so at every actual divisor d|N_n, A^n=T modulo d. Fixed finite rational coefficient menu a,β with a≥1, β nonzero signed integer. Consider any actual positive divisor V|N_n satisfying a V≡β modn, nontrivial aV≠β. For n∼X (X<n≤2X) and fixed coefficients, aV=j n+β with j≥1 and V≫X. If V≤n^(1+δ), then 1≤j≤O(X^δ).
At every actual prime q|V, its joint subgroup cardinality D_q for A,T equals ord_q(A), since T=A^n modq. Rank-two global inventory and prime-tail from the [rank-sensitive joint-order theorem](rank-sensitive-joint-order-reciprocal-average.md) give
    Σ_{q>Y}1/(qD_q) ≪ Y^(−2/3),
    Σ_{P≤q<2P}1/D_q ≪ P^(1/3),
the second directly from the first. q ranges support-coprime primes, and for the actual primes individual base order equals this joint D_q.

## 1. Polynomial forced smoothness for all actual rational-residue divisors
Fix 0<δ<1/5 and ε>0. On all but O(X^(1−κ)) integer n in each dyad, for some κ>0 depending δ,ε, every such actual V≤n^(1+δ) is P-smooth with P=n^((3/2)δ+ε), i.e. all its prime factors are ≤that power. In particular holds on relative-density-one prime rows, uniformly over the fixed finite coefficient menu. We may reduce ε to a smaller positive constant to ensure all exponent margins below.

Proof: choose sufficiently small ε0>0 such that (3/2)δ+ε0<(3/2)δ+ε and 5δ+2ε0<1. Also ensure (3/2)δ+ε0<1−δ−ε0. Put Y=X^((3/2)δ+ε0), Z=X^(1−δ−ε0). For any actual q∈(Y,Z] dividing V, for each j≤O(X^δ) its divisibility jn+β≡0 modq determines one class n modq (q>j for large X). Actual phase A^n=T modq then fixes one n class modulo D_q. Coprime CRT gives at most 1+X/(qD_q) rows per q,j. Summing the intermediate q and j yields
    O(X^δ Z + X^(1+δ) Y^(−2/3))
      = O(X^(1−ε0)+X^(1−(2/3)ε0)).
This is a power-saving, discarding all intermediate primes, without assuming any number of factors or that V squarefree.

If q>Z, write V=q m, then m≪X^(2δ+ε0). At every such actual q,
    A^(a q m−β)=T^j modq, so A^(a m−β)=T^j modq
by Fermat. This rational marker is nonzero because j≥1 and A,T independent modulo sign. Its numerator log height O_{b,C,a,β}(m+j+1). The number of such q>Z per (m,j) is O((m+j+1)/log X). Sum m≪X^(2δ+ε0), j≪X^δ to obtain O(X^(5δ+2ε0+o(1))) triples; each determines at most one integer n=(a q m−β)/j. This is also a power-saving. Together all q>Y excluded except O(X^(1−κ)) rows for sufficiently small fixed κ>0, proving smoothness uniform on the fixed coefficient menu. This is a polynomial-range counterpart of earlier subpower complementary-factor cutoff; no composite order reciprocal mean needed.

In particular, since V≫n, its prime-factor multiplicity Ω(V) must satisfy Ω(V)≥1/((3/2)δ+ε)−o(1). If V is squarefree, the same is a lower bound on the number of DISTINCT actual factors. If Ω(V)≤k fixed and δ<min(1/5,2/(3k)), choose ε tiny so k((3/2)δ+ε)<1. Then V≤P^k=o(n) is impossible. Thus density-one rows have
    V>n^(1+min(1/5,2/(3k))−ε')
for any fixed ε'>0 whenever Ω(V)≤k and V has the stated nontrivial fixed rational residue. This is a polynomial mass improvement over the general critical subpower theorem for bounded factor count.

## 2. Stronger two-factor case
If Ω(V)≤2 then in fact
    V>n^(5/4−ε')
on density-one integer and relative-density-one prime rows, any fixed ε'>0. If V is a prime power, the [direct marker theorem](actual-rational-index-residue-divisor-density-zero.md), Section 6 already gives stronger n^(3/2−ε').

Proof: repeat intermediate CRT with fixed δ<1/4 and ε0 tiny. It requires only (3/2)δ+ε0<1−δ−ε0, and removes Y<q≤Z by the same power-saving. For V≤n^(1+δ) with Ω(V)≤2, at most one multiplicity of a prime q>Z can occur, because Z²>X^(1+δ) up to constants when 1−3δ−2ε0>0. Its complement m=V/q is either 1 or one prime, hence m≤Y (all intermediate primes have been excluded and a second high prime impossible). The same marker A^(a m−β)=T^j confines all high q to total O(Y X^δ (Y+X^δ)/logX)=X^(4δ+2ε0+o(1)) triples, a power-saving. Remaining V≤Y²=X^(3δ+2ε0)=o(X), contradicting V≫X. This proves the result.

## 3. Direct largest-factor lower bound when Ω(V)≤k, no V height assumption
For every fixed k≥2 put
    α_k=min(2/(k+1), 1/(k−2/3)).
On density-one rows every actual nontrivial fixed rational-residue V with Ω(V)≤k has largest prime factor
    P^+(V)>n^(α_k−ε)
for any fixed ε>0. For k=2, α_2=2/3; k=3 gives 3/7; k≥3 use second term. The k=1 case is stronger by direct marker P^+(V)>n^(3/2−ε).

Proof: group the actual largest prime q of V into dyads P≤q<2P with P≤O(X^(α_k−ε)). Then V≤(2P)^k, so j≤O(P^k/X), and j≥1 implies P≫X^(1/k). If q|j, divisibility jn+β≡0 modq would force q|β fixed, impossible for large X. Thus each admissible j,q still gives one r-class CRT modulo qD_q. Summing over these q,j, using the prime-tail bound,
    O((P^k/X)[P+X P^(−2/3)])
       = O(P^(k+1)/X + P^(k−2/3)).
Both terms are power-saving vs X if P≤O(X^(α_k−ε)). Sum O(log X) dyads, negligible relative X/log X, even with fixed menu. No restriction on private status, ordinary/native depth, or V's total height beyond its bounded factor count plus hypothetical small largest factor.

## 4. Actual +3 simple-cofactor interpretation
For prime r and fixed odd C>1, actual nonprivate part M_r of 2^r+C obeys M_r≡C+2 modr and M_r≠C+2 on the [fixed mismatch prime progression](fixed-shift-nonprivate-mass-kummer-log-sieve.md). Apply above to V=M_r, a=1, β=C+2. If original row is a true ordinary singleton and its squareowner is private, then every prime in M_r is an actual simple factor of the cofactor. Thus whenever M_r≤r^(1+δ), δ<1/5, these simple factors must number at least 1/((3/2)δ+ε)−o(1); with bounded k, the nonprivate SIMPLE cofactor mass has the explicit polynomial lower bounds above, including >r^(5/4−ε) for k≤2. This may multiply any independent private simple-factor mass. Every actual private square divisor hence obeys p≤sqrt(N_r/M_r), but previous full parity kernel growth can give stronger overall height cutoff; new content is the actual nonprivate simple cofactor size/factor-count restriction. For a true nonprivate squareowner, M_r may include p^h and is not necessarily part of simple cofactor, so no claim of simple-factor count in that branch.

No claim that actual M_r has bounded factor count, nor that polynomial mass restrictions exclude arbitrary huge isolated owners. Unrestricted p^2 contact and fixed-shift squarefree infinitude remain open.
