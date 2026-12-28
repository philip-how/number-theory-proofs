# Even-sixth actual singleton contact bound via Sophie Germain and fixed Pell norms

*28 December 2026, AI-assisted proof note, independently checked.* This covers a genuine special portion of the even sixth branch p≡1 mod12 that was left out of the earlier odd-m sixth Pell refinement. It concerns unpaired ordinary contacts, hence excludes squared owners except in a logarithmically small candidate set. No arbitrary fixed-shift conclusion.

## Main theorem

For fixed coprime positive v,w, set β=2(v/w)^2. For primes p≡1 mod12, m=(p−1)/6 even, count p≤X with actual factorial congruence m!≡±β modp (omit p|vw,2,3). The count is O_{v,w}(log X) if w is odd, and O_{v,w}(X^(1/4)+log X) if w is even. The latter weaker term is a single possible highest-carry degeneracy, requiring v=1; if that carry is absent the count is O(log X). In particular every fixed central integer shift c=±2 v² has O_c(log X) true ordinary (and square) owner primes p≡1 mod12. This is an actual singleton corridor with no assumed cofactor profile.

Proof. The classical cubic Jacobi trace L≡1 mod3 satisfies 4p=L²+27M², |L|≤2sqrt p. The sixth-split identity ([prior split Jacobi identities](factorial-actual-rational-split-jacobi.md) §4.1) says L^4 (m!)^6≡(−1)^(m+1) modp, which equals −1 since m even. A true contact m!≡±2(v/w)^2 implies p | 64v^12 L^4+w^12. Sophie Germain with x=w³ and y=2v³L gives the exact factorization
 64v^12 L^4+w^12 = (8 v^6 L²−4v³w³ L+w^6)(8 v^6 L²+4v³w³ L+w^6).
There is a sign σ=±1 for which q=(8 v^6 L²+4σ v³w³ L+w^6)/p is a positive integer. The numerator is (2v³L+σw³)^2+(2v³L)^2>0. For fixed v,w the norm bound gives q≤32v^6 for all sufficiently large p (upper error O_{v,w}(1/sqrt p)). If w odd the numerator odd forces q odd, so q<32v^6.

With a=32v^6−q≥0, substitution of the prime norm gives
 a L²+16σ v³w³ L+4w^6=27q M².
If a>0, completion yields
   (aL+8σ v³w³)^2−27qa M²=4w^6(q−16v^6).                 (1)
For q≠16v^6 RHS is a fixed nonzero integer. If coefficient 27qa is a square, factor difference of squares, giving finitely many possibilities; otherwise write 27qa=d f² with d>1 squarefree. The element (aL+8σ v³w³)+f M sqrt d has fixed nonzero norm in the fixed real quadratic field. There are finitely many ideals of that absolute norm, and generators differ by units. Both real embeddings have absolute values O_{v,w}(sqrt X) and their product is fixed nonzero, so each principal ideal gives O_{v,w}(log X) allowed generators by unit logarithms. These determine L,M,p. If q=16v^6, a=16v^6, coefficient 27qa=27(16v^6)^2 nonsquare, so zero norm forces M=0 and then p=L²/4 square, impossible. Thus all a>0 cases give O(log X) in total over the fixed q,σ menus.

If a=0 then q=32v^6 and the original equation reduces to
 4σ v³w³ L + w^6 =216 v^6 M².
Modulo v³ this forces v|w, hence v=1. Then |L|≤2sqrt X bounds M²=O_w(sqrt X), so O_w(X^(1/4)) integers M; each determines L and p (for each σ). This is the sole weaker term. As above a=0 impossible for odd w. End proof.

## Fixed offsets and reflection

At n=m+t, fixed integer/rational shift c, transfer R_t=A/B from earlier sixth corridor. A true contact to −c requires m!≡−c B/A. If |c| B/|A| has squareclass2 in Q^×/Q^{×2}, represent it uniquely as 2(v/w)^2 and apply theorem; p exceptional denominators finite. For integer c and nonnegative t, B=6^t,A=∏(6h−1) odd, so the reduced β denominator is odd, hence w odd and O(log X) count. Negative t may have w even and highest-carry edge. At upper sixth j=5, reflect via Wilson (m even, sign from physical offset) to reciprocal rational target at lower sixth, giving corresponding log/quarter-power bounds with opposite offset. No companion square premise.

For any fixed c only finitely many signed offsets t satisfy the squareclass2 target condition: for large t>0 use a prime q0≡5 mod6 in (3t,6t−1], guaranteed by fixed progression PNT; it appears exactly once in A, nowhere in B or fixed c, so |c|B/|A| has odd valuation at q0 and cannot be squareclass2. For t=−u large, use prime q0≡1 mod6 in (3u,6u−5], appearing exactly once in B, not in A or fixed c. This theorem concerns special fixed-offset profiles, not all growing offset windows. The point is a rigorous strong count at the actual central even-sixth unit-factorable targets, no conjectural Wilson distribution.

