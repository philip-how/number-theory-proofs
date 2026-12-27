'use strict';
const mod=(x,m)=>((x%m)+m)%m;
function pow(x,n,m){x=mod(x,m);let z=1n;for(;n;n>>=1n,x=x*x%m)if(n&1n)z=z*x%m;return z;}
function inv(x,m){x=mod(x,m);let a=m,b=x,u=0n,v=1n;while(b){let q=a/b;[a,b]=[b,a-q*b];[u,v]=[v,u-q*v];}if(a!==1n)throw Error("nonunit");return mod(u,m);}
function assert(b,m){if(!b)throw Error(m);}
function prime(n){if(n<2)return false;for(let j=2;j*j<=n;j++)if(n%j===0)return false;return true;}
function ord(p){let a=1,d=0;do{a=a*2%p;d++;}while(a!==1);return d;}
function color(d){let C=1;while(d%2===0){C*=2;d/=2;}return [C,d];}
function primitiveRoot(p){let d=p-1,x=d,fs=[];for(let j=2;j*j<=x;j++)if(x%j===0){fs.push(j);while(x%j===0)x/=j;}if(x>1)fs.push(x);for(let g=2;g<p;g++)if(fs.every(q=>pow(BigInt(g),BigInt(d/q),BigInt(p))!==1n))return BigInt(g);throw Error("root");}
function fullRoots(p,k,h){let P=BigInt(p),Q=P**BigInt(h),g=primitiveRoot(p);g=pow(g,BigInt((p-1)/k),P);g=pow(g,P**BigInt(h-1),Q);assert(pow(g,BigInt(k),Q)===1n,"Teich root");return Array.from({length:k},(_,i)=>pow(g,BigInt(i),Q));}
let orientationChecks=0,coeffChecks=0,markerChecks=0,collisionChecks=0,certChecks=0,integralCertChecks=0,numeratorNormChecks=0,skipRamified=0,cases=[];
function runCase({p,C,r,h,base,kind}){
 let P=BigInt(p),Q=P**BigInt(h),phi=C/2,A0=BigInt(base),Urs=fullRoots(p,C,h).filter((u,i)=>i%2===1),Zrs=fullRoots(p,r,h);
 assert(pow(A0,BigInt(C*r),Q)===1n&&pow(A0,BigInt(C*r),Q*P)!==1n,"exact owner depth diagnostic");
 assert(Urs.length===phi&&Zrs.length===r,"roots");
 let all=[],owners=[];
 for(let ind=0;ind<Urs.length;ind++){
  let U=Urs[ind],a=mod(A0*inv(U,Q),Q),owner=pow(a,BigInt(r),P)===1n;
  if(owner){owners.push(ind);assert(pow(a,BigInt(r),Q)===1n&&a!==1n,"owning root");}
  let vals=Zrs.map((z,j)=>z===1n?BigInt(13+ind):owner&&z===a?BigInt(27+ind):inv(z-a,Q)); // B'=-U B
  let coeff=Array.from({length:r},(_,j)=>mod(-inv(U*BigInt(r),Q)*Zrs.reduce((s,z,i)=>s+vals[i]*inv(pow(z,BigInt(j),Q),Q),0n),Q));
  if(owner){
   let B1=vals[0],Ba=vals[Zrs.findIndex(z=>z===a)],C0=mod(-inv(U*BigInt(r),Q)*(B1-inv(1n-a,Q)),Q),C1=mod(-inv(A0*BigInt(r),Q),Q),nu=mod(a*Ba-BigInt((r-1)/2),Q);
   for(let j=0;j<r;j++){assert(coeff[j]===mod(C0+C1*(BigInt(j)+nu)*inv(pow(a,BigInt(j),Q),Q),Q),"owning coefficient formula");coeffChecks++;}
   let equal=0;for(let t=1;t<r;t++){let count=0;for(let j=0;j<r-t;j++)if(coeff[j]===coeff[j+t])count++;assert(count<=1,"difference collision");equal+=count;collisionChecks++;}
   assert(equal<=r-1,"total collisions");
  }else{
   assert(mod(pow(a,BigInt(r),Q)-1n,P)!==0n,"nonowning unit");
   // The difference a c_{j+1}-c_j must be constant for this inverse.
   let constant=mod(a*coeff[1]-coeff[0],Q);for(let j=0;j<r-1;j++){assert(mod(a*coeff[j+1]-coeff[j],Q)===constant,"nonowning coefficient formula");coeffChecks++;}
  }
  for(let j=1;j<r;j++){let z=Zrs[j],al=mod(A0-U*z,Q),val=mod(coeff.reduce((s,c,i)=>s+c*pow(z,BigInt(i),Q),0n),Q);assert(mod(al*al*val,Q)===al,"certificate residue");certChecks++;}
  all.push({U,a,coeff,owner});
  orientationChecks++;
 }
 assert(owners.length===1,"unique orientation");
 let ow=all[owners[0]],C1=mod(-inv(A0*BigInt(r),Q),Q);
 // CRT reconstruction of coefficients in the U basis.
 let basis=Array.from({length:r},(_,j)=>Array.from({length:phi},(_,i)=>mod(all.reduce((s,o)=>s+o.coeff[j]*inv(pow(o.U,BigInt(i),Q),Q),0n)*inv(BigInt(phi),Q),Q)));
 function mulUinv(v){ // U^{-1} in O_F with U^phi=-1
  return Array.from({length:phi},(_,i)=>i===phi-1?-v[0]:v[i+1]);
 }
 // Check the genuine integral coefficient certificate without relying on root evaluations.
 function multU(v){return Array.from({length:phi},(_,i)=>i===0?-v[phi-1]:v[i-1]);}
 function scale(v,t){return v.map(x=>x*t);}
 function plus(v,w){return v.map((x,i)=>x+w[i]);}
 function alphaMult(pol){return Array.from({length:r},(_,j)=>plus(scale(pol[j],A0),scale(multU(pol[(j+r-1)%r]),-1n)));}
 let target=Array.from({length:r},()=>Array(phi).fill(0n));target[0][0]=A0;
 target[1]=scale(multU([1n,...Array(phi-1).fill(0n)]),-1n);
 let diff=alphaMult(alphaMult(basis)).map((v,j)=>plus(target[j],scale(v,-1n)));
 let reduced=diff.map(v=>plus(v,scale(diff[r-1],-1n)));
 for(let row of reduced)for(let z of row){assert(z%Q===0n,"actual integral coefficient certificate");integralCertChecks++;}
 // Norm bound for the genuine numerator after cyclic rotations / fixed filters.
 function mulF(v,w){let out=Array(phi).fill(0n);for(let i=0;i<phi;i++)for(let j=0;j<phi;j++)out[(i+j)%phi]+=(i+j>=phi?-1n:1n)*v[i]*w[j];return out;}
 function det(A){A=A.map(v=>v.slice());let n=A.length,prev=1n,sign=1n;for(let k=0;k<n-1;k++){let i=k;while(i<n&&A[i][k]===0n)i++;if(i===n)return 0n;if(i!==k){[A[k],A[i]]=[A[i],A[k]];sign=-sign;}let pivot=A[k][k];for(let i=k+1;i<n;i++)for(let j=k+1;j<n;j++){let z=A[i][j]*pivot-A[i][k]*A[k][j];assert(z%prev===0n,"norm determinant exact division");A[i][j]=z/prev;}prev=pivot;for(let i=k+1;i<n;i++)A[i][k]=0n;}return sign*A[n-1][n-1];}
 function norm(v){let cs=Array.from({length:phi},(_,j)=>mulF(v,Array.from({length:phi},(_,i)=>i===j?1n:0n)));let n=det(Array.from({length:phi},(_,i)=>cs.map(z=>z[i])));return n<0n?-n:n;}
 let scalar=Array.from({length:phi},(_,i)=>i===0?A0:0n),U=multU([1n,...Array(phi-1).fill(0n)]),AU=plus(scalar,scale(U,-1n));
 if(norm(AU)%BigInt(r)!==0n){
  let N=Array(phi).fill(0n),uj=[1n,...Array(phi-1).fill(0n)];
  for(let j=0;j<r;j++){N=plus(N,scale(uj,A0**BigInt(r-1-j)));uj=multU(uj);}
  let Nnorm=norm(N);assert(Nnorm%Q===0n,"owner norm power must divide");
  let Acoeff=reduced.map(v=>v.map(z=>z/Q)),evalAt=poly=>{let z=Array(phi).fill(0n);for(let j=poly.length-1;j>=0;j--)z=plus(scale(mulUinv(z),A0),poly[j]);return z;};
  let poly=Acoeff;
  for(let filt=0;filt<3;filt++){
   if(filt)poly=poly.map((v,j)=>plus(v,scale(poly[(j+r-1)%r],-1n)));
   for(let shift of [0,1,Math.floor(r/2),r-1]){
    let rotated=Array.from({length:r},(_,i)=>poly[(i+shift)%r]),z=rotated[r-1];
    rotated=rotated.map(v=>plus(v,scale(z,-1n)));
    let n=norm(evalAt(rotated));assert(n>0n&&n%(Nnorm/Q)===0n,"numerator norm divisibility");numeratorNormChecks++;
   }
  }
 }else skipRamified++;
 let markers=[];
 for(let j=0;j<r-2;j++){
  let delta=basis[j+2].map((v,i)=>v-basis[j+1][i]),av=mulUinv(delta).map(v=>A0*v),v=av.map((z,i)=>mod(z-basis[j+1][i]+basis[j][i],Q));
  let val=mod(C1*(inv(ow.a,Q)-1n)*inv(pow(ow.a,BigInt(j),Q),Q),Q);
  for(let i=0;i<phi;i++){assert(v[i]===mod(val*inv(BigInt(phi)*pow(ow.U,BigInt(i),Q),Q),Q),"CRT marker coordinate");markerChecks++;}
  // Direct evaluation at all orientations: owning unit, nonowning zero.
  for(let o of all){let z=mod(v.reduce((s,c,i)=>s+c*pow(o.U,BigInt(i),Q),0n),Q);assert(z===(o.owner?val:0n),"CRT marker orientation");markerChecks++;}
  markers.push(v);
 }
 for(let j=0;j<markers.length-1;j++){let shifted=mulUinv(markers[j+1]).map(x=>A0*x);assert(shifted.every((z,i)=>mod(z-markers[j][i],Q)===0n),"rational p^h recurrence");markerChecks++;}
 cases.push({p,C,r,h,base:String(base),kind,orientations:phi,markers:markers.length});
}
let chosen=0;
for(let p=5;p<400;p+=2)if(prime(p)){
 let [C,r]=color(ord(p));if(C>=2&&r>=3&&prime(r)&&C<=32){runCase({p,C,r,h:1,base:2,kind:"ordinary-depth pseudo test"});
  let P=BigInt(p),Q=P*P,A0=pow(2n,P,Q);while(pow(A0,BigInt(C*r),Q*P)===1n)A0+=Q;
  runCase({p,C,r,h:2,base:A0,kind:"moving Teich base diagnostic"});
  if(++chosen>=8)break;
 }
}
for(let [p,C,r] of [[241,8,3],[353,8,11],[1217,8,19],[97,16,3],[673,16,3],[929,16,29],[193,32,3],[449,32,7],[2689,32,7]]){
 runCase({p,C,r,h:1,base:2,kind:"higher-color ordinary diagnostic"});
 let P=BigInt(p),Q=P*P,A0=pow(2n,P,Q);while(pow(A0,BigInt(C*r),Q*P)===1n)A0+=Q;
 runCase({p,C,r,h:2,base:A0,kind:"higher-color moving diagnostic"});
}
// Both are literal powers of two at the known actual Wieferich prime 1093,
// with smaller prime odd ranks (not native base-two prime ranks).
for(let [ex,r] of [[7,13],[13,7]])runCase({p:1093,C:4,r,h:2,base:2n**BigInt(ex),kind:"genuine W prime, derived base"});
console.log(JSON.stringify({orientationChecks,coeffChecks,markerChecks,collisionChecks,certChecks,integralCertChecks,numeratorNormChecks,skipRamified,cases},null,2));