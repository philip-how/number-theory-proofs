
'use strict';
// Run with Node.js. Integer table entries encode a fixed rational proof certificate.
const early=[57000,89000],seed=[106500,118500];
const seedTree=[0,[0,[1,[[178614,750192,676310]],[0,[1,[[273402,685248,683981]],[[313757,663906,691802]]],[[311342,649336,681865]]]],[1,[[181561,725064,673357]],[[308220,628757,679647]]]],[0,[1,[[181566,708395,672693]],[[325728,590418,679311]]],[1,[0,[[186791,696522,672610]],[1,[0,[[163884,713230,672369]],[[169028,705484,672734]]],[[241261,633316,673310]]]],[[363094,532430,678665]]]]];
const stages=[[[[106500,118500]],[[103000,118500]],[[[103000,106500],[[878512,678246]]]]],[[[103000,118500]],[[99500,118500]],[[[99500,103000],[[903451,676944]]]]],[[[99500,118500]],[[96000,118500]],[[[96000,99500],[[929627,676757]]]]],[[[96000,118500]],[[93000,118500]],[[[93000,96000],[[954909,677396]]]]],[[[93000,118500]],[[90000,118500]],[[[90000,93000],[0,[[981088,677716]],[[970715,678975]]]]]],[[[90000,118500]],[[87500,118500]],[[[87500,90000],[[1005228,678453]]]]],[[[87500,118500]],[[85500,118500]],[[[85500,87500],[[1015271,679916]]]]],[[[85500,118500]],[[83500,118500]],[[[83500,85500],[[1017516,681422]]]]],[[[83500,118500]],[[81500,118500]],[[[81500,83500],[[1019759,682927]]]]],[[[81500,118500]],[[79000,118500]],[[[79000,81500],[[1021762,684306]]]]],[[[79000,118500]],[[76000,118500]],[[[76000,79000],[[1024299,686061]]]]],[[[76000,118500]],[[72500,118500]],[[[72500,76000],[[1027363,688191]]]]],[[[72500,118500]],[[67000,118500]],[[[67000,72500],[0,[0,[[1030868,690348]],[[1031375,690687]]],[[1031702,691018]]]]]]];
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a;}
function Q(a,b=1){a=BigInt(a);b=BigInt(b);let g=gcd(a,b);if(b<0n)g=-g;return [a/g,b/g];}
const add=(a,b)=>Q(a[0]*b[1]+a[1]*b[0],a[1]*b[1]);
const sub=(a,b)=>Q(a[0]*b[1]-a[1]*b[0],a[1]*b[1]);
const mul=(a,b)=>Q(a[0]*b[0],a[1]*b[1]);
const div=(a,b)=>Q(a[0]*b[1],a[1]*b[0]);
const cmp=(a,b)=>a[0]*b[1]<b[0]*a[1]?-1:a[0]*b[1]>b[0]*a[1]?1:0;
const max=(a,b)=>cmp(a,b)>=0?a:b, min=(a,b)=>cmp(a,b)<=0?a:b;
const z=Q(0),u=Q(1),half=Q(1,2),A=Q(289,1656),vx=[z,Q(1,23),Q(1,17),Q(1,7),u];
function V(x){
 if(cmp(x,vx[1])<0||cmp(x,u)>0)return z;
 if(cmp(x,vx[2])<0)return sub(mul(Q(23),x),u);
 if(cmp(x,vx[3])<0)return mul(Q(6),x);
 return sub(u,x);
}
function area_pos(a,b,w){
 if(cmp(a,z)>0||cmp(b,z)>0){
  if(cmp(a,z)>=0&&cmp(b,z)>=0)return mul(mul(w,half),add(a,b));
  const top=max(a,b),den=sub(max(a,b),min(a,b));
  return mul(mul(w,half),div(mul(top,top),den));
 }
 return z;
}


