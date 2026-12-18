'use strict';
// Rational verification of the lower bound on the cosine transform.
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a;}
function Q(a,b=1){a=BigInt(a);b=BigInt(b);let d=gcd(a,b);if(b<0n)d=-d;return [a/d,b/d];}
const add=(a,b)=>Q(a[0]*b[1]+a[1]*b[0],a[1]*b[1]),sub=(a,b)=>add(a,[-b[0],b[1]]),
  mul=(a,b)=>Q(a[0]*b[0],a[1]*b[1]),div=(a,b)=>Q(a[0]*b[1],a[1]*b[0]),
  lt=(a,b)=>a[0]*b[1]<b[0]*a[1];
const D=10n**14n,F=10n**24n, logs=new Map([[1,0n],[7,194591014905531n],[17,283321334405621n],[23,313549421592914n]]);
for(const [x,L] of logs)if(x>1){
 const r=Q(x-1,x+1),r2=mul(r,r);let u=r,s=Q(0);
 for(let j=0;j<201;j++){s=add(s,div(mul(Q(2),u),Q(2*j+1)));u=mul(u,r2);}
 const tail=div(mul(Q(2),u),mul(Q(403),sub(Q(1),r2)));
 if(!lt(Q(L-1n,D),s)||!lt(add(s,tail),Q(L+1n,D)))throw Error('log bracket');
}
function sc(j,x){
 const a=BigInt(j)*logs.get(x)*F/(200n*D*16n);
 let c=F,s=a,tc=c,ts=s;
 for(let n=1;n<=18;n++){
   tc=-tc*a*a/(F*F*BigInt((2*n-1)*(2*n)));
   ts=-ts*a*a/(F*F*BigInt((2*n)*(2*n+1)));
   c+=tc;s+=ts;
 }
 for(let k=0;k<4;k++) [c,s]=[(c*c-s*s)/F,2n*c*s/F];
 return [c,s];
}
let min=Q(1),where=0;
for(let j=0;j<=1200;j++){
 const map=new Map([...logs.keys()].map(x=>[x,sc(j,x)]));
 const value=(k,x)=>{
  const [c,s]=map.get(x);
  return Q((-200n*BigInt(k)*c+BigInt(j)*s)*200n,
   F*BigInt(x)**BigInt(k)*(40000n*BigInt(k*k)+BigInt(j*j)));
 };
 const int=(k,a,b)=>sub(value(k,b),value(k,a));
 let C=sub(int(1,1,7),int(2,1,7));
 C=add(C,mul(Q(6),int(2,7,17)));
 C=add(C,sub(mul(Q(23),int(2,17,23)),int(1,17,23)));
 if(lt(C,Q(-774399999n,10000000000n)))throw Error('grid lower bound fails at '+j);
 if(lt(C,min)){min=C;where=j;}
}
console.log({gridPoints:1201,minimumFrequencyIndex:where,minimumApprox:Number(min[0])/Number(min[1]),
  harmonicBound:Number(289/1656)/(Number(1152/2737)+.07746)});
