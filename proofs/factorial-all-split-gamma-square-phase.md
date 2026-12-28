# Exact square-depth phase at every split factorial rational anchor

*AI-assisted proof note, internally checked.* This gives an exact necessary-and-sufficient genuine square-contact criterion conditional on the ordinary tame contact, for every split rational anchor and every physical offset. It does not exclude arbitrary singleton owners or supply a distribution theorem for the Wilson phase. The low denominators have earlier specialized formulas; the all-denominator uniform identity is an optional structural extension, not a breakthrough.

Fix d≥2, 1≤j<d and prime p≡1 mod d (so p>d); put m=(p−1)/d, n0=jm, n=n0+t with 0≤n<p. Let C be a nonzero rational p-unit target (for the integer shift c use C=−c). Set W=((p−1)!+1)/p mod p, H=Σ_(i=1)^n0 1/i mod p. Define the signed offset quantities
 R_t = ∏_(h=1)^t (dh−j)/d,     T_t=Σ_(h=1)^t 1/(dh−j)     for t≥0;
 R_t = [∏_(h=t+1)^0 (dh−j)/d]^(−1), T_t=−Σ_(h=t+1)^0 1/(dh−j) for t<0.
All denominators are p-units because the corresponding physical factorial step is in 1..p−1. Put ε=(−1)^{d(n0+1)}. In the cyclotomic field K=Q(ζ_d) choose its p-place via the Teichmüller values as in Gross–Koblitz. Let k=(d−j)m and g=Σ_(x∈F_p^×) ω(x)^(−k) ζ_p^x. Put
      Θ=(-1)^j g^d/p^(d−j) ∈ K.
This is a p-adic unit at the chosen p-place. It belongs to K because additive-cyclotomic Galois action scales g by a dth root of unity, and the Gross–Koblitz formula gives Θ=Γ_p(1−j/d)^d exactly (using π^(p−1)=−p and g=−π^kΓ_p(k/(p−1))). Reference: B. Gross and N. Koblitz, Gauss sums and the p-adic Γ-function, Annals of Mathematics 109 (1979), 569–581; primary PDF https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/gross_koblitz.pdf.

**Exact criterion.** Assume the ordinary contact n!≡C mod p. Then A=[Θ/(ε(C/R_t)^d)−1]/p is p-integral and
     n!≡C mod p²  iff   A ≡ j(W−H−d T_t) mod p.              (1)
In particular, the actual square contact imposes one explicit residue on Wilson quotient W, given the tame contact, bounded-field Gauss sum Θ modulo the chosen p²-place, p-adic harmonic value and fixed/physical offset. There is no claim that W is small or distributed independently, and the equation is not excluded in general.

Proof of p-adic Γ lift: Morita factorial Γ_p(n0+1)=(-1)^(n0+1)n0!. For the step by p in its argument, use the p−1 units in the block (n0+1,...,n0+p), excluding p:
 Γ_p(n0+1+p)/Γ_p(n0+1)=−(p−1)!∏_(i=1)^n0 (1+p/i)
 ≡1+p(H−W) mod p².
Every p-shifted block has the same quotient modulo p², since Σ_(i=1)^(p−1)1/i=0 mod p, and translating all its p−1 units by a multiple of p changes product by 1 mod p². Iterate for any integer number s of blocks (negative included via inverse), hence by p-adic continuity for s∈Z_p:
 Γ_p(n0+1+s p)/Γ_p(n0+1) ≡1+s p(H−W) mod p².
Use s=−j/d, so the left argument is 1−j/d. Raising to d gives the exact formula
     Θ ≡ ε(n0!)^d [1+j p(W−H)] mod p².
The physical offset ratio n!/n0! is R_t(1+j p T_t) mod p² by expansion of each step (n0+h)=(dh−j+jp)/d, including signed inverse for t<0. Thus
     Θ ≡ ε(n!/R_t)^d [1+j p(W−H−d T_t)] mod p².            (2)
