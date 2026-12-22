// Reproduce rigorous cube-density bounds; run `node factorial-weighted-cube-density.js`.
// Proof and analytic tail bound: proofs/factorial-weighted-all-tier-densities.md.
// All probability and endpoint arithmetic uses BigInt; no floating-point decisions.
const comb=(()=>{

const C=60; const P=[];
for(let p=2;p<=C;p++)if(P.every(q=>p%q))P.push(p);
const R=Array.from({length:C+1},(_,a)=>P.map(p=>{let t=a,e=0;while(t=Math.floor(t/p))e+=t;return e%3}));
const kernels=(s)=>{
 let map=new Map;
 for(let a=2;a<=C;a++)for(let h=1;h<=2;h++){
  let vec=R[a].map(e=>e*h%3);map.set(vec.join(""),vec);
  if(s===2)for(let b=2;b<a;b++){
   let vec=R[a].map((e,j)=>(e+R[b][j])*h%3);map.set(vec.join(""),vec);
  }
 }
 return [...map.values()].map(v=>({v,K:v.reduce((n,e,i)=>n*BigInt(P[i])**BigInt(e),1n)}));
};
function evalModel(s){
 const ks=kernels(s),max=P.map(()=>2);
 for(const {K,v} of ks)for(let i=0;i<P.length;i++)if(v[i] && BigInt(P[i])**3n>K)max[i]=Math.min(max[i],2-v[i]);
 const stride=P.map(()=>0);let size=1;for(let i=0;i<P.length;i++){stride[i]=size;size*=max[i]+1}
 const marks=new Uint8Array(size);
 for(const {K,v} of ks){
   const inds=[];for(let i=0;i<P.length;i++)if(v[i]&&3-v[i]<=max[i])inds.push(i);
   const rec=(j,G,index)=>{
      if(G**3n>K){marks[index]=1;return;}
      if(j===inds.length)return;
      let i=inds[j];rec(j+1,G,index);
      rec(j+1,G*BigInt(P[i]),index+(3-v[i])*stride[i]);
   };
   rec(0,1n,0);
 }
 // upward propagation along each axis
 for(let i=0;i<P.length;i++){
    let t=stride[i],dim=max[i]+1,block=t*dim;
    for(let z=0;z<size;z+=block)for(let e=1;e<dim;e++)for(let j=0;j<t;j++)if(marks[z+(e-1)*t+j])marks[z+e*t+j]=1;
 }
 // exact sum via dynamic recursion; leaf only if survival
 const weights=P.map((p,i)=>Array.from({length:max[i]+1},(_,j)=>BigInt(p)**BigInt(2-j)));
 let sum=0n, survivors=0;
 const rec=(i,idx,wt)=>{
   if(i===P.length){if(!marks[idx]){sum+=wt;survivors++;}return}
   for(let e=0;e<=max[i];e++)rec(i+1,idx+e*stride[i],wt*weights[i][e]);
 };
 rec(0,0,1n);
 const denom=P.reduce((x,p)=>x*BigInt(p*p+p+1),1n), capNum=weights.reduce((x,ws)=>x*ws.reduce((a,b)=>a+b,0n),1n);
 return {s,max,size,survivors,num:String(sum),denom:String(denom),capNum:String(capNum)};
}
const finiteAns=[evalModel(1),evalModel(2)];
return {P,ans:finiteAns};

})();
const tailAns=(()=>{

const scale=10n**35n, A=1000, cutoff=220;
const P=[];for(let p=2;p<=A;p++)if(P.every(q=>p%q))P.push(p);
const R=Array.from({length:cutoff+1},(_,a)=>P.map(p=>{let e=0,t=a;while(t=Math.floor(t/p))e+=t;return e%3}));
function ceilCubeRootFrac(num,den){
 let lo=0n,hi=scale+1n;
 while(hi-lo>1n){let mid=(lo+hi)/2n;if(mid*mid*mid*den>=num)hi=mid;else lo=mid;}
 return hi;
}
function ceilDiv(a,b){return (a+b-1n)/b}
function tail(s){
 const caps=comb.ans[s-1].max;const beta=P.map((p,i)=>{
    let cap=caps[i]??2,pp=BigInt(p),den=0n,n1=0n,n2=0n;
    for(let v=0;v<=cap;v++){
      let wt=pp**BigInt(2-v);den+=wt;n1+=wt*(v>=2?pp:1n);n2+=wt*(v>=1?pp:1n)
    }
    return [scale,...[n1,n2].map((num,e)=>{
      const val=ceilCubeRootFrac((num*scale)**3n,den**3n*pp**BigInt(e+1));
      if(val>scale)throw Error("beta above1 "+p+" "+e);return val
    })];
 });
 let ev=0n,npat=0;
 for(let a=61;a<=cutoff;a++)for(let h=1;h<=2;h++){
   const add=b=>{
     let v=scale;
     for(let j=0;j<P.length&&P[j]<=a;j++){
       let e=(R[a][j]+(b?R[b][j]:0))*h%3;
       if(e)v=ceilDiv(v*beta[j][e],scale);
       if(v<=1n)break;
     }
     ev+=v;npat++;
   };
   add(0);
   if(s===2)for(let b=2;b<a;b++)add(b);
 }
 let coarse=0n;
 for(let a=cutoff+1;a<A;a++){
   let prod=scale;
   for(let j=0; j<P.length&&P[j]<=a;j++)if(2*P[j]>a){
       let z=beta[j][1]>beta[j][2]?beta[j][1]:beta[j][2];prod=ceilDiv(prod*z,scale);
   }
   coarse+=BigInt(s===1?2:2*(a-1))*prod;
 }
 // Beyond a>=1000: exact geometric upper bound 2*sum a*(22/25)^a < 10^-50.
 if(151100n*22n**1000n*10n**50n>=9n*25n**1000n)throw Error('infinite tail bound');
 // At scale 10^35 this rounds up to one unit.
 let tot=ev+coarse+1n,capNum=BigInt(comb.ans[s-1].capNum),den=BigInt(comb.ans[s-1].denom);
 const result=ceilDiv(tot*capNum,den);
 return {s,npat,detailed:String(ev),coarse:String(coarse),total_cond:String(tot),unconditional_scaled:String(result),scale:String(scale),};
}
return [tail(1),tail(2)];

})();

