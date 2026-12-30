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


## 4. General imaginary quadratic anti signature and two-base native layers

Let E be any fixed imaginary quadratic field of discriminant −D, D>0, and let χ be its primitive quadratic Dirichlet character of conductor D. Write h_E,w_E for its class number and number of roots of unity. Take odd prime r∤D h_E w_E, r>3, F=E(η) with η a primitive r-th root. Choose ξ primitive D-th root and τ=Σ_a χ(a)ξ^a, the quadratic Gauss sum with τ²=−D, thereby fixing the embedding of E. (Only a coprime to D contribute, and all sums/products over a below run through the reduced residue classes.)

With w_z≡z⁻¹ mod r as before, replace the two explicit seed units in §1 by
```
 u_z=∏_{a mod D}(1−ξ^a η^z)^{χ(a)},  C=∏_{z=1}^{r−1}u_z^{w_z}.
```
All factors 1−ξ^aη^z are units in Q(ξ,η): the exact conductor Dr has at least two distinct prime divisors. The product u_z is fixed by the kernel of χ in Gal(Q(ξ,η)/Q(η)), hence belongs to F and is a unit there. The involution on E sends it to its inverse, and g_b fixing E and mapping η→η^b sends C to C^b modulo r-th powers, as before.

At λ=η−1=0, the constant u_0=∏_a(1−ξ^a)^{χ(a)} is a root of unity in E: pairing a with −a (χ is odd) writes it as a product of ratios (1−ξ^a)/(1−ξ^(−a))=−ξ^a, to signs χ(a). Its order divides w_E and is prime to r. Remove the constant, as in §1. The log derivative at η=1, after weighting in z and using Σ_z w_z z≡−1 mod r, gives
```
 c_E = Σ_a χ(a) ξ^a/(1−ξ^a) = Σ_a χ(a)/(1−ξ^a)
     = −(τ/D) Σ_{k=1}^{D−1} kχ(k) = τ L(0,χ) = (2h_E/w_E) τ.
```
The second equality uses Σχ=0. For the next use Σ_{k=1}^{D−1} kξ^{ak}=−D/(1−ξ^a) and the primitive Gauss transform Σ_a χ(a) ξ^{ak}=χ(k)τ (including zero when (k,D)>1). The last two equalities are the classical special-value formula for a nonprincipal primitive Dirichlet character and the imaginary quadratic class number formula, equivalently ζ_E(0)=−h_E/w_E and ζ(0)=−1/2. This also establishes c_E≠0 modulo any place over r in the stated range.

For any rational prime q split in E with q≡1 mod r and q∤Dr, orient an ideal P_q in E and a prime upstairs in F, specify η_q in its residue field as before, and evaluate u_z there. To avoid falsely assuming ξ exists in the residue field F_q, evaluate the unit product above in any extension of F_q containing a primitive D-th root representing the chosen orientation of E; by invariance under the character kernel, the result lies in F_q and is independent of that extension and of the D-th-root choices compatible with the orientation. Equivalently use u_z as an algebraic unit of F, reduced at the specified prime. Define the actual signature e_q by the same discrete exponent formula as §1.

Choose π_q∈O_E with (π_q)=P_q^{h_E}. Hilbert reciprocity exactly as §1 now gives
```
 h_E e_q = −c_E ( Q(π_q)−Q(barπ_q) ),
 e_q = −(2τ/w_E)( Q(π_q)−Q(barπ_q) ) ∈ F_r.             (3)
```
Indeed the tame contribution of the principal ideal (π_q) is the h_E-th power of the same contribution of P_q, and all local unit calculations are unchanged, with c_E as above. Here f=1 or 2 according as r splits or is inert in E, Q(x)=(x^(r^f−1)−1)/r mod r in the chosen embedding. The result is independent of the generator (roots of unity have Q=0), the r-adic embedding and the chosen lift of w_z. The assumption r∤h_E is necessary for this division; nothing about an individual q ideal being principal is assumed. This proves the exact anti signature for an arbitrary fixed imaginary quadratic field.

### Actual two-base layers

