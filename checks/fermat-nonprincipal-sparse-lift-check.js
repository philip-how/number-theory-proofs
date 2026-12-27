'use strict';
function assert(ok,m){if(!ok)throw Error(m);}
const mod=(a,m)=>((a%m)+m)%m,abs=x=>x<0n?-x:x;
function gcd(a,b){a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a;}
function choose(n,k){let r=1n;for(let i=1;i<=k;i++)r=r*BigInt(n-i+1)/BigInt(i);return r;}
function coeff(C){return Array(C/2).fill(0n);}
function cmul(a,b){let n=a.length,c=Array(n).fill(0n);for(let i=0;i<n;i++)for(let j=0;j<n;j++){let k=i+j;c[k%n]+=(k>=n?-1n:1n)*a[i]*b[j];}return c;}
function cadd(a,b){return a.map((x,i)=>x+b[i]);}
function cscale(a,s){return a.map(x=>s*x);}
function cpow(a,n){let r=a.map((_,i)=>i===0?1n:0n);for(;n;n=Math.floor(n/2),a=cmul(a,a))if(n%2)r=cmul(r,a);return r;}
function croot(C,j){let a=coeff(C),i=mod(j,C);a[i%(C/2)]=i>=C/2?-1n:1n;return a;}
function cval(C,j){return coeff(C).map((_,i)=>i===0?BigInt(j):0n);}
function ckey(a){return a.join(',');}function zero(a){return a.every(x=>x===0n);}
function cM(a){return a.reduce((s,x)=>s+x*x,0n);}
function rmul(A,B,r,C){let out=Array.from({length:r},()=>coeff(C));for(let i=0;i<r;i++)if(!zero(A[i]))for(let j=0;j<r;j++)if(!zero(B[j]))out[(i+j)%r]=cadd(out[(i+j)%r],cmul(A[i],B[j]));return out;}
function rpow(A,n,r,C){let out=Array.from({length:r},()=>coeff(C));out[0]=cval(C,1);for(;n;n=Math.floor(n/2),A=rmul(A,A,r,C))if(n%2)out=rmul(out,A,r,C);return out;}
function modal(A){let freq=new Map();for(let c of A){let k=ckey(c),v=freq.get(k)||[0,c];freq.set(k,[v[0]+1,v[1]]);}
 let vals=[...freq.values()].sort((a,b)=>b[0]-a[0]),base=vals[0][1];return A.map(c=>cadd(c,cscale(base,-1n)));}
function meanNumerator(A){let sum=0n,SN=0n,S=A[0].map(()=>0n);for(let v of A){SN+=cM(v);S=cadd(S,v);}for(let i=0;i<A.length;i++)for(let j=i+1;j<A.length;j++)sum+=cM(cadd(A[i],cscale(A[j],-1n)));assert(sum===BigInt(A.length)*SN-cM(S),"Cassels pair identity");return sum;}
function modalCheck(A){let r=A.length,S=meanNumerator(A),Am=modal(A),a=Am.filter(c=>!zero(c)).length;assert(BigInt(a*r)<=2n*S,"modal bound");assert(S===meanNumerator(Am),"modal shift changed mean");return a;}
function alpha(C,r){let out=Array.from({length:r},()=>coeff(C));out[0]=cval(C,2);out[1]=cscale(croot(C,1),-1n);return out;}
function limb(C,r,sign){assert(C===4,"limb only C4");let out=Array.from({length:r},()=>coeff(C));let rho=[1n,-1n]; // rho^2=-2i=2/U for U=i
 assert(ckey(cmul(rho,rho))===ckey([0n,-2n]),"rho");
 out[0]=cscale(rho,BigInt(sign));out[(r+1)/2]=cval(C,1);return out;}