When n!≡C mod p, divide by ε(C/R_t)^d and write n!/C=1+p u. This gives A ≡ d u+j(W−H−dT_t). Since d is invertible, A equals the displayed phase iff u=0, proving (1). This also proves (2) unconditionally without any tame contact assumption.

Why the ordinary Jacobi resultant cannot simply be lifted by doubling p-divisibility: the square contact only implies Θ−ε(C/R_t)^d ≡ p ε(C/R_t)^d j(W−H−dT_t) mod p², not zero modulo the p²-place. The Wilson coefficient j is a nonzero unit. Unless this actual phase is bounded or otherwise controlled, the ordinary norm/resultant height argument does not gain a doubled valuation. This precise phase has been observed in degree 3,4,6 specialized formulas already; the point here is the same mechanism at arbitrary split d.

Exact independent modular checker (no p-adic gamma numerical library): compute g^d in (Z/M)[Z]/(Z^p−1) with M=p^(d−j+2), using Teichmüller coefficients x^(((p−1−k) mod (p−1)) p^(d−j+1)); then reduce to Φ_p quotient by subtracting coefficient of Z^(p−1) from every coefficient. The result is constant, equal g^d in chosen p-place modulo M. Divide its signed value by p^(d−j) (integer divisibility), obtaining Θ mod p². Check against factorials and Wilson/H directly. This independently tests signs, powers, offset residues at physical positive and negative t.

```javascript
function prime(p){for(let q=2;q*q<=p;q++)if(p%q===0)return false;return true}
function mod(a,M){return (a%M+M)%M}
function pow(a,e,M){let r=1n;for(a=mod(a,M);e;e>>=1n,a=a*a%M)if(e&1n)r=r*a%M;return r}
function inv(a,M){let b=M,x=1n,y=0n;for(a=mod(a,M);b;){let q=a/b;[a,b]=[b,a-q*b];[x,y]=[y,x-q*y]}if(a!==1n)throw Error("not unit");return mod(x,M)}
function mul(a,b,p,M){let c=Array(p).fill(0n);for(let i=0;i<p;i++)for(let j=0;j<p;j++)c[(i+j)%p]=(c[(i+j)%p]+a[i]*b[j])%M;return c}
let count=0,offsets=0;
for(let p=5;p<100;p++)if(prime(p))for(let d=2;d<=Math.min(12,p-1);d++)if((p-1)%d===0)for(let j=1;j<d;j++){
  let P=BigInt(p),pp=P*P,M=P**BigInt(d-j+2),m=(p-1)/d,k=(d-j)*m,n=j*m;
  let g=Array(p).fill(0n),e=BigInt((p-1-k)%(p-1))*P**BigInt(d-j+1);
  for(let x=1;x<p;x++)g[x]=pow(BigInt(x),e,M);
  let gd=Array(p).fill(0n);gd[0]=1n;for(let z=0;z<d;z++)gd=mul(gd,g,p,M);
  for(let x=1;x<p;x++)if(gd[x]!==gd[p-1])throw Error("not constant");
  let gn=mod((j%2?-1n:1n)*(gd[0]-gd[p-1]),M),div=P**BigInt(d-j);
  if(gn%div)throw Error("not divisible");let theta=gn/div;
  let f=1n,Fn=1n,Hn=0n;
  for(let x=1;x<p;x++){f=f*BigInt(x)%pp;if(x===n)Fn=f;if(x<=n)Hn=(Hn+inv(BigInt(x),P))%P;}
  let W=(f+1n)/P%P;
  let rhs=mod((d*(n+1)%2?-1n:1n)*pow(Fn,BigInt(d),pp)*(1n+BigInt(j)*P*(W-Hn)),pp);
  if(theta!==rhs)throw Error("theta mismatch "+[p,d,j,theta,rhs,W,Hn]);
  count++;
  for(let t=-Math.min(n,2);t<=Math.min(p-1-n,2);t++){
    let R=1n,T=0n,DD=BigInt(d),JJ=BigInt(j);
    if(t>=0)for(let h=1;h<=t;h++){let z=DD*BigInt(h)-JJ;R=mod(R*z*inv(DD,pp),pp);T=mod(T+inv(z,P),P)}
    else for(let h=t+1;h<=0;h++){let z=DD*BigInt(h)-JJ;R=mod(R*DD*inv(z,pp),pp);T=mod(T-inv(z,P),P)}
    let C=Fn;
    if(t>=0)for(let h=1;h<=t;h++)C=C*BigInt(n+h)%pp;else for(let h=t+1;h<=0;h++)C=C*inv(BigInt(n+h),pp)%pp;
    let rhs=mod((d*(n+1)%2?-1n:1n)*pow(C*inv(R,pp)%pp,BigInt(d),pp)*(1n+JJ*P*(W-Hn-DD*T)),pp)
    if(theta!==rhs)throw Error("offset mismatch "+[p,d,j,t]);offsets++;
  }
}
console.log({count,offsets});
```
PASS 360 split (p,d,j) triples for p<100,d≤12, 1792 physical offset checks.


