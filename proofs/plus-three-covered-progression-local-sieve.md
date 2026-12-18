# Covered companion progressions with over 95.94% ordinary lifted-window clearance

*AI-assisted proof note for fixed \(2^n+3\). This combines a classical first-power companion exclusion with a certified local square sieve inside fixed progressions. It is not a squarefree-infinitude theorem, and does not clear ordinary square owners of unrestricted lifted order or generic common-Wieferich square owners.*

**Theorem.** Among prime exponents \(n\in(X,2X]\) in the reduced progression \(n\equiv271129\bmod5592405\), more than \(94.2\%\), in lower relative density, have no ordinary square owner \(p^2\mid2^n+3\) with \(p\,\operatorname{ord}_p(2)\) below the ambient [rank-two lifted-order cutoff](shifted-powers-rank-two-lifted-order-cutoffs.md): unconditionally one may take
\[
 \frac{X^{5/3}(\log X)^{\kappa}(\log\log X)^{3/2-\kappa}}{F(X)},\qquad
 \kappa=1-(1+\log\log 2)/\log 2,\quad F(X)\to\infty.
\]
With the independently checked Dedekind RH input in the [refined actual lifted-order cutoff](shifted-powers-smooth-index-lifted-order-cutoffs.md), one may instead take any upper cutoff \(o(X^{16/9})\). In addition, on *every* sufficiently large row of this progression there is no prime of the form \(p=1+n\,2^a\) for any integer \(a\ge0\), at any height, irrespective of ordinariness or whether it supports the shifted power.

The same two conclusions hold with ordinary clearance exceeding **95.94%** in the progression \(n\equiv3098059\bmod5592405\), from the multi-class certificate below.

## Cover and local upper series

