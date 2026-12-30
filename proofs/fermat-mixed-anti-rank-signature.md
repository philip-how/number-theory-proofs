# Mixed quadratic/prime-conductor anti-signature for actual +1 rank layers

Scope: exact reciprocity identity on actual native companion primes, including their actual multiplicities, for fixed positive seed exponent H and varying odd prime multiplier r. It complements the rational rank-side signature and pure cyclotomic signatures already in this repository. It does NOT exclude an arbitrary native square owner. All nontrivial input beyond elementary local computations is classical r-th Hilbert reciprocity and the Fesenko–Vostokov explicit pairing, in exactly the conventions of [oriented growing-rank residue signatures](fermat-oriented-growing-rank-residue-signatures.md), §§4–6.

## 1. The anti unit and exact reciprocity

Let E=Q(i), or E=Q(s), s²=−2, and F=E(η), η a primitive r-th root of unity, r>3 an odd prime. Both E have class number one and have conductor prime to r. For z=1,...,r−1 choose w_z≡z⁻¹ mod r and define
```
E=Q(i):  u_z = (1−iη^z)/(1+iη^z),             c_E=i.
E=Q(s):  u_z = (1−sη^z−η^{2z})/(1+sη^z−η^{2z}), c_E=2s.
C = product_z u_z^{w_z}.
```
These are global units. Indeed for E=Q(i) the numerator and denominator are 1−ξ with ξ primitive order 4r, hence cyclotomic units since Φ_{4r}(1)=1. For E=Q(s), take ω primitive order 8 with s=ω+ω³; the numerator is (1−ωη^z)(1−ω³η^z), denominator their conjugates on E alone, products of cyclotomic units of order 8r. Their ratio lies in F and is a unit there.

Let g_a fix E and map η→η^a. Modulo r-th powers, g_a C=C^a by reindexing. The involution on E fixing η sends C→C⁻¹. For any split rational prime q of E with q≡1 mod r, q≠r, take one of its Gaussian or sqrt(−2) prime generators π in E, orient a prime P of F above (π), and identify the reduction η_P as an exact r-th root modulo q. Define
```
e_q = sum_z w_z log_{η_P}(u_z(P)^((q−1)/r)) ∈ F_r.
```
Here log means the finite cyclic discrete exponent; all the u_z are units.

Put f=1 if r splits in E, f=2 otherwise; for each r-adic embedding of E define Q(x)=(x^(r^f−1)−1)/r mod r, for r-adic units x. It is additive on multiplication, zero on roots of unity of E. For any one r-adic embedding,
```
                       e_q = −c_E (Q(π)−Q(barπ)).             (1)
```
The right side lies in F_r and is independent of that choice. In the inert case Q is computed in the unramified quadratic residue field, and the bar on π gives its Frobenius-conjugate digit.

Proof. All P over the same prime ideal (π) are g_a P since q splits completely in F, and their r-th power residue symbols (C/g_a P)_r coincide as algebraic µ_r elements: transport under g_a, and use g_a⁻¹C≡C^(a⁻¹) mod powers. Thus (C/(π)O_F)_r=(C/P)_r^(r−1)=η^(−e_q). The global symbol product by Hilbert reciprocity equals the product of local FV symbols (C,π)_r at places over r, with the tame FV convention as in the cited §4 (inverse of the tame power-residue symbol). At places away from rq both elements units, hence the tame symbols trivial, and at q only oriented primes in (π) contribute. F has no real places.

At each place over r, write λ=η−1. The residue field has size r^f and the unramified coefficient field is E at that place, possibly Q_r. Constants u_z at λ=0 are −i in the Gaussian case, −1 in the other; these are r-th powers (roots of unity of order prime to r) and may be removed. The first-order expansion of u_z divided by this constant is 1−izλ+O(λ²) for E=Q(i). In the second case, the log derivative ratio at η=1 is (−s−2)/(−s)−(s−2)/s=4/s=−2s, so its expansion is 1−2szλ+O(λ²). Since sum_z w_z z≡−1 mod r, the class of C is represented by a principal unit with leading coefficient c_E at λ.

The Teichmuller factor of π is an r-th power, so it too may be removed. Its principal part is 1+rA with A≡−Q(π) mod r, because r^f−1≡−1 mod r. The Eisenstein relation Φ_r(1+λ)=0 gives r/λ^(r−1)≡−1 mod λ. Thus the principal unit of π has degree r−1 coefficient Q(π) at λ. The top-filtration FV symbol in the conventions of the cited §§5–6 is η^{Tr(i·a·b)} for units of degrees i and r−i with coefficients a,b, trace from the unramified residue field to F_r. Here i=1, a=c_E, b=Q(π), so the local exponent is Tr(c_E Q(π)). Terms of greater total degree vanish. In the split case the sum over the two r-places gives c_E Q(π)−c_E Q(barπ) in the chosen embedding; in the inert case the single trace is exactly the same expression as c_E is anti-invariant. Comparing −e_q with this total proves (1).

## 2. Actual layer identity

