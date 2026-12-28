# Actual even-sixth singleton square owners force growing rational height of Wilson phase

28 December 2026, AI-assisted proof. Unconditional effective *small-phase exclusion* for actual isolated square owners at even sixth anchors, now including fixed c=±1 and growing offsets. Not a generic fixed-shift proof: does not say how often the actual Wilson/harmonic phase has a small rational representative. The proof uses exact trace lift and integral quartic curves, not a distribution model or additional cofactor restriction.

## Theorem

Let p≡1 mod12 be prime, m=(p−1)/6 (even), j∈{1,5}, n0=jm, n=n0+t physical 0≤n<p, signed integer shift c≠0 with p∤c (a rational p-unit target −c is also allowed). Define R_t,T_t for the all-split physical offset with d=6,j:
 t≥0: R_t=∏_{h=1}^t(6h−j)/6, T_t=Σ_{h=1}^t1/(6h−j);
 t<0: R_t=[∏_{h=t+1}^0(6h−j)/6]^(-1), T_t=−Σ_{h=t+1}^0 1/(6h−j).
These are p-units or p-integral sums by physicality. Put W=((p−1)!+1)/p modp, H=Σ_{i≤n0}1/i modp, and U=W−H−6T_t modp. Write β=|c/R_t| (positive p-unit rational). Define the effective phase U'=U for j=1, U'=−5U for j=5, and a rational D=−u/v (u,v positive coprime) by D=−β^(−6) for j=1, D=−β^6 for j=5. In particular −D is a nonzero rational square (sixth power).

For ANY rational representative a/b of U' (a signed integer,b≥1,gcd(a,b)=1,p∤b), set H_D=max(u,v), H_U=max(1,|a|,b), G=H_D H_U. If the true square contact n!≡−c modp² holds (integer c means p²|n!+c), then for an absolute effectively computable constant C,
       log p ≤ C G^84 (log(2G))^23.                    (1)
Thus G≫[(log p)/(loglog p)^23]^(1/84) as p→∞. This holds for actual owners only, with no phase-distribution premise.

In particular central c=±1,t=0 has H_D=1, so every rational representative of U'=W−H_m lower or −5(W−H_(5m)) upper has height ≫[(log p)/(loglog p)^23]^(1/84) at any true square. For any fixed rational phase and fixed offset, this gives finitely many square contacts with effective bound.

Growing-offset corollary: for any fixed integer c≠0, any κ<1/504, all physical |t|≤κ loglog p/logloglog p have height(β)^6=H_D≤(log p)^(6κ+o(1)), by elementary product bounds. At true square contact every rational p-unit representative of U' must then have height ≥(log p)^(1/84−6κ−o(1)). This is an effective genuine exclusion of the small-phase portion of an actual growing sixth corridor, including every sign of fixed c=±1. It does not claim that a positive fraction of p has such phases. The constant exponent is small; the point is rigorous effective growth.

## Exact square consequence

Use cubic Jacobi sum J unit at chosen P of K=Q(sqrt(−3)), trace L≡1 mod3, norm p, 4p=L²+27M², |L|≤2sqrt p. For p≡1mod12, gamma powers Γ_p(1/6)^6=−J^4, Γ_p(5/6)^6=−1/J^4 (as in [the even-sixth square-phase note](factorial-even-sixth-sophie-square-phase.md), by Hasse–Davenport/Gross–Koblitz). The all-split physical offset identity gives, at a true square,
 Γ_p(1−j/6)^6 ≡ β^6(1+j p U) mod chosen P².
