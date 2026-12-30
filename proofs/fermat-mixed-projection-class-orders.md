# The mixed projection field of an actual dyadic square divisor

AI-assisted partial theorem, 30 December 2026. Uses the same named, externally kernel-checked rational and fixed Gaussian ABC statements as the preceding [projection-class-order theorem](actual-square-owner-projection-class-orders.md); these deductions are not independently Lean-formalized. This is a target-free structure theorem for an actual square divisor, not an exclusion of arbitrary individual owners.

Let F=2^n, x>1 be a nontrivial square divisor of F+1, and y=(F+1)/x. Define

L_+=y+x, L_-=y−x, Δ_+=L_+²−4=D_+ w_+², Δ_-=L_-²+4=D_- w_-²,
λ±=(L±+√Δ±)/2, K±=Q(√D±), t=v₂(x²−1),
m=n−2t, k=n−2, g=gcd(k,t−1), H=k/g, N=mH.

Then eventually all these definitions give positive m,k. The cited theorem §§1–2 and narrow-class-order remark imply log x=o(n), both D±=F^(2−o(1)), the displayed λ± fundamental, norms +1 and −1 respectively, K+≠K−, and 2 split in both, with ordinary dyadic class orders m and k, narrow orders 2m and k. Since x is an odd square, t≥4 (and t=o(n)). The uniformity is the same as that theorem, obtained from its rational and Gaussian ABC deductions.

Put L=K+K−, a real biquadratic field, and K0=Q(√D0), D0=D+D−/gcd(D+,D−)² its third quadratic field.

**Theorem.** Each prime A of L above 2 has ordinary ideal-class order O satisfying

lcm(m,k)=mk/gcd(k,2(t−1)) | O | N=mk/gcd(k,t−1).

The two bounds differ by at most a factor of two; they coincide unless H is even. In particular the odd part is exact. Its narrow class order O⁺ satisfies

lcm(2m,k) | O⁺ | N if H even,
O⁺=2N if H odd.

Always O|O⁺|2O. If H≡2 (mod 4), then O⁺=N: writing v₂(k)=a and v₂(t−1)=b, this condition means a=b+1; since m=k−2(t−1), v₂(m)>a, so lcm(2m,k)=N. If n≡0 (mod 4), the theorem therefore determines the narrow order in all cases, and determines the ordinary order whenever t is odd. In general when H is even, the ordinary binary ambiguity is governed by the capitulation criterion in Section 5; the genus equality there is not asserted to hold or fail uniformly.

Moreover D0=F^(4−o(1)); 2 splits in K0, and its dyadic class order d0 divides m. If ε0>1 denotes the fundamental positive unit of K0,

log ε0 ≥ (3−o(1))n log 2,
and if d0<m, log ε0 ≥ (7/2−o(1))n log 2.

## 1. Exact resultant and dyadic depths

Label the four embeddings into Q₂ by A C, A D, B C, B D, where λ+ differs from x to depth n−t at A, while at B it differs from x⁻¹ to depth n−t. Similarly λ− differs from −x to depth n−1 at C, and from x⁻¹ to depth n−1 at D. These follow from the cited trace-norm calculation for λ+−x and λ−+x, and the respective conjugate-unit identities λ+'=λ+⁻¹, λ−'=−λ−⁻¹. The large-depth components are unique since t=o(n).

Let δ=λ+−λ−. Its signed rational field norm is exactly −4F: the resultant of its two unit polynomials T²−L+T+1 and T²−L−T−1 is the K+ norm of 2xλ+−2, which equals 4(x²−xL++1)=4(1−xy). As v₂(x+x⁻¹)=1 and v₂(x−x⁻¹)=t, the depths of δ at AC, BC, AD are 1, 1, t respectively (the approximation errors exceed t). The remaining depth at BD is n−t by the norm, and no odd prime ideal divides δ.

In what follows denote the four prime ideals AC, AD, BC, BD by A,B,C,D and write S=AB, U=AC. This last uppercase notation refers to ideal products rather than the preceding dyadic embeddings. Then S and U are extensions of the respective large-depth dyadic primes in K+,K−. Their exact displayed generators are

S^m=(α+), α+=(λ+−x)/2^t,
U^k=(α−), α−=(λ−+x)/2.

The resultant calculation gives (δ/2)=B^(t−1)D^(n−t−1). If j=n−t−1, then t−1+m=j, so multiplying by S^m and dividing by (2)^j=(ABCD)^j yields the exact fractional ideal identity

A^m U^(−j)=(γ), γ=δ(λ+−x)/2^n.

