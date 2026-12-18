// Run with Node.js. Checks the arithmetic identities behind the finite-log reductions.
// Finite checks only: not a proof of the asymptotic counting estimates.
const max=500, composite=new Uint8Array(max+1);
let rationalCases=0,factorialCases=0,nonsplitCases=0;
function pow(a,e,m){let r=1n;for(;e;e>>=1n,a=a*a%m)if(e&1n)r=r*a%m;return r;}
for(let p=3;p<=max;p+=2)if(!composite[p]){
  for(let j=p*p;j<=max;j+=2*p)composite[j]=1;
  const P=BigInt(p),Q=P*P,mod=(x,m=P)=>(x%m+m)%m;
  const q=x=>mod((pow(mod(x,Q),P-1n,Q)-1n)/P);
  const inv=Array.from({length:p},(_,i)=>i?pow(BigInt(i),P-2n,P):0n);
  const flog=x=>{x=mod(x);let s=0n;for(let i=p-1;i>0;i--)s=mod((s+inv[i])*x);return s;};
  for(const d of [2n,3n,5n])if(mod(d)!==0n&&pow(d,(P-1n)/2n,P)===P-1n){
    nonsplitCases++;
    // Coordinates in the quadratic unramified ring: a+b*sqrt(d).
    const mul=(u,v,m)=>[mod(u[0]*v[0]+d*u[1]*v[1],m),mod(u[0]*v[1]+u[1]*v[0],m)];
    const rpow=(u,e,m)=>{let r=[1n,0n];for(;e;e>>=1n,u=mul(u,u,m))if(e&1n)r=mul(r,u,m);return r;};
    const qsig=u=>{
      const s=[u[0],-u[1]],up=rpow(u,P,Q);
      const num=[mod(up[0]-s[0],Q)/P,mod(up[1]-s[1],Q)/P];
      const invNorm=inv[Number(mod(s[0]*s[0]-d*s[1]*s[1]))];
      return mul(num,[invNorm*s[0],-invNorm*s[1]],P);
    };
    const rflog=u=>{let r=[0n,0n];for(let i=p-1;i>0;i--)r=mul([r[0]+inv[i],r[1]],u,P);return r;};
    const qa=qsig([0n,1n]);
    for(let j=1;j<p;j++){
      const z=BigInt(j),plus=[z,1n],minus=[z,-1n];
      const U=qsig(plus),V=qsig(minus);
      if(mod(U[0]+V[0])!==q(z*z-d)||mod(U[1]+V[1])!==0n)throw Error("quotient product");
      const lhs=mul([z,-1n],U,P), rhs1=mul([0n,-1n],qa,P);
      const rhs2=mul([0n,1n],rflog([0n,-z*inv[Number(d%P)]]),P);
      if(lhs[0]!==mod(z*q(z)+rhs1[0]+rhs2[0])||lhs[1]!==mod(rhs1[1]+rhs2[1]))throw Error("Frobenius quotient");
      rationalCases++;
    }
  }
  for(let h=2;h<=Math.min(p-2,8);h++)for(let j=1;j<=p-h;j++){
    let alpha=1n,beta=0n,lhs=0n;const z=BigInt(j);
    for(let i=0;i<h;i++){
      const a=BigInt(i);lhs+=q(z+a);
      if(i){const v=inv[j+i];alpha+=z*v;beta+=a*v*(q(a)-flog(-z*inv[i]));}
    }
    if(mod(lhs-alpha*q(z)-beta))throw Error("factorial short-product formula");
    factorialCases++;
  }
}
console.log({max,rationalCases,factorialCases,nonsplitCases});
