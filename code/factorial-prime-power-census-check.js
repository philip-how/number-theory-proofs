/* Runnable JS proof-of-semantics for the product/Hasse census. This uses
   deliberately NAIVE modular evaluation, not the fast KU implementation.
   Run with Node.js. The optional numerical argument sets the prime limit. */

function exactBlockSieve(p0,c0,H,stats={uncertain:0,positive:0,discard:0,spurious:0}) {
 const p=BigInt(p0), q=p*p, c=(BigInt(c0)%q+q)%q, out=[];
 function step(b,L){let z=1n;for(let j=1;j<=L;j++) z=z*BigInt(b+j)%q;return z;}
 function descend(b,L,A) {
  if(L===1){if((A+c)%q===0n)out.push(b);return;}
  let g=1n,D=0n,P=1n;
  for(let k=0;k<L;k++){
   const f=(A*P+c)%q;
   D=(D*f+g*P)%q;
   g=g*f%q;
   P=P*BigInt(b+k+1)%q;
  }
  if(g%p!==0n || (D%p!==0n && g!==0n)){stats.discard++;return;}
  if(D%p===0n){
   stats.uncertain++;
   let exact=0,Test=A;
   for(let k=0;k<L;k++){if((Test+c)%q===0n)exact++;Test=Test*BigInt(b+k+1)%q;}
   if(exact===0)stats.spurious++;
  }else stats.positive++;
  const l=L/2;
  descend(b,l,A);descend(b+l,l,A*step(b,l)%q);
 }
 let b=0,A=1n;
 for(;b+H<=p0;b+=H){descend(b,H,A);A=A*step(b,H)%q;}
 for(;b<p0;b++){if((A+c)%q===0n)out.push(b);A=A*BigInt(b+1)%q;}
 return out;
}
function fullScan(p0,c0){const q=BigInt(p0)**2n,c=BigInt(c0),out=[];let A=1n;for(let n=0;n<p0;n++){if((A+c)%q===0n)out.push(n);A=A*BigInt(n+1)%q;}return out;}

function dense(p,c,L) {
 const q=p*p, r=x=>(x%q+q)%q;
 let P=[1],F=[[1]];
 for(let k=0;k<L;k++){
   const G=Array.from({length:F.length+1},()=>[]);
   for(let i=0;i<F.length;i++)for(let j=0;j<F[i].length;j++){
      const v=F[i][j]||0;G[i][j]=r((G[i][j]||0)+c*v);
      for(let l=0;l<P.length;l++)G[i+1][j+l]=r((G[i+1][j+l]||0)+v*P[l]);
   }
   F=G;
   const Q=Array(P.length+1).fill(0);
   for(let j=0;j<P.length;j++){Q[j]=r(Q[j]+(k+1)*P[j]);Q[j+1]=r(Q[j+1]+P[j]);}P=Q;
 }
 return F;
}
function evalSplit(p,L,F,b,A){
 const q=p*p, B=[1],U=[1],V=[1], v=(()=>{let v=1;for(let i=0;i<L;i++)v=v*b%q;return v;})();
 for(let j=1;j<=L;j++){B.push(B[j-1]*b%q);U.push(U[j-1]*A%q);V.push(V[j-1]*v%q);}
 let Z=0,D=0;
 for(let j=0;j<F.length;j++)for(let i=0;i<F[j].length;i++){
   let z=(F[j][i]||0)*B[i%L]%q*V[Math.floor(i/L)]%q;
   Z=(Z+z*U[j])%q;
   if(j)D=(D+(z*j%q)*U[j-1])%q;
 }
 return [Z,D];
}
const N = typeof process !== 'undefined' && process.argv[2] ? Number(process.argv[2]) : 500, sieve=new Uint8Array(N+1), stats={uncertain:0,positive:0,discard:0,spurious:0};
for(let p=2;p*p<=N;p++)if(!sieve[p])for(let j=p*p;j<=N;j+=p)sieve[j]=1;
let checks=0;
for(let p=2;p<=N;p++)if(!sieve[p])for(const c of [-73,-5,-2,-1,1,2,5,73,p,-p])for(const H of [2,4,8,16,32]){
 const a=exactBlockSieve(p,c,H,stats), b=fullScan(p,c);
 if(a.join()!==b.join())throw Error(JSON.stringify({p,c,H,a,b})); checks++;
}
console.log({checks,stats, p11Plus:exactBlockSieve(11,1,8), p71Plus2:exactBlockSieve(71,2,8)});

function directProduct(p, c, L, b, A) {
  const q = p*p, mod = x => (x%q+q)%q;
  let P=1, F=1, D=0;
  for (let k=0;k<L;k++) {
    const f=mod(A*P+c);
    D=mod(D*f + F*P);
    F=mod(F*f);
    P=mod(P*(b+k+1));
  }
  return [F,D];
}
let splitChecks=0;
for (const p of [7,11,17,19,31,71,101,103,107,127])
 for (const c of [-5,-2,-1,1,2,5])
  for (const L of [2,4,8,16].filter(L=>L<=p)) {
   const F=dense(p,c,L);
   for (let b=0,A=1;b+L<=p;b++,A=(A*(b+1))%(p*p)) {
    const got=evalSplit(p,L,F,b,A), expected=directProduct(p,c,L,b,A);
    if (got.join()!==expected.join()) throw new Error(JSON.stringify({p,c,L,b,A,got,expected}));
    splitChecks++;
   }
  }
console.log({splitChecks});