The classical \(271129\) Sierpiński cover uses primes \(q=3,5,7,13,17,241\) and pairs \((\operatorname{ord}_q2,a_q)\) respectively \((2,1),(4,0),(3,2),(12,6),(8,6),(24,10)\); see [Baillie, Cormack and Williams, p. 229](https://doi.org/10.1090/S0025-5718-1981-0616376-2). Testing all 24 residues verifies coverage, and each corresponding \(271129\cdot2^{a_q}+1\) is divisible by \(q\). The product of the six primes is \(M=5592405\); all are coprime to \(r=271129\). For \(n>241\) every \(1+n\,2^a\) is strictly greater than the covering divisor and is composite.

For \(p>3\) ordinary let \(q_p(a)=(a^{p-1}-1)/p\bmod p\). A square owner has \(n\equiv q_p(3)/q_p(2)\bmod p\), by raising \(2^n=-3\bmod p^2\) to the power \(p-1\). At the cover primes \(5,7,13,17,241\), the two quotient lists \((q_p(2),q_p(3))\) are \((3,1),(2,6),(3,8),(13,10),(142,197)\). Their ratios are \(2,3,7,6,54\), whereas the cover residues \(r\bmod p\) are \(4,5,1,13,4\). Thus none of the covering primes is an ordinary square owner on the progression. The primes 2 and 3 never divide \(2^n+3\).

For \(p\nmid M\), put \(d=\operatorname{ord}_p2\), \(m=\gcd(d,M)\), \(t=d/m\). For a fixed \(p\) to affect sufficiently large prime rows in the progression, the lifted class modulo \(pd\) must be reduced. Consequently
\[
 \operatorname{ord}_p(-3)=d,\qquad
 (-3)^t=2^{rt}\bmod p,\qquad q_p(3)\ne0.
\]
The first condition is forced by the tame exponent being coprime to \(d\). The second says \(-3\cdot2^{-r}\in\langle2^M\rangle\) in the tame subgroup, which is exactly compatibility with the progression there. The third is reducedness at the ordinary wild coordinate. The relative local limiting proportion is bounded by \(1/((p-1)\varphi(t))\): the ratio of prime progression densities is \(\varphi(M)/\varphi(\operatorname{lcm}(M,pd))=\varphi(m)/\varphi(pd)\), and \(\varphi(d)\ge\varphi(m)\varphi(t)\). Summing the upper contributions for all such \(p\le B=50000000\) gives at most
\[
 225485572576556/10^{16}=0.0225485572576556.
\]
These computations use the listed tests and exact Fermat quotient checks. There are \(3,001,134\) primes through \(B\), and \(514,393\) compatible reduced candidates outside \(M\); all these candidates have nonzero quotients at bases 2 and 3.

## Explicit convergent tail

This upper bound ignores the progression compatibility and wild conditions, retaining just actual tame support \(-3\in\langle2\bmod p\rangle\). On \(P<p\le2P\), for fixed \(m\mid M\) the number with \(m=\gcd(d,M)\) is bounded by
\[
 A(P,m)=\min\left(\frac{2P}{m},\,\frac{2P}{\varphi(m)\log(P/m)}\right).
\]
The second estimate is the interval Brun–Titchmarsh bound in \(p\equiv1\bmod m\), applied to an interval of length \(P>m\); the first is the integer progression bound. On the additional constraint \(t<2T\), the count is bounded by \(V(2mT)/\log P\), where, with \(K=\lfloor\sqrt D\rfloor\),
\[
 V(D)=\tfrac12\left(((2K+1)^2-1)\log2 +(2K+1)K(K+1)\log6\right).
\]
Indeed a box of products \(2^u(-3)^v\) with \(0\le u,v\le K\) has more than \(d\) products if \(d\le D\). Some nonzero difference vector with coordinates in \([-K,K]\) gives a nonzero rational relation modulo \(p\). Multiplying cleared numerators for one representative of each opposite pair of vectors bounds the log prime mass. The numerator size is at most \(2\cdot2^{|u|}3^{|v|}\), which gives \(V\).

For dyadic \(T\le t<2T\), let \(E(2T)=\prod_{i\le k}q_i/(q_i-1)\), where \(q_i\) are successive primes and \(k\) is largest with \(\prod_{i\le k}q_i\le2T\). Then \(1/\varphi(t)\le w(T):=\min(1,E(2T)/T)\). This follows by comparing the sorted distinct prime divisors of \(t\) with the first primes. The weights are nonincreasing on dyadic \(T\): at most one more prime enters the primorial on doubling, and its factor is at most 2. Set \(w(2T)=0\) after the last bin. Summation by parts over the cumulative counts gives the bound
\[
 \sum_{\substack{P<p\le2P\\\gcd(d,M)=m\\\text{tame support}}}
 \frac1{(p-1)\varphi(t)}
 \ \le\ \frac1{P-1}\sum_{T=1,2,4,\ldots}^{Tm\le2P}
   [w(T)-w(2T)]\min\left(A(P,m),\,\frac{V(2mT)}{\log P}\right).
\]
With \(P=B2^j\), \(0\le j<40\), the all-integer upward-rounded bound below is \(352099093153579/10^{16}=0.0352099093153579\) over all \(m,j,T\).

For the later dyads, \(V(D)\le9D^{3/2}\) and Brun–Titchmarsh is at most \(8P/(\varphi(m)\log P)\). Also \(t/\varphi(t)\le1+\log_2 t\le4\log P\) for \(t<2P,\ P\ge e\); the first inequality follows by comparing the factors for the sorted prime divisors \(q_i\ge i+1\) and telescoping. Dropping summation by parts for this very small tail, use
\[
 \sum_{T\ {\rm dyadic}\ge1}\frac{\min(A,CT^{3/2})}{T}
 \le6 A^{1/3}C^{2/3}
\]
by splitting at \((A/C)^{2/3}\) and summing two geometric series. The result per \(P,m\) is at most \(840\,m/(\varphi(m)^{1/3}P^{2/3})\). The integer computation below checks \(\sum_{m\mid M}m/\varphi(m)^{1/3}\le141381\), using floor cube roots and upward rounding. Since \(B2^{40}>2^{65}\), summing the resulting \(P^{-2/3}\) bound gives at most \(356280120/2^{43}\). The full finite-plus-tail upper sum is therefore below \(0.0577990\).

## Transfer and reproducibility

Fix an arbitrary prime cutoff \(B_1\). For each of the finitely many \(p\le B_1\) use prime distribution in its fixed intersected progression, ruling out nonunit classes for all sufficiently large \(X\). For \(p>B_1\) with \(pd\le\sqrt X\), interval Brun–Titchmarsh in the intersection (whose modulus is \(\le M\sqrt X\)) costs at most \((4+o(1))/((p-1)\varphi(t))\) relative to the original progression. The convergent reciprocal tail beyond \(B_1\) tends to zero as \(B_1\to\infty\). Thus the limiting low-period loss is bounded by the full series itself, not four times it. For \(\sqrt X<pd\) up to either stated lifted cutoff, the cited ambient density-one result has \(o(X/\log X)\) bad prime rows, hence also a negligible relative loss in this single fixed progression. This proves relative survival at least \(1-0.0577990=0.9422010\), as asserted.

The following JavaScript is a deterministic certificate. Finite modular computations modulo \(p\) use exact integers representable in binary64 (\(p^2<2^{53}\)); square-modulus computations use BigInt. Each reciprocal and tail summand is rounded upward in units \(10^{-16}\). The logarithm bounds use \(0.693<\log2<0.694\) and \(\log6<1.792\).

~~~js
const N=50000000, r=271129, M=5592405, S=10n**16n;
const spf=new Uint16Array((N>>>1)+1);
for(let p=3;p*p<=N;p+=2) if(!spf[p>>>1])
  for(let z=p*p;z<=N;z+=2*p) if(!spf[z>>>1]) spf[z>>>1]=p;
function gcd(a,b){while(b){[a,b]=[b,a%b]}return a}
function pow(a,k,m){let z=1;while(k){if(k&1)z=z*a%m;a=a*a%m;k>>>=1}return z}
function powB(a,k,m){let z=1n;while(k){if(k&1n)z=z*a%m;a=a*a%m;k>>=1n}return z}
const fs=new Uint32Array(16);
function factor(n){let i=1;fs[0]=2;while((n&1)===0)n>>>=1;
  while(n>1){let q=spf[n>>>1]||n;fs[i++]=q;while(n%q===0)n/=q}return i}
let sum=0n,candidates=0,ordinary=0,primeCount=1;
for(let p=3;p<=N;p+=2){
  if(spf[p>>>1])continue;primeCount++;if(p<=3||M%p===0)continue;
  let nf=factor(p-1),d=p-1;
  for(let j=0;j<nf;j++){let q=fs[j];while(d%q===0&&pow(2,d/q,p)===1)d/=q;}
  if(pow(p-3,d,p)!==1)continue;
  let full=true;for(let j=0;j<nf;j++){let q=fs[j];
    if(d%q===0&&pow(p-3,d/q,p)===1){full=false;break;}}
  if(!full)continue;let m=gcd(d,M),t=d/m;
  if(pow(p-3,t,p)!==pow(2,(r*t)%d,p))continue;candidates++;
  let P=BigInt(p),mod=P*P;
  if(powB(2n,P-1n,mod)===1n||powB(3n,P-1n,mod)===1n)continue;
  let z=t;for(let j=0;j<nf;j++){let q=fs[j];if(t%q===0)z=z/q*(q-1);}
  let den=BigInt((p-1)*z);sum+=(S+den-1n)/den;ordinary++;
}
if(sum!==225485572576556n||candidates!==514393||ordinary!==514393||primeCount!==3001134)throw Error("finite");

const B=BigInt(N), F=[3n,5n,7n,13n,17n,241n],
 Q=[2n,3n,5n,7n,11n,13n,17n,19n,23n,29n,31n,37n,41n,43n,47n,53n,59n,61n,67n,71n,73n,79n,83n];
let ms=[1n];for(const q of F)ms=ms.concat(ms.map(m=>m*q));
function phi(m){let f=m;for(const q of F)if(m%q===0n)f=f/q*(q-1n);return f}
function lg(a){return BigInt(a.toString(2).length-1)}
function root(a,k){let lo=0n,hi=1n<<(lg(a)/k+2n);
  while(hi-lo>1n){let m=(lo+hi)>>1n;if(m**k<=a)lo=m;else hi=m;}return lo}
function min(a,b){return a[0]*b[1]<=b[0]*a[1]?a:b}
const W={};
for(let T=1n;T<=B<<41n;T<<=1n){let num=1n,den=1n;
  for(let q of Q){if(num*q>2n*T)break;num*=q;den*=q-1n;}
  W[T.toString()]=min([1n,1n],[num,den*T]);}
let tot=0n,mt=0n,cells=0;
for(let m of ms){let PHI=phi(m),rt=root(PHI,3n);mt+=(m+rt-1n)/rt;
  for(let i=0n;i<40n;i++){
    let P=B<<i, AP=min([2n*P,m],[2000n*P,PHI*693n*lg(P/m)]);
    for(let T=1n;T*m<=2n*P;T<<=1n){
      let K=root(2n*m*T,2n), l=2n*K+1n;
      let mark=[(l*l-1n)*694n+l*K*(K+1n)*1792n,1386n*lg(P)];
      let [bn,bd]=min(AP,mark),[wn,wd]=W[T.toString()],
        [vn,vd]=(4n*T*m<=2n*P)?W[(2n*T).toString()]:[0n,1n];
      let a=S*bn*(wn*vd-vn*wd),b=bd*wd*vd*(P-1n);
      if(a<0n)throw Error("not monotone");tot+=(a+b-1n)/b;cells++;
    }
  }
}
if(tot!==352099093153579n||mt!==141381n||cells!==90440)throw Error("tails");
~~~


## Strengthening by using more CRT classes of the same cover

For the same six covering primes and modulus \(M=5592405\), there are precisely 48 reduced residue classes \(r\bmod M\) for which the six primes cover every number \(r2^a+1\). Of these, 24 also have the ordinary Fermat-quotient mismatch \(r\bmod q\ne q_q(3)/q_q(2)\) at every covering prime \(q>3\). For every such class the exact same reciprocal tail bound \(0.035250413675544\ldots\) applies, because it did not use the CRT residue \(r\).

Exhaustive finite local counts yield the following four particularly favorable progression classes; the column is an upward-rounded upper bound in units \(10^{-16}\) for the finite contribution:
\[
\begin{array}{c|r}
r & \text{finite contribution in units }10^{-16}\\\hline
3098059 & 53270136109685\\
482719 & 53340886757480\\
2300164 & 54272057843952\\
3861724 & 54342808644983
\end{array}
\]
Each class therefore has ordinary lifted-window clearance \(>95.93\%\) while retaining the all-height companion exclusion. The best displayed class has clearance \(>95.94\%\). In the union of *all 24* safe cover classes, the relative clearance is \(>91.62\%\): the sum of their upward-rounded finite bounds is \(11645866069919533/10^{16}\), to be divided by 24, and the relative densities of the fixed reduced classes are equal. This does not assert any mathematical optimality across different covering moduli.

The following continuation uses the definitions and existing sieve from the code above. For this upper bound the Fermat-quotient checks outside \(M\) may be omitted (a further harmless overcount).
~~~js
const pp=[3,5,7,13,17,241], ratio=[null,2,3,7,6,54], ALL=(1<<24)-1;
function inv(a,p){for(let x=1;x<p;x++)if(a*x%p===1)return x;throw Error("unit")}
const choices=pp.map((p,i)=>{
  let C=M/p*inv((M/p)%p,p), out=[];
  for(let a=1;a<p;a++){
    let z=1,mask=0;
    for(let j=0;j<24;j++){if((a*z+1)%p===0)mask|=1<<j;z=z*2%p;}
    out.push([mask,C*a%M,a!==ratio[i]]);
  }
  return out;
});
const colors=[];let nCover=0;
function classify(i,mask,r,pass){
  if(i===pp.length){if(mask===ALL){nCover++;if(pass)colors.push(r)}return}
  for(const [m,z,g] of choices[i])classify(i+1,mask|m,(r+z)%M,pass&&g);
}
classify(0,0,0,true);
if(nCover!==48||colors.length!==24)throw Error("cover classes");
const cols={}, sums=colors.map(()=>0n);
function column(m){
  if(!cols[m]){
    let c={};colors.forEach((r,i)=>{(c[r%m]??=[]).push(i)});
    cols[m]=Object.entries(c).map(([a,ids])=>[+a,ids]);
  }
  return cols[m];
}
for(let p=5;p<=N;p+=2){
  if(spf[p>>>1]||M%p===0)continue;
  let nf=factor(p-1),d=p-1;
  for(let j=0;j<nf;j++){let q=fs[j];while(d%q===0&&pow(2,d/q,p)===1)d/=q;}
  if(pow(p-3,d,p)!==1)continue;
  let full=true;for(let j=0;j<nf;j++){let q=fs[j];
    if(d%q===0&&pow(p-3,d/q,p)===1){full=false;break;}}
  if(!full)continue;
  let m=gcd(d,M),t=d/m,e=pow(p-3,t,p),base=pow(2,t,p),hit;
  for(const [a,ids] of column(m))if(pow(base,a,p)===e){hit=ids;break;}
  if(!hit)continue;
  let z=t;for(let j=0;j<nf;j++){let q=fs[j];if(t%q===0)z=z/q*(q-1);}
  let den=BigInt((p-1)*z),x=(S+den-1n)/den;
  for(let i of hit)sums[i]+=x;
}
const best=[[3098059,53270136109685n],[482719,53340886757480n],
 [2300164,54272057843952n],[3861724,54342808644983n]];
for(const [r,v] of best)if(sums[colors.indexOf(r)]!==v)throw Error("class mass");
if(sums.reduce((a,b)=>a+b,0n)!==11645866069919533n)throw Error("class aggregate");
~~~
