# Density-one exclusion of tame-trivial rank-side anti profiles through the critical quadratic height

December 30, 2026. This is a complementary result to [rank-side anti-ray aggregate orders](fermat-rank-side-antiray-aggregate-order.md) and to the earlier own-owner tame-source quadratic sieve. Here the modulus is the external prime rank r, not the selected owner p. In particular, it excludes a fixed low rank-side anti tame class among *ordinary as well as repeated* primes satisfying the native rank congruence. The only nonelementary sieve input is the Duke–Friedlander–Iwaniec/Tóth quadratic root equidistribution theorem. No fixed-shift squarefree infinitude follows.

## 1. Statement and reduction to coordinate profiles

Fix E=Q(i) or Q(s), s²=−2, and any constant C>0. Outside a set of prime r of relative natural density zero, the following is impossible: r splits in E, p≠r is an odd rational prime splitting in E with p≡1 modr and p≤C r², and an oriented ideal generator π of norm p has
```
          (π/barπ)^2 ≡ μ mod r at a split embedding,
       μ∈W_E={u/bar u:u∈O_E^×}.
```
The condition is independent of the orientation (inversion) and generator. Here W_E={±1} in the Gaussian case, {1} in Q(s). These are the exact conditions that the tame component k_0 in the cited rank-side anti-ray aggregate order theorem equal 1 for a selected single actual square owner. The theorem below is stronger in scope: it does not require p to be a factor of a particular row, to be Wieferich, or to have an exact-depth-two contact. It only uses the rank-compatible congruence p≡1 mod r.

Write π=a+bi or a+bs, a,b∈Z. Since p is an odd prime, both coordinates are nonzero; in the Gaussian case a±b is nonzero as well. Because r splits, the roots of x²=±1 in the first local residue field give precisely ±1,±i. The tame-trivial assumption in the Gaussian field implies r divides a, b, a−b or a+b, by the same elementary ratio calculation as in the cited proof. In the second field it gives only r|a or r|b.

The norm condition is a²+b²=p or a²+2b²=p, and each coordinate is O_C(r). All integer multipliers m,n appearing below are therefore bounded in absolute value by constants depending only on C.

* Linear cases: Gaussian r|a or r|b. Then the other coordinate is ≡±1 mod r, so (after interchanging two Gaussian coordinates) p=(m r±1)²+(n r)², n≠0. For Q(s), r|b gives p=(m r±1)²+2(n r)², n≠0.
* Gaussian diagonal case: r|a±b. Thus b=δ a+m r with δ=±1, m≠0 (zero would give p=2a²), and 2a²≡1 mod r. The prime is
```
          p=2a²+2δ m r a+m²r².                            (1)
```
* Remaining Q(s) case: r|a gives a=m r, m≠0, 2b²≡1 mod r and
```
          p=2b²+m²r².                                    (2)
```

It suffices to exclude every fixed finite multiplier choice in these three cases.

## 2. Linear polynomial cases by a fixed-modulus sieve

For m,n fixed, each quadratic F(T)=(mT±1)²+D_0 n² T², D_0=1 or2, is irreducible over Q, with nonzero discriminant −4D_0 n², since n≠0. For every sufficiently large prime ℓ split in Q(√−D_0), away from the leading coefficient and n, F(T) has exactly two distinct roots mod ℓ, both nonzero because F(0)=1. The sum of reciprocals of such ℓ diverges by the prime number theorem in the fixed split progression(s).

Take any finite set of these ℓ, product M. For primes r larger than all chosen ℓ, p=F(r) is larger than those ℓ as well, except at finitely many r. Primality of p rules out the two root classes of r at every ℓ. Among reduced residue classes modulo M the surviving fraction is ∏_{ℓ|M}(1−2/(ℓ−1)). By the prime number theorem in the fixed progression classes modulo M, the upper density of such primes r is at most this product. Let the fixed set grow; the product tends to zero. Thus for each finite multiplier choice the set of primes r with both r,p prime has density zero. No uniform Selberg estimate is needed.

## 3. Quadratic-root cases: equidistribution in relative, not absolute, residue classes

For (1), fix δ,m≠0. Write u=a. For (2), fix m≠0 and write u=b. In either case |u|≤C' r with C' depending only on C, 2u²≡1 modr, and p=r² G(u/r), with
```
 G(Y)=2Y²+2δ m Y+m²          in (1),
 G(Y)=2Y²+m²                in (2).
```
The respective discriminants are −4m² and −8m². For each sufficiently large odd prime ℓ∤m split in Q(i) or Q(s) respectively, G has exactly two roots modulo ℓ. Again the reciprocals of these ℓ have divergent sum. Fix any finite set of such primes, product M. For r∤M, define the **relative residue** κ=(u/r) mod M, where division means multiplication by the inverse of r mod M. If p is prime, p>ℓ for ℓ|M and r>ℓ, so G(κ) is nonzero modulo every ℓ. There remain exactly
```
              K(M)=M∏_(ℓ|M)(1−2/ℓ)
```
permitted relative residues κ modulo M.

