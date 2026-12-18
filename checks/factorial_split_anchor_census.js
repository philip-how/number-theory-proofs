#!/usr/bin/env node
'use strict';
// Exact split-anchor reference census for the two documented dyads.
const mod=(a,n)=>(a%n+n)%n;
function sieve(N){let P=new Uint8Array(N+1);P.fill(1);P[0]=P[1]=0;for(let k=2;k*k<=N;k++)if(P[k])for(let j=k*k;j<=N;j+=k)P[j]=0;return P;}
function traces(X,P){let L=new Int32Array(2*X+1),B=new Int32Array(2*X+1),U=new Int32Array(2*X+1);
for(let l=1;l*l<=8*X;l++)if(l%3)for(let v=1+(l%2===0);l*l+27*v*v<=8*X;v+=2){let p=(l*l+27*v*v)/4;if(p>=X&&P[p]){let s=l%3===1?l:-l;if(L[p]&&L[p]!==s)throw Error('cubic duplicate');L[p]=s;}}
for(let b=2;b*b<2*X;b+=2)for(let a=1;a*a+b*b<=2*X;a+=2){let p=a*a+b*b;if(p>=X&&P[p]){if(B[p]&&B[p]!==b)throw Error('quartic duplicate');B[p]=b;}}
for(let y=2;2*y*y<2*X;y+=2)for(let x=1;x*x+2*y*y<=2*X;x+=2){let p=x*x+2*y*y;if(p>=X&&P[p]){if(U[p]&&U[p]!==x)throw Error('octic duplicate');U[p]=x;}}
for(let p=X;p<=2*X;p++)if(P[p]){if(p%3===1&&!L[p])throw Error('missing cubic');if(p%4===1&&!B[p])throw Error('missing quartic');if(p%8===1&&!U[p])throw Error('missing octic');}
return {L,B,U};}
function tree(A,prod=true){if(!A.length)return null;if(A.length===1)return {v:A[0].v,leaf:A[0]};let k=A.length>>1,l=tree(A.slice(0,k),prod),r=tree(A.slice(k),prod);return {v:l.v*r.v,l,r};}
function residues(t,u,visit){if(!t)return;u %= t.v;if(t.leaf)visit(t.leaf,u);else{residues(t.l,u,visit);residues(t.r,u,visit);}}
function enumerateMarked(leaves,ps,emit){let b=tree(leaves),mp=ps.map(p=>({v:BigInt(p),p}));function go(t,M){if(!M.length||!t)return;let mt=tree(M),hit=[];residues(mt,t.v,(q,r)=>{if(!r)hit.push(q)});if(!hit.length)return;if(t.leaf){for(let q of hit)emit(q.p,t.leaf.h);}else{go(t.l,hit);go(t.r,hit);}}go(b,mp);}
function listCandidates(X,H,P,T,which,emit){let map=new Map(),degree=which===3?3:2;
for(let p=X;p<=2*X;p++)if(P[p]&&T[p]){let l=map.get(T[p]);if(!l)map.set(T[p], l=[]);l.push(p);}
for(let [t,ps] of map){let M=ps.reduce((z,p)=>z*BigInt(p),1n),T=BigInt(which===3?t:2*t),A=1n,D=1n,E=1n,leaves=[];
for(let h=0;h<=H;h++){if(h){A=A*BigInt(which*h-1)%M;D=D*BigInt(which*(h-1)+1)%M;E=E*BigInt(which)%M;}let a=A**BigInt(degree)%M,d=D**BigInt(degree)%M,e=E**BigInt(degree)%M;
let f,b;if(which===3){f=mod(a*a-(T*e)**2n,M);b=mod(e*e-(T*d)**2n,M);}else{f=mod(a*a-(T*e)**2n,M);b=mod(e*e-(T*d)**2n,M);}
leaves.push({h,v:f});if(h)leaves.push({h:-h,v:b});
}enumerateMarked(leaves,ps,(p,h)=>emit(which,p,(p-1)/which+h,h));}}
function listOctic(X,H,P,T,emit){for(let p=X;p<=2*X;p++)if(P[p]&&T.U[p]){let m=(p-1)/8,b=T.B[p],x=T.U[p],x2=x*x%p;for(let j of [1,3]){let A=1,D=1,E=1;for(let h=0;h<=H;h++){if(h){A=A*(8*h-j)%p;D=D*(8*h-(8-j))%p;E=E*8%p;}let a=A*A%p;a=a*a%p;let d=D*D%p;d=d*d%p;let e=E*E%p;e=e*e%p;
let f1,f2,b1,b2;if(j===1){let T=8*b*x2%p;f1=a;f2=T*e%p;b1=e;b2=T*d%p;}else{let T=2*x2%p;f1=b*a%p;f2=T*e%p;b1=b*e%p;b2=T*d%p;}
if(f1===f2||f1+f2===p)emit(j===1?8:83,p,j*m+h,h);if(h&&(b1===b2||b1+b2===p))emit(j===1?8:83,p,j*m-h,-h);
}}}}
function residuesPrefixes(N,queries){const K=192,nBlocks=Math.floor(N/K),B=[];
for(let b=1;b<=nBlocks;b++){let v=1n;for(let j=(b-1)*K+1;j<=b*K;j++)v*=BigInt(j);B[b]=v;}
let nodes=[];function build(l,r){let t={l,r,qs:[]};if(l===r)t.v=B[l];else{let m=(l+r)>>1;t.lr=build(l,m);t.rr=build(m+1,r);t.v=t.lr.v*t.rr.v;}nodes.push(t);return t;}
let t=build(1,nBlocks);function cover(t,k,q){if(t.r<=k)t.qs.push(q);else if(t.l<=k){cover(t.lr,k,q);cover(t.rr,k,q);}}
let ans=queries.map(q=>{let k=Math.floor(q.n/K),v=1n;cover(t,k,q);for(let j=k*K+1;j<=q.n;j++)v=v*BigInt(j)%q.v;return v;});
for(let t of nodes)if(t.qs.length){let mt=tree(t.qs);residues(mt,t.v,(q,r)=>ans[q.i]=ans[q.i]*r%q.v);}
return ans;}
function scan(X,H){let P=sieve(2*X),tr=traces(X,P),qs=[],stats={},times={},start=Date.now();
function emit(which,p,n,h){if(n<0||n>=p)return;let qc={i:qs.length,v:BigInt(p)**2n,p,n,which,h};qs.push(qc);(stats[which]??={markers:0,realTame:0,squares:[],reflectedSquares:[]}).markers++;qs.push({...qc,i:qs.length,n:p-1-n,refl:true});}
listCandidates(X,H,P,tr.L,3,emit);times.cubic=Date.now()-start;listCandidates(X,H,P,tr.B,4,emit);times.quartic=Date.now()-start;listOctic(X,H,P,tr,emit);times.octic=Date.now()-start;
let ans=residuesPrefixes(2*X,qs);for(let q of qs){let r=ans[q.i],p=BigInt(q.p);if(r%p===1n||r%p===p-1n)if(!q.refl)stats[q.which].realTame++;if(r===1n||r===q.v-1n)stats[q.which][q.refl?'reflectedSquares':'squares'].push([q.p,q.n,q.h]);}times.final=Date.now()-start;
return {X,H,queries:qs.length,stats,times};}

if ((2*1200000)**2>Number.MAX_SAFE_INTEGER) throw Error('precision');
console.log(scan(500000,256));
console.log(scan(1200000,512));
