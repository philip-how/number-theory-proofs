# Fixed +3 shift ordinary low-rank clearance at an explicit positive prime-row density

1 January 2027. This removes the need to choose a huge power shift in the previous ordinary low-native-rank screen. An explicit convergent series certificate gives a positive density of actual prime rows for the fixed shift 2^r+3, not a menu chosen to avoid small primes. Unknown base-two Wieferich owners and ordinary high ranks are not excluded.

For odd p write D_p=ord_p(-2). Then
    S := sum_(p>=5 prime) 1/phi(p D_p) < 0.868.
We prove this first by an exact finite integer calculation and an explicit analytic tail. As a consequence for ANY T(X)=o(X^(2/3)), a relative lower density at least 0.132 of prime rows r in [X,2X] have no ordinary actual square owner p²|2^r+3 with D_p<=T(X). The same applies to any fixed odd positive c>1 for which 3² does not divide a sufficiently large prime-row value 2^r+c; for example every odd c not congruent to 4 or 7 modulo 9. The fixed c=3 satisfies even 3∤2^r+3.

## 1. Exact finite partial sum certificate

Since D_p|p-1, phi(p D_p)=(p-1)phi(D_p). Sieve primes p<=10^6 and compute D by repeated prime-factor division of p-1, retaining a division D→D/q iff (-2)^(D/q)=1 mod p. This obtains the exact multiplicative order by the standard element-order test. Compute phi(D) from its distinct prime factors. The following executable JavaScript uses integer-only ceiling arithmetic at scale 10^12n, and BigInt modular exponentiation. The sieve and integer factorization use small exact Number integers; products i*p in the sieve are at most 10^12<2^53, with immediate break above the array bound.

```js
const U=1000000;
const spf=new Int32Array(U+1), ps=[];
for(let i=2;i<=U;i++){
  if(spf[i]===0){spf[i]=i; ps.push(i);}
  for(const p of ps){
    const x=i*p;
    if(x>U||p>spf[i])break;
    spf[x]=p;
  }
}
function pf(n){
  const out=[];
  while(n>1){
    const p=spf[n];out.push(p);
    while(n%p===0)n/=p;
  }
  return out;
}
function modpow(a,e,p){
  let v=1n,b=BigInt(a),q=BigInt(p),j=BigInt(e);
  while(j){if(j&1n)v=v*b%q; b=b*b%q; j>>=1n;}
  return v;
}
const scale=1000000000000n; let upper=0n,count=0;
for(const p of ps){
  if(p<5)continue;
  let D=p-1;
  for(const q of pf(D))
    while(D%q===0 && modpow(p-2,D/q,p)===1n) D/=q;
  let ph=D;
  for(const q of pf(D))ph-=ph/q;
  const den=BigInt(p-1)*BigInt(ph);
  upper+=(scale+den-1n)/den;
  count++;
}
console.log(count,upper.toString());
```

Actual execution returned count=78496, upper=326433037092. Every term was rounded UP at the integer scale, so the partial sum is <0.327 (no floating division of reciprocals and no numerical-order approximation is used).

## 2. Explicit analytic tail

Use Rosser and Schoenfeld, *Approximate formulas for some functions of prime numbers*, Illinois J. Math. 6 (1962), 64–94, DOI 10.1215/ijm/1255631807, equations (3.2) and (3.41)–(3.42), primary scan https://denisevellachemla.eu/Rosser-Schoenfeld-1962.pdf. Their totient bound, with the enlarged constant covering the single finite exception, gives for n>=3
    n/phi(n) < exp(gamma_E) loglog n + 2.50637/loglog n.
Their prime-counting bound gives pi(t) < t/log t (1+1.5/log t) for t>1. The only elementary numerical estimates needed are exp(gamma_E)<1.8 and log 2<0.694, with ample rounding margin (e.g. gamma_E<0.58 by the elementary harmonic-number estimate).

For p>U=10^6, the nonzero integer (-2)^D-1 divisible by p has size <=2^D+1, hence D>=log(p-1)/log 2>19. Also D<=p-1. Therefore
    D/phi(D) < 1.8 loglog p +2.4
since loglog19>1.05 and 2.50637/1.05<2.4. Multiplying by 1/((p-1)D) gives
    1/phi(pD) < 0.7 (1.8 loglog p+2.4)/(p log p).
