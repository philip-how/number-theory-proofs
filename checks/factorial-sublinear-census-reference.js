// Reference exact algorithm test; naive polynomial/evaluation backend, not asymptotic KU.
// Observed PASS: 5526 runs, 1,290,668 exact block checks, 2 aggregate false-positive flags,
// 4,383 true outputs across depths and targets, 5,091,906 brute physical rows.

function mul(A,B,R){const C=Array(A.length+B.length-1).fill(0n);for(let i=0;i<A.length;i++)for(let j=0;j<B.length;j++)C[i+j]=(C[i+j]+A[i]*B[j])%R;return C;}
function ev(A,x,R){let y=0n;for(let i=A.length-1;i>=0;i--)y=(y*x+A[i])%R;return y;}
function powers(x,n,R){let a=[1n];for(let i=1;i<=n;i++)a.push(a[i-1]*x%R);return a;}
function build(h,c,R){let P=[1n],G=[[1n]];
for(let j=0;j<h;j++){let T=Array.from({length:G.length+1},()=>[]);for(let k=0;k<G.length;k++){
let U=G[k].map(v=>v*c%R),V=mul(G[k],P,R);for(let i=0;i<U.length;i++)T[k][i]=((T[k][i]||0n)+U[i])%R;for(let i=0;i<V.length;i++)T[k+1][i]=((T[k+1][i]||0n)+V[i])%R;}
G=T;P=mul(P,[BigInt(j+1)%R,1n],R);}return {P,G};}
function tri(G,h,a,f,R){let d=h+1,U=powers(a,d,R),V=powers(U[d],d,R),Y=powers(f,d,R),ans=0n;
for(let j=0;j<G.length;j++)for(let i=0;i<G[j].length;i++)ans=(ans+(G[j][i]||0n)*U[i%d]*V[Math.floor(i/d)]*Y[j])%R;return ans;}
function scan(p,N,c,e,h){let R=BigInt(p)**BigInt(e),cc=(BigInt(c)%R+R)%R,cache=new Map(),all=[],q=1n,st=[],ans=[],checks=0,falsePos=0;
for(let a=0;a<N;a++){all.push(q);q=q*BigInt(a+1)%R;}
const get=s=>{if(!cache.has(s))cache.set(s,build(s,cc,R));return cache.get(s)};
function check(a,f,s){if(f!==all[a])throw Error("bad start");let G=get(s).G,g=tri(G,s,BigInt(a),f,R),direct=1n;for(let j=0;j<s;j++)direct=direct*(all[a+j]+cc)%R;if(g!==direct)throw Error("bad encoding");checks++;if(g===0n){if(!all.slice(a,a+s).some(v=>(v+cc)%R===0n))falsePos++;return true;}return false;}
q=1n;let K=Math.floor(N/h);for(let k=0;k<K;k++){let a=k*h;if(check(a,q,h))st.push([a,q]);q=q*ev(get(h).P,BigInt(a),R)%R;}
for(let a=K*h;a<N;a++){if(q!==all[a])throw Error("bad tail");if((q+cc)%R===0n)ans.push(a);q=q*BigInt(a+1)%R;}
for(let s=h/2;s>=1;s/=2){let nxt=[];for(let [a,f] of st){if(check(a,f,s))nxt.push([a,f]);let b=a+s,g=f*ev(get(s).P,BigInt(a),R)%R;if(check(b,g,s))nxt.push([b,g]);}st=nxt;}
ans.push(...st.map(x=>x[0]));ans.sort((a,b)=>a-b);let brute=[];for(let n=0;n<N;n++)if((all[n]+cc)%R===0n)brute.push(n);if(ans.toString()!==brute.toString())throw Error("bad output");
return {checks,falsePos,hits:ans.length};}
let B=2000,sieve=new Uint8Array(B+1),count=0,checks=0,falsePos=0,hits=0,rows=0;for(let q=2;q*q<=B;q++)if(!sieve[q])for(let k=q*q;k<=B;k+=q)sieve[k]=1;
for(let p=2;p<=B;p++)if(!sieve[p])for(let c of [-3,-1,1,2,3,5])for(let e of [1,2,3]){let N=p-(p%7===3?1:0),h=2**Math.floor(Math.log2(N)/4),r=scan(p,N,c,e,h);count++;checks+=r.checks;falsePos+=r.falsePos;hits+=r.hits;rows+=N;}
for(let p of [101,211,503,1009,2003,5003])for(let h of [8,16,32])for(let e of [2,3])for(let c of [-1,1]){let r=scan(p,p,c,e,h);count++;checks+=r.checks;falsePos+=r.falsePos;hits+=r.hits;rows+=p;}
console.log({count,checks,falsePos,hits,rows,status:"PASS"});
