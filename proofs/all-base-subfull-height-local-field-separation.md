# All-base local normalized-field separation up to strict sub-full-height shifts

1 January 2027. Uses an exact residual dyadic trace denominator, and the common-root denominator in the odd case. Bounded dyadic multiplicity for arbitrary bases and shifts of height a fixed exponential factor; no logarithmic forms needed. Rank-one global statement separately proved. This does not establish squarefreeness for any fixed shift.

Fix integer a≥2, δ∈(0,1), sign σ=±1. Take X<n≤2X, nonzero integer c of sign σ, gcd(a,c)=1, |c|≤a^((1−δ)n). Write a^n+c=D y², D squarefree positive, K=Q(sqrt(cD)). For X sufficiently large, within one fixed exact base-prime orientation in K, no two distinct labels have their exponents at distance ≤δ X/4. Consequently each K occurs at most
    2^ω(a) (ceil(4/δ)+1)
times in this dyad, uniformly in all heights of D. For c=c0 t² fixed signed squareclass coprime to a, the same bound on ordinary D applies for t≤a^((1−δ)X/2)/sqrt(|c0|), gcd(t,a)=1. Thus in this entire actual squareclass menu for a fixed δ, density-one labels (including prime rows) satisfy D>a^(η X) for every η<(1−δ)/2; δ arbitrary permits exponents arbitrarily close to 1/2 on varying-shift labels.

Proof. Use the established norm-one normalized element
    V=(a^n+2c+2y sqrt(cD))/a^n,
    VV*=1, V+V^-1=2+4c/a^n,
with exact small logarithm L on a common positive real or positive imaginary ray (twice asinh(sqrt(|c|/a^n)) or twice i arcsin). Here |L|≪a^(−δ n/2). V,V^-1 integral outside base primes, and at each rational ℓ|a the trace valuation is f_ℓ−n e_ℓ<0 for large X, where f_ℓ=v_ℓ(4), e_ℓ=v_ℓ(a). Thus ℓ splits for quadratic K, with opposite valuations of V of magnitude n e_ℓ−f_ℓ. Rational K is treated by ordinary signed valuations. There are at most 2^ω(a) exact base-prime orientations.

Let two labels in same K and exact orientation have n≤m≤n+δX/4. If n=m, quotient V_m/V_n is a global unit by identical base prime ideal valuations. Its small log tends to zero; positive real quadratic units have logs either zero or bounded below absolutely, imaginary units have order≤6, and positive rational units equal1. Hence L_m=L_n and c equal. The same uniform small-log argument for any global unit below will be used.

Suppose m>n. Form W=V_m^n/V_n^m, with log F=n L_m−m L_n=O(X a^(−δX/2)). At any odd ℓ|a the finite ideal exponents cancel. If a is even, at the oriented prime above 2 the exponent is
    n(me_2−2)−m(ne_2−2)=2(m−n)>0,
and at the other it is opposite. Hence W≠1 and T=W+W^-1−2 is a nonzero rational number with exact denominator 2^(2(m−n)): negative valuation there by unequal valuations of W,W^-1 and the rational constant, and integral at all other primes. With K=Q this conclusion follows in the same way. Thus
    |T|≥2^(−2(m−n))≥a^(−δX/2).
But W=exp(F) and |T|=|exp(F)+exp(−F)−2|≪|F|²≪X² a^(−δX), impossible for large X. This excludes any such pair in every even base, including mixed even and powers of 2.

If a odd, all f_ℓ=0 so W is a global unit, implying F=0 and W=1 by small logarithm. Put g=gcd(n,m), p=n/g, q=m/g. Then g≤m−n, q>p. Bezout integers x,y with xp+yq=1 give Z=V_n^x V_m^y with Z^p=V_n, Z^q=V_m and log Z=L_m/q. Its ideal valuations are exactly ±g e_ℓ at each ℓ|a and zero elsewhere. Therefore T_Z=Z+Z^-1−2 is nonzero rational with denominator a^g (also rational K case), so |T_Z|≥a^(-g)≥a^(−δX/4). But logZ=L_m/q implies |T_Z|≪a^(−δX), again contradiction. This elementary local odd-base argument does not need the earlier global F=0 logarithmic-form proof.

Partition (X,2X] into at most ceil(4/δ)+1 intervals of length δX/4; at most one label per K and orientation per interval. For fixed squareclass c=c0 t² and t-range specified above, K=Q(sqrt(c0D)) fixes D-class field. Each small D has O_{a,δ}(1) actual labels, while the label bank size is ≍X a^((1−δ)X/2) or ≍(X/logX)a^((1−δ)X/2) on prime rows. For T=a^(η X), η<(1−δ)/2, count O(T) small-D labels is negligible. No bound for all labels of any fixed shift and no generic square-owner exclusion. 