## Explicit c=±2 central case

v=w=1. For actual tame contact p≡1mod12,p≥13, q positive odd and q≡1 mod4; the factor congruence mod3 with L≡1mod3 gives q≡σ mod3. Bound q≤32+8/sqrt p+1/p<35 for all p≥13, so possibilities q∈{1,5,13,17,25,29} (33 divisible3). Reduce equation (32−q)L²+16σL+4≡0 mod9 with L≡1 mod3: q=1,13 (σ=+) fail for all L≡1,4,7 mod9, leaving q∈{5,17,25,29}. Their fixed Pell forms arise from (1); no claim all forbidden. This is an exact explicit O(log X) candidate prime set.

Finite exact enumeration up to X=10,000,000: scan |L|≤2sqrt X for each of those four q, determine M²=( (32−q)L²+16σL+4)/(27q), require perfect square and p=(L²+27M²)/4 prime≡1mod12. Then evaluate m! modp. Six candidate primes: (p,q,L,M,m! modp)=(13,17,−5,1,2), (37,25,−11,1,17), (73,5,7,3,55), (97,29,19,1,72), (1069,29,−62,4,895), (16453,25,−227,23,13119). Sole actual contact is p=13,m=2,c=−2, row 2!−2=0 (degenerate finite equality). No nonzero shifted factorial central ordinary contacts for c=±2 and p≡1mod12 through 10^7. This is a finite certificate only; the infinite bound is logarithmic, not nonexistence.

```javascript
function prime(p){if(p<2)return false;for(let q=2;q*q<=p;q++)if(p%q===0)return false;return true}
function sq(n){if(n<0)return -1;let r=Math.round(Math.sqrt(n));return r*r===n?r:-1}
let X=10000000,out=[];for(let q of [5,17,25,29]){let ss=q%3===1?1:-1;for(let L=-Math.floor(2*Math.sqrt(X));L<=Math.floor(2*Math.sqrt(X));L++){if((L%3+3)%3!==1)continue;let z=(32-q)*L*L+16*ss*L+4;if(z%(27*q))continue;let M=sq(z/(27*q));if(M<0)continue;let p=(L*L+27*M*M)/4;if(p>X||p<13||p%12!==1||!prime(p))continue;let f=1n;for(let n=1;n<=(p-1)/6;n++)f=f*BigInt(n)%BigInt(p);out.push({p,q,L,M,f:Number(f),hit:f===2n||f===BigInt(p-2)})}}
console.log(out.sort((a,b)=>a.p-b.p))
```

General independent checker: for primes p≡1mod12 below20000 and coprime v,w≤6, examine both signs ±2(v/w)^2. Across12765 tests, 25 actual tame contacts; every factor congruence and identity (1) exact. Highest q=32v^6 occurred in two genuine examples p=1753,10333 with v=1,w=6, so the even-denominator caveat cannot be dropped. No density inference from finite tests.
```javascript
function prime(p){for(let q=2;q*q<=p;q++)if(p%q===0)return false;return true}
function sq(n){let r=Math.round(Math.sqrt(n));return r*r===n?r:-1}
function gcd(a,b){while(b)[a,b]=[b,a%b];return a}
let n=0,hits=0,edge=0,details=[];
for(let p=13;p<20000;p+=12)if(prime(p)){let m=(p-1)/6,L=0,M=0;for(let z=1;27*z*z<4*p;z++){let l=sq(4*p-27*z*z);if(l>=0){L=l%3===1?l:-l;M=z;break}}if(!L)throw Error("trace");
 let P=BigInt(p),fac=1n;for(let i=1;i<=m;i++)fac=fac*BigInt(i)%P;
 for(let v=1;v<=6;v++)for(let w=1;w<=6;w++)if(gcd(v,w)===1&&v%p&&w%p){n++;if((fac*BigInt(w*w)-BigInt(2*v*v))%P&&(fac*BigInt(w*w)+BigInt(2*v*v))%P)continue;hits++;
  let V=BigInt(v),W=BigInt(w),X=BigInt(L),Y=BigInt(M),ss=1n,F=8n*V**6n*X*X+4n*V**3n*W**3n*X+W**6n;
  if(F%P){ss=-1n;F=8n*V**6n*X*X-4n*V**3n*W**3n*X+W**6n}
  if(F%P)throw Error("factor");let q=F/P,A=32n*V**6n-q;
  if((A*X+8n*ss*V**3n*W**3n)**2n-27n*q*A*Y*Y!==4n*W**6n*(q-16n*V**6n))throw Error("pell");
  if(q===32n*V**6n){edge++;details.push({p,v,w,L,M})}
 }}
console.log({tests:n,hits,edge,details})
```
The proof and exact counting argument were independently checked.
