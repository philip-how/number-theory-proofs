# Actual singleton third/quarter square contact determined by unique arithmetic trace carry

*28 December 2026, AI-assisted proof note, independently checked.* Unconditional exact criterion after checking the genuine ordinary contact, with direct necessary exclusions even without that check. This eliminates the cyclotomic Gauss-sum value from the p²-depth gate in the third/quarter corridors. Valid at every physical offset, with no small-Wilson-phase assumption. It still does not prove any frequency for actual Wilson digits, nor generic singleton exclusion. See also [the companion norm-carry count](factorial-third-quarter-norm-carry-count.md).

## Statement

Fix d=3 or4, j=1 or d−1, p≡1 mod d prime p>d, m=(p−1)/d, n0=jm and physical n=n0+t in [0,p−1]. Target C=−r/s, r,s coprime integers r≠0,s>0,p∤rs. Define A/B and T by
 t≥0: A=∏_{h=1}^t(dh−j), B=d^t, T=Σ_{h=1}^t1/(dh−j),
 t=−u<0: A=(−d)^u, B=∏_{h=0}^{u−1}(dh+j), T=−Σ_{h=t+1}^0 1/(dh−j).
A,B,p-unit T denominators; gcd(A,B)=1. Put W=((p−1)!+1)/p modp, H=Σ_{i≤n0}1/i modp, U=W−H−dT modp. For cubic put D=s³A³,E=r³B³, except lower third j=1 put E=−r³B³. For quartic put D=s²A²,E=r²B² (positive). D,E are nonzero integer p-units.

Define the following arithmetic candidate q and phase Λ. The three conditions in each candidate entry use only integers p,t,r,s (no Jacobi sums), and uniquely determine q if it exists. For modulus with negative D or E use absolute value.

| anchor | congruence on integer q | real bound | phase Λ modp |
| III lower j=1 | p q ≡ D−E mod 3E | |D−pq|≤2sqrt(p)|E| | D U−E²/D |
| III upper j=2 | p q ≡ D−E mod 3D | |pq+E|≤2sqrt(p)|D| | 2 E U+D²/E |
| IV lower j=1 | p q ≡ D mod4E | |D−pq|≤2sqrt(p)E | D U/2−E²/D |
| IV upper j=3 | p q ≡−E mod4D | |pq+E|≤2sqrt(p)D | 3 E U/2+D²/E |

The uniqueness follows because p is a unit modulo every stated modulus (p>3, p∤DE). The allowed real interval has length 4 |E|/sqrt(p) or 4 |D|/sqrt(p), smaller than the modulus. Quarter congruences sharpen to modulo 8E and 8D: lower pq≡D (p≡1 mod8) or D−4E (p≡5 mod8); upper pq≡−E or 4D−E respectively.

**Actual singleton criterion:** If n!≡C modp, the candidate q exists. The true n!≡C modp² holds IF AND ONLY IF q≡Λ modp. In particular if candidate q does not exist, no ordinary (hence squared) contact can occur. If q exists but does not match Λ, no square contact can occur even without checking the ordinary branch. Conversely matching q is not sufficient without the ordinary tame condition (cube/fourth-root ambiguity). This provides a direct arithmetic screen using only Wilson quotient and rational harmonic/offset phase, plus a candidate obtained by solving one congruence in a short interval. It does not predict Wilson quotient distribution.

## Proof of trace phases

Use the exact general split identity of [the all-split gamma phase](factorial-all-split-gamma-square-phase.md):
 Γ_p(1−j/d)^d ≡ ε (n!/(A/B))^d (1+jpU) modp², ε=(−1)^{d(n0+1)}.
Assume ordinary contact; write n!/C=1+p u modp², u in Fp. The factor (1+jpU) becomes (1+p(jU+d u)) upon replacing n! by C. Square contact is precisely u=0.

Cubic: χ=ω^(−m), J=J(χ,χ) is the unit Jacobi sum at the chosen p-place, J conjugate norm p and trace L=J+bar J≡1 mod3. Its reduction is nonzero by classical binomial reduction; cubic norm 4p=L²+27M². The Gauss/Jacobi multiplication identities give g(χ)^3=pJ and g(χ²)^3=p²/J (χ(−1)=1), and Gross–Koblitz yields Γ_p(1/3)^3=J, Γ_p(2/3)^3=−1/J. Both n0=m or2m even so ε=−1.

Lower third j=1: since (C B/A)^(-3)=D/E by the signed E convention, actual phase gives J≡(D/E)(1−p(U+3u)) mod chosen P². Its conjugate bar J=p/J≡p E/D. Thus L≡D/E+p E/D−p(D/E)(U+3u), and the genuine carry q=(D−EL)/p is integral by ordinary contact. Taking the p-quotient:
 q≡D U−E²/D+3D u =Λ+3D u modp.