Therefore in both cases J^4≡D(1−pU') mod P². Its conjugate has valuation4, so L⁴−4p L²+2p²=J^4+bar J^4 is congruent to J^4 mod P². Substitute U'=a/b mod p and D=−u/v, multiply vb, and use L²−4p=−27M². The true square gives the exact integer divisibility
       27vb L²M² −u b +u a p = K p²                     (2)
for some integer K. In particular actual ordinary contact implies p | v L⁴+u (positive integer).

If 4G≥p the claimed bound (1) is immediate after enlarging C, so assume 4G<p. By 4p=L²+27M² and AM–GM, 0≤27 L²M²≤4p². Since |u a|≤G and ub≤G, (2)'s numerator is strictly greater than −p² and less than (4vb+1)p². Thus K belongs to the exact finite integer menu 0≤K≤4vb. This normalization is important when rational U is not an integer. Substitution yields
       K p²−(4vb L²+u a)p+vb L⁴+u b=0.                 (3)

## Case K=0

Then P0=4vb L²+u a>0, P0 p=vb L⁴+ub. Subtract
 P0(4vb L²−ua)=16v²b²L⁴−u²a²
from 16vb P0 p=16v²b²L⁴+16vu b², obtaining P0 | (u²a²+16vu b²), a strictly positive integer O(G²). Hence L²=O(G²), and p≤v L⁴+u=O(G^5) from the true tame congruence. This proves (1) in this case.

## Case 0<K<4vb

Discriminant of (3) gives an actual integer square
 Y² = α L⁴+η L²+γ, Y=2Kp−4vbL²−ua,
 α=4vb(4vb−K), η=8vbu a, γ=u²a²−4K u b.             (4)
α>0. If γ=0, then k=K/(vb)=−D(a/b)²/4 and (2) in rational form becomes
 27(LM)² = (−D)((a/b)p/2−1)².
Because −D is a rational square, 27 is not, and LM≠0 (otherwise p=L²/4 or p=27M²/4 not prime p>3), this is impossible. Thus γ≠0. Also
 η²−4αγ=16vb K [u²a²+4u b(4vb−K)]>0.
So the quartic in (4) has four distinct roots. All coefficients are O(G²), uniformly in menu K. The effective integral-point bound below gives log max(1,|L|) ≤C1 G^84(log(2G))^23. Because p≤v L⁴+u with v,u≤G, (1) follows.

## Case K=4vb

By (2) and 4p=L²+27M², the integer V=(L²−27M²)/2 (integral because L,M same parity) satisfies
 V²=D(1−p a/b)=u(a p−b)/(v b),
 hence p=b(u+v V²)/(u a) and a>0 (otherwise impossible).
Then L²=2p+V, 27M²=2p−V. Multiply by ua and take product:
 (9ua LM)² = α V⁴+η V²+γ,
 α=12 b² v², η=24 b² u v−3u²a², γ=12 b²u².        (5)
Here η²−4αγ=9u³a²(ua²−16b²v). If ua²=16b²v, RHS equals 12b²(vV²−u)², nonsquare unless vV²=u and LM=0, already impossible. Otherwise squarefree quartic, all coefficients O(G²). Effective integral bound again gives log max(1,|V|) ≤C1 G^84(log(2G))^23 and (1) by p=b(u+vV²)/(ua).

## Effective bound for both squarefree even quartics

Use primary Y. Bugeaud, On the size of integer solutions of elliptic equations, Bull. Austral. Math. Soc. 57 (1998), 199–206, Theorem 1 p.200, DOI https://doi.org/10.1017/S0004972700031592. Primary PDF https://www.cambridge.org/core/services/aop-cambridge-core/content/view/386FE27DE49886866BCEDA5C393542A5/S0004972700031592a.pdf/on_the_size_of_integer_solutions_of_elliptic_equations.pdf (formula visually verified). For integral y²=x³+Ax+B with Δ=−4A³−27B²≠0 and height H0=max(1,|A|,|B|), theorem over Q gives
 log max(1,|x|,|y|) ≤35log H0 +100^100 |Δ|^7 (log(2|Δ|))^23
(we have enlarged the logarithm safely). This sharper special elliptic bound avoids the much larger exponents of general hyperelliptic bounds.

For Y²=α X⁴+η X²+γ with α,γ nonzero integers, η²−4αγ≠0, put T=α X²,Z=α X Y, giving Z²=T³+ηT²+αγT. Then x=9T+3η,y=27Z gives an integral point on depressed cubic with coefficients
 A=81αγ−27η², B=54η³−243αγη.
Its discriminant is Δ=3^12(αγ)^2(η²−4αγ), verified by root differences of the original cubic and affine scaling by9. If max(|α|,|η|,|γ|)=O(G²), then H0=O(G^6), |Δ|=O(G^12). Hence log max(1,|x|,|y|)≤C1 G^84(log(2G))^23, and the same bound for original integer X using 9α X²=x−3η. This proves the bound in (4),(5).

Finally if G≥log p then stated lower bound immediate; otherwise log(2G)≤O(loglog p), rearrange (1). For fixed c and |t|≤κ loglog p/logloglog p, elementary factorial offset product heights give height β≤exp((|t|+O_c(1)) log(6|t|+6))≤(log p)^(κ+o(1)), so H_D≤(log p)^(6κ+o(1)); divide to get growing corridor exponent.

## Additional central ±1 observations

For c=±1 and t=0 in lower even sixth, true ordinary implies L^4≡−1, so p≡1mod24 (p≡13mod24 impossible). It is false that all such ordinary contacts vanish: exact finite norm scan up to p≤10^6 yields two candidate primes p=409 (L=31,M=5,m!≡356, not tame) and p=4729 (L=58,M=24,m!≡−1), the latter exact-once since m! mod p²=14333598=(−1)+3031p. This is a useful concrete gap between tame and square. Also Sophie squareclass2 impossible for c=±1 at every signed offset by v2 and v3 parity, but the present quartic argument does cover both signs and growing offsets.

For central ±1, D=−1 and fixed rational U'=a/b, the above proof also gives qualitative Siegel finiteness without effective bound. In case k=K/b=4 phase degenerate exactly U'=4 and impossible; interior degeneration (U')²=4k likewise impossible by nonsquare norm. All finite-k cases accounted for, including k=0 and 4.

## Independent arithmetic checker

For p<5000, p≡1mod12, both sixth anchors, |t|≤3 physical, rational shift bank |r|≤30 nonzero,1≤s≤5,coprime. Compute genuine factorial tame and square contacts. At every actual square test five rational representatives a/b of effective U' (b=1..5 reduced), verify exact (2), quartic discriminant equation, and conditional menu bound/edge equation if applicable.
```javascript
function prime(p){for(let q=2;q*q<=p;q++)if(p%q===0)return false;return true}
function sq(n){let r=Math.round(Math.sqrt(n));return r*r===n?r:-1}
function mod(a,M){return (a%M+M)%M}
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a}
function inv(a,M){let b=M,x=1n,y=0n;for(a=mod(a,M);b;){let q=a/b;[a,b]=[b,a-q*b];[x,y]=[y,x-q*y]}if(a!==1n)throw Error("not unit");return mod(x,M)}
let contacts=0,squares=0,eqs=0,bounded=0,examples=[];
for(let p=13;p<5000;p+=12)if(prime(p)){
 let P=BigInt(p),pp=P*P,m=(p-1)/6,L=0,M=0;for(let z=1;27*z*z<4*p;z++){let l=sq(4*p-27*z*z);if(l>=0){L=l%3===1?l:-l;M=z;break}}if(!L)throw Error("trace"); let X=BigInt(L),Y=BigInt(M);
 let fact=Array(p).fill(1n),H=Array(p).fill(0n);for(let n=1;n<p;n++){fact[n]=fact[n-1]*BigInt(n)%pp;H[n]=mod(H[n-1]+inv(BigInt(n),P),P)}
 let W=(fact[p-1]+1n)/P;
 for(let j of [1,5]){let n0=j*m;for(let t=-Math.min(3,n0);t<=Math.min(3,p-1-n0);t++){
 let A=1n,B=1n,T=0n;
 if(t>=0){for(let h=1;h<=t;h++){A*=BigInt(6*h-j);T=mod(T+inv(BigInt(6*h-j),P),P)}B=6n**BigInt(t)}
 else{A=(-6n)**BigInt(-t);for(let h=t+1;h<=0;h++){B*=BigInt(j-6*h);T=mod(T-inv(BigInt(6*h-j),P),P)}}
 let U=mod((j===1?1n:-5n)*(W-H[n0]-6n*T),P);
 for(let s=1n;s<=5n;s++)for(let r=-30n;r<=30n;r++)if(r&&gcd(r,s)===1n&&r%P&&s%P){
 let f=fact[n0+t];if(mod(s*f+r,P)!==0n)continue;contacts++;if(mod(s*f+r,pp)!==0n)continue;squares++;
 let bnum=r*B,bden=s*A,bg=gcd(bnum,bden);bnum/=bg;bden/=bg;
 let u=(j===1?bden:bnum)**6n,v=(j===1?bnum:bden)**6n;
 for(let bb=1n;bb<=5n;bb++){
 let aa=mod(U*bb,P);if(aa>P/2n)aa-=P;let cg=gcd(aa,bb);let ar=aa/cg,br=bb/cg;
 let N=27n*v*br*X*X*Y*Y-u*br+u*ar*P;
 if(N%pp)throw Error("not divisible"+[p,j,t,r,s,u,v,ar,br]);
 let K=N/pp;
 let Dscr=2n*K*P-4n*v*br*X*X-u*ar;
 if(Dscr**2n!==4n*v*br*(4n*v*br-K)*X**4n+8n*v*br*u*ar*X*X+u*u*ar*ar-4n*K*u*br)throw Error("disc");
 let hd=u>v?u:v, hu=ar<0n?-ar:ar;if(br>hu)hu=br;let G=hd*hu;
 if(4n*G<P){if(K<0n||K>4n*v*br)throw Error("K range");bounded++;}
 if(K===4n*v*br){let V=(X*X-27n*Y*Y)/2n;if((9n*u*ar*X*Y)**2n!==12n*br*br*v*v*V**4n+(24n*br*br*u*v-3n*u*u*ar*ar)*V*V+12n*br*br*u*u)throw Error("k4");}
 eqs++;
 }
 examples.push({p,j,t,r:String(r),s:String(s)});
 }
 }}
}console.log({contacts,squares,eqs,bounded,examples});
```
PASS 801 true tame contacts, 21 actual squares (many small p degenerate), 105 exact equation/discriminant checks. No small-H menu cases occurred in this tiny bank (expected because β^6 and phase heights may already exceed p); rigorous bounds/degenerate treatments are analytic proof above, not inferred from test. No finite scan establishes general squarefree infinitude.