For each κ represented in {0,...,M−1}, use the exact integer change u=κ r+M v. The original constraint is equivalent to
```
           2 M² v²≡1 modr,
           v/r ∈ [(-C'−κ)/M,(C'−κ)/M].
```
This is the crucial point: no equidistribution in arithmetic progressions of the prime r is being assumed. The congruence polynomial 2M²Y²−1 is a fixed irreducible quadratic, independent of κ and r, and the interval for v/r has length exactly 2C'/M. We use the standard equidistribution theorem for roots of an irreducible quadratic modulo varying primes, in the normalization by π(X); see Duke–Friedlander–Iwaniec, [*Equidistribution of roots of a quadratic congruence to prime moduli*](https://annals.math.princeton.edu/1995/141-2/p08), Ann. of Math. 141 (1995), 423–441, and Tóth's extension to positive discriminants, [*Roots of quadratic congruences*](https://doi.org/10.1155/S1073792800000404), IMRN 2000, 719–739. The arbitrary irreducible quadratic statement and normalization appear explicitly in Iwaniec's [2001 IAS lecture notes, p. 21](https://www.ias.edu/sites/default/files/video/ams/2001/Automorphic%20Forms/AutomorphicForms-Spectral_Theory_of_Automorphic_Forms_and_Analytic_Number_Theory-Iwaniec.pdf). It gives, for each fixed interval in [0,1], asymptotic π(X) times its length for the count of actual roots v_0 in [0,r) at primes r≤X. The normalization also follows from the average root count one for an irreducible quadratic by primes in its split classes. An arbitrary bounded real interval can be decomposed into finitely many integer-translated subintervals, because all lifts v of a residue class are v_0 + j r. Boundary points have zero limiting mass by equidistribution.

Thus for each fixed M,κ, the number of pairs (r,v) satisfying both conditions above is
```
             (2C'/M+o_{C',M,κ}(1)) π(X).
```
This upper bounds the number of candidate prime ranks r in the relative class κ for our original prime candidate p (even without requiring p prime further). There are K(M) allowed κ. Summing over this **fixed finite** set and taking X→∞ gives upper density at most
```
                  2C' ∏_(ℓ|M)(1−2/ℓ).
```
Let the chosen prime set grow after the density limit. The product tends to zero. This proves the density-zero claim for each fixed m,δ. The finite union over all bounded multiplier choices and the linear cases proves §1.

## 4. Consequences and scope

For a fixed C, on density-one split prime ranks r, no genuine p≤C r² with p≡1 modr has the tame-trivial selected square-owner anti class. Applied to the cited actual-native-layer theorem, if such a low-height p is an actual isolated square owner, equation (2) there says the actual ordinary-companion aggregate is already nontrivial in the *tame* rank-side quotient A_1. This needs no condition that r is itself Wieferich. By the cyclic quotient it forces some actual ordinary companion with a nontrivial tame rank-side anti component, even if all their rational cyclotomic norm classes vanish. A high order or a wild component is not asserted here.

A diagonal choice of a diverging cutoff C(r)→∞ is possible without an explicit rate. For each integer C take the density-zero exceptional set just proved, choose increasing thresholds after which its upper relative density is at most 1/C², and use successive windows with summably small tails (or fix a growing cutoff schedule by the usual density-one diagonalization). Equivalently there is a density-one set of split ranks on which the least p with the forbidden profile divided by r² tends to infinity, where absence is interpreted as +∞. To see the diagonalization cleanly, choose thresholds T_C increasing so that for all X≥T_C the count of exceptions for fixed C up to X is ≤π(X)/C, then define C(r)=max{C:T_C≤r}. For X in [T_C,T_(C+1)), every r≤X with the profile below C(r)r² lies in the fixed C exceptional set (since the cutoffs are nondecreasing), and hence their count ≤π(X)/C. Finite initial ranks are harmless. No uniform quantitative Tóth estimate or explicit growth rate is used.

The theorem is a density-one restriction among **all split ranks**, not among the unknown set of Wieferich rank primes. It imposes a tame component on actual companions but no second repeated owner, and establishes no fixed-shift squarefree-infinitude theorem. 
