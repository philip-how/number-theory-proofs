# Native mixed-base color census: ABC linear critical target floor

*AI-assisted research note, 1 January 2027; checked by a separate AI pass.* Combines the previous actual fixed-target mixed-base cross-color determinant census for positive principal-unit lift with the named verified explicit ABC weighted native target-depth census. This new argument handles the complementary zero-lift native branch, using exact linear color phases rather than assuming determinant separation. It does not claim any prescribed base is free of isolated owners.

## 1. Actual fixed-target labels

Fix multiplicatively independent integers A,C with |A|>1, C>1. Let r be an odd prime in [X,2X]; take rectangular colors B=A^u C^v with 1≤u≤U<X and 0≤v≤V, V≥1. At any actual odd p∤2AC with p^h|B^r−C and private quotient Q_{B,p}=ord_{F_p^*/<C>}(B)=r, put f=ord_p(C). As in the lifted cross-color census, Q_{A,p}=r d with d|u≤U, so p intrinsically determines a unique prime row r in [X,2X]. Also ord_p(B)=r f and hence p>r f≥X.

Consider the complementary no-lift case h≥2 and ord_{p^h}(C)=f, i.e. s_C(p)=v_p(C^(p−1)−1)≥h. This includes all common-W depth-two contacts. Actual equality and r<p give the same native plateau for B through h. For an inventory restricted by shared native depth≥D≥2 (D possibly growing), candidates therefore have s_C(p)≥D.

Since A^(r d) belongs to <C> modulo p, write A^(r d)≡C^j mod p with j modulo f. Every actual color u=d u0 satisfies the necessary linear congruence
     j u0+r v≡1 mod f,   1≤u0≤U/d, 0≤v≤V.              (1)
Only a necessary tame phase is used: at zero lift, its sufficiency for a particular choice is unnecessary, and we never introduce artificial actual owners.

If r∤f, then r is a unit modulo f and each u0 determines at most one residue class of v, giving at most O(U(1+V/f)) labels for this p at its intrinsic row.
If r|f, then (1) modulo r forces j u0≡1. Either no solution exists or there is at most one u0<r (as U<X≤r). For that u0 the residual v has period f/r, giving at most O(1+V r/f) labels.

## 2. Native height-weighted budget

The independently peer-GREEN explicit ABC consequence (named verified rational ABC theorem; see [native target-depth census](private-common-native-target-depth-explicit-abc-critical-floor.md)) gives
   Σ_{p:ord_p(C)=f} (s_C(p)−1) log p ≪_C f/loglog(3f).
Thus for any fixed f, candidates at s_C≥D and log p≥Z≥log X number at most
   O_C(f/[(D−1) Z loglog(3f)]).                          (2)
Each p belongs to only one r regardless of labels or actual native depths. No sparsity assumption on W primes is needed.

For the r∤f branch, multiply (2) by O(U(1+V/f)) and sum f≤F, using the elementary sums
  Σ_{f≤F} f/loglog(3f)≪F²/loglog(3F),
  Σ_{f≤F}1/loglog(3f)≪F/loglog(3F)
(the small f≤sqrt F can be absorbed). The number of actual triples (r,u,v) with an owner in this branch is at most
  O_C(U(F²+V F)/[(D−1) Z loglog(3F)]).                   (3)

For the r|f branch f≥X, so loglog(3f)≥c loglog X. Sum over all primes r∈[X,2X] and f=r m≤F, allowing multiple source possibilities in the upper bound. For each f and r, the budget (2) applies to all p with that f, so the overcount is harmless. Multiply by O(1+V r/f), obtaining
  ≪_C 1/[(D−1) Z loglog X] Σ_{r∼X prime} Σ_{m≤F/r}(r m+V r).
The branch is empty when F<X. Otherwise the inner sum is O(F²/r+V F) (for m≤F/r≥1). By prime number theorem upper bounds Σ_{r∼X}1/r≪1/log X and #{r∼X}≪X/log X, this is at most
  O_C((F²+V X F)/[(D−1) Z log X loglog X]).              (4)
This does not need F<X², because overcounting multiple source r possibilities is allowed; F<X² would make the source factor unique among f's large divisors as well.

Divide (3)–(4) by the rectangular prime-label count ≍ UV X/log X (V≥1). The relative fraction of labels admitting any actual zero-lift private owner of shared native depth≥D, target f≤F, and log p≥Z is
  O_C(
    log X/( (D−1) X Z loglog(3F)) * (F²/V+F)
    + 1/((D−1) U Z loglog X) * (F²/(V X)+F)
  ).                                                     (5)
The second term is omitted when F<X.

## 3. Concrete native and all-branch linear floors

Take U=floor(X/2), V≥F and Z=log X. For F polynomial in X with F≥X^κ (κ>0 fixed), loglog(3F) comparable to loglog X. Then (5) is
  O_C(F/[(D−1) X loglog X]),
because the second term has an extra 1/log X. Thus on relative-density-one prime-color labels no actual zero-lift private owner of shared native depth≥D has
  f≤F=o((D−1) X loglog X).                                (6)
For D=2 this is a near-linear target-order screen, improving the generic private critical sqrt X scale in this rectangular mixed-base family. Smaller F may always be enlarged to a convenient polynomial scale if desired. This is genuine original square-owner counting across actual fixed-target mixed bases, not a random-phase distribution hypothesis.

The [positive-lift determinant census](private-mixed-base-lifted-order-determinant-census.md) (all depths with a positive principal unit exponent, in particular every ordinary depth-two private owner) bounds the relative fraction there by
  O_C(F²/(U V X)+log(2F)/X).
For U=floor(X/2), V≥F, and F=o(X loglog X), this is O(F/X²+log(2F)/X)=o(1). Combining both statuses at depth two, under the named verified explicit ABC theorem, relative-density-one labels have no actual private squareowner with f≤o(X loglog X), for the fixed target C and this rectangle of mixed bases. Odd u alone may be retained to preserve positive shifts when A<0; there are still ≍UV X/log X actual labels.

The native bound and its depth weight apply whether or not the original body of the color menu is ordinary. They do not assert that an individual prescribed color is good. They do not cover higher target orders, nonprivate owners, or establish fixed-shift squarefree infinitude. For A=-2,C=3 and odd u, actual values are (2^u3^v)^r+3, with p=3 excluded; the color's fixed base is not always 2. The explicit ABC input is essential for the loglog factor, and the zero-lift phase count is elementary once that weighted budget is available.