## Eliminate the long harmonic sum with d−1 cyclotomic Fermat quotients

In chosen split p-place let ζ be a primitive dth root of unity (Teichmüller), and q_p(u)=(u^(p−1)−1)/p mod p for p-adic units. For s=1,...,d−1, binomial expansion of (1−ζ^s)^p, using ζ^p=ζ, gives
 S_s=Σ_(r=1)^(p−1) ζ^(sr)/r ≡−(1−ζ^s) q_p(1−ζ^s) mod p.
Let S_0=0, C_a=Σ_(1≤r<p,r≡a mod d)1/r. Fourier inversion d C_a=Σ_(s=0)^(d−1) ζ^(−as) S_s. The physical block ℓm+1≤u≤(ℓ+1)m (0≤ℓ<d) bijects under r=du−ℓp onto the residues 1≤r<p, r≡−ℓ mod d, and 1/u≡d/r. Thus H_(jm)=d Σ_(ℓ=0)^(j−1) C_(−ℓ), and summing geometric series yields
        H_(jm) ≡ −Σ_(s=1)^(d−1)(1−ζ^(js)) q_p(1−ζ^s) mod p.         (3)
So the all-d actual square-contact gate (1) can be written with a bounded bank of cyclotomic unit or p-unit Fermat quotients rather than a long harmonic sum. W remains the single global uncontrolled factorial digit. Formula (3) is an elementary standard-type cyclotomic logarithm identity; no separate novelty claim. For d=3 reproduces Lehmer H_m=−3 q_p(3)/2.

Exact independent checker for (3) (uses prime/mod/pow helpers from above):
```javascript
let ct=0; for(let p=5;p<100;p++)if(prime(p)){let P=BigInt(p), pp=P*P;for(let d=2;d<=Math.min(12,p-1);d++)if((p-1)%d===0){let z;for(let x=2n;x<P;x++){let zz=pow(x,BigInt((p-1)/d)*P,pp);if(pow(zz,BigInt(d),pp)!==1n)continue;let exact=true;for(let k=1;k<d;k++)if(pow(zz,BigInt(k),pp)===1n){exact=false;break}if(exact){z=zz;break}}
for(let j=1;j<d;j++){let H=0n;for(let i=1;i<=j*(p-1)/d;i++)H=mod(H+pow(BigInt(i),P-2n,P),P);
let T=0n;for(let s=1;s<d;s++){let u=mod(1n-pow(z,BigInt(s),pp),pp);let q=(pow(u,P-1n,pp)-1n)/P;T=mod(T-(1n-pow(z,BigInt(j*s),pp))*q,P)}if(H!==T)throw Error([p,d,j,H,T]);ct++;}}}
console.log(ct)
```
PASS all 360 split triples. This is an exact computational simplification of the genuine square-depth criterion, not an independent restriction on p.