function ringEq(A,B){return A.every((x,i)=>ckey(x)===ckey(B[i]));}
function ringScale(A,c){return A.map(x=>cmul(x,c));}
function cosets(C){return [...Array(C).keys()].filter(a=>gcd(BigInt(a),BigInt(C))===1n);}
let modalTests=0,productTests=0,splitTests=0;
for(let C of [2,4,8,16,32])for(let r of [3,5,7,11,17,31,73,257]){
 let A=alpha(C,r);
 for(let v=0;v<8;v++){let data=Array.from({length:r},(_,i)=>coeff(C).map((_,j)=>BigInt(((i*11+j*13+7*v*i+v*v)%9)-4)));modalCheck(data);modalTests++;}
 for(let t=1;t<=4;t++)for(let k=0;k<=t;k++){let P=rpow(A,k,r,C),Q=rpow(A,t-k,r,C);assert(ringEq(rmul(P,Q,r,C),rpow(A,t,r,C)),"whole factor product");modalCheck(P);modalCheck(Q);productTests++;}
 if(C===4){let L=limb(C,r,1),R=limb(C,r,-1);
  assert(ringEq(ringScale(rmul(L,R,r,C),cscale(croot(C,1),-1n)),A),"Gaussian limb identity");
  for(let t=1;t<=3;t++)for(let i=0;i<=t;i++)for(let j=0;j<=t;j++){let P=rmul(rpow(L,i,r,C),rpow(R,j,r,C),r,C),Q=ringScale(rmul(rpow(L,t-i,r,C),rpow(R,t-j,r,C),r,C),cpow(cscale(croot(C,1),-1n),t));
  assert(ringEq(rmul(P,Q,r,C),rpow(A,t,r,C)),"split factor product");modalCheck(P);modalCheck(Q);splitTests++;}
 }
}
// Integer determinant by fraction-free Bareiss elimination.
function det(A){A=A.map(a=>a.map(BigInt));let n=A.length,s=1n,prev=1n;if(n===0)return 1n;for(let k=0;k<n-1;k++){let i=k;while(i<n&&A[i][k]===0n)i++;if(i===n)return 0n;if(i!==k){[A[k],A[i]]=[A[i],A[k]];s=-s;}let pivot=A[k][k];for(let i=k+1;i<n;i++)for(let j=k+1;j<n;j++){let num=A[i][j]*pivot-A[i][k]*A[k][j];assert(num%prev===0n,"Bareiss exactness");A[i][j]=num/prev;}prev=pivot;for(let i=k+1;i<n;i++)A[i][k]=0n;}return s*A[n-1][n-1];}
function combinations(n,k){let a=[];function rec(v,l){if(v.length===k){a.push(v.slice());return;}for(let j=l;j<=n-(k-v.length);j++){v.push(j);rec(v,j+1);v.pop();}}rec([],0);return a;}
let minors=0,relationMatrices=0;
for(let a=1;a<=3;a++)for(let b=1;b<=3;b++)for(let t=1;t<=5;t++)for(let seed=0;seed<10;seed++){
 let T=a+b+1,r=[3,5,7,11,13,17,23,31,43,53][seed],E=Array.from({length:a},(_,i)=>mod(i*(seed+2)^3,r)),F=Array.from({length:b},(_,i)=>mod(i*(seed+3)^6,r)),terms=[];
 let vec=(i,j,k)=>Array.from({length:T},(_,u)=>u===i||u===a+j?1:u===T-1?k:0);
 for(let i=0;i<a;i++)for(let j=0;j<b;j++)terms.push([vec(i,j,0),mod(E[i]+F[j],r)]);
 for(let k=0;k<=t;k++){let v=Array(T).fill(0);v[T-1]=k;terms.push([v,mod(k,r)]);}
 let rows=[];for(let i=0;i<terms.length;i++)for(let j=i+1;j<terms.length;j++)if(terms[i][1]===terms[j][1]){let row=terms[i][0].map((v,k)=>v-terms[j][0][k]);assert(row.slice(0,T-1).reduce((s,x)=>s+x*x,0)<=4&&Math.abs(row[T-1])<=t,"row norm");rows.push(row);}
 // Sample all minors with up to 5 row choices via deterministic first/last subsets.
 for(let u=1;u<=Math.min(T,rows.length);u++){let rowsets=combinations(rows.length,u);if(rowsets.length>150)rowsets=rowsets.filter((_,i)=>i%Math.ceil(rowsets.length/150)===0);for(let I of rowsets)for(let J of combinations(T,u)){let v=abs(det(I.map(i=>J.map(j=>rows[i][j])))),bound=J.includes(T-1)?BigInt(u*t)*2n**BigInt(u-1):2n**BigInt(u);assert(v<=bound,"minor bound failure");minors++;}}
 relationMatrices++;
}
console.log(JSON.stringify({modalTests,productTests,splitTests,relationMatrices,minors},null,2));