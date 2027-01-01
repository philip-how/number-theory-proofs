# Sharper explicit ordinary low-rank density certificate for fixed +3

This improves the preceding fixed +3 screen's numerical union bound from S<0.868 to S<0.337. The same proof of the actual ordinary low-rank screen then gives relative lower prime-row density at least 0.663, without changing the fixed shift. As before common-W owners and higher ordinary ranks remain.

Keep D_p=ord_p(-2) and S=sum_(p>=5 prime)1/phi(pD_p). Run the exact BigInt integer-ceiling certificate in the preceding proof with U=10000000 instead of 1000000, and no other change. Its actual output was
    count=664577, upper=326434817656, scale=1000000000000.
The sieve products are at most 10^14<2^53, so small Number integer arithmetic remains exact; all modular powers and ceiling divisions use BigInt. Thus the finite partial sum p<=10^7 is still <0.327.

## Rank-split analytic tail

Let Y>=U and consider primes Y<p<=2Y. Split at D_p<=2Y^(1/3).

For smaller D_p, every candidate prime divides some nonzero |(-2)^m-1| with 1<=m<=L=floor(2Y^(1/3)). Their entire logarithmic value budget is
    sum_(m<=L) log|(-2)^m-1|
       <= (log2)L(L+1)/2 + sum_(m>=1)2^(-m)
       < 0.36 L²
since L>=430. (Use |(-2)^m-1|<=2^m+1 and log(1+t)<=t.) Hence the number of these distinct primes p>Y is at most 1.44 Y^(2/3)/log Y. Each contributes at most 1/(p-1), so the weight of this part of the dyad is at most
    1.444 Y^(-1/3)/log Y
for Y>=10^7.

For larger D_p>2Y^(1/3), use the same Rosser--Schoenfeld totient bound covering the single exceptional integer:
    D_p/phi(D_p) < 1.8 loglog(2Y)+2.4.
This follows from D_p<=p-1<2Y and D_p>430, so 2.50637/loglog D_p<2.4. The Rosser--Schoenfeld Corollary 3, eq. (3.9), gives pi(2Y)-pi(Y)<1.4 Y/log Y for Y>1 (primary scan https://denisevellachemla.eu/Rosser-Schoenfeld-1962.pdf, printed p. 69). Thus multiplying the maximum weight 1/((p-1)phi(D_p)) by the prime count bounds the larger-order part by
    0.701 [1.8 loglog(2Y)+2.4] Y^(-1/3)/log Y
for Y>=10^7.

The ratio [1.8 loglog(2Y)+2.4]/log Y decreases on this range, by differentiating with respect to log Y: its numerator's derivative times log Y is <1.8, while the numerator itself exceeds 1.8. At Y=10^7 we have log Y>16.1 and loglog(2Y)<2.83, so the ratio is less than (1.8*2.83+2.4)/16.1<0.466. Hence the total dyad weight is
    < (1.444/16.1 + 0.701*0.466) Y^(-1/3)
    < 0.417 Y^(-1/3).

Sum over dyads Y=2^j U, j>=0. As U^(-1/3)<0.004642 and 1/(1-2^(-1/3))<4.85, the entire tail is less than
    0.417*0.004642*4.85 < 0.010.
Combined with the exact finite partial sum this proves S<0.337.

## Actual fixed shift consequence

Every step of the preceding actual ordinary low-rank prime-row proof is unchanged: for fixed c=3, prime 3 is absent; finitely many reduced square-owner phases cost their exact density, tails of convergent small lifted period phases cost arbitrarily little by Brun--Titchmarsh, and large lifted periods with native D<=T=o(X^(2/3)) cost o(Pi_X) by the rank-two inventory and spacing. The union loss therefore has limsup <=S<0.337. Consequently for every T=o(X^(2/3)), at least relative lower density 0.663 of actual prime rows for the fixed +3 translate have no ordinary actual square owner with D_p<=T. In particular ordinary native orders d<=X^(2/3-epsilon) are cleared on at least this proportion. No claim of absence of common-W owners or high-order ordinary owners is made, and no squarefree-infinitude theorem follows.