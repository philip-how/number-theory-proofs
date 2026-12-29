// Exact BigInt reference check for the p-fiber polynomial discriminant.
// No floating point, no factorization: Sylvester resultant via Bareiss.
"use strict";
function trim(a){while(a.length&&a.at(-1)===0n)a.pop();return a}
function add(a,b){return trim(Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]??0n)+(b[i]??0n)))}
function mul(a,b){if(!a.length||!b.length)return [];const c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return trim(c)}
function scale(a,b){return trim(a.map(x=>x*b))}
function divmonic(a,b){a=a.slice();const q=Array(Math.max(0,a.length-b.length+1)).fill(0n);while(a.length>=b.length){const i=a.length-b.length,z=a.at(-1);q[i]=z;for(let j=0;j<b.length;j++)a[i+j]-=z*b[j];trim(a)}if(a.length)throw Error("nonexact division");return trim(q)}
function val(n,p){if(n===0n)throw Error("zero resultant");let v=0;while(n%p===0n){v++;n/=p}return v}
function det(a){const n=a.length;let v=1n,s=1n;for(let k=0;k<n-1;k++){if(a[k][k]===0n){let j=k+1;while(j<n&&a[j][k]===0n)j++;if(j===n)return 0n;[a[k],a[j]]=[a[j],a[k]];s=-s}const q=a[k][k];for(let i=k+1;i<n;i++){for(let j=k+1;j<n;j++){const z=a[i][j]*q-a[i][k]*a[k][j];if(z%v!==0n)throw Error("Bareiss nonexact");a[i][j]=z/v}a[i][k]=0n}v=q}return s*a[n-1][n-1]}
function resultant(f){const g=f.slice(1).map((x,i)=>x*BigInt(i+1)),n=f.length-1,m=g.length-1,a=Array.from({length:n+m},()=>Array(n+m).fill(0n));for(let i=0;i<m;i++)for(let j=0;j<=n;j++)a[i][i+j]=f[n-j];for(let i=0;i<n;i++)for(let j=0;j<=m;j++)a[m+i][i+j]=g[m-j];return det(a)}
function divisionFiber(p,B,N,A=0n){
 const C=[B,A,0n,1n]; // pair [polynomial, parity Y] where Y²=C
 function times(a,b){return [a[1]+b[1]===2?mul(mul(a[0],b[0]),C):mul(a[0],b[0]),(a[1]+b[1])%2]}
 function power(a,k){let t=[[1n],0];while(k--)t=times(t,a);return t}
 function minus(a,b){if(a[1]!==b[1])throw Error("parity");return [add(a[0],scale(b[0],-1n)),a[1]]}
 const memo=new Map([[0,[[],0]],[1,[[1n],0]],[2,[[2n],1]],[3,[[-A*A,12n*B,6n*A,0n,3n],0]],[4,[scale([-8n*B*B-A**3n,-4n*A*B,-5n*A*A,20n*B,5n*A,0n,1n],4n),1]]]);
 function P(k){
   if(memo.has(k))return memo.get(k);
   const m=k>>1;let t;
   if(k%2){t=minus(times(P(m+2),power(P(m),3)),times(P(m-1),power(P(m+1),3)))}
   else{const a=times(P(m),minus(times(P(m+2),power(P(m-1),2)),times(P(m-2),power(P(m+1),2))));if(a[1])throw Error("even numerator parity");const q=divmonic(a[0],C);t=[q.map(v=>{if(v%2n)throw Error("half");return v/2n}),1]}
   memo.set(k,t);return t
 }
 const D=power(P(p),2),prod=times(P(p-1),P(p+1));if(D[1]||prod[1])throw Error("not polynomial");
 return add(mul([-N,1n],D[0]),scale(prod[0],-1n));
}
const results=[];
for(const [p,maxh] of [[5,8],[7,5]])for(let h=1;h<=maxh;h++){
 const pp=BigInt(p),N=2n,B=pp**BigInt(h)-N**3n,f=divisionFiber(p,B,N);
 const v=val(resultant(f),pp),expect=p*p+(p*p-1)*h/2;
 if(v!==expect||f.length-1!==p*p||f.at(-1)!==1n)throw Error("test failed");
 results.push({p,h,B:String(B),degree:f.length-1,disc_v:v});
}
console.log(JSON.stringify(results,null,2));
console.log("PASS: "+results.length+" exact full division-fiber polynomial discriminants.");

// Signed global discriminant checks, including n=9 and non-Mordell curves.
const exactCases=[[3,0,1,0],[3,0,-3,2],[5,0,17,2],[5,0,117,2],[7,0,41,2],[7,0,335,2],[9,0,1,0],[3,-1,1,2],[5,-1,1,2],[7,2,1,2]];
for(const [n,a,b,N] of exactCases){
 const nn=BigInt(n),Q=nn*nn,m=Q-1n,A=BigInt(a),B=BigInt(b),X=BigInt(N),C=X**3n+A*X+B;
 let D=resultant(divisionFiber(n,B,X,A));if((Q*m/2n)%2n)D=-D;
 let delta=-16n*(4n*A**3n+27n*B*B);if(delta<0n)delta=-delta;
 const formula=(n%4===1?1n:-1n)*2n**m*nn**Q*delta**(m*(2n*Q-3n)/12n)*C**(m/2n);
 if(D!==formula)throw Error("signed global discriminant mismatch");
}
console.log("PASS: "+exactCases.length+" complete signed global discriminants, including n=9 and general short curves.");

const evenCases=[[2,0,3,2],[4,0,3,2],[6,0,3,2],[2,-1,0,2],[4,-1,0,2],[6,-1,0,2]];
for(const [n,a,b,N] of evenCases){const nn=BigInt(n),Q=nn*nn,m=Q-1n,A=BigInt(a),B=BigInt(b),X=BigInt(N),C=X**3n+A*X+B;let D=resultant(divisionFiber(n,B,X,A));if((Q*m/2n)%2n)D=-D;let delta=-16n*(4n*A**3n+27n*B*B);const formula=2n**Q*nn**Q*delta**(Q*(2n*Q-5n)/12n)*C**(Q/2n);if(D!==formula)throw Error("even signed discr mismatch "+n+" "+a+" "+b)}
console.log("PASS: "+evenCases.length+" complete signed even multiplication discriminants, both signs of elliptic discriminant.");
