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

Always O|O⁺|2O. If H≡2 (mod 4), then O⁺=N: writing v₂(k)=a and v₂(t−1)=b, this condition means a=b+1; since m=k−2(t−1), v₂(m)>a, so lcm(2m,k)=N. If n≡0 (mod 4), the theorem therefore determines the narrow order in all cases, and determines the ordinary order whenever t is odd. In general when H even the ordinary binary ambiguity is not asserted resolved; possible capitulation of the 2-part of an ideal class from K− is the missing issue.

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