const T=tailAns,S=10n**35n;
const ceil=(a,b)=>(a+b-1n)/b;
const N=100000n;let zl=0n,zh=0n;
for(let k=1n;k<=N;k++){const f=k*k*k;zl+=S/f;zh+=ceil(S,f);}
zl+=S/(2n*(N+1n)*(N+1n));zh+=ceil(S,2n*N*N);
const q=comb.ans.map((a,i)=>{
 const den=BigInt(a.denom),num=BigInt(a.num);
 return [num*S/den-BigInt(T[i].unconditional_scaled),ceil(num*S,den)]
});
const f=(a,b)=>a*S/b;const up=(a,b)=>ceil(a*S,b);
const invl=f(S,zh),invh=up(S,zl);
const lower=[S-invh,f(S-q[0][1],zh),f(q[0][0]-q[1][1],zh),f(q[1][0],zh)];
const upper=[S-invl,up(S-q[0][0],zl),up(q[0][1]-q[1][0],zl),up(q[1][1],zl)];
const out=lower.map((l,i)=>[String(l/10n**27n),String(ceil(upper[i],10n**27n))]);
const expected=[["16809262","16809263"],["53120679","53120703"],["9658120","9660332"],["20409726","20411915"]];
if(JSON.stringify(out)!==JSON.stringify(expected))throw Error("density intervals differ");
if(comb.ans[0].survivors!==198719||comb.ans[1].survivors!==8102)throw Error("survivor counts differ");
if(comb.ans[0].num!=="8310069791482779615552601467223840150528740"||comb.ans[1].num!=="5640974597464708270682226232117641713470200")throw Error("finite probability differs");
console.log(JSON.stringify({finite:comb,tail:T,zeta:[String(zl),String(zh)],intervalScale1e8:out},null,2));
