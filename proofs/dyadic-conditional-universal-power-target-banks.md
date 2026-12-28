# Primitive-root native obstruction and universal power-target ordinary recurrence banks

*AI-assisted proof note, internally checked. Section 1's quantitative conclusion uses a named externally replayed Artin theorem. Sections 2–5 explicitly use the named Dedekind ERH/near-primitive-root distribution and Ogarko v2 estimates; verification scope is stated below. None of these results proves fixed-shift squarefree infinitude.*


This note has two kinds of results: an elementary necessary condition for absence of original unbounded contacts, combined with a specifically documented externally machine-checked quantitative Artin theorem; and a separate density consequence of named ERH (or the formal Artin density theorem) plus Ogarko's non-Wieferich estimate. Neither proves squarefree infinitude. The full individual-sign ERH/Ogarko recurrence was already obtained in dyadic-conditional-universal-ordinary-square-recurrence.md; the two-sign route here is simpler and has a larger combined density margin, not a replacement for that stronger all-sign result.

## 1. Actual original obstruction from maximal tame order

Fix a≥2, b≥1, ε=±1. At every odd prime p∤ab with d_a=ord_p(a)=p−1, there is a tame contact a^n≡−εb modp. Put s_x=v_p(x^(p−1)−1), with v_p(0)=∞. Cyclicity of units modulo p^h and the exact order formula imply:
- If s_b≥s_a, the tame contact lifts to every depth h and repeats periodically, so p is in the actual original unbounded-contact set U.
- Otherwise s_b<s_a and every original tame contact has exact valuation s_b, by comparing the (p−1)st powers of a^n and b, whose valuations relative to 1 are different. In particular p is native Wieferich to a.
If the original sequence is eventually e-power-free (e≥2), every tame contact must have s_b≤e−1 as well: its fixed exact depth or any higher contact would recur arbitrarily late. For e=2 every such maximal-order p has s_b=1, s_a≥2 (except finitely many p|ab). Thus the exact inequality, not just a base-a Wieferich condition, holds across the entire maximal-tame-order prime set.

Define P_a(X,2X)={odd primes X<p<2X, d_a=p−1}. For X>b,a, all such p are coprime to ab, and
  #U∩(X,2X) ≥ #P_a(X,2X) − #{p∈P_a(X,2X):s_a>s_b}
                  ≥ #P_a(X,2X) − #{p∈P_a(X,2X):s_a≥2}.
Hence any quantitative lower bound for maximal-order primes immediately transfers to a strong necessary Wieferich abundance if U is finite. In particular under the quantitative theorem documented below for every admissible a (positive nonsquare a≥2),
  U finite ⇒ #{p∈(X,2X):d_a=p−1,s_a>s_b} ≫_a X/log²X
for every sufficiently large X, with the same result for e-free and s_b≤e−1. The threshold may depend on b and U; no uniformity in b claimed. Therefore #native-Wieferich primes in (X,2X)=o(X/log²X) along any unbounded sequence of X is sufficient to obtain infinitely many original unbounded-contact primes, much weaker than finiteness of native Wieferich primes. With Hooley's stronger exact density under ERH for a=2 this threshold becomes Artin's constant A≈.3739558 times the total prime count, both in prefix and every sufficiently large dyadic window. None of those scarcity bounds follows from Ogarko's present 47.458% weighted ordinary lower bound alone.

### 1.1 Exact source and verification scope

OpenAI, Primitive roots for every admissible integer base, 4 Oct 2026, preprint Theorem 1.1: https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/Primitive-roots-for-every-admissible-integer-base-October-4-2026/primitive-roots-all-integer-bases.pdf . Its quantitative assertion is not merely an unreviewed prose claim: Xu's public Lean project contains the exact theorem as a dependency of its reviewed infinitude target. At pinned release v1.0.0 commit c4e54a355cf5b96b389731e45676351fb23e0c0a,
  https://github.com/cadamcat/artin-primitive-roots-lean4/blob/c4e54a355cf5b96b389731e45676351fb23e0c0a/ArtinPrimitiveRoots/Reduction.lean
