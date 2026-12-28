let Q=10000;
function abs(x){return x<0n?-x:x}
function gcd(a,b){a=abs(a);b=abs(b);while(b){let r=a%b;a=b;b=r}return a}
function reduce(r){let g=0n;for(let x of r){g=gcd(g,x);if(g===1n)break}if(g>1n)for(let i=0;i<r.length;i++)r[i]/=g}
function evalExact(c,h,mu,rho,M,A,Bcut,mz,mr,masks=null){
 let x=c-3*(mu+rho)/2, kappa=x+rho, d=2*Q+2*h-kappa,e=2*(Q+mu),mon=[];
 for(let j=0;2*j<=M;j++)for(let i=0;i+2*j<=M;i++)mon.push([i,j]);
 let terms=mon.slice().sort(([a,b],[x,y])=>a*d+b*e-x*d-y*e||a-x||b-y),map=new Map;
 terms.forEach(([a,b],i)=>map.set(a+','+b,i));
 let ws=terms.map(([a,b])=>a*d+b*e),piv=[],omega=0,cost=0,N=0;
 for(let [i,j] of mon){
  let k0=Math.max(0,mz-2*j,mr-j);
  if(masks ? (((masks[j] >> BigInt(i)) & 1n) === 0n) : (i+k0>A||i+j<Bcut||i+k0+2*j>M))continue;
  N++;cost+=M*h+(i+k0)*(Q+mu)+(2*Q+2*mu-x)*j-mz*mu-mr*rho;
  let r=Array(mon.length).fill(0n);r[map.get(i+',0')]=1n;
  for(let z=0;z<k0;z++){
   let s=Array(mon.length).fill(0n);
   for(let k=0;k<r.length;k++)if(r[k]){let [a,b]=terms[k];s[map.get(a+','+b)]+=r[k];s[map.get((a+1)+','+b)]+=r[k];}r=s;
  }
  for(let z=0;z<j;z++){
   let s=Array(mon.length).fill(0n);
   for(let k=0;k<r.length;k++)if(r[k]){
    let [a,b]=terms[k];
    for(let [x,y,v] of [[a+2,b,1n],[a+1,b,2n],[a,b+1,-1n]])
     s[map.get(x+','+y)]+=r[k]*v;
   }
   r=s;
  }
  let done=false;
  for(let k=0;k<r.length;k++)if(r[k]){
   if(piv[k]){
    let a=piv[k][k],b=r[k],g=gcd(a,b);a/=g;b/=g;
    for(let l=k;l<r.length;l++)r[l]=r[l]*a-piv[k][l]*b;
    reduce(r);
   }else{reduce(r);piv[k]=r;omega+=ws[k];done=true;break}
  }
  if(!done)throw Error('rank');
 }
 return {F:cost-omega,N};
}

const cases=[
 {c:17400,tail:100,M:32,A:12,B:11,mz:0,mr:0,N:113,expected:[-2580000,-2502000,-2528100,-317200,-251700,-271200,-263200,-159200,-195700]},
 {c:16500,tail:6000,M:24,A:12,B:8,mz:8,mr:0,N:74,regular:true,expected:[-800000,-944000,-276000,-539000,-59000,-104000]},
 {c:16450,tail:6000,M:24,A:14,B:8,mz:6,mr:4,N:90,expected:[-960000,-1236000,-1394000,-236300,-673900,-774000,-17500,-142700,-304700]}
];
for(const a of cases){
 let result=[];
 for(const [c,h] of [[15000,0],[a.c,0],[a.c,a.c-15000]])
  for(const [mu,rho] of a.regular?[[0,0],[a.tail,0]]:[[0,0],[a.tail,0],[0,a.tail]]){
   const r=evalExact(c,h,mu,rho,a.M,a.A,a.B,a.mz,a.mr);
   if(r.N!==a.N)throw Error('rank or menu size');
   result.push(r.F);
  }
 if(JSON.stringify(result)!==JSON.stringify(a.expected)||result.some(v=>v>=0))throw Error('certificate');
 console.log(a.N,result);
}

const joint=[[17600,2400,0],[17600,5000,0],[17600,5000,1300],[19500,5000,0],[19500,5000,2250],[19500,500,0]];
let jointValues=joint.map(([c,rho,h])=>{const r=evalExact(c/2+3*rho/2,h,0,rho,40,20,16,0,10);if(r.N!==149)throw Error('joint rank');return r.F;});
if(JSON.stringify(jointValues)!==JSON.stringify([-5409200,-1990800,-1535200,-818500,-19000,-6724000]))throw Error('joint certificate');
console.log(149,jointValues);

