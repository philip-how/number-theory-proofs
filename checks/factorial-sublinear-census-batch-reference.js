// Exact batched constant target reference; naive backend, not KU benchmark.
// PASS 570 runs, 136098 encoded block checks, 124 true target-indexed outputs,
// 1162026 brute row-target comparisons, including zeros and repeated mod-p groups.

function mul(A,B,R){const C=Array(A.length+B.length-1).fill(0n);for(let i=0;i<A.length;i++)for(let j=0;j<B.length;j++)C[i+j]=(C[i+j]+A[i]*B[j])%R;return C;}
function ev(A,x,R){let y=0n;for(let i=A.length-1;i>=0;i--)y=(y*x+A[i])%R;return y;}
function powers(x,n,R){let a=[1n];for(let i=1;i<=n;i++)a.push(a[i-1]*x%R);return a;}
function modpow(a,b,p){let v=1n;while(b){if(b&1n)v=v*a%p;a=a*a%p;b>>=1n}return v}
function buildG(h,p){let P=[1n],G=[[1n]];for(let j=0;j<h;j++){let T=Array.from({length:G.length+1},()=>[]);for(let k=0;k<G.length;k++){let U=G[k],V=mul(G[k],P,p);for(let i=0;i<U.length;i++)T[k][i]=((T[k][i]||0n)+U[i])%p;for(let i=0;i<V.length;i++)T[k+1][i]=((T[k+1][i]||0n)+V[i])%p;}G=T;P=mul(P,[BigInt(j+1)%p,1n],p);}return G}
function buildP(h,R){let P=[1n];for(let j=1;j<=h;j++)P=mul(P,[BigInt(j)%R,1n],R);return P}
function tri(G,h,a,f,R){let d=h+1,U=powers(a,d,R),V=powers(U[d],d,R),Y=powers(f,d,R),ans=0n;for(let j=0;j<G.length;j++)for(let i=0;i<G[j].length;i++)ans=(ans+(G[j][i]||0n)*U[i%d]*V[Math.floor(i/d)]*Y[j])%R;return ans;}
function scan(p0,N,cs,e,h){let p=BigInt(p0),R=p**BigInt(e),c=cs.map(v=>(BigInt(v)%R+R)%R),groups=new Map(),inv=new Map(),cache=new Map(),pCache=new Map(),st=[],ans=[],checks=0,fac=[1n];for(let n=1;n<N;n++)fac.push(fac[n-1]*BigInt(n)%R);for(let i=0;i<c.length;i++){let u=c[i]%p;if(u===0n)continue;if(!groups.has(u)){groups.set(u,[]);inv.set(u,modpow(u,p-2n,p));}groups.get(u).push(i)}
const G=s=>{if(!cache.has(s))cache.set(s,buildG(s,p));return cache.get(s)};
const P=s=>{if(!pCache.has(s))pCache.set(s,buildP(s,R));return pCache.get(s)};
function check(a,f,s,u){if(f!==fac[a])throw Error("bad start");let g=tri(G(s),s,BigInt(a)%p,(f%p)*inv.get(u)%p,p),direct=1n;for(let j=0;j<s;j++)direct=direct*((fac[a+j]%p)*inv.get(u)+1n)%p;if(g!==direct)throw Error("bad block");checks++;return g===0n;}
let z=1n,K=Math.floor(N/h);for(let k=0;k<K;k++){let a=k*h;for(let u of groups.keys())if(check(a,z,h,u))st.push([a,z,u]);z=z*ev(P(h),BigInt(a),R)%R;}
for(let a=K*h;a<N;a++){if(z!==fac[a])throw Error("bad tail");for(let i=0;i<c.length;i++)if((z+c[i])%R===0n)ans.push(a+":"+i);z=z*BigInt(a+1)%R;}
for(let s=h/2;s>=1;s/=2){let nxt=[];for(let [a,f,u] of st){if(check(a,f,s,u))nxt.push([a,f,u]);let b=a+s,g=f*ev(P(s),BigInt(a),R)%R;if(check(b,g,s,u))nxt.push([b,g,u]);}st=nxt;}
for(let [a,f,u] of st)for(let i of groups.get(u))if((f+c[i])%R===0n)ans.push(a+":"+i);let brute=[];for(let n=0;n<N;n++)for(let i=0;i<c.length;i++)if((fac[n]+c[i])%R===0n)brute.push(n+":"+i);if(ans.sort().toString()!==brute.sort().toString())throw Error("bad output");return{checks,hits:ans.length};}
let B=500,sieve=new Uint8Array(B+1),count=0,checks=0,hits=0,rows=0,seed=9871;function rng(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed}
for(let q=2;q*q<=B;q++)if(!sieve[q])for(let k=q*q;k<=B;k+=q)sieve[k]=1;
for(let p=2;p<=B;p++)if(!sieve[p])for(let e of [2,3])for(let bcount of [1,4,10]){let N=p-(p%7===3?1:0),cs=Array.from({length:bcount},()=>rng()%(3*p)-p);cs.push(0,p,cs[0],cs[0]+p);let h=2**Math.floor(Math.log2(N*cs.length)/4);let r=scan(p,N,cs,e,h);count++;checks+=r.checks;hits+=r.hits;rows+=N*cs.length}console.log({count,checks,hits,rows,status:"PASS"});