The genuine integer q has |D−pq|=|EL|≤2sqrt(p)|E| and pq≡D−E mod3E by L≡1mod3, so equals unique candidate. Since 3D is a unit, q≡Λ iff u=0.

Upper third j=2: now J≡E/D(1+p(2U+3u)), bar J≡p D/E. Thus q=(D L−E)/p is integral and q≡2 E U+D²/E+3E u modp. Its trace bound and congruence give candidate as stated. Again 3E unit.

Quartic: χ=ω^(−m), J=J(χ,χ)=a+bi unit at chosen p-place; Jbar J=p. Unit follows reduction χ(x)=x^(3m), whose Jacobi sum coefficient at exponent 4m is (−1)^m binom(3m,m) up to sign, nonzero. Gauss products g(χ)^4=p J², g(χ³)^4=p³/J² give Γ_p(1/4)^4=−J², Γ_p(3/4)^4=−1/J² via Gross–Koblitz. Pair terms x,1−x in J modulo2: only fixed x=1/2 contributes χ(1/4)=±1, hence J≡1 mod2 in Z[i], a odd, b even. Therefore b divisible4 when p≡1 mod8, and b≡2 mod4 when p≡5 mod8. Set K=−iJ, with trace K+bar K=2b, norm p.

Lower quarter j=1: since ε=1, the actual Γ phase gives K²(E/D)^2≡1−p(U+4u). The unique lift of each sign of the square root (p odd) gives K≡σ(D/E)(1−p(U+4u)/2), σ=±1 determined by the actual tame branch. Thus bar K≡σ p E/D. The trace carry q=(D−2σ bE)/p is integral, and q≡D U/2−E²/D+2D u modp. Since b even its congruence modulo4E follows, and exact b mod4 gives stated modulo8E, independent of σ. The norm bound gives candidate. Since 2D unit, criterion follows.

Upper quarter j=3: phase K²≡(E/D)^2(1+p(3U+4u)); K≡σ(E/D)(1+p(3U+4u)/2), bar K≡σ p D/E. Thus q=(2σ bD−E)/p, q≡3E U/2+D²/E+2E u. The congruence mod4D, mod8D, trace bound and criterion follow exactly as in lower case.

This is a true actual singleton gate, not a simultaneous contact premise. Exact phase input may be evaluated using short cyclotomic Fermat quotient harmonic formula of the all-split gamma proof, leaving W as global uncontrolled factorial digit. Jacobi sum evaluation no longer needed for gate.

## Optional wider centered carry pointwise screen

For logarithmic offsets |t|≤κ logp/loglogp, the candidate q satisfies |q|<p/2, uniformly for every fixed κ in the following ranges (strict inequalities):
 lower third κ<2/3 positive, κ<1/2 negative; upper third κ<1/2 positive, κ<2/3 negative;
 lower quarter κ<1 positive, κ<3/4 negative; upper quarter κ<3/4 positive, κ<1 negative.
These follow directly from bound q=O(D/p+E/sqrt p) lower, or O(E/p+D/sqrt p) upper and A/B product heights as in the companion norm-carry proof. Thus *centered representative* of the computed phase Λ must satisfy the actual integer congruences and trace bound, not just congruence modp, throughout these wider ranges. For lower quarter integer c and t≥0 this representative is odd (D odd, E integer, p odd); for t<0 it is divisible4, divisible8 if p≡1 mod8, and ≡4 mod8 if p≡5 mod8 and c odd. This is a deterministic sufficient rejection test when the computed phase violates the conditions, not a statement of how often its parity is odd. For lower third integer c and positive t≥1, q is a 3-adic unit by pq≡D mod3. More generally p q≡D−E mod3E is exact. All-width criterion above remains valid when q exceeds p/2, with no centered interpretation required.

## Independent arithmetic verification