Indeed the ratio of log2*p*log p to (p-1)*log(p-1) is <0.7 throughout p>10^6 (both multiplicative factors p/(p-1) and log p/log(p-1) are decreasing there; alternatively bound each by 1.000002 using log p-log(p-1)<=1/(p-1)).

Set L=log U, F(t)=1.8 loglog t+2.4, w(t)=F(t)/(t log t). This w decreases for t>=U and
    -w'(t) <= F(t)(1+1/L)/(t² log t).
Also pi(t)<=1.11 t/log t for t>=U, since L>13.8. Partial summation, dropping the nonpositive boundary term -pi(U)w(U), yields
    sum_(p>U)1/phi(pD_p)
       < 0.7*1.11*(1+1/L) integral_U^infinity F(t)/(t log²t) dt
       = 0.7*1.11*(1+1/L) [1.8(log L+1)+2.4]/L.
Using L>13.8, log L<2.63, we have 1+1/L<1.073 and the last ratio <0.648. The whole bound is <0.7*1.11*1.073*0.648 <0.541. Adding the exact partial sum <0.327 proves S<0.868.

## 3. Actual ordinary square screen at the fixed shift

Fix c=3. An actual ordinary p-square contact at a large prime row r has the single phase modulo pD_p, because p ordinary to 2 implies ord_(p²)(-2)=p D_p and (-2)^r=3 mod p² for odd r. Prime 3 does not occur in these values, so all odd p here are >=5. Prime p=r is impossible for large r, as it would divide 2+3=5 by Fermat. A fixed phase whose class is reduced has relative prime density 1/phi(pD_p) by PNT in a fixed progression; a nonreduced class contains at most one prime.

For any fixed cutoff V>=5, the union of all ordinary square-owner phases p<=V therefore removes at most (sum_(5<=p<=V)1/phi(pD_p)+o(1)) Pi_X prime rows. For p>V with pD_p<=sqrt X, Brun--Titchmarsh costs at most an absolute constant times Pi_X times the tail sum_(p>V)1/phi(pD_p). Nonreduced classes contain no large prime r in this range. Because S converges, choose V arbitrarily large to make this tail loss arbitrarily small, with no need to condition the row distribution on avoiding the earlier phases (ordinary union bound on the original full bank). Thus the eventual relative loss from small lifted periods is at most S, in the limsup sense.

For the remaining pD_p>sqrt X with D_p<=T(X)=o(X^(2/3)), use the independently audited previous rank-two ordinary low-rank screen, which DID NOT use the chosen power shift in its large-lifted-period part: D_p<T<X<=r implies the intrinsic quotient Q_p=1, so the tame subgroups <-2> and <c> agree. Multiplicative independence of 2 and the fixed odd c gives the rank-two inventory O_c(L^(3/2)/log(2L)) for dyads L/2<D_p<=L. For D_p<=log^4 X, its polylog number of candidate primes each has spacing O(sqrt X), negligible. For dyads above log^4 X, p>D_p>L/2, so each ordinary square phase hits at most O(1+X/L²) integer rows. The summed relative loss is
    O_c(log X [ (log^4 X)^(-1/2)/log(log^4 X) + T^(3/2)/(X log(2T)) ])=o(1).
If T<log^4 X only the small-inventory argument is needed. This bounds all large lifted periods at low native rank, independent of prime height.

Combining these three removals gives liminf of retained relative prime-row density at least 1-S>0.132. For example with T=2 X^(2/3-delta) at any fixed delta>0, at least (0.132-o(1)) Pi_X prime exponents have no ordinary actual square owner of true base-two order <=X^(2/3-delta), since ord(-2)<=2 ord(2). This is the ORIGINAL fixed +3 shift, without changing the shift to achieve small-prime clearance.

The same series proof works for any fixed odd c>1 with no ordinary 3-square at sufficiently large prime rows. For r odd prime>3, 2^r mod9 is 2 or 5; hence 9|2^r+c can occur only for c=7 or 4 mod9 respectively. If one of these classes holds, we make no claim from the present all-prime union bound; one can instead use the earlier chosen-power screen.

## Scope

This is an explicit positive-density ordinary low-native-rank exclusion for the original fixed +3 translate. Common base-two Wieferich square owners have lifted period possibly equal to D, so the convergent ordinary period tail and large-period spacing do not cover them. Ordinary high-rank owners (including private macro ranks) are likewise not excluded. No squarefree value or fixed-shift squarefree-infinitude theorem is proved.