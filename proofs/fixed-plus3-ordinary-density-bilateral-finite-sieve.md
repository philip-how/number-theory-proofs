# Further sharp fixed +3 ordinary clearance by the true bilateral prime-row phase

This improves the explicit fixed +3 ordinary low-native-rank prime-row relative-density certificate from \(>.663\) to \(>.774\), by screening finite phases that cannot be actual square-owner phases at large prime rows. The all-prime analytic tail from the independently audited rank-split tail addendum is unchanged. No common-W or high-native-rank owners are excluded.

For a genuine ordinary square owner \(p^2\mid2^r+3\) at a sufficiently large prime row \(r\), write \(D=\operatorname{ord}_p(-2)\). In the low-native-rank regime \(D\le T=o(X^{2/3})<r\), the intrinsic quotient \(Q_p\) divides \(r\) but cannot equal \(r\); hence \(Q_p=1\). Since \(3=(-2)^r\bmod p\), the two tame subgroups are equal and
\[
                   \operatorname{ord}_p(3)=D.
\]
This also holds throughout the small lifted-period part \(pD\le\sqrt X\). Moreover \(p\ne r\) at large prime rows by Fermat (\(r\mid5\) would be required otherwise). The actual square relation on Fermat quotients \(r q_p(2)=q_p(3)\bmod p\) therefore implies BOTH \(2\) and \(3\) are ordinary at \(p\) whenever 2 is ordinary. (Prime 3 is not an actual factor of these values.)

Thus in the finite head union bound, include only primes \(p\ge5\) satisfying
\[
 \operatorname{ord}_p(3)=\operatorname{ord}_p(-2),\qquad
        2^{p-1}\not\equiv1\bmod p^2,\quad
        3^{p-1}\not\equiv1\bmod p^2.
\]
All other finite phases are absent when \(X\) is sufficiently large. For the analytic tail we may still overcount all primes.

Here is the exact finite certificate, a modification of the preceding audited JS sieve using BigInt for all modular tests and ceiling divisions:

```js
const U=10000000;
const spf=new Int32Array(U+1),ps=[];
for(let i=2;i<=U;i++){
  if(spf[i]===0){spf[i]=i;ps.push(i);}
  for(const p of ps){const x=i*p;if(x>U||p>spf[i])break;spf[x]=p;}
}
function pf(n){
  const o=[];while(n>1){const p=spf[n];o.push(p);while(n%p===0)n/=p;}return o;
}
function mp(a,e,p){
  let v=1n,b=BigInt(a),q=BigInt(p),j=BigInt(e);
  while(j){if(j&1n)v=v*b%q;b=b*b%q;j>>=1n;}return v;
}
let upper=0n,count=0,eqcount=0;
const scale=1000000000000n;
for(const p of ps){
  if(p<5)continue;
  let D=p-1;
  for(const q of pf(D))while(D%q===0&&mp(p-2,D/q,p)===1n)D/=q;
  if(mp(3,D,p)!==1n)continue;
  let ok=true;
  for(const q of pf(D))if(mp(3,D/q,p)===1n){ok=false;break;}
  if(!ok)continue;
  eqcount++;
  let pp=BigInt(p)*BigInt(p);
  if(mp(2,p-1,pp)===1n||mp(3,p-1,pp)===1n)continue;
  let ph=D;
  for(const q of pf(D))ph-=ph/q;
  const den=BigInt(p-1)*BigInt(ph);
  upper+=(scale+den-1n)/den;count++;
}
console.log(eqcount,count,upper.toString());
```
Actual output: eqcount=188083, count=188082, upper=215720425965. The exact-order test for 3 is valid by divisibility of order and the exclusion of every prime-factor quotient of D. Every reciprocal period term is rounded UP at scale \(10^{12}\), so the restricted finite partial sum is less than .216.

The previously independently verified all-prime rank-split analytic tail for \(p>10^7\) is \(<.010\), hence the restricted total \(S_{\rm bilateral}<.226\). Repeat the original ordinary low-native-rank union-bound proof: for fixed finite cutoff the reduced phases have their exact PNT densities bounded by the restricted sum; for \(p\) above that cutoff with small lifted periods use Brun–Titchmarsh and the convergent all-prime tail, made arbitrarily small as the fixed cutoff grows. For large lifted periods with \(D\le T=o(X^{2/3})\) the unchanged rank-two candidate inventory and spacing screen costs \(o(\Pi_X)\). Thus the actual prime-row proportion avoiding ALL ordinary square owners with \(D\le T\) has liminf at least \(1-S_{\rm bilateral}>.774\).

No statement on native Wieferich square owners or higher-rank ordinary owners follows. This improves the explicit density constant for the fixed +3 shift only; it does not prove a squarefree value or Erdős #1102 closure.

## Sharper conditional density on the fixed prime progression \(r\equiv3\bmod4\)

For each retained finite bilateral ordinary phase, if \(4\mid D\), its tame exponent is compatible with this progression exactly when \(3^{D/4}=(-2)^{3D/4}\bmod p\), by the order-\(D\) generator and the fixed relation \(3=(-2)^r\). A compatible reduced square phase then has conditional density \(2/\phi(pD)\). If \(D\) is odd or \(D\equiv2\bmod4\), the reduced square phase is compatible and has unchanged conditional density \(1/\phi(pD)\) by CRT (in the latter case both phases are odd). The previous exact code, after the both-ordinary tests and before ph/den calculation, can thus use
```js
let num=scale;
if(D%4===0){
  if(mp(3,D/4,p)!==mp(p-2,3*D/4,p))continue;
  num*=2n;
}
```
and replace its ceiling-addition numerator by `num+den-1n`. Independently executed at \(U=10^7\), the explicit conditional count was 148370 and ceiling numerator 95291799835. All-prime tail is bounded by twice the previous <.010, hence total conditional series <.096+.020=.116. The large-lifted-period \(o(\Pi_X)\) loss remains negligible relative to this fixed progression's asymptotic \(\Pi_X/2\). Consequently the fixed +3 prime rows in \(r\equiv3\bmod4\) have relative lower density \(>.884\) avoiding all ordinary square owners with \(D=o(X^{2/3})\). This conditional progression density is not a density relative to the full prime bank.
