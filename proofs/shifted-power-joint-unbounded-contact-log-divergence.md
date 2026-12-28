# Unconditional reciprocal unbounded-contact primes have divergent inverse-logarithmic mass

AI-assisted unconditional partial result, 28 December 2026. Strengthens the previously established joint and directed reciprocal-bank counts qualitatively. It is still not a resolution of squarefree infinitude of a fixed shifted power.

**Theorem.** Fix multiplicatively independent positive integers a,b≥2 and ε∈{−1,+1}. Let U,W be respectively the sets of odd primes p∤ab which occur to arbitrarily large p-adic depths in the fixed original and reciprocal families a^n+εb and b^m+εa (contact at every depth is equivalent to infinitely many hits at each depth by periodicity). Then
                         Σ_{p∈U∪W} 1/log p=∞.
More intrinsically, let R contain the primes in U∪W that divide some inverse coefficient row F_r=b a^r+ε, r≥1. For p∈R define its shortest tame relation
       ℓ_p=min max(|i|,|j|), over (i,j)∈Z²\{0}, a^i=b^j modp.
Then Σ_{p∈R}1/ℓ_p=∞ already. Consequently at least one of the two fixed families has unbounded-contact count J(X) which is not O((log X)^α) for any fixed α<1 (indeed the inverse-log sum diverges in one direction). If one unbounded set is finite, the other has the directed divergence statement. For dependent bases the known joint lower bound ≫log X/loglog X supplies the same inverse-log divergence by partial summation.

## 1. Universal avoidance class and actual joint factors

For odd p∤ab put d_a=ord_p(a) and s_a=v_p(a^{p−1}−1), and similarly d_b,s_b. Suppose p|F_r. Then a^(−r)≡−εb modp, so p has a tame contact with the original family. If p∉U, necessarily s_b<s_a: otherwise the tame membership lifts to every depth by the odd-prime formula
       ord_{p^h}(x)=d_x p^max(0,h−s_x)
and cyclicity of the unit group. Thus if r is prime and r∤d_a, choose an odd inverse m of −r modulo d_a (adjust parity if d_a odd); b^m≡−εa modp. Since s_a>s_b, that reciprocal contact lifts arbitrarily far by the same order formula, so p∈W. Therefore every odd prime factor of F_r outside U∪W is 1 modr whenever r is prime.

Let A=ab+ε≥3. Define the actual joint-supported product
       V_r=∏_{p odd, p∈U∪W, p|F_r}p^{v_p(F_r)},   
       A_r=2^{v_2(F_r)}V_r.
For prime r, A_r≡F_r≡A modr by the above factor restriction and Fermat's little theorem. We also choose a fixed reduced prime class where A_r≠A, which is the universal avoidance construction of the earlier [reciprocal-bank theorem](cross-base-reciprocal-squarefree-obstruction.md); here is the proof.

* If some odd p|A has d_a(p)>2, choose r≡−1 mod d_a(p). This is reduced and excludes p from F_r (whereas p|A), so A_r≠A.
* Otherwise every odd p|A has d_a≤2. If some such p has t=v_p(A)>v_p(a²−1), take prime r≡−1 modp. Since F_r−A=ab(a^{r−1}−1), p∤ab and r odd with p∤(r−1)/2 give v_p(F_r−A)=v_p(a²−1)<t by LTE. Hence v_p(F_r)<t and A_r≠A regardless of its joint status.
* If A even and t=v_2(A)>v_2(a²−1), take r≡3 mod4; ab is then odd and (r−1)/2 odd, so the same LTE comparison gives v_2(F_r)<t and A_r≠A.

If none applies, A divides a²−1. Together with ab≡−ε mod A and gcd(a,A)=1, this implies b≡−εa modA. Plus sign impossible because ab+1>a+b. Minus sign implies a=b because ab−1>|a−b|, contradicting multiplicative independence. Thus a fixed reduced avoidance class exists.

Choose one sufficiently large prime r0 in it and stabilize the even valuation v_2(F_r0): if ab odd, refine with ord_{2^(v_2(F_r0)+1)}(a), a power of 2; if ab even all F_r are odd. The class remains reduced since r0 odd. Hence in a fixed reduced class r≡r0 modD, the even factor C is fixed and A_r≠A. As A_r positive and congruent A modr, for every such prime r>A,
                        A_r≥A+r.                            (1)

## 2. Shortest relation bounds and finite exceptional pruning

For p∈R, b∈±<a> modp. Therefore the subgroup <a,b> modp has order h_p≤2d_a(p). Its relation lattice {(i,j):a^i=b^j modp} has determinant h_p. The elementary Blichfeldt area bound with a square shows h_p≥ℓ_p² (up to an absolute harmless constant): a square of side <ℓ_p with area larger than determinant would yield two points differing by a nonzero lattice vector of sup norm <ℓ_p. Hence d_a(p)≥ℓ_p²/2. Also log p≪_{a,b} ℓ_p because a shortest nonzero relation has a nonzero rational numerator of logheight O(ℓ_p) (independence ensures nonzero), divisible by p. For actual p|F_r, a^{2r}=b^(−2) modp, so ℓ_p≤2r.

