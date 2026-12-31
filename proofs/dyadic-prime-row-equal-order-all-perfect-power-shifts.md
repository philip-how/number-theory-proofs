# Equal-order prime-row support for every fixed positive odd shift
31 December 2026. AI-assisted research note checked by a separate AI reviewer. Strengthens [the equal-order contact support theorem](dyadic-prime-row-all-primary-equal-order-contact-support.md): remove all excluded perfect-power shifts while retaining its universal constants and extend the finite auxiliary bank to 499. In particular positive-density prime exponents avoid every ordinary square owner through p≤X and both known Wieferich squares for each given sign. This remains a finite-height sieve, not squarefree infinitude.

Fix odd c>1, arbitrary. Its maximal 2-power decomposition is c=v^(2^e), v positive odd nonsquare, e≥0. For each odd prime ℓ use c=u_ℓ^(ℓ^{e_ℓ}), u_ℓ positive odd not an ℓth power, e_ℓ≥0. Fix finite odd auxiliary set S and H. Use the abelian field F=Q(ζ_L,√v), L=2^(H+1)∏ℓ^(H+1). As in the finite Kummer-tower proof, the pairs of roots of 2,u_ℓ at power ℓ^H have full relative translation group (Z/ℓ^H)^2 (the disjoint rational prime valuations with a valuation of u_ℓ prime to ℓ prove independence by the nonnormality of real nontrivial odd roots in an abelian extension). The pair 2,v at 2^H has (2Z/2^H)^2 because √2,√v∈F. These towers are disjoint over F by coprime degrees; their lifts of each cyclotomic Frobenius coordinate are independent uniform cosets. Enlargement from √c to √v is harmless. As in earlier prime-row equality theorem, for prime r≤X and p≤κX outside o(π(X)) rows the condition r∤ord_p(2) is automatic when p contacts 2^r±c (discard r<εX; if r divides d_p then d_p=r s with s≤κ/ε, so ord_p(±c)=s forces p to divide the fixed nonzero integer (±c)^s−1, impossible as p≥r+1→∞; let ε→0). Thus ord_p(2)=ord_p(±c) is necessary on remaining rows. All statements below are finite Chebotarev upper bounds then H→∞, not infinite-field independence.

## Odd primary weights with perfect-power shift
At t=v_ℓ(p−1)≥1, t≤H, the base log is uniform mod ℓ^t and the target log uniform over multiples of ℓ^{e_ℓ}, independently. The sign − does not affect odd-primary logs. Assign zero residue valuation t. Write e'=e_ℓ. The probability of exact equality of valuations is
 g_e'(t)=ℓ^(−t) if t≤e',
 g_e'(t)=ℓ^(−e')[(ℓ−1)/(ℓ+1)+(2/(ℓ+1))ℓ^(−2(t−e'))] if t>e'.
The latter follows by summing the products of valuation probabilities at i=e',...,t−1 and the zero-residue mass ℓ^(e'−2t). In either case g_e'(t)≤g_0(t). For t≤e' note ℓ^−t≤1/3 whereas g_0≥1/2. For t>e', subtract the expressions to obtain
 g_0−g_e'=(1−ℓ^(−e'))[(ℓ−1)/(ℓ+1)−(2/(ℓ+1))ℓ^(e'−2t)]≥0.
Therefore the excluded density δℓ=∑_(t≥1) ℓ^(−t)(1−g_e'(t)) satisfies
 2ℓ/(ℓ³−1) ≤ δℓ ≤ 1/(ℓ−1).
Because every excluded class has p≡1 modℓ, the average of the complementary condition weighted by the Legendre character at ℓ is still −δℓ. Put W=∏(1−δℓ).

## Nonsquare shifts
For e=0 the earlier mod-8 exact equality computations apply unchanged: the squarefree part d>1 of c is that of v, and T=∏_(ℓ|d)(−δℓ)∏_(ℓ∤d)(1−δℓ) if d|∏S, else0. The two support fractions are
 a=47W/112−9T/112, b=19W/28−T/14.
Each is decreasing in every δℓ over its entire allowable interval: if ℓ∤d or T=0, factor 1−δℓ multiplies the positive remaining expression. If ℓ|d, factor the other positive W; the expression is A(1−δℓ)+ B δℓ with |B| at most its fixed correction coefficient since each other ratio δ_j/(1−δ_j)≤1/(j−2)≤1. Here A is 47/112 or 19/28, strictly above the correction 9/112 or 1/14. Hence maximum occurs at δℓ=2ℓ/(ℓ³−1) for all ℓ. At these values, by the earlier argument T≥−(3/10)W. Uniform bounds a≤(497/1120)W0, b≤(7/10)W0 where W0=∏_(ℓ∈S)(1−2ℓ/(ℓ³−1)).

## Square shifts
For e≥1 the target c is square. At p≡3,5 mod8 the base 2 has full 2-primary order, hence target must be nonsquare. At p≡7 the base is square and v₂(p−1)=1, hence target must be square. For either individual sign exactly one of classes3,7 can pass and class5 cannot; together they contribute W/4 individually or W/2 jointly. At p≡1 mod8, t=v₂(p−1)≥3; the base log is uniform even, independently of the target log (use relative 2-primary Kummer pair with v, then multiply the second log by 2^e). The target is always even, and for any prescribed valuation i≥1, the equality probability is 2^(-i) for i<t, or 2^(1−t) for the zero residue. Each ≤1/2. For union ±, only if target valuation is one of the top two levels can the other sign have a different valuation. Their combined probability 2^(2−t)≤1/2 too. Thus contribution from p≡1 is at most W/8 for either individual sign or the union. Total a≤3W/8 and b≤5W/8, no stronger entanglement correction. Since W≤W0, both are strictly smaller than the nonsquare worst-case bounds above. This proves uniform majorants for every odd c>1, squares and arbitrary odd perfect powers included.

## Universal constants
Take S to be all odd primes through 499. W0=.6379856787529768...; exact rational products suffice to prove
 .28327−(497/1120)W0>0,
 .20779−.465(7/10)W0>0,
 .56654−1.268(7/10)W0>0.
For reproducibility the following BigInt code checks each without rounding:
```js
let N=1n,D=1n;
for(let p=3;p<=499;p+=2){
 let q=3;for(;q*q<=p;q+=2)if(p%q===0)break;
 if(q*q<=p)continue;
 let x=BigInt(p),z=x*x*x-1n; N*=z-2n*x; D*=z;
}
for(let [a,b,c,d,k,l] of [
 [28327n,100000n,497n,1120n,1n,1n],
 [20779n,100000n,7n,10n,465n,1000n],
 [56654n,100000n,7n,10n,1268n,1000n]
]) if(!(a*D*d*l>b*N*c*k))throw Error("certificate");
```
Combining with earlier graph margins and prime-row high-period >2X charge, all fixed odd c>1 have positive lower proportion of prime rows r≤X avoiding every ordinary prime-square owner p² with p≤X, for each sign, both known Wieferich square events also removed. Joint opposite signs work through p≤.465X. Pooled signs work through p≤1.268X, giving positive-proportion prime rows of at least one sign along infinitely many scales (indeed a fixed sign by subsequence). All auxiliary choices independent of X. Unknown Wieferich contacts and larger prime owners remain open. The special shift c=1 is covered by separate known native rank methods and not needed here.