Consequently m[A]=j[U] in the ordinary class group. Since k[U]=0 and gcd(j,k)=g, it follows that A^N=(γ^H α−^(jH/k)); the exponent jH/k is an integer. Norming the prime ideal A from L to K± gives the corresponding dyadic prime in each quadratic field (2 splits completely), proving the ordinary divisibility lower bound. The quotient gcd(k,2(t−1))/g is 1 or 2 and is 2 exactly if H is even. All four ideals are Galois conjugate and have equal orders.

## 2. Signature and narrow-order bounds

At the four real places take the labels AC/AD/BC/BD according to the large versus conjugate roots. The element δ is positive, positive, negative, positive in that order: λ+>λ−>0 from L+>L− by 2x and λ±=L±+O(1/L±), and the small roots λ+' positive, λ−' negative. The signs of λ+−x are positive, positive, negative, negative for sufficiently large F (λ+≫x, λ+'<1), and α− is totally positive because λ−'∈(−1,0). Therefore the generator γ of the displayed ideal relation is negative at BD only. The generator of A^N is totally positive if H even, and has odd signature parity if H odd. Any unit of L has positive absolute rational norm, since a negative-norm unit would norm to a unit of K+ with negative norm to Q, contradicting its fundamental norm +1. Thus an odd-signature-parity generator cannot be made totally positive by a unit. Also the narrow norm maps to K± preserve total positivity and give divisibility by lcm(2m,k). These give the narrow statements, including when H odd, for which lcm(2m,k)=2N. For H≡2 mod4 the stated valuation comparison proves exact narrow order without assuming noncapitulation. In the remaining H even case the interval given above is all that is asserted.

## 3. Third discriminant and regulator

Since Δ+−Δ−=4xy−8=4(F−1), every odd common divisor divides F−1, and in its residue ring xy=2. Multiplying Δ+ by x² and reducing gives (2+x²)²−4x²=x⁴+4. This shows gcd(Δ+,Δ−)_odd divides x⁴+4 as an integer, even if x is not invertible there (the polynomial multiplication is integral). The common 2-power is at most 4: y−x has depth t because xy=F+1 and n>t, so (y−x)²+4 has valuation exactly 2. Hence gcd(D+,D−)≤4(x⁴+4)=F^o(1). As D±=F^(2−o(1)), D0=F^(4−o(1)).

The norm of δ to K0 pairs AC with BD and AD with BC (simultaneously conjugating λ+ and λ−), with depths n−t+1 and t+1. On stripping the rational factor 2^(t+1), it gives a principal ideal of one split dyadic prime of K0 to power m. Algebraically, writing S0=y²−x²,

Δ+Δ−=S0²+16F,
β=(S0+√(Δ+Δ−))/2,

we have N_{K0/Q}β=−4F and N_{L/K0}δ=−β' for the corresponding square-root orientation. The class order d0 divides m. A generator of the ideal at exponent d0 has absolute norm 2^d0 and is not rational. Multiplication by a power of fundamental ε0 balances its two real absolute values to at most √(2^d0 ε0) (choose the logarithmic representative of the ratio within half a fundamental period). Their conjugate difference has size at least √D0 for a nonrational quadratic integer; thus D0≤4·2^d0 ε0. Taking logarithms, using d0≤m≤n, proves the regulator bound; if d0 is proper then d0≤m/2≤n/2.

The third field construction uses the mixed norm, not a variable-field ABC input. The preceding two projection theorem supplies all ABC estimates. No upper bound on ε0 and no contradiction with an isolated square owner follow. The subgroup generated by dyadic primes can accommodate these class orders. In particular this argument does not prove squarefree recurrence for any fixed shift.

## 4. Even-row genus extension and a class-group quotient

Use the mixed projection draft definitions and predecessor plus-field genus remark. Assume n even. Then both K± have an explicit nontrivial real quadratic extension unramified at every finite prime and split above 2, and together with L=K+K− these give a biquadratic such extension of L. Thus the subgroup generated by the four dyadic classes in Cl(L) has index divisible by four. This is structural, not an owner exclusion.

Indeed α−=(λ−+x)/2 is totally positive and has positive norm 2^k=2^(n−2). Its ideal in K− is exactly the kth power of the oriented dyadic prime. Since k even and that class has exact order k, α− is not a square in K−: otherwise its square-root ideal would be principal at exponent k/2. At an odd finite place its valuation is zero (in particular even), so adjoining its square root is unramified there. At the small-depth dyadic place, λ− differs from x⁻¹ to depth n−1, hence α−≡(x+x⁻¹)/2 mod8 for large n. Since x is an odd square, v₂(x−1)≥3 and (x+x⁻¹)/2=1+(x−1)²/(2x)≡1 mod8, so this local unit is a square in Q₂. The other dyadic value of α− is also a local square since their product 2^(n−2) is a rational square. Total positivity ensures real places split. This proves the assertions for E−=K−(√α−). The cited predecessor genus-field remark gives the analogous E+=K+(√λ+) for square x.

Both extensions are biquadratic over Q. For E+ the other two quadratic subfields have radicands L_+±2. In E−, use (√α−±√α−')²=Tr α−±2√Nα−, i.e. the two positive integers L_+/2±2^(n/2). The square roots are in E− since √α−'=2^(k/2)/√α−. Neither integer can be square, because √α− could then be written as the sum/difference of a rational and an element of K− from their product Δ−/4, contradicting its nonsquareness. Equivalently E− is generated by these two roots, whose product is √Δ−/2.

Let d_± be the squarefree kernels of L_+±2, and e_± those of L_+/2±2^(n/2). The first pair has product kernel D+, second pair product kernel D−, by their exact products Δ+ and Δ−/4. Each positive radicand is ≤O(F), and D±=F^(2−o(1)); consequently each of the four kernels is ≥F^(1−o(1)). Within each pair, the odd gcd is 1 since the original radicands differ by 4 and 2^(n/2+1), respectively. Thus every odd prime in a member of the first pair is in D+, and likewise for the second pair, so every cross odd gcd divides gcd(D+,D−)≤F^o(1) by the mixed projection theorem. Each kernel exceeds the product of its gcds with the other three, even including a factor 2 for its possible common dyadic support. Therefore each has an odd prime absent from the other three. All four square classes are independent over Q, and E+E− has degree 16. It contains L of degree 4, so its degree over L is 4 and its Galois group over L is C₂×C₂.

Both E±/K± are everywhere unramified with split places above 2; base change to L preserves these properties and the compositum preserves them. Therefore E+E−/L is an everywhere unramified real degree-4 abelian extension, split at every prime above 2. By ordinary Hilbert class field Artin reciprocity it yields a surjection Cl(L)→C₂×C₂ killing all four dyadic classes. This proves the asserted index multiple of four. In particular it strengthens the simultaneous projection genus obstruction to the mixed field in the actual even square-divisor setting, without implying a contradiction or settling the squarefree recurrence question.


## 5. Exact binary criterion for the mixed class order

Use preceding mixed projection theorem and even-row genus addendum. For even n, let N=m k/gcd(k,t−1), and retain K±, K0, L, λ± and fundamental positive ε0 of K0. In the possible ordinary binary gap (H=k/gcd(k,t−1) even), the upper bound N is attained if the fundamental ε0 has norm −1. No occurrence of that sign is asserted. More generally, if ε0 has norm +1, the only obstruction to the same exact order is an explicitly specified equality of genus squareclasses in L.

Let α−=(λ−+x)/2 ∈K−, and U its oriented dyadic prime extended to L. Its ordinary order in K− is k even; in L the order of U is k or k/2, since norm back multiplies the class by two. It is k/2 exactly if the class at exponent k/2 capitulates, equivalently if α− is a unit times a square in L. Indeed the square of U^(k/2) is (α−); if U^(k/2)=(z) then α−/z² is a unit. Conversely such an identity implies equality of integral ideal square roots. Since α− is totally positive in L, the unit in the equivalence is totally positive.

From the even-genus addendum, α− has a rational squareclass in L, is not a square, and its class is independent of λ+ (their generated extensions of L form C₂×C₂). Therefore to determine this capitulation it suffices to identify the rational squareclasses represented by totally positive units of L.

**Unit lemma.** If ε0 has norm −1, the group of such squareclasses is generated by λ+. If ε0 has norm +1, it is generated by λ+ and ε0. Here classes are in L×/L×², and “rational” means a class represented by some nonzero rational number; a generator that is a square in L is trivial. The ε0 class in the second case is rational: for norm +1, (ε0+1)²/ε0=Tr ε0+2; likewise λ+ is rational in squareclass. Positivity of λ+ and norm-one ε0 implies they are permitted generators.

Proof: denote the two conjugations of L fixing K− and K+ by s and t, respectively; both conjugate K0, while st fixes K0. Every unit of L has rational norm +1 because K+ has no unit of norm −1. Thus any totally positive unit u satisfies

u²=N_{L/K+}(u) N_{L/K−}(u) N_{L/K0}(u),

and each relative norm is totally positive in that field. In particular the first two are λ+^a, λ−^(2b) for integers a,b. If ε0 has norm −1 the third is ε0^(2c). Since λ+ is nonsquare in L by the even-genus addendum, a is even. Consequently u=±λ+^(a/2) λ−^b ε0^c. The two norm-negative units have independent real sign patterns (conjugations of their distinct fields), so total positivity forces b,c even and sign plus. This proves the first assertion.

If ε0 has norm +1, write the third relative norm as ε0^c. Assume u has rational squareclass, so all ratios τ(u)/u are squares in L. Under t, the ratio is positive at the identity embedding and its square equals λ−^(−4b) ε0^(−2c); hence t(u)/u=λ−^(−2b) ε0^(−c). This implies ε0^c square in L. From u² identity we then get λ+^a square, so a even. If ε0 not square in L then c is even; taking square roots of u² gives u=±λ+^(a/2) λ−^b ε0^(c/2) and positivity requires b even, sign plus. This completes that case.

If ε0 is square in L, take w=√ε0 positive at identity. It is not in K0 since ε0 is fundamental there, hence st(w)=−w, while s(w),t(w) are opposite signed 1/w. Then u=±λ+^(a/2) λ−^b w^c. Sign plus at identity. If c even the same result holds. If c odd, positivity at st forces b odd; positivity at s forces s(w)=1/w, so t(w)=−1/w. The positive square roots at identity of the ratios s(u)/u and t(u)/u are C_s=λ+^(−a/2)w^(−c) and C_t=λ−^(−b)w^(−c), respectively. Their compatibility fails: s(C_t)C_s=λ+^(−a/2)λ−^(−b), whereas t(C_s)C_t is its negative. Changing the signs of C_s,C_t leaves the incompatibility. A rational squareclass u=qz², q∈Q×, z∈L×, would provide compatible ratios s(z)/z, t(z)/z as the two square roots, because s and t commute. Thus c odd is impossible in the rational-squareclass case. This proves the unit lemma.

Consequently the order of U is exactly k if ε0 has norm −1, and also if ε0 has norm +1 but [α−] is neither [ε0] nor [λ+ ε0] in L×/L×². In the remaining genus equality case the order of U is precisely k/2 by the unit equivalence above. In the exact-k case the principal relation m[A]=j[U], j=n−t−1, gives ord(m[A])=H, while m divides ord([A]) by norm to K+. Thus ord([A])=mH=N, settling the binary gap. If U has order k/2 and H even, then ord(m[A])=H/2: writing k=gH and j=gJ with gcd(H,J)=1, even H gives (k/2)/gcd(k/2,j)=H/2. Again m divides ord([A]) so its order is N/2. This equality criterion gives an exact dichotomy, although not a uniform decision of the genus equality. No claim of norm−1 occurrence, no fixed-shift owner exclusion.


## 6. Exact narrow order in the residual binary sector

Continue with the ordinary binary criterion in Section 5. Assume H even and ordinary class order N/2, equivalently the genus equality case: ε0 norm +1 and [ε0]=[α− λ+^i] in L×/L×² for unique i∈{0,1}. Put
dα=Tr α−+2√Nα−, d+=L_++2, dε=Tr ε0+2,
and let D be the rational squareclass of dα dε d+^i. Since this product is a square in L, D is one of the four rational squareclasses {1,D+,D−,D0}. Then the narrow class order is N/2 exactly if H≡0 mod4 and D∈{1,D−}; otherwise it equals N.

Proof. Under the genus equality, λ+ and ε0 are independent squareclasses in L because α− and λ+ were proven independent. For an arbitrary unit v of L, not assumed totally positive, the relative norm identity yields v²=±λ+^a λ−^b ε0^c. Since λ+ and ε0 entirely positive, while λ− has both signs, positivity of v² at every real embedding forces b even and the constant sign plus. Independence forces a,c even, and taking a square root gives v=± λ+^(a/2) λ−^(b/2) ε0^(c/2). Thus the unit signature group is exactly that generated by −1 and λ−.

Write α−=(α−+√Nα−)²/dα, λ+=(λ++1)²/d+, ε0=(ε0+1)²/dε. All three square-root numerators are positive at all real embeddings, as these elements and norms are positive. Thus
η=((α−+√Nα−)/((ε0+1)(λ++1)^i)) · √(dε d+^i/dα)
is an element of L, has square α−/(ε0λ+^i), and generates U^(k/2) by equality of ideal square roots. Its signature up to an overall sign is exactly that of the rational square root in L, i.e. the signature associated to D. For D=1 every sign is alike; for a nontrivial quadratic subfield, the root changes sign at the two conjugate real embeddings. It matches the signature of some unit exactly when D=1 or D−; in all cases signature parity is even.

From the exact ideal relation A^m U^(−j)=(γ) with γ having odd signature parity, raise to H/2 and use U^(k/2)=(η). This gives A^(N/2)=(γ^(H/2)η^J), J=j/g odd since H even and gcd(j/g,H)=1. If H/2 is odd, signature parity is odd, and no unit can repair it. If H/2 even, the signature is that of η up to overall sign, so total positivity is achievable by a unit exactly when D=1 or D−. Since A^N has a totally positive generator for H even and N/2 is its exact ordinary order, the claimed narrow order follows. No uniform genus equality occurrence asserted, no square-owner exclusion.

