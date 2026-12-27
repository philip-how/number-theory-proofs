'use strict';
function assert(a,b){if(!a)throw Error(b);}
function prime(n){if(n<2)return false;for(let j=2;j*j<=n;j++)if(n%j===0)return false;return true;}
function order(p){let a=1,d=0;do{a=a*2%p;d++;}while(a!==1);return d;}
function bpow(a,n,p){let r=1n;for(;n;n>>=1n,a=a*a%p)if(n&1n)r=r*a%p;return r;}
function span(r,u,m){let a=[0,u%r,m%r].sort((a,b)=>a-b);return r-Math.max(a[1]-a[0],a[2]-a[1],r+a[0]-a[2]);}
function mod(x,n){return ((x%n)+n)%n;}
function universal(d,u,m){return d%2===0&&((u===0&&m===mod(d/2+1,d))||(m===0&&u===mod(d/2+1,d))||(u===mod(d/2-1,d)&&m===u));}
function residues(p,h,C,r){
 let d=C*r,P=BigInt(p)**BigInt(h),phi=C===1?1:C/2;
 let powers=[],map=new Map(),a=1n;
 for(let j=0;j<d;j++){powers.push(a);map.set(String(a),j);a=a*2n%P;}
 assert(a===1n&&map.size===d,"wrong lifted order");
 let hits=[],H=0;
 for(let j=1;j<=r&&BigInt(p)**BigInt(h)>6n**BigInt(phi)*2n**BigInt(2*j*phi);j++)H=j;
 let boxes=new Map(),nonuniv=0,minSpan=Infinity;
 for(let u=0;u<d;u++){let m=map.get(String(modBig(-1n-powers[u],P)));if(m===undefined)continue;hits.push([u,m]);let W=span(r,u,m);
  if(!universal(d,u,m)){nonuniv++;minSpan=Math.min(minSpan,W);assert(BigInt(p)**BigInt(h)<=3n**BigInt(phi)*2n**BigInt(W*phi),"circular span bound failed "+[p,h,C,r,u,m,W]);}
  if(H){let box=[Math.floor((u%r)/H),Math.floor((m%r)/H)].join(',');boxes.set(box,(boxes.get(box)||0)+1);}
 }
 let maxBox=0;for(let n of boxes.values())maxBox=Math.max(maxBox,n);
 assert(maxBox<=3*C*C,"box bound failure");
 if(hits.length===0)minSpan=null;
 return {p,h,C,r,d,count:hits.length,nonuniv,minSpan:Number.isFinite(minSpan)?minSpan:null,H,maxBox,hits};
}
function modBig(x,p){return ((x%p)+p)%p;}
let pairChecks=0,boxCases=0,rankCases=0,exactCases=0,highest=0,examples=[];
for(let p=3;p<3000;p+=2)if(prime(p)){
 let d=order(p),C=1,r=d;while(r%2===0){C*=2;r/=2;}
 let z=residues(p,1,C,r);pairChecks+=z.count;rankCases++;if(z.H)boxCases++;highest=Math.max(highest,z.maxBox);
 if(z.nonuniv===0)exactCases++;
}
for(let [p,d] of [[1093,364],[3511,1755]]){
 let C=1,r=d;while(r%2===0){C*=2;r/=2;}let z=residues(p,2,C,r);examples.push(z);
}
// Exact dyadic cyclotomic identity classification across small exponent/phase menus.
let identityTests=0,zeroIdentities=0;
for(let C of [1,2,4,8,16,32]){
 let phi=C===1?1:C/2;
 function term(t,c){let a=Array(phi).fill(0);a[c%phi]=(c>=phi&&C>1?-1:1)*2**t;return a;}
 for(let a=0;a<7;a++)for(let b=0;b<7;b++)for(let c0=0;c0<C;c0++)for(let c1=0;c1<C;c1++)for(let c2=0;c2<C;c2++){
  let z0=term(0,c0),z1=term(a,c1),z2=term(b,c2);
  if(z0.every((x,i)=>x+z1[i]+z2[i]===0)){zeroIdentities++;
   assert((a===0&&c0===c1&&b===1&&mod(c2-c0,C)===C/2)||(b===0&&c0===c2&&a===1&&mod(c1-c0,C)===C/2),"Unexpected exact identity");
   // The normalized first term has the minimum exponent zero. The two minimal
   // terms are necessarily among it and another term, so the third is exponent one.
  }
  identityTests++;
 }
}
console.log(JSON.stringify({rankCases,pairChecks,boxCases,highest,exactCases,identityTests,zeroIdentities,examples},null,2));