defines theorem ArtinPrimitiveRoots.thm_main (a : ℤ) (ha : a ≠ -1) (ha' : ¬ IsSquare a) with conclusion ∃ c : ℝ, 0 < c ∧ ∃ X : ℝ, 2 ≤ X ∧ ∀ x : ℝ, X ≤ x → c*x/(Real.log x)^2 ≤ cardinality of {p : ℕ | p.Prime ∧ x<p<2*x ∧ ¬(p:ℤ)∣a ∧ orderOf(a:ZMod p)=p−1}. This is the exact quantitative statement in the pinned source, lines 1900–2130. It supplies the claimed dyadic quantitative lower bound, not just infinitude. The target module imports Reduction and derives infinitude explicitly by applying thm_main; see https://github.com/cadamcat/artin-primitive-roots-lean4/blob/main/ArtinPrimitiveRoots/Target.lean (source math-identification checked). Thus the quantitative theorem used is within the module dependency closure of the replayed target.

The published verification log https://github.com/cadamcat/artin-primitive-roots-lean4/blob/main/docs/verification.md reports an independent Oct9–10 fresh checkout/replay and Oct10–11 re-build plus comparator replay with Lean and nanoda; the second comparator pass omitted all definition holes, comparing S in full. It reports only propext, Classical.choice, Quot.sound axioms. The verification also reports a development stand-in for the landrun sandbox, so not the same hardened isolation as Sutherland's December ERH check. We did not ourselves rerun these large jobs or audit the entire analytic proof; state the quantitative corollary as a consequence of the named publicly replayed snapshot and not an independently re-proved analytic theorem. The October Uruk review (https://uruk.page/results/029/) called the prose preprint unreviewed and missed the now-documented Xu formalization; its map identifies uniform Hecke zero-free and controlled-predecessor sieve dependencies. The latest MathWorld entry (Dec22) explicitly records Xu Lean replay, but formal verification does not imply a referee review.

## 2. Simpler two-sign recurrence from density of primitive roots of +2 and −2

Assume the classical Hooley density conclusion for ±2 (follows from the relevant Dedekind ERH; see source below). Both bases have relative natural Artin density
  A=∏_{prime ℓ}(1−1/[ℓ(ℓ−1)]) = 0.3739558136...,
since ±2 are not proper integer powers and their squarefree parts ±2 are not 1 mod4. Let P_+,P_- be these two primitive-root prime sets. Their overlap has upper relative natural density at most A/2 by an elementary fixed-field Chebotarev argument. Consequently P=P_+∪P_- has lower relative natural density at least 3A/2=0.5609337204....

Proof of overlap. If 2 is primitive modulo p, then −2=2^{1+(p−1)/2}. The latter is primitive iff p≡1 mod4. The Legendre symbol (2/p) must be −1, so in the overlap p≡5 mod8. Further, if 2 is primitive it cannot be an ℓth power modp when ℓ|(p−1), for any prime ℓ. Thus overlap primes avoid splitting completely in every K_ℓ=Q(ζ_ℓ,2^{1/ℓ}), for odd prime ℓ. Each K_ℓ has full semidirect Galois group C_ℓ⋊C_(ℓ−1), of degree ℓ(ℓ−1), by Eisenstein X^ℓ−2 and disjoint degrees ℓ,ℓ−1. Its ramification support is contained in {2,ℓ}, from the polynomial/cyclotomic discriminants. Inertia at ℓ projects surjectively onto the cyclotomic quotient C_(ℓ−1) (totally ramified at ℓ). The normal closure of this inertia is all of G: pick h in inertia mapping to a nontrivial multiplier λ∈F_ℓ^×, and commutators [t,h] for t in translation C_ℓ run through all of C_ℓ, while the image already surjects onto the quotient. Hence there is no nontrivial Galois subextension unramified at ℓ. It follows inductively that K_ℓ is linearly disjoint from the compositum of Qζ8 and any finite collection of K_j for other odd primes j, since that compositum is Galois and unramified at ℓ. (The intersection, being Galois, would otherwise be a nontrivial unramified quotient.) This proves exact simultaneous independence for every finite collection. In particular fixed-field Chebotarev gives relative natural density
  (1/4) ∏_{3≤ℓ≤Y, ℓ prime}(1−1/[ℓ(ℓ−1)])
for primes p≡5 mod8 avoiding complete splitting in those fields, the overlap superset. Let Y→∞ to obtain upper density ≤(1/4)·2A=A/2. No uniform effective Chebotarev or interchange of unbounded fields is needed: each finite Y supplies one upper bound, then take their infimum. Combining with the two Artin densities yields the 3A/2 lower bound.

For p∈P_+, every nonzero signed target belongs to <2 modp>. If p∈P_-\P_+, put g=−2 primitive, then 2=g^{1+(p−1)/2}; the index of <2> is exactly 2 (as above) and p≡3 mod4, so <2> is the square subgroup and −1 is a nonsquare. In fact p≡7 mod8 since (−2/p)=−1, (−1/p)=−1, so (2/p)=1. Therefore for every b≠0 mod p, at least one of b,−b belongs to <2>. Moreover if b=2^v d² (v≥0,d integer), then b belongs to <2> on all P (p∤b), because 2 and squares do so on the index-two part.

Ogarko arXiv:2612.36233v2, Theorem 1.2 (Dec24), gives lower ordinary density with weight (log p)/p >0.4745826489. The complementary native Wieferich upper weighted density is <0.5254173511. Natural lower density of P transfers to lower weighted density by partial summation against the prime number theorem. Thus ordinary primes in P have lower weighted density
  > 3A/2−0.5254173511 >0.03551.
Discarding the finitely many p|b doesn't affect it. Every ordinary p on this set has all-depth recurrence for at least one sign by the exact order formula in §1, and for target b if b=2^v d². Hence for each fixed positive b at least one of 2^n+b,2^n−b has infinitely many distinct ordinary recurring square primes, and the chosen sign has upper weighted density >0.017755 of ordinary contacts (union lower bound implies at least one upper bound by pigeonhole; do not claim both lower densities or fixed sign across all windows). When b=2^v d², the minus family itself has lower weighted ordinary-contact density >0.03551 (all such primes support every depth). This yields a compact independent route to a subset of the earlier conditional universal recurrence theorem, with a stronger combined-sign and square-target margin. It does not supply both signs individually for general b, nor squarefree infinitude.

Under absence of U for an individual sign, the density conclusion in §1 with Hooley implies all P_+ except finitely many p|b lie in the native skew set {s_2>s_b}. Thus this set has lower natural density ≥A and lower weighted density ≥A. If both signs absent, the larger P is forced into W_2, contradicting Ogarko; that is the same two-sign theorem.

### 2.1 Formal versus analytic source scope

Hooley 1967, On Artin's conjecture, J. reine angew. Math. 225, DOI https://doi.org/10.1515/crll.1967.225.209 gives the density for both ±2 under ERH for the Dedekind zetas of cyclotomic-Kummer fields. The latter ERH statement is exactly the theorem OAI.NumberTheory.ERH.extended_riemann_hypothesis at commit 0a7d702ba75d, independently machine-checked by Andrew V. Sutherland on two isolated machines (Dec24 rerun; standard three axioms only), see https://math.mit.edu/~drew/erh/ . This formal theorem quantifies analytic continuations agreeing with Mathlib Dedekind zeta series on Re>1, holomorphic off1; the classical analytic continuation is exactly such a function, so supplies the needed zero statement in the critical strip. This dependency mapping was already checked in the [earlier ordinary recurrence note](dyadic-conditional-universal-ordinary-square-recurrence.md).

Prizmic's downstream formal density proof is reported machine-verified as Palomar PALOMAR-2026-12-15-000073 by MathWorld's Dec22 entry https://mathworld.wolfram.com/ArtinsSecondConjecture.html . The JSON https://data.palomar-registry.org/entries/PALOMAR-2026-12-15-000073-v1.json was not independently examined here. The author confirms the result in the still-open FormalConjectures PR https://github.com/google-deepmind/formal-conjectures/pull/10404 ; Dec19 comment states registered combined Lean proof, explicitly notes OpenAI preprint remains unrefereed, and maintainer is holding for policy. Thus classical Hooley plus the documented ERH proof is the precise dependency, Prizmic registration is corroboration but not independently audited here. Ogarko source https://arxiv.org/html/2612.36233v2 reports Lean formalization in Zenodo 10.5281/zenodo.25606957, but that formal artifact was not independently audited here. These are consequences of named recent results (traditionally ERH-conditional), not an unconditional proof with all new analytic dependencies independently rechecked in this project.

## 3. Target-independent positive-square and both-sign sixth-power banks (same named ERH/Ogarko inputs)

Here the target-independent common prime bank has a stronger density margin than the previous per-primitive-target common even-power theorem in dyadic-conditional-universal-ordinary-square-recurrence.md §§8–10. It works for every positive square-core target with the minus sign, and every positive sixth-power-core target with both signs. For any fixed target family, the same set of primes serves all its members (apart from divisors of the targets); the exponent progressions may differ between targets. We do not claim that different targets share one identical exponent n or that either bank covers all even powers with both signs.

Let I_p=(p−1)/ord_p(2). Use the standard ERH near-primitive-root distribution (Hooley–Wagstaff; Moree 2003 §2 Thm2, https://www.jstage.jst.go.jp/article/math1924/29/2/29_2_143/_pdf):
  A_i=δ{p:I_p=i}=Σ_{j≥1} μ(j)/[L_{ij}:Q],
  L_m=Q(ζ_m,2^(1/m)).
As already checked in [the earlier recurrence theorem, §10](dyadic-conditional-universal-ordinary-square-recurrence.md), the density tail is tight (Σ_i A_i=1), and [L_m:Q]≥mφ(m)/2. These standard consequences of ERH also give the exact parity-conditioned density
  δ{p:I_p=i, p≡1 mod4}=Σ_{j≥1} μ(j)/[L_{ij} Q(ζ_4):Q].
For clarity, impose i|I_p and forbid all prime divisors ℓ≤Y of I_p/i. Its intersection with p≡1 mod4 has natural density by inclusion-exclusion in finitely many splitting fields L_{ij} Qζ4, for squarefree j with all prime factors≤Y. The extra primes beyond I_p=i necessarily have I_p>i Y, so tightness of the full index distribution makes the discrepancy tend to zero. Absolute convergence follows from the degree bound and ∑_j 1/[j φ(j)]<∞. Thus the parity-conditioned formula follows with no separate uniform prime-distribution assertion.

### 3.1 Exact field degrees required

For odd positive m, Qζ_m is unramified at 2, so X^m−2 and X^(2m)−2 are Eisenstein over any prime above 2 there (valuation of 2 equals 1). Also ζ_(2m) generates the same cyclotomic field. Consequently
  [L_m:Q]=mφ(m),     [L_(2m):Q]=2mφ(m).
The radical group Gal(L_m/Qζ_m)=C_m has odd order. Any quadratic subfield of L_m is fixed by C_m (quadratic characters are trivial on odd-order groups), hence lies in Qζ_m. Thus none of Q(i), Q√2, Q√−2, all ramified at 2, is contained in L_m.

By Bezout on m and 2, L_(2m)=L_m(√2): the 2m-th root is recovered from its square and m-th power. If i were in L_(2m), since i∉L_m, the two quadratic extensions L_m(i) and L_m(√2) would coincide. In characteristic zero equality of quadratic extensions gives ratio of the two radicands a square in the base (write a square root as u+v times the other), so −2 would be a square in L_m, contrary to √−2∉L_m. Therefore
  [L_(2m) Qζ_4:Q]=4mφ(m).

For L_(4m), its cyclotomic base Qζ_(4m)=Qζ_m(i) does not contain √2: otherwise the same quadratic-extension argument would put either √2 or √−2 in Qζ_m, impossible by ramification. The 2-adic ramification index of Qζ_m(i) is 2 (Qζ_m unramified at 2), so normalized valuations of 2 equal 2, excluding a q-th power for any odd prime q dividing m. Thus 2 is not a q-th power in this cyclotomic base for any prime q|4m. Since it contains all 4m-th roots of unity, the Kummer extension has degree 4m: otherwise its cyclic Galois subgroup of C_(4m) would have proper order d|4m, fixing α^d for α=2^(1/(4m)), and 2=(α^d)^((4m)/d) would be a q-th power there for some prime q|(4m)/d. Hence
  [L_(4m):Q]=4mφ(4m)=8mφ(m),
  L_(4m) contains Qζ_4.
This proves all degree/entanglement facts used; the familiar √2 cyclotomic exception at 8|n is irrelevant because the Möbius squarefree indices below have 2-adic exponent at most 2.

### 3.2 Evaluate index 1, 2, 3, 6 and parity

For positive odd t define
  C_t=Σ_{k odd≥1} μ(k)/(t k φ(t k)).
Split a squarefree j in the two density formulas as j=k or j=2k, k odd; its signs are μ(k),−μ(k). The above exact degrees give
  A_t=(1−1/2) C_t=C_t/2,
  A_(2t)=(1/2−1/8) C_t=3C_t/8,
  δ{I_p=2t, p≡1 mod4}=(1/4−1/8) C_t=C_t/8.
For odd t the order d_p=(p−1)/t is always even at odd p. For index 2t, this order is even iff p≡1 mod4. We need only t=1 or3. The odd Euler product gives C_1=2A. Separating k divisible by3 and k prime to3 gives
  C_3=(1/6−1/54) ∏_{ℓ odd,ℓ≠3}(1−1/[ℓ(ℓ−1)])
      =(8/45) C_1.
Thus
  δ{I_p=1 or 2}=A+3A/4=7A/4,
  δ{I_p|6, d_p even}=(5/8)(C_1+C_3)=53A/36.
As a cross-check, δ{I_p=2,d_p odd}=A_2−C_1/8=A/2. Therefore the ±2 primitive-root union of §2 is exactly {I_p=1}∪{I_p=2,d_p odd}, up to p=2, with actual density 3A/2, agreeing with the fixed-field overlap argument. This also permits the compact-kernel natural density upgrade for that set under the residual-index theorem.

### 3.3 Actual target-independent ordinary banks

Let S_sq={odd p ordinary to 2, I_p|2}, and S_six={odd p ordinary to 2, I_p|6, d_p even}. At any p in S_sq, every nonzero square residue lies in the subgroup <2 modp> (unique subgroup of index 1 or2), and powers of2 also belong. Thus for every fixed positive b=2^v d² with p∤b, the minus family 2^n−b has all-depth recurring contacts at p by ordinary lifting. In particular every odd square target and every positive integer with square odd part uses this same bank. For any finite menu of such b, remove their finitely many prime divisors and retain the entire shared bank.

At any p in S_six, every nonzero sixth-power residue lies in <2 modp> because I_p divides6. The even order d_p puts −1 in the subgroup. Thus both signs of every positive b=2^v d^(6h), h≥1, coprime to p, are genuine tame contacts at that same prime and lift to every exact depth (separate exponent classes). All such targets and powers use the same ordinary prime bank, independent of d,h,v. Again finite menus share the entire bank after removing divisors of the targets. This is a stronger universal-content statement than the prior per-fixed-base common even-power bank, but only for the restricted sixth-power-core regime. In either bank, every odd-prime exact depth ≥2 recurs infinitely often for each chosen target/sign; the odd prime can be shared, not necessarily the exponent n.

By Ogarko Theorem 1.2, weighted upper W density <.5254173511, these give lower weighted ordinary-contact densities
  S_sq: > (7/4) A−.5254173511 > .1290,
  S_six: > (53/36) A−.5254173511 > .02512.
The former is a marked strengthening over the earlier generic per-sign lower density .00964 for this restricted square class, and has no dependence on b. The latter exceeds the earlier per-target common even-power margin .0032 and is universal across primitive bases within the sixth-power class. S_sq and S_six have bounded residual index (2 and6 respectively), so [the earlier random-anchor/edge-deletion/CRT proof, §10](dyadic-conditional-universal-ordinary-square-recurrence.md) applies to each one fixed target/sign without needing additional index pruning; it gives arbitrarily many simultaneously exact-depth owners on an infinite progression for that fixed target and maximum ≫loglog N on n≤N. It does not automatically provide a common exponent progression across different target shifts, because their tame residue phases need not be compatible.

### 3.4 Compact kernel upgrade and exact numerical certificate

For each of the fixed tame sets of exact density δ=7A/4, 53A/36 or 3A/2 (the ±2 union), use Ogarko v2 Proposition 7.1 as in the [earlier recurrence theorem](dyadic-conditional-universal-ordinary-square-recurrence.md): F(t)=max(0,min(11t/12−1,t/3,1−t/12)), support [12/11,12], I=∫F=1728/385, max F=4/5, and Σ_{p∈W}F(p/z)log p≤(R+o(1))z with R/I<.5254231. PNT partial summation for exact density gives Σ_{p∈T}F(p/z)log p=(δI+o(1))z, subtraction yields ≥(δ I−R−o(1))z on T ordinary. Use the precise geometric packing from [the earlier recurrence theorem, §11.2](dyadic-conditional-universal-ordinary-square-recurrence.md), r=27/5, z_j=floor(X/(12r^j)), j=0,...,J. The aggregate kernel is at most4/5+o(1) uniformly for fixed J: supports overlap only at adjacent scales, and F(t)+F(rt)≤4/5 on intersection by its linear pieces, attaining equality at t=12/7. Sum and let X→∞ then J→∞, yielding lower ordinary natural density ≥
  (δ−.5254231)(1728/385)/(48/5) · 27/22.
Thus S_sq lower natural >.0740; S_six lower natural >.0144; ±2 union ordinary lower natural >.0203. For the union and arbitrary signed b family, at least one of the two signs has upper natural ordinary-contact density >.01015 (not necessarily lower), and for square-core minus the stronger S_sq bound applies.

For rigorous numeric estimates without relying on decimal tables, the following simple integer-arithmetic lower bound verifies A>.373954. With N=200000, multiply all Euler factors p≤N rounded DOWN at scale 10^18, then multiply by (1−1/N), since ∑_{n>N}1/[n(n−1)]=1/N bounds the missing prime tail. The result is still a strict lower bound:
```python
from math import isqrt
from fractions import Fraction as Q
N=200000
bad=bytearray(N+1)
bad[0]=bad[1]=1
for p in range(2,isqrt(N)+1):
    if not bad[p]: bad[p*p:N+1:p]=bytes([1])*(((N-p*p)//p)+1)
L=S=10**18
for p in range(2,N+1):
    if not bad[p]:
        m=p*(p-1)
        L=L*(m-1)//m
L=L*(N-1)//N
assert L==373954086006222119  # integer-arithmetic check
A=Q(L,S)
assert A>Q(373954,1000000)
W=Q(5254173511,10**10)
R=Q(5254231,10**7)
I=Q(1728,385)
pack=Q(27,22)/Q(48,5)
assert Q(7,4)*A-W>Q(1290,10000)
assert Q(53,36)*A-W>Q(2512,100000)
assert (Q(7,4)*A-R)*I*pack>Q(740,10000)
assert (Q(53,36)*A-R)*I*pack>Q(144,10000)
assert (Q(3,2)*A-R)*I*pack>Q(203,10000)
```
The source inputs and their verification caution remain exactly as in §2.1. None of this asserts fixed-shift squarefree infinitude or unconditional rarity of Wieferich primes.

## 4. Exact universal-bank density for every fixed power exponent h

Under the same named ERH/near-primitive-root distribution and Ogarko v2 input, one can evaluate arbitrary universal power-target banks exactly. For each fixed integer h≥1, let
  T_h^-={odd p:I_p|h},
  T_h^±={odd p:I_p|h and d_p even}.
Removing base-2 Wieferich primes gives ordinary banks which support every positive target b=2^v d^h coprime to p, with minus sign on T_h^- and both signs on T_h^±. The densities below are exact for the tame sets, not for their ordinary subsets. In particular every h divisible by 6 or 8 has a universal both-sign ordinary bank of positive lower density; for h divisible by 6 the lower bounds are at least those in §3, while h divisible by 8 but not6 already yields a new (smaller) positive margin. These are fixed h statements; no uniform distribution for h growing with the counting cutoff is claimed.

### 4.1 Kummer degree and next cyclotomic intersection for all 2-adic layers

For m odd and e≥0, put n=2^e m and
  f_e=[L_n:Q]/(mφ(m)).
The exact values are f_0=1, f_1=2, f_2=8, and f_e=2^(2e−2) for e≥3. For e≤2 the proof is in §3.1. For e≥3 the cyclotomic base K=Qζ_n contains √2. But it does not contain a fourth root of 2: all such roots differ by a fourth root of unity already in K, so otherwise the real pure quartic field Q(2^(1/4)) would lie inside the abelian Galois extension K/Q. This is impossible since every subfield of an abelian Galois extension is Galois over Q, whereas Q(2^(1/4)) is real of degree4 by Eisenstein and does not contain the nonreal conjugates. Furthermore for any odd q|n, 2 is not a qth power in K: the normalized valuation of 2 at any prime above2 is 2^(e−1), since Qζ_m is unramified at2 and Qζ_(2^e) is totally ramified of that degree. This valuation is coprime to q. Therefore the cyclic Kummer extension K(α), α=2^(1/n), has degree exactly n/2 over K. It is at most n/2 since α^(n/2)=√2; if its degree d were a proper divisor of n/2 then α^d∈K and 2=(α^d)^(n/d), where n/d>2 is even. Such an exponent either has an odd prime factor or is divisible by4, both contradictions to the preceding exclusions. Multiplying n/2 by φ(n)=2^(e−1)φ(m) gives f_e as stated.

For e≥1 define g_e=[L_(2^e m) Qζ_(2^(e+1)):Q]/(mφ(m)). Then
  g_1=2 f_1=4,     g_2=f_2=8,     g_e=2 f_e for e≥3.
For e=1 use §3.1's disjointness from Q(i). For e=2, L_(4m) contains both i and √2 (from radical 4m-th root raised to 2m), hence ζ_8=(1+i)/√2 belongs. For e≥3, the cyclotomic step K Qζ_(2^(e+1))/K is quadratic, and the unique quadratic subextension of L_n/K (whose cyclic degree n/2 is even) is K(2^(1/4)): α^(n/4)=2^(1/4), of degree 2 over K since its square is √2∈K but it is not already in K. These two quadratic extensions cannot coincide, because the cyclotomic step is abelian Galois over Q while K(2^(1/4)) contains the non-Galois pure quartic field. Thus the compositum doubles degree. This handles the entire 2-adic entanglement directly without invoking an unproved intersection formula.

### 4.2 Exact parity-index mass and finite divisor product

For every fixed e≥0 and odd t, split squarefree j=k or2k in the near-primitive-root density formula as before (k odd). Then
  A_(2^e t)=(1/f_e−1/f_(e+1)) C_t,
with C_t as in §3.2. The condition d_p even for index 2^e t, e≥1, is exactly p≡1 mod2^(e+1). Using finite Chebotarev plus tightness of I_p as in §3, its density is
  δ{I_p=2^e t, d_p even}=(1/g_e−1/f_(e+1)) C_t.
For e=0, d_p is automatically even at odd primes, so the coefficient is A_t/C_t=1/2. Substituting all f_e,g_e gives simple coefficients
  e=0 : 1/2,
  e=1 : 1/8,
  e=2 : 1/16,
  e≥3 : 4^(−e).
For e≥3, indeed 1/g_e−1/f_(e+1)=1/2^(2e−1)−1/2^(2e)=4^(−e).

Write h=2^E u, u odd, and define the positive finite divisor mass
  C(u)=Σ_{t|u} C_t
      =2A ∏_{ℓ^v || u, ℓ odd prime}
         [1+(1−ℓ^(−2v))/(ℓ²−ℓ−1)].
To verify the local factor, for ℓ^j||t with j≥1, splitting k divisible by ℓ or not in C_t yields, relative to its local factor at t=1,
  r_(ℓ,j)=(ℓ²−1)/(ℓ^(2j)(ℓ²−ℓ−1)).
Summing r_(ℓ,j) for j=1,...,v gives (1−ℓ^(−2v))/(ℓ²−ℓ−1), and multiplication gives C(u). All local series are absolutely convergent from the degree bounds. In the unrestricted odd divisor sum their factors telescope against the odd Artin product, so Σ_{t odd} C_t=1; omitting 3 entirely leaves Σ_{t odd,3∤t}C_t=1−1/[3·2]=5/6.

Summing e=0,...,E now gives the exact two tame densities:
  δ(T_h^-)=(1−1/f_(E+1)) C(u),
  δ(T_h^±)=D_E C(u),
where D_0=1/2, D_1=5/8, and for E≥2,
  D_E=17/24−1/(3·4^E).
The first is telescoping; the second sums the above geometric coefficients. For h=2 recover 7A/4 minus and 5A/4 both-sign; h=6 gives both-sign 53A/36; h=8 gives both-sign 2A*(17/24−1/192)=45A/32. Letting h grow through fixed divisibility levels with E→∞ and u divisible by all increasing odd prime powers gives tame minus density approaching 1 and both-sign density approaching 17/24, in the sense of the explicit formulas for each fixed h. This limiting comparison is not a density theorem uniform in moving h.

### 4.3 Thresholds, including the eighth-power case

Use the exact bounds for A, W, R and packing from §3.4. For either tame density δ>0.5254231, the resulting universal ordinary bank has lower weighted density >δ−0.5254173511 and lower natural density ≥(δ−0.5254231)(1728/385)/(48/5)·27/22, with strict lower numeric thresholds whenever δ has an explicit strict lower bound. Every fixed exponent h with even h has minus bank density at least 7A/4, hence lower ordinary weighted >.1290 and natural >.0740. If 6|h, both-sign bank has density at least 53A/36, hence >.02512 weighted and >.0144 natural as before. If 8|h, both-sign bank density at least 45A/32, giving tiny but positive margins **>.00045 weighted and >.00025 natural**. This latter statement is genuine independent of divisibility by3. Exact check with rational A lower from §3.4:
```python
assert Q(45,32)*A-W>Q(45,100000)
assert (Q(45,32)*A-R)*I*pack>Q(25,100000)
```
At h=6 the larger margin is preferable. The formula also gives a transparent exact classification by each fixed integer h of whether this particular density subtraction succeeds, without claiming necessity of these thresholds for any actual ordinary recurrence.

Some simple structural observations: if h is odd then δ(T_h^±)≤1/2, so this target-independent density subtraction cannot suffice with current Ogarko constant. For E=1 and 3∤u, C(u)≤5/6, giving δ(T_h^±)≤25/48=.520833... below the Wieferich upper density threshold; if 3|u then h divisible6 and the positive margin is guaranteed. If E=2, any odd factor 3,5,7 suffices because the local factor for ℓ=7 is already large enough: indeed D_2=11/16, C(7)=2A[1+(1−1/49)/(49−7−1)]=2A[1+48/(49·41)], giving δ>0.526. Smaller primes increase that factor. Every E≥3 suffices even with u=1. For highly divisible fixed h the above limiting tame masses imply universal ordinary lower weighted margins can approach .4745826489 (minus) and .1829159822 (both signs), with no dependence on the target base d or v. The compact kernel also gives positive natural margins from the same densities.

All these are direct recurrence of actual odd-prime square factors and every exact higher depth on the chosen signed shift, via ordinary lifting. They neither prove squarefree infinitude nor imply a shared exponent for unrelated target values. They rely on Hooley–Wagstaff residual-index distribution under named ERH and on Ogarko v2, with the verification scope explained above.

## 5. Sharper uniform first-witness height for power-core targets, and uniform common actual rows

The constants in the following asymptotic estimates are not evaluated numerically.

The target-independent banks give a stronger uniform dependence on the odd core than the previous general signed-target theorem. Fix a power exponent h and a sign regime with a positive bank margin as above; alternatively fix h₀ (e.g. 2 for minus, 6 or8 for both signs) and use its bank for every h divisible by h₀. All constants below depend only on this chosen bank, not on the target base d, its own power h, or v in b=2^v d^h. Let S be that ordinary prime bank (index bounded by h₀ or h, as appropriate), with lower natural prime density δ_0>0. The argument continues to use the named ERH/Ogarko inputs, not unconditional independently rederived analytic estimates.

### 5.1 Prime height linear in logarithmic core, not squared

For every d≥1, M≥1, there exist at least M distinct actual ordinary recurring primes for each appropriate signed target b=2^v d^h at height
  p ≤ C[1+log(2d)+M log(M+log(2d)+2)].
All these primes can be taken in the same target-independent bank and coprime to d. In particular for fixed M the upper bound is O(1+log d), uniformly in the target power h within the allowed divisibility regime. They are common prime witnesses for all such allowed powers of d and both signs where designated, each with its own exponent class. Taking a finite menu of positive base cores d_1,...,d_k, the same estimate holds for M primes common to all allowed targets, with d replaced by D=∏ d_i. Multiplicities in that product do not matter; its logarithmic height suffices.

Proof: positive lower natural prime density and PNT imply ∑_{p≤X,p∈S}log p≥cX for all sufficiently large X (by summing only p≥δ_0 X/4, or by partial summation). The sum over primes dividing d is ≤log d. If fewer than M remaining bank primes occur up to X, their log mass is ≤(M−1)log X. Thus cX≤log d+(M−1)log X, which fails for X=C[1+log(2d)+M log(M+log(2d)+2)] with fixed sufficiently large C. Explicitly if L=log(2d), J=M+L+2, then X≤C' J², log X≤2log J+log C', and increasing C makes cX> L+M[2log J+log C'] uniformly J≥3; it also passes the fixed lower threshold for the mass bound. Exact native recurrence follows from p∤d and the bank membership.

For any such prime p and fixed requested exact depth H≥2, an original exponent n=v+m can be chosen with 1≤m≤ord_(p^(H+1))(2)=d_p p^H≤p^(H+1), by taking an exact H lift of the tame phase. Square divisibility alone has m≤p d_p<p². Consequently the first square-recurring prime has p≪1+log d and its first positive square-contact exponent n≤v+O((1+log d)²); an exact depth-H witness has n≤v+O((1+log d)^(H+1)). This halves the logarithmic exponents in the earlier general individual-sign uniform bound for these restricted power-core families. If d=1 the same constant bound applies. Constants depend on the fixed bank (not on d,h,v), and H if expressing the implied exponent bound. For the finite menu, exponent classes generally differ between targets; the common-prime assertion is not a common-row assertion across them.

### 5.2 Common row for one fixed target, now from linear-height starting scale

For each fixed M and individually requested depths H_i≥2, all bounded by H_max, there are M ordinary bank primes with common actual exact-depth exponent progression for a single chosen signed target b=2^v d^h, all p≤Q^{exp(C M)}, with
  Q=C_M (1+log(2d)),
and C_M depending only on M and the fixed bank, not d,h,v. A positive representative of the common exact-depth progression has n≤v+Q^{exp(C M)(H_max+1)M}. For clarity this again concerns one signed target at a time.

The compact-kernel mass used in §3.4, taking z=floor(X/12), gives ≫X/log X bank primes within [X/12,X] (using [X/12,X] instead of the exact support [12 z/11,12z] tolerates rounding). This holds on every sufficiently large such multiplicative block, with constant independent of d,h,v. Summing disjoint factor-12 blocks inside [Q,Q^A] gives harmonic mass ≫ log A for any sufficiently large fixed A and Q above a fixed threshold, uniformly: each block at upper endpoint X_j contributes ≫1/log X_j; the sum is bounded below by an integral over logarithmic scales, ≫log(log(Q^A)/log Q) up to an absolute endpoint adjustment. Removing the prime divisors of d costs at most log d/(Q log Q), by bounding each 1/p≤log p/(Q log Q). This is bounded by a small absolute constant by the Q choice.

Now use exactly the random-anchor argument of prior dyadic-conditional-universal-ordinary-square-recurrence.md §10 on S∩[Q,Q^A] after removing those divisors. Its tame order indices are bounded by the fixed h₀, so expected hit count ≥harmonic mass ≫log A. The expected graph-edge cost for pairs p<q with p|d_q is ≪h₀²(1+loglog(Q^A))/sqrt Q, by the same BT harmonic bound and divisor identity. Choose A=exp(C M) with fixed C sufficiently large to make expected hits ≥2M, and then choose C_M in Q large enough so the edge cost is at most M; the function (1+loglog Q+log A)/sqrt Q decreases eventually. Hence some anchor, after deleting one endpoint per problematic edge, retains M tame-compatible primes with no cross-wild divisibility. Ordinary lifting and CRT produce the exact-depth common progression. Its period is ≤(Q^A)^[(H_max+1)M], giving the displayed exponent bound after adding v to recover the original target. This is uniform in d and the allowed power exponent because the ordinary bank and its bounded index are fixed in advance.
