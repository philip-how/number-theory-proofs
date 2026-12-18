#!/usr/bin/env node
'use strict';
// Exact endpoint census prototype; see proofs/factorial-endpoint-batch-census.md.
const build=arr=>{if(!arr.length)return null;if(arr.length===1)return {v:arr[0].v,leaf:arr[0]};let k=arr.length>>1,l=build(arr.slice(0,k)),r=build(arr.slice(k));return {v:l.v*r.v,l,r}};
function rem(t,u,put){if(!t)return;u%=t.v;if(t.leaf)put(t.leaf,u);else {rem(t.l,u,put);rem(t.r,u,put);}}
function invmod(a,p){let r=p,z=a%p,u=0n,v=1n;while(z){let q=r/z;[r,z]=[z,r-q*z];[u,v]=[v,u-q*v];}if(r!==1n)throw Error('inverse');return (u%p+p)%p;}
function primes(X){let a=new Uint8Array(2*X+1);a.fill(1);for(let i=2;i*i<=2*X;i++)if(a[i])for(let j=i*i;j<=2*X;j+=i)a[j]=0;let p=[];for(let i=X;i<=2*X;i++)if(a[i])p.push(i);return p;}
function prefixResidues(X,ps){let nodes=[];function nt(l,r){let t={l,r,ps:[]};if(l===r)t.v=BigInt(l);else{let m=(l+r)>>1;t.a=nt(l,m);t.b=nt(m+1,r);t.v=t.a.v*t.b.v;}nodes.push(t);return t;}
let t=nt(1,2*X);function cover(t,n,p){if(t.r<=n)t.ps.push(p);else if(t.l<=n){cover(t.a,n,p);cover(t.b,n,p);}}
for(let p of ps)cover(t,p-1,p);let ans=new Map(ps.map(p=>[p,1n]));for(let t of nodes)if(t.ps.length){let r=build(t.ps.map(p=>({p,v:BigInt(p)**2n})));rem(r,t.v,({p,v},u)=>ans.set(p,ans.get(p)*u%v));}return ans;}
function check(X,S,c,verify=false){let ps=primes(X),Wp=prefixResidues(X,ps),f=1n,T=0n,A=[],F=[],Ts=[],nonzero=[],zero=[];
for(let s=0;s<=S;s++){let eps=c*(s%2?-1n:1n),a=eps*f-1n;A.push(a);F.push(f);Ts.push(T);if(a)nonzero.push({s,v:a>0n?a:-a});else zero.push(s);T=BigInt(s+1)*T+f;f*=BigInt(s+1);}
let root=build(nonzero),candidates=zero.map(s=>[s,ps]);
function hits(t,L){let tree=build(L.map(p=>({p,v:BigInt(p)}))),out=[];rem(tree,t.v,({p},u)=>{if(!u)out.push(p)});return out;}
function walk(t,L){if(!t||!L.length)return;let L1=hits(t,L);if(!L1.length)return;if(t.leaf)candidates.push([t.leaf.s,L1]);else{walk(t.l,L1);walk(t.r,L1);}}
walk(root,ps);let answer=new Set(),count=0;
for(let [s,L] of candidates){let moduli=build(L.map(q=>({q,v:BigInt(q)**2n})));let fr=new Map(),tr=new Map();rem(moduli,F[s],({q},u)=>fr.set(q,u));rem(moduli,Ts[s],({q},u)=>tr.set(q,u));
for(let q of L){count++;let p=BigInt(q),w=(Wp.get(q)+1n)/p,eps=c*(s%2?-1n:1n),f=fr.get(q),a=(eps*f-1n)% (p*p),H=tr.get(q)%p*invmod(f,p)%p;if(a%p)throw Error('false tame');if((w-H+a/p)%p===0n)answer.add(q+":"+s);}}
if(!verify)return [count,[...answer]];
let truth=new Set(),trueCount=0;for(let q of ps){let p=BigInt(q),p2=p*p,r=1n;for(let n=0;n<q;n++){if(n)r=r*BigInt(n)%p2;let s=q-1-n;if(s<=S){if((r+c)%p===0n)trueCount++;if((r+c)%p2===0n)truth.add(q+":"+s);}}}
if(trueCount!==count||truth.size!==answer.size||[...truth].some(x=>!answer.has(x)))throw Error('mismatch '+X+' '+S+' '+c);return [count,[...answer]];}
const inputs=process.argv.slice(2);
if(inputs.length===0 || inputs[0]==='--self-test'){
  const stats={tame:0,squares:0,tests:0};
  for(const X of [40,75,110,180,220,360,600,1100])
    for(const S of [Math.floor(Math.sqrt(X)),Math.floor(X**0.65)])
      for(const c of [1n,-1n,3n]){
        const [tame,owners]=check(X,S,c,true);
        stats.tame+=tame; stats.squares+=owners.length; stats.tests++;
      }
  console.log(JSON.stringify(stats,null,2));
}else{
  const [xx,ss,cc]=inputs;
  if(inputs.length!==3 || ![xx,ss,cc].every(x=>/^-?[0-9]+$/.test(x)))
    throw Error('Usage: node factorial_endpoint_batch_census.js X S c');
  const X=Number(xx), S=Number(ss), c=BigInt(cc);
  if(!(X>=3&&X<=2**28&&S>=0&&S<X&&c&&-BigInt(X)<c&&c<BigInt(X)))
    throw Error('Require 3 <= X <= 2^28, 0 <= S < X and 0 < abs(c) < X');
  const [tame,owners]=check(X,S,c);
  console.log(JSON.stringify({X,S,c:String(c),tame,owners:owners.map(key=>{
    const [p,s]=key.split(':').map(Number);
    return {p,s,n:p-1-s};
  }).sort((a,b)=>a.p-b.p||a.s-b.s)},null,2));
}
