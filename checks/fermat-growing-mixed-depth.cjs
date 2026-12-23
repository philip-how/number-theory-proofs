// Exact modular sanity check for the growing mixed-depth spectrum.
const mod=(a,m)=>(a%m+m)%m;
const pow=(a,n,m)=>{let r=1n;a=mod(a,m);while(n){if(n&1n)r=r*a%m;a=a*a%m;n>>=1n}return r};
const inv=(a,m)=>{let [r,t,s,u]=[m,mod(a,m),0n,1n];while(t){let q=r/t;[r,t]=[t,r-q*t];[s,u]=[u,s-q*u]}if(r!==1n)throw Error("nonunit");return mod(s,m)};
const det=(A,M)=>{const n=A.length;if(!n)return 1n;let s=0n;for(let k=0;k<n;k++){let B=A.slice(1).map(row=>row.filter((_,i)=>i!==k));s=mod(s+(k%2?-1n:1n)*A[0][k]*det(B,M),M)}return s};
function vals(q,h,j,k,w,vadd){
  const L=j+k*w+vadd+2, M=q**BigInt(L);
  let d0=2;while(d0<1000*h*Math.log(2*h))d0*=2;
  let A=[],H=[], C=[];
  let chi=pow(2n,(q-1n)/2n,q)===1n?1n:-1n;
  let B=mod(chi*pow(2n,(q-1n)/2n,M),M);
  let m=q**BigInt(j-1),a=(m-1n)/(q-1n);
  let Y=pow(B,a,M),X=pow(B,a+m,M);
  for(let i=0;i<k;i++){
    let d=BigInt(d0)*(2n**BigInt(i)),Q=pow(2n,d/2n,M),G=[mod(1n+Q,M)];
    if(G[0]%q===0n)throw Error("nonunit polynomial constant");
    for(let z=1;z<=h;z++)G.push(mod(Q*pow(d,BigInt(z),M)*inv(Array.from({length:z},(_,a)=>BigInt(a+1)).reduce((x,y)=>x*y,1n),M),M));
    let Lco=[];
    // Coefficients of the logarithmic derivative g'(x)/g(x).
    for(let z=0;z<k;z++){
      let rhs=BigInt(z+1)*G[z+1];
      for(let t=1;t<=z;t++)rhs-=G[t]*Lco[z-t];
      Lco.push(mod(rhs*inv(G[0],M),M));
    }
    H.push(pow(G[0],BigInt(h),M));
    let fact=1n,row=[];for(let z=0;z<k;z++){if(z)fact*=BigInt(z);row.push(mod(H[i]*fact*Lco[z],M))}
    A.push(row);
    let g=t=>mod(1n+Q*pow(t,d,M),M);
    C.push(mod(g(X)*inv(g(Y),M),M));if(C[i]%q!==1n)throw Error("C not 1 mod q");
  }
  const D=det(A,M);if(D%q===0n)throw Error("determinant not unit");
  let P=1n;
  for(let i=0;i<k;i++){
     let v=mod(((i+k-1)%2?-1n:1n)*det(A.filter((_,l)=>l!==i).map(row=>row.slice(0,k-1)),M),M);
     let u=mod(v*H[i]*q**BigInt(vadd),M);P=P*pow(C[i],u,M)%M;
  }
  let n=P-1n,v=0;if(n===0n)throw Error("too deep");while(n%q===0n){v++;n/=q}
  if(v!==j-1+k*w+vadd)throw Error(`wrong ${q} h=${h} j=${j} k=${k} got ${v}`);
}
let count=0;
for(const q of [1009n,1093n,3511n,1000003n]){
 let w=1;while(pow(2n,q-1n,q**BigInt(w+1))===1n)w++;
 for(let h=1;h<=6;h++)for(let j=1;j<=4;j++)for(let k=1;k<=h;k++)for(let vadd=0;vadd<w;vadd++){
  vals(q,h,j,k,w,vadd);count++;
 }
}
if(count!==504)throw Error("wrong case count");
console.log("504 exact modular valuation checks passed");