Suppose contrary Σ_{p∈R}1/ℓ_p<∞. This implies
                        Σ_{p∈R}1/φ(d_a(p))<∞,              (2)
since d_a≫ℓ² and φ(d)≫d/loglog(3d) give 1/φ(d_a)≪loglog(3ℓ)/ℓ²≪1/ℓ, adjusting the finitely many small values. There are finitely many p at bounded ell by the relation numerator bound.

Fix a bound Z so the tail of (2) over ℓ_p>Z is sufficiently small compared to the positive density of the fixed prime class D from §1. Freeze the finitely many relevant p of ℓ≤Z. For each choose a fixed sufficiently large h_p such that the proportion of prime r≤T in a possible contact class modulo ord_{p^{h_p}}(a) is very small. More precisely high valuation v_p(F_r)≥h_p requires one class mod ord_{p^{h_p}}(a), or is impossible; its modulus tends to infinity with h_p by LTE and fixed a. If this class is reduced, Brun–Titchmarsh bounds its prime count by O(T/[φ(ord_{p^{h_p}}(a)) log T]) for all large T (modulus fixed). If nonreduced it contains at most one prime. Choose the finitely many h_p so the sum of these constants is less than one quarter of the fixed-class prime density lower bound in (T/2,T]. Discard their high-valuation hits. At least ≫T/logT primes r in the fixed class block remain, with frozen joint-supported product bounded by fixed C∏p^{h_p−1}. For r sufficiently large this is smaller than A+r of (1); thus each retained r requires at least one unfrozen p∈R dividing F_r.

## 3. Covering contradiction under inverse-length summability

For each unfrozen p, the inverse contact is one class modulo d_a. If d_a≤sqrt T and the class is reduced, Brun–Titchmarsh gives O(T/[φ(d_a) logT]) prime r hits up to T, with absolute implied constant since log(T/d_a)≥(1/2)logT (for d_a=1 ordinary PNT). Sum over unfrozen p using the small tail (2), giving fewer than half the retained prime count for all large T. Nonreduced classes each hit at most one prime; count these as an additive rounding term.

For any p with d_a>sqrtT there are at most T/d_a+1 actual INTEGER hits, no primality input. Sum the T/d_a term over relevant p actually hitting some row with r≤T; all these p have ℓ_p≤2T. Those with ℓ_p≤T^(1/4) number O(T^(1/4)) by hypothetical convergence, so contribute O(T^(3/4)). For those with ℓ_p>T^(1/4), use d_a≫ℓ_p²:
     T Σ 1/d_a ≪ T Σ_{ℓ_p>T^(1/4)}1/ℓ_p²
                   ≤ T^(3/4)⋅O(Σ_{p∈R}1/ℓ_p)
                   =O(T^(3/4)).
Thus large-order main terms are negligible.

All additive +1 terms (including small-order nonreduced classes) together are at most N_ell(2T)=#{p∈R:ℓ_p≤2T}. Put G_j=2^(−j) N_ell(2^j). The hypothetical finite Σ1/ell implies Σ_j G_j<∞ by geometric summation of each prime's contribution. Consequently liminf_{j→∞} j G_{j+1}=0; otherwise Σ_j G_j diverges by harmonic comparison. Choose unbounded T=2^j on such subsequence. Then
                    N_ell(2T)/(T/logT) = O(j G_{j+1})=o(1).
Combining reduced low-order main terms, high-order main terms and ALL rounding errors, fewer than the retained ≫T/logT prime rows can have any unfrozen joint p. This contradicts (1) and the frozen-product requirement. Hence Σ_{p∈R}1/ℓ diverges, and log p≪ell yields the inverse-log divergence in the joint union.

For the dependent case a=g^u,b=g^v, the earlier [unconditional reciprocal theorem](cross-base-unbounded-prime-depth-reciprocity.md) gives J(X)≫logX/loglogX by taking a primitive prime factor of (g^r−1)/(g−1) in the minus case, or (g^{2^t r}+1)/(g^{2^t}+1) with t=min(v2(u),v2(v)) in plus case, for large odd prime r. Its order to base g is respectively r or 2^{t+1}r (prime r greater than g^{2^t}+1 and uv); the congruences u n≡v (minus) or u n≡v+D_h/2 mod the lifted order D_h (plus, choose direction with v2 of target exponent minimal) are soluble at every depth. These give distinct primes ≤exp(Cr) in the joint set, hence the stated lower count. Partial summation with t=log X gives inverse-log mass ≫∫dt/(t logt) diverging.

## Scope

The result is distribution-free and stronger in a qualitative sense than the prior pointwise iterated-log lower bound. It forces failure of every O((log X)^α) count bound with α<1 (indeed every O(log X/(loglog X)^(1+δ)), δ>0, by partial summation). The argument does not yet give a new pointwise liminf count bound near log X, and if both directions have infinite unbounded sets it need not identify which supplies the divergent mass. If one direction has only finite unbounded set, the other necessarily carries the entire divergence. No claim that either family has infinitely many wholly squarefree values, nor that a specified original sign always has unbounded contacts. The argument has undergone a separate internal proof check.