Fix H≥1. Take r>3 prime, r∤2H(2^H+1), and write ε=(−1)^((r−1)/2). Put M=2^H+1 and L=(2^(Hr)+1)/M. For each prime q∣L, let h_q=v_q(L). These q are outside the seed M: odd-prime LTE says v_q(2^(Hr)+1)=v_q(M)+v_q(r) for q∣M, and r∤M. Also r∤L because 2^(Hr)+1≡M mod r. From q∣2^(Hr)+1, q∤M, ord_q(2) divides 2Hr but not 2H (if the order of 2^H divided 2, its odd r-th power equalling −1 would force 2^H=−1), and hence is divisible by r. Thus η_q=2^(−2H) mod q has exact order r. It specifies the eta orientation in (1).

If H is even, A=2^(H/2), X=A^r. Take E=Q(i), λ_0=A+i, λ_r=X+εi. Since A≡−i mod λ_0, A^r≡−εi there, so λ_0∣λ_r. The norm of λ_r/λ_0 equals L, and conjugate ideals are coprime because q odd. All q∣L split in E; orient π_q via i_q=−εX mod q. Then λ_r/λ_0 is a unit times product π_q^{h_q}. Define e_q using u_z at i_q,η_q.

If H is odd, A=2^((H−1)/2), X=2^((Hr−1)/2), E=Q(s), s²=−2. Put λ_0=1−As and λ_r=1−εXs. Since εXs=(As)^r, λ_0∣λ_r. The norm quotient equals L, again actual prime orientations are unique (common divisors of λ_r and conjugate divide 2 and s, impossible at odd q). All q∣L split in E; define s_q=εX⁻¹ mod q, the oriented root, and η_q as above. Again λ_r/λ_0 is a unit times product π_q^{h_q}.

Let χ_E(r) be +1 at split r, −1 at inert r, and put v=(H/2)Q_r(2)∈F_r, with Q_r(2)=(2^(r−1)−1)/r mod r. Define D=0 when χ_E(r)=1, and
```
 D = −2 c_E Q(barλ_0/λ_0)
```
when χ_E(r)=−1, computing Q as in §1 in the unramified quadratic extension. Summing (1) with actual multiplicities gives exactly
```
 sum_{q|L} h_q e_q = D + χ_E(r) K_E Q_r(2),
 K_E = H A/M       if H even,
       4 H A/M     if H odd.                                  (2)
```
Indeed, Q additive and vanishing on global units reduce the sum to −c_E times difference of Q of λ_r/λ_0 and its conjugate. In the even case, X≡A(1+rv) mod r². Also χ_E(r)=ε by the supplementary law for −1. If χ_E=1, λ_r/λ_0≡1+rAv/(A+i), giving Q(λ_r/λ_0)=−Av/(A+i) and the conjugate similarly. So the difference is 2Aiv/M, giving −i(2Aiv/M)=2Av/M. If χ_E=−1, λ_r/λ_0≡(barλ_0/λ_0)(1+rAv/(A−i)); the analogous difference of the final principal parts is −2Aiv/M. The first factor has conjugate its inverse, giving the term D.

In the odd case, X/A=2^{H(r−1)/2}≡(2/r) mod r. Squaring shows X≡(2/r) A(1+rv) mod r². As ε(2/r)=χ_E(r), λ_r≡1−χ_E(r)As(1+rv) mod r². In the split case λ_r/λ_0≡1−rAs v/(1−As), giving Q difference 2As v/M, hence −2s(2As v/M)=8Av/M. For inert r, the corresponding factorization is λ_r/λ_0≡(barλ_0/λ_0)(1+rAs v/(1+As)); Q difference of the last principal parts is −2As v/M, giving the opposite main term and D. This proves (2).

For all split rank primes, (2) is homogeneous exactly when r is base-2 Wieferich (since r∤2HM). For inert ranks, it is homogeneous after subtracting the explicit seed term D regardless of the orientation of the chosen local square root.

## 3. Exact tests and scope

BigInt checks for even H=2 tested actual (r,q)=(13,53),(13,157),(13,1613),(17,137),(17,953),(17,26317),(37,149),(37,593),(41,10169),(41,181549),(73,293),(73,9929), and both sides of (1) agreed. Odd H=1 tests likewise for (17,43691),(41,83),(73,1753),(89,179),(97,971),(97,1553),(97,31817),(113,227),(113,48817). Odd H=1 inert-r tests at (13,2731),(29,59),(37,1777),(53,107) also agreed, computing Q in the unramified quadratic ring modulo r². These are checks, not inputs to the symbol proof.

At any fixed permitted seed H with split rank prime r, (2) gives a nonzero mixed-character aggregate if r is not base-2 Wieferich; at a base-2 Wieferich multiplier it gives zero. In inert cases the explicit seed correction is required. This uses both exact orientation at each actual prime and its actual valuation, not just rational prime residues. In particular, if a single repeated owner has nonzero e_q and r∤h_q, at a permissible split Wieferich rank multiplier some other companion must have nonzero e_q. Conversely this imposes no unconditional nonvanishing at the actual repeated owner; ordinary companions may supply the entire signature. No squarefree infinitude follows.