Take fixed coprime positive integers a,b, H≥1, with a≠b, and a prime r>3 not dividing abH(a^H+b^H) or the fixed D h_E w_E specified below. Put M=a^H+b^H and L=(a^(Hr)+b^(Hr))/M. For even H, set
```
 E=Q(i), s=i, A=a^(H/2), B=b^(H/2),
 λ_0=A+B s, λ_r=A^r+ε B^r s, ε=(−1)^((r−1)/2).
```
For odd H set
```
 E=Q(√(−ab)), s=√(−ab), A=a^((H+1)/2), B=b^((H−1)/2),
 λ_0=A+B s, λ_r=a^((Hr+1)/2)+ε b^((Hr−1)/2)s.
```
Here s may have a rational square factor relative to the field generator; use the fundamental discriminant D, not the possibly imprimitive discriminant of s, in the character construction. In the even case λ_0 divides λ_r by the odd-degree factorization x^r+y^r. In the odd case a^((r−1)/2)λ_r=A^r+(Bs)^r, so λ_0 divides this scaled element. At primes over a, β=Bs has valuation v(s)=v(a)/2 since b coprime to a, which is strictly less than v(A) and v(a^((Hr+1)/2)); its corresponding coefficient in λ_r is also a unit times s. Thus λ_0,λ_r have equal valuations there, and the quotient α=λ_r/λ_0 is integral everywhere. In both cases its norm is L (the odd case uses Nλ_0=a M). Here and below valuations on E are the normalized ideal valuations.

All q∣L are odd, prime to abMr. Indeed the odd multiplier r gives L odd when a,b odd, otherwise M and numerator are odd. Coprimality of a,b gives q∤ab. LTE gives q∤M since r∤M, and Fermat modulo r gives r∤L. The order of a/b modulo q divides 2Hr, not 2H (otherwise its H-th power would be −1 as the r-th power is −1), and hence r divides the order. Set
```
 η_q=(a/b)^(−2H) mod q.
```
This is an exact r-th root. Every q∣L splits in E by the norm representation, since q∤2ab and the oriented s-root is determined by λ_r=0 mod P_q. The ideals of λ_r and barλ_r share no prime over these q (their sum/difference are supported only at ab and 2). Thus α has exactly the actual oriented valuations h_q=v_q(L). Taking π_q generating P_q^{h_E} gives
```
 α^{h_E} = (unit) ∏_{q|L} π_q^{h_q}.
```
Orient the unit u_z in F_q at these primes and the given η_q, then apply (3) and sum. The factors h_E cancel:
```
 Σ_{q|L} h_q e_q = −c_E [Q(α)−Q(barα)].                   (4)
```
This is analogous to §2 without any class-number-one restriction.

For the explicit split/inert evaluation let χ_E(r) be the quadratic character, f as before, and define
```
 u=(H/2) Q_r(a),     v=(H/2) Q_r(b),
 correction R_E = 0 if r splits,
                  −2c_E Q(barλ_0/λ_0) if r is inert.
```
Here Q_r of a rational integer means (a^(r−1)−1)/r mod r. In the even case λ_r≡A(1+ru)+χ_E(r)Bs(1+rv) mod r². In the odd case this formula has the additional rational sign factor (a/r), which is a root of unity and has Q=0: squaring a^{H(r−1)/2}, b^{H(r−1)/2} gives the respective principal digits u,v, while ε(b/r)/(a/r)=χ_E(r)=(-ab/r). In the even case χ_E(r)=ε. Thus in either case, after removing the harmless sign, the constant term is λ_0 if r splits, barλ_0 if inert. Factoring α into its constant ratio and its first principal part gives the explicit form of (4):
```
 Σ_{q|L} h_q e_q = R_E + χ_E(r) K_E [Q_r(a)−Q_r(b)],
 K_E = −H A B s c_E / Nλ_0.                             (5)
```
To check the sign, the difference of Q of those principal parts is
```
 −[(Au+χ_E Bs v)/(A+χ_E Bs) − (Au−χ_E Bs v)/(A−χ_E Bs)]
     = 2χ_E A B s (u−v)/Nλ_0.
```
The constant ratio contributes R_E when χ_E(r)=−1 and zero otherwise. The scalar K_E is rational and nonzero since s and c_E are both nonzero anti elements of E. It is an r-unit in the stated range: denominators arise only from w_E, D and aM, numerator only from H, a,b,D,h_E. In particular for split r the mixed aggregate is zero exactly when a,b have the same rank-side Fermat quotient, equivalently (a/b)^(r−1)≡1 mod r². For inert r the corrected aggregate has the same equivalence. Taking a=2,b=1 recovers (2), including the odd-seed normalization (A in §4 is 2 times the odd A in §2).

This is an exact weighted restriction on actual native factors of fixed two-base prime-rank layers, not a generic square-owner exclusion. It uses varying shifts b^(Hr) when b>1 and makes no squarefree-infinitude claim for a fixed positive shift.