Actual tame contacts p<5000, d=3,4, both extreme anchors, |t|≤12 physical, all rational shifts r/s with |r|≤20,r≠0,1≤s≤4,gcd(r,s)=1 and p∤rs. Compute factorials modulo p², W and H directly, exact offset rational T and trace carry from a norm representation. Verify carry congruences including modulus8 and equivalence of phase with actual square contact. Code:
```javascript
function prime(p){for(let q=2;q*q<=p;q++)if(p%q===0)return false;return true}
function sq(n){let r=Math.round(Math.sqrt(n));return r*r===n?r:-1}
function mod(a,M){return (a%M+M)%M}
function gcd(a,b){a=Math.abs(a);b=Math.abs(b);while(b)[a,b]=[b,a%b];return a}
function inv(a,M){let b=M,x=1n,y=0n;for(a=mod(a,M);b;){let q=a/b;[a,b]=[b,a-q*b];[x,y]=[y,x-q*y]}if(a!==1n)throw Error("not unit");return mod(x,M)}
let rows=0,square=0,by={};
for(let p=7;p<5000;p++)if(prime(p))for(let d of [3,4])if((p-1)%d===0){
 let P=BigInt(p),pp=P*P,m=(p-1)/d,L=0,M=0,a=0,b=0;
 if(d===3){for(let z=1;27*z*z<4*p;z++){let l=sq(4*p-27*z*z);if(l>=0){let sn=l%3===1?l:-l;if((sn%3+3)%3===1){L=sn;M=z;break}}}if(!L)throw Error("norm III "+p)}
 else{for(let y=2;y*y<p;y+=2){let x=sq(p-y*y);if(x>0){a=x;b=y;break}}if(!a)throw Error("norm IV")}
 let fact=Array(p).fill(1n),H=Array(p).fill(0n);for(let i=1;i<p;i++){fact[i]=fact[i-1]*BigInt(i)%pp;H[i]=mod(H[i-1]+inv(BigInt(i),P),P)}
 let W=(fact[p-1]+1n)/P;
 for(let j of [1,d-1]){let n0=j*m;for(let t=-Math.min(12,n0-1);t<=Math.min(12,p-1-n0);t++){
 let A=1n,Bv=1n,T=0n;if(t>=0){for(let h=1;h<=t;h++){A*=BigInt(d*h-j);T=mod(T+inv(BigInt(d*h-j),P),P)}Bv=BigInt(d)**BigInt(t)}
 else{A=(-BigInt(d))**BigInt(-t);for(let h=t+1;h<=0;h++){Bv*=BigInt(j-d*h);T=mod(T-inv(BigInt(d*h-j),P),P)}}
 let U=mod(W-H[n0]-BigInt(d)*T,P);
 for(let s=1;s<=4;s++)for(let r=-20;r<=20;r++)if(r&&gcd(r,s)===1&&r%p!==0&&s%p!==0&&mod(fact[n0+t]*BigInt(s)+BigInt(r),P)===0n){
 rows++;let q,D,E,lambda,sg=1n,Bm;
 if(d===3){
 D=(BigInt(s)*A)**3n;E=(BigInt(r)*Bv)**3n;
 if(j===1){E=-E;q=(D-E*BigInt(L))/P;if((D-E*BigInt(L))%P)throw Error("trace");lambda=mod(D*U-E*E*inv(D,P),P);Bm=3n*E;if((P*q-D+E)%Bm)throw Error("carry congruence");}
 else{q=(D*BigInt(L)-E)/P;if((D*BigInt(L)-E)%P)throw Error("trace");lambda=mod(2n*U*E+D*D*inv(E,P),P);Bm=3n*D;if((P*q-D+E)%Bm)throw Error("carry congruence");}
 }else{
 D=(BigInt(s)*A)**2n;E=(BigInt(r)*Bv)**2n;
 if(j===1){let z=D-2n*BigInt(b)*E;if(z%P){sg=-1n;z=D+2n*BigInt(b)*E}if(z%P)throw Error("trace");q=z/P;lambda=mod(D*U*inv(2n,P)-E*E*inv(D,P),P);if((P*q-D)% (4n*E))throw Error("carry congruence");if((P*q-D+(p%8===5?4n*E:0n))%(8n*E))throw Error("8 carry");}
 else{let z=2n*BigInt(b)*D-E;if(z%P){sg=-1n;z=-2n*BigInt(b)*D-E}if(z%P)throw Error("trace");q=z/P;lambda=mod(3n*U*E*inv(2n,P)+D*D*inv(E,P),P);if((P*q+E)%(4n*D))throw Error("carry congruence");if((P*q+E-(p%8===5?4n*D:0n))%(8n*D))throw Error("8 carry");}
 }
 let isSq=mod(fact[n0+t]*BigInt(s)+BigInt(r),pp)===0n;
 if((mod(q,P)===lambda)!==isSq)throw Error(["phase",p,d,j,t,r,s,q,lambda,isSq].join(" "));
 if(isSq)square++;let tag=`d${d}j${j}`;by[tag]??={rows:0,sq:0};by[tag].rows++;if(isSq)by[tag].sq++;
 }
 }}
}console.log({rows,square,by});
```
PASS all 5776 actual tame contacts, including 124 square-depth contacts: lower third 1496/41; upper third 1468/34; lower quarter 1387/30; upper quarter 1425/19. This tests true positive as well as negative depth samples. No statistical or general fixed-shift inference.