const alpha=Q(25325,100000),delta=Q(2537,10000),scale=1000000;
const f=x=>Q(x,scale),sq=x=>mul(x,x);
function allowed(I){
 const out=[];let e=z,d=z;
 for(const [a,b] of I){
   const c=add(e,div(d,alpha));if(cmp(c,a)<0)out.push([c,a]);
   d=add(max(z,sub(d,mul(alpha,sub(a,e)))),mul(sub(u,alpha),sub(b,a)));e=b;
 }
 const c=add(e,div(d,alpha));if(cmp(c,u)<0)out.push([c,u]);
 return out;
}
const covered=(a,b,I)=>I.some(([l,r])=>cmp(l,a)<=0&&cmp(b,r)<=0);
function test(S,C,th,J){
 const I=J.map(row=>row.map(f)),U=allowed(I);
 const K=[...vx,...S.flatMap(s=>vx.map(t=>mul(s,t))),...I.flat(),...U.flat()].sort(cmp);
 let l=z,L=z,P=z,RHS=A,F=mul(delta,th);
 for(let j=0;j<S.length;j++)RHS=add(RHS,mul(A,mul(C[j],S[j])));
 for(const r of K){
   if(cmp(r,l)<=0)continue;
   let R=V(r),w=sub(r,l);for(let j=0;j<S.length;j++)R=add(R,mul(C[j],V(div(r,S[j]))));
   const inside=covered(l,r,I);
   F=add(F,area_pos(sub(L,th),sub(R,th),w));
   if(inside)F=sub(F,area_pos(sub(th,L),sub(th,R),w));
   else P=max(P,L);
   if(covered(l,r,U)&&cmp(P,th)<0){
     let g=sub(th,P),s;
     if(cmp(R,P)<=0)s=g;
     else{
       const rise=sub(R,L),t0=div(sub(P,L),rise),t1=min(u,div(sub(th,L),rise));
       const q1=max(z,sub(th,R));
       s=add(mul(t0,g),mul(half,mul(sub(t1,t0),add(g,q1))));
     }
     F=sub(F,mul(alpha,mul(w,s)));
   }
   if(!inside)P=max(P,R);L=R;l=r;
 }
 return sub(F,RHS);
}
const C0=add(mul(Q(1,8),add(Q(1,17),Q(1,7))),mul(Q(1,4),A));
function allowance([a,b]){
 const zl=div(u,f(b)),zh=div(u,f(a));
 return div(mul(C0,sq(sub(zh,zl))),mul(zl,sq(zl)));
}
let count=0,worst=Q(-1);
function check(box,T,I){
 if(T.length===3){
  const [j,L,R]=T;if(!Number.isInteger(j)||j<0||j>=box.length)throw Error('invalid subdivision');
  const [a,b]=box[j],m=(a+b)>>1;if(!(a<m&&m<b))throw Error('empty subdivision');
  let B=box.slice(),D=box.slice();B[j]=[a,m];D[j]=[m,b];check(B,L,I);check(D,R,I);return;
 }
 if(T.length!==1||T[0].length!==box.length+1||T[0].some(x=>!Number.isInteger(x)||x<0))throw Error('invalid multipliers');
 const TQ=T[0].map(f),theta=TQ.pop();
 const guard=box.reduce((t,B,j)=>add(t,mul(TQ[j],allowance(B))),z);
 let corners=[[]];for(const [a,b] of box){if(!(0<a&&a<b&&b<=scale))throw Error('invalid box');corners=corners.flatMap(c=>[[...c,f(a)],[...c,f(b)]]);}
 for(const S of corners){const val=add(test(S,TQ,theta,I),guard);if(cmp(val,z)>=0)throw Error('nonnegative corrected vertex '+JSON.stringify(box)+' '+val.join('/'));worst=max(worst,val);count++;}
}
function union(X){
 const out=[];
 for(const [a,b] of X.slice().sort(([a],[b])=>a-b)){
   if(!Number.isInteger(a)||!Number.isInteger(b)||!(0<=a&&a<b&&b<=scale))throw Error('bad interval');
   if(out.length&&out.at(-1)[1]>=a)out.at(-1)[1]=Math.max(out.at(-1)[1],b);else out.push([a,b]);
 }
 return out;
}
const before=test([],[],f(680791),[early]);if(cmp(before,z)>=0)throw Error('no early anchor forced');
check([early,seed],seedTree,[]);
let I=[seed];
for(const [old,next,trees] of stages){
 if(JSON.stringify(I)!==JSON.stringify(old))throw Error('missing previous forced interval');
 for(const [B,T] of trees)check([B],T,I);
 const J=union([...I,...trees.map(x=>x[0])]);
 if(JSON.stringify(J)!==JSON.stringify(next))throw Error('failed cover');
 I=J;
}
const fin=test([],[],f(696268),I);
if(cmp(fin,z)>=0)throw Error('no final contradiction');
console.log({vertices:count,worst:worst.map(String),early:before.map(String),saturated:I,final:fin.map(String),lowerDensity:'25.37%'});