Q=60000;
const factor2=[[99000,0,30000,0],[99000,0,30000,4500],[99000,0,21000,0],[99000,6000,24000,0],[120000,0,0,0],[120000,0,30000,0],[120000,0,30000,15000],[120000,20000,10000,0]];
const factor2Values=factor2.map(([c,mu,rho,h])=>{const r=evalExact(c/2+3*mu/4+3*rho/2,h,mu,rho,48,31,20,13,13);if(r.N!==244)throw Error('factor2 rank');return r.F;});
if(JSON.stringify(factor2Values)!==JSON.stringify([-34056000,-33663000,-57819000,-37494000,-81360000,-2700000,-840000,-14810000])||factor2Values.some(v=>v>=0))throw Error('factor2 certificate');
console.log(244,factor2Values);

Q=10000;
const low177=[[15000,0],[16000,1000],[17700,0],[17700,1000]].map(([c,h])=>{const r=evalExact(c,h,0,0,32,12,11,0,0);if(r.N!==113)throw Error('177 low rank');return r.F;});
const masks177='1e0000,1e0000,1f8000,1fc000,1fe000,ff000,1ff800,7fc00,7fe00,7ff00,3ff80,3ffc0,1ffe0,1fff0,fff8,7ffc,3ffe,1fff,fff,7ff,1ff,7f,1f,7,1'.split(',').map(s=>BigInt('0x'+s));
const high177=[[16000,1000],[17700,1000],[17700,2700]].map(([c,h])=>{const r=evalExact(c,h,0,0,48,0,0,0,0,masks177);if(r.N!==225)throw Error('177 high rank');return r.F;});
if(JSON.stringify(low177)!==JSON.stringify([-2580000,-1710000,-25600,-207800])||JSON.stringify(high177)!==JSON.stringify([-5240000,-534000,-81400]))throw Error('177/100 exact certificate');
console.log('177/100 low/high',low177, high177);

const low71=[[15000,0],[15400,400],[17750,0],[17750,400]].map(([c,h])=>{const r=evalExact(c,h,0,0,16,7,1,0,0);if(r.N!==55)throw Error('71 low rank');return r.F;});
const mid71=[[15400,400],[16500,1500],[17750,400],[17750,1500]].map(([c,h])=>{const r=evalExact(c,h,0,0,32,12,11,0,0);if(r.N!==113)throw Error('71 middle rank');return r.F;});
const masks71='c0000,e0000,f0000,f8000,fc000,7e000,7f000,7f800,3fc00,3fe00,3ff00,1ff80,1ffc0,ffe0,7ff0,3ff8,1ffc,1ffe,fff,7ff,1ff,7f,1f,7,1'.split(',').map(s=>BigInt('0x'+s));
const high71=[[16500,1500],[17750,1500],[17750,2750]].map(([c,h])=>{const r=evalExact(c,h,0,0,48,0,0,0,0,masks71);if(r.N!==193)throw Error('71 high rank');return r.F;});
if(JSON.stringify(low71)!==JSON.stringify([-680000,-529600,-187500,-122300])||JSON.stringify(mid71)!==JSON.stringify([-2232000,-1275000,-62300,-207500])||JSON.stringify(high71)!==JSON.stringify([-2994500,-263500,-16500]))throw Error('71/40 exact certificate');
console.log('71/40 low/middle/high',low71,mid71,high71);

const low103=[[20000,0,0],[20600,0,0],[20600,0,150],[20000,5000,0],[20600,5000,0],[20000,5000,1000],[20600,5000,1000],[20000,2000,1000],[20600,1700,1000]].map(([c,rho,h])=>{const r=evalExact(c/2+3*rho/2,h,0,rho,32,18,12,9,9);if(r.N!==112)throw Error('103 low rank');return r.F;});
const masks103='0,0,0,0,0,0,180000,1c0000,1e0000,1f0000,1f8000,1fe000,1ff000,1ff800,1ffc00,1ffe00,1fff00,1fff80,1fffc0,7ffe0,1fff0,7ff8,1ffc,7fe,1ff,7f,1f,7,1'.split(',').map(s=>BigInt('0x'+s));
const high103=[[20000,2000,1000],[20600,1700,1000],[20000,5000,1000],[20600,5000,1000],[20000,5000,2500],[20600,5000,2650]].map(([c,rho,h])=>{const r=evalExact(c/2+3*rho/2,h,0,rho,56,0,0,18,18,masks103);if(r.N!==197)throw Error('103 high rank');return r.F;});
if(JSON.stringify(low103)!==JSON.stringify([-3690000,-3516000,-3445800,-510000,-277800,-390000,-176000,-2122000,-2113000])||JSON.stringify(high103)!==JSON.stringify([-6620000,-6584000,-806000,-188600,-710000,-83000]))throw Error('103/50 exact certificate');
console.log('103/50 low/high',low103,high103